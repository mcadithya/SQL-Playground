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
-- City is not provided → will use the default value 'kozhicode'
INSERT INTO students_details(id,name,contact_number,age) VALUES (1,'AMMU','7859642365',25);

-- Insert a student "Annu" with duplicate id = 1
-- City explicitly set to 'kannur'
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (1,'Annu','859542365',22,'kannur');


-- Retrieve all rows from students_details
-- Expected output: AMMU and Annu
SELECT * FROM students_details;


-- Insert two students at once using multiple value sets
-- Sonu with id = 2, city 'kannur'
-- Soman with id = 2, city 'kollam' (duplicate id again allowed)
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (2,'Sonu','985675365',24,'kannur'),(2,'Soman','985675355',32,'kollam');


-- Retrieve all rows from students_details
-- Expected output: AMMU, Annu, Sonu, Soman
SELECT * FROM students_details;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;