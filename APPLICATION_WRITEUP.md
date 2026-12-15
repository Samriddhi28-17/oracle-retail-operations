# EY application write-up (under 300 words)

I developed an Oracle Database project that models the core operations of a small retail business, focusing on customer records, product information, order processing, and inventory control. The objective was to apply relational database concepts to a practical business workflow while maintaining data accuracy and traceability.

I designed a relational schema for customers, products, orders, order items, and inventory movements. I used primary and foreign keys to define relationships, along with unique and check constraints to prevent duplicate identifiers and invalid values such as negative prices, negative stock, or non-positive order quantities.

To implement the order workflow, I created a PL/SQL package procedure that validates the customer and product, checks product availability, creates an order, records the order item, and updates stock. The procedure uses row-level locking while checking inventory and includes transaction handling so that failed operations are rolled back. I also implemented a database trigger to record stock changes with the previous and updated quantities.

I added SQL views for order summaries and low-stock products, then wrote reporting queries to examine monthly sales, best-selling products, replenishment needs, and customer order value. I included fictional sample records and execution scripts so that the database workflow can be reproduced and reviewed.

This project helped me practise Oracle SQL, PL/SQL, relational schema design, constraints, joins, views, triggers, and transaction management. It also strengthened my understanding of how database design and validation rules support reliable business operations.
