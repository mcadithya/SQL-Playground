-- Create a new database named "students"
CREATE DATABASE students;


-- Switch to the "students" database to perform operations inside it
USE students;


-- Create a table "students_details" with the following columns:
-- id: integer, primary key, unique, not null, auto-incremented
-- name: variable-length string up to 20 characters, unique, not null
-- contact_number: variable-length string up to 20 characters
-- age: integer
-- city: variable-length string up to 20 characters
CREATE TABLE students_details(id int NOT NULL UNIQUE primary key auto_increment, name varchar(20) UNIQUE NOT NULL, contact_number varchar(20), age int , city varchar(20) , CONSTRAINT CHK_student CHECK (age>18 And city = 'kozhikode'));


-- Insert a new student with name "AMMU", contact number, and age 25
-- This satisfies the CHECK constraint (age > 18), so the insert will succeed
INSERT INTO students_details(name,contact_number,age,city) VALUES ('AMMU','7859642365',25,'kozhikode');


-- Retrieve all rows from the "students_details" table
SELECT * FROM students_details;


-- Remove a CHECK constraint named "CHK_student" from the "students_details" table
-- After this, the table will no longer enforce the condition defined in that CHECK
ALTER TABLE students_details DROP CHECK CHK_student;


-- Insert a new student with name "ANNA", contact number, and age 14
-- This violates the CHECK constraint (age > 18), so in MySQL versions 
--  it will **fail**
INSERT INTO students_details(name,contact_number,age,city) VALUES ('ANNA','8796354555',14,'kannur');


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;