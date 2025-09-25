# Task 3: Writing Basic SELECT Queries

This folder includes runnable SQL scripts for both SQLite and MySQL to practice basic data retrieval:

- `sql/sample_schema_and_queries_sqlite.sql` — Use with DB Browser for SQLite
- `sql/sample_schema_and_queries_mysql.sql` — Use with MySQL Workbench

Both scripts:
- Create a tiny ecommerce-like schema (`customers`, `products`, `orders`, `order_items`)
- Insert sample data
- Demonstrate:
  - SELECT * and selecting specific columns
  - WHERE with AND/OR
  - LIKE pattern matching
  - BETWEEN ranges
  - ORDER BY (ASC/DESC)
  - LIMIT (and OFFSET)
  - Bonus: Simple JOIN, GROUP BY, HAVING

## How to run (SQLite)
1. Open DB Browser for SQLite
2. Create a new database (File > New Database…) or open an existing `.sqlite` file.
3. Go to the Execute SQL tab.
4. Open or paste `sql/sample_schema_and_queries_sqlite.sql` and click Run All.
5. Re-run individual SELECT blocks to see results; each block is commented.

## How to run (MySQL)
1. Open MySQL Workbench and connect to your server.
2. Open a new SQL tab.
3. Open or paste `sql/sample_schema_and_queries_mysql.sql` and run it.
   - It creates a database `demo_selects` and uses it.
4. Execute individual SELECT statements to explore results.

## Notes
- You can safely re-run the scripts; they drop and recreate tables (and the database for MySQL).
- The examples aim to give a quick, clear understanding of SELECT fundamentals. Modify the queries to experiment with filters, sorting, and limits.
