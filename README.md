# Indian E-Commerce Sales Analytics (PostgreSQL & Power BI)

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-blue?style=flat&logo=linkedin)](https://www.linkedin.com/in/sin-chun-hung/)

**Author:** SIN Chun Hung  
**Tools:** PostgreSQL, Power BI, DAX  
**Dataset:** [Indian E-Commerce Sales Analytics Dataset (Kaggle)](https://www.kaggle.com/datasets/jatinkhandelwal112/indian-e-commerce-sales-analytics-dataset)

---

## Overview

This project walks through a complete data analysis workflow—from cleaning raw CSV files in PostgreSQL to building a three-page interactive report in Power BI. Using an e-commerce dataset of 250,000 orders, the dashboard tracks overall sales, customer buying patterns, category discounts, and delivery performance.

While reviewing the delivery data, I also ran basic distribution checks and found clear signs that the dataset is synthetic. Documenting this finding is included at the end of the README, as checking data quality before drawing business conclusions is a key part of any analysis.

---

## 1. Data Cleaning & Database Setup (PostgreSQL)

The raw `sales.csv` file repeated customer details such as city, state, and age on every transaction row. To keep the database organized and easier to query in Power BI, I restructured the data into a simple Star Schema:

* **Separate dimension and fact tables:** Moved customer and product attributes into `dim_customers` and `dim_products`, and linked them to `fact_sales` using primary and foreign keys.
* **Staging and cleaning:** Loaded the raw sales file into a temporary staging table (`stg_sales`), filled missing coupon codes and discount amounts using `COALESCE`, and dropped duplicate columns before loading into `fact_sales`.
* **Derived field:** Calculated `Delivery_Days` directly in SQL (`Delivery_Date - Order_Date`).
* **Query performance:** Added indexes on `Customer_ID`, `Product_ID`, and `Order_Date`.

---

## 2. Data Model & Key Metrics (Power BI & DAX)

In Power BI, I connected `dim_customers`, `dim_products`, and a generated calendar table (`dim_datetbl`) to `fact_sales` using single-direction 1-to-many relationships.

Key DAX measures created for the report:
* **Total GMV:** Total transaction amount across orders.
* **Average Order Value (AOV):** Total GMV divided by distinct order count, using `DIVIDE` to prevent divide-by-zero errors.
* **30-Day Rolling Average:** Smooths out short-term fluctuations so longer-term sales trends are easier to read.
* **Discount Penetration Rate:** Coupon discounts as a percentage of total order value.
* **Fulfillment Metrics:** Average delivery days, shipping cost rate, and order cancellation rate.

---

## 3. Dashboard Walkthrough

### Page 1: Executive Overview
A high-level summary of overall sales ($5.93B across 250,000 orders) and average order value ($23,722.77). It pairs sales over time with a 30-day rolling average and breaks down revenue by product category and city.

![Page 1: Executive Overview](images/Report_Page_1_Executive_Overview.png)

### Page 2: Customer & Product Analytics
Focuses on customer behavior and category performance:
* **Order Frequency vs. AOV:** A scatter plot showing how customers differ between frequent low-value buyers and infrequent high-value buyers.
* **Revenue vs. Discounts:** A combo chart comparing each category's total sales against its discount rate to see whether top-selling categories depend on promotions.
* **Revenue Breakdown:** A decomposition tree that drills down total sales by customer tier, gender, and age group.
* **Brand Summary Table:** Lists sales, AOV, average rating, and cancellation rate by category and brand to spot low-rated or frequently cancelled lines.

![Page 2: Customer & Product Analytics](images/Report_Page_2_Customer_Product_Analytics.png)

### Page 3: Fulfillment & Margin Diagnostics
Monitors delivery speed, shipping costs, and order cancellations:
* **Summary Cards:** Tracks overall average delivery time (4.50 days), shipping cost rate (0.0207%), and cancellation rate (9.96%).
* **Regional Breakdown:** A state-and-city matrix with color highlights to identify areas with higher shipping costs or slower deliveries.
* **Delivery Time Checks:** A bar chart showing order volume by delivery days and a monthly trend comparing order volume with average delivery time.

![Page 3: Fulfillment & Margin Diagnostics](images/Report_Page_3_Fulfillment_Margin_Diagnostics.png)

---

## 4. Data Quality Note

While building Page 3, two patterns stood out in the delivery metrics:

1. **Evenly spread delivery days:** Orders are split almost identically across 2 to 7 days (about 35K–36K orders for each day). In real e-commerce operations, most orders arrive within a few days, followed by a smaller tail of delayed shipments.
2. **Flat monthly trends:** Monthly order counts stay close to 10,000 with no seasonal peaks, and average delivery time stays almost flat at 4.50 days—the exact midpoint between 2 and 7.

This suggests the Kaggle dataset is synthetically generated rather than real transaction records. While the insights should not be treated as real market findings, the SQL pipeline, data model, and dashboard are structured so they can be applied directly to real-world e-commerce data.
