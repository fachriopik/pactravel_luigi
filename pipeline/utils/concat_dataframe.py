import pandas as pd
from dotenv import load_dotenv
import os

# Define root dir project
ROOT_DIR = os.getenv("DIR_ROOT_PROJECT")
DIR_SUM_DATA = os.getenv("DIR_SUM_DATA")

def concat_dataframes():
    """
    Concatenates two DataFrames along the rows.

    Parameters:
    - df1, df2: DataFrames

    Returns:
    - concatenated_df: DataFrame
    """
    df_list = [
    pd.read_csv(f'{DIR_SUM_DATA}/extract-summary.csv'),
    pd.read_csv(f'{DIR_SUM_DATA}/load-summary.csv'),
    pd.read_csv(f'{DIR_SUM_DATA}/transform-summary.csv')
    ]

    final_df = pd.concat(df_list, ignore_index=True)

    final_df.to_csv(f'{ROOT_DIR}/pipeline_summary.csv', index=False)