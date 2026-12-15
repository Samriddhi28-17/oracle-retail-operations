# Data model

## Entities and relationships

- **CUSTOMERS**: one customer can place many orders.
- **ORDERS**: each order belongs to one customer.
- **ORDER_ITEMS**: each row links one order to one product; the current API creates one item per order.
- **PRODUCTS**: product catalogue and current stock.
- **INVENTORY_MOVEMENTS**: append-only record of stock changes captured by a trigger.

## Relationship summary

```text
CUSTOMERS 1 ───────< ORDERS 1 ───────< ORDER_ITEMS >─────── 1 PRODUCTS

PRODUCTS 1 ───────< INVENTORY_MOVEMENTS
```

## Integrity rules

- Customer email and product SKU are unique.
- Order items must reference existing orders and products.
- Quantities must be positive.
- Product stock, reorder threshold, and prices cannot be negative.
- Product active status is restricted to `Y` or `N`.
- Order status is restricted to the defined lifecycle values.

## Design decisions

The order procedure locks the selected product row with `SELECT ... FOR UPDATE` before checking stock and changing it. This reduces the risk of concurrent sessions selling more units than are available for the single-product order flow.

The stock audit trigger records the old and new quantity whenever stock changes. The audit row participates in the same transaction as the stock update, so it is rolled back if the order transaction fails.
