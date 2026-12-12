# Retail Sales & Customer Analytics (PostgreSQL)

A portfolio SQL project for exploring retail sales, product performance, and customer behavior. It demonstrates relational table design, data integrity, joins, aggregations, CTEs, date analysis, and window functions.

## Business questions answered

1. How much revenue and how many orders were recorded each month?
2. Which product categories and products generate the most revenue?
3. Who are the top customers by lifetime spend?
4. What is the average order value by month?
5. Which products contribute the most revenue within each category?
6. How many customers made repeat purchases?

## Requirements

PostgreSQL 13 or later. The scripts use standard PostgreSQL features and can be run in pgAdmin or `psql`.

## Run the project

Create or select a database, then run the files in this order:

```bash
psql -d retail_analytics -f schema.sql
psql -d retail_analytics -f seed_data.sql
psql -d retail_analytics -f analysis_queries.sql
```

Or open the three files in pgAdmin and execute them in the same order. `schema.sql` drops and recreates the `retail_analytics` schema, so rerunning it resets this project’s tables and data.

## Data model

- `customers`: customer profile and signup date
- `categories`: product category lookup
- `products`: catalog, price, and category
- `orders`: order date, customer, and status
- `order_items`: products, quantity, and the unit price captured at purchase time

`order_items.unit_price` preserves the sale-time price if the catalog price later changes. Revenue analyses include only `completed` orders; canceled and pending orders are excluded.

## Project files

- `schema.sql` — schema, tables, constraints, indexes, and a revenue view
- `seed_data.sql` — reproducible sample records
- `analysis_queries.sql` — six documented business analyses

## Notes

The data is fictional and created for demonstration. The project is intentionally small enough to inspect and run locally. To adapt it, update the sample records and business rules (especially which order statuses count as revenue).

## Browser project

The repository also includes a small HTML, CSS, and JavaScript task tracker in [`web-task-tracker`](web-task-tracker/README.md). Open `web-task-tracker/index.html` in a browser to use it; tasks are saved locally in that browser.
