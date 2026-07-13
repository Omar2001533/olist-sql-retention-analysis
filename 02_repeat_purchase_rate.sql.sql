SELECT
    repeat_customers.orders_count,
    COUNT(*) AS number_of_customers
FROM (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS orders_count
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
) AS repeat_customers
GROUP BY repeat_customers.orders_count
ORDER BY repeat_customers.orders_count;