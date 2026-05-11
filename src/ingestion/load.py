from sqlalchemy import text
from sqlalchemy.engine import Engine
from src.utils.retry import retry

@retry()
def load_to_postgres(df, engine: Engine):

    with engine.begin() as conn:  # ✅ ALWAYS OPEN FRESH CONNECTION

        # Step 1: Truncate table
        conn.execute(text("TRUNCATE TABLE raw.weather_air_quality"))

        # Step 2: Append fresh data
        df.to_sql(
            name="weather_air_quality",
            con=conn,   # ✅ use active connection
            schema="raw",
            if_exists="append",
            index=False
        )
