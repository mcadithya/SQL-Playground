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


-- Rename the column "name" to "Name" in the "student_details" table
-- This changes the column identifier but keeps all existing data intact
ALTER TABLE student_details RENAME COLUMN name TO Name;


-- Retrieve all rows and columns from the "student_details" table
-- The renamed column "Name" will now appear instead of "name"
SELECT * FROM student_details;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;







