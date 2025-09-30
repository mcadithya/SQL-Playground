-- Create a new database named "students"
CREATE DATABASE students;


-- Switch to the "students" database to perform operations inside it
USE students;


-- Create a table named "students_details" with the following columns:
-- id: integer, not null (no primary key here, so duplicates are allowed)
-- name: varchar(20), not null
-- contact_number: varchar(20)
-- age: integer
-- city: varchar(20), default value is 'kozhikode' if not provided
CREATE TABLE students_details(id int NOT NULL , name varchar(20) NOT NULL, contact_number varchar(20), age int , city varchar(20) DEFAULT 'kozhicode');


-- Insert rows into the table
INSERT INTO students_details(id,name,contact_number,age) VALUES (1,'AMMU','7859642365',25);
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (1,'Annu','859542365',22,'kannur');
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (2,'Sonu','985675365',24,'kannur') ;
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (2,'Soman','985675355',32,'kollam') ;


-- Retrieve all rows from students_details
-- Expected 4 rows: AMMU, Annu, Sonu, Soman
SELECT * FROM students_details;


-- Retrieve all rows where age is NOT 22
-- This will exclude Annu
SELECT * FROM students_details WHERE NOT age = 22;


-- Retrieve rows where city is NOT 'kannur' or 'kollam' OR age > 30
-- Matches: AMMU (city not in list), Soman (age > 30)
SELECT * FROM students_details WHERE city  NOT IN('kannur','kollam') OR age > 30;


-- Retrieve rows where name does NOT start with 'am_'
-- Names like 'AMMU' (case-sensitive depending on collation) will be excluded
SELECT * FROM students_details WHERE name NOT LIKE 'am_%' ;


-- Retrieve rows where age is NOT between 20 and 30 (exclusive of 20-30)
-- Only Soman (age 32) will match
SELECT * FROM students_details WHERE age NOT  BETWEEN 20 AND 30;
 
 
 -- Retrieve rows where age is NOT less than 25
-- Equivalent to age >= 25
-- Matches: AMMU (25), Soman (32)
SELECT * FROM students_details WHERE NOT age < 25;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;