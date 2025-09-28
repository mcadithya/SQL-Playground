-- Create a new database named "students"
CREATE DATABASE students;


-- Switch to the "students" database to perform operations inside it
USE students;


-- Create a table named "students_details" with the following columns:
-- id: integer, primary key, unique, not null, auto-incremented
-- name: variable-length string up to 20 characters, unique, not null
-- contact_number: variable-length string up to 20 characters
-- age: integer
-- city: variable-length string up to 20 characters
CREATE TABLE students_details(id int NOT NULL UNIQUE primary key auto_increment, name varchar(20) UNIQUE NOT NULL, contact_number varchar(20), age int , city varchar(20));


-- Insert a new student with name "AMMU", contact number, and age 25
INSERT INTO students_details(name,contact_number,age,city) VALUES ('AMMU','7859642365',25,'kannur');


-- Modify the "city" column in the "students_details" table
-- Set its default value to 'kozhikode' for future inserts where no value is provided
ALTER TABLE students_details ALTER city SET DEFAULT 'kozhikode';


-- Retrieve all rows from the "students_details" table
SELECT * FROM students_details;

-- Insert a new student with name "AMMU", contact number, and age 25
INSERT INTO students_details(name,contact_number,age) VALUES ('Anna','7859642585',25);


-- Retrieve all rows from the "students_details" table
SELECT * FROM students_details;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;