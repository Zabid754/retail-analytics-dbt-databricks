# Retail Analytics DBT Project

An end-to-end dbt project implementing a **Medallion Architecture** (Bronze, Silver, Gold) on **Databricks**. 

### Key Features:
* **Incremental Loading:** Optimized data processing using Jinja variables and watermark logic.
* **Custom Macros:** Reusable business logic for sales calculations.
* **Deduplication:** Window functions implemented to ensure data quality in the Gold layer.
* **SCD Type 2 Snapshots:** History tracking for product categories using dbt snapshots.
* **Data Modeling:** Joins across sales, returns, products, and store dimensions to provide business insights.