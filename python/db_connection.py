from sqlalchemy import create_engine
import os
from dotenv import load_dotenv

load_dotenv()

def get_engine():
    password = os.getenv("DB_PASSWORD")

    return create_engine(
        f"postgresql+psycopg2://postgres:{password}@172.24.128.1:5433/favorita_demand"
    )