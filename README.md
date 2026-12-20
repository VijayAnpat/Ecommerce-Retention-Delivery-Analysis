# E-Commerce Revenue, Customer Retention & Delivery Optimization

### End-to-End Data Analytics Project | Python • PostgreSQL • Power BI

## Project Overview

An end-to-end e-commerce analytics project using the **Olist Brazilian E-Commerce Public Dataset**, focused on evaluating business performance, customer retention, delivery efficiency, and customer satisfaction.

The project combines Python-based data preparation, exploratory analysis, statistical hypothesis testing, PostgreSQL business analysis, and interactive Power BI dashboards to transform transactional data into actionable business insights.

**Key objectives:**

- Analyze revenue trends, order volume, and product performance.
- Evaluate customer retention, purchasing frequency, and RFM segments.
- Identify delivery performance issues and their relationship with customer satisfaction.
- Develop evidence-based recommendations to improve operational efficiency and customer experience.

## Tools & Technologies

| Technology       | Application                                                     |
| ---------------- | --------------------------------------------------------------- |
| Python           | Pandas, NumPy, SciPy, Matplotlib, Seaborn                       |
| PostgreSQL       | Relational data modeling, advanced SQL, cohort and RFM analysis |
| Power BI         | Data modeling, DAX, interactive business dashboards             |
| Jupyter Notebook | Data profiling, cleaning, EDA, statistical analysis             |
| Git & GitHub     | Version control and project documentation                       |
| PowerPoint / PDF | Executive presentation (planned)                                |

## Dataset

**Olist Brazilian E-Commerce Public Dataset**

[Dataset Source — Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The dataset includes approximately 100,000 e-commerce orders and nine related source tables covering customers, orders, products, payments, sellers, reviews, and geographical information.

### Dataset Tables

| Dataset                       |   Records |
| ----------------------------- | --------: |
| Customers                     |    99,441 |
| Geolocation                   | 1,000,163 |
| Order Items                   |   112,650 |
| Order Payments                |   103,886 |
| Order Reviews                 |    99,224 |
| Orders                        |    99,441 |
| Products                      |    32,951 |
| Sellers                       |     3,095 |
| Product Category Translations |        71 |

_Record counts are carried forward from the existing project documentation; the review count should be checked against the intended raw or cleaned table._

## Project Workflow

**1. Data Profiling → 2. Data Cleaning → 3. Python EDA → 4. PostgreSQL Analysis → 5. Statistical Testing → 6. Power BI Dashboards → 7. Business Recommendations**

### 1. Data Profiling & Cleaning

Profiled the nine datasets to identify missing values, duplicates, inconsistent data types, incomplete transactions, and relationship integrity issues.

Data preparation included:

- Converting timestamps into appropriate datetime formats.
- Standardizing product categories and resolving translation gaps.
- Handling missing and invalid product measurements.
- Removing exact duplicate geolocation records.
- Creating geographical lookup data using median coordinates.
- Engineering delivery-duration and late-delivery indicators.
- Creating order-level payment, product, and freight summaries.
- Aggregating reviews at the order level.
- Validating customer, order, product, and seller relationships.

**Data quality checks:**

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

SQL analysis covered:

- Revenue, order volume, and average order value.
- Monthly and year-over-year revenue trends.
- Product-category, seller, and regional performance.
- Payment method distribution.
- Customer repeat purchasing and cohort retention.
- Recency, Frequency, Monetary (RFM) segmentation.
- Delivery reliability and geographical delivery challenges.

SQL techniques included joins, CTEs, aggregations, conditional logic, and window functions.

Detailed findings are documented in [SQL Business Insights](Insights/sql_business_insights.md).

### 4. Python Statistical Analysis

Investigated whether delivery delays are associated with lower customer review scores.

Methods included:

- Independent-samples hypothesis testing.
- Confidence interval estimation.
- Effect-size analysis.
- Mann–Whitney U testing.
- Spearman rank correlation.

**Key statistical findings:**

| Metric                                                |              Result |
| ----------------------------------------------------- | ------------------: |
| Reviewed delivered orders analyzed                    |              95,824 |
| On-time deliveries analyzed                           |              89,443 |
| Late deliveries analyzed                              |               6,381 |
| Average on-time review score                          |            4.29 / 5 |
| Average late review score                             |            2.27 / 5 |
| Difference in average scores                          |         2.02 points |
| Statistical significance                              |        p &lt; 0.001 |
| Cohen's d                                             | Approximately −1.71 |
| Spearman correlation (delay severity vs review score) | Approximately −0.40 |

**Interpretation:** Late deliveries are strongly associated with lower customer satisfaction. The results are statistically significant, but observational analysis does not establish causation.

Detailed findings are documented in [Python Analysis Insights](Insights/python_analysis_insights.md).

## Power BI Dashboards

Developed a three-page interactive Power BI report to communicate the findings from Python and PostgreSQL.

**[Power BI Report File](PowerBI/Olist_Ecommerce_Analysis.pbix)**

### Dashboard 1: Executive Overview

![Executive Overview](PowerBI/Screenshots/executive-overview.png)

**Key performance indicators:**

| KPI                                               |   Result |
| ------------------------------------------------- | -------: |
| Total Revenue                                     | R$15.42M |
| Delivered Orders                                  |   96,478 |
| Average Order Value                               | R$159.85 |
| Unique Customers                                  |   93,358 |
| YoY Revenue Growth (Jan–Aug 2018 vs Jan–Aug 2017) |  143.33% |

**Visualizations:**

- Monthly Revenue Trend
- Monthly Orders Trend
- Top 10 Product Categories by Revenue
- Revenue Contribution by Product Category (Top 5 + Others)

### Dashboard 2: Customer Retention & Loyalty

![Customer Retention Dashboard](PowerBI/Screenshots/customer-retention.png)

**Key performance indicators:**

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

The RFM visualization uses customer-level segmentation exported from the original PostgreSQL analysis to preserve consistency with the SQL classification rules.

### Dashboard 3: Delivery Performance & Customer Satisfaction

![Delivery Performance Dashboard](PowerBI/Screenshots/delivery-performance.png)

**Key performance indicators:**

| KPI                                 |      Result |
| ----------------------------------- | ----------: |
| On-Time Delivery Rate               |      93.23% |
| Late Deliveries                     |       6,534 |
| Average Delay Among Late Deliveries |  10.62 days |
| Average Review Score                |    4.16 / 5 |
| On-Time vs Late Review Score Gap    | 2.02 points |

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

Average review scores also declined across progressively longer delay groups:

| Delivery Delay | Average Review Score |
| -------------- | -------------------: |
| 1–3 Days Late  |                 3.29 |
| 4–7 Days Late  |                 2.10 |
| 8–14 Days Late |                 1.68 |
| 15+ Days Late  |                 1.72 |

These results reinforce the association between delayed deliveries and negative customer experiences.

## Key Business Findings

### Revenue & Business Performance

- Delivered-order revenue totaled approximately R$15.42M.
- Revenue growth for January–August 2018 was 143.33% compared with the same period in 2017.
- Product-category performance was uneven, with leading categories contributing substantially to revenue.

### Customer Retention

- Only 3.00% of delivered-order customers purchased more than once.
- The average purchase frequency was 1.03 orders per customer.
- Cohort analysis showed limited repeat purchasing in subsequent months.
- SQL-based RFM segmentation identified valuable customer groups, including high-value one-time buyers and at-risk high-value customers.

### Delivery & Satisfaction

- Approximately 93.23% of delivered orders arrived on time.
- Late deliveries averaged 10.62 days beyond the estimated delivery date.
- Late deliveries had substantially lower average review scores.
- The increased share of 1-star reviews among late deliveries highlights an important customer-experience risk.

## Business Recommendations

**1. Improve delivery reliability**

Prioritize monitoring deliveries with elevated delay risk. Investigate seller, location, and logistics patterns associated with missed estimated delivery dates.

**2. Reduce severe delivery delays**

Establish escalation workflows for shipments approaching their promised delivery dates, with additional attention to longer delays.

**3. Strengthen customer retention**

Use customer purchasing frequency, cohort retention, and RFM segmentation to identify opportunities for relevant re-engagement and repeat-purchase campaigns.

**4. Prioritize high-value customer experience**

Monitor high-value one-time and at-risk high-value segments to identify customers who may benefit from targeted retention initiatives.

**5. Track measurable business outcomes**

Evaluate interventions using on-time delivery rate, review scores, repeat purchase rate, customer retention, and financial impact estimates.

These are analytical recommendations; their effectiveness and financial return would need to be tested before implementation.

## Project Structure

```text
Ecommerce-Retention-Delivery-Analysis/
├── Python/
│   ├── 01_data_profiling.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_exploratory_analysis.ipynb
│   └── 04_statistical_analysis.ipynb
├── SQL/
│   └── [Database scripts and business analysis queries]
├── Insights/
│   ├── python_analysis_insights.md
│   └── sql_business_insights.md
├── PowerBI/
│   ├── Olist_Ecommerce_Analysis.pbix
│   └── Screenshots/
│       ├── executive-overview.png
│       ├── customer-retention.png
│       └── delivery-performance.png
├── Presentation/
│   └── [Executive presentation — planned]
├── README.md
└── .gitignore
```

_Raw and cleaned datasets are stored locally and excluded from GitHub. Folder contents should be checked against the local project before final publishing._

## Project Status

**Current Phase: Executive Presentation & Final Portfolio Documentation**

- [x] Project setup and dataset acquisition
- [x] Python data profiling
- [x] Python data cleaning and validation
- [x] Export cleaned datasets
- [x] Python exploratory data analysis
- [x] PostgreSQL database setup and data modeling
- [x] Advanced SQL business analysis
- [x] Customer retention, cohort and RFM analysis
- [x] Python statistical hypothesis testing
- [x] Power BI dashboard development
- [x] Power BI validation and GitHub upload
- [x] Python and SQL business insights documentation
- [ ] Executive presentation
- [ ] Final project documentation and portfolio review

## Data Source

Olist Brazilian E-Commerce Public Dataset, available on [Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce).

This project is intended for educational, analytical, and portfolio demonstration purposes.
