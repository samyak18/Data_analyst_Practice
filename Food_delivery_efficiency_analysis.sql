Create database food_delivery;
select * from `food_delivery_route_efficiency_dataset`;
#checking duplicates
select order_id, count(*) total_count from `food_delivery_route_efficiency_dataset` group by order_id having total_count > 1;
select count(order_id) as total_count from food_delivery_route_efficiency_dataset;
select count(distinct traffic_level) as total_count from `food_delivery_route_efficiency_dataset`;
select count(distinct customer_zone) as total_count from `food_delivery_route_efficiency_dataset`;
select count(distinct customer_zone) as total_count from `food_delivery_route_efficiency_dataset`; 
select count(distinct delivery_mode) from food_delivery_route_efficiency_dataset;
select count(distinct delivery_time_min) from food_delivery_route_efficiency_dataset;

#Checking for nulls 
select traffic_level from food_delivery_route_efficiency_dataset where traffic_level is null;
select customer_zone from food_delivery_route_efficiency_dataset where customer_zone is null;
select delivery_mode from food_delivery_route_efficiency_dataset where delivery_mode is null;
select delivery_time_min from food_delivery_route_efficiency_dataset where delivery_time_min is null;

-- Overall business KPIs -- 
#Total distance
select round(sum(distance_km),0) total_distance from food_delivery_route_efficiency_dataset;

#Average distance
select round(avg(distance_km),0) average_distance from food_delivery_route_efficiency_dataset;

#Total route length 
select round(sum(route_length_km),0) total_route_length from food_delivery_route_efficiency_dataset;

#Average route length 
select round(avg(route_length_km),0) average_route_length from food_delivery_route_efficiency_dataset;

-- Distance analysis -- 
#Total distance by customer zone
select round(sum(distance_km),0) total_distance, customer_zone 
from food_delivery_route_efficiency_dataset group by customer_zone;

#Total distance by restaurant zone
select round(sum(distance_km),0) total_distance, restaurant_zone 
from food_delivery_route_efficiency_dataset group by restaurant_zone;

#Total distance by delivery mode
select round(sum(distance_km),0) total_distance, delivery_mode
from food_delivery_route_efficiency_dataset group by delivery_mode;

#Average distance by customer zone
select round(avg(distance_km),0) average_distance, customer_zone 
from food_delivery_route_efficiency_dataset group by customer_zone;

#Average distance by restaurant zone
select round(avg(distance_km),0) average_distance, restaurant_zone 
from food_delivery_route_efficiency_dataset group by restaurant_zone;

#Total route length by customer_zone
select round(sum(route_length_km),0) total_route_length, customer_zone from food_delivery_route_efficiency_dataset group by customer_zone;

#Total route_length by restaurant zone
select round(sum(route_length_km),0) total_route_length, restaurant_zone from food_delivery_route_efficiency_dataset group by restaurant_zone;

#Top 3 customer zones by total_distance
select round(sum(distance_km),0) total_distance, customer_zone
from food_delivery_route_efficiency_dataset group by customer_zone order by total_distance DESC limit 3; 

#Top 3 restaurant zones by route_length
select round(sum(route_length_km),0) route_length, restaurant_zone
from food_delivery_route_efficiency_dataset group by restaurant_zone order by route_length DESC limit 3; 