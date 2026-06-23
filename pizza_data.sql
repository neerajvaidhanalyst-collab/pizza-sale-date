create database pizza;
use pizza;

create table orders(
	order_id int primary key,
    order_date date not null,
    order_time time not null
);

-- Retrieve the total number of orders place
use pizza;
SELECT 
    COUNT(order_id) AS total_orders
FROM
    orders;
    
    -- Calculate the total revenue generated from pizza sales.

SELECT 
    ROUND(SUM(order_details.quantity * pizzas.price),
            0) AS total_revenue
FROM
    order_details
        JOIN
    pizzas ON order_details.pizza_id = pizzas.pizza_id;

-- Identify the highest-priced pizza.

SELECT 
    pizza_types.name AS name, SUM(pizzas.price) AS highest_price
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
GROUP BY name
ORDER BY highest_price DESC
LIMIT 1;

-- Identify the most common pizza size ordered.

select count(order_details.quantity) as quentity,pizzas.size as size
from order_details
join pizzas
on order_details.pizza_id = pizzas.pizza_id
group by pizzas.size
order by quentity desc;

-- List the top 5 most ordered pizza types along with their quantities.

select pizza_types.name,sum(order_details.quantity) as quantity
from pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details
on order_details.pizza_id = pizzas.pizza_id
group by pizza_types.name
order by quantity desc limit 5;

-- Join the necessary tables to find the total quantity of each pizza category ordered.

use pizza;

SELECT 
    pizza_types.category AS category,
    SUM(order_details.quantity) AS quantity
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY category;



-- Determine the distribution of orders by hour of the day.

use pizza;

SELECT 
    COUNT(order_id) AS orders, HOUR(order_time) AS hours
FROM
    orders
GROUP BY hours;

-- Join relevant tables to find the category-wise distribution of pizzas.

SELECT 
    category, COUNT(name)
FROM
    pizza_types
GROUP BY category;

-- Group the orders by date and calculate the average number of pizzas ordered per day.

SELECT 
    ROUND(AVG(quantity), 0)
FROM
    (SELECT 
        orders.order_date AS order_date,
            SUM(order_details.quantity) AS quantity
    FROM
        orders
    JOIN order_details ON orders.order_id = order_details.order_id
    GROUP BY order_date) AS order_quantity;
    
    -- Determine the top 3 most ordered pizza types based on revenue.

SELECT 
    pizza_types.name,
    SUM(order_details.quantity * pizzas.price) AS revenu
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY name
ORDER BY revenu DESC
LIMIT 3;

-- Calculate the percentage contribution of each pizza type to total revenue.

SELECT 
    pizza_types.category,
    (ROUND(SUM(order_details.quantity * pizzas.price) / (SELECT 
                    SUM(order_details.quantity * pizzas.price)
                FROM
                    pizza_types
                        JOIN
                    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
                        JOIN
                    order_details ON order_details.pizza_id = pizzas.pizza_id),
            2)) * 100 AS revenue_persentage
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY category;

-- Analyze the cumulative revenue generated over time.
 
 select order_date,
 sum(revenue) over (order by order_date) as cum_revenue
 from (select orders.order_date as order_date,
 sum(order_details.quantity * pizzas.price) as revenue
 from orders join
 order_details
 on orders.order_id = order_details.order_id
 join pizzas
 on pizzas.pizza_id = order_details.pizza_id
 group by orders.order_date) as temp;
 
 -- Determine the top 3 most ordered pizza types based on revenue for each pizza category.

select category,name,revenue
from
(select category,name,revenue,
rank() over (partition by category order by revenue desc) as rn
from
(select pizza_types.category as category,pizza_types.name as name,
sum((order_details.quantity) * pizzas.price) as revenue
from pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details
on order_details.pizza_id = pizzas.pizza_id
group by pizza_types.category,pizza_types.name) as a) as b
where rn <=3;




 
 
















    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    