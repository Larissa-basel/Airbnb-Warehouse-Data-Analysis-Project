# Airbnb-Warehouse-Data-Analysis-Project
Airbnb European Cities Data Warehouse & BI Dashboard
An end-to-end data engineering project that transforms raw Airbnb listing data from 10 European cities into a analytics-ready star schema, powering a 6-page Power BI dashboard suite. Built using the Medallion Architecture pattern (Bronze → Silver → Gold) in SQL Server.
Architecture
Bronze Layer Raw ingestion of 20 source tables (10 cities × weekday/weekend). Dynamic SQL adds audit columns (source_table, load_timestamp) across all tables for data lineage tracking.
Silver Layer Consolidates all 20 tables via UNION ALL, deriving city and day_type columns. Includes null imputation (mean substitution for missing coordinates), categorical standardization (room type normalization), and data quality checks (range validation, duplicate detection, outlier review).
Gold Layer A dimensional star schema optimized for BI consumption:

fact_listings — pricing, ratings, capacity, and location metrics
dim_city, dim_room_type, dim_day_type — conformed dimensions with surrogate keys

Live Data Extension
The warehouse is extended with a live-scraped dataset built using Python and Selenium, pulling current Airbnb listings and loading them into a parallel Bronze → Silver → Gold pipeline (fact_scraped_listings), joined back to the core dim_city dimension for cross-analysis with historical data.
Dashboards (Power BI)
Built on top of the Gold layer, covering:

Overview: high-level KPIs across the dataset
City & Location Insights: geographic and neighborhood-level trends
Pricing Analysis: price distribution and drivers
Guest Experience & Host Quality: ratings, satisfaction, superhost trends
Room Type & Capacity: inventory breakdown by type and size
Live Listings: real-time scraped data view

Tech Stack
SQL Server (T-SQL) · Power BI (DAX) · Python (Selenium, SQLAlchemy)
Repo Contents
SQL scripts for all three layers, Power BI file, and Selenium scraper script.
