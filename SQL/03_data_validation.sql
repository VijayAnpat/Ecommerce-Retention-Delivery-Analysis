-- ============================================
-- Olist E-Commerce Analysis
-- File: 03_data_validation.sql
-- Database: olist_ecommerce
-- ============================================
-- Validate Orders and Customers relationship
SELECT COUNT(*) AS orders_without_customers
FROM orders o
    LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;
-- Validate Order Items and Products relationship
SELECT COUNT(*) AS items_without_products
FROM order_items oi
    LEFT JOIN products p ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;
-- Validate Order Items and Sellers relationship
SELECT COUNT(*) AS items_without_sellers
FROM order_items oi
    LEFT JOIN sellers s ON oi.seller_id = s.seller_id
WHERE s.seller_id IS NULL;
-- Validate Payments and Orders relationship
SELECT COUNT(*) AS payments_without_orders
FROM payments p
    LEFT JOIN orders o ON p.order_id = o.order_id
WHERE o.order_id IS NULL;
-- Validate Reviews and Orders relationship
SELECT COUNT(*) AS reviews_without_orders
FROM reviews r
    LEFT JOIN orders o ON r.order_id = o.order_id
WHERE o.order_id IS NULL;
-- Validate Order Items and Orders relationship
SELECT COUNT(*) AS items_without_orders
FROM order_items oi
    LEFT JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;
-- Check orders without order items
SELECT COUNT(*) AS orders_without_items
FROM orders o
    LEFT JOIN order_items oi ON o.order_id = oi.order_id
WHERE oi.order_id IS NULL;
-- Check order status for orders without items
SELECT o.order_status,
    COUNT(*) AS total_orders
FROM orders o
    LEFT JOIN order_items oi ON o.order_id = oi.order_id
WHERE oi.order_id IS NULL
GROUP BY o.order_status
ORDER BY total_orders DESC;
-- Check orders without payment records
SELECT COUNT(*) AS orders_without_payments
FROM orders o
    LEFT JOIN payments p ON o.order_id = p.order_id
WHERE p.order_id IS NULL;
-- Identify orders without payment records
SELECT o.order_id,
    o.order_status,
    o.order_purchase_timestamp
FROM orders o
    LEFT JOIN payments p ON o.order_id = p.order_id
WHERE p.order_id IS NULL;
-- Investigate items for the order without payment records
SELECT o.order_id,
    o.order_status,
    COUNT(oi.order_item_id) AS total_items,
    COALESCE(SUM(oi.price), 0) AS product_value,
    COALESCE(SUM(oi.freight_value), 0) AS freight_value
FROM orders o
    LEFT JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_id = 'bfbd0f9bdef84302105ad712db648a6c'
GROUP BY o.order_id,
    o.order_status;
-- Check orders with payment discrepancies
SELECT COUNT(*) AS orders_with_payment_discrepancies
FROM orders
WHERE has_payment_discrepancy = TRUE;
-- Analyze payment discrepancies
SELECT COUNT(*) AS affected_orders,
    ROUND(AVG(ABS(payment_difference)), 2) AS avg_absolute_difference,
    ROUND(MAX(ABS(payment_difference)), 2) AS max_absolute_difference,
    ROUND(SUM(ABS(payment_difference)), 2) AS total_absolute_difference
FROM orders
WHERE has_payment_discrepancy = TRUE;
-- Identify orders with the largest payment discrepancies
SELECT order_id,
    order_status,
    total_payment,
    order_item_total,
    payment_difference,
    ABS(payment_difference) AS absolute_difference
FROM orders
WHERE has_payment_discrepancy = TRUE
ORDER BY absolute_difference DESC
LIMIT 10;
-- Analyze payment discrepancies by order status
SELECT order_status,
    COUNT(*) AS affected_orders,
    ROUND(AVG(ABS(payment_difference)), 2) AS avg_absolute_difference,
    ROUND(SUM(ABS(payment_difference)), 2) AS total_absolute_difference
FROM orders
WHERE has_payment_discrepancy = TRUE
GROUP BY order_status
ORDER BY affected_orders DESC;
-- Calculate payment discrepancy rate by order status
SELECT order_status,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE has_payment_discrepancy = TRUE
    ) AS affected_orders,
    ROUND(
        COUNT(*) FILTER (
            WHERE has_payment_discrepancy = TRUE
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS discrepancy_rate_pct
FROM orders
GROUP BY order_status
ORDER BY discrepancy_rate_pct DESC;
-- Check missing values in important Orders columns
SELECT COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE order_approved_at IS NULL
    ) AS missing_approval_date,
    COUNT(*) FILTER (
        WHERE order_delivered_carrier_date IS NULL
    ) AS missing_carrier_date,
    COUNT(*) FILTER (
        WHERE order_delivered_customer_date IS NULL
    ) AS missing_delivery_date,
    COUNT(*) FILTER (
        WHERE order_estimated_delivery_date IS NULL
    ) AS missing_estimated_date
FROM orders;
-- Check missing delivery dates by order status
SELECT order_status,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE order_delivered_customer_date IS NULL
    ) AS missing_delivery_dates
FROM orders
GROUP BY order_status
ORDER BY missing_delivery_dates DESC;
-- Investigate delivered orders with missing delivery dates
SELECT order_id,
    order_status,
    order_purchase_timestamp,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date
FROM orders
WHERE order_status = 'delivered'
    AND order_delivered_customer_date IS NULL
ORDER BY order_purchase_timestamp;
-- Validate delivery duration values
SELECT COUNT(*) AS total_valid_deliveries,
    COUNT(*) FILTER (
        WHERE delivery_duration_days < 0
    ) AS negative_delivery_durations,
    ROUND(AVG(delivery_duration_days)::NUMERIC, 2) AS avg_delivery_duration,
    ROUND(MAX(delivery_duration_days)::NUMERIC, 2) AS max_delivery_duration
FROM orders
WHERE valid_delivery = TRUE;
-- Analyze unusually long delivery durations
SELECT COUNT(*) AS total_valid_deliveries,
    COUNT(*) FILTER (
        WHERE delivery_duration_days > 30
    ) AS deliveries_over_30_days,
    COUNT(*) FILTER (
        WHERE delivery_duration_days > 60
    ) AS deliveries_over_60_days,
    COUNT(*) FILTER (
        WHERE delivery_duration_days > 90
    ) AS deliveries_over_90_days
FROM orders
WHERE valid_delivery = TRUE;
-- Validate late and on-time delivery counts
SELECT COUNT(*) AS total_valid_deliveries,
    COUNT(*) FILTER (
        WHERE is_late_delivery = TRUE
    ) AS late_deliveries,
    COUNT(*) FILTER (
        WHERE is_late_delivery = FALSE
    ) AS on_time_deliveries,
    COUNT(*) FILTER (
        WHERE is_late_delivery IS NULL
    ) AS missing_late_delivery_flags
FROM orders
WHERE valid_delivery = TRUE;