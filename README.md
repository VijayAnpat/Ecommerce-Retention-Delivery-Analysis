# E-Commerce Revenue, Customer Retention & Delivery Optimization

### End-to-End Data Analytics Project | Python • PostgreSQL • Power BI

## Project Overview

An end-to-end e-commerce analytics project using the **Olist Brazilian E-Commerce Public Dataset**, focused on analyzing revenue performance, customer retention, delivery efficiency, and customer satisfaction.

The project combines Python-based data preparation, exploratory data analysis, statistical hypothesis testing, PostgreSQL business analysis, and interactive Power BI dashboards to transform transactional data into actionable business insights.

**Key Objectives:**

- Analyze revenue trends, order volume, and product performance.
- Evaluate customer retention, purchasing frequency, and RFM segmentation.
- Investigate delivery performance and its relationship with customer satisfaction.
- Identify business opportunities and recommend data-driven improvements.

## Tools & Technologies

| Technology       | Application                                                     |
| ---------------- | --------------------------------------------------------------- |
| Python           | Pandas, NumPy, SciPy, Matplotlib, Seaborn                       |
| PostgreSQL       | Relational data modeling, advanced SQL, cohort and RFM analysis |
| Power BI         | Data modeling, DAX, interactive business dashboards             |
| Jupyter Notebook | Data profiling, cleaning, EDA, statistical analysis             |
| Git & GitHub     | Version control and project documentation                       |
| PowerPoint / PDF | Executive presentation and business recommendations             |

## Dataset

**Olist Brazilian E-Commerce Public Dataset**

[Dataset Source — Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The dataset contains approximately 100,000 e-commerce orders across nine related tables covering customers, orders, products, payments, sellers, reviews, and geographical information.

### Dataset Tables

| Dataset                       |   Records |
| ----------------------------- | --------: |
| Customers                     |    99,441 |
| Geolocation                   | 1,000,163 |
| Order Items                   |   112,650 |
| Order Payments                |   103,886 |
| Order Reviews                 |   104,719 |
| Orders                        |    99,441 |
| Products                      |    32,951 |
| Sellers                       |     3,095 |
| Product Category Translations |        71 |

_Counts refer to the original source CSV files before cleaning and aggregation._

## Project Workflow

**Data Profiling → Data Cleaning → Python EDA → PostgreSQL Analysis → Statistical Testing → Power BI Dashboards → Business Recommendations → Executive Presentation**

### 1. Data Profiling & Cleaning

Profiled the nine datasets to identify missing values, duplicates, inconsistent data types, incomplete transactions, and relationship integrity issues.

**Data Preparation:**

- Converted timestamps into appropriate datetime formats.
- Standardized product categories and resolved translation gaps.
- Handled missing and invalid product measurements.
- Removed exact duplicate geolocation records.
- Created geographical lookup data using median coordinates.
- Engineered delivery-duration and late-delivery indicators.
- Created order-level payment, product, and freight summaries.
- Aggregated reviews at the order level.
- Validated customer, order, product, and seller relationships.

**Data Quality Checks:**

- Preserved all 99,441 orders.
- Verified unique order identifiers.
- Identified 775 orders without associated order items.
- Identified one order without payment information.
- Flagged 303 orders with payment discrepancies greater than R$0.01.
- Removed 261,831 duplicate geolocation records.
- Verified cleaned CSV exports and row counts.

Nine cleaned datasets were prepared for PostgreSQL analysis. Raw and cleaned data are excluded from the repository through `.gitignore`.

### 2. Python Exploratory Data Analysis

Performed exploratory analysis to investigate:

- Monthly revenue and order patterns.
- Customer purchasing frequency and repeat purchases.
- Product and category performance.
- Delivery duration and delay severity.
- Review score distributions.
- Associations between delivery delays and customer satisfaction.

Used Pandas and NumPy for analytical calculations, with Matplotlib and Seaborn for data visualization.

### 3. PostgreSQL Business Analysis

Built a relational PostgreSQL database using the cleaned datasets.

**SQL Analysis Covered:**

- Revenue, order volume, and average order value.
- Monthly and year-over-year revenue trends.
- Product-category, seller, and regional performance.
- Payment method distribution.
- Customer repeat purchasing and cohort retention.
- Recency, Frequency, Monetary (RFM) segmentation.
- Delivery reliability and geographical delivery challenges.

**SQL Techniques:** Joins, CTEs, aggregations, conditional logic, subqueries, and window functions.

Detailed findings are documented in [SQL Business Insights](Insights/sql_business_insights.md).

### 4. Python Statistical Analysis

Investigated whether delivery delays are associated with lower customer review scores.

**Statistical Methods:**

- Independent-samples hypothesis testing.
- Confidence interval estimation.
- Effect-size analysis.
- Mann–Whitney U testing.
- Spearman rank correlation.

**Key Statistical Findings:**

| Metric                                                 |              Result |
| ------------------------------------------------------ | ------------------: |
| Reviewed delivered orders analyzed                     |              95,824 |
| On-time deliveries analyzed                            |              89,443 |
| Late deliveries analyzed                               |               6,381 |
| Average on-time review score                           |            4.29 / 5 |
| Average late review score                              |            2.27 / 5 |
| Difference in average scores                           |         2.02 points |
| Statistical significance                               |        p &lt; 0.001 |
| Cohen's d                                              | Approximately −1.71 |
| Spearman correlation (delay severity vs. review score) | Approximately −0.40 |

**Interpretation:** Late deliveries are strongly associated with lower customer satisfaction. The results are statistically significant, but observational analysis does not establish causation.

Detailed findings are documented in [Python Analysis Insights](Insights/python_analysis_insights.md).

## Power BI Dashboards

Developed a three-page interactive Power BI report to communicate findings from Python and PostgreSQL.

**[View Power BI Report File](PowerBI/Olist_Ecommerce_Analysis.pbix)**

### Dashboard 1: Executive Overview

![Executive Overview](PowerBI/Screenshots/executive-overview.png)

**Key Performance Indicators:**

| KPI                                                |   Result |
| -------------------------------------------------- | -------: |
| Total Revenue                                      | R$15.42M |
| Delivered Orders                                   |   96,478 |
| Average Order Value                                | R$159.85 |
| Unique Customers                                   |   93,358 |
| YoY Revenue Growth (Jan–Aug 2018 vs. Jan–Aug 2017) |  143.33% |

**Visualizations:**

- Monthly Revenue Trend
- Monthly Orders Trend
- Top 10 Product Categories by Revenue
- Revenue Contribution by Product Category (Top 5 + Others)

### Dashboard 2: Customer Retention & Loyalty

![Customer Retention Dashboard](PowerBI/Screenshots/customer-retention.png)

**Key Performance Indicators:**

| KPI                         | Result |
| --------------------------- | -----: |
| Total Customers             | 93,358 |
| One-Time Customers          | 90,557 |
| Repeat Customers            |  2,801 |
| Repeat Customer Rate        |  3.00% |
| Average Orders per Customer |   1.03 |

**Visualizations:**

- Monthly Returning Customers Trend
- Customer Purchase Frequency Distribution
- Monthly Customer Cohort Retention
- Revenue by RFM Customer Segment

The RFM visualization uses customer-level segmentation exported from the PostgreSQL analysis to preserve consistency with the original SQL classification rules.

### Dashboard 3: Delivery Performance & Customer Satisfaction

![Delivery Performance Dashboard](PowerBI/Screenshots/delivery-performance.png)

**Key Performance Indicators:**

| KPI                                 |      Result |
| ----------------------------------- | ----------: |
| On-Time Delivery Rate               |      93.23% |
| Late Deliveries                     |       6,534 |
| Average Delay Among Late Deliveries |  10.62 days |
| Average Review Score                |    4.16 / 5 |
| On-Time vs. Late Review Score Gap   | 2.02 points |

**Visualizations:**

- Monthly On-Time Delivery Rate
- Average Review Score by Delivery Status
- Average Review Score by Delay Severity
- Review Score Distribution by Delivery Status

### Important Delivery Insight

The Power BI analysis shows:

- **On-time deliveries:** 6.63% of review records received 1 star.
- **Late deliveries:** 53.74% of review records received 1 star.

The proportion of 1-star reviews was approximately **8.1 times higher for late deliveries** than for on-time deliveries.

Average review scores also declined across longer delay groups:

| Delivery Delay | Average Review Score |
| -------------- | -------------------: |
| 1–3 Days Late  |                 3.29 |
| 4–7 Days Late  |                 2.10 |
| 8–14 Days Late |                 1.68 |
| 15+ Days Late  |                 1.72 |

These results reinforce the association between delayed deliveries and negative customer experiences.

## Key Business Findings

### Revenue & Business Performance

- Delivered-order revenue totaled approximately **R$15.42M**.
- Revenue growth for January–August 2018 was **143.33%** compared with the same period in 2017.
- Product-category performance was uneven, with leading categories contributing substantially to revenue.

### Customer Retention

- Only **3.00%** of delivered-order customers purchased more than once.
- Average purchase frequency was **1.03 orders per customer**.
- Cohort analysis showed limited repeat purchasing in subsequent months.
- SQL-based RFM segmentation identified valuable customer groups, including high-value one-time buyers and at-risk high-value customers.

### Delivery & Customer Satisfaction

- Approximately **93.23%** of eligible delivered orders arrived on time.
- Late deliveries averaged **10.62 days** beyond the estimated delivery date.
- Average review scores were significantly lower for late deliveries.
- The share of 1-star reviews was approximately **8.1 times higher** among late deliveries.

## Business Recommendations

### 1. Improve Delivery Reliability

Prioritize monitoring deliveries with elevated delay risk. Investigate seller, location, and logistics patterns associated with missed estimated delivery dates.

### 2. Reduce Severe Delivery Delays

Establish escalation workflows for shipments approaching their promised delivery dates, with additional attention to longer delays.

### 3. Strengthen Customer Retention

Use customer purchasing frequency, cohort retention, and RFM segmentation to identify opportunities for targeted re-engagement and repeat-purchase campaigns.

### 4. Prioritize High-Value Customer Experience

Monitor high-value one-time and at-risk high-value segments to identify customers who may benefit from targeted retention initiatives.

### 5. Measure Business Outcomes

Evaluate interventions using:

- On-time delivery rate.
- Average review scores and 1-star review share.
- Repeat customer rate and cohort retention.
- Revenue uplift and operational costs.

**Business Implication:** Delivery reliability and customer retention represent important opportunities for operational improvement. Recommended interventions should be validated through controlled pilots before estimating financial returns.

## Executive Presentation

Created a 10-slide executive presentation summarizing the project's business performance, customer retention challenges, delivery findings, statistical evidence, and recommended management actions.

**Presentation Files:**

- **[View Executive Presentation (PDF)](Presentation/Olist_Executive_Insights.pdf)**
- **[Download Executive Presentation (PowerPoint)](Presentation/Olist_Executive_Insights.pptx)**

**Topics Covered:**

1. Executive Summary
2. Revenue and Business Performance
3. Customer Retention
4. RFM Customer Segmentation
5. Delivery Reliability
6. Customer Satisfaction and Statistical Evidence
7. Delivery Delay Severity
8. Business Recommendations
9. Management Decisions and Next Steps

## How to Run This Project

### Prerequisites

- Python 3.13 or a compatible version
- PostgreSQL
- Jupyter Notebook or VS Code with Jupyter support
- Power BI Desktop (for viewing the interactive dashboard)

### 1. Clone the Repository

```bash
git clone https://github.com/VijayAnpat/Ecommerce-Retention-Delivery-Analysis.git
cd Ecommerce-Retention-Delivery-Analysis
```

### 2. Set Up the Python Environment

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

### 3. Download the Dataset

Download the Olist Brazilian E-Commerce Public Dataset:

[Download Dataset from Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

Create the required data directories:

```bash
mkdir -p Data/Raw Data/Cleaned
```

Extract the nine CSV files into `Data/Raw/`.

### 4. Run Python Notebooks

Launch Jupyter:

```bash
cd Python
jupyter lab
```

Execute the notebooks in the following order:

1. `01_data_profiling.ipynb`
2. `02_data_cleaning.ipynb`
3. `03_exploratory_data_analysis.ipynb`
4. `04_statistical_analysis.ipynb`

The cleaning notebook prepares datasets for subsequent analysis and database loading.

### 5. Set Up PostgreSQL

Create a PostgreSQL database named `olist_ecommerce`.

Run the SQL workflow in the following order:

1. Execute `SQL/01_create_tables.sql` to create the database tables.
2. Import the cleaned CSV datasets.
3. Execute `SQL/02_add_constraints.sql` to apply relationship constraints.
4. Execute `SQL/03_data_validation.sql` to validate the data.
5. Execute `SQL/04_business_analysis.sql` to perform business analysis.

Refer to `SQL/README.md` for additional database setup details.

### 6. Explore the Results

- **Power BI:** Open `PowerBI/Olist_Ecommerce_Analysis.pbix`.
- **Business Insights:** Review the `Insights/` directory.
- **Executive Presentation:** Review the `Presentation/` directory.

**Note:** Raw and cleaned datasets are excluded from GitHub and must be prepared locally.

## Project Structure

```text
Ecommerce-Retention-Delivery-Analysis/
│
├── Python/
│   ├── 01_data_profiling.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_exploratory_data_analysis.ipynb
│   └── 04_statistical_analysis.ipynb
│
├── SQL/
│   ├── 01_create_tables.sql
│   ├── 02_add_constraints.sql
│   ├── 03_data_validation.sql
│   ├── 04_business_analysis.sql
│   └── README.md
│
├── Insights/
│   ├── python_analysis_insights.md
│   └── sql_business_insights.md
│
├── PowerBI/
│   ├── Olist_Ecommerce_Analysis.pbix
│   └── Screenshots/
│       ├── executive-overview.png
│       ├── customer-retention.png
│       └── delivery-performance.png
│
├── Presentation/
│   ├── Olist_Executive_Insights.pptx
│   └── Olist_Executive_Insights.pdf
│
├── requirements.txt
├── README.md
└── .gitignore
```

_Raw and cleaned datasets are stored locally and excluded from GitHub._

## Data Source

**Olist Brazilian E-Commerce Public Dataset**

[View Dataset on Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

This project is intended for educational, analytical, and portfolio demonstration purposes.
