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
CREATE TABLE students_details(id int NOT NULL , name varchar(20) NOT NULL, contact_number varchar(20), age int , city varchar(20) DEFAULT 'kozhicode');


-- Insert rows into the table
INSERT INTO students_details(id,name,contact_number,age) VALUES (1,'AMMU','7859642365',25);
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (1,'Annu','859542365',22,'kannur');
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (2,'Sonu','985675365',24,'kannur') ;
INSERT INTO students_details(id,name,contact_number,age,city) VALUES (2,'Soman','985675355',32,'kollam') ;


-- Retrieve all rows from students_details
-- Expected 4 rows: AMMU, Annu, Sonu, Soman
SELECT * FROM students_details;


-- Retrieve all rows where city is 'kannur' AND age is exactly 22
-- Expected output: Annu
SELECT * FROM students_details WHERE city = 'kannur' AND age = 22;


-- Retrieve all rows where city is 'kannur' OR age is less than 32
-- Matches: Annu (22, kannur), Sonu (24, kannur), AMMU (25, kozhicode), Soman (32, kollam) excluded
SELECT * FROM students_details WHERE city = 'kannur' OR age < 32;


-- Retrieve rows where (city = 'kannur' AND age = 22) OR (city = 'kollam' AND age = 32)
-- Expected output: Annu (22, kannur) and Soman (32, kollam)
SELECT * FROM students_details WHERE city = 'kannur' AND age = 22 OR city ='kollam' AND age=32;


-- Retrieve rows where (city = 'kannur' AND age = 22) OR (name starts with 's' or 'S')
-- Matches: Annu (22, kannur), Sonu (24, kannur), Soman (32, kollam)
SELECT * FROM students_details WHERE city = 'kannur' AND age = 22 OR name LIKE 's%';


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;