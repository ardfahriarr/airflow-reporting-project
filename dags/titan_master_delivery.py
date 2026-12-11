
from datetime import datetime, timedelta
from pathlib import Path
import json
import logging

from airflow import DAG
from airflow.providers.standard.operators.python import PythonOperator

from airflow.providers.mysql.hooks.mysql import MySqlHook
from airflow.providers.postgres.hooks.postgres import PostgresHook

from MySQLdb.cursors import SSCursor
from psycopg import sql


# =====================================================
# CONFIGURATION
# =====================================================

DAG_DIR = Path(__file__).resolve().parent

CONFIG_DIR = (
    DAG_DIR.parent / "dags" / "dag-config" / "master"
)

SQL_DIR = (
    DAG_DIR.parent / "dags" / "sql" / "master"
)

SCHEMA_NAME = "id_delivery_db"

BATCH_SIZE = 5000

# =====================================================
# INGESTION FUNCTION
# =====================================================

def ingest_table(config):

    target_schema = config["destination"]["schema"]
    target_table = config["destination"]["table"]

    source = config["source"]
    destination = config["destination"]
    extraction = config["extraction"]
    loading = config["loading"]

    source_table = source["table"]
    target_table = destination["table"]

    source_hook = MySqlHook(
        mysql_conn_id=source["connection_id"]
    )

    target_hook = PostgresHook(
        postgres_conn_id=destination["connection_id"]
    )

    sql_path = DAG_DIR.parent / extraction["sql_file"]

    query = sql_path.read_text(encoding="utf-8")

    source_conn = source_hook.get_conn()
    target_conn = target_hook.get_conn()

    source_cursor = None
    target_cursor = None

    total_rows = 0

    try:

        # ---------------------------------------------
        # EXTRACT
        # ---------------------------------------------

        source_cursor = source_conn.cursor(SSCursor)
        source_cursor.execute(query)

        columns = [
            desc[0]
            for desc in source_cursor.description
        ]

        if not columns:
            raise ValueError("No source columns returned")

        logging.info(
            "Extracting %s.%s",
            SCHEMA_NAME,
            source_table
        )

        # ---------------------------------------------
        # CREATE TEMP STAGING
        # ---------------------------------------------

        target_cursor = target_conn.cursor()

        staging_table = f"stg_{target_table}"

        target_cursor.execute(
            sql.SQL("""
                CREATE TEMP TABLE {} (
                    LIKE {}.{} INCLUDING DEFAULTS
                ) ON COMMIT DROP
            """).format(
                sql.Identifier(staging_table),
                sql.Identifier(destination["schema"]),
                sql.Identifier(target_table)
            )
        )

        insert_sql = sql.SQL("""
            INSERT INTO {}.{} ({})
            VALUES ({})
        """).format(
            sql.Identifier(target_schema),
            sql.Identifier(target_table),
            sql.SQL(", ").join(map(sql.Identifier, columns)),
            sql.SQL(", ").join(
                sql.Placeholder() for _ in columns
            )
        )

        target_cursor.executemany(
            insert_sql,
            rows
        )

        # ---------------------------------------------
        # BATCH INSERT
        # ---------------------------------------------

        total_rows = 0
        batch_size = config["loading"]["batch_size"]

        while True:
            rows = source_cursor.fetchmany(batch_size)

            if not rows:
                break

            target_cursor.executemany(
                insert_sql,
                rows 
            )

            total_rows += len(rows)

        print(f"Total rows extracted: {total_rows}")

        # ---------------------------------------------
        # VALIDATE STAGING
        # ---------------------------------------------

        target_cursor.execute(
            sql.SQL("SELECT COUNT(*) FROM {}").format(
                sql.Identifier(staging_table)
            )
        )

        staging_count = target_cursor.fetchone()[0]

        if total_rows != staging_count:
            raise ValueError(
                f"Staging count mismatch: "
                f"{total_rows} != {staging_count}"
            )

        # ---------------------------------------------
        # REPLACE TARGET
        # ---------------------------------------------

        write_mode = loading["write_mode"].upper()

        if write_mode != "REPLACE":
            raise ValueError(
                f"Unsupported write mode: {write_mode}"
            )

        target_cursor.execute(
            sql.SQL("TRUNCATE TABLE {}.{}").format(
                sql.Identifier(destination["schema"]),
                sql.Identifier(target_table)
            )
        )

        column_identifiers = sql.SQL(", ").join(
            sql.Identifier(col)
            for col in columns
        )

        target_cursor.execute(
            sql.SQL("""
                INSERT INTO {}.{} ({})
                SELECT {}
                FROM {}
            """).format(
                sql.Identifier(destination["schema"]),
                sql.Identifier(target_table),
                column_identifiers,
                column_identifiers,
                sql.Identifier(staging_table)
            )
        )

        # ---------------------------------------------
        # FINAL VALIDATION
        # ---------------------------------------------

        target_cursor.execute(
            sql.SQL("SELECT COUNT(*) FROM {}.{}").format(
                sql.Identifier(destination["schema"]),
                sql.Identifier(target_table)
            )
        )

        target_count = target_cursor.fetchone()[0]

        if target_count != total_rows:
            raise ValueError(
                f"Target count mismatch: "
                f"{total_rows} != {target_count}"
            )

        target_conn.commit()

        logging.info(
            "SUCCESS: %s | rows=%s",
            target_table,
            target_count
        )

    except Exception:

        target_conn.rollback()

        logging.exception(
            "FAILED: %s",
            source_table
        )

        raise

    finally:

        if source_cursor:
            source_cursor.close()

        if target_cursor:
            target_cursor.close()

        source_conn.close()
        target_conn.close()


# =====================================================
# LOAD DELIVERY CONFIGS
# =====================================================

TABLES = [
    "t_delivery_area",
    "t_logistic_channel_config",
    "t_logistic_channel_config_template",
    "t_package_list_print_template",
]

TABLE_CONFIGS = {}

for table_name in TABLES:

    config_path = CONFIG_DIR / f"{SCHEMA_NAME}__{table_name}.json"

    with open(config_path, "r", encoding="utf-8") as f:
        TABLE_CONFIGS[table_name] = json.load(f)


# =====================================================
# DAG DEFINITION
# =====================================================

default_args = {
    "owner": "data-engineering",
    "depends_on_past": False,
    "retries": 2,
    "retry_delay": timedelta(seconds=60)
}

with DAG(
    dag_id="titan_master_delivery",
    description="Titan delivery master initial migration",
    default_args=default_args,
    start_date=datetime(2026, 1, 1),
    schedule=None,
    catchup=False,
    max_active_runs=1,
    max_active_tasks=4,
    tags=[
        "titan",
        "master",
        "initial-load",
        "delivery"
    ]
) as dag:

    for table_name, config in TABLE_CONFIGS.items():

        PythonOperator(
            task_id=f"ingest_{table_name}",
            python_callable=ingest_table,
            op_kwargs={
                "config": config
            },
            pool="titan_mysql_pool"
        )
