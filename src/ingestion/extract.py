from src.utils.retry import retry
import pandas as pd

@retry()
def extract_data(file_path: str) -> pd.DataFrame:
    if not file_path:
        raise ValueError("DATA_PATH is not set. Check your configuration.")

    df= pd.read_csv(file_path)
    df.columns= df.columns.str.lower().str.strip()
    return df
