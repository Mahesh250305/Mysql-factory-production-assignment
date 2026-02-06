select * from production;

select product_name, quantity_produced from production;

select * from production where quantity_produced > 150;

select * from production where production_cost < 50000;

select * from production where quantity_produced between 80 and 120;

select * from production where product_name = "Gear Box";

select * from production where shift = "Day";

select product_name, shift from production where shift = "Night";

select distinct product_name from production;

select distinct shift from production;

select * from production order by production_cost ASC;

select * from production order by quantity_produced DESC;

select * from production order by production_date DESC;

select * from production limit 5;

select * from production order by quantity_produced DESC limit 3;

select * from production limit 5 offset 5;

select f.factory_name, p.* from production p join factory f on p.factory_id = f.factory_id;

SELECT f.factory_name, SUM(p.quantity_produced) AS total_quantity
FROM production p
JOIN factory f ON p.factory_id = f.factory_id
GROUP BY f.factory_name;

SELECT p.product_name  
FROM production p
JOIN factory f ON p.factory_id = f.factory_id
WHERE f.location = 'Pune';

SELECT f.factory_name, p.product_name, p.production_cost
FROM production p
JOIN factory f ON p.factory_id = f.factory_id
WHERE p.production_cost > 60000;

SELECT f.factory_name, p.product_name, p.production_cost
FROM production p
JOIN factory f ON p.factory_id = f.factory_id
WHERE p.shift = 'Day'
ORDER BY p.production_cost DESC
LIMIT 5;

SELECT DISTINCT p.product_name
FROM production p
JOIN factory f ON p.factory_id = f.factory_id
WHERE f.location IN ('Bangalore', 'Pune');

SELECT p.product_name, p.quantity_produced, f.factory_name
FROM production p
JOIN factory f ON p.factory_id = f.factory_id
ORDER BY p.quantity_produced DESC
LIMIT 5 OFFSET 2;

SELECT f.factory_name, p.product_name, p.production_cost, p.shift
FROM production p
JOIN factory f ON p.factory_id = f.factory_id
WHERE p.production_cost BETWEEN 40000 AND 70000
AND p.shift = 'Night'
AND f.location IN ('Hyderabad', 'Chennai');

SELECT f.factory_name, p.product_name, p.quantity_produced
FROM production p
JOIN factory f ON p.factory_id = f.factory_id
WHERE p.quantity_produced > 100
AND p.product_name <> 'Brake Pad'
ORDER BY f.factory_name ASC, p.quantity_produced DESC;