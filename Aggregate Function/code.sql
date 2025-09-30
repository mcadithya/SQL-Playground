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
CREATE TABLE students_details(id int NOT NULL UNIQUE PRIMARY KEY AUTO_INCREMENT, name varchar(20), contact_number varchar(20), age int , city varchar(20) );


-- Insert multiple students at once
INSERT INTO students_details(name,contact_number,age,city) VALUES ('Sona','985675365',24,'kannur'),
																	 ('Soman','985675355',32,'kollam'),
																	 ('Annu','859542365',22,'kannur'),
																	 ('AMMU','685964365',25,'kozhikode'),
                                                                     ('Akku','8859642365',15,'wayanad'),
                                                                     ('Dyan','785925865',25,'ernakulam'),
                                                                     ('Minnu','859632165',25,'kozhikode');


-- Retrieve all rows from students_details
-- Expected output: 7 inserted students with auto-generated IDs
SELECT * FROM students_details ;

-- Aggregate functions examples --

-- Find the maximum age in the table
SELECT MAX(age) FROM students_details;


-- Find the minimum age in the table
SELECT MIN(age) FROM students_details;


-- Minimum age with an alias
SELECT min(age) AS `Smallest age` FROM students_details;


-- This groups by each distinct age, then finds the minimum of each group
-- (so it will just echo each distinct age as its own "minimum")
SELECT min(age) AS `Smallest age` FROM students_details GROUP BY age;


-- Confirm data is still present
SELECT * FROM students_details ;

-- Count how many students are older than 20
SELECT COUNT(age) FROM students_details WHERE age> 20; 


-- Count distinct age values (ignores duplicates)
SELECT COUNT(DISTINCT age) FROM students_details;


-- Count total number of records in the table
SELECT COUNT(*) AS `Number of Records` FROM students_details;


-- Count records but group them by age (so one count per distinct age)
SELECT COUNT(*) AS `Number of Records` FROM students_details GROUP BY age;


-- Find the sum of all ages
SELECT SUM(age) FROM students_details;


-- Find the sum of ages only for students older than 30
SELECT SUM(age) FROM students_details WHERE age >30 ;


-- Find the average of all ages
SELECT AVG(age) FROM students_details;


-- Find the average of ages for students younger than 30
SELECT AVG(age) FROM students_details WHERE age<30;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;