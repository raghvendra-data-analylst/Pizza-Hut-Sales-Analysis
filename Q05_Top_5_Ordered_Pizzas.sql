-- List the top 5 most ordered pizza types along with their quantities.
SELECT 
    pizza_types_clean.name,
    SUM(order_details.quantity) AS quantity
FROM
    pizza_types_clean
        JOIN
    pizzas ON pizza_types_clean.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types_clean.name
ORDER BY quantity DESC
LIMIT 5;