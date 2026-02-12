--Answer 1:Creating student data table with two columns and then add not null 
--constraint to the column student id.
CREATE TABLE StudentData (
student_id int,
Student_name varchar(100)
);

ALTER TABLE StudentData
MODIFY student_id NUMBER NOT NULL;

--Answer 2: displaying 10 records of employeeid, employeefirstname, jobtitle.
SELECT Employee_ID,
       first_name AS "Employee first name",
       job_title AS "Job Title"
FROM Employees
where rownum <= 10
ORDER BY employee_id;

--Answer 3: Displaying bomus month
SELECT first_name || ',' || last_name AS "Full Name",
       TO_CHAR(Hire_date, 'Month') AS "Joining Month",
       TO_CHAR(ADD_MONTHS(Hire_date, 3), 'Month') AS "Bonus Month"
FROM Employees
WHERE EXTRACT(MONTH FROM Hire_date) = 2
ORDER BY hire_date;

--Answer 4: Displaying employees who joined on Friday
SELECT first_name || ' ' || last_name AS "Employees Full Name",
      TO_CHAR(hire_date, 'Day DD Month YYYY') AS "Date of Joining"
FROM employees
WHERE TO_CHAR(hire_date, 'D') = '6';

--Answer 5: Displaying how many CPUs are there in total 
SELECT COUNT(*) AS "Total CPUs"
FROM Products
WHERE category_id = (
    SELECT category_id
    FROM Product_Categories
    WHERE Category_name = 'CPU'
);

--Answer 6: Displaying customers id and name of customers whose orders are cancelled, and which have no salesman assigned
SELECT DISTINCT c.customer_id,c.name AS "Cancelled Online Orders of"
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Canceled' AND o.salesman_id IS NULL
ORDER BY c.customer_id;

--Answer 7: Displaying customer ID, customer name, order ID and the order date of all orders for customer whose ID is 45
SELECT c.customer_id AS "Customer ID", c.name AS "Customer Name", o.order_id AS "Order ID", 
TO_CHAR(o.order_date, 'DD-Mon-YY') AS "Order Date"
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
WHERE c.customer_id = 45;

    
    
    
    
    
    
    
    
    