# Data Warehouse and Analytics Project

This project builds a data warehouse in **SQL Server** that combines sales data from CRM and ERP systems into a clean, analysis-ready model. It is a portfolio project covering ETL, data cleaning, data modeling, SQL analysis and documentation.

---

## 🏗️ Data Architecture

The project follows the **Medallion Architecture** with three layers:

![Data Architecture](docs/01_data_architecture.png)

| Layer | Object Type | Purpose |
|---|---|---|
| 🥉 **Bronze** | Tables | Stores raw data from the CSV files without changes |
| 🥈 **Silver** | Tables | Cleans and standardizes the data |
| 🥇 **Gold** | Views | Provides business-ready data in a star schema |

---

## 📋 Project Requirements

### Objective
Develop a modern data warehouse using SQL Server to consolidate sales data, enabling analytical reporting and informed decision-making.

### Specifications
- **Data Sources:** Import data from two source systems (CRM and ERP) provided as CSV files.
- **Data Quality:** Cleanse and resolve data quality issues before analysis.
- **Integration:** Combine both sources into a single, user-friendly data model.
- **Scope:** Focus on the latest dataset only; historization is not required.
- **Documentation:** Document the data model for business and analytics teams.

---

## ⭐ Data Model

The Gold layer uses a star schema with one fact view and two dimension views:

- `gold.fact_sales`: sales transactions
- `gold.dim_customer`: customer details
- `gold.dim_products`: product details

![Star Schema](docs/03_star_schema.png)

---

## 🚀 How to Run

1. Run `scripts/init_database.sql` to create the database and schemas.
   **Warning:** this drops the existing `Datawarehouse` database.
2. Run `scripts/bronze/ddl_bronze.sql`.
3. Update the CSV file paths in `scripts/bronze/proc_load_bronze.sql`, then run it.
4. Run `EXEC bronze.load_bronze;`
5. Run `scripts/silver/ddl_silver.sql` and `scripts/silver/proc_load_silver.sql`.
6. Run `EXEC silver.load_silver;`
7. Run `scripts/gold/ddl_gold.sql`.
8. Run the scripts in `tests/` to check data quality.
9. Run the scripts in `analysis/` to explore the data and create the report views.
   `02_advanced_analytics.sql` requires SQL Server 2022 or newer.

---

## 📂 Repository Structure

```
sql-data-warehouse-project/
├── analysis/        # SQL analysis and report views
├── datasets/        # CRM and ERP CSV files
├── docs/            # Diagrams, data catalog, naming conventions
├── scripts/
│   ├── bronze/      # Load raw data
│   ├── silver/      # Clean and transform data
│   ├── gold/        # Create analytical views
│   └── init_database.sql
├── tests/           # Data quality checks
├── LICENSE
└── README.md
```

---

## 📖 Documentation

- [Data Catalog](docs/data_catalog.md)
- [Naming Conventions](docs/naming_convention.md)
- [Data Integration](docs/02_data_integration.png)
- [Data Flow](docs/04_data_flow.png)

---

## 📊 Analytics & Reporting

SQL analysis of customer behavior, product performance and sales trends.

| Script | What it does |
|---|---|
| [Sales Exploration](analysis/01_sales_exploration.sql) | Key measures, comparisons, rankings and monthly trends |
| [Advanced Analytics](analysis/02_advanced_analytics.sql) | Running totals, yearly product performance, category share and segmentation |
| [Customer Report](analysis/03_report_customers.sql) | Creates `gold.report_customers` with customer segments, age groups and KPIs |
| [Product Report](analysis/04_report_products.sql) | Creates `gold.report_products` with product segments and KPIs |

**SQL techniques used:** CTEs, subqueries, window functions, `CASE` expressions and views.

---

## 👩‍💻 About Me

Hi! I'm **Susmita Malik**, an aspiring Data Analyst interested in turning raw data into meaningful insights.

- **SQL:** 
- **Excel:** 
- **Power BI:** 

📫 [LinkedIn](https://www.linkedin.com/in/susmita-malik-9206322a1/)  

   [GitHub](https://github.com/susmita-malik)

📫 [Email](mailto:susmitamalikp@gmail.com)

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).




  
