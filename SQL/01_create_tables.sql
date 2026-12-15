-- ============================================
-- Olist E-Commerce Analysis
-- File: 01_create_tables.sql
-- Database: olist_ecommerce
-- ============================================
-- 1. Create Customers Table
CREATE TABLE IF NOT EXISTS customers (
    customer_id TEXT PRIMARY KEY,
    customer_unique_id TEXT NOT NULL,
    customer_zip_code_prefix INTEGER,
    customer_city TEXT,
    customer_state TEXT,
    geolocation_lat DOUBLE PRECISION,
    geolocation_lng DOUBLE PRECISION
);
-- 2. Create Orders Table
CREATE TABLE IF NOT EXISTS orders (
    order_id TEXT PRIMARY KEY,
    customer_id TEXT NOT NULL REFERENCES customers(customer_id),
    order_status TEXT,
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP,
    valid_delivery BOOLEAN,
    delivery_duration_days DOUBLE PRECISION,
    is_late_delivery BOOLEAN,
    delivery_delay_days DOUBLE PRECISION,
    is_completed_order BOOLEAN,
    total_payment NUMERIC(14, 2),
    payment_records DOUBLE PRECISION,
    has_payment_record BOOLEAN,
    order_product_total NUMERIC(14, 2),
    order_freight_total NUMERIC(14, 2),
    order_item_total NUMERIC(14, 2),
    total_items DOUBLE PRECISION,
    payment_difference NUMERIC(14, 2),
    has_payment_discrepancy BOOLEAN,
    avg_review_score DOUBLE PRECISION,
    review_count DOUBLE PRECISION
);
-- 3. Create Order Items Table
CREATE TABLE IF NOT EXISTS order_items (
    order_id TEXT NOT NULL REFERENCES orders(order_id),
    order_item_id INTEGER NOT NULL,
    product_id TEXT,
    seller_id TEXT,
    shipping_limit_date TIMESTAMP,
    price NUMERIC(14, 2),
    freight_value NUMERIC(14, 2),
    item_total NUMERIC(14, 2),
    is_completed_order BOOLEAN,
    PRIMARY KEY (order_id, order_item_id)
);
-- 4. Create Products Table
CREATE TABLE IF NOT EXISTS products (
    product_id TEXT PRIMARY KEY,
    product_category_name TEXT,
    product_name_lenght DOUBLE PRECISION,
    product_description_lenght DOUBLE PRECISION,
    product_photos_qty DOUBLE PRECISION,
    product_weight_g DOUBLE PRECISION,
    product_length_cm DOUBLE PRECISION,
    product_height_cm DOUBLE PRECISION,
    product_width_cm DOUBLE PRECISION,
    product_category_name_english TEXT,
    measurement_valid BOOLEAN
);
-- 5. Create Sellers Table
CREATE TABLE IF NOT EXISTS sellers (
    seller_id TEXT PRIMARY KEY,
    seller_zip_code_prefix INTEGER,
    seller_city TEXT,
    seller_state TEXT,
    geolocation_lat DOUBLE PRECISION,
    geolocation_lng DOUBLE PRECISION
);
-- 6. Create Payments Table
CREATE TABLE IF NOT EXISTS payments (
    order_id TEXT NOT NULL REFERENCES orders(order_id),
    payment_sequential INTEGER NOT NULL,
    payment_type TEXT,
    payment_installments INTEGER,
    payment_value NUMERIC(14, 2),
    PRIMARY KEY (order_id, payment_sequential)
);
-- 7. Create Reviews Table
CREATE TABLE IF NOT EXISTS reviews (
    review_id TEXT NOT NULL,
    order_id TEXT NOT NULL REFERENCES orders(order_id),
    review_score INTEGER,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TIMESTAMP,
    review_answer_timestamp TIMESTAMP,
    PRIMARY KEY (review_id, order_id)
);
-- 8. Create Translations Table
CREATE TABLE IF NOT EXISTS translations (
    product_category_name TEXT PRIMARY KEY,
    product_category_name_english TEXT
);
-- 9. Create Geolocation Table
CREATE TABLE IF NOT EXISTS geolocation_lookup (
    geolocation_zip_code_prefix INTEGER PRIMARY KEY,
    geolocation_lat DOUBLE PRECISION,
    geolocation_lng DOUBLE PRECISION
);