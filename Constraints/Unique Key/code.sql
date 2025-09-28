-- Create a new database named "students"
CREATE DATABASE students;


-- Switch to the "students" database to perform operations inside it
USE students;


-- Create a table named "students_details" with columns:
-- id: integer, not null, unique
-- name: variable-length string up to 20 characters, unique
-- contact_number: variable-length string up to 20 characters
-- age: integer
CREATE TABLE students_details(id int NOT NULL UNIQUE, name varchar(20) UNIQUE, contact_number varchar(20),age int);


-- Show all tables in the currently selected database ("students")
SHOW TABLES;


-- Retrieve all rows from the "students_details" table
SELECT * FROM students_details;


-- Show the structure (columns, data types, constraints) of "students_details"
DESCRIBE students_details;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;
