-- Create a new database named "students"
CREATE DATABASE students;


-- Switch to the "students" database to perform operations inside it
USE students;


-- Create a table named "students_details" with the following columns:
-- id: integer, primary key, unique, not null, auto-incremented
-- name: variable-length string up to 20 characters, unique, not null
-- contact_number: variable-length string up to 20 characters
-- age: integer
-- city: variable-length string up to 20 characters, with default value 'kozhikode'
CREATE TABLE students_details(id int NOT NULL UNIQUE primary key auto_increment, name varchar(20) UNIQUE NOT NULL, contact_number varchar(20), age int , city varchar(20) DEFAULT 'kozhikode');


-- Insert a new student "AMMU" with contact number and age 25
-- Since no city is provided, the column will use the default 'kozhikode'
INSERT INTO students_details(name,contact_number,age) VALUES ('AMMU','7859642365',25);


-- Retrieve all rows from the "students_details" table
-- The city column for "AMMU" will show 'kozhikode'
SELECT * FROM students_details;


-- Remove the default value from the "city" column
-- Future inserts without specifying "city" will now set it to NULL
ALTER TABLE students_details ALTER city DROP DEFAULT;


-- Retrieve all rows again to see that existing data remains unchanged
SELECT * FROM students_details;

-- Insert a new student "Anna" with contact number and age 25
-- Since no city is provided and the default was dropped, the city column will be NULL
INSERT INTO students_details(name,contact_number,age) VALUES ('Anna','7859642585',25);


-- Retrieve all rows from the "students_details" table
SELECT * FROM students_details;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;