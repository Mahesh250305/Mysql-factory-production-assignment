USE manufacturing_db;

select * from factory;
select * from production;

------------
## PART A
------------
SELECT 
product_name, 
quantity_produced,
    production_cost,
    (production_cost/quantity_produced) AS cost_per_unit
FROM production;

SELECT 
    product_name,
    production_date,
    YEAR(production_date) AS production_year
FROM production;

SELECT 
    product_name,
    production_cost,
    production_cost * 1.10 AS estimated_future_cost
FROM production;

SELECT 
    product_name,
    quantity_produced,
    production_cost,
    (quantity_produced * production_cost) AS production_value
FROM production;

SELECT 
    production_id,
    quantity_produced,
    (250 - quantity_produced) AS remaining_capacity
FROM production;

------------
## PART B
------------

SELECT 
    SUM(quantity_produced) AS total_quantity_produced
FROM production;

SELECT 
    AVG(production_cost) AS average_production_cost
FROM production;

SELECT 
    MAX(quantity_produced) AS max_quantity,
    MIN(quantity_produced) AS min_quantity
FROM production;

SELECT 
    COUNT(*) AS night_shift_records
FROM production
WHERE shift = 'Night';

SELECT 
    COUNT(DISTINCT product_name) AS total_distinct_products
FROM production;

-----------
## PART C
-----------

SELECT 
    product_name,
    SUM(quantity_produced) AS total_quantity
FROM production
GROUP BY product_name;

SELECT 
    f.factory_name,
    SUM(p.production_cost) AS total_production_cost
FROM factory f
JOIN production p
ON f.factory_id = p.factory_id
GROUP BY f.factory_name;

SELECT 
    shift,
    AVG(quantity_produced) AS avg_quantity_produced
FROM production
GROUP BY shift;

SELECT 
    f.factory_name,
    COUNT(p.production_id) AS production_count
FROM factory f
JOIN production p
ON f.factory_id = p.factory_id
GROUP BY f.factory_name;

SELECT 
    product_name,
    SUM(quantity_produced) AS total_quantity,
    AVG(production_cost) AS average_cost,
    SUM(production_cost) AS total_cost
FROM production
GROUP BY product_name;

----------
## PART D
----------

SELECT 
    f.factory_name,
    SUM(p.quantity_produced) AS total_quantity
FROM factory f
JOIN production p
ON f.factory_id = p.factory_id
GROUP BY f.factory_name
ORDER BY total_quantity DESC;

SELECT 
    f.factory_name,
    SUM(p.production_cost) AS total_production_cost
FROM factory f
JOIN production p
ON f.factory_id = p.factory_id
GROUP BY f.factory_name
ORDER BY total_production_cost DESC;

SELECT 
    product_name,
    SUM(quantity_produced) AS total_quantity
FROM production
GROUP BY product_name
ORDER BY total_quantity DESC
LIMIT 3;

SELECT *
FROM production
ORDER BY production_cost ASC
LIMIT 5;

SELECT 
    f.factory_name,
    p.product_name,
    p.production_cost
FROM factory f
JOIN production p
ON f.factory_id = p.factory_id
ORDER BY f.factory_name ASC, p.production_cost ASC;