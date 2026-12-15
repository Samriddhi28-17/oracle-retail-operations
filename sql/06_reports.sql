-- 1. Revenue and order count by month.
SELECT
    TO_CHAR(order_date, 'YYYY-MM') AS order_month,
    COUNT(DISTINCT order_id) AS order_count,
    SUM(order_total) AS revenue
FROM order_summary
WHERE order_status <> 'CANCELLED'
GROUP BY TO_CHAR(order_date, 'YYYY-MM')
ORDER BY order_month;

-- 2. Best-selling products by units sold.
SELECT
    p.sku,
    p.product_name,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.line_total) AS sales_value
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
JOIN orders o ON o.order_id = oi.order_id
WHERE o.order_status <> 'CANCELLED'
GROUP BY p.sku, p.product_name
ORDER BY units_sold DESC, sales_value DESC;

-- 3. Current products requiring replenishment.
SELECT *
FROM low_stock_products
ORDER BY units_below_reorder DESC, product_name;

-- 4. Customer lifetime order value.
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    COUNT(DISTINCT o.order_id) AS orders_placed,
    NVL(SUM(oi.line_total), 0) AS lifetime_order_value
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
LEFT JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY lifetime_order_value DESC;
