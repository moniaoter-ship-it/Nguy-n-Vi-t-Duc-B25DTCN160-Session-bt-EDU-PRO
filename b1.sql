DROP DATABASE IF EXISTS edupro;
CREATE DATABASE edupro;
USE edupro;

CREATE TABLE teachers (
    id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) NOT NULL
);

CREATE TABLE courses (
    id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT NOT NULL,
    tuition_fee DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(10) NOT NULL
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    date DATE,
    score DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO teachers VALUES
(1,'Nguyen Van A',10000000),
(2,'Tran Thi B',12000000),
(3,'Le Van C',11000000);

INSERT INTO courses VALUES
(1,'IT Basic',1,3,500000),
(2,'Advanced IT',1,4,700000),
(3,'English',2,2,400000),
(4,'Math',3,3,450000),
(5,'Physics',3,3,500000),
(6,'Self Study',NULL,2,300000);

INSERT INTO students VALUES
(1,'Student 1','2005-01-01','Male'),
(2,'Student 2','2005-02-02','Female'),
(3,'Student 3','2005-03-03','Male'),
(4,'Student 4','2005-04-04','Female'),
(5,'Student 5','2005-05-05','Male'),
(6,'Student 6','2005-06-06','Female'),
(7,'Student 7','2005-07-07','Male'),
(8,'Student 8','2005-08-08','Female'),
(9,'Student 9','2005-09-09','Male'),
(10,'Student 10','2005-10-10','Female');

INSERT INTO enrollments (student_id, course_id, date, score) VALUES
(1,1,'2025-06-01',8.5),
(2,1,'2025-06-01',7.0),
(3,2,'2025-06-02',9.0),
(4,2,'2025-06-02',NULL),
(5,3,'2025-06-03',6.5),
(6,3,'2025-06-03',7.5),
(7,4,'2025-06-04',8.0),
(8,4,'2025-06-04',NULL),
(9,5,'2025-06-05',9.5),
(10,5,'2025-06-05',8.0),
(1,2,'2025-06-06',7.5),
(2,3,'2025-06-06',6.0),
(3,4,'2025-06-07',8.5),
(4,5,'2025-06-07',7.0),
(5,6,'2025-06-08',6.5);

UPDATE teachers t
JOIN courses c ON t.id = c.teacher_id
SET t.salary = t.salary * 1.1
WHERE c.course_name LIKE '%IT%';