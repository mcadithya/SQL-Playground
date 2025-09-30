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


-- Retrieve all rows from the "students_details" table
-- This will show both inserted students with their auto-generated id and default city
SELECT * FROM students_details;


-- Create a view named "Kozhicode students" that selects only students 
-- whose city is 'kozhikode'
--    which will NOT match the default value 'kozhikode'.
--    Correct form: city = 'kozhikode'
CREATE VIEW `Kozhicode students` AS SELECT id,name,age FROM students_details WHERE city = 'kozhikode' ;



-- Retrieve all rows from the view
-- This will display only the students from 'kozhikode'
SELECT * FROM `Kozhicode students`;


-- Delete the view named "Kozhicode students"
-- This will only drop the view definition, not the underlying table or data
DROP VIEW `Kozhicode students`;


-- Try to select from the dropped view
-- This will cause an error: "ERROR 1146 (42S02): Table 'students.Kozhicode students' doesn't exist"
-- because the view no longer exists in the database
SELECT * FROM `Kozhicode students`;




-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;