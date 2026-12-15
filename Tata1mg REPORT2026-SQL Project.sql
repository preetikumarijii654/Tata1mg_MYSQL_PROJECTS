-- 1) total orders, delivered and revenue and average order value . of 2026
SELECT * FROM orders;
SELECT count(order_id) AS total_orders from orders
WHERE year(order_datetime) = 2026 AND month(order_datetime) = 10 ;

SELECT COUNT(order_status) FROM orders
 WHERE order_status = 'Delivered' AND year(order_datetime) = 2026 AND month(order_datetime) = 10;
 ;

SELECT round(SUM(order_value)/count(order_id),2) as AOV FROM orders
WHERE year(order_datetime) = 2026 AND month(order_datetime) = 10;

SELECT SUM(order_value) as revenue FROM orders
 WHERE order_status = 'Delivered' AND
year(order_datetime) = 2026 AND month(order_datetime) = 10;


-- 2) List the top 10 cities by number of orders, with each city’s % share of all orders.​

SELECT cities.city_name,
count(orders.order_id) AS total_orders,
 concat(round((count(orders.order_id) / (SELECT COUNT(order_id) from orders))*100 ,2),"%") AS percent_of_order
 FROM cities JOIN customers
 ON cities.city_id = customers.city_id
JOIN orders 
ON customers.customer_id = orders.customer_id
GROUP BY cities.city_name
ORDER BY total_orders DESC 
LIMIT 10;

-- 3) for each express city , find the % of express orders delivered after 60 min.
WITH cte1 AS( SELECT cities.city_name , 
timestampdiff(minute, orders.order_datetime , orders.delivered_datetime) AS minutes_taken
FROM cities JOIN customers
USING(city_id)
JOIN orders
USING(customer_id) 
WHERE orders.delivery_type = 'Express' )

SELECT city_name , count(minutes_taken) AS express_orders,
concat(round((SUM(minutes_taken >60)/COUNT(minutes_taken))*100 ,2) ,"%") AS percent_of_late_express_orders
FROM cte1
GROUP BY city_name
ORDER BY percent_of_late_express_orders DESC;

-- 4)compare fever and cold sales in sep-oct 2026 with
--      sep-oct 2025, YOY growth 
WITH cte1 AS ( SELECT cities.region,
orders.order_datetime,
order_items.quantity*order_items.unit_price AS sales
FROM cities JOIN customers
USING(city_id)
JOIN orders 
USING(customer_id)
JOIN order_items
USING(order_id)
JOIN products
USING(product_id)
WHERE order_items.item_status = 'fulfilled' AND
products.category = 'Fever & Cold' AND
orders.order_status = 'Delivered'),


cte2025 AS ( SELECT region, SUM(sales) AS sales_25
FROM cte1
WHERE order_datetime >= '2025-09-01' AND order_datetime <= '2025-10-31'
GROUP BY region ),

cte2026 AS ( SELECT region, SUM(sales) AS sales_26
FROM cte1
WHERE order_datetime >= '2026-09-01' AND order_datetime <= '2026-10-31'
GROUP BY region )

SELECT cte2025.region ,
cte2025.sales_25, cte2026.sales_26,
round(((cte2026.sales_26 - cte2025.sales_25)/cte2025.sales_25)*100,2)AS yoy
FROM cte2025 JOIN cte2026
USING(region)
ORDER BY yoy DESC;
SELECT * from cities;
SELECT * from lab_bookings;
SELECT * FROM lab_tests;
SELECT * FROM phlebotomists;

-- 5) count fever panel test booking per city per week since aug 2026. 
-- flag week that jumped more than 50% over the previous week.
WITH weekly_bookings AS( SELECT cities.city_name,
yearweek(lab_bookings.booking_datetime, 1) AS week_no,
COUNT(*) AS total_bookings
FROM cities JOIN phlebotomists
USING(city_id)
JOIN lab_bookings
USING(phlebotomist_id)
JOIN lab_tests
USING(test_id)
WHERE lab_tests.test_category = 'Fever Panel' AND
lab_bookings.booking_datetime >= '2026-08-01'
GROUP BY cities.city_name, yearweek(lab_bookings.booking_datetime ,1)
HAVING COUNT(*)>=15),

weekly_comparison AS( SELECT city_name,
week_no,
total_bookings,
LAG(total_bookings) OVER (PARTITION BY city_name
ORDER BY week_no) AS prev_week_bookings FROM weekly_bookings)

SELECT city_name,
week_no,
total_bookings,
prev_week_bookings,
round(((total_bookings - prev_week_bookings)/prev_week_bookings)*100,2) AS growth,
CASE 
    WHEN ((total_bookings - prev_week_bookings)/prev_week_bookings)*100 >50 THEN 'Yes(jumped >50%)'
    ELSE 'No'
    END as jump_flag FROM weekly_comparison 
    ORDER BY city_name , week_no;


