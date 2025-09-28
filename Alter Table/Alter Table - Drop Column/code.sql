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


-- Add a new column named "address" to the "student_details" table
-- The column will store variable-length strings up to 50 characters
ALTER TABLE student_details ADD address varchar(50);


-- Retrieve all rows and columns from the "student_details" table
-- This will now include the new "address" column, which will be NULL for existing rows
SELECT * FROM student_details;


-- Remove the column named "address" from the "student_details" table
-- This permanently deletes the column and all its data
ALTER TABLE student_details DROP COLUMN address;


-- Retrieve all rows and columns from the "student_details" table
-- The "address" column will no longer appear in the results
SELECT * FROM student_details;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;







