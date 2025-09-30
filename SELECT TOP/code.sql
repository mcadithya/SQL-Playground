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


-- Retrieve the first 2 rows from students_details
-- LIMIT n returns the first 'n' rows
-- SELECT TOP 3 * FROM  students_details --  in SQL
SELECT * FROM students_details LIMIT 2;


-- Retrieve all rows again to confirm table is still populated
SELECT * FROM students_details ;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;