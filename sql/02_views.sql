CREATE OR REPLACE VIEW order_summary AS
SELECT
    o.order_id,
    o.order_date,
    o.order_status,
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    COUNT(oi.order_item_id) AS line_count,
    NVL(SUM(oi.line_total), 0) AS order_total
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY
    o.order_id, o.order_date, o.order_status,
    c.customer_id, c.first_name, c.last_name;

CREATE OR REPLACE VIEW low_stock_products AS
SELECT
    product_id, sku, product_name, category,
    quantity_on_hand, reorder_level,
    reorder_level - quantity_on_hand AS units_below_reorder
FROM products
WHERE active_flag = 'Y'
  AND quantity_on_hand <= reorder_level;
