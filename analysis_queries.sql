SET search_path TO retail_analytics;

-- 1. Monthly revenue, completed order count, and average order value.
WITH order_totals AS (
    SELECT order_id, order_date, SUM(line_revenue) AS order_revenue
    FROM completed_order_lines
    GROUP BY order_id, order_date
)
SELECT date_trunc('month', order_date)::date AS month,
       COUNT(*) AS completed_orders,
       ROUND(SUM(order_revenue), 2) AS revenue,
       ROUND(AVG(order_revenue), 2) AS average_order_value
FROM order_totals
GROUP BY date_trunc('month', order_date)
ORDER BY month;

-- 2. Category performance (LEFT JOIN retains categories without sales).
SELECT c.category_name,
       COALESCE(SUM(col.line_revenue), 0)::numeric(12, 2) AS revenue,
       COALESCE(SUM(col.quantity), 0) AS units_sold
FROM categories AS c
LEFT JOIN products AS p ON p.category_id = c.category_id
LEFT JOIN completed_order_lines AS col ON col.product_id = p.product_id
GROUP BY c.category_id, c.category_name
ORDER BY revenue DESC;

-- 3. Customer lifetime value and repeat-purchase segment.
WITH customer_orders AS (
    SELECT o.customer_id,
           COUNT(DISTINCT o.order_id) AS completed_orders,
           SUM(oi.quantity * oi.unit_price) AS lifetime_revenue
    FROM orders AS o
    JOIN order_items AS oi ON oi.order_id = o.order_id
    WHERE o.order_status = 'completed'
    GROUP BY o.customer_id
)
SELECT c.customer_id,
       c.first_name || ' ' || c.last_name AS customer_name,
       COALESCE(co.completed_orders, 0) AS completed_orders,
       COALESCE(co.lifetime_revenue, 0)::numeric(12, 2) AS lifetime_revenue,
       CASE WHEN COALESCE(co.completed_orders, 0) >= 2 THEN 'Repeat' ELSE 'One-time / no purchase' END AS segment
FROM customers AS c
LEFT JOIN customer_orders AS co ON co.customer_id = c.customer_id
ORDER BY lifetime_revenue DESC, customer_name;

-- 4. Top products by revenue within each category (window function).
WITH product_revenue AS (
    SELECT c.category_name, p.product_name,
           COALESCE(SUM(col.line_revenue), 0) AS revenue
    FROM categories AS c
    JOIN products AS p ON p.category_id = c.category_id
    LEFT JOIN completed_order_lines AS col ON col.product_id = p.product_id
    GROUP BY c.category_name, p.product_id, p.product_name
), ranked_products AS (
    SELECT *, DENSE_RANK() OVER (PARTITION BY category_name ORDER BY revenue DESC) AS category_rank
    FROM product_revenue
)
SELECT category_name, product_name, revenue::numeric(12, 2) AS revenue, category_rank
FROM ranked_products
WHERE category_rank <= 3
ORDER BY category_name, category_rank, product_name;

-- 5. Running monthly revenue total (CTE + window frame).
WITH monthly_revenue AS (
    SELECT date_trunc('month', order_date)::date AS month,
           SUM(line_revenue) AS revenue
    FROM completed_order_lines
    GROUP BY date_trunc('month', order_date)
)
SELECT month,
       revenue::numeric(12, 2) AS monthly_revenue,
       SUM(revenue) OVER (ORDER BY month ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)::numeric(12, 2) AS running_revenue
FROM monthly_revenue
ORDER BY month;

-- 6. Repeat purchase rate among customers with at least one completed order.
WITH customer_order_counts AS (
    SELECT customer_id, COUNT(DISTINCT order_id) AS order_count
    FROM orders
    WHERE order_status = 'completed'
    GROUP BY customer_id
)
SELECT COUNT(*) AS purchasing_customers,
       COUNT(*) FILTER (WHERE order_count >= 2) AS repeat_customers,
       ROUND(100.0 * COUNT(*) FILTER (WHERE order_count >= 2) / NULLIF(COUNT(*), 0), 1) AS repeat_customer_pct
FROM customer_order_counts;
