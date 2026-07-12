from dotenv import load_dotenv
import os
from sqlalchemy import create_engine
import psycopg2
import pandas as pd
from pathlib import Path
import uuid
from datetime import datetime
from sqlalchemy import text
from ingestion.db_utils import(get_engine,
                     add_metadata,
                     load_with_logging )

file_path=Path(r"C:\Users\Ad\Desktop\DAC K45 _Python final project\raw data\VietDist_SampleData\SRC06_distributor_master.csv")
source_file= file_path.name
TABLE_NAME='distributors'
SCHEMA='raw'
IF_EXISTS='replace'

# bash to run
# python -m ingestion.loaders.load_distributors


engine = get_engine()

df=pd.read_csv(file_path) 

#add metadata
batch_id=str(uuid.uuid4())
df=add_metadata(df,file_path, batch_id)

#load vào postgreSQL + ghi log
load_with_logging(
    df,
    TABLE_NAME,
    engine,
    batch_id,
    source_file,
    SCHEMA,
    IF_EXISTS)

#check data
print(df.info())
