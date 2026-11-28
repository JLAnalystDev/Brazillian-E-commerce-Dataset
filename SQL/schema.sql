-- ============================================================
-- Brazilian E-Commerce (Olist) Analytics — Schema
-- Target: MySQL 8.0+
-- Source: Kaggle "Brazilian E-Commerce Public Dataset by Olist"
-- Columns/keys match what was validated in the Jupyter notebook
-- (geolocation_change_log excluded — confirmed duplicate of orders)
-- ============================================================

CREATE DATABASE IF NOT EXISTS olist_ecommerce;
USE olist_ecommerce;

-- Drop in FK-safe order if re-running this script
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS category_translation;
DROP TABLE IF EXISTS sellers;
DROP TABLE IF EXISTS customers;

-- ------------------------------------------------------------
-- 1. CUSTOMERS
-- ------------------------------------------------------------
CREATE TABLE customers (
    customer_id             VARCHAR(32)  NOT NULL,
    customer_unique_id      VARCHAR(32)  NOT NULL,
    customer_zip_code_prefix VARCHAR(10),
    customer_city           VARCHAR(100),
    customer_state          VARCHAR(2),
    PRIMARY KEY (customer_id),
    INDEX idx_customer_unique_id (customer_unique_id)
);

-- ------------------------------------------------------------
-- 2. SELLERS
-- ------------------------------------------------------------
CREATE TABLE sellers (
    seller_id             VARCHAR(32) NOT NULL,
    seller_zip_code_prefix VARCHAR(10),
    seller_city           VARCHAR(100),
    seller_state          VARCHAR(2),
    PRIMARY KEY (seller_id)
);

-- ------------------------------------------------------------
-- 3. CATEGORY TRANSLATION (Portuguese -> English)
-- ------------------------------------------------------------
CREATE TABLE category_translation (
    product_category_name         VARCHAR(100) NOT NULL,
    product_category_name_english VARCHAR(100),
    PRIMARY KEY (product_category_name)
);

-- ------------------------------------------------------------
-- 4. PRODUCTS
-- ------------------------------------------------------------
CREATE TABLE products (
    product_id                VARCHAR(32) NOT NULL,
    product_category_name     VARCHAR(100),
    product_name_lenght       INT,
    product_description_lenght INT,
    product_photos_qty        INT,
    product_weight_g          INT,
    product_length_cm         INT,
    product_height_cm         INT,
    product_width_cm          INT,
    PRIMARY KEY (product_id),
    CONSTRAINT fk_products_category
        FOREIGN KEY (product_category_name)
        REFERENCES category_translation (product_category_name)
);

-- ------------------------------------------------------------
-- 5. ORDERS  (central/hub table)
-- ------------------------------------------------------------
CREATE TABLE orders (
    order_id                      VARCHAR(32) NOT NULL,
    customer_id                   VARCHAR(32) NOT NULL,
    order_status                  VARCHAR(20),
    order_purchase_timestamp      DATETIME,
    order_approved_at             DATETIME NULL,
    order_delivered_carrier_date  DATETIME NULL,
    order_delivered_customer_date DATETIME NULL,
    order_estimated_delivery_date DATETIME,
    PRIMARY KEY (order_id),
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id),
    INDEX idx_orders_purchase_ts (order_purchase_timestamp)
);

-- ------------------------------------------------------------
-- 6. ORDER ITEMS  (composite PK: order_id + order_item_id)
-- ------------------------------------------------------------
CREATE TABLE order_items (
    order_id            VARCHAR(32) NOT NULL,
    order_item_id        INT         NOT NULL,
    product_id           VARCHAR(32) NOT NULL,
    seller_id             VARCHAR(32) NOT NULL,
    shipping_limit_date   DATETIME,
    price                 DECIMAL(10,2) NOT NULL,
    freight_value         DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (order_id, order_item_id),
    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT fk_order_items_product
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT fk_order_items_seller
        FOREIGN KEY (seller_id) REFERENCES sellers (seller_id)
);

-- ------------------------------------------------------------
-- 7. PAYMENTS  (composite PK: order_id + payment_sequential,
--    since Olist allows split payments per order)
-- ------------------------------------------------------------
CREATE TABLE payments (
    order_id             VARCHAR(32) NOT NULL,
    payment_sequential   INT         NOT NULL,
    payment_type         VARCHAR(20),
    payment_installments INT,
    payment_value        DECIMAL(10,2),
    PRIMARY KEY (order_id, payment_sequential),
    CONSTRAINT fk_payments_order
        FOREIGN KEY (order_id) REFERENCES orders (order_id)
);

-- ------------------------------------------------------------
-- 8. REVIEWS
-- ------------------------------------------------------------
CREATE TABLE reviews (
    review_id               VARCHAR(32) NOT NULL,
    order_id                VARCHAR(32) NOT NULL,
    review_score            TINYINT     NOT NULL,
    review_comment_title    VARCHAR(255) NULL,
    review_comment_message  TEXT NULL,
    review_creation_date    DATETIME,
    review_answer_timestamp DATETIME,
    PRIMARY KEY (review_id),
    CONSTRAINT fk_reviews_order
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT chk_review_score CHECK (review_score BETWEEN 1 AND 5)
);
