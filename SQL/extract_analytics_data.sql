-- ============================================================
-- Brazilian E-Commerce (Olist) Analytics — Data Extraction
-- Target: MySQL 8.0+
-- Purpose: pull analysis-ready data OUT of the normalized schema
--          (see schema.sql) for use in Python/pandas, Power BI,
--          or further SQL analysis.
-- Run after: schema.sql has been created AND the Clean Data
--            CSVs have been imported into all 8 tables.
-- ============================================================

USE olist_ecommerce;

-- ------------------------------------------------------------
-- 1. MASTER FLAT TABLE
--    One row per order item, joined out to everything else.
--    This is the table you'd hand to pandas/Power BI for most
--    of the analysis in Sections 14-16 of the README, since it
--    avoids re-joining 7 tables every time.
-- ------------------------------------------------------------
SELECT
    o.order_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_approved_at,
    o.order_delivered_carrier_date,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,

    c.customer_id,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state,

    oi.order_item_id,
    oi.price,
    oi.freight_value,

    p.product_id,
    p.product_category_name,
    ct.product_category_name_english,
    p.product_weight_g,

    s.seller_id,
    s.seller_city,
    s.seller_state,

    pay.payment_type,
    pay.payment_installments,
    pay.payment_value,

    r.review_score

FROM orders o
JOIN customers            c   ON o.customer_id = c.customer_id
JOIN order_items           oi  ON o.order_id = oi.order_id
JOIN products               p   ON oi.product_id = p.product_id
LEFT JOIN category_translation ct ON p.product_category_name = ct.product_category_name
JOIN sellers                 s   ON oi.seller_id = s.seller_id
LEFT JOIN payments           pay ON o.order_id = pay.order_id
LEFT JOIN reviews             r   ON o.order_id = r.order_id;

-- NOTE: payments and reviews are LEFT JOINed because an order can
-- have multiple payment rows (split payments) and 0-or-1 reviews.
-- Expect some row multiplication on orders with several payment
-- rows or several items — dedupe in pandas if you need one row
-- per order rather than per order item.


-- ------------------------------------------------------------
-- 2. SALES / REVENUE OVER TIME  (Section: Sales Performance)
-- ------------------------------------------------------------
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(DISTINCT o.order_id)                        AS order_count,
    ROUND(SUM(oi.price), 2)                            AS total_revenue,
    ROUND(AVG(oi.price), 2)                             AS avg_item_price
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status NOT IN ('canceled', 'unavailable')
GROUP BY order_month
ORDER BY order_month;


-- ------------------------------------------------------------
-- 3. PRODUCT CATEGORY PERFORMANCE  (Section: Product Analysis)
-- ------------------------------------------------------------
SELECT
    COALESCE(ct.product_category_name_english, p.product_category_name) AS category,
    COUNT(oi.order_item_id)      AS items_sold,
    ROUND(SUM(oi.price), 2)      AS total_revenue,
    ROUND(AVG(oi.price), 2)      AS avg_price
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
LEFT JOIN category_translation ct ON p.product_category_name = ct.product_category_name
GROUP BY category
ORDER BY total_revenue DESC;


-- ------------------------------------------------------------
-- 4. SELLER PERFORMANCE & CONCENTRATION  (Section: Seller Analysis)
-- ------------------------------------------------------------
SELECT
    s.seller_id,
    s.seller_state,
    COUNT(DISTINCT oi.order_id) AS orders_fulfilled,
    ROUND(SUM(oi.price), 2)     AS total_revenue
FROM sellers s
JOIN order_items oi ON s.seller_id = oi.seller_id
GROUP BY s.seller_id, s.seller_state
ORDER BY total_revenue DESC;


-- ------------------------------------------------------------
-- 5. CUSTOMER GEOGRAPHY  (Section: Geographic Analysis)
-- ------------------------------------------------------------
SELECT
    c.customer_state,
    COUNT(DISTINCT c.customer_id)  AS customer_count,
    COUNT(DISTINCT o.order_id)     AS order_count,
    ROUND(SUM(oi.price), 2)        AS total_revenue
FROM customers c
JOIN orders o        ON c.customer_id = o.customer_id
JOIN order_items oi  ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC;


-- ------------------------------------------------------------
-- 6. REPEAT CUSTOMERS  (Section: Customer Analysis)
--    Uses customer_unique_id, not customer_id, since Olist
--    issues a new customer_id per order.
-- ------------------------------------------------------------
SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS order_count
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
HAVING order_count > 1
ORDER BY order_count DESC;


-- ------------------------------------------------------------
-- 7. DELIVERY PERFORMANCE  (Section: Delivery and Logistics)
-- ------------------------------------------------------------
SELECT
    o.order_id,
    DATEDIFF(o.order_delivered_customer_date, o.order_purchase_timestamp) AS delivery_days,
    DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) AS days_vs_estimate,
    CASE
        WHEN o.order_delivered_customer_date <= o.order_estimated_delivery_date THEN 'on_time'
        ELSE 'late'
    END AS delivery_status
FROM orders o
WHERE o.order_delivered_customer_date IS NOT NULL;

-- On-time delivery rate summary:
SELECT
    ROUND(
        SUM(CASE WHEN order_delivered_customer_date <= order_estimated_delivery_date THEN 1 ELSE 0 END)
        / COUNT(*) * 100, 2
    ) AS on_time_delivery_pct
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;


-- ------------------------------------------------------------
-- 8. DELIVERY PERFORMANCE VS REVIEW SCORE  (Customer Satisfaction)
-- ------------------------------------------------------------
SELECT
    CASE
        WHEN o.order_delivered_customer_date <= o.order_estimated_delivery_date THEN 'on_time'
        ELSE 'late'
    END AS delivery_status,
    ROUND(AVG(r.review_score), 2) AS avg_review_score,
    COUNT(*)                      AS order_count
FROM orders o
JOIN reviews r ON o.order_id = r.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY delivery_status;


-- ------------------------------------------------------------
-- 9. PAYMENT METHOD & INSTALLMENT BEHAVIOR  (Payment Analysis)
-- ------------------------------------------------------------
SELECT
    payment_type,
    COUNT(*)                        AS transaction_count,
    ROUND(AVG(payment_installments), 2) AS avg_installments,
    ROUND(SUM(payment_value), 2)    AS total_payment_value
FROM payments
GROUP BY payment_type
ORDER BY total_payment_value DESC;


-- ------------------------------------------------------------
-- 10. EXPORTING RESULTS OUT OF MYSQL
-- ------------------------------------------------------------
-- Option A — from MySQL Workbench: run a query above, then use
-- the "Export" button on the results grid to save as CSV.
--
-- Option B — from the CLI (requires secure_file_priv access):
--   SELECT * FROM orders
--   INTO OUTFILE '/path/to/orders_export.csv'
--   FIELDS TERMINATED BY ','
--   ENCLOSED BY '"'
--   LINES TERMINATED BY '\n';
--
-- Option C — from Python/pandas directly (recommended for
-- feeding straight back into your notebook):
--   import pandas as pd
--   import mysql.connector
--   conn = mysql.connector.connect(
--       host="localhost", user="root", password="...",
--       database="olist_ecommerce"
--   )
--   df = pd.read_sql("SELECT * FROM orders;", conn)
