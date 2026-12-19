-- Join the necessary tables to find the total quantity of each pizza cotegory.
SELECT 
    pizza_types_clean.category,
    SUM(order_details.quantity) AS quantity
FROM
    pizza_types_clean
        JOIN
    pizzas ON pizza_types_clean.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizza_types_clean.category
ORDER BY quantity DESC;