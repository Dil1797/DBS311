CREATE TABLE SENECASTUDENTS (
STUD_ID NUMBER(38),
STUD_FNM VARCHAR2(40),
STUD_CITY VARCHAR2(60),
E_MAIL VARCHAR2(30)
);

ALTER TABLE SENECASTUDENTS
RENAME To Seneca_students;

ALTER TABLE Seneca_students
ADD Stud_Lnm varchar(50);

ALTER TABLE Seneca_students
ADD B_Date Date;

ALTER TABLE Seneca_students
DROP COLUMN Stud_Lnm;

ALTER TABLE Seneca_students
DROP COLUMN Stud_city;

ALTER TABLE Seneca_students
ADD Stud_Lnm varchar(50);

ALTER TABLE Seneca_students
DROP COLUMN B_Date;

ALTER TABLE Seneca_students
ADD stud_city varchar2(50);

DESC Seneca_students;

ALTER TABLE Seneca_students
DROP COLUMN E_MAIL;

ALTER TABLE Seneca_students
ADD E_MAIL varchar(30);

ALTER TABLE Seneca_students
RENAME COLUMN E_MAIL to EMAIL;

ALTER TABLE Seneca_students
MODIFY EMAIL varchar2(25);

ALTER TABLE Seneca_students
ADD B_Date Date;

ALTER TABLE Seneca_students
DROP COLUMN B_Date;






