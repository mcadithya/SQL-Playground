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


CREATE TABLE studentsMark_details(id int NOT NULL UNIQUE PRIMARY KEY AUTO_INCREMENT, name varchar(20), Maths_Mark int , English_Mark int , Science_mark int );


-- Insert multiple students at once
INSERT INTO students_details(name,contact_number,age,city) VALUES ('Sona','985675365',24,'kannur'),
																	 ('Soman','985675355',32,'kollam'),
																	 ('Annu','859542365',22,'kannur'),
																	 ('AMMU','685964365',25,'kozhikode'),
                                                                     ('Akku','8859642365',15,'wayanad'),
                                                                     ('Dyan','785925865',25,'ernakulam'),
                                                                     ('Minnu','859632165',25,'kozhikode');
                                                                     
                                                                     
-- Insert multiple student marks into "studentsMark_details"
INSERT INTO studentsMark_details(name,Maths_Mark,English_Mark,Science_Mark) VALUES ('Sona',59,84,66),
																	 ('Soman',42,82,84),
																	 ('Annu',99,56,36),
																	 ('AMMU',68,85,87),
                                                                     ('Akku',88,65,23),
                                                                     ('Dyan',72,75,58),
                                                                     ('Minnu',85,95,89);

-- Retrieve all records from students_details
SELECT* FROM students_details ;


-- Retrieve all records from studentsMark_details
SELECT* FROM studentsMark_details ;


-- Retrieve Maths and Science marks along with student city and age by joining tables on id
SELECT Maths_Mark,Science_Mark,city,age
FROM students_details sd
JOIN studentsMark_details smd
  ON sd.id = smd.id;
  
  
-- Retrieve student ID, name, Maths & Science marks, city, and age using proper aliases
SELECT 
    sd.id AS 'Student ID', 
    sd.name AS 'Student Name',   
    smd.Maths_Mark,
    smd.Science_Mark,
    sd.city,
    sd.age
FROM students_details sd
JOIN studentsMark_details smd
  ON sd.id = smd.id;


-- Retrieve all students, including those without marks (LEFT JOIN)
SELECT 
    sd.id AS 'Student ID', 
    sd.name AS 'Student Name',   
    smd.Maths_Mark,
    smd.Science_Mark,
    sd.city
FROM students_details sd
LEFT JOIN studentsMark_details smd
  ON sd.id = smd.id;


-- CROSS JOIN example (cartesian product) — every student combined with every marks record
-- Usually not desired unless intentionally creating all combinations
SELECT 
    sd.id AS 'Student ID', 
    sd.name AS 'Student Name',   
    smd.Maths_Mark,
    smd.Science_Mark,
    sd.city
FROM students_details sd, studentsMark_details smd;
  

-- Permanently delete the "students" database and all its tables/data
DROP DATABASE students;