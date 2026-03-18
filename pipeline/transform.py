import luigi
import logging
import pandas as pd
import time
import subprocess as sp
from datetime import datetime
from pipeline.load import Load
import os

# Define DIR
DIR_ROOT_PROJECT = os.getenv("DIR_ROOT_PROJECT")
DIR_TEMP_LOG = os.getenv("DIR_TEMP_LOG")
DIR_TEMP_DATA = os.getenv("DIR_TEMP_DATA")
DIR_DBT_TRANSFORM = os.getenv("DIR_DBT_TRANSFORM")
DIR_LOG = os.getenv("DIR_LOG")
DIR_SUM_DATA = os.getenv("DIR_SUM_DATA")


class Transform(luigi.Task):

    def requires(self):
        return Load()

    def run(self):

        # ================= VALIDATION =================
        if not DIR_DBT_TRANSFORM:
            raise ValueError("DIR_DBT_TRANSFORM tidak ditemukan di environment variable")

        os.makedirs(DIR_TEMP_LOG, exist_ok=True)
        os.makedirs(DIR_SUM_DATA, exist_ok=True)

        start_time = time.time()
        logging.info("===== STARTING TRANSFORM DATA =====")

        try:
            # ================= RUN DBT =================
            result = sp.run(
                ["dbt", "build"],
                cwd=DIR_DBT_TRANSFORM,
                capture_output=True,
                text=True
            )

            # ================= LOGGING =================
            log_path = f'{DIR_TEMP_LOG}/logs.log'
            with open(log_path, 'a') as f:
                f.write("\n===== DBT STDOUT =====\n")
                f.write(result.stdout)
                f.write("\n===== DBT STDERR =====\n")
                f.write(result.stderr)

            # ================= CHECK ERROR =================
            if result.returncode != 0:
                logging.error("DBT BUILD FAILED")
                logging.error(result.stderr)
                raise Exception("dbt build failed")

            # ================= SUCCESS =================
            end_time = time.time()
            execution_time = end_time - start_time

            summary = pd.DataFrame({
                'timestamp': [datetime.now()],
                'task': ['Transform'],
                'status': ['Success'],
                'execution_time': [execution_time]
            })

            summary.to_csv(f"{DIR_SUM_DATA}/transform-summary.csv", index=False)

            logging.info("===== TRANSFORM SUCCESS =====")

        except Exception as e:
            logging.error("===== TRANSFORM FAILED =====")
            logging.error(str(e))

            summary = pd.DataFrame({
                'timestamp': [datetime.now()],
                'task': ['Transform'],
                'status': ['Failed'],
                'execution_time': [0]
            })

            summary.to_csv(f"{DIR_SUM_DATA}/transform-summary.csv", index=False)

            raise

        logging.info("===== ENDING TRANSFORM DATA =====")

    def output(self):
        return [
            luigi.LocalTarget(f'{DIR_TEMP_LOG}/logs.log'),
            luigi.LocalTarget(f'{DIR_SUM_DATA}/transform-summary.csv')
        ]