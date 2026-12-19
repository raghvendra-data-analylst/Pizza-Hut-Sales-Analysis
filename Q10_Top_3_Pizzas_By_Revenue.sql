-- Determine the top 3 most ordered pizza types based on revenue.
SELECT
    pizza_types_clean.name,
    SUM(order_details.quantity * pizzas.price) AS revenue
FROM pizza_types_clean
JOIN pizzas
    ON pizzas.pizza_type_id = pizza_types_clean.pizza_type_id
JOIN order_details
    ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types_clean.name
ORDER BY revenue DESC
LIMIT 3;
