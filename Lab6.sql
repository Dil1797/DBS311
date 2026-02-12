/*Question1 ANSWER */
CREATE OR REPLACE PROCEDURE empdetails
IS
    v_name varchar2(20);
    v_address varchar2(20);
BEGIN
    v_name := 'Anni Tylor';
    v_address := 'New York';
        DBMS_OUTPUT.PUT_LINE ('The employee name is ' || v_name || ' , and she is from ' || v_address);
END;

SET SERVEROUTPUT ON;
BEGIN
    empdetails;
END;

/*Question2 ANSWER */
CREATE OR REPLACE PROCEDURE ifthen_statement
IS
    a NUMBER;
    b NUMBER;
BEGIN
    a := 10;
    b := 3;
IF a > b THEN
    DBMS_OUTPUT.PUT_LINE ('The value of a is greater than 3');
END IF;
END;

SET SERVEROUTPUT ON;
BEGIN
    ifthen_statement;
END;

/*Question2 ANSWER */
CREATE OR REPLACE PROCEDURE finding_value
IS
    a NUMBER := 10;
    b NUMBER := 20;
    c NUMBER := a + b;
    d NUMBER := b / a;
BEGIN
    DBMS_OUTPUT.PUT_LINE ('Value of c = a+b is: ' || c);
    DBMS_OUTPUT.PUT_LINE ('Value of d = b/a: ' || d);
END;

SET SERVEROUTPUT ON;
BEGIN
    finding_value;
END;
















