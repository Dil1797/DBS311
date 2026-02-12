-- ***********************
-- Name: DIL HUMYRA SULTANA BORNA
-- ID: 139166227
-- Date: 2/04/2024
-- Purpose: Lab 04 DBS311
-- ***********************

-- Q1 SOLUTION --
SELECT first_name, job_title, phone
FROM employees
WHERE job_title LIKE '%Manager';

-- Q2 SOLUTION --
SELECT COUNT(employee_id), manager_id
FROM employees
GROUP BY manager_id
ORDER BY manager_id;

-- Q3 SOLUTION --
SELECT category_id, product_name, list_price
FROM products
WHERE list_price BETWEEN 300 AND 350
AND category_id IN (4,5);

-- Q4 SOLUTION --
SELECT countries.country_name
FROM locations
JOIN countries ON locations.country_id = countries.country_id
WHERE location_id = 13;

-- Q5 SOLUTION --
SELECT DISTINCT c.customer_id,c.name AS "Customers Orders Canceled"
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Canceled'
ORDER BY c.customer_id;

-- Q6 SOLUTION --
SELECT product_name, description, list_price
FROM products
WHERE list_price=
(SELECT MIN(List_Price) FROM Products);
