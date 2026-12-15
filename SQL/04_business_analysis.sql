-- ============================================
-- Olist E-Commerce Analysis
-- File: 04_business_analysis.sql
-- Database: olist_ecommerce
-- ============================================
-- Calculate monthly revenue from delivered orders
SELECT DATE_TRUNC('month', order_purchase_timestamp)::DATE AS order_month,
    COUNT(*) AS total_orders,
    ROUND(SUM(total_payment), 2) AS total_revenue
FROM orders
WHERE order_status = 'delivered'
GROUP BY DATE_TRUNC('month', order_purchase_timestamp)
ORDER BY order_month;
-- Calculate overall delivered-order performance
SELECT COUNT(*) AS total_delivered_orders,
    ROUND(SUM(total_payment), 2) AS total_revenue,
    ROUND(AVG(total_payment), 2) AS avg_order_value
FROM orders
WHERE order_status = 'delivered';
-- Calculate yearly revenue and average order value
SELECT EXTRACT(
        YEAR
        FROM order_purchase_timestamp
    )::INTEGER AS order_year,
    COUNT(*) AS total_orders,
    ROUND(SUM(total_payment), 2) AS total_revenue,
    ROUND(AVG(total_payment), 2) AS avg_order_value
FROM orders
WHERE order_status = 'delivered'
GROUP BY EXTRACT(
        YEAR
        FROM order_purchase_timestamp
    )
ORDER BY order_year;
-- Compare revenue and AOV for January to August
SELECT EXTRACT(
        YEAR
        FROM order_purchase_timestamp
    )::INTEGER AS order_year,
    COUNT(*) AS total_orders,
    ROUND(SUM(total_payment), 2) AS total_revenue,
    ROUND(AVG(total_payment), 2) AS avg_order_value
FROM orders
WHERE order_status = 'delivered'
    AND order_purchase_timestamp >= '2017-01-01'
    AND order_purchase_timestamp < '2018-09-01'
    AND EXTRACT(
        MONTH
        FROM order_purchase_timestamp
    ) BETWEEN 1 AND 8
GROUP BY EXTRACT(
        YEAR
        FROM order_purchase_timestamp
    )
ORDER BY order_year;
-- Calculate year-over-year growth for January to August
WITH YearlyPerformance AS (
    SELECT EXTRACT(
            YEAR
            FROM order_purchase_timestamp
        )::INTEGER AS order_year,
        COUNT(*) AS total_orders,
        ROUND(SUM(total_payment), 2) AS total_revenue
    FROM orders
    WHERE order_status = 'delivered'
        AND order_purchase_timestamp >= '2017-01-01'
        AND order_purchase_timestamp < '2018-09-01'
        AND EXTRACT(
            MONTH
            FROM order_purchase_timestamp
        ) BETWEEN 1 AND 8
    GROUP BY EXTRACT(
            YEAR
            FROM order_purchase_timestamp
        )
),
GrowthAnalysis AS (
    SELECT order_year,
        total_orders,
        total_revenue,
        LAG(total_orders) OVER (
            ORDER BY order_year
        ) AS previous_year_orders,
        LAG(total_revenue) OVER (
            ORDER BY order_year
        ) AS previous_year_revenue
    FROM YearlyPerformance
)
SELECT order_year,
    total_orders,
    total_revenue,
    ROUND(
        (total_orders - previous_year_orders) * 100.0 / NULLIF(previous_year_orders, 0),
        2
    ) AS order_growth_pct,
    ROUND(
        (total_revenue - previous_year_revenue) * 100.0 / NULLIF(previous_year_revenue, 0),
        2
    ) AS revenue_growth_pct
FROM GrowthAnalysis
ORDER BY order_year;
-- Calculate month-over-month revenue growth
WITH MonthlyRevenue AS (
    SELECT DATE_TRUNC('month', order_purchase_timestamp)::DATE AS order_month,
        COUNT(*) AS total_orders,
        ROUND(SUM(total_payment), 2) AS total_revenue
    FROM orders
    WHERE order_status = 'delivered'
        AND order_purchase_timestamp >= '2017-01-01'
        AND order_purchase_timestamp < '2018-09-01'
    GROUP BY DATE_TRUNC('month', order_purchase_timestamp)
),
RevenueGrowth AS (
    SELECT order_month,
        total_orders,
        total_revenue,
        LAG(total_revenue) OVER (
            ORDER BY order_month
        ) AS previous_month_revenue
    FROM MonthlyRevenue
)
SELECT order_month,
    total_orders,
    total_revenue,
    previous_month_revenue,
    ROUND(
        (total_revenue - previous_month_revenue) * 100.0 / NULLIF(previous_month_revenue, 0),
        2
    ) AS mom_revenue_growth_pct
FROM RevenueGrowth
ORDER BY order_month;
-- Analyze top 10 product categories by sales
SELECT COALESCE(
        p.product_category_name_english,
        'Unknown'
    ) AS product_category,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(oi.order_item_id * 0 + 1) AS total_order_items,
    ROUND(SUM(oi.price), 2) AS product_revenue
FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'delivered'
GROUP BY COALESCE(
        p.product_category_name_english,
        'Unknown'
    )
ORDER BY product_revenue DESC
LIMIT 10;
-- Calculate product category revenue contribution
WITH CategoryRevenue AS (
    SELECT COALESCE(
            p.product_category_name_english,
            'Unknown'
        ) AS product_category,
        COUNT(DISTINCT oi.order_id) AS total_orders,
        COUNT(*) AS total_order_items,
        SUM(oi.price) AS product_revenue
    FROM order_items oi
        JOIN orders o ON oi.order_id = o.order_id
        JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status = 'delivered'
    GROUP BY COALESCE(
            p.product_category_name_english,
            'Unknown'
        )
)
SELECT product_category,
    total_orders,
    total_order_items,
    ROUND(product_revenue, 2) AS product_revenue,
    ROUND(
        product_revenue * 100.0 / NULLIF(SUM(product_revenue) OVER (), 0),
        2
    ) AS revenue_contribution_pct
FROM CategoryRevenue
ORDER BY product_revenue DESC
LIMIT 10;
-- Calculate average product revenue per order by category
SELECT COALESCE(
        p.product_category_name_english,
        'Unknown'
    ) AS product_category,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_order_items,
    ROUND(SUM(oi.price), 2) AS product_revenue,
    ROUND(
        SUM(oi.price) / NULLIF(COUNT(DISTINCT oi.order_id), 0),
        2
    ) AS avg_revenue_per_order
FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    JOIN products p ON oi.product_id = p.product_id
WHERE o.order_status = 'delivered'
GROUP BY COALESCE(
        p.product_category_name_english,
        'Unknown'
    )
ORDER BY product_revenue DESC
LIMIT 10;
-- Identify one-time and repeat customers
WITH CustomerOrders AS (
    SELECT c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
)
SELECT COUNT(*) AS total_customers,
    COUNT(*) FILTER (
        WHERE total_orders = 1
    ) AS one_time_customers,
    COUNT(*) FILTER (
        WHERE total_orders > 1
    ) AS repeat_customers,
    ROUND(
        COUNT(*) FILTER (
            WHERE total_orders > 1
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS repeat_customer_pct
FROM CustomerOrders;
-- Analyze the number of orders placed per customer
WITH CustomerOrders AS (
    SELECT c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
)
SELECT total_orders AS orders_per_customer,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage
FROM CustomerOrders
GROUP BY total_orders
ORDER BY orders_per_customer;
-- Analyze repeat customer rates by first purchase year
WITH CustomerPurchaseHistory AS (
    SELECT c.customer_unique_id,
        MIN(o.order_purchase_timestamp) AS first_purchase_date,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
),
CustomerCohorts AS (
    SELECT EXTRACT(
            YEAR
            FROM first_purchase_date
        )::INTEGER AS first_purchase_year,
        total_orders
    FROM CustomerPurchaseHistory
)
SELECT first_purchase_year,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (
        WHERE total_orders > 1
    ) AS repeat_customers,
    ROUND(
        COUNT(*) FILTER (
            WHERE total_orders > 1
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS repeat_customer_pct
FROM CustomerCohorts
GROUP BY first_purchase_year
ORDER BY first_purchase_year;
-- Calculate 90-day repeat purchase rate by cohort year
WITH CustomerOrders AS (
    SELECT c.customer_unique_id,
        o.order_id,
        o.order_purchase_timestamp,
        ROW_NUMBER() OVER (
            PARTITION BY c.customer_unique_id
            ORDER BY o.order_purchase_timestamp,
                o.order_id
        ) AS order_rank
    FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
),
FirstAndSecondOrders AS (
    SELECT customer_unique_id,
        MAX(order_purchase_timestamp) FILTER (
            WHERE order_rank = 1
        ) AS first_purchase_date,
        MAX(order_purchase_timestamp) FILTER (
            WHERE order_rank = 2
        ) AS second_purchase_date
    FROM CustomerOrders
    GROUP BY customer_unique_id
)
SELECT EXTRACT(
        YEAR
        FROM first_purchase_date
    )::INTEGER AS cohort_year,
    COUNT(*) AS eligible_customers,
    COUNT(*) FILTER (
        WHERE second_purchase_date > first_purchase_date
            AND second_purchase_date <= first_purchase_date + INTERVAL '90 days'
    ) AS repeat_customers_90d,
    ROUND(
        COUNT(*) FILTER (
            WHERE second_purchase_date > first_purchase_date
                AND second_purchase_date <= first_purchase_date + INTERVAL '90 days'
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS repeat_rate_90d_pct
FROM FirstAndSecondOrders
WHERE first_purchase_date <= (
        SELECT MAX(order_purchase_timestamp)
        FROM orders
        WHERE order_status = 'delivered'
    ) - INTERVAL '90 days'
GROUP BY EXTRACT(
        YEAR
        FROM first_purchase_date
    )
ORDER BY cohort_year;
-- Calculate 90-day repeat purchase rate by cohort year
WITH CustomerOrders AS (
    SELECT c.customer_unique_id,
        o.order_id,
        o.order_purchase_timestamp,
        ROW_NUMBER() OVER (
            PARTITION BY c.customer_unique_id
            ORDER BY o.order_purchase_timestamp,
                o.order_id
        ) AS order_rank
    FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
),
FirstAndSecondOrders AS (
    SELECT customer_unique_id,
        MAX(order_purchase_timestamp) FILTER (
            WHERE order_rank = 1
        ) AS first_purchase_date,
        MAX(order_purchase_timestamp) FILTER (
            WHERE order_rank = 2
        ) AS second_purchase_date
    FROM CustomerOrders
    GROUP BY customer_unique_id
)
SELECT EXTRACT(
        YEAR
        FROM first_purchase_date
    )::INTEGER AS cohort_year,
    COUNT(*) AS eligible_customers,
    COUNT(*) FILTER (
        WHERE second_purchase_date > first_purchase_date
            AND second_purchase_date <= first_purchase_date + INTERVAL '90 days'
    ) AS repeat_customers_90d,
    ROUND(
        COUNT(*) FILTER (
            WHERE second_purchase_date > first_purchase_date
                AND second_purchase_date <= first_purchase_date + INTERVAL '90 days'
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS repeat_rate_90d_pct
FROM FirstAndSecondOrders
WHERE first_purchase_date <= (
        SELECT MAX(order_purchase_timestamp)
        FROM orders
        WHERE order_status = 'delivered'
    ) - INTERVAL '90 days'
GROUP BY EXTRACT(
        YEAR
        FROM first_purchase_date
    )
ORDER BY cohort_year;
-- Analyze time between first and second delivered purchases
WITH CustomerOrders AS (
    SELECT c.customer_unique_id,
        o.order_purchase_timestamp,
        ROW_NUMBER() OVER (
            PARTITION BY c.customer_unique_id
            ORDER BY o.order_purchase_timestamp,
                o.order_id
        ) AS order_rank
    FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
),
FirstSecondPurchases AS (
    SELECT customer_unique_id,
        MAX(order_purchase_timestamp) FILTER (
            WHERE order_rank = 1
        ) AS first_purchase_date,
        MAX(order_purchase_timestamp) FILTER (
            WHERE order_rank = 2
        ) AS second_purchase_date
    FROM CustomerOrders
    GROUP BY customer_unique_id
)
SELECT COUNT(*) AS repeat_customers,
    ROUND(
        AVG(
            EXTRACT(
                EPOCH
                FROM (
                        second_purchase_date - first_purchase_date
                    )
            ) / 86400
        )::NUMERIC,
        2
    ) AS avg_days_to_repeat,
    ROUND(
        (
            PERCENTILE_CONT(0.5) WITHIN GROUP (
                ORDER BY EXTRACT(
                        EPOCH
                        FROM (
                                second_purchase_date - first_purchase_date
                            )
                    ) / 86400
            )
        )::NUMERIC,
        2
    ) AS median_days_to_repeat
FROM FirstSecondPurchases
WHERE second_purchase_date IS NOT NULL
    AND second_purchase_date > first_purchase_date;
-- Analyze time intervals between first and second purchases
WITH CustomerOrders AS (
    SELECT c.customer_unique_id,
        o.order_purchase_timestamp,
        ROW_NUMBER() OVER (
            PARTITION BY c.customer_unique_id
            ORDER BY o.order_purchase_timestamp,
                o.order_id
        ) AS order_rank
    FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
),
FirstSecondPurchases AS (
    SELECT customer_unique_id,
        MAX(order_purchase_timestamp) FILTER (
            WHERE order_rank = 1
        ) AS first_purchase_date,
        MAX(order_purchase_timestamp) FILTER (
            WHERE order_rank = 2
        ) AS second_purchase_date
    FROM CustomerOrders
    GROUP BY customer_unique_id
),
PurchaseIntervals AS (
    SELECT EXTRACT(
            EPOCH
            FROM (
                    second_purchase_date - first_purchase_date
                )
        ) / 86400.0 AS days_to_repeat
    FROM FirstSecondPurchases
    WHERE second_purchase_date > first_purchase_date
)
SELECT CASE
        WHEN days_to_repeat <= 30 THEN '1. Within 30 days'
        WHEN days_to_repeat <= 60 THEN '2. 31-60 days'
        WHEN days_to_repeat <= 90 THEN '3. 61-90 days'
        WHEN days_to_repeat <= 180 THEN '4. 91-180 days'
        ELSE '5. Over 180 days'
    END AS repeat_interval,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage
FROM PurchaseIntervals
GROUP BY repeat_interval
ORDER BY repeat_interval;
-- Compare customer satisfaction for late and on-time deliveries
SELECT CASE
        WHEN is_late_delivery = TRUE THEN 'Late'
        ELSE 'On Time'
    END AS delivery_status,
    COUNT(*) AS total_orders,
    COUNT(avg_review_score) AS reviewed_orders,
    ROUND(
        AVG(avg_review_score)::NUMERIC,
        2
    ) AS avg_review_score,
    ROUND(
        COUNT(*) FILTER (
            WHERE avg_review_score <= 2
        ) * 100.0 / NULLIF(COUNT(avg_review_score), 0),
        2
    ) AS low_review_rate_pct
FROM orders
WHERE valid_delivery = TRUE
    AND is_late_delivery IS NOT NULL
GROUP BY is_late_delivery
ORDER BY is_late_delivery;
-- Analyze customer satisfaction by delivery delay severity
SELECT CASE
        WHEN delivery_delay_days <= 0 THEN '1. On Time'
        WHEN delivery_delay_days <= 3 THEN '2. Late by 1-3 days'
        WHEN delivery_delay_days <= 7 THEN '3. Late by 4-7 days'
        WHEN delivery_delay_days <= 14 THEN '4. Late by 8-14 days'
        ELSE '5. Late by more than 14 days'
    END AS delay_category,
    COUNT(*) AS total_orders,
    ROUND(
        AVG(avg_review_score)::NUMERIC,
        2
    ) AS avg_review_score,
    ROUND(
        COUNT(*) FILTER (
            WHERE avg_review_score <= 2
        ) * 100.0 / NULLIF(COUNT(avg_review_score), 0),
        2
    ) AS low_review_rate_pct
FROM orders
WHERE valid_delivery = TRUE
    AND delivery_delay_days IS NOT NULL
    AND avg_review_score IS NOT NULL
GROUP BY delay_category
ORDER BY delay_category;
-- Calculate correlation between delivery delay and review score
SELECT COUNT(*) AS reviewed_orders,
    ROUND(
        CORR(delivery_delay_days, avg_review_score)::NUMERIC,
        4
    ) AS delay_review_correlation
FROM orders
WHERE valid_delivery = TRUE
    AND delivery_delay_days IS NOT NULL
    AND avg_review_score IS NOT NULL;
-- Analyze late delivery rates by customer state
SELECT c.customer_state,
    COUNT(*) AS total_deliveries,
    COUNT(*) FILTER (
        WHERE o.is_late_delivery = TRUE
    ) AS late_deliveries,
    ROUND(
        COUNT(*) FILTER (
            WHERE o.is_late_delivery = TRUE
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS late_delivery_rate_pct
FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
WHERE o.valid_delivery = TRUE
    AND o.is_late_delivery IS NOT NULL
GROUP BY c.customer_state
HAVING COUNT(*) >= 100
ORDER BY late_delivery_rate_pct DESC;
-- Calculate each state's contribution to total late deliveries
WITH StateDelivery AS (
    SELECT c.customer_state,
        COUNT(*) AS total_deliveries,
        COUNT(*) FILTER (
            WHERE o.is_late_delivery = TRUE
        ) AS late_deliveries
    FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.valid_delivery = TRUE
        AND o.is_late_delivery IS NOT NULL
    GROUP BY c.customer_state
)
SELECT customer_state,
    total_deliveries,
    late_deliveries,
    ROUND(
        late_deliveries * 100.0 / NULLIF(SUM(late_deliveries) OVER (), 0),
        2
    ) AS contribution_to_total_late_pct
FROM StateDelivery
ORDER BY late_deliveries DESC
LIMIT 10;
-- Analyze late delivery performance by seller
SELECT s.seller_id,
    s.seller_state,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(DISTINCT oi.order_id) FILTER (
        WHERE o.is_late_delivery = TRUE
    ) AS late_orders,
    ROUND(
        COUNT(DISTINCT oi.order_id) FILTER (
            WHERE o.is_late_delivery = TRUE
        ) * 100.0 / NULLIF(COUNT(DISTINCT oi.order_id), 0),
        2
    ) AS late_delivery_rate_pct
FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    JOIN sellers s ON oi.seller_id = s.seller_id
WHERE o.valid_delivery = TRUE
    AND o.is_late_delivery IS NOT NULL
GROUP BY s.seller_id,
    s.seller_state
HAVING COUNT(DISTINCT oi.order_id) >= 100
ORDER BY late_delivery_rate_pct DESC,
    late_orders DESC
LIMIT 10;
-- Analyze late delivery rates by seller and customer state
SELECT s.seller_state,
    c.customer_state,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(DISTINCT oi.order_id) FILTER (
        WHERE o.is_late_delivery = TRUE
    ) AS late_orders,
    ROUND(
        COUNT(DISTINCT oi.order_id) FILTER (
            WHERE o.is_late_delivery = TRUE
        ) * 100.0 / NULLIF(COUNT(DISTINCT oi.order_id), 0),
        2
    ) AS late_delivery_rate_pct
FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    JOIN sellers s ON oi.seller_id = s.seller_id
    JOIN customers c ON o.customer_id = c.customer_id
WHERE o.valid_delivery = TRUE
    AND o.is_late_delivery IS NOT NULL
GROUP BY s.seller_state,
    c.customer_state
HAVING COUNT(DISTINCT oi.order_id) >= 100
ORDER BY late_delivery_rate_pct DESC,
    late_orders DESC
LIMIT 10;
-- Monthly customer cohort retention analysis
WITH CustomerPurchases AS (
    SELECT c.customer_unique_id,
        DATE_TRUNC('month', o.order_purchase_timestamp)::DATE AS purchase_month
    FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
),
CustomerCohorts AS (
    SELECT customer_unique_id,
        MIN(purchase_month) AS cohort_month
    FROM CustomerPurchases
    GROUP BY customer_unique_id
),
CohortActivity AS (
    SELECT DISTINCT cp.customer_unique_id,
        cc.cohort_month,
        (
            EXTRACT(
                YEAR
                FROM cp.purchase_month
            ) - EXTRACT(
                YEAR
                FROM cc.cohort_month
            )
        ) * 12 + (
            EXTRACT(
                MONTH
                FROM cp.purchase_month
            ) - EXTRACT(
                MONTH
                FROM cc.cohort_month
            )
        ) AS months_since_first_purchase
    FROM CustomerPurchases cp
        JOIN CustomerCohorts cc ON cp.customer_unique_id = cc.customer_unique_id
),
CohortSize AS (
    SELECT cohort_month,
        COUNT(DISTINCT customer_unique_id) AS cohort_size
    FROM CustomerCohorts
    GROUP BY cohort_month
)
SELECT ca.cohort_month,
    cs.cohort_size,
    ca.months_since_first_purchase::INTEGER AS cohort_month_number,
    COUNT(DISTINCT ca.customer_unique_id) AS active_customers,
    ROUND(
        COUNT(DISTINCT ca.customer_unique_id) * 100.0 / NULLIF(cs.cohort_size, 0),
        2
    ) AS retention_rate_pct
FROM CohortActivity ca
    JOIN CohortSize cs ON ca.cohort_month = cs.cohort_month
WHERE ca.months_since_first_purchase BETWEEN 0 AND 6
GROUP BY ca.cohort_month,
    cs.cohort_size,
    ca.months_since_first_purchase
ORDER BY ca.cohort_month,
    cohort_month_number;
-- Calculate customer-level RFM metrics
WITH AnalysisDate AS (
    SELECT MAX(order_purchase_timestamp)::DATE + 1 AS snapshot_date
    FROM orders
    WHERE order_status = 'delivered'
),
CustomerMetrics AS (
    SELECT c.customer_unique_id,
        MAX(o.order_purchase_timestamp)::DATE AS last_purchase_date,
        COUNT(DISTINCT o.order_id) AS frequency,
        SUM(o.total_payment) AS monetary_value
    FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT cm.customer_unique_id,
    ad.snapshot_date - cm.last_purchase_date AS recency_days,
    cm.frequency,
    ROUND(cm.monetary_value, 2) AS monetary_value
FROM CustomerMetrics cm
    CROSS JOIN AnalysisDate ad
ORDER BY monetary_value DESC NULLS LAST
LIMIT 10;
-- Assign RFM scores to customers
WITH AnalysisDate AS (
    SELECT MAX(order_purchase_timestamp)::DATE + 1 AS snapshot_date
    FROM orders
    WHERE order_status = 'delivered'
),
CustomerMetrics AS (
    SELECT c.customer_unique_id,
        MAX(o.order_purchase_timestamp)::DATE AS last_purchase_date,
        COUNT(DISTINCT o.order_id) AS frequency,
        SUM(o.total_payment) AS monetary_value
    FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
),
RFM AS (
    SELECT cm.customer_unique_id,
        ad.snapshot_date - cm.last_purchase_date AS recency_days,
        cm.frequency,
        cm.monetary_value
    FROM CustomerMetrics cm
        CROSS JOIN AnalysisDate ad
),
RFMScores AS (
    SELECT customer_unique_id,
        recency_days,
        frequency,
        monetary_value,
        NTILE(5) OVER (
            ORDER BY recency_days DESC
        ) AS r_score,
        CASE
            WHEN frequency >= 5 THEN 5
            WHEN frequency = 4 THEN 4
            WHEN frequency = 3 THEN 3
            WHEN frequency = 2 THEN 2
            ELSE 1
        END AS f_score,
        NTILE(5) OVER (
            ORDER BY monetary_value ASC NULLS FIRST
        ) AS m_score
    FROM RFM
)
SELECT *
FROM RFMScores
ORDER BY monetary_value DESC NULLS LAST
LIMIT 10;
-- Assign RFM scores to customers
WITH AnalysisDate AS (
    SELECT MAX(order_purchase_timestamp)::DATE + 1 AS snapshot_date
    FROM orders
    WHERE order_status = 'delivered'
),
CustomerMetrics AS (
    SELECT c.customer_unique_id,
        MAX(o.order_purchase_timestamp)::DATE AS last_purchase_date,
        COUNT(DISTINCT o.order_id) AS frequency,
        SUM(o.total_payment) AS monetary_value
    FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
),
RFM AS (
    SELECT cm.customer_unique_id,
        ad.snapshot_date - cm.last_purchase_date AS recency_days,
        cm.frequency,
        cm.monetary_value
    FROM CustomerMetrics cm
        CROSS JOIN AnalysisDate ad
),
RFMScores AS (
    SELECT customer_unique_id,
        recency_days,
        frequency,
        monetary_value,
        NTILE(5) OVER (
            ORDER BY recency_days DESC
        ) AS r_score,
        CASE
            WHEN frequency >= 5 THEN 5
            WHEN frequency = 4 THEN 4
            WHEN frequency = 3 THEN 3
            WHEN frequency = 2 THEN 2
            ELSE 1
        END AS f_score,
        NTILE(5) OVER (
            ORDER BY monetary_value ASC NULLS FIRST
        ) AS m_score
    FROM RFM
)
SELECT *
FROM RFMScores
ORDER BY monetary_value DESC NULLS LAST
LIMIT 10;
-- Segment customers using Recency, Frequency, and Monetary scores
WITH AnalysisDate AS (
    SELECT MAX(order_purchase_timestamp)::DATE + 1 AS snapshot_date
    FROM orders
    WHERE order_status = 'delivered'
),
CustomerMetrics AS (
    SELECT c.customer_unique_id,
        MAX(o.order_purchase_timestamp)::DATE AS last_purchase_date,
        COUNT(DISTINCT o.order_id) AS frequency,
        SUM(o.total_payment) AS monetary_value
    FROM orders o
        JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
),
RFM AS (
    SELECT cm.customer_unique_id,
        ad.snapshot_date - cm.last_purchase_date AS recency_days,
        cm.frequency,
        cm.monetary_value
    FROM CustomerMetrics cm
        CROSS JOIN AnalysisDate ad
),
RFMScores AS (
    SELECT *,
        NTILE(5) OVER (
            ORDER BY recency_days DESC
        ) AS r_score,
        CASE
            WHEN frequency >= 5 THEN 5
            WHEN frequency = 4 THEN 4
            WHEN frequency = 3 THEN 3
            WHEN frequency = 2 THEN 2
            ELSE 1
        END AS f_score,
        NTILE(5) OVER (
            ORDER BY monetary_value ASC NULLS FIRST
        ) AS m_score
    FROM RFM
),
CustomerSegments AS (
    SELECT *,
        CASE
            WHEN r_score >= 4
            AND f_score >= 2
            AND m_score >= 4 THEN 'Champions'
            WHEN r_score <= 2
            AND m_score >= 4 THEN 'At-Risk High-Value'
            WHEN f_score >= 2 THEN 'Loyal Customers'
            WHEN r_score >= 4
            AND f_score = 1
            AND m_score >= 4 THEN 'High-Value One-Time'
            ELSE 'Other Customers'
        END AS customer_segment
    FROM RFMScores
)
SELECT customer_segment,
    COUNT(*) AS total_customers,
    ROUND(SUM(monetary_value), 2) AS total_revenue,
    ROUND(AVG(monetary_value), 2) AS avg_customer_value
FROM CustomerSegments
GROUP BY customer_segment
ORDER BY total_revenue DESC NULLS LAST;
-- Analyze delivery performance by seller-to-carrier handover time
WITH ShippingPerformance AS (
    SELECT order_id,
        EXTRACT(
            EPOCH
            FROM (
                    order_delivered_carrier_date - order_approved_at
                )
        ) / 86400.0 AS handover_days,
        is_late_delivery
    FROM orders
    WHERE valid_delivery = TRUE
        AND order_approved_at IS NOT NULL
        AND order_delivered_carrier_date IS NOT NULL
        AND order_delivered_carrier_date >= order_approved_at
),
HandoverCategories AS (
    SELECT CASE
            WHEN handover_days <= 1 THEN '1. Within 1 day'
            WHEN handover_days <= 3 THEN '2. 1-3 days'
            WHEN handover_days <= 7 THEN '3. 3-7 days'
            ELSE '4. Over 7 days'
        END AS handover_category,
        is_late_delivery
    FROM ShippingPerformance
)
SELECT handover_category,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE is_late_delivery = TRUE
    ) AS late_orders,
    ROUND(
        COUNT(*) FILTER (
            WHERE is_late_delivery = TRUE
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS late_delivery_rate_pct
FROM HandoverCategories
GROUP BY handover_category
ORDER BY handover_category;
-- Simulate improvement in late deliveries
-- for orders with handover times over 7 days
WITH ShippingPerformance AS (
    SELECT EXTRACT(
            EPOCH
            FROM (
                    order_delivered_carrier_date - order_approved_at
                )
        ) / 86400.0 AS handover_days,
        is_late_delivery
    FROM orders
    WHERE valid_delivery = TRUE
        AND is_late_delivery IS NOT NULL
        AND order_approved_at IS NOT NULL
        AND order_delivered_carrier_date IS NOT NULL
        AND order_delivered_carrier_date >= order_approved_at
),
CurrentPerformance AS (
    SELECT COUNT(*) AS total_orders,
        COUNT(*) FILTER (
            WHERE handover_days > 7
        ) AS high_risk_orders,
        COUNT(*) FILTER (
            WHERE handover_days > 7
                AND is_late_delivery = TRUE
        ) AS current_late_orders
    FROM ShippingPerformance
),
ImprovementTargets AS (
    SELECT *
    FROM (
            VALUES ('Moderate', 0.18),
                ('Strong', 0.15),
                ('Ambitious', 0.12)
        ) AS targets(scenario, target_late_rate)
)
SELECT it.scenario,
    cp.high_risk_orders,
    cp.current_late_orders,
    ROUND(
        cp.current_late_orders * 100.0 / NULLIF(cp.high_risk_orders, 0),
        2
    ) AS current_late_rate_pct,
    ROUND(it.target_late_rate * 100, 2) AS target_late_rate_pct,
    ROUND(
        cp.high_risk_orders * it.target_late_rate
    ) AS projected_late_orders,
    cp.current_late_orders - ROUND(
        cp.high_risk_orders * it.target_late_rate
    ) AS potential_late_orders_avoided,
    ROUND(
        (
            cp.current_late_orders - cp.high_risk_orders * it.target_late_rate
        ) * 100.0 / NULLIF(cp.total_orders, 0),
        2
    ) AS overall_late_rate_reduction_pp
FROM CurrentPerformance cp
    CROSS JOIN ImprovementTargets it
ORDER BY it.target_late_rate DESC;