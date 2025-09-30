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


-- Retrieve students whose age is between 15 and 20 (inclusive)
-- Expected output: Akku (15)
SELECT * FROM students_details WHERE age BETWEEN 15 AND 20;


-- Retrieve students whose city falls alphabetically 
-- between 'kannur' and 'kozhikode' (inclusive range)
-- Expected output: Sona (kannur), Annu (kannur), AMMU (kozhikode), Minnu (kozhikode)
SELECT * FROM students_details WHERE city BETWEEN 'kannur' AND "kozhikode";


-- Retrieve students whose city does NOT fall alphabetically 
-- between 'kannur' and 'kozhikode'
-- Expected output: Soman (kollam), Akku (wayanad), Dyan (ernakulam)
SELECT * FROM students_details WHERE city NOT BETWEEN 'kannur' AND "kozhikode";


-- Retrieve students whose city is between 'kannur' and 'kozhikode' 
-- AND whose id is in (1,2,3)
-- This filters further by limiting results to students with ids 1, 2, or 3
SELECT * FROM students_details WHERE city BETWEEN 'kannur' AND "kozhikode" AND id IN (1,2,3) ; 


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;