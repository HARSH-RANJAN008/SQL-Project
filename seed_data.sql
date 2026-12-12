SET search_path TO retail_analytics;

INSERT INTO customers (customer_id, first_name, last_name, email, city, signup_date) VALUES
(1, 'Aarav', 'Shah', 'aarav.shah@example.com', 'Mumbai', '2024-01-12'),
(2, 'Diya', 'Patel', 'diya.patel@example.com', 'Ahmedabad', '2024-01-25'),
(3, 'Rohan', 'Iyer', 'rohan.iyer@example.com', 'Chennai', '2024-02-10'),
(4, 'Ananya', 'Rao', 'ananya.rao@example.com', 'Bengaluru', '2024-02-18'),
(5, 'Kabir', 'Mehta', 'kabir.mehta@example.com', 'Pune', '2024-03-02'),
(6, 'Isha', 'Nair', 'isha.nair@example.com', 'Kochi', '2024-03-15'),
(7, 'Arjun', 'Das', 'arjun.das@example.com', 'Kolkata', '2024-04-01'),
(8, 'Mira', 'Singh', 'mira.singh@example.com', 'Delhi', '2024-04-20'),
(9, 'Neel', 'Verma', 'neel.verma@example.com', 'Jaipur', '2024-05-06'),
(10, 'Sara', 'Khan', 'sara.khan@example.com', 'Hyderabad', '2024-05-22');

INSERT INTO categories (category_id, category_name) VALUES
(1, 'Electronics'), (2, 'Home & Kitchen'), (3, 'Books'), (4, 'Fitness');

INSERT INTO products (product_id, product_name, category_id, unit_price) VALUES
(1, 'Wireless Mouse', 1, 799.00),
(2, 'Bluetooth Headphones', 1, 2499.00),
(3, 'USB-C Hub', 1, 1799.00),
(4, 'Desk Lamp', 2, 1299.00),
(5, 'Insulated Bottle', 2, 599.00),
(6, 'Coffee Maker', 2, 3499.00),
(7, 'SQL for Beginners', 3, 599.00),
(8, 'Data Analytics Handbook', 3, 899.00),
(9, 'Notebook Set', 3, 299.00),
(10, 'Yoga Mat', 4, 999.00),
(11, 'Resistance Bands', 4, 499.00),
(12, 'Adjustable Dumbbell', 4, 2999.00);

INSERT INTO orders (order_id, customer_id, order_date, order_status) VALUES
(1001, 1, '2024-01-15', 'completed'),
(1002, 2, '2024-01-20', 'completed'),
(1003, 3, '2024-02-12', 'completed'),
(1004, 1, '2024-02-18', 'completed'),
(1005, 4, '2024-02-25', 'canceled'),
(1006, 5, '2024-03-04', 'completed'),
(1007, 6, '2024-03-12', 'completed'),
(1008, 2, '2024-03-19', 'completed'),
(1009, 7, '2024-04-05', 'completed'),
(1010, 8, '2024-04-11', 'pending'),
(1011, 3, '2024-04-22', 'completed'),
(1012, 9, '2024-05-08', 'completed'),
(1013, 10, '2024-05-17', 'completed'),
(1014, 4, '2024-05-25', 'completed'),
(1015, 1, '2024-06-02', 'completed'),
(1016, 5, '2024-06-10', 'completed'),
(1017, 6, '2024-06-18', 'canceled'),
(1018, 7, '2024-06-22', 'completed'),
(1019, 8, '2024-06-27', 'completed'),
(1020, 10, '2024-06-29', 'completed');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1001, 1, 1, 799.00), (1001, 7, 1, 599.00),
(1002, 2, 1, 2499.00), (1002, 5, 2, 599.00),
(1003, 8, 1, 899.00), (1003, 9, 3, 299.00),
(1004, 3, 1, 1799.00), (1004, 1, 1, 799.00),
(1005, 6, 1, 3499.00),
(1006, 12, 1, 2999.00), (1006, 11, 2, 499.00),
(1007, 10, 1, 999.00), (1007, 5, 1, 599.00),
(1008, 4, 1, 1299.00), (1008, 9, 2, 299.00),
(1009, 2, 1, 2499.00), (1009, 3, 1, 1799.00),
(1010, 10, 1, 999.00),
(1011, 7, 2, 599.00), (1011, 8, 1, 899.00),
(1012, 6, 1, 3499.00), (1012, 5, 2, 599.00),
(1013, 12, 1, 2999.00), (1013, 10, 1, 999.00),
(1014, 4, 1, 1299.00), (1014, 1, 2, 799.00),
(1015, 2, 1, 2399.00), (1015, 7, 1, 599.00),
(1016, 11, 3, 499.00), (1016, 5, 1, 599.00),
(1017, 12, 1, 2999.00),
(1018, 3, 1, 1799.00), (1018, 8, 2, 899.00),
(1019, 6, 1, 3499.00), (1019, 4, 1, 1299.00),
(1020, 2, 1, 2499.00), (1020, 10, 1, 999.00);

-- Advance identity sequences after inserting explicit sample IDs.
SELECT setval(pg_get_serial_sequence('customers', 'customer_id'), (SELECT MAX(customer_id) FROM customers));
SELECT setval(pg_get_serial_sequence('categories', 'category_id'), (SELECT MAX(category_id) FROM categories));
SELECT setval(pg_get_serial_sequence('products', 'product_id'), (SELECT MAX(product_id) FROM products));
SELECT setval(pg_get_serial_sequence('orders', 'order_id'), (SELECT MAX(order_id) FROM orders));
SELECT setval(pg_get_serial_sequence('order_items', 'order_item_id'), (SELECT MAX(order_item_id) FROM order_items));
