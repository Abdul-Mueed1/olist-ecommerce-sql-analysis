# Olist Brazilian E-Commerce SQL Analysis

## Project Overview

This project focuses on analyzing the Olist Brazilian E-Commerce Public Dataset using MySQL 8.0.

The objective is to transform raw e-commerce transactional data into meaningful business insights through SQL-based data cleaning, analytical views, business analysis, and advanced analytics.

The project explores customer purchasing behavior, revenue trends, product performance, seller performance, payment patterns, order activity, and delivery operations.

## Project Navigation

- [Power BI Dashboard](dashboard/Olist_Ecommerce_Dashboard.pbix)
- [Data Dictionary](docs/data_dictionary.md)
- [Business Analysis Findings](documentation/business_analysis_findings.md)
- [Project Screenshots](screenshots/)

## Business Objectives

- Analyze overall order and revenue performance.
- Identify top-performing product categories and sellers.
- Understand customer purchasing behavior and lifetime value.
- Examine payment methods and installment patterns.
- Evaluate delivery performance and delivery delays.
- Analyze monthly revenue and order trends.
- Explore customer retention, RFM analysis, and segmentation.
- Support data-driven business decisions through SQL reporting.

## Dataset

This project uses the **Olist Brazilian E-Commerce Public Dataset**.

**Original Dataset Source:** [Olist Brazilian E-Commerce Public Dataset — Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The dataset contains approximately 100,000 orders and related information about customers, products, sellers, payments, reviews, and deliveries.

### Dataset Files

The project uses nine CSV files:

1. `olist_customers_dataset.csv`
2. `olist_geolocation_dataset.csv`
3. `olist_orders_dataset.csv`
4. `olist_order_items_dataset.csv`
5. `olist_order_payments_dataset.csv`
6. `olist_order_reviews_dataset.csv`
7. `olist_products_dataset.csv`
8. `olist_sellers_dataset.csv`
9. `product_category_name_translation.csv`

The primary dataset files are stored in the `dataset/` directory.

## Technology Stack

- MySQL 8.0
- MySQL Workbench
- Power BI
- SQL
- Common Table Expressions (CTEs)
- Joins and Subqueries
- Aggregate Functions
- Window Functions
- Views
- Data Cleaning and Transformation
- Analytical SQL Queries

## Database Structure

The project uses two MySQL databases:

| Database | Purpose |
|---|---|
| `olist_ecommerce` | Stores the original source dataset tables |
| `olist_analytics` | Contains cleaned views and analytical objects |

The analytical database provides a structured layer for business reporting and advanced SQL analysis.

## Project Structure

```text
olist-ecommerce-sql-analysis/
│
├── dataset/
│   └── Nine source CSV files
│
├── dashboard/
│   └── Olist_Ecommerce_Dashboard.pbix
│
├── sql/
│   ├── 01_database_setup/
│   ├── 02_data_cleaning/
│   ├── 03_analytical_views/
│   ├── 04_business_analysis/
│   └── 05_advanced_analysis/
│
├── docs/
│   └── data_dictionary.md
│
├── documentation/
│   └── business_analysis_findings.md
│
├── results/
│   └── Business and advanced analysis CSV exports (42 files)
│
├── screenshots/
│   ├── 01_analytical_views.png
│   ├── 02_raw_database_tables.png
│   ├── 03_cleaned_and_analytical_views.png
│   ├── 04_cleaned_customers_data.png
│   ├── 05_cleaned_orders_data.png
│   ├── 06_cleaned_products_data.png
│   ├── 07_monthly_revenue_analysis.png
│   ├── 08_customer_order_summary.png
│   ├── 09_customer_value_segments.png
│   ├── 10_customer_segment_payment_preference.png
│   ├── 11_powerbi_executive_overview.png
│   ├── 12_powerbi_customer_insights.png
│   └── 13_powerbi_product_operations.png
│
├── .gitignore
└── README.md
```

## Power BI Dashboard Preview

### Executive Overview
![Power BI Executive Overview](screenshots/11_powerbi_executive_overview.png)

### Customer Insights
![Power BI Customer Insights](screenshots/12_powerbi_customer_insights.png)

### Product & Operations
![Power BI Product and Operations](screenshots/13_powerbi_product_operations.png)

## SQL Analysis Phases

The repository contains 70 tracked SQL scripts: 64 core scripts organized into five phases and six additional Business Analysis scripts.

| Phase | Description | Core Scripts |
|---|---|---:|
| 01 | Database Setup | 2 |
| 02 | Data Cleaning | 8 |
| 03 | Analytical Views | 12 |
| 04 | Business Analysis | 12 |
| 05 | Advanced Analysis | 30 |
| **Total** | **Core SQL Scripts** | **64** |

The repository also includes six additional tracked Business Analysis scripts:

- `05_customer_analysis.sql`
- `08_order_status_analysis.sql`
- `09_review_analysis.sql`
- `10_delivery_performance.sql`
- `11_delivery_delay_analysis.sql`
- `12_business_performance_summary.sql`

These additional files are listed separately and are not included in the 64-script core count.

## Phase Details

### Phase 01 — Database Setup

- Create the analytics database.
- Inspect the source database schema.
- Establish the database structure for analysis.

### Phase 02 — Data Cleaning

Create eight cleaned analytical views for:

- Orders
- Order Items
- Payments
- Customers
- Sellers
- Products
- Reviews
- Geolocation

These views provide a consistent data layer for subsequent analysis.

### Phase 03 — Analytical Views

Twelve analytical views were created and individually verified.

The views cover:

1. Order Status Summary
2. Monthly Order Trends
3. Customer Order Summary
4. Payment Type Summary
5. Product Category Performance
6. Review Score Summary
7. Delivery Performance
8. Seller Performance
9. Monthly Revenue Trends
10. State Sales Summary
11. Customer Value Distribution
12. Order Item Revenue Summary

### Phase 04 — Business Analysis

Twelve business analysis SQL scripts were executed and their results reviewed.

The analysis covers:

1. Revenue Overview
2. Revenue by Payment Type
3. Monthly Revenue Trends
4. Product Category Performance
5. Customer Order Analysis
6. Customer Order Frequency
7. Seller Performance
8. Top-Selling Products
9. Delivery Performance Analysis
10. State Sales Analysis
11. Customer Value Analysis
12. Product Revenue Analysis

All twelve result sets were exported as CSV files and uploaded to the `results/` directory.

### Phase 05 — Advanced Analysis

Contains 30 executed and verified SQL scripts covering advanced analytical topics, including:

- Customer Revenue Ranking
- Monthly Revenue Growth
- Product Category Ranking
- Seller Revenue Ranking
- Running Monthly Revenue
- Moving Average Revenue
- Customer RFM Analysis
- RFM Score Distribution
- Customer Retention Analysis
- Customer Cohort Analysis
- Cohort Retention Rate
- Order Value Analysis
- Payment Installment Analysis
- Geographic Revenue Analysis
- Product Price vs Freight Analysis
- Purchase Hour and Weekday Analysis
- Monthly Customer Acquisition
- Customer Lifetime Value
- High-Value Customer Segmentation
- Customer Segment Behavior
- Customer Segment Revenue Contribution
- Repeat Purchase Analysis
- Average Order Value by Customer Segment
- Monthly Revenue Trends by Customer Segment
- Customer Segment Revenue Growth
- Order Frequency Distribution
- Geographic Analysis by Customer Segment
- Payment Type Analysis by Customer Segment
- Customer Segment Payment Revenue Share

*All 30 advanced analysis SQL scripts were executed, reviewed, and verified. All 30 CSV result files were exported and uploaded to GitHub.*

## Key Business Questions

This project is designed to investigate questions such as:

1. Which product categories generate the highest revenue?
2. Which Brazilian states contribute the most to sales?
3. How does monthly revenue change over time?
4. Which payment methods are most commonly used?
5. Which sellers generate the highest product revenue?
6. How do customer segments differ in purchasing behavior?
7. What proportion of customers fall into different lifetime value categories?
8. How does delivery performance vary across months?
9. What are the customer retention and repeat purchase patterns?
10. Which customers contribute the most to business revenue?

## Current Project Status

| Component | Status |
|---|---|
| Database Setup | Completed |
| Data Cleaning | 8 Cleaned Views Created and Verified |
| Analytical Views | 12 Created and Verified |
| Business Analysis | 12 SQL Scripts Executed and Verified |
| Business Analysis Results | 12 CSV Files Exported and Uploaded |
| Additional Business Analysis | 6 Tracked SQL Scripts (Listed Separately) |
| Total Tracked SQL Scripts | 70 (64 Core + 6 Additional) |
| Advanced Analysis | 30 SQL Scripts Executed and Verified |
| Advanced Analysis Results | 30 CSV Files Exported and Uploaded |
| Dashboard | Power BI dashboard created (3 pages) and uploaded; category and seller metric scopes reconciled and documented |
| Results Documentation | Completed |
| Screenshots | 13 Captured and Uploaded to GitHub |

### Verification Notes

- All 12 analytical views in Phase 03 were successfully created, individually queried, and confirmed through a final database audit.
- All 12 business analysis SQL scripts in Phase 04 were executed and their results reviewed.
- All 12 business analysis result sets were exported as CSV files and uploaded to the GitHub repository.
- Business and advanced analysis results (42 CSV files) are available in the `results/` directory.
- The three-page Power BI dashboard is stored in the `dashboard/` directory. Product-category visuals use delivered orders only (74 categories, 110,197 items, R$ 13,221,498.11), while seller KPIs use all order statuses (3,095 sellers, 112,650 items, R$ 13,591,643.70). These metrics have different scopes and should be interpreted separately.
- All 30 advanced analysis SQL scripts were executed, reviewed, and verified. All 30 CSV result files were exported and uploaded to GitHub.

## Author

**Abdul Mueed**

Data Analyst | SQL | Excel | Power BI | Python | Data Visualization

[LinkedIn Profile](https://www.linkedin.com/in/abdulmueed298)

---

*This project is part of a practical SQL analytics portfolio based on the Olist Brazilian E-Commerce Public Dataset.*