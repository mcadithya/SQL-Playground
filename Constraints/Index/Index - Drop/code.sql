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



-- Create an index named "index_value" on the "id" column
-- Indexes improve query performance for searches, lookups, and joins
CREATE INDEX index_value ON students_details(id);


-- Insert a new student "AMMU" with contact number and age 25
-- Since no city is provided, the column will use the default 'kozhikode'
INSERT INTO students_details(name,contact_number,age) VALUES ('AMMU','7859642365',25);


-- Show all indexes on the "students_details" table
-- This will include the primary key on 'id' and the new index 'index_value'
SHOW INDEX FROM students_details;


-- Remove the index named "index_value" from the "students_details" table
-- This does not affect the table data or the primary key index
ALTER TABLE students_details DROP INDEX index_value;


-- Show all indexes on the "students_details" table
-- After dropping, you will still see the PRIMARY KEY index on 'id'
SHOW INDEX FROM students_details;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;