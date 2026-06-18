📄 PROJECT BRIEF
Demand Planning & Forecast Accuracy System (FMCG Retail Simulation)

1. Project Overview
This project simulates a real-world FMCG Demand Planning and S&OP (Sales & Operations Planning) system using retail sales data from the Favorita Grocery dataset.
The objective is to replicate an end-to-end planning process used in retail organisations, combining SQL, Python, Excel, and Power BI to support forecasting, promotion planning, inventory risk analysis, and executive decision-making.
Rather than focusing on machine learning complexity, the project emphasises planning logic, business interpretation, and decision support, reflecting the responsibilities of a Demand Planner or Supply Chain Analyst.

2. Business Problem
A retail FMCG organisation needs to improve its demand planning capability across thousands of SKUs and multiple stores.
Current challenges include:
Inconsistent forecast accuracy across products and stores
Lack of structured promotion impact estimation
Limited visibility of forecast bias
Inefficient inventory planning decisions
Fragmented S&OP reporting process
The business requires a unified system to:
Forecast SKU-level demand
Measure forecast performance
Adjust for promotions using business rules
Identify inventory risks
Support monthly S&OP review meetings

3. Data Sources
The project uses the Favorita Grocery Sales dataset, enriched with external and engineered features.
Core datasets:
Sales transactions (SKU × Store × Date)
Store information
Product (item) hierarchy
Holiday calendar (national, regional, local)
Oil price time series (macro demand driver)

4. Data Design & Modelling Approach
4.1 Grain of Analysis
All modelling is performed at:
SKU × Store × Weekly level
Daily data is retained only for feature engineering and aggregation purposes.

4.2 Data Model Structure (SQL Layer)
Fact Table
fact_sales
date
store_id
sku_id
weekly_sales
Dimension Tables
dim_store
dim_product
dim_date
dim_holiday
dim_oil_price

4.3 Feature Engineering Outputs
A unified modelling table is created:
SKU × Store × Week dataset containing:
Sales (target variable)
Holiday intensity (weekly aggregation)
Oil price (weekly average)
Seasonality features

5. Forecasting Approach
5.1 Baseline Forecast Model (Prophet)
A global forecasting framework is used where Prophet is applied consistently across SKU-store time series.
The model captures:
Long-term trend
Weekly and seasonal patterns
Holiday effects
Macro-economic influence (oil price)
Model output:
Baseline demand forecast under normal business conditions (no promotions)

5.2 Promotion Modelling (Scenario-Based Approach)
Promotions are not learned by the model.
Instead, they are applied as a business adjustment layer:
Promotion uplift factors are defined based on historical patterns or business assumptions:
Promotion → +20%

Final Forecast:
Final Forecast = Baseline Forecast × Promotion Uplift Factor
This reflects real-world S&OP practice where planners adjust statistical forecasts based on commercial knowledge.

6. Forecast Accuracy & Performance Evaluation
Forecast performance is evaluated using:
MAPE (Mean Absolute Percentage Error)
Forecast Bias (systematic over/under forecasting)
Forecast Accuracy %
Error distribution across SKUs and stores
Analysis focuses on:
High-performing vs low-performing SKUs
Persistent forecast bias patterns
Impact of promotions on forecast error
Category-level performance differences

7. Inventory Risk Modelling
Forecast outputs are used to simulate inventory planning decisions, including:
Stock coverage (weeks of supply)
Stockout risk estimation
Demand volatility assessment
Safety stock implications
This enables identification of:
High-risk SKUs requiring increased safety stock
Over-forecasted products with excess inventory risk
Promotion-driven demand volatility

8. Excel-Based Planning Layer
An Excel workbook is used to simulate planner behaviour, including:
Baseline forecast review (moving average / seasonal logic)
Manual forecast adjustments
Promotion uplift application
Exception-based SKU review
Forecast commentary and decision notes
This represents the human decision layer in S&OP, bridging statistical forecasting and business judgement.

9. Power BI Dashboard (Executive Layer)
The final output is a structured S&OP dashboard with:
Page 1: Executive Overview
Sales vs Forecast
Forecast Accuracy
Inventory Risk Summary
Page 2: Demand Trends
Historical demand patterns
Seasonality analysis
SKU/category performance
Page 3: Forecast Performance
MAPE by SKU/store
Forecast bias analysis
Actual vs forecast comparison
Page 4: Promotion Impact
Promotion periods
Demand uplift analysis
Forecast adjustment effects
Page 5: Inventory Risk
Stock coverage
Stockout risk heatmap
Service level indicators

10. Tech Stack
SQL (PostgreSQL) → Data modelling and transformation
Python → Data cleaning, forecasting (Prophet), KPI calculation
Excel → Planner simulation and forecast review process
Power BI → Executive S&OP reporting and decision support

11. Key Deliverables
GitHub Repository
SQL scripts
Python forecasting pipeline
Data model documentation
Project architecture diagram
Excel Workbook
Forecast review system
Promotion adjustment layer
Planner decision simulation
Power BI Dashboard
Full S&OP reporting suite
Business Report (PDF)
Forecast performance summary
Inventory risk insights
Planning recommendations

12. Business Value & Insights
The system enables:
Improved forecast visibility across SKU-store combinations
Structured evaluation of forecast accuracy and bias
Clear separation between statistical forecast and business judgement
Improved inventory decision-making through risk analysis
Standardised S&OP reporting framework

13. Project Positioning
This project is positioned as:
A real-world FMCG Demand Planning and S&OP simulation system demonstrating end-to-end forecasting, promotion planning, inventory risk analysis, and executive decision support using SQL, Python, Excel, and Power BI.



