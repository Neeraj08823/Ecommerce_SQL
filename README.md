# 📊 E-Commerce Data Analysis — SQL Project

[![GitHub Repo](https://img.shields.io/badge/GitHub-Repository-blue?logo=github)](https://github.com/your-username/your-repo-name)
![SQL](https://img.shields.io/badge/Language-SQL-orange?logo=mysql)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)
![Author](https://img.shields.io/badge/Author-Neeraj%20Kumar-lightblue)
[![Dataset](https://img.shields.io/badge/Dataset-Kaggle-blue?logo=kaggle)](https://www.kaggle.com/datasets/mmohaiminulislam/ecommerce-data-analysis)

---

## 📚 Table of Contents

- 📊 [Project Overview](#-project-overview)
- 📁 [Dataset Details](#-dataset-details)
- 🎯 [Objective](#-objective)
- 🧰 [Tools Used](#-tools-used)
- 🗄 [Database Schema](#-database-schema)
- 📜 [SQL Files](#-sql-files)
- 📂 [Output](#-output)
- 📌 [Key Insights](#-key-insights)
- 🗂️ [Repository Contents](#-repository-contents)
- 📝 [How to Use](#-how-to-use)

---

## 📊 Project Overview

This project is part of my internship task, where I used **MySQL** to design a relational database, load and clean CSV data from a Kaggle e-commerce dataset, and perform SQL analysis to extract meaningful business insights.

The work is split into two main parts:

1. **Data Handling** — Creating tables, loading CSV files, and indexing for optimization.
2. **Analysis** — Running business-focused SQL queries to uncover revenue trends, product performance, customer behavior, and payment patterns.

---

## 📁 Dataset Details

**Source:** [Kaggle — E-Commerce Data Analysis](https://www.kaggle.com/datasets/mmohaiminulislam/ecommerce-data-analysis)

**Files Used:**

- `Trans_dim.csv` — Payment key, transaction type, bank name.
- `customer_dim.csv` — Customer key, name, contact number, national ID.
- `item_dim.csv` — Item details, price, manufacturing country, supplier.
- `store_dim.csv` — Store location details (division, district, sub-district).
- `time_dim.csv` — Time key, date, hour, day, week, month, quarter, year.
- `fact_table.csv` — Transaction facts including quantities, prices, and foreign keys linking all dimensions.

---

## 🎯 Objective

- Create a normalized MySQL database from raw CSV files.
- Ensure data integrity through correct data types, foreign keys, and indexing.
- Apply SQL to answer key business questions on sales, customers, products, and regional performance.
- Present results clearly for decision-making.

---

## 🧰 Tools Used

- **Database:** MySQL 8.x
- **Client:** MySQL Workbench
- **Data Source:** Kaggle
- **Version Control:** Git & GitHub

---

## 🗄 Database Schema

**Fact Table:**

- `fact_table` — Holds transactional data linking all dimensions.

**Dimension Tables:**

- `trans_dim` — Payment method and bank.
- `customer_dim` — Customer profile.
- `item_dim` — Product details.
- `store_dim` — Store location hierarchy.
- `time_dim` — Calendar/time breakdown.

![Database Schema](Data/ecommerce_schema.png)

---

## 📜 SQL Files

- **`data_handling.sql`** — Table creation, data loading, indexing.
- **`analysis.sql`** — Business queries for insights.

---

## 📂 Output

Query output screenshots are stored in the `/Output` folder:

| Screenshot                            | Description               |
| ------------------------------------- | ------------------------- |
| ![](Output/01_total_revenue.png)      | Total Revenue             |
| ![](Output/02_revenue_by_month.png)   | Monthly Revenue Trend     |
| ![](Output/03_top_items.png)          | Top-Selling Products      |
| ![](Output/04_top_customers.png)      | Top Customers by Spending |
| ![](Output/05_store_performance.png)  | Revenue by Division       |
| ![](Output/06_payment_methods.png)    | Payment Method Usage      |
| ![](Output/07_monthly_growth.png)     | Month-over-Month Growth   |
| ![](Output/08_monthly_sales_view.png) | Monthly Sales Summary     |

---

## 📌 Key Insights

- **Total Revenue:** ₹1,05,401,435.75
- **Best Performing Month:** `2020-12` — ₹1,346,884.75
- **Top Product by Revenue:** `Red Bull 12oz` — ₹1,305,700.00
- **Top Customer:** `pooja` — ₹2,109,800.75
- **Most Popular Payment Method:** `Card` (89.73% of transactions)
- **Highest Revenue Division:** `DHAKA` — ₹40,764,619.75

---

## 🗂️ Repository Contents

| File/Folder             | Description                               |
| ----------------------- | ----------------------------------------- |
| `SQL/data_handling.sql` | Table creation, CSV loading, and indexing |
| `SQL/analysis.sql`      | Business queries for insights             |
| `README.md`             | Project documentation with details        |
| `Output/`               | Query result screenshots                  |
| `Data/`                 | Original Kaggle dataset CSV files         |

---

## 📝 How to Use

1. **Clone the repository:**
   ```bash
   git clone https://github.com/Neeraj08823/E-commerce_SQL
   ```
