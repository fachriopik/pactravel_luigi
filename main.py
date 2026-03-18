import luigi
import pandas as pd
import os
from pipeline.extract import Extract
from pipeline.load import Load
from pipeline.transform import Transform
from pipeline.utils.copy_log import copy_log
from pipeline.utils.delete_temp_data import delete_temp

# Load env
DIR_ROOT_PROJECT = os.getenv("DIR_ROOT_PROJECT")
DIR_TEMP_LOG = os.getenv("DIR_TEMP_LOG")
DIR_TEMP_DATA = os.getenv("DIR_TEMP_DATA")
DIR_LOG = os.getenv("DIR_LOG")
DIR_SUM_DATA = os.getenv("DIR_SUM_DATA")


def build_pipeline():
    luigi.build(
        [Transform()],
        local_scheduler=False
    )


def generate_summary():
    summary_files = [
        f'{DIR_SUM_DATA}/extract-summary.csv',
        f'{DIR_SUM_DATA}/load-summary.csv',
        f'{DIR_SUM_DATA}/transform-summary.csv'
    ]

    df_list = []

    for file in summary_files:
        if not os.path.exists(file):
            raise FileNotFoundError(f"{file} tidak ditemukan")

        df_list.append(pd.read_csv(file))

    final_df = pd.concat(df_list, ignore_index=True)

    final_df.to_csv(f'{DIR_ROOT_PROJECT}/pipeline_summary.csv', index=False)


def handle_log():
    copy_log(
        source_file=f'{DIR_TEMP_LOG}/logs.log',
        destination_file=f'{DIR_LOG}/logs.log'
    )


def cleanup():
    delete_temp(directory=f'{DIR_TEMP_DATA}')
    delete_temp(directory=f'{DIR_TEMP_LOG}')


if __name__ == "__main__":

    build_pipeline()
    generate_summary()
    handle_log()
    cleanup()