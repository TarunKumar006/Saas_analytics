# SaaS Revenue & Customer Analytics Pipeline

## 📌 Project Overview

This project is an end-to-end SaaS analytics pipeline built using PostgreSQL, SQL, Pandas, and Power BI. The goal of the project is to simulate how SaaS and fintech companies transform raw transactional sales data into business-ready analytics models and executive dashboards.

The project follows a layered analytics engineering approach inspired by dbt architecture:

```text
RAW → STAGING → INTERMEDIATE → MARTS → DASHBOARD
```

The pipeline analyzes customer behavior, recurring revenue, churn trends, cohort retention, and customer lifetime value (CLV).

---

# 🛠️ Tech Stack

* PostgreSQL
* SQL
* Python
* Pandas
* SQLAlchemy
* Power BI
* pgAdmin4
* Conda Environment

---

# 📂 Project Structure

```text
saas-analytics-project/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── sql/
│   ├── staging/
│   ├── intermediate/
│   └── marts/
│
├── notebooks/
├── dashboards/
├── scripts/
│
└── README.md
```

---

# 🧱 Data Architecture

## 1️⃣ Raw Layer

### Table:

`raw.saas_sales`

Contains the original imported CSV data without transformations.

---

## 2️⃣ Staging Layer

### Table:

`staging.stg_saas_sales`

Performed:

* data cleaning
* datatype conversion
* string normalization
* column renaming
* date parsing

Example transformations:

* `"Country"` → `country`
* string dates → SQL date format
* sales/profit → numeric datatypes

---

## 3️⃣ Intermediate Layer

### Tables:

* `intermediate.int_customer_monthly_revenue`
* `intermediate.int_customer_lifecycle`
* `intermediate.int_customer_churn`

Performed:

* monthly revenue aggregation
* customer lifecycle classification
* churn detection
* behavioral analysis using SQL window functions

Key SQL concepts used:

* CTEs
* `LAG()`
* `LEAD()`
* `PARTITION BY`
* `DATE_TRUNC()`
* aggregate functions

---

## 4️⃣ Mart Layer

### Tables:

* `marts.mart_mrr`
* `marts.mart_cohort_retention`
* `marts.mart_clv`

Business KPIs generated:

* Monthly Recurring Revenue (MRR)
* Active Customers
* Customer Lifetime Value (CLV)
* Cohort Retention Analysis
* Churn Trends

---

# 📈 Power BI Dashboard

Built interactive dashboards for:

* MRR trends
* Active customer tracking
* Churn analysis
* Cohort retention heatmaps
* Customer Lifetime Value (CLV)
* Revenue by industry and geography

Dashboard visuals used:

* KPI Cards
* Line Charts
* Bar Charts
* Matrix Heatmaps
* Slicers/Filters

---

# 🧠 Key Learnings

Through this project I learned:

* SQL data modeling
* analytics engineering concepts
* PostgreSQL schema architecture
* ETL pipeline development
* window functions and advanced SQL
* business KPI design
* Power BI dashboard development
* SaaS and fintech metrics analysis

---

# 🚀 Future Improvements

Potential future enhancements:

* dbt integration
* Airflow orchestration
* automated ETL scheduling
* predictive churn modeling
* forecasting models
* cloud warehouse deployment (Snowflake/BigQuery)

---

# 📊 Example Business Questions Answered

* How much recurring revenue is generated monthly?
* Which customers generate the highest lifetime value?
* Which cohorts retain customers best?
* Which industries are most profitable?
* How many customers churn each month?

---

# 👨‍💻 Author

Tarun Kumar

Analytics Engineering & SaaS Metrics Project
