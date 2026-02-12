
/*--------------- Question 1:------------------------------------------------*/
/* Answer 1:*/
-- Enabling output display
SET SERVEROUTPUT ON;

-- Creating the procedure
CREATE OR REPLACE PROCEDURE doaddition
IS
    n1 NUMBER := 10;
    n2 NUMBER := 5;
    addition NUMBER;
BEGIN
    addition := n1 + n2;
    DBMS_OUTPUT.PUT_LINE(n1 || ' + ' || n2 || ' is = ' || addition);
    DBMS_OUTPUT.PUT_LINE('Result of addition is: ' || addition);
END;
/

-- Executing the procedure
BEGIN
    doaddition;
END;
/


/*--------------- Question 2:------------------------------------------------*/
/* Answer 2:*/
-- Enabling output display
SET SERVEROUTPUT ON;

-- Executing the PL/SQL block
DECLARE
    firstname VARCHAR2(255 BYTE);
    lastname VARCHAR2(255 BYTE);
BEGIN
    SELECT first_name, last_name INTO firstname, lastname
    FROM employees
    WHERE employee_id = 15;

    dbms_output.put_line('Employees first name is ' || firstname || ' and Last name is ' || lastname);
    
    -- Manually flush the output buffer
    dbms_output.put_line('');
END;
/

/*--------------- Question 3:------------------------------------------------*/
/* Answer 3:*/
-- Enable output display
SET SERVEROUTPUT ON;

-- Declare variables
DECLARE
    productname VARCHAR2(255 BYTE);
    listprice NUMBER(9,2);
    standardcost NUMBER(9,2);
    profit NUMBER;
BEGIN
    -- Retrieve data from the products table
    SELECT product_name, list_price, standard_cost 
    INTO productname, listprice, standardcost
    FROM products
    WHERE product_id = 135;

    -- Calculate profit
    profit := listprice - standardcost;
    
    -- Display product information and profit
    dbms_output.put_line('The product is ' || productname || '. List Price is ' || listprice);
    dbms_output.put_line('Standard cost is ' || standardcost);
    dbms_output.put_line('Profit is ' || profit);
END;
/

/*--------------- Question 4:------------------------------------------------*/
/* Answer 4:*/
-- Accept input from the user
ACCEPT num1 PROMPT 'Please enter the first number: '
ACCEPT num2 PROMPT 'Please enter the second number: '

-- Declare variables and initialize with user input
DECLARE
    v1 NUMBER := &num1;
    v2 NUMBER := &num2;
    division NUMBER;
BEGIN
    -- Perform division
    division := v1 / v2;
    
    -- Display the result
    DBMS_OUTPUT.PUT_LINE('Division of v1/v2 is: ' || division);
END;

/*--------------- Question 5:------------------------------------------------*/
/* Answer 5:*/
SET SERVEROUTPUT ON;
ACCEPT day_number PROMPT 'Enter day any number between 1-6'
DECLARE
    day_number NUMBER := &day_number;
    day VARCHAR2(60);
BEGIN
    CASE day_number
        WHEN 1 THEN
            day := 'Monday';
        WHEN 2 THEN
            day := 'Tuesday';
        WHEN 3 THEN
            day := 'Wednesday';
        WHEN 4 THEN
            day := 'Thursday';
        WHEN 5 THEN
            day := 'Friday';
        WHEN 6 THEN
            day := 'Saturday';
        ELSE
            day := 'holiday because it is Sunday';
    END CASE;
    DBMS_OUTPUT.PUT_LINE('Today is ' || day);
END;


/*--------------- Question 6:------------------------------------------------*/
/* Answer 6:*/
CREATE OR REPLACE FUNCTION Minlistprice(warehouse_id IN NUMBER)
RETURN NUMBER
IS
    min_price NUMBER;
BEGIN
    -- Query to get the minimum list_price for the specified warehouse_id
    SELECT MIN(list_price) INTO min_price
    FROM products
    WHERE warehouse_id = warehouse_id;

    -- Return the minimum list_price
    RETURN min_price;
END;
/
DECLARE
    warehouse_id_param NUMBER := 7; 
    min_price_result NUMBER;
BEGIN
    -- Execute the Minlistprice function
    min_price_result := Minlistprice(warehouse_id_param);
    
    -- Display the result
    DBMS_OUTPUT.PUT_LINE('Minimum list price for warehouse_id ' || 
    warehouse_id_param || ' is: $' || min_price_result);
END;
/


/*--------------- Question 7:------------------------------------------------*/
/* Answer 7:*/
DECLARE
    -- Declare variables to hold customer details
    v_customer_id customers.customer_id%TYPE;
    v_name customers.name%TYPE;
    v_website customers.website%TYPE;
    
    -- Declare cursor
    CURSOR customer_cursor IS
        SELECT customer_id, name, website
        FROM customers
        WHERE customer_id = 60;
BEGIN
    OPEN customer_cursor;
    
    -- Fetch cursor data into variables
    FETCH customer_cursor INTO v_customer_id, v_name, v_website;
    
    -- Display customer details
    DBMS_OUTPUT.PUT_LINE('Customer ID: ' || v_customer_id);
    DBMS_OUTPUT.PUT_LINE('Customer name: ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Customer Website: ' || v_website);
    
    CLOSE customer_cursor;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Customer with ID 60 not found.');
END;
/















