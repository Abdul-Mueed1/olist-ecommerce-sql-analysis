# Olist Brazilian E-Commerce — Data Dictionary



## Overview



This document describes the nine CSV files included in the Olist Brazilian E-Commerce dataset. It explains the purpose of each dataset and the meaning of its columns.



**Source:** [Olist Brazilian E-Commerce Public Dataset — Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)



## 1. Customers Dataset



**File:** `olist_customers_dataset.csv`



Contains customer records and location information.



| Column | Description |

|---|---|

| `customer_id` | Unique identifier assigned to a customer record in an order. |

| `customer_unique_id` | Identifier representing the same customer across multiple orders. |

| `customer_zip_code_prefix` | Customer's postal code prefix. |

| `customer_city` | Customer's city. |

| `customer_state` | Customer's Brazilian state abbreviation. |



## 2. Geolocation Dataset



**File:** `olist_geolocation_dataset.csv`



Contains geographical coordinates and location details associated with Brazilian postal code prefixes.



| Column | Description |

|---|---|

| `geolocation_zip_code_prefix` | Postal code prefix associated with the location. |

| `geolocation_lat` | Latitude coordinate. |

| `geolocation_lng` | Longitude coordinate. |

| `geolocation_city` | City associated with the postal code prefix. |

| `geolocation_state` | Brazilian state abbreviation. |



## 3. Order Items Dataset



**File:** `olist_order_items_dataset.csv`



Contains individual product items associated with customer orders.



| Column | Description |

|---|---|

| `order_id` | Identifier of the associated order. |

| `order_item_id` | Sequential item number within an order. |

| `product_id` | Identifier of the purchased product. |

| `seller_id` | Identifier of the seller responsible for the item. |

| `shipping_limit_date` | Deadline for the seller to hand the item over for shipping. |

| `price` | Price of the product item. |

| `freight_value` | Freight or shipping charge for the item. |



## 4. Order Payments Dataset



**File:** `olist_order_payments_dataset.csv`



Contains payment information associated with customer orders.



| Column | Description |

|---|---|

| `order_id` | Identifier of the associated order. |

| `payment_sequential` | Sequential number of the payment method within an order. |

| `payment_type` | Payment method used, such as credit card, boleto, or voucher. |

| `payment_installments` | Number of installments selected for the payment. |

| `payment_value` | Value recorded for the payment transaction. |



## 5. Order Reviews Dataset



**File:** `olist_order_reviews_dataset.csv`



Contains customer feedback and review information about orders.



| Column | Description |

|---|---|

| `review_id` | Review identifier assigned to a review record; repeated identifiers occur in the source dataset. |

| `order_id` | Identifier of the reviewed order. |

| `review_score` | Customer review score. |

| `review_comment_title` | Title of the review, when provided. |

| `review_comment_message` | Review message written by the customer, when provided. |

| `review_creation_date` | Date when the review survey was created. |

| `review_answer_timestamp` | Timestamp when the customer submitted the review response. |



## 6. Orders Dataset



**File:** `olist_orders_dataset.csv`



Contains order-level information, order statuses, and important timestamps.



| Column | Description |

|---|---|

| `order_id` | Unique identifier of an order. |

| `customer_id` | Identifier of the customer record associated with the order. |

| `order_status` | Recorded status of the order in the dataset (e.g., delivered, shipped, canceled, or unavailable). |

| `order_purchase_timestamp` | Timestamp when the order was placed. |

| `order_approved_at` | Timestamp when the order payment was approved. |

| `order_delivered_carrier_date` | Timestamp when the order was handed over to the carrier. |

| `order_delivered_customer_date` | Timestamp when the order was delivered to the customer. |

| `order_estimated_delivery_date` | Estimated delivery date provided for the order. |



## 7. Products Dataset



**File:** `olist_products_dataset.csv`



Contains product attributes, descriptions, and physical dimensions.



| Column | Description |

|---|---|

| `product_id` | Unique identifier of a product. |

| `product_category_name` | Original product category name in Portuguese. |

| `product_name_lenght` | Length of the product name. |

| `product_description_lenght` | Length of the product description. |

| `product_photos_qty` | Number of photos associated with the product. |

| `product_weight_g` | Product weight in grams. |

| `product_length_cm` | Product length in centimeters. |

| `product_height_cm` | Product height in centimeters. |

| `product_width_cm` | Product width in centimeters. |



**Note:** The column names `product_name_lenght` and `product_description_lenght` retain the original spelling used in the source dataset.



## 8. Sellers Dataset



**File:** `olist_sellers_dataset.csv`



Contains seller identification and location information.



| Column | Description |

|---|---|

| `seller_id` | Unique identifier of a seller. |

| `seller_zip_code_prefix` | Seller's postal code prefix. |

| `seller_city` | Seller's city. |

| `seller_state` | Brazilian state abbreviation. |



## 9. Product Category Translation Dataset



**File:** `product_category_name_translation.csv`



Maps original Portuguese product category names to English translations.

**Coverage note:** The translation file contains 71 unique category mappings. Two non-null product categories in the products dataset (`pc_gamer` and `portateis_cozinha_e_preparadores_de_alimentos`) have no corresponding English translation. Some products also have a null category.



| Column | Description |

|---|---|

| `product_category_name` | Original product category name in Portuguese. |

| `product_category_name_english` | English translation of the product category name. |



## Dataset Relationships



The following identifiers are useful when connecting the datasets:



- `customer_id`: Connects customers with their orders.

- `customer_unique_id`: Identifies the same customer across multiple customer records.

- `order_id`: Connects orders with order items, payments, and reviews.

- `product_id`: Connects order items with products.

- `seller_id`: Connects order items with sellers.

- `product_category_name`: Connects products with category translations.

- `geolocation_zip_code_prefix`: Supports location-based analysis using postal code prefixes.



## Important Notes



- The dataset represents a Brazilian e-commerce marketplace.

- Monetary values are recorded in Brazilian Real (R$).

- Product weight is measured in grams.

- Product dimensions are measured in centimeters.

- Postal code prefixes and geographic records may require cleaning and validation before analysis.

- The source column names are documented as provided, including original spelling.



---



**Documentation status:** Prepared from the column headers of the nine source CSV files.

