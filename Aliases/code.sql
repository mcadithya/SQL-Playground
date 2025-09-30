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


-- Rename the output column "name" to "Students name" using AS (preferred way)
-- This will display the column heading as "Students name"
SELECT name AS 'Students name' FROM students_details ;


-- Same as above, but without AS keyword (MySQL allows it as shorthand)
-- Output is identical: the column "name" will appear as "Students name"
SELECT name 'Students name' FROM students_details ;


-- Retrieve two columns: name and age
-- The result set (table) is given an alias "Age_Table"
-- Note: The alias applies to the result set, not the columns
SELECT name, age  FROM students_details As Age_Table; 


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;