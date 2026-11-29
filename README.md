# E-Commerce Revenue, Customer Retention & Delivery Optimization

## Project Overview

An end-to-end e-commerce analytics project using the Olist Brazilian E-Commerce Public Dataset.

The goal is to analyze business performance, customer retention, and delivery efficiency to identify factors associated with customer satisfaction and repeat purchases.

The project follows a complete analytics workflow involving data profiling, data cleaning, exploratory data analysis (EDA), PostgreSQL data modeling, advanced SQL analysis, statistical hypothesis testing, Power BI dashboards, and business recommendations.

## Business Questions

1. What are the revenue and order performance trends?
2. How many customers make repeat purchases?
3. Is late delivery associated with lower customer review scores?
4. Which sellers, products, and locations experience delivery challenges?
5. What could be the potential financial benefit of improving delivery performance?

## Tools & Technologies

- **Python:** Pandas, NumPy, SciPy, Matplotlib, Seaborn
- **PostgreSQL:** Data modeling and advanced SQL analysis
- **Power BI:** Interactive dashboards and business insights
- **PowerPoint/PDF:** Executive presentation
- **Git & GitHub:** Version control

## Dataset

**Olist Brazilian E-Commerce Public Dataset**

Source: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The dataset contains approximately 100,000 orders across nine related CSV files.

### Dataset Tables

| Dataset | Records |
|---------|--------:|
| Customers | 99,441 |
| Geolocation | 1,000,163 |
| Order Items | 112,650 |
| Order Payments | 103,886 |
| Order Reviews | 99,224 |
| Orders | 99,441 |
| Products | 32,951 |
| Sellers | 3,095 |
| Product Category Translations | 71 |

## Project Structure

- `Data/Raw/` – Original Olist datasets
- `Data/Cleaned/` – Cleaned datasets for analysis (excluded from Git)
- `Python/01_data_profiling.ipynb` – Data profiling and quality assessment (completed)
- `Python/02_data_cleaning.ipynb` – Data cleaning, feature engineering, and validation (completed)
- `Python/03_exploratory_analysis.ipynb` – Exploratory data analysis (planned)
- `Python/04_statistical_analysis.ipynb` – Statistical hypothesis testing (planned)
- `SQL/` – PostgreSQL database schema and business queries (planned)
- `PowerBI/` – Interactive dashboards (planned)
- `Presentation/` – Executive presentation (planned)
- `Screenshots/` – Project visuals (planned)

## Data Preparation

### Data Profiling

- Examined nine related datasets.
- Analyzed missing values, duplicate records, and column data types.
- Validated relationships between orders, customers, products, sellers, payments, and reviews.
- Investigated missing delivery dates, payment discrepancies, and incomplete product information.
- Identified data-quality issues affecting financial and delivery analysis.

### Data Cleaning

- Converted date columns into appropriate datetime formats.
- Standardized missing product categories and completed category translations.
- Handled missing and invalid product measurements.
- Removed exact duplicate geolocation records.
- Created a ZIP-code lookup table using median geographical coordinates.
- Generated delivery duration and late-delivery indicators.
- Created order-level product, freight, and payment summaries.
- Identified payment discrepancies while preserving original financial values.
- Aggregated customer reviews at the order level.
- Validated primary keys, duplicate records, and financial calculations.

### Cleaned Data Output

Nine cleaned CSV datasets were prepared for PostgreSQL:

1. `orders_cleaned.csv`
2. `customers_cleaned.csv`
3. `order_items_cleaned.csv`
4. `payments_cleaned.csv`
5. `reviews_cleaned.csv`
6. `products_cleaned.csv`
7. `sellers_cleaned.csv`
8. `translations_cleaned.csv`
9. `geolocation_lookup.csv`

All nine exported datasets were verified for file readability and matching row counts.

The cleaned datasets are excluded from GitHub through `.gitignore`.

## Data Quality & Validation

The Python data-cleaning phase included several quality checks:

- Preserved all 99,441 orders.
- Confirmed that all order IDs remain unique.
- Verified relationships between the main datasets.
- Identified 775 orders without associated order items.
- Identified one order without payment information.
- Flagged 303 orders with payment discrepancies exceeding R$0.01.
- Preserved missing review information.
- Aggregated review scores without duplicating orders.
- Removed 261,831 exact duplicate geolocation records.
- Validated exported CSV row counts.

These checks help establish a reliable foundation for subsequent SQL analysis and reporting.

## Planned Analysis

### Python Exploratory Data Analysis (EDA)

- Revenue and order trends over time
- Customer purchase frequency and repeat-purchase distribution
- Delivery duration distributions and outlier detection
- Customer review score distributions
- Relationships between delivery delays and review scores
- Visual exploration using Matplotlib and Seaborn

### PostgreSQL Business Analysis

- Monthly revenue and order trends
- Average order value
- Revenue contribution by product category
- Seller and regional performance
- Payment method distribution
- Customer retention and cohort analysis
- RFM customer segmentation
- Delivery performance by seller and location

### Python Statistical Analysis

- Compare customer review scores for on-time and late deliveries
- Formulate null and alternative hypotheses
- Perform statistical significance testing using SciPy
- Interpret results and their business implications

### Business Impact

- Identify operational improvement opportunities
- Estimate the potential financial impact of improving delivery performance
- Develop business recommendations supported by the analysis

## Project Status

**Current Phase: Python Exploratory Data Analysis**

- [x] Project setup and dataset acquisition
- [x] Python data profiling
- [x] Python data cleaning and validation
- [x] Export cleaned datasets
- [ ] Python exploratory data analysis (EDA)
- [ ] PostgreSQL database setup and data modeling
- [ ] SQL business analysis and customer retention
- [ ] Python statistical analysis and hypothesis testing
- [ ] Power BI dashboard development
- [ ] Business insights and recommendations
- [ ] Executive presentation