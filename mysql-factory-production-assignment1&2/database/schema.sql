CREATE DATABASE manufacturing_db;
USE manufacturing_db;

CREATE TABLE factory (
    factory_id INT PRIMARY KEY,
    factory_name VARCHAR(100),
    location VARCHAR(50),
    manager_name VARCHAR(50)
);

CREATE TABLE production (
    production_id INT PRIMARY KEY,
    factory_id INT,
    product_name VARCHAR(50),
    quantity_produced INT,
    production_cost DECIMAL(10,2),
    production_date DATE,
    shift VARCHAR(10),
    FOREIGN KEY (factory_id) REFERENCES factory(factory_id)
);