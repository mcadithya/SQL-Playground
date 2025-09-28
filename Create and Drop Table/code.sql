-- Create a new database named "students"
CREATE DATABASE students;


-- Switch to the "students" database to perform operations inside it
USE students;


-- Create a table named "students_details" with columns:
-- id: integer, not null, unique, primary key, auto-increment
-- name: variable-length string up to 20 characters, unique, not null
-- contact_number: variable-length string up to 20 characters
-- age: integer
CREATE TABLE students_details(id int NOT NULL UNIQUE primary key auto_increment,name varchar(20) UNIQUE NOT NULL, contact_number varchar(20),age int);


-- Show all tables in the currently selected database ("students")
SHOW TABLES;


-- Retrieve all rows from the "students_details" table
SELECT * FROM students_details;


-- Show the structure (columns, data types, constraints) of "students_details"
DESCRIBE students_details;


-- Remove all rows from the "student_details" table
-- This deletes all data but keeps the table structure intact (columns, indexes, constraints)
TRUNCATE TABLE students_details;


-- Permanently delete the "students_details" table and all its data
DROP TABLE students_details;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;