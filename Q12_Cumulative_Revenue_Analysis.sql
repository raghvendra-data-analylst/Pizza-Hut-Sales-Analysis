-- Analyze the cumulative revenue generated over time.
select date,
sum(revenue) over (order by date) as cum_revenue
from
(SELECT 
    orders.date,
    SUM(order_details.quantity*pizzas.price) AS revenue
FROM
    order_details
        JOIN
    pizzas ON order_details.pizza_id = pizzas.pizza_id
        JOIN
    orders ON orders.order_id = order_details.order_id
GROUP BY orders.date) as sales;