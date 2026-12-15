-- ============================================
-- Olist E-Commerce Analysis
-- File: 02_add_constraints.sql
-- Database: olist_ecommerce
-- ============================================
-- Add foreign key between Order Items and Products
ALTER TABLE order_items
ADD CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products(product_id);
-- Add foreign key between Order Items and Sellers
ALTER TABLE order_items
ADD CONSTRAINT fk_order_items_seller FOREIGN KEY (seller_id) REFERENCES sellers(seller_id);