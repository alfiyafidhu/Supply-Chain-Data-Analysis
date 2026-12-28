-- Share-safe aggregate analysis excerpt from the original project.
-- Requires cleaned_data from 01-data-preparation.sql.
-- Row-level and customer-identifying queries omitted.
-- COUNT(*) uses order-item reporting grain, distinct order_id counts orders.
USE project1;

-- OVERALL KPI --
SELECT
    COUNT(*) AS total_order_items,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(order_profit_per_order), 2) AS total_profit,
    ROUND(AVG(order_profit_per_order), 2) AS avg_reported_profit_per_item
FROM cleaned_data;

-- MONTHLY SALES AND PROFIT --
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(order_profit_per_order), 2) AS total_profit
FROM cleaned_data
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;

-- AGGREGATE FUNCTIONS --
SELECT
    COUNT(*) AS total_records,
    SUM(sales) AS total_sales,
    AVG(sales) AS average_sales,
    MIN(sales) AS minimum_sales,
    MAX(sales) AS maximum_sales
FROM cleaned_data;

-- TOP TEN PRODUCT CATEGORIES --
SELECT
    category_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(order_profit_per_order), 2) AS total_profit,
    COUNT(*) AS order_items
FROM cleaned_data
GROUP BY category_name
ORDER BY total_sales DESC
LIMIT 10;

-- TOP 10 PRODUCTS BY SALES --
SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(order_profit_per_order), 2) AS total_profit,
    COUNT(*) AS order_items
FROM cleaned_data
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

-- UNIQUE MARKETS --
SELECT DISTINCT market
FROM cleaned_data
ORDER BY market;

-- SALES BY MARKET --
SELECT
    market,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(order_profit_per_order), 2) AS total_profit
FROM cleaned_data
GROUP BY market
ORDER BY total_sales DESC;

-- SALES BY CUSTOMER SEGMENT --
SELECT
    customer_segment,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(order_profit_per_order), 2) AS total_profit
FROM cleaned_data
GROUP BY customer_segment
ORDER BY total_sales DESC;

-- DELIVERY PERFORMANCE --
SELECT
    delivery_status,
    COUNT(*) AS order_items,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM cleaned_data),
        2
    ) AS percentage
FROM cleaned_data
GROUP BY delivery_status
ORDER BY order_items DESC;

-- LATE DELIVERY BY SHIPPING MODE --
SELECT
    shipping_mode,
    COUNT(*) AS total_order_items,
    SUM(late_delivery_risk) AS late_risk_items,
    ROUND(
        SUM(late_delivery_risk) * 100.0 / COUNT(*),
        2
    ) AS late_delivery_percentage
FROM cleaned_data
GROUP BY shipping_mode
ORDER BY late_delivery_percentage DESC;

-- REGION PERFORMANCE --
SELECT
    order_region,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(order_profit_per_order), 2) AS total_profit,
    ROUND(AVG(order_profit_per_order), 2) AS avg_profit
FROM cleaned_data
GROUP BY order_region
ORDER BY total_sales DESC;

-- ORDER STATUS --
SELECT
    order_status,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(order_profit_per_order), 2) AS total_profit
FROM cleaned_data
GROUP BY order_status
ORDER BY total_orders DESC;

-- Which categories generated more than $1 million in sales?
SELECT
    category_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM cleaned_data
GROUP BY category_name
HAVING SUM(sales) > 1000000
ORDER BY total_sales DESC;

-- Which regions generated more than $5 million in sales?
SELECT
    order_region,
    ROUND(SUM(sales), 2) AS total_sales
FROM cleaned_data
GROUP BY order_region
HAVING SUM(sales) > 5000000
ORDER BY total_sales DESC;

-- PRODUCTS TABLE --
CREATE TABLE products AS
SELECT
    product_card_id,
    MAX(product_name) AS product_name,
    MAX(category_name) AS category_name,
    MAX(product_price) AS product_price
FROM cleaned_data
GROUP BY product_card_id;

-- LEFT JOIN --
SELECT
    p.product_card_id,
    p.product_name,
    p.category_name,
    COUNT(d.order_item_id) AS items_sold,
    COALESCE(ROUND(SUM(d.sales), 2), 0) AS total_sales
FROM products p
LEFT JOIN cleaned_data d
    ON p.product_card_id = d.product_card_id
GROUP BY
    p.product_card_id,
    p.product_name,
    p.category_name
ORDER BY total_sales DESC;

-- DELIVERY RISK COUNT --
SELECT
    CASE
        WHEN late_delivery_risk = 1 THEN 'At Risk'
        ELSE 'On Time / Low Risk'
    END AS delivery_risk_category,
    COUNT(*) AS order_items,
    ROUND(SUM(sales), 2) AS total_sales
FROM cleaned_data
GROUP BY delivery_risk_category;

-- MONTHLY SALES --
SELECT
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    ROUND(SUM(sales), 2) AS total_sales
FROM cleaned_data
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    order_year,
    order_month;
    
    -- SALES BY YEAR --
    SELECT
    YEAR(order_date) AS order_year,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(order_profit_per_order), 2) AS total_profit
FROM cleaned_data
GROUP BY YEAR(order_date)
ORDER BY order_year;

-- AVERAGE SHIPPING TIME BY MONTH --
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    ROUND(AVG(actual_shipping_days), 2) AS avg_shipping_days,
    ROUND(AVG(scheduled_shipping_days), 2) AS avg_scheduled_days
FROM cleaned_data
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;
