# PostgreSQL — E-Commerce Business Analysis

## Overview

This folder contains PostgreSQL scripts for the **Olist E-Commerce Revenue, Customer Retention & Delivery Optimization** project.

The SQL analysis focuses on data quality, revenue performance, customer purchasing behavior, retention, and delivery efficiency.

The database uses cleaned and prepared Olist datasets from the Python preprocessing phase.

## Database Structure

**Database:** `olist_ecommerce`  
**Database Management System:** PostgreSQL

The database contains nine tables:

| Table                | Description                                                                     |
| -------------------- | ------------------------------------------------------------------------------- |
| `customers`          | Customer identifiers, locations, and geographic coordinates                     |
| `orders`             | Order details, timestamps, delivery metrics, and aggregated payment information |
| `order_items`        | Products, sellers, prices, and freight charges for each order                   |
| `products`           | Product categories, dimensions, and other product attributes                    |
| `sellers`            | Seller identifiers and locations                                                |
| `payments`           | Payment methods, installments, and payment values                               |
| `reviews`            | Customer review scores and feedback                                             |
| `translations`       | Portuguese-to-English product category translations                             |
| `geolocation_lookup` | ZIP-code-level geographic coordinates                                           |

## SQL Scripts

### 1. `01_create_tables.sql`

Creates the nine database tables with appropriate data types, primary keys, and initial foreign key relationships.

### 2. `02_add_constraints.sql`

Adds foreign key constraints between:

- `order_items` and `products`
- `order_items` and `sellers`

These constraints support referential integrity.

### 3. `03_data_validation.sql`

Performs database integrity and quality checks, including:

- Missing references between related tables
- Orders without order items or payment records
- Payment discrepancies
- Missing order and delivery timestamps
- Negative or unusually long delivery durations
- Late-delivery classification validation

### 4. `04_business_analysis.sql`

Contains business-focused SQL analyses across several areas.

**Revenue and Product Performance**

- Monthly and yearly revenue trends
- Year-over-year and month-over-month growth
- Average order value
- Product category revenue and contribution

**Customer Retention**

- One-time versus repeat customers
- Purchase frequency distribution
- Repeat purchasing by acquisition year
- 90-day repeat purchase analysis
- Monthly cohort retention

**Customer Segmentation**

- Recency, Frequency, and Monetary (RFM) calculations
- RFM scoring
- Customer segmentation and segment-level revenue

**Delivery Optimization**

- Late-delivery rates by geographic location
- Delivery delays and customer review scores
- Seller and state-to-state shipping performance
- Order approval-to-carrier handover analysis
- Delivery improvement scenario modeling

## SQL Techniques Demonstrated

- `INNER JOIN` and `LEFT JOIN`
- Common Table Expressions (CTEs)
- Aggregations and conditional aggregations
- `GROUP BY` and `HAVING`
- Window functions such as `LAG()`, `ROW_NUMBER()`, and `NTILE()`
- Date and timestamp calculations
- `CASE` expressions
- `FILTER` clauses
- `NULLIF()` and `COALESCE()`
- Subqueries and customer-level metrics

## Execution Order

1. Create the PostgreSQL database `olist_ecommerce`.
2. Run `01_create_tables.sql`.
3. Import the cleaned CSV datasets into their respective tables, respecting foreign key dependencies.
4. Run `02_add_constraints.sql`.
5. Run `03_data_validation.sql`.
6. Run the analyses in `04_business_analysis.sql`.

**Note:** The scripts are designed for the cleaned Olist data model used in this project. Derived columns such as `valid_delivery`, `delivery_delay_days`, `total_payment`, and `has_payment_discrepancy` were prepared during preprocessing. The SQL scripts do not independently recreate those derived columns from the original raw datasets.

## Business Objective

The goal of this analysis is to transform transactional e-commerce data into actionable insights that can support:

- Revenue performance monitoring
- Customer retention and segmentation strategies
- Delivery reliability improvements
- Customer satisfaction analysis
- Data-driven operational decision-making

Detailed analytical results and business recommendations are documented separately from the SQL scripts.
