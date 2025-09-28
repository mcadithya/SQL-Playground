-- Create a new database named "students"
CREATE DATABASE students;


-- Switch to the "students" database to perform operations inside it
USE students;


-- Create a table named "students_details" with columns:
-- id: integer, not null,primary key
-- name: variable-length string up to 20 characters, not null
-- contact_number: variable-length string up to 20 characters
-- age: integer,not null
CREATE TABLE students_details(id int NOT NULL PRIMARY KEY, name varchar(20) NOT NULL, contact_number varchar(20),age int NOT NULL);


-- Create a table named "students_details" with the following columns:
-- id: integer, cannot be NULL
-- name: variable-length string up to 20 characters
-- contact_number: variable-length string up to 20 characters
-- age: integer
-- Also define a composite primary key on (id, name)
CREATE TABLE students_details(id int NOT NULL , name varchar(20), contact_number varchar(20),age int, CONSTRAINT PK PRIMARY KEY (id,name));

-- Try to add a primary key on column "age"
ALTER TABLE students_details ADD PRIMARY KEY(age);


-- Show all tables in the currently selected database ("students")
SHOW TABLES;


-- Show the structure (columns, data types, constraints) of "students_details"
DESCRIBE students_details;


-- Removes the current primary key constraint (in your case: (id, name))
ALTER TABLE students_details DROP PRIMARY KEY;


-- Attempt to drop a named constraint called 'pk'
ALTER TABLE students_details DROP CONSTRAINT pk;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;
