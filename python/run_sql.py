from sqlalchemy import text
from db_connection import get_engine

# Run from project root:
# python3 python/run_sql.py

engine = get_engine()

sql_files = [
    "sql/02_schema.sql",
    "sql/03_tables_raw.sql"
]

for file_path in sql_files:
    with open(file_path, "r") as f:
        sql = f.read()

    with engine.connect() as conn:
        conn.execute(text(sql))
        conn.commit()

    print(f"Executed: {file_path}")

print("All SQL executed successfully")