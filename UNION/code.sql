-- Create a new database named "students"
CREATE DATABASE students;

-- Switch to the "students" database to perform operations inside it
USE students;


-- Create a table "students_details" with columns:
-- id: auto-incremented unique primary key
-- name: student name
-- contact_number: phone number
-- age: student age
-- city: city of student
CREATE TABLE students_details(
    id int NOT NULL UNIQUE PRIMARY KEY AUTO_INCREMENT, 
    name varchar(20), 
    contact_number varchar(20), 
    age int, 
    city varchar(20)
);


-- Insert multiple student records into "students_details"
INSERT INTO students_details(name,contact_number,age,city) VALUES 
('Sona','985675365',24,'kannur'),
('Soman','985675355',32,'kollam'),
('Annu','859542365',22,'kannur'),
('AMMU','685964365',25,'kozhikode'),
('Akku','8859642365',15,'wayanad'),
('Dyan','785925865',25,'ernakulam'),
('Minnu','859632165',25,'kozhikode');


-- Retrieve all records from students_details
SELECT * FROM students_details ;

-- Retrieve student names for students with age > 16
-- Grouping is done by "id" (but since id is unique, grouping here does nothing special)
SELECT name FROM students_details WHERE age >16 GROUP BY id;


-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;
