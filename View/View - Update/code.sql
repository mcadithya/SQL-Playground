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
-- Since no city is provided, the city column will use the default 'kozhikode'
INSERT INTO students_details(name,contact_number,age) VALUES ('AMMU','7859642365',25);


-- Insert another student "ANNU" with contact number and age 22
-- City will also default to 'kozhikode'
INSERT INTO students_details(name,contact_number,age,city) VALUES ('ANNU','78595542365',22,'kannur');


-- Retrieve all rows from the "students_details" table
-- This will show both inserted students with their auto-generated id and default city
SELECT * FROM students_details;


-- Create a view named "Kozhicode students" that selects only students 
-- whose city is 'kozhikode'
-- ⚠ Currently you wrote city = ' kozhikode' (with a leading space),
--    which will NOT match the default value 'kozhikode'.
--    Correct form: city = 'kozhikode'
CREATE VIEW `Kozhicode students` AS SELECT id,name,age FROM students_details WHERE city = ' kozhikode' ;


-- Create or replace a view named "Kozhicode students"
-- If a view with the same name already exists, it will be replaced
-- This version of the view includes only the columns id and name
-- and filters rows where city = 'kozhikode'
CREATE OR REPLACE VIEW `Kozhicode students` AS SELECT id,name FROM students_details WHERE city = ' kozhikode' ;


-- Retrieve all rows from the view
-- This will display only the students from 'kozhikode'
SELECT * FROM `Kozhicode students`;

-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;