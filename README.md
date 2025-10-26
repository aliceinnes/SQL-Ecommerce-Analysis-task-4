# Task 4: E-Commerce Database Analysis (SQL)

This project involved setting up a relational e-commerce database in MySQL Workbench and analyzing it with SQL.

## Database Setup
1.  Created a new schema named `ecommerce`.
2.  Imported 4 `.csv` files from the Olist dataset: `customers`, `orders`, `order_items`, and `products`.
3.  Used `LOAD DATA INFILE` commands to load the data, including handling `NULL` values for dates and integers to fix import errors.

## SQL Analysis
The attached `.sql` file (`Task4_Ecommerce_Queries.sql`) contains 10 queries that satisfy the task requirements:
* `SELECT`, `FROM`, `WHERE`, and `ORDER BY`
* Aggregate functions: `COUNT()`, `AVG()`, and `SUM()`
* `GROUP BY` to analyze data by category
* `INNER JOIN` and `LEFT JOIN` to combine multiple tables
* Subqueries (queries within other queries)
* Creating and using a `VIEW` (named `customer_order_details`)