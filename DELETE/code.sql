-- Create a new database named "students"
CREATE DATABASE students;


-- Switch to the "students" database to perform operations inside it
USE students;


-- Create a table named "students_details" with the following columns:
-- id: integer, not null (no primary key here, so duplicates are allowed)
-- name: varchar(20), not null
-- contact_number: varchar(20)
-- age: integer
-- city: varchar(20), default value is 'kozhikode' if not provided
CREATE TABLE students_details(id int NOT NULL , name varchar(20), contact_number varchar(20), age int , city varchar(20) );


-- Insert multiple students at once
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (2,'Sona','985675365',24,'kannur'),
																	 (2,'Soman','985675355',32,'kollam'),
																	 (1,'Annu','859542365',22,'kannur'),
																	 (1,'AMMU','7859642365',25,'kozhikode');


-- Retrieve all rows from students_details
-- Expected output: AMMU, Annu, two rows with NULL names
SELECT * FROM students_details ;


-- Delete the student whose name is 'Sona'
-- This removes the row from the table
DELETE FROM students_details  WHERE name ='Sona';


-- Retrieve all rows again to confirm deletion
-- Sona will no longer appear
SELECT * FROM students_details ;

-- Remove all rows from the table while keeping the table structure
-- TRUNCATE is faster than DELETE without a WHERE clause
TRUNCATE TABLE students_details;


-- Retrieve all rows to confirm table is empty
SELECT * FROM students_details ;


-- Drop the table entirely
-- This deletes both the table structure and all data
DROP TABLE students_details;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;