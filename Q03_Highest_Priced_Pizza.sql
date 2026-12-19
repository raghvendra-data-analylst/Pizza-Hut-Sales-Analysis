-- Identify the highest-priced pizza.

SELECT 
    pizza_types_clean.name, pizzas.price
FROM
    pizza_types_clean
        JOIN
    pizzas ON pizza_types_clean.pizza_type_id = pizzas.pizza_type_id
ORDER BY pizzas.price DESC
LIMIT 1;
