-- Create a new database named "students"
CREATE DATABASE students;


-- Switch to the "students" database to perform operations inside it
USE students;


-- Create a table named "students_details" with columns:
-- id: integer, not null
-- name: variable-length string up to 20 characters
-- contact_number: variable-length string up to 20 characters
-- age: integer
CREATE TABLE students_details(id int NOT NULL, name varchar(20), contact_number varchar(20),age int);


-- Modify the column "age" in the "students_details" table
-- Change its definition to: integer, cannot be NULL
ALTER TABLE students_details MODIFY COLUMN age int NOT NULL;


-- Show all tables in the currently selected database ("students")
SHOW TABLES;


-- Show the structure (columns, data types, constraints) of "students_details"
DESCRIBE students_details;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;
