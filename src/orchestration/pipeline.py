from src.config.settings import DATA_PATH
from src.config.db_config import get_engine
from src.ingestion.extract import extract_data
from src.ingestion.transform import basic_clean
from src.ingestion.load import load_to_postgres 
from src.utils.logger import get_logger


logger= get_logger()

def run_pipeline():
    try:
        logger.info("Starting ETL pipeline")
        
        #starting etl extraction
        df= extract_data(DATA_PATH)
        logger.info("Extraction completed")

        #transforming extracted data
        df= basic_clean(df)
        logger.info("Transformation completed")

        #getting engine before loading
        engine= get_engine()
        load_to_postgres(df, engine)
        logger.info("Data loaded into raw schema")

        logger.info("ETL pipeline successfully completed")

    except Exception as e:
        logger.error(f"Pipeline failed: {e}")
        raise

