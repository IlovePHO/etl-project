from airflow import DAG
from airflow.operators.python import PythonOperator
from datetime import datetime
import pandas as pd
import sqlalchemy

def load_dummy():
    df = pd.DataFrame({'data_col':['a','b','c']})
    engine = sqlalchemy.create_engine("mysql+pymysql://root:root@mysql:3306/etl")
    df.to_sql("raw_table", engine, if_exists="append", index=False)

with DAG("example_etl", start_date=datetime(2025,1,1), schedule_interval='@daily', catchup=False) as dag:
    t1 = PythonOperator(task_id="load_dummy", python_callable=load_dummy)
