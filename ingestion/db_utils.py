from dotenv import load_dotenv
import os
from sqlalchemy import create_engine
import pandas as pd
from pathlib import Path
import uuid
from datetime import datetime
from sqlalchemy import text





# create engine
load_dotenv('00_setup/.env')

DB_HOST= os.getenv('DB_HOST')
PORT= os.getenv('DB_PORT')
USER= os.getenv('DB_USER')
PWD=os.getenv('DB_PASSWORD')
DB_NAME=os.getenv('DB_NAME')

def get_engine():
    return create_engine(f"postgresql+psycopg2://{USER}:{PWD}@{DB_HOST}/{DB_NAME}")


#add metadata
batch_id=str(uuid.uuid4())

def add_metadata(df,file_path, batch_id):
    df['source_file']= file_path.name
    df['source_platform']='local'
    df['ingested_at']=datetime.now()
    df['batch_id']=batch_id

    return df


# load and write log

def load_with_logging(
    df,
    TABLE_NAME,
    engine,
    batch_id,
    source_file,
    SCHEMA,
    IF_EXISTS
):
    try:
        df.to_sql(
        name=TABLE_NAME,
        con=engine,
        schema=SCHEMA,
        if_exists= IF_EXISTS
        )
        #tạo df cho file log   
        log_df = pd.DataFrame({
            "batch_id": [batch_id],
            "table_name": TABLE_NAME,
            "source_file": source_file,
            "rows_loaded": len(df),
            "status": 'SUCCESS',
            "load_datetime": [datetime.now()]
        })

        log_df.to_sql(
            name="_ingest_log",
            con=engine,
            schema=SCHEMA,
            if_exists='append',
            index=False
        )

    except Exception as e:
        log_df = pd.DataFrame({
            "batch_id": [batch_id],
            "table_name": TABLE_NAME,
            "source_file": source_file,
            "rows_loaded": 0,
            "status": 'FAILED',
            "load_datetime": [datetime.now()]
        })

        log_df.to_sql(
            name="_ingest_log",
            con=engine,
            schema=SCHEMA,
            if_exists=IF_EXISTS,
            index=False
        )
        raise