-- Create a new database named "students"
CREATE DATABASE students;


-- Switch to the "students" database to perform operations inside it
USE students;


-- Create a table "students_details" with the following columns:
-- id: integer, primary key, unique, not null, auto-incremented
-- name: variable-length string up to 20 characters, unique, not null
-- contact_number: variable-length string up to 20 characters
-- age: integer
-- Add a named CHECK constraint "chk_age" to enforce that age must be greater than 18
CREATE TABLE students_details(id int NOT NULL UNIQUE primary key auto_increment, name varchar(20) UNIQUE NOT NULL, contact_number varchar(20),age int, CONSTRAINT chk_age CHECK (age > 18));


-- Insert a new student with name "AMMU", contact number, and age 25
-- This satisfies the CHECK constraint (age > 18), so the insert will succeed
INSERT INTO students_details(name,contact_number,age) VALUES ('AMMU','7859642365',25);


-- Insert a new student with name "ANNA", contact number, and age 14
-- This violates the CHECK constraint (age > 18)
-- In MySQL 8.0.16+ this insert will fail with a constraint violation
INSERT INTO students_details(name,contact_number,age) VALUES ('ANNA','8796354555',14);


-- Create a table "students_details" with the following columns:
-- id: integer, primary key, unique, not null, auto-incremented
-- name: variable-length string up to 20 characters, unique, not null
-- contact_number: variable-length string up to 20 characters
-- age: integer, must satisfy the CHECK condition (age > 18)
CREATE TABLE students_details(id int NOT NULL UNIQUE primary key auto_increment, name varchar(20) UNIQUE NOT NULL, contact_number varchar(20),age int CHECK (age > 18));


-- Insert a new student with name "AMMU", contact number, and age 25
-- This satisfies the CHECK constraint (age > 18), so the insert will succeed
INSERT INTO students_details(name,contact_number,age) VALUES ('AMMU','7859642365',25);


-- Insert a new student with name "ANNA", contact number, and age 14
-- This violates the CHECK constraint (age > 18), so in MySQL versions 
--  it will **fail**
INSERT INTO students_details(name,contact_number,age) VALUES ('ANNA','8796354555',14);


-- Retrieve all rows from the "students_details" table
SELECT * FROM students_details;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;