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
-- City not provided → default value 'kozhicode'
INSERT INTO students_details(id,name,contact_number,age) VALUES (1,'AMMU','7859642365',25);


-- Insert a student "Annu" with duplicate id = 1
-- City explicitly set to 'kannur'
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (1,'Annu','859542365',22,'kannur');


-- Insert a student "Sonu" with id = 2 and city 'kannur'
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (2,'Sonu','985675365',24,'kannur') ;


-- Insert a student "Soman" with duplicate id = 2 and city 'kollam'
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (2,'Soman','985675355',32,'kollam') ;


-- Retrieve all rows from students_details
-- Expected 4 rows: AMMU, Annu, Sonu, Soman
SELECT * FROM students_details;


-- Retrieve all rows ordered by city in ascending (A→Z) order
-- Output will be grouped by city: kannur → kollam → kozhicode
SELECT * FROM students_details ORDER BY city;


-- Retrieve all rows ordered by city in descending (Z→A) order
-- Output will be grouped in reverse: kozhicode → kollam → kannur
SELECT * FROM students_details ORDER BY city DESC;


-- Retrieve all rows ordered first by city (A→Z),
-- then by age in descending order within each city group
-- Example: in "kannur", Sonu (24) will come before Annu (22)
SELECT * FROM students_details ORDER BY city,age DESC;


-- Retrieve all rows from students_details
-- Sort the results by city in descending order (Z → A)
-- Within each city group, sort the students by age in descending order (highest age first)
SELECT * FROM students_details ORDER BY city DESC , age DESC;


-- Retrieve all rows ordered first by city (A→Z),
-- then by age in ascending order within each city group
-- Example: in "kannur", Annu (22) will come before Sonu (24)
SELECT * FROM students_details ORDER BY city,age;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;