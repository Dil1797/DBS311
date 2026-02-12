SELECT HIRE_DATE,TOCHAR(hire_date,'mm/dd/yyyy')AS"Month/dd/yy" FROM employees;

SELECT HIRE_DATE,TOCHAR(hire_date,'DDD')AS"day of the year" FROM employees;







SELECT HIRE_DATE,TO_CHAR(TO_DATE('2024-02-06','YYYY-MM-DD'),'DAY')AS "first day of the year" FROM Employees;

SELECT Last_DAY('2024-02-06') FROM DUAL;

SELECT MONTH_BETWEEN('2024-02-06','2024-05-06') FROM DUAL;

SELECT MONTH_BETWEEN('2024-02-06','2024-02-06') FROM DUAL;

SELECT FIRST_NAME,LASTNAME, HIRE_DATE,TO_CHAR(HIRE_DATE,'DAY')AS "Day" FROM Employees
WHERE TO_CHAR(HIRE_DATE,'DY')='Tue';

--here is not showing cancelled on my
SELECT customer_id,salesman_id,status FROM orders
WHERE status='Pending' OR status='Cancelled';

SELECT hire_date AS StartDate,TO_CHAR(hire_date,'MON/DD/YYYY') AS"Month/DD/YYYY"
FROM Employees
WHERE Employee_id=107;

SELECT hire_date AS StartDate,TO_CHAR(hire_date,'MON/DD/YYYY') AS"Month/DD/YYYY"
FROM Employees
WHERE Employee_id=107;

--search for employees where the id only 45 to 50, only the first name, 
SELECT FIRST_NAME, employee_id
FROM employees
WHERE employee_id BETWEEN 45 AND 50;

--find out min price list fro product
SELECT MIN(List_price) FROM Products;

--find employee where id is 1 to 50
SELECT FIRST_NAME, employee_id
FROM employees
WHERE employee_id BETWEEN 1 AND 50;




SELECT MAX(List_price) FROM Products;

SELECT Product_Name
FROM ProductS
WHERE List_Price='8867.99';


--white subquery to dislay the last name and the hire date of all employees who were hired before the employee with id  107
SELECT LAST_NAME, TO_CHAR(HIRE_DATE,'dd-mm-yyyy')AS "Day-MONTH-YEAR" FROM Employees
WHERE HIRE_DATE<(
SELECT Hire_date AS StartDate FROM Employees
WHERE EMPLOYEE_ID=107
);

--white subquery to dislay the last name and the hire date of all employees who were hired before the employee with id  107but after 3/2016, sort the result by the hire date and the employee id;

SELECT LAST_NAME, TO_CHAR(HIRE_DATE,'dd-MON-yyyy')AS "Day-MONTH-YEAR" FROM Employees  ---this is outer query, write MON if wants to see the month in letters
WHERE HIRE_DATE>'2016/03/31' AND HIRE_DATE<
(
SELECT Hire_date AS StartDate FROM Employees   ---this is inner query
WHERE EMPLOYEE_ID=107
)ORDER BY Hire_date,employee_id;


--customer name and credit limit for customers with lowest credit limit, sort the result by cxid.


SELECT Customer_id,NAME,CREDIT_LIMIT
FROM CUSTOMERS
WHERE Credit_limit=
(SELECT MIN(Credit_limit) FROM CUSTOMERS);
--ORDER BY Customeer_ID;


--display the product id, product name, and list price of the highest paid products in each category.
SELECT Product_id,Product_name,List_price
FROM Products
WHERE List_price=
(SELECT MAX(List_Price) FROM Products);

--no of product where category_id is 1.

SELECT Count(Product_id),Category_id
FROM PRODUCTS
GROUP BY category_id
HAVING category_id=5;    --while having condition use HAVING not where


--display category and product name togather.
SELECT Category_id,Product_name
FROM PRODUCTS;


--display list price of each product.


----class querey
SELECT orders.order_id, customers.customer_id,orders.order_date
FROM orders
INNER JOIN Customers ON Orders.customer_id =Customers.customer_id;



SELECT product_id,Product_name, category_name
FROM Products
INNER JOIN Product_categories ON
Products.category_id = Product_categories.category_id
ORDER BY product_id;


SELECT city,state,postal_code
FROM Locations L
INNER JOIN warehouses W ON L.Location_id = W.location_id
ORDER BY State;

--Left join
SELECT order_id, status, first_name,last_name
FROM orders
LEFT JOIN employees ON employee_id = salesman_id
ORDER BY order_date DESC;

--Right join
SELECT first_name, last_name, order_id,status
FROM orders
RIGHT JOIN employees ON employee_id = salesman_id
WHERE job_title = 'Sales Representative';










