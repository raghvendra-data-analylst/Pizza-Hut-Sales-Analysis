-- Calculate the percentage contribution of each pizza type to total revenue.
SELECT
    pizza_types_clean.category,
    ROUND(
        SUM(order_details.quantity * pizzas.price) /
        (
            SELECT SUM(od.quantity * p.price)
            FROM order_details od
            JOIN pizzas p
                ON od.pizza_id = p.pizza_id
        ) * 100, 2
    ) AS revenue_percentage
FROM pizza_types_clean
JOIN pizzas
    ON pizza_types_clean.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
    ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types_clean.category
ORDER BY revenue_percentage DESC;