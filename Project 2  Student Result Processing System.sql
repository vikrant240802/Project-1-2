CREATE DATABASE Result;
USE result;
CREATE TABLE Students (
  student_id INT PRIMARY KEY,
  first_name VARCHAR(50),
  last_name VARCHAR(50)
);

CREATE TABLE Courses (
  course_id INT PRIMARY KEY,
  course_name VARCHAR(100),
  credit INT
);

CREATE TABLE Semesters (
  semester_id INT PRIMARY KEY,
  semester_name VARCHAR(50)
);

CREATE TABLE Grades (
  grade_id INT PRIMARY KEY,
  student_id INT,
  course_id INT,
  semester_id INT,
  grade_point DECIMAL(4,2),
  FOREIGN KEY (student_id) REFERENCES Students(student_id),
  FOREIGN KEY (course_id) REFERENCES Courses(course_id),
  FOREIGN KEY (semester_id) REFERENCES Semesters(semester_id)
);

CREATE TABLE GPA (
  student_id INT PRIMARY KEY,
  semester_id INT,
  gpa_value DECIMAL(4,2),
  FOREIGN KEY (student_id) REFERENCES Students(student_id),
  FOREIGN KEY (semester_id) REFERENCES Semesters(semester_id)
);



INSERT INTO Students VALUES
(1,'Rahul','Sharma'),
(2,'Sneha','Patil'),
(3,'Amit','Kumar'),
(4,'Priya','Deshmukh'),
(5,'Rohan','Joshi');

INSERT INTO Courses VALUES
(101,'Mathematics',4),
(102,'Database Systems',3),
(103,'Operating Systems',3),
(104,'Computer Networks',4),
(105,'Data Structures',3);

INSERT INTO Semesters VALUES (1,'1st_Semester');


INSERT INTO Grades VALUES
(1,1,101,1,9.0),
(2,1,102,1,8.5),
(3,1,103,1,9.5),
(4,1,104,1,7.0),
(5,1,105,1,8.0),

(6,2,101,1,7.5),
(7,2,102,1,8.0),
(8,2,103,1,8.5),
(9,2,104,1,9.0),
(10,2,105,1,8.0),

(11,3,101,1,8.5),
(12,3,102,1,8.5),
(13,3,103,1,8.0),
(14,3,104,1,8.5),
(15,3,105,1,8.0),

(16,4,101,1,9.0),
(17,4,102,1,9.5),
(18,4,103,1,8.5),
(19,4,104,1,9.0),
(20,4,105,1,9.5),

(21,5,101,1,8.0),
(22,5,102,1,8.5),
(23,5,103,1,7.5),
(24,5,104,1,8.0),
(25,5,105,1,7.5);



DELIMITER //

CREATE TRIGGER calculate_gpa_after_grade_insert
AFTER INSERT ON Grades
FOR EACH ROW
BEGIN
    DECLARE gpa DECIMAL(4,2);

    SELECT SUM(g.grade_point * c.credit) / SUM(c.credit)
    INTO gpa
    FROM Grades g
    JOIN Courses c ON g.course_id = c.course_id
    WHERE g.student_id = NEW.student_id
      AND g.semester_id = NEW.semester_id;

    INSERT INTO GPA (student_id, semester_id, gpa_value)
    VALUES (NEW.student_id, NEW.semester_id, gpa)
    ON DUPLICATE KEY UPDATE gpa_value = gpa;
END;
//


SELECT s.student_id, s.first_name, s.last_name, g.gpa_value
FROM Students s
JOIN GPA g ON s.student_id = g.student_id
WHERE g.semester_id = 1;
//

SELECT student_id, gpa_value,
       RANK() OVER (ORDER BY gpa_value DESC) AS rank_position
FROM GPA
WHERE semester_id = 1;
