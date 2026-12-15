-- Fictional seed data. Re-running this script will create duplicates
-- unless the schema is reset first.

INSERT INTO customers (first_name, last_name, email, phone)
VALUES ('Aarav', 'Sen', 'aarav.sen@example.test', '+91-9000000001');

INSERT INTO customers (first_name, last_name, email, phone)
VALUES ('Mira', 'Das', 'mira.das@example.test', '+91-9000000002');

INSERT INTO customers (first_name, last_name, email, phone)
VALUES ('Rohan', 'Roy', 'rohan.roy@example.test', '+91-9000000003');

INSERT INTO products (sku, product_name, category, unit_price, quantity_on_hand, reorder_level)
VALUES ('ELEC-1001', 'Wireless Mouse', 'Electronics', 599.00, 30, 8);

INSERT INTO products (sku, product_name, category, unit_price, quantity_on_hand, reorder_level)
VALUES ('ELEC-1002', 'USB-C Hub', 'Electronics', 1499.00, 12, 4);

INSERT INTO products (sku, product_name, category, unit_price, quantity_on_hand, reorder_level)
VALUES ('HOME-2001', 'Desk Lamp', 'Home', 899.00, 5, 5);

INSERT INTO products (sku, product_name, category, unit_price, quantity_on_hand, reorder_level)
VALUES ('STAT-3001', 'Notebook Pack', 'Stationery', 249.00, 50, 10);

COMMIT;
