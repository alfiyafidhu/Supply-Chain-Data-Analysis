-- Supply Chain & Commercial Analytics — share-safe preparation excerpt.
-- Based on the original submitted MySQL script; identifying fields and
-- raw-row previews are omitted. Import an authorized, sanitized source into
-- project1.rawdata separately before running this script.
-- Run CREATE TABLE only on a fresh schema (or inspect existing tables first).
CREATE DATABASE IF NOT EXISTS project1;
USE project1;

-- Validate source row count and order-item uniqueness (aggregates only).
SELECT COUNT(*) AS total_rows
FROM rawdata;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT `Order Item Id`) AS unique_order_items
FROM rawdata;

CREATE TABLE cleaned_data AS
SELECT
    CAST(`Days for shipping (real)` AS DECIMAL(10,2)) AS actual_shipping_days,
    CAST(`Days for shipment (scheduled)` AS DECIMAL(10,2)) AS scheduled_shipping_days,

    TRIM(`Delivery Status`) AS delivery_status,
    CAST(`Late_delivery_risk` AS UNSIGNED) AS late_delivery_risk,

    CAST(`Category Id` AS UNSIGNED) AS category_id,
    TRIM(`Category Name`) AS category_name,

    TRIM(`Customer Segment`) AS customer_segment,

    TRIM(`Market`) AS market,

    TRIM(`Order Country`) AS order_country,

    STR_TO_DATE(
        `order date (DateOrders)`,
        '%m/%d/%Y %H:%i'
    ) AS order_date,

    CAST(`Order Id` AS UNSIGNED) AS order_id,

    CAST(`Order Item Id` AS UNSIGNED) AS order_item_id,

    CAST(`Order Item Quantity` AS UNSIGNED) AS order_item_quantity,
    
    CAST(`Sales` AS DECIMAL(12,2)) AS sales,
    CAST(`Order Item Total` AS DECIMAL(12,2)) AS order_item_total,
    CAST(`Order Profit Per Order` AS DECIMAL(12,2)) AS order_profit_per_order,

    TRIM(`Order Region`) AS order_region,

    TRIM(`Order Status`) AS order_status,

    CAST(`Product Card Id` AS UNSIGNED) AS product_card_id,

    TRIM(`Product Name`) AS product_name,
    CAST(`Product Price` AS DECIMAL(12,2)) AS product_price,

    TRIM(`Shipping Mode`) AS shipping_mode
FROM rawdata;

SELECT COUNT(*) AS cleaned_rows
FROM cleaned_data;
