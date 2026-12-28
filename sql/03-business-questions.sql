-- Aggregate business-question queries excerpted from QnA.sql.
-- All raw-row previews and personally identifying references are omitted.
-- The original is preserved privately.
USE project1;

SELECT COUNT(DISTINCT order_id) AS total_orders
FROM cleaned_data;
SELECT ROUND(SUM(sales), 2) AS total_sales
FROM cleaned_data;
SELECT ROUND(SUM(order_profit_per_order), 2) AS total_profit
FROM cleaned_data;
SELECT ROUND(AVG(sales), 2) AS average_sales_per_item
FROM cleaned_data;
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    ROUND(SUM(sales), 2) AS total_sales
FROM cleaned_data
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY total_sales DESC
LIMIT 1;
SELECT
    market,
    ROUND(SUM(sales), 2) AS total_sales
FROM cleaned_data
GROUP BY market
ORDER BY total_sales DESC
LIMIT 1;
SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM cleaned_data
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 1;
SELECT
    category_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM cleaned_data
GROUP BY category_name
ORDER BY total_sales DESC
LIMIT 1;
SELECT
    product_name,
    ROUND(SUM(order_profit_per_order), 2) AS total_profit
FROM cleaned_data
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 1;
SELECT
    customer_segment,
    ROUND(SUM(sales), 2) AS total_sales
FROM cleaned_data
GROUP BY customer_segment
ORDER BY total_sales DESC
LIMIT 1;
SELECT
    order_region,
    ROUND(SUM(sales), 2) AS total_sales
FROM cleaned_data
GROUP BY order_region
ORDER BY total_sales DESC
LIMIT 1;
SELECT
    order_country,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales
FROM cleaned_data
GROUP BY order_country
ORDER BY total_sales DESC
LIMIT 1;
SELECT
    COUNT(*) AS total_items,
    SUM(late_delivery_risk) AS late_risk_items,
    ROUND(
        SUM(late_delivery_risk) * 100.0 / COUNT(*),
        2
    ) AS late_delivery_percentage
FROM cleaned_data;
SELECT
    shipping_mode,
    COUNT(*) AS total_items,
    SUM(late_delivery_risk) AS late_items,
    ROUND(
        SUM(late_delivery_risk) * 100.0 / COUNT(*),
        2
    ) AS late_delivery_rate
FROM cleaned_data
GROUP BY shipping_mode
ORDER BY late_delivery_rate DESC
LIMIT 1;
SELECT
    order_region,
    ROUND(AVG(actual_shipping_days), 2) AS avg_actual_shipping_days,
    ROUND(AVG(scheduled_shipping_days), 2) AS avg_scheduled_shipping_days,
    ROUND(
        AVG(actual_shipping_days - scheduled_shipping_days),
        2
    ) AS avg_delay
FROM cleaned_data
GROUP BY order_region
ORDER BY avg_delay DESC
LIMIT 1;
