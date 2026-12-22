# Olist Brazilian E-Commerce SQL Analysis

## Business Analysis & Advanced Analysis — Results Documentation



**Project:** Olist Brazilian E-Commerce SQL Analysis  

**Database:** MySQL 8.0  

**Dataset:** Olist Brazilian E-Commerce Public Dataset  

**Analysis Period:** September 2016 – October 2018  

**Currency:** Brazilian Real (R$)  

**Analysis Tools:** MySQL 8.0, SQL, CSV Exports  



---



## 1. Executive Summary



This project analyzes the Olist Brazilian E-Commerce Public Dataset to understand business performance, revenue trends, customer purchasing behavior, product category performance, seller performance, payment methods, and customer value.



The analysis was performed using MySQL 8.0 and includes database preparation, data cleaning, analytical views, business analysis, and advanced SQL analysis.



A total of 42 result CSV files were exported:



- 12 Business Analysis results

- 30 Advanced Analysis results



The analysis provides insights into revenue generation, customer retention, customer segmentation, payment revenue distribution, geographic performance, and purchasing patterns.



## 2. Dataset Overview



The project uses the Olist Brazilian E-Commerce Public Dataset from Kaggle.



**Dataset source:**  

https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce



The dataset contains nine source CSV files:



1. Customers

2. Geolocation

3. Orders

4. Order Items

5. Order Payments

6. Order Reviews

7. Products

8. Sellers

9. Product Category Translation



## 3. Business Analysis Findings



### 3.1 Revenue Overview



- Total payment records: 103,886

- Total orders represented in payment data: 99,440

- Total payment revenue: R$16,008,872.12

- Average payment value per record: R$154.10

- Minimum payment value: R$0.00

- Maximum payment value: R$13,664.08



**Business Insight:**  

The dataset records approximately R$16 million in payment revenue. Revenue analysis provides a foundation for evaluating business performance and customer purchasing behavior.



### 3.2 Revenue by Payment Type



Credit card payments generated the highest revenue:



- Credit card revenue: R$12,542,084.19



**Business Insight:**  

Credit cards represent the dominant payment method by revenue, highlighting their importance in the platform's payment ecosystem.



### 3.3 Monthly Revenue Trends



- Analysis period: September 2016 to October 2018

Monthly revenue is based on payment records grouped by order purchase month and is not limited to delivered orders.

- Highest monthly revenue: November 2017

- November 2017 revenue: R$1,194,882.80



**Business Insight:**  

November 2017 recorded the highest monthly revenue in the analyzed period. Seasonal campaigns and promotional periods may be worth investigating further.



Note: The final months of the dataset may represent incomplete periods and should not automatically be interpreted as evidence of a business decline.



### 3.4 Product Category Performance



The analysis includes product items from delivered orders only.

Top revenue-generating categories:



| Product Category | Revenue |

|---|---:|

| beleza_saude | R$1,233,131.72 |

| relogios_presentes | R$1,166,176.98 |

| cama_mesa_banho | R$1,023,434.76 |



**Business Insight:**  

These three categories generated the highest product revenue among the analyzed categories.



### 3.5 Customer Order Analysis

This analysis includes orders across all available order statuses and is based on customer order history.



- One-time customers: 93,099

- Repeat customers: 2,997

- Repeat purchase rate: 3.12%



**Business Insight:**  

The large proportion of one-time customers indicates an opportunity to investigate customer retention and repeat-purchase strategies.



### 3.6 Customer Order Frequency

This analysis includes orders across all available order statuses and groups customers by their order frequency.



The majority of customers placed only one order.



- One-time customers: 96.88%

- Occasional repeat customers: 2,948

- Frequent customers: 38

- Very frequent customers: 11



**Business Insight:**  

Customer order frequency is concentrated around single purchases, suggesting that customer engagement after the first purchase deserves further attention.



### 3.7 Seller Performance

Seller performance metrics are calculated from cleaned order-item records across all available order statuses.



- Total sellers analyzed: 3,095

- Total product revenue: R$13,591,643.70

- Average revenue per seller: R$4,391.48

**Dashboard Scope Note:** Seller KPIs include cleaned order-item records across all available order statuses. Product-category dashboard visuals and Business Analysis category exports include delivered orders only (74 categories, 110,197 items, R$13,221,498.11). Therefore, the broader seller totals (112,650 items, R$13,591,643.70) are not expected to match the delivered-only category totals.



**Business Insight:**  

Seller performance analysis helps identify revenue contribution differences and opportunities to evaluate seller-level performance.



### 3.8 Top-Selling Products

**Scope:** This top-20 ranking uses cleaned order-item records across all available order statuses; no order-status filter is applied. Products are ranked by item quantity sold, not by revenue.

The top-selling product by quantity in the analysis:



- Product ID: aca2eb7d00ea1a7b8ebd4e68314663af

- Items sold: 527

- Orders: 431

- Product revenue: R$37,608.90

- Average item price: R$71.36



**Business Insight:**  

Product-level analysis helps identify products contributing significantly to overall sales.



### 3.9 Delivery Performance



- Delivered orders with available delivery and estimated dates: 96,470

- On-time deliveries: 88,644

- Late deliveries: 7,826

- Average delivery time: 12.50 days



**Business Insight:**  

Delivery performance is an important operational indicator. The analysis identifies both on-time and delayed deliveries and provides a basis for evaluating logistics performance.



### 3.10 State Sales Analysis

**Scope:** This analysis includes delivered orders only. Revenue is based on payment records associated with delivered orders; records with a null customer state are excluded.

Top states by payment revenue:



| State | Revenue |

|---|---:|

| SP | R$5,770,266.19 |

| RJ | R$2,055,690.45 |

| MG | R$1,819,277.61 |



The highest average order value among the reported states was PB at R$266.60.



**Business Insight:**  

São Paulo generated the highest revenue, followed by Rio de Janeiro and Minas Gerais. State-level analysis helps identify major geographic markets.



### 3.11 Customer Value Analysis



Delivered-order customer value distribution:

**Note:** This analysis includes only customers with at least one delivered order. Customers without a delivered order are excluded from the customer value segmentation.



- High Value customers: 4,265

- Medium Value customers: 45,846

- Low Value customers: 43,246

- Total customer revenue: R$15,422,461.77



**Business Insight:**  

Customer value segmentation helps distinguish customers based on their contribution to revenue and supports more focused customer analysis.



### 3.12 Product Revenue Analysis



The analysis evaluates product revenue using order-item data from delivered orders only. The exported ranking contains only the top 20 products by product revenue; revenue is based on item prices and excludes freight charges.



The highest-revenue product identified was:



- Product ID: bb50f2e236e5eea0100680137654686c

- Product revenue: R$63,560.00



**Business Insight:**  

Product revenue analysis helps identify high-performing products and supports product-level performance evaluation.



---



## 4. Advanced SQL Analysis Findings



### 4.1 Customer Revenue Ranking

Customer spending is calculated from payment records across all available order statuses. The exported ranking contains only the top 20 customers by total spending.



Used RANK() and DENSE_RANK() to identify customers based on total payment spending.



Top customer:



- Customer ID: 0a0a92112bd4c708ca5fde585afaa872

- Total spending: R$13,664.08



**Insight:**  

Customer ranking identifies the highest-spending customers and provides a basis for customer value analysis.



### 4.2 Monthly Revenue Growth

Monthly revenue is calculated from payment records across all available order statuses and grouped by order purchase month.



Used LAG() to compare monthly revenue with the previous available month.



- Highest monthly revenue: November 2017

- Revenue: R$1,194,882.80



January 2017 showed an unusually high percentage growth because the preceding available month, December 2016, had very low revenue.



**Insight:**  

Revenue growth percentages should be interpreted alongside the underlying revenue amounts, especially when the previous period has a very small baseline.



### 4.3 Product Category Ranking

Product category rankings are based on product revenue from delivered orders only.



Analyzed 74 product categories.



Top three categories:



1. beleza_saude — R$1,233,131.72

2. relogios_presentes — R$1,166,176.98

3. cama_mesa_banho — R$1,023,434.76



**Insight:**  

Ranking categories by product revenue provides a clear comparison of category performance.



### 4.4 Seller Revenue Ranking

Seller revenue rankings are calculated from cleaned order-item records across all available order statuses. The exported ranking contains only the top 20 sellers by revenue.



Applied ranking functions to compare seller revenue.



**Insight:**  

Seller ranking provides a structured view of revenue contribution and helps identify top-performing sellers.



### 4.5 Running Monthly Revenue

Cumulative monthly revenue is calculated from payment records across all available order statuses and grouped by order purchase month.



Used a cumulative SUM() window function.



- Final cumulative revenue: R$16,008,872.12



**Insight:**  

Cumulative revenue demonstrates how total payment revenue accumulated over the analyzed period. The final value matches the overall revenue analysis.



### 4.6 Moving Average Revenue

The three-month moving average is calculated from payment records across all available order statuses, using the current month and the two preceding available monthly rows.



Calculated a three-month moving average using window functions.



**Insight:**  

Moving averages help smooth short-term monthly fluctuations and make broader revenue trends easier to examine.



### 4.7 Customer RFM Analysis

RFM metrics are calculated for customers with a valid unique customer ID and purchase timestamp, using orders across all available statuses. Monetary value is based on recorded payment amounts.



Applied Recency, Frequency, and Monetary analysis.



RFM dimensions:



- Recency: Time since the customer's latest purchase

- Frequency: Number of purchases

- Monetary: Total payment value



The analysis used NTILE(5) to assign scores across the three dimensions. The exported customer-level ranking contains only the top 20 records and does not represent the complete RFM population.



**Insight:**  

RFM analysis provides a structured approach to evaluating customer purchasing behavior and identifying valuable customer groups.



### 4.8 RFM Score Distribution

This distribution includes customers with a valid unique customer ID and purchase timestamp, using orders across all available order statuses.



- Total customers analyzed: 96,096

- Customers with an RFM score of 15: 405

- Customers with an RFM score of 14: 500



**Insight:**  

The score distribution shows how customers are distributed across different RFM combinations and helps identify the relative size of high-scoring groups.



### 4.9 Customer Retention Analysis

Customer retention is calculated using customers with a valid unique customer ID and orders across all available order statuses.



- One-time customers: 93,099

- Repeat customers: 2,997

- Repeat purchase rate: 3.12%



**Insight:**  

The analysis confirms that repeat customers represent a relatively small proportion of the customer base.



### 4.10 Customer Cohort Analysis

Customer cohorts are based on each customer’s first recorded purchase month, and subsequent activity includes orders across all available order statuses. Only months with recorded customer activity appear in the results.



Grouped customers by their first purchase month and analyzed their subsequent purchasing activity.



**Insight:**  

Cohort analysis makes it possible to compare customer activity over time based on the month of first purchase.



### 4.11 Cohort Retention Rate



Calculated monthly customer retention percentages for each acquisition cohort.



Examples:



- Cohort index 0 retention: 100%

- January 2017 cohort: 764 customers; 3 active customers in month 1 (0.39%)

- November 2017 cohort: 7,304 customers; 40 active customers in month 1 (0.55%)



**Insight:**  

The results show that relatively few customers from these cohorts returned in the following recorded month.



### 4.12 Order Value Analysis



- Total orders: 99,440

- Average order value: R$160.99

- Median order value: R$105.29

- Minimum order value: R$0.00

- Maximum order value: R$13,664.08



Order value distribution:



| Segment | Orders | Percentage |

|---|---:|---:|

| Low Value | 47,255 | 47.52% |

| Medium Value | 47,889 | 48.16% |

| High Value | 4,296 | 4.32% |



**Insight:**  

The average order value is higher than the median, indicating that some high-value orders increase the overall average.



### 4.13 Payment Installment Analysis



Installment groups use the maximum recorded installment count per order, and payment records across all available order statuses are included.

- One-installment orders: 48,268

- Share of orders: 48.54%

- Two-installment orders: 12,363

- Share of orders: 12.43%

- Three-installment orders: 10,429

- Share of orders: 10.49%



**Insight:**  

Single-installment payments were the most common payment pattern in the dataset.



### 4.14 Customer State Revenue Analysis



The analysis includes orders across all available order statuses and excludes records with a null customer state. Unlike Section 3.10, this report is not limited to delivered orders, so its state-level revenue totals are not directly comparable with the delivered-order results.

Top states by payment revenue:



| State | Customers | Orders | Revenue |

|---|---:|---:|---:|

| SP | 40,301 | 41,745 | R$5,998,226.96 |

| RJ | 12,384 | 12,852 | R$2,144,379.69 |

| MG | 11,259 | 11,635 | R$1,872,257.26 |



**Insight:**  

São Paulo leads in customer count, order volume, and payment revenue among the analyzed states.



### 4.15 Product Price vs Freight Analysis



Compared product prices and freight values across 74 product categories.



Highest freight-to-price ratios included:



- casa_conforto_2: 53.97%

- flores: 44.04%

- moveis_colchao_e_estofado: 36.58%


This analysis includes product items from delivered orders only.



**Insight:**  

Freight represents a relatively high proportion of product price in some categories. This may affect the overall cost perceived by customers.



### 4.16 Order Purchase Hour Analysis



- Busiest purchase hour: 16:00

- Orders at 16:00: 6,675

- Share of orders: 6.71%

- Lowest purchase hour: 05:00

- Orders at 05:00: 188

- Highest revenue hour: 14:00

- Revenue at 14:00: R$1,109,777.98


The analysis includes orders across all available order statuses with a valid purchase timestamp and recorded payment data.



**Insight:**  

Purchase activity varies by hour. The 16:00 period had the highest order volume, while 14:00 generated the highest revenue.



### 4.17 Weekday Order Analysis



- Busiest day: Monday

- Monday orders: 16,196

- Monday order share: 16.29%

- Lowest order volume: Saturday

- Saturday orders: 10,887

- Highest average order value: Friday

- Friday average order value: R$163.37


The analysis includes orders across all available order statuses with a valid purchase timestamp and recorded payment data.



**Insight:**  

Order volume and average order value vary by weekday. Monday recorded the highest order volume, while Friday had the highest average order value.



### 4.18 Monthly Customer Acquisition



Used first-purchase dates to identify newly acquired customers by month.



- Highest customer acquisition month: November 2017

- New customers: 7,304

- January 2018: 7,025 new customers

- March 2018: 6,965 new customers



Customer acquisition is based on each customer's first recorded purchase month. Orders across all available statuses are included, and orders without recorded payment data are assigned a payment value of zero.

The export contains 96,374 first-purchase orders for 96,096 new customers. The difference of 278 orders occurs because multiple orders can share a customer’s earliest purchase timestamp; these additional orders do not represent additional customers.

**Insight:**  

November 2017 recorded the highest monthly customer acquisition in the analyzed period.



### 4.19 Customer Lifetime Value Analysis



Ranked customers by lifetime payment value.



Top customer:



- Customer ID: 0a0a92112bd4c708ca5fde585afaa872

- Orders: 1

- Lifetime payment value: R$13,664.08



Lifetime payment value and order counts are calculated from recorded payment data across all available order statuses. Customers without a valid unique customer ID or recorded payment data are excluded. The exported ranking contains only the top 20 customers and does not represent the complete customer population.

**Insight:**  

Lifetime value ranking identifies customers with the highest cumulative payment contribution.



### 4.20 High-Value Customer Segmentation



Customer segments were defined using lifetime payment value:



- Low Value: Below R$100

- Medium Value: R$100 to below R$500

- High Value: R$500 or above



| Segment | Customers | Revenue | Customer Share |

|---|---:|---:|---:|

| High Value | 4,489 | R$4,174,553.26 | 4.67% |

| Medium Value | 47,216 | R$9,154,175.65 | 49.13% |

| Low Value | 44,390 | R$2,680,143.21 | 46.19% |



Customer segments are based on recorded lifetime payment value across all available order statuses. Customers without a valid unique customer ID or recorded payment data are excluded.

**Insight:**  

High Value customers represent only 4.67% of customers but contribute 26.08% of total payment revenue.



### 4.21 Customer Segment Order Behavior



| Segment | Customers | Orders | Average Orders per Customer |

|---|---:|---:|---:|

| High Value | 4,489 | 5,054 | 1.13 |

| Medium Value | 47,216 | 49,696 | 1.05 |

| Low Value | 44,390 | 44,690 | 1.01 |



The analysis includes customers with a valid unique customer ID and orders with recorded payment data across all available order statuses.

**Insight:**  

High Value customers have the highest average order frequency among the three segments.



### 4.22 Customer Segment Revenue Contribution



| Segment | Revenue | Revenue Share |

|---|---:|---:|

| High Value | R$4,174,553.26 | 26.08% |

| Medium Value | R$9,154,175.65 | 57.18% |

| Low Value | R$2,680,143.21 | 16.74% |



Revenue contribution is calculated from recorded payment data for customers with a valid unique customer ID, across all available order statuses.

**Insight:**  

Medium Value customers generate the largest revenue contribution, while High Value customers generate a disproportionately large share relative to their customer count.



### 4.23 Customer Segment Repeat Purchase Analysis



| Segment | Repeat Customers | Repeat Purchase Rate |

|---|---:|---:|

| High Value | 398 | 8.87% |

| Medium Value | 2,307 | 4.89% |

| Low Value | 292 | 0.66% |



Repeat purchase rates are calculated for customers with a valid unique customer ID, based on orders with recorded payment data across all available order statuses.

**Insight:**  

High Value customers have the highest repeat purchase rate, while Low Value customers have the lowest.



### 4.24 Customer Segment Average Order Value



| Segment | Average Order Value |

|---|---:|

| High Value | R$825.99 |

| Medium Value | R$184.20 |

| Low Value | R$59.97 |



Average order values are calculated from recorded payment data for customers with a valid unique customer ID, across all available order statuses. Customer segments are based on lifetime payment value.

**Insight:**  

High Value customers have a substantially higher average order value than the other segments.



### 4.25 Customer Segment Monthly Revenue Trend



Analyzed monthly revenue contribution from High, Medium, and Low Value customers.



Example — November 2017:



- High Value: R$302,919.00

- Medium Value: R$686,750.20

- Low Value: R$205,213.60



Monthly revenue is calculated from recorded payment data for customers with a valid unique customer ID, grouped by order purchase month and customer lifetime value segment. All available order statuses are included.

**Insight:**  

Monthly segmentation makes it possible to compare how each customer value group contributes to revenue over time.



### 4.26 Customer Segment Monthly Revenue Growth



Used LAG() partitioned by customer segment to compare revenue growth between available months.



November 2017 growth:



- High Value: 30.18%

- Medium Value: 62.68%

- Low Value: 64.38%



December 2017 growth:



- High Value: -37.03%

- Medium Value: -21.94%

- Low Value: -26.15%



Revenue growth is calculated against the previous available month within each customer segment, which may not be the immediately preceding calendar month. The analysis uses recorded payment data for customers with a valid unique customer ID across all available order statuses. Months with no previous revenue or a zero previous-month value return NULL growth.

**Insight:**  

Monthly revenue growth differs across customer segments. Comparing the segments helps identify which groups contribute most to monthly revenue changes.



### 4.27 Customer Segment Order Frequency Distribution

The following table shows the distribution of customers by order frequency within each customer value segment.

| Customer Segment | Order Frequency | Customers | Segment Share | Average Orders per Customer |
|---|---|---:|---:|---:|
| High Value | 1 Order | 4,091 | 91.13% | 1.00 |
| High Value | 2 Orders | 305 | 6.79% | 2.00 |
| High Value | 3 Orders | 61 | 1.36% | 3.00 |
| High Value | 4+ Orders | 32 | 0.71% | 5.31 |
| Medium Value | 1 Order | 44,909 | 95.11% | 1.00 |
| Medium Value | 2 Orders | 2,155 | 4.56% | 2.00 |
| Medium Value | 3 Orders | 136 | 0.29% | 3.00 |
| Medium Value | 4+ Orders | 16 | 0.03% | 4.31 |
| Low Value | 1 Order | 44,098 | 99.34% | 1.00 |
| Low Value | 2 Orders | 285 | 0.64% | 2.00 |
| Low Value | 3 Orders | 6 | 0.01% | 3.00 |
| Low Value | 4+ Orders | 1 | 0.00% | 4.00 |

The analysis includes customers with a valid unique customer ID and recorded payment data across all available order statuses. Customer percentages are calculated within each value segment, and order frequency is based on distinct orders.

**Insight:**

High Value customers have a greater representation in repeat-order groups than Medium and Low Value customers. The majority of Medium and Low Value customers placed only one order.

### 4.28 Customer Segment Geographic Analysis



Analyzed customer value segments across Brazilian states.



São Paulo results:



| Segment | Customers | Revenue |

|---|---:|---:|

| High Value | 1,540 | R$1,381,086.12 |

| Medium Value | 17,926 | R$3,412,725.92 |

| Low Value | 20,835 | R$1,204,414.92 |

The analysis covers all 27 Brazilian state codes represented in the dataset and includes customers with a valid unique customer ID and recorded payment data across all available order statuses. Records with a null customer state are excluded. The table highlights São Paulo, while the exported results contain the state-level breakdown for all included states.



**Insight:**  

São Paulo has the largest customer base and revenue across the analyzed segments.



### 4.29 Customer Segment Payment Type Analysis



Credit card revenue by customer segment:



| Segment | Credit Card Revenue |

|---|---:|

| High Value | R$3,363,969.56 |

| Medium Value | R$7,223,097.84 |

| Low Value | R$1,955,016.79 |



The analysis includes customers with a valid unique customer ID and recorded payment data across all available order statuses. Payment methods are grouped by order, and revenue is calculated from recorded payment values.

**Insight:**  

Credit cards generate the highest payment revenue across all three customer value segments.



### 4.30 Customer Segment Payment Revenue Share

The table below shows each payment method's share of total payment revenue within its customer value segment.

| Customer Segment | Payment Method | Payment Revenue | Segment Payment Revenue | Revenue Share |
|---|---|---:|---:|---:|
| High Value | Credit Card | R$3,363,969.56 | R$4,174,553.26 | 80.58% |
| High Value | Boleto | R$683,305.39 | R$4,174,553.26 | 16.37% |
| High Value | Voucher | R$73,851.10 | R$4,174,553.26 | 1.77% |
| High Value | Debit Card | R$53,427.21 | R$4,174,553.26 | 1.28% |
| Medium Value | Credit Card | R$7,223,097.84 | R$9,154,175.65 | 78.90% |
| Medium Value | Boleto | R$1,603,456.32 | R$9,154,175.65 | 17.52% |
| Medium Value | Voucher | R$209,736.57 | R$9,154,175.65 | 2.29% |
| Medium Value | Debit Card | R$117,884.92 | R$9,154,175.65 | 1.29% |
| Low Value | Credit Card | R$1,955,016.79 | R$2,680,143.21 | 72.94% |
| Low Value | Boleto | R$582,599.56 | R$2,680,143.21 | 21.74% |
| Low Value | Voucher | R$95,849.20 | R$2,680,143.21 | 3.58% |
| Low Value | Debit Card | R$46,677.66 | R$2,680,143.21 | 1.74% |
| Low Value | Not Defined | R$0.00 | R$2,680,143.21 | 0.00% |

**Insight:**

Credit cards account for the largest share of payment revenue across all three customer segments. Boleto has a higher revenue share among Low Value customers, while voucher revenue share is also higher in this segment.

---



## 5. Key Business Insights



The combined analysis highlights the following findings:



1. Total payment revenue reached R$16,008,872.12.

2. Credit cards were the leading payment method by revenue.

3. November 2017 recorded the highest monthly revenue.

4. São Paulo was the leading state by revenue.

5. The beleza_saude category generated the highest product revenue.

6. Repeat customers represented only 3.12% of the customer base in the retention analysis.

7. High Value customers contributed 26.08% of revenue despite representing 4.67% of customers.

8. High Value customers had the highest repeat purchase rate.

9. Monday recorded the highest order volume.

10. The 16:00 hour recorded the highest purchase volume.

11. Single-installment payments were the most common installment pattern.

12. Some product categories had relatively high freight-to-price ratios.



## 6. SQL Concepts Applied



The project demonstrates practical use of:



- SELECT, WHERE, ORDER BY

- GROUP BY and HAVING

- INNER JOIN and LEFT JOIN

- Common Table Expressions (CTEs)

- Aggregate functions

- CASE expressions

- Subqueries

- Window functions

- ROW_NUMBER()

- RANK() and DENSE_RANK()

- LAG()

- NTILE()

- SUM() OVER()

- AVG() OVER()

- Conditional aggregation

- Date and time functions

- Customer segmentation

- Cohort analysis

- RFM analysis

- Revenue growth calculations



## 7. Methodology and Important Notes



1. Customer-level analysis uses `customer_unique_id` to identify customers across multiple orders.

2. Payment revenue is calculated from payment records and should not be confused with product item revenue.

3. Product revenue analysis uses order-item price values; freight is analyzed separately.

4. Customer value segments use lifetime payment value thresholds: below R$100, R$100 to below R$500, and R$500 or above.

5. Some analyses use inner joins to focus on orders with payment records. Consequently, customer counts can vary slightly across analyses depending on the population and filtering criteria.

6. Delivery analysis includes delivered orders with available delivery and estimated delivery dates.

7. Monthly growth calculations using LAG() compare with the previous available month in the result set, which may not always be the immediately preceding calendar month.

8. The final months of the dataset may be incomplete. Low revenue in those periods should not automatically be interpreted as a confirmed business decline.

9. Hour and weekday analyses use the original order purchase timestamps from the source dataset without timezone conversion.

10. Percentages may differ slightly from 100% because of rounding.



## 8. Project Results and Deliverables



| Deliverable | Status |
|---|---|
| Database Setup | Completed |
| Data Cleaning | Completed |
| Analytical Views | 12 Created and Verified |
| Core Business Analysis | 12 Scripts Executed and Verified |
| Additional Business Analysis | 6 Additional Tracked SQL Scripts |
| Business Analysis Results | 12 CSV Files Exported |
| Advanced Analysis | 30 Scripts Executed and Verified |
| Advanced Analysis Results | 30 CSV Files Exported and Uploaded |
| Results Documentation | Completed |
| Project Screenshots | 10 Captured and Uploaded to GitHub |
| Power BI Dashboard | Completed — 3-page dashboard created and uploaded |



**Total exported result files: 42 CSV files.**



## 9. Conclusion



The Olist Brazilian E-Commerce SQL Analysis project demonstrates how SQL can be used to transform raw e-commerce data into meaningful business insights.



Through 70 tracked SQL scripts (64 core and 6 additional), 12 analytical views, and 42 exported result files, the project examines revenue performance, customer behavior, customer retention, product categories, seller performance, geographic distribution, delivery performance, and payment revenue distribution.



The analysis highlights the importance of customer segmentation, repeat-purchase behavior, revenue contribution, and payment revenue distribution in understanding e-commerce performance.



The completed SQL analysis and documented findings provide a foundation for the final Power BI dashboard.



---



**Project:** Olist Brazilian E-Commerce SQL Analysis  

**Author:** Abdul Mueed  

**LinkedIn:** https://www.linkedin.com/in/abdulmueed298  

**Database:** MySQL 8.0

