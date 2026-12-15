# Testing and execution guide

## Prerequisites

- Oracle Database 12c or later.
- A development schema with privileges to create tables, indexes, triggers, views, packages, and procedures.
- Oracle SQL Developer or SQLcl.

## Setup sequence

Run the six SQL files in numeric order from the repository root. The schema script creates the tables, indexes, and audit trigger. The following scripts add views, the PL/SQL API, fictional seed records, a sample transaction, and reporting queries.

## Manual checks

After running the sample transaction:

```sql
SELECT order_id, customer_name, order_total
FROM order_summary
ORDER BY order_id DESC;

SELECT sku, quantity_on_hand
FROM products
WHERE sku = 'ELEC-1001';

SELECT movement_type, quantity_change, quantity_before, quantity_after
FROM inventory_movements
ORDER BY movement_id DESC;
```

Expected outcome for a fresh schema:
- An order for customer ID 1 and product ID 1 is created.
- The product stock decreases from 30 to 28.
- An inventory movement row records a change of -2.

## Validation scenarios

1. **Valid order:** quantity 2 with available stock creates an order.
2. **Invalid quantity:** zero or negative quantity raises application error `-20001`.
3. **Unknown customer:** raises application error `-20002`.
4. **Inactive product:** raises application error `-20003`.
5. **Insufficient stock:** raises application error `-20004`.
6. **Unknown product:** raises application error `-20005`.

The invalid-case blocks in `05_test_place_order.sql` are commented out to keep the default run successful. Uncomment one scenario at a time to test it.

## Resetting a development schema

For a clean rerun, drop objects in dependency order or use a disposable schema. Do not use destructive reset commands in a shared or production database.
