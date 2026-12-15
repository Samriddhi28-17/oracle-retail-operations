CREATE OR REPLACE PACKAGE retail_order_api AS
    PROCEDURE place_order (
        p_customer_id IN  NUMBER,
        p_product_id  IN  NUMBER,
        p_quantity    IN  NUMBER,
        p_order_id    OUT NUMBER
    );
END retail_order_api;
/

CREATE OR REPLACE PACKAGE BODY retail_order_api AS
    PROCEDURE place_order (
        p_customer_id IN  NUMBER,
        p_product_id  IN  NUMBER,
        p_quantity    IN  NUMBER,
        p_order_id    OUT NUMBER
    ) IS
        v_customer_exists NUMBER;
        v_price           products.unit_price%TYPE;
        v_stock           products.quantity_on_hand%TYPE;
        v_active          products.active_flag%TYPE;
    BEGIN
        p_order_id := NULL;

        IF p_quantity IS NULL OR p_quantity <= 0 THEN
            RAISE_APPLICATION_ERROR(-20001, 'Order quantity must be greater than zero.');
        END IF;

        SELECT COUNT(*)
        INTO v_customer_exists
        FROM customers
        WHERE customer_id = p_customer_id;

        IF v_customer_exists = 0 THEN
            RAISE_APPLICATION_ERROR(-20002, 'Customer does not exist.');
        END IF;

        -- Lock the product row to avoid two concurrent orders overselling stock.
        SELECT unit_price, quantity_on_hand, active_flag
        INTO v_price, v_stock, v_active
        FROM products
        WHERE product_id = p_product_id
        FOR UPDATE;

        IF v_active <> 'Y' THEN
            RAISE_APPLICATION_ERROR(-20003, 'Product is inactive.');
        END IF;

        IF v_stock < p_quantity THEN
            RAISE_APPLICATION_ERROR(-20004, 'Insufficient stock for requested quantity.');
        END IF;

        INSERT INTO orders (customer_id, order_status)
        VALUES (p_customer_id, 'PLACED')
        RETURNING order_id INTO p_order_id;

        INSERT INTO order_items (order_id, product_id, quantity, unit_price)
        VALUES (p_order_id, p_product_id, p_quantity, v_price);

        UPDATE products
        SET quantity_on_hand = quantity_on_hand - p_quantity
        WHERE product_id = p_product_id;

        COMMIT;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            ROLLBACK;
            RAISE_APPLICATION_ERROR(-20005, 'Product does not exist.');
        WHEN OTHERS THEN
            ROLLBACK;
            RAISE;
    END place_order;
END retail_order_api;
/
