# Mysql-factory-production-assignment
MySQL assignment implementing factory &amp; production database with joins and aggregations.

# MySQL Factory & Production Database Assignment

## 📌 Overview
This repository contains a complete MySQL database assignment based on a *Factory and Production Management System*.  
It demonstrates practical usage of SQL concepts including *DDL, DML, joins, aggregate functions, grouping, sorting, and filtering*.

The project is designed to be *academically correct* and *industry-presentable*, making it suitable for portfolios and interviews.

---

## 🏭 Database Details

*Database Name:* manufacturing_db

### Tables Used

#### Factory Table
- factory_id
- factory_name
- location
- manager_name

#### Production Table
- production_id
- factory_id
- product_name
- quantity_produced
- production_cost
- production_date
- shift

Relationship:
- factory.factory_id → production.factory_id

---

## 📂 Assignment Breakdown

### ✅ Part A & B
- Basic SELECT queries
- Filtering using WHERE
- Sorting using ORDER BY
- Date functions
- Calculated columns and aliases

### ✅ Part C (Aggregations & Grouping)
- Total quantity per product
- Total production cost per factory
- Average quantity per shift
- Count of production records per factory
- Product-wise total, average, and overall cost

### ✅ Part D (Advanced Queries)
- Factory-wise production analysis
- Top 3 products by quantity
- Bottom 5 production records by cost
- Multi-level sorting using ORDER BY
- JOIN-based reporting queries

---

## 🛠️ SQL Concepts Covered
- CREATE DATABASE & TABLE
- INSERT statements
- INNER JOIN
- GROUP BY
- ORDER BY
- Aggregate Functions (SUM, AVG, COUNT, MAX, MIN)
- LIMIT
- Aliases
- Date functions (YEAR)

---

## ▶️ How to Run This Project

1. Clone the repository
   ```bash
   git clone https://github.com/Mahesh250305/Mysql-factory-production-assignment.git
