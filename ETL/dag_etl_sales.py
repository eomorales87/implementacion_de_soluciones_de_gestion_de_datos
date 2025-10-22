# airflow_dags/dag_etl_sales.py (ejemplo simplificado)
from airflow import DAG
from airflow.operators.python import PythonOperator
from datetime import datetime

def extract_sales(**kwargs):
    # Ejemplo: conectar a API y volcar JSON a GCS
    print('Extrayendo ventas desde API y CSV...')

def transform_sales(**kwargs):
    # Ejemplo de transformaciones: normalizar fechas, eliminar duplicados
    print('Transformando ventas, generando parquet...')

def load_to_bq(**kwargs):
    # Ejemplo: cargar parquet a BigQuery
    print('Cargando a BigQuery...')

with DAG('dag_etl_sales', start_date=datetime(2025,1,1), schedule_interval='@daily', catchup=False) as dag:
    t1 = PythonOperator(task_id='extract_sales', python_callable=extract_sales)
    t2 = PythonOperator(task_id='transform_sales', python_callable=transform_sales)
    t3 = PythonOperator(task_id='load_to_bq', python_callable=load_to_bq)
    t1 >> t2 >> t3
