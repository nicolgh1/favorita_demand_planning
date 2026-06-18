## Data Source

This project uses the Favorita Grocery Sales Forecasting dataset from Kaggle.

Dataset:
https://www.kaggle.com/competitions/favorita-grocery-sales-forecasting

Due to licensing and repository size constraints, raw data files are not included in this repository.


favorita-demand-planning/
│
├── README.md
├── .gitignore
│
├── data/                     # raw + processed CSVs (optional)
│
├── sql/
│   ├── 01_create_db.sql
│   ├── 02_schema.sql
│   ├── 03_tables.sql
│   ├── 04_views.sql
│
├── python/
│   ├── 01_ingestion.py
│   ├── 02_feature_engineering.py
│   ├── 03_forecasting_prophet.py
│   ├── 04_kpis.py
│
├── notebooks/                # optional exploration only
│
├── powerbi/
│   ├── demand_dashboard.pbix
│
└── docs/
    ├── architecture.md
    ├── data_dictionary.md
    ├── forecasting_logic.md