FROM python:3.10-slim
RUN pip install apache-airflow==2.8.0 boto3 pandas sqlalchemy pymysql
COPY ./dags /opt/airflow/dags
