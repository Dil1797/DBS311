--Retrieving Data From Multiple Tables Using SELECT

SELECT LOCATION_Id, Country_id
FROM Locations
WHERE COUNTRY_ID = 'UK';

--If want to add space in the from location table then need to use the "".
SELECT Locations. Country_id AS FromLocationTable,
       Locations.City,
       Countries.country_id AS FromCountriesTable,
       Countries.country_name
FROM Locations, countries
WHERE Locations.country_id = Countries.country_id;

SELECT Products.Product_id,
       Products.Product_name,
       Inventories.Warehouse_id,
       Warehouses.warehouse_name
FROM Inventories,Products,warehouses
WHERE inventories.product_id = products.product_id AND Warehouses.warehouse_id = Inventories.warehouse_id;

--write a query where Employee_id<107 & Employee_id DESC;
SELECT *
FROM employees;

SELECT First_Name, Employee_id
FROM employees
WHERE Employee_id<107  
ORDER BY Employee_id DESC;


--Find employees whose ID BETWEEN 45 to 50
SELECT *
FROM Employees;








--WHOSE MANAGER ID IS 9
SELECT MANAGER_ID,First_Name,Last_Name,Employee_id
FROM employees
WHERE Manager_id =47
ORDER BY employee_id;


SELECT Employee_id,first_name,email,phone
FROM employees
WHERE Employee_id BETWEEN 1 AND 15;


SELECT First_Name,email,job_title
FROM employees
WHERE job_title
LIKE'%Representative';


--FIND EMPLOYEES WHOSE JOB TITLE STARTS WITH SALE



--Find ALL the manager ID without Duplicates SORT them BY MANAGER ID
--distinc is to avoid the duplicate and the count is to count the number.
SELECT COUNT(Manager_ID)
FROM Employees
ORDER BY MANAGER_ID;

SELECT COUNT(DISTINCT(Manager_ID))
FROM Employees;


SELECT MANAGER_ID
FROM Employees;

SELECT COUNT(DISTINCT(job_title))
FROM Employees;

SELECT DISTINCT(job_title)
FROM Employees;


SELECT *
FROM locations
WHERE city IN ('Bombay', 'Toronto', 'Sydney', 'London', 'Tokyo');

SELECT SUM(quantity) AS sum_of_quantity
FROM Order_items;

/*FIND LOCATION ID,COUNTRY ID FROM LOCATIONS WHERE COUNTRY ID IS UK
DISPLAY CITY WHICH ARE BOMBAY AND TORONTO using location table*/


SELECT *
FROM customers
WHERE customers.name LIKE 'Ge__________%';

SELECT * 
FROM Customers
WHERE Customer_ID IN 
(SELECT Customer_ID FROM Orders);