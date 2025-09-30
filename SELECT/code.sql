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
CREATE TABLE students_details(id int NOT NULL , name varchar(20) NOT NULL, contact_number varchar(20), age int , city varchar(20) DEFAULT 'kozhikode');


-- Insert a student "AMMU"
-- City not provided, so default 'kozhikode' will be used
INSERT INTO students_details(id,name,contact_number,age) VALUES (1,'AMMU','7859642365',25);


-- Insert a student "ANNU" with explicit city "kannur"
-- This will insert another row with the same id = 1, because no primary key is enforced
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (1,'ANNU','859542365',22,'kannur');


-- Insert a student "Sonu" with id = 2, city "kannur"
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (2,'Sonu','985675365',22,'kannur') ;

-- Retrieve all rows from students_details
SELECT * FROM students_details;


-- Retrieve only unique city names
SELECT DISTINCT city FROM students_details;


-- Count total number of city values (including duplicates and NOT NULL only)
SELECT COUNT(city) FROM students_details;


-- Count total number of city values with an alias for readability
SELECT COUNT(city) AS `total count of city` FROM students_details;


-- Count distinct city values directly
SELECT COUNT(DISTINCT city) `count of distinct city` FROM students_details;


-- Alternative way: first select distinct city names, then count rows in that result
SELECT COUNT(city) AS `count of distinct city` FROM (SELECT DISTINCT city FROM students_details) as t; 


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;