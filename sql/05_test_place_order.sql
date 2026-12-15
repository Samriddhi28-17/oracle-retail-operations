SET SERVEROUTPUT ON;

-- Successful transaction example: creates an order for two wireless mice.
DECLARE
    v_order_id NUMBER;
BEGIN
    retail_order_api.place_order(
        p_customer_id => 1,
        p_product_id  => 1,
        p_quantity    => 2,
        p_order_id    => v_order_id
    );

    DBMS_OUTPUT.PUT_LINE('Order successfully created. ID = ' || v_order_id);
END;
/

-- Expected to fail with ORA-20001: quantity must be positive.
-- Uncomment to test the validation path.
-- DECLARE
--     v_order_id NUMBER;
-- BEGIN
--     retail_order_api.place_order(1, 1, 0, v_order_id);
-- END;
-- /

-- Inspect the generated order, stock, and audit entry.
SELECT * FROM order_summary ORDER BY order_id DESC;
SELECT product_id, sku, quantity_on_hand FROM products ORDER BY product_id;
SELECT * FROM inventory_movements ORDER BY movement_id DESC;
