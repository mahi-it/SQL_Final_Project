-- Create the database
CREATE DATABASE Course_Management_System;

-- Select the database
Use Course_Management_System;

-- Create Students table
Create Table Students(StudentID INT PRIMARY KEY AUTO_INCREMENT,
                 FirstName varchar(90),
                 LastName varchar(90),
                 Email varchar(80) UNIQUE,
                 BirthDate date,
                 EnrollmentDate date);

-- Insert student records
INSERT INTO Students (FirstName,LastName,Email,BirthDate,EnrollmentDate)
values('John','Doe','john.doe@email.com','2000-01-15','2022-08-01'),
('Jane','Smith','jane.smith@email.com','1999-05-25','2021-08-01'); 

-- Display all students
Select * from Students;

-- Create Courses table
Create Table Courses(CourseID INT PRIMARY KEY,
                     CourseName varchar(90),
                     DepartmentID INT,
                     Credits INT );

-- Insert course records
INSERT INTO Courses (CourseID,CourseName,DepartmentID,Credits)
values(101,'Introduction to SQL',1,3),
(102,'Data Structure',2,4);

-- Display all courses
SELECT * from Courses;

-- Create Departments table
Create Table Departments(DepartmentID INT PRIMARY KEY, DepartmentName varchar(90));

-- Insert department records
Insert INTO Departments(DepartmentID,DepartmentName)
values(1,'Computer Science'),
(2,'Mathematics');

-- Display all departments
Select * from Departments;

-- Create Instructors table 
Create Table Instructors(InstructorID INT PRIMARY KEY,
FirstName varchar(90),
LastName varchar(90),
Email VARCHAR(50) UNIQUE,
DepartmentID INT,
FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID));

-- Insert instructor records
insert into Instructors(InstructorID,FirstName,LastName,Email,DepartmentID)
values(1,'Alice','Johnson','alice.johnson@univ.com',1),
(2,'Bob','Lee','bob.lee@univ.com',2);

-- Display all instructors
SELECT * from Instructors;

-- Create Enrollments table
CREATE TABLE Enrollments(EnrolmentID INT PRIMARY KEY,
StudentID INT,
CourseID INT ,
EnrollmentDate date,
FOREIGN KEY (StudentID) REFERENCES students(StudentID),
FOREIGN KEY (CourseID) REFERENCES Courses(CourseID));

-- Insert enrollment records
insert into Enrollments(EnrolmentID,StudentID,CourseID,EnrollmentDate)
values(1,1,101,'2022-08-01'),
(2,2,102,'2021-08-01');

-- Display all enrollments
Select * from Enrollments;

-- Perform CRUD Operation on Student Table
INSERT INTO Students
(FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
('Rahul', 'Patel', 'rahul@gmail.com',
 '2001-04-10', '2023-08-01');


SELECT * FROM Students;


UPDATE Students
SET FirstName = 'Rohit'
WHERE StudentID = 3;


DELETE FROM Students
WHERE StudentID = 3;

-- Perform CRUD Operation on Courses  Table

INSERT INTO Courses VALUES
(103, 'Database Management', 1, 4);


SELECT * FROM Courses;


UPDATE Courses
SET Credits = 5
WHERE CourseID = 103;

DELETE FROM Courses
WHERE CourseID = 103;

-- Perform CRUD Operation on Instructors Table

INSERT INTO Instructors VALUES
(3, 'David', 'Shah', 'david@gmail.com', 1);


SELECT * FROM Instructors;


UPDATE Instructors
SET FirstName = 'Daniel'
WHERE InstructorID = 3;


DELETE FROM Instructors
WHERE InstructorID = 3;

-- Perform CRUD Operation on Enrollments Table
INSERT INTO Enrollments VALUES
(3, 1, 102, '2023-08-01');


SELECT * FROM Enrollments;


UPDATE Enrollments
SET CourseID = 101
WHERE EnrolmentID = 3;


DELETE FROM Enrollments
WHERE EnrolmentID = 3;

-- Perform CRUD Operation on Departments Table
INSERT INTO Departments VALUES
(3, 'Physics');


SELECT * FROM Departments;


UPDATE Departments
SET DepartmentName = 'Chemistry'
WHERE DepartmentID = 3;


DELETE FROM Departments
WHERE DepartmentID = 3;

-- Find students enrolled after 2022
 SELECT *
FROM Students
WHERE EnrollmentDate >= '2023-01-01';

--  Find Mathematics department courses (maximum 5)
SELECT C.*
FROM Courses C
INNER JOIN Departments D
ON C.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Mathematics'
LIMIT 5;

-- Add more students records
INSERT INTO Students VALUES
(3, 'Priyal', 'Patel', 'priyal@gmail.com', '2001-04-10', '2023-08-01'),
(5, 'Amit', 'Shah', 'amit@gmail.com', '2000-06-15', '2023-08-01'),
(6, 'Priya', 'Desai', 'priya@gmail.com', '2001-07-20', '2023-08-01'),
(7, 'Neha', 'Mehta', 'neha@gmail.com', '2002-02-10', '2023-08-01'),
(8, 'Ravi', 'Patel', 'ravi@gmail.com', '2000-09-12', '2023-08-01');

-- Enroll additional students in Course 101
INSERT INTO Enrollments VALUES
(3, 3, 101, '2023-08-01'),
(5, 5, 101, '2023-08-01'),
(6, 6, 101, '2023-08-01'),
(7, 7, 101, '2023-08-01'),
(8, 8, 101, '2023-08-01');

--  Count students in each course with more than 5 students
SELECT
    C.CourseID,
    C.CourseName,
    COUNT(E.StudentID) AS TotalStudents
FROM Courses C
INNER JOIN Enrollments E
ON C.CourseID = E.CourseID
GROUP BY C.CourseID, C.CourseName
HAVING COUNT(E.StudentID) > 5;

--  Find students enrolled in both specified courses
SELECT
    S.StudentID,
    S.FirstName,
    S.LastName
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID
WHERE C.CourseName IN
('Introduction to SQL', 'Data Structures')
GROUP BY S.StudentID, S.FirstName, S.LastName
HAVING COUNT(DISTINCT C.CourseName) = 2;

-- Find students enrolled in Introduction to SQL or Data Structures.
SELECT DISTINCT
    S.StudentID,
    S.FirstName,
    S.LastName
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID
WHERE C.CourseName IN
('Introduction to SQL', 'Data Structures');

-- Calculate the average credits of all courses
SELECT AVG(Credits) AS AverageCredits
FROM Courses;

--  Add salary column to Instructors table
ALTER TABLE Instructors ADD Salary DECIMAL(10,2);

-- Assign salary to instructors
UPDATE Instructors
SET Salary = 50000
WHERE InstructorID = 1;

UPDATE Instructors
SET Salary = 45000
WHERE InstructorID = 2;

-- Find maximum salary in Computer Science department
SELECT MAX(I.Salary) AS MaximumSalary
FROM Instructors I
INNER JOIN Departments D
ON I.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Computer Science';

--  Count students enrolled in each department
SELECT
    D.DepartmentID,
    D.DepartmentName,
    COUNT(DISTINCT E.StudentID) AS TotalStudents
FROM Departments D
LEFT JOIN Courses C
ON D.DepartmentID = C.DepartmentID
LEFT JOIN Enrollments E
ON C.CourseID = E.CourseID
GROUP BY D.DepartmentID, D.DepartmentName;

-- INNER JOIN to display students and their courses
SELECT
    S.StudentID,
    S.FirstName,
    S.LastName,
    C.CourseName
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID;

--  LEFT JOIN to display all students and their courses
SELECT
    S.StudentID,
    S.FirstName,
    S.LastName,
    C.CourseName
FROM Students S
LEFT JOIN Enrollments E
ON S.StudentID = E.StudentID
LEFT JOIN Courses C
ON E.CourseID = C.CourseID;

--  Find students enrolled in courses having more than 10 students
SELECT *
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);

--  Extract enrollment year of each student
SELECT
    StudentID,
    FirstName,
    LastName,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- Combine instructor first and last names
SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;

-- Calculate running total of enrolled students
SELECT
    C.CourseID,
    C.CourseName,
    COUNT(E.StudentID) AS TotalStudents,
    SUM(COUNT(E.StudentID)) OVER (
        ORDER BY C.CourseID
    ) AS RunningTotal
FROM Courses C
LEFT JOIN Enrollments E
ON C.CourseID = E.CourseID
GROUP BY C.CourseID, C.CourseName;

--  Label students as Senior or Junior
SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    CASE
        WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
        THEN 'Senior'
        ELSE 'Junior'
    END AS StudentStatus
FROM Students;

