# Python Analysis — Key Findings & Business Insights

**Project:** Olist E-Commerce Revenue, Customer Retention & Delivery Optimization  
**Tools:** Python, Pandas, NumPy, Matplotlib, Seaborn, SciPy  
**Dataset:** Brazilian E-Commerce Public Dataset by Olist

---

## 1. Executive Summary

This analysis explores e-commerce transaction data to understand data quality, customer purchasing behavior, revenue performance, delivery efficiency, and customer satisfaction.

Python was used for data profiling, cleaning, exploratory data analysis (EDA), statistical hypothesis testing, and visualization.

### Key Findings

- Customer retention is low, with approximately **3.12% of unique customers** placing more than one order.
- Late deliveries account for approximately **6.77% of valid deliveries**.
- On-time deliveries have an average review score of **4.29**, compared with **2.27** for late deliveries.
- The review-score difference is statistically significant and has a large standardized effect size.
- Among late deliveries, longer delays are moderately associated with lower review scores.

These findings suggest opportunities to investigate delivery reliability and test strategies for improving repeat purchasing.

---

## 2. Data Profiling and Quality Assessment

### Dataset Overview

The analysis began with nine Olist source datasets covering orders, customers, sellers, products, payments, reviews, order items, geolocation, and category translations.

Key source dataset sizes:

| Dataset               |   Records |
| --------------------- | --------: |
| Customers             |    99,441 |
| Orders                |    99,441 |
| Order Items           |   112,650 |
| Order Payments        |   103,886 |
| Order Reviews         |   104,719 |
| Products              |    32,951 |
| Sellers               |     3,095 |
| Geolocation           | 1,000,163 |
| Category Translations |        71 |

### Data Quality Findings

The profiling and validation work identified:

- Missing order approval and delivery timestamps.
- Orders without corresponding item records.
- Multiple review records for some orders.
- Payment-value inconsistencies requiring investigation.
- Orders with canceled, unavailable, or incomplete statuses.

In particular:

| Data Quality Metric                                    | Result |
| ------------------------------------------------------ | -----: |
| Orders without associated item records                 |    775 |
| Orders with flagged payment discrepancies              |    303 |
| Delivered orders without a customer delivery timestamp |      8 |
| Valid deliveries used in delivery analysis             | 96,470 |

### Business Interpretation

These issues demonstrate why transactional data requires validation before generating business KPIs.

For example, canceled orders should not automatically contribute to completed-order revenue, and missing delivery timestamps should not be treated as evidence of late delivery.

**Recommendation:** Maintain consistent business definitions and data quality checks across Python, PostgreSQL, and Power BI.

---

## 3. Exploratory Data Analysis

Exploratory analysis examined monthly revenue and order trends, average order value, purchasing frequency, delivery durations, and customer review patterns.

### Revenue and Purchasing Behavior

The completed analysis explored:

- Monthly order and revenue performance.
- Average order value.
- Customer purchase frequency.
- One-time versus repeat purchasing.

The overall repeat-customer rate was approximately **3.12%**, indicating that most customers made only one observed purchase.

### Business Interpretation

The low repeat-purchase rate suggests a potential opportunity to test second-purchase incentives and customer re-engagement strategies.

However, this is a historical observation. The data cannot establish whether customers continued purchasing after the available observation period.

---

## 4. Delivery Performance Analysis

### Delivery Reliability

| Metric                       |     Result |
| ---------------------------- | ---------: |
| Valid Deliveries             |     96,470 |
| On-Time Deliveries           |     89,936 |
| Late Deliveries              |      6,534 |
| Late-Delivery Rate           |      6.77% |
| Average Delivery Duration    | 12.56 days |
| Deliveries Exceeding 30 Days |      4,550 |
| Deliveries Exceeding 60 Days |        306 |
| Deliveries Exceeding 90 Days |         77 |

### Key Findings

- Most valid deliveries arrived on or before their estimated delivery date.
- Some orders experienced exceptionally long delivery durations.
- Late deliveries were associated with substantially lower review scores.

### Business Interpretation

Although late deliveries represent a minority of valid deliveries, they may be an important customer experience issue because their review outcomes differ considerably from those of on-time orders.

**Recommendation:** Track delivery reliability, review scores, and prolonged delivery durations together.

---

## 5. Statistical Hypothesis Testing

### Research Question

**Do late deliveries receive significantly lower customer review scores than on-time deliveries?**

The analysis included **95,824 reviewed orders** with valid delivery information.

### Hypotheses

**Null hypothesis (H₀):**

The population mean customer review score is equal for late and on-time deliveries.

**Alternative hypothesis (H₁):**

Late deliveries have a lower population mean customer review score than on-time deliveries.

### Descriptive Statistics

| Metric             | On-Time Deliveries | Late Deliveries |
| ------------------ | -----------------: | --------------: |
| Reviewed Orders    |             89,443 |           6,381 |
| Mean Review Score  |             4.2906 |          2.2718 |
| Standard Deviation |             1.1479 |          1.5711 |

The observed average review-score difference was **−2.0188 points**, calculated as late minus on-time.

### Welch's Independent Two-Sample t-Test

Welch's t-test was selected because the two groups had different sample sizes and standard deviations.

**Results:**

| Statistic          |     Value |
| ------------------ | --------: |
| T-statistic        | −100.7444 |
| P-value            |   < 0.001 |
| Significance Level |      0.05 |

**Conclusion:** Reject the null hypothesis. Late deliveries have significantly lower mean customer review scores.

The extremely small p-value indicates strong statistical evidence against equal population means. It does not establish causation.

---

## 6. Effect Size and Confidence Interval

### Cohen's d

**Cohen's d = −1.7096**

The negative sign indicates lower scores for late deliveries.

The absolute value indicates a very large standardized difference using conventional Cohen's d interpretation guidelines.

### 95% Confidence Interval

**Mean difference:** −2.0188

**95% confidence interval:** [−2.0580, −1.9795]

The entire interval lies below zero, providing additional evidence that the population mean review score is lower for late deliveries.

### Business Interpretation

The observed difference is not only statistically significant but also substantial in magnitude.

However, it represents an association in observational data rather than a measured causal effect of delivery delays.

---

## 7. Nonparametric Robustness Testing

Because review scores use an ordinal 1–5 scale, a Mann–Whitney U test was also conducted.

### Results

| Metric                      |        Result |
| --------------------------- | ------------: |
| Mann–Whitney U Statistic    | 103,308,952.5 |
| P-value                     |       < 0.001 |
| Common-Language Effect Size |        81.90% |

### Interpretation

The Mann–Whitney test provides strong evidence that late-delivery review scores tend to be lower.

The common-language effect size indicates that, for a randomly selected late-delivery and on-time-delivery pair, the late-delivery score is lower approximately **81.9% of the time when ties contribute half**.

This supports the conclusion from Welch's t-test without relying on the same mean-based testing approach.

---

## 8. Delivery Delay Severity and Review Scores

### Research Question

Among orders already classified as late, are longer delivery delays associated with lower review scores?

### Spearman Rank Correlation

| Metric                   |        Result |
| ------------------------ | ------------: |
| Late Deliveries Analyzed |         6,381 |
| Spearman's Rho           |       −0.4015 |
| P-value                  | 7.31 × 10⁻²⁴⁶ |

### Interpretation

The correlation indicates a moderate negative monotonic association.

Among late deliveries, longer delays tend to correspond to lower customer review scores.

The relationship is statistically significant, but other factors may influence both delivery duration and customer satisfaction.

---

## 9. Statistical Visualizations

### Delivery Delay Severity vs. Review Score

A scatter plot was created using Matplotlib and Seaborn.

The visualization showed:

- Review scores concentrated at discrete values between 1 and 5.
- Many late orders receiving low review scores.
- Some extremely long delivery delays.
- Substantial overlap between observations, making the overall association less visually obvious.

### Review Scores by Delivery Status

A box plot compared customer review-score distributions for on-time and late deliveries.

Key observations:

- On-time deliveries had a median review score of approximately 5.
- Late deliveries had a median review score of approximately 2.
- Late deliveries showed a wider spread of review scores.

These visualizations complement the statistical tests and help communicate the results to nontechnical stakeholders.

---

## 10. Business Recommendations

### Recommendation 1: Prioritize Delivery Reliability

Monitor late-delivery rates alongside customer review outcomes.

Focus on identifying recurring operational problems rather than assuming every late delivery has the same cause.

### Recommendation 2: Investigate Severe Delays

The negative Spearman correlation indicates that longer delays among late orders are associated with worse review scores.

Investigate extreme delays and consider testing earlier intervention for orders at risk of missing estimated delivery dates.

### Recommendation 3: Improve Customer Retention

With only 3.12% of customers making repeat purchases in the observed data, test second-purchase offers and targeted re-engagement campaigns.

Measure incremental repeat purchases rather than relying solely on campaign participation.

### Recommendation 4: Establish a Customer Experience Monitoring Framework

Track:

- Late-delivery rate.
- Average review score by delivery status.
- Low-review rate.
- Delivery duration distribution.
- Repeat-purchase rate.

Use these measures together to evaluate changes in operational performance and customer experience.

---

## 11. Limitations

- The dataset represents historical transactions, not current customer behavior.
- Observational analysis does not establish a causal relationship between delivery delays and review scores.
- Customer review scores are ordinal, though mean-based methods were used alongside a nonparametric robustness check.
- Missing delivery and review information can affect the eligible sample.
- Not all customers have equal observable time for repeat purchases.
- Statistical significance does not guarantee that a proposed operational change will produce a measurable business improvement.

---

## 12. Conclusion

Python analysis identified low observed repeat purchasing and a substantial relationship between delivery reliability and customer satisfaction.

The statistical investigation found that late deliveries had significantly lower customer review scores, a large standardized effect size, and a moderate negative association between delay severity and review scores among late orders.

These findings provide evidence for investigating delivery bottlenecks, monitoring customer satisfaction, and testing retention strategies.

The analysis supports the next project phase: developing interactive Power BI dashboards to communicate revenue, customer, and delivery performance.

---

## Supporting Files

- `Python/01_data_profiling.ipynb`
- `Python/03_exploratory_data_analysis.ipynb`
- `Python/04_statistical_analysis.ipynb`
- `SQL/03_data_validation.sql`
- `SQL/04_business_analysis.sql`
