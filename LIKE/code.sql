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

-- Find names that start with "A", have 2 characters in between, 
-- and end with "u"
-- Pattern: A__u
-- A = starts with A
-- __ = exactly 2 characters
-- u = ends with u
-- Matches: "Annu", "Akku"
SELECT * FROM students_details WHERE name LIKE "A__u";


-- Find names starting with "s" (case-insensitive by default in MySQL)
-- Pattern: s%
-- s = starts with s
-- % = any number of characters (including 0)
-- Matches: "Sona", "Soman"
SELECT * FROM students_details WHERE name LIKE "s%";


-- Find names where the 2nd–3rd–4th characters are "nn"
-- Pattern: _nn_
-- _ = exactly one character
-- nn = must appear as characters 2 & 3
-- _ = exactly one character after nn
-- Matches: "Annu"
SELECT * FROM students_details WHERE name LIKE "_nn_";


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;