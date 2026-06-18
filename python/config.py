from dotenv import load_dotenv
import os

load_dotenv()

def get_db_password():
    return os.getenv("DB_PASSWORD")