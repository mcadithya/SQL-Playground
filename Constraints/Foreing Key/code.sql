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


-- Create a table "Study_Details" with:
-- id: integer, not null, must be unique
-- name: up to 20 characters, must be unique
-- highest_education: up to 50 characters
-- A foreign key constraint links "id" in this table to "id" in "students_details"
CREATE TABLE Study_Details(id int NOT NULL UNIQUE, name varchar(20) UNIQUE, highest_education varchar(50), FOREIGN KEY (id) REFERENCES students_details(id));


-- Create a table "Study_Details" with:
-- id: integer, not null, unique, set as primary key
--    (also attempts to reference "id" in "students_details")
-- name: up to 20 characters, must be unique
-- highest_education: up to 50 characters
CREATE TABLE Study_Details(id int NOT NULL UNIQUE PRIMARY KEY REFERENCES students_details(id), name varchar(20) UNIQUE, highest_education varchar(50));


-- Show all tables in the currently selected database ("students")
SHOW TABLES;


-- Retrieve all rows from the "students_details" table
SELECT * FROM students_details;


-- Show the structure (columns, data types, constraints) of "students_details"
DESCRIBE students_details;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;
