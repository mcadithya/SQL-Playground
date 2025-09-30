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


-- Insert a student "AMMU" with id = 1
-- City is not provided, so it will use the default value 'kozhikode'
INSERT INTO students_details(id,name,contact_number,age) VALUES (1,'AMMU','7859642365',25);

-- Insert a student "Annu" with the same id = 1 (⚠ duplicate id allowed since no primary key defined)
-- City is explicitly given as 'kannur'
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (1,'Annu','859542365',22,'kannur');

-- Insert a student "Sonu" with id = 2 and city 'kannur'
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (2,'Sonu','985675365',24,'kannur') ;

-- Insert a student "Soman" with id = 2 and city 'kollam' (⚠ duplicate id again)
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (2,'Soman','985675355',32,'kollam') ;


-- Retrieve all rows from students_details
-- Will display all 4 inserted rows
SELECT * FROM students_details;


-- Retrieve all rows where id = 2
-- Expected output: "Sonu" and "Soman"
SELECT * FROM students_details WHERE id=2;


-- Retrieve distinct city names excluding 'kozhicode'
--Watch out: your default was 'kozhikode' (with a 'k'), not 'kozhicode'.
-- If you want to exclude the default, fix the spelling: city != 'kozhikode'
SELECT DISTINCT city FROM students_details WHERE city !='kozhicode';


-- Retrieve students whose names end with "u"
-- Names like "Annu" and "Sonu" will match
SELECT * FROM students_details WHERE name LIKE "%u";


-- Retrieve students aged between 20 and 30 (inclusive)
-- This will return "AMMU", "Annu", and "Sonu"
SELECT * FROM students_details WHERE age BETWEEN 20 AND 30;


-- Retrieve students whose age is NOT equal to 22
-- Returns all except "Annu"
SELECT * FROM students_details WHERE age <> 22;


-- Retrieve students whose age is greater than or equal to 30
-- Returns only "Soman" (age 32)
SELECT * FROM students_details WHERE age>=30;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;