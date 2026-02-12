--dropping the table to create again as I had built it on last class
DROP TABLE Seneca_students;

--created the table
Create table Seneca_students (
Stud_id int,
Stud_fnm VARCHAR2(40),
Stud_lnm VARCHAR2(40),
Stud_city VARCHAR2(40),
b_date DATE,
email VARCHAR2(40)
);

--inserting values in the column-
INSERT INTO Seneca_students(Stud_id, Stud_fnm,Stud_lnm,Stud_city,b_date,email)
VALUES(00100,'Diaz', 'Jose','Toronto','1990-jan-1','diaz@trymail.com');
INSERT INTO Seneca_students
VALUES (00101,'Tyler', 'Mickey','Vernon','91-02-24','tyler@trymail.com');
INSERT INTO Seneca_students
VALUES (00102,'Patel', 'Rajesh','Calgary','92-2-20','rajesh@greatmail.com');
INSERT INTO Seneca_students
VALUES ( 00103, 'Rick','Deb',' Halifax','92-3-14','rick@greatmail.com');
INSERT INTO Seneca_students
VALUES ( 00103, 'Lee','Brian',' Hope','92-5-1','lee@trymail.com');
INSERT INTO Seneca_students
VALUES ( 00105, 'Amir','Khan','Jasper','96-12-12','Amir@trymail.com');

SELECT * FROM Seneca_students;

DELETE Seneca_students;
--INSERTING VALUES WITHOUT MENTIONING COLUMN NAMES, ALL values must be entered, Otherwise it will give error – Example
-- stud_city is notentered.
INSERT INTO Seneca_students
VALUES (113,'Ken', 'Li','93-07-5','ken@gtrymail.com' );

--to enter only a few values, must mention which columns are entering data into.
INSERT INTO Seneca_students (Stud_id,Stud_fnm,Stud_lnm,B_date, Email) 
VALUES (113,'Ken', 'Li','93-07-5','ken@gtrymail.com' );
INSERT INTO Seneca_students (Stud_fnm, Stud_city,B_date)
VALUES ('Laura', 'Wong', '95-July-20');
INSERT INTO Seneca_students
VALUES (112,'Laura', 'Wong', 'Toronto','94-June-12','Laura@gtrymail.com' );

SELECT * FROM Seneca_students;

--DISPLAY Records where first name is Laura
SELECT * FROM Seneca_students WHERE Stud_fnm='Laura';

--IS NULL, IS NOT NULL Examples-
--SELECT * FROM Seneca_students;SELECT COUNT(Stud_id) FROM Seneca_students;SELECT Stud_fnm, stud_lnm, email FROM Seneca_studentsWHERE Email IS NULL;SELECT Stud_fnm, stud_lnm, email FROM Seneca_studentsWHERE Email IS NOT NULL;SELECT * FROM Seneca_students WHERE EMAIL is NOT nuLL ANDStud_lnm is NOT null AND B_DATE IS NOT NULL ;

SELECT * FROM Seneca_students WHERE Stud_fnm='Laura' AND stud_ID IS NULL AND Stud_lnm IS NULL;

SELECT * FROM Seneca_students WHERE EMAIL IS NOT NULL AND Stud_lnm is NOT NULL AND B_DATE IS NOT NULL AND stud_city IS NOT NULL;

--Following command will copy just a structure of a table
CREATE TABLE copy_ss AS
SELECT * FROM Seneca_student;

CREATE TABLE copy_ss3 AS
SELECT * FROM Seneca_students
WHERE 1=2;

SELECT * FROM COPY_SS3;



--TOP ROWS ONLY(In exam there will be question, what is the difference between <6 and _6)
SELECT *  FROM Seneca_students
WHERE rownum =6;

SELECT *  FROM Seneca_students
WHERE rownum <=6;

SELECT Stud_fnm, stud_lnm, stud_city
FROM Seneca_students
ORDER BY stud_id;

--converting lower keys:
SELECT LOWER('LEARNING SQL SINGLE ROW FUNCTIONS!') from Dual;

----converting upper keys:
SELECT UPPER(' seneca polytechnic!') FROM DUAL;


