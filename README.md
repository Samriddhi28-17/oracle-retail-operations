# Oracle Retail Operations & Inventory Management

A portfolio project demonstrating relational database design, Oracle SQL, PL/SQL, transaction handling, data integrity, audit logging, and business reporting.

> **Project status:** Portfolio implementation and local test scripts. It has not been represented as a production deployment or as work performed for an employer.

## Business problem

A small retailer needs a reliable way to manage customers, products, stock levels, and customer orders. The database should prevent invalid orders, keep inventory consistent, preserve an audit trail of stock changes, and expose useful operational reports.

## What this project demonstrates

- Relational schema design with primary keys, foreign keys, `CHECK` and `UNIQUE` constraints.
- Oracle identity columns and timestamp defaults.
- PL/SQL stored procedure with validation and transaction control.
- Trigger-based inventory movement audit records.
- Views and SQL reports for sales, low stock, and product performance.
- Repeatable setup, seed, and test scripts.

## Technology

- Oracle Database 19c or later (Oracle Free / XE may also work, subject to supported features)
- Oracle SQL and PL/SQL
- Oracle SQL Developer or SQLcl

The scripts use identity columns, available in Oracle Database 12c and later.

## Repository layout

```text
oracle-retail-operations/
├── README.md
├── APPLICATION_WRITEUP.md
├── .gitignore
├── sql/
│   ├── 01_schema.sql
│   ├── 02_views.sql
│   ├── 03_plsql_package.sql
│   ├── 04_sample_data.sql
│   ├── 05_test_place_order.sql
│   └── 06_reports.sql
├── sample_data/
│   └── sample_data_dictionary.md
└── docs/
    ├── data_model.md
    └── testing_and_execution.md
```

## Run the project

Use a dedicated schema/user in a development database. Connect using SQL Developer or SQLcl, then run scripts in this order:

1. `sql/01_schema.sql`
2. `sql/02_views.sql`
3. `sql/03_plsql_package.sql`
4. `sql/04_sample_data.sql`
5. `sql/05_test_place_order.sql`
6. `sql/06_reports.sql`

In SQL Developer, open each file and execute it as a script (F5). In SQLcl, run:

```sql
@sql/01_schema.sql
@sql/02_views.sql
@sql/03_plsql_package.sql
@sql/04_sample_data.sql
@sql/05_test_place_order.sql
@sql/06_reports.sql
```

The scripts assume they are executed by a user with permission to create tables, views, procedures, packages, and triggers in that schema. Do not run the setup scripts against a production schema.

## Main workflow

`RETAIL_ORDER_API.PLACE_ORDER` validates the customer, product, quantity, and available stock. It creates an order and order item, updates inventory, and commits the transaction. If a validation or database error occurs, the procedure rolls back and raises the error to the caller.

An `AFTER UPDATE OF quantity_on_hand` trigger writes the before/after stock values to `INVENTORY_MOVEMENTS`. The reporting views and queries provide a lightweight operational dashboard through SQL.

## Example call

```sql
SET SERVEROUTPUT ON;

DECLARE
    v_order_id NUMBER;
BEGIN
    RETAIL_ORDER_API.PLACE_ORDER(
        p_customer_id => 1,
        p_product_id  => 1,
        p_quantity    => 2,
        p_order_id    => v_order_id
    );

    DBMS_OUTPUT.PUT_LINE('Created order ID: ' || v_order_id);
END;
/
```

Check the resulting order and inventory:

```sql
SELECT * FROM ORDER_SUMMARY ORDER BY ORDER_ID DESC;
SELECT * FROM INVENTORY_MOVEMENTS ORDER BY MOVEMENT_ID DESC;
```

## Important implementation notes

- The procedure intentionally handles one product per order to keep the business transaction easy to inspect.
- The procedure commits its own transaction. In a larger application, transaction ownership may instead belong to the service/application layer.
- Sample data is fictional.
- This repository contains database scripts, not a hosted application or a live Oracle database instance.
- Review permissions, concurrency requirements, error logging, backup strategy, and deployment controls before adapting this design for production.

## Possible extensions

- Multi-line orders and a shopping-cart API.
- Payment and shipment lifecycle tables.
- Role-based access control and least-privilege grants.
- Automated unit tests with utPLSQL.
- A REST interface using ORDS and a front end.
- CI checks for SQL formatting and database migration validation.

## License

MIT. See `LICENSE` if you choose to add one before publishing.
