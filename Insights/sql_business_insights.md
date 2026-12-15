# SQL Business Insights & Recommendations

**Project:** Olist E-Commerce Revenue, Customer Retention & Delivery Optimization  
**Database:** PostgreSQL — `olist_ecommerce`  
**Dataset:** Brazilian E-Commerce Public Dataset by Olist

## 1. Executive Summary

This analysis evaluates e-commerce revenue performance, customer purchasing behavior, retention, delivery reliability, and customer satisfaction.

The PostgreSQL analysis identified three important business opportunities:

1. **Improve customer retention:** Repeat purchasing is relatively uncommon, suggesting opportunities to test targeted second-purchase and re-engagement campaigns.
2. **Improve delivery reliability:** Late deliveries are strongly associated with lower customer review scores.
3. **Investigate shipping handover delays:** Orders taking longer to reach carriers have higher observed late-delivery rates.

The findings support prioritizing operational investigation and controlled experiments rather than assuming that observed associations are causal.

---

## 2. Revenue Performance

### Key Findings

| Metric                               |          Result |
| ------------------------------------ | --------------: |
| Delivered Orders                     |          96,478 |
| Total Recorded Revenue               | R$15,422,461.77 |
| Average Order Value                  |        R$159.86 |
| January–August 2017 Revenue          |  R$3,473,862.76 |
| January–August 2018 Revenue          |  R$8,452,975.20 |
| Comparable-Period YoY Revenue Growth |         143.33% |
| Comparable-Period YoY Order Growth   |         139.94% |

### Business Interpretation

Revenue increased substantially between the January–August periods of 2017 and 2018.

Order growth accounted for most of this increase, while average order value increased by approximately 1.41%.

The comparison uses matching months because the dataset does not contain complete calendar years for both periods.

### Recommendation

Monitor revenue growth alongside order volume and average order value to distinguish between improvements driven by more transactions and improvements driven by higher spending per transaction.

---

## 3. Product Category Performance

### Key Findings

| Product Category  |   Item Revenue |
| ----------------- | -------------: |
| Health & Beauty   | R$1,233,131.72 |
| Watches & Gifts   | R$1,166,176.98 |
| Bed, Bath & Table | R$1,023,434.76 |

- The top three product categories contributed approximately **25.89%** of total product-category revenue.
- The top ten categories contributed approximately **62.43%**.
- Watches & Gifts generated approximately R$212.23 in product revenue per order containing that category, compared with R$110.38 for Bed, Bath & Table.

### Business Interpretation

Revenue is concentrated in a relatively small number of product categories.

However, category revenue and order-level payment revenue are different metrics. Category revenue is calculated from item prices, while order revenue is based on recorded payments.

### Recommendation

Use category-level revenue, order counts, and revenue per containing order to evaluate merchandising and promotional opportunities.

---

## 4. Customer Retention Analysis

### Key Findings

| Metric                                   |     Result |
| ---------------------------------------- | ---------: |
| Unique Customers — All Order Statuses    |     96,096 |
| One-Time Customers                       |     93,099 |
| Repeat Customers                         |      2,997 |
| Overall Repeat Customer Rate             |      3.12% |
| Average Time to Second Delivered Order\* | 89.27 days |
| Median Time to Second Delivered Order\*  | 41.05 days |

_Time-to-second-purchase calculations use customers with two strictly ordered delivered purchase timestamps._

### 90-Day Repeat Purchase Analysis

| First-Purchase Year | Eligible Customers | Repeated Within 90 Days | Repeat Rate |
| ------------------- | -----------------: | ----------------------: | ----------: |
| 2016                |                264 |                       4 |       1.52% |
| 2017                |             42,131 |                     886 |       2.10% |
| 2018                |             32,925 |                     612 |       1.86% |

The analysis includes only customers with sufficient observable follow-up time.

### Monthly Cohort Retention

Examples of month-one delivered-purchase retention:

| Acquisition Cohort | Cohort Size | Month-One Retention |
| ------------------ | ----------: | ------------------: |
| January 2017       |         717 |               0.28% |
| April 2017         |       2,256 |               0.62% |
| August 2017        |       4,057 |               0.69% |
| October 2017       |       4,328 |               0.72% |
| January 2018       |       6,842 |               0.34% |
| April 2018         |       6,582 |               0.59% |

Monthly cohort retention measures purchases in each individual calendar month following a customer's first delivered-purchase month. It is not cumulative retention.

### Business Interpretation

A small percentage of customers return for additional purchases.

Monthly cohort analysis also reveals that repeat-purchase activity varies across acquisition cohorts and does not necessarily decrease monotonically from month to month.

### Recommendation

Test personalized second-purchase campaigns, customer re-engagement strategies, and category-specific promotions. Evaluate campaign performance using controlled experiments and incremental repeat-purchase rates.

---

## 5. RFM Customer Segmentation

Customers were segmented based on Recency, Frequency, and Monetary scores.

### Segment Performance

| Customer Segment    | Customers | Recorded Revenue | Avg Customer Value |
| ------------------- | --------: | ---------------: | -----------------: |
| Other Customers     |    62,401 |   R$5,973,734.31 |            R$95.73 |
| At-Risk High-Value  |    14,514 |   R$4,502,242.69 |           R$310.20 |
| High-Value One-Time |    14,394 |   R$4,349,731.77 |           R$302.19 |
| Champions           |       983 |     R$366,574.84 |           R$372.91 |
| Loyal Customers     |     1,066 |     R$230,178.16 |           R$215.93 |

### Key Findings

- At-Risk High-Value customers contributed approximately **29.19%** of recorded revenue.
- High-Value One-Time customers contributed approximately **28.20%**.
- Champions had the highest average customer value at **R$372.91**.
- High spending does not necessarily indicate frequent purchasing.

### Business Interpretation

The segmentation reveals groups with different historical purchasing patterns and potential engagement needs.

The label _At-Risk_ reflects low recency scores within the historical dataset; it does not establish actual customer churn.

### Recommendations

- **Champions:** Test loyalty and recognition programs.
- **At-Risk High-Value:** Test targeted re-engagement campaigns.
- **High-Value One-Time:** Test second-purchase incentives.
- **Loyal Customers:** Explore relevant cross-selling opportunities.

Measure any campaign's incremental contribution rather than assuming the recommendations will increase revenue.

---

## 6. Delivery Performance and Customer Satisfaction

### Overall Delivery Performance

| Metric                    |     Result |
| ------------------------- | ---------: |
| Valid Deliveries Analyzed |     96,470 |
| Late Deliveries           |      6,534 |
| On-Time Deliveries        |     89,936 |
| Late-Delivery Rate        |      6.77% |
| Average Delivery Duration | 12.56 days |

### Review Score Comparison

| Delivery Status | Reviewed Orders | Avg Review Score | Low Review Rate (1–2 Stars) |
| --------------- | --------------: | ---------------: | --------------------------: |
| On Time         |          89,443 |             4.29 |                       9.23% |
| Late            |           6,381 |             2.27 |                      62.36% |

### Business Interpretation

Late deliveries are associated with substantially worse customer reviews.

The observed average review-score difference is approximately **2.02 points**.

Additionally, low review scores are much more common among late deliveries.

This is an observational relationship and does not independently establish causation.

### Recommendation

Monitor late-delivery rates and review outcomes together, prioritize identifying recurring delay patterns, and investigate customer experience improvements.

---

## 7. Geographic Delivery Performance

### Key Findings

- Alagoas (AL) had an observed late-delivery rate of **21.41%** among the state-level groups analyzed.
- Rio de Janeiro (RJ) had a late-delivery rate of **12.11%**, with 1,495 late orders.
- São Paulo (SP) had 1,820 late orders, representing approximately **27.85%** of all late deliveries analyzed.
- São Paulo and Rio de Janeiro together accounted for approximately **50.73%** of late deliveries.

### Selected Seller-to-Customer State Pairs

| State Pair | Associated Orders | Late Orders | Late Rate |
| ---------- | ----------------: | ----------: | --------: |
| SP → AL    |               256 |          61 |    23.83% |
| MA → SP    |               124 |          25 |    20.16% |
| SP → MA    |               493 |          94 |    19.07% |
| SP → RJ    |             8,188 |       1,152 |    14.07% |
| SP → BA    |             2,313 |         297 |    12.84% |

### Business Interpretation

Some state pairs have particularly high late-delivery rates, while others represent larger absolute numbers of affected orders.

For example, SP → AL has a higher observed delay rate, while SP → RJ has many more late orders.

Orders containing items from multiple seller states may be associated with multiple state pairs, so these are not necessarily mutually exclusive shipment counts.

### Recommendation

Prioritize logistics investigations using both late-delivery rates and affected order volumes, with particular attention to the SP → RJ combination.

---

## 8. Approval-to-Carrier Handover Analysis

### Key Findings

| Handover Time | Eligible Orders | Late Orders | Late-Delivery Rate |
| ------------- | --------------: | ----------: | -----------------: |
| Within 1 day  |          27,795 |       1,074 |              3.86% |
| 1–3 days      |          36,972 |       2,106 |              5.70% |
| 3–7 days      |          23,783 |       1,931 |              8.12% |
| Over 7 days   |           6,555 |       1,398 |             21.33% |

Orders with handover times exceeding seven days had an observed late-delivery rate approximately **5.53 times** that of orders handed over within one day.

### Business Interpretation

Longer approval-to-carrier handover times are associated with higher late-delivery rates.

The metric includes the period between order approval and recorded carrier handover. It does not isolate responsibility to an individual seller or logistics provider.

### Recommendation

Introduce monitoring for extended handover durations, investigate process bottlenecks, and evaluate whether earlier escalation improves delivery performance.

---

## 9. Delivery Improvement Scenario Analysis

The analysis modeled hypothetical reductions in the late-delivery rate among orders with handover times exceeding seven days.

**Current baseline:** 6,555 eligible orders, 1,398 late deliveries, 21.33% late-delivery rate.

| Scenario  | Target Late Rate | Projected Late Orders | Potentially Avoided Late Orders |
| --------- | ---------------: | --------------------: | ------------------------------: |
| Moderate  |              18% |                 1,180 |                             218 |
| Strong    |              15% |                   983 |                             415 |
| Ambitious |              12% |                   787 |                             611 |

### Business Interpretation

Under the strong scenario, reducing the targeted group's late-delivery rate to 15% would correspond to approximately **415 fewer late orders** across the historical eligible population.

This represents an estimated **0.44 percentage-point reduction** in the late-delivery rate across all 97,105 eligible orders, assuming other groups remain unchanged.

These calculations are hypothetical scenarios, not verified operational improvements or financial savings.

### Recommendation

Use the scenarios to define potential improvement targets, then validate feasibility and effectiveness through operational testing.

---

## 10. Data Quality and Analytical Limitations

The analysis also identified:

- **775 orders without order items**, predominantly unavailable or canceled orders.
- **303 orders with flagged payment discrepancies**, with a combined absolute discrepancy of R$3,269.22.
- **One delivered order without a recorded payment**, despite having associated order items.
- Missing delivery timestamps and other completeness issues requiring careful filtering.

These discrepancies should be investigated rather than automatically classified as financial losses.

Different analyses use different eligible populations. For example:

- Overall repeat-purchase analysis includes all order statuses.
- Cohort retention and RFM analysis focus on delivered purchases.
- Review and delivery analyses require valid delivery records.
- Handover analysis additionally requires usable approval and carrier timestamps.

Therefore, results should only be compared when their definitions and denominators are compatible.

---

## 11. Final Business Recommendations

Based on the SQL findings, the primary recommendations are:

1. **Improve retention:** Test targeted campaigns for high-value one-time and historically inactive customers.
2. **Investigate delivery bottlenecks:** Examine long approval-to-carrier handover times and recurring high-delay shipping patterns.
3. **Monitor customer satisfaction:** Track review scores alongside delivery performance.
4. **Prioritize high-impact opportunities:** Consider both delay rates and affected order volumes when allocating operational resources.
5. **Validate business impact:** Use experiments and follow-up measurements before attributing improvements to any intervention.

## 12. Conclusion

The SQL analysis demonstrates how e-commerce transaction data can support decisions across revenue growth, customer retention, segmentation, and logistics operations.

The strongest findings concern low repeat purchasing, differences in customer review scores between on-time and late deliveries, and the association between extended carrier handover times and late deliveries.

These results provide a foundation for statistical hypothesis testing, interactive Power BI dashboards, and an executive business presentation.

**Source:** `SQL/04_business_analysis.sql` and `SQL/03_data_validation.sql`.
