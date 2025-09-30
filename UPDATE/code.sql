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


-- Update the age of the student named 'Sona' to 14
UPDATE students_details SET age = 14 WHERE name ='Sona';


-- Retrieve all rows again to see the updated data
-- Sona's age will now show 14
SELECT * FROM students_details ;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;