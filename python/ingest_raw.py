import pandas as pd
from sqlalchemy import text

from db_connection import get_engine

engine = get_engine()


def load_table(csv_file, table_name):
    print(f"\nLoading {csv_file} -> raw.{table_name}")

    # Read CSV
    df = pd.read_csv(f"data/{csv_file}")

    # Validation
    print(df.head())
    print(df.dtypes)
    print(f"Rows: {len(df)}")

    # Clear existing data
    with engine.begin() as conn:
        conn.execute(text(f"TRUNCATE TABLE raw.{table_name}"))

    # Load data
    df.to_sql(
        name=table_name,
        con=engine,
        schema="raw",
        if_exists="append",
        index=False
    )

    print(f"Successfully loaded {len(df)} rows into raw.{table_name}")


if __name__ == "__main__":

    load_table("stores.csv", "stores")
    load_table("items.csv", "items")
    load_table("oil.csv", "oil")
    load_table("holidays_events.csv", "holidays")
  