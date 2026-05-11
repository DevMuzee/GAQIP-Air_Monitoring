import pandas as pd

def basic_clean(df: pd.DataFrame) -> pd.DataFrame:
    try:
        df=df.drop_duplicates()
        df= df.fillna(0)
        return df
    except exception as e:
        raise ValueError(f"Transformation failed: {e}")