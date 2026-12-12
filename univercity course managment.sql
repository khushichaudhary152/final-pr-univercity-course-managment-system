CREATE DATABASE UniversityCourseManagment;

USE UniversityCourseManagment;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

desc students;

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    Credits INT,
    DepartmentID INT,
    InstructorID INT
);
desc Courses;

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10,2),
    DepartmentID INT
);

desc Instructors;

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE
);

desc Enrollments;

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

desc Departments;

INSERT INTO Students
(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
(1, 'Khushi', 'Shah', 'khushi@gmail.com', '2005-02-22', '2021-08-01'),
(2, 'Aarav', 'Patel', 'aarav@gmail.com', '2004-05-12', '2022-08-01'),
(3, 'Riya', 'Sharma', 'riya@gmail.com', '2005-07-15', '2023-01-10'),
(4, 'Rahul', 'Mehta', 'rahul@gmail.com', '2003-11-20', '2020-08-01'),
(5, 'Neha', 'Joshi', 'neha@gmail.com', '2004-03-18', '2021-01-15'),
(6, 'Dev', 'Desai', 'dev@gmail.com', '2005-09-25', '2022-01-10'),
(7, 'Priya', 'Verma', 'priya@gmail.com', '2004-12-05', '2023-08-01'),
(8, 'Karan', 'Gupta', 'karan@gmail.com', '2003-06-14', '2020-01-10'),
(9, 'Anjali', 'Rao', 'anjali@gmail.com', '2005-04-22', '2024-08-01'),
(10, 'Vivek', 'Singh', 'vivek@gmail.com', '2004-08-19', '2021-08-15'),
(11, 'Pooja', 'Shah', 'pooja@gmail.com', '2005-01-30', '2022-08-15'),
(12, 'Arjun', 'Patel', 'arjun@gmail.com', '2003-10-11', '2020-08-15');


select * from Students;

INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

select * from Departments;

INSERT INTO Instructors
(InstructorID, FirstName, LastName, Salary, DepartmentID)
VALUES
(1, 'Amit', 'Sharma', 65000, 1),
(2, 'Neha', 'Patel', 75000, 1),
(3, 'Raj', 'Mehta', 55000, 2),
(4, 'Priya', 'Shah', 80000, 1),
(5, 'Karan', 'Joshi', 60000, 2);


select * from Instructors;

INSERT INTO Courses
(CourseID, CourseName, Credits, DepartmentID, InstructorID)
VALUES
(101, 'Introduction to SQL', 4, 1, 1),
(102, 'Data Structures', 3, 1, 2),
(103, 'Python Programming', 4, 1, 3),
(104, 'Mathematics', 3, 2, 4),
(105, 'Statistics', 4, 2, 5);

select * from Courses;

INSERT INTO Enrollments
(EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01');


select * from Enrollments;


show tables;

INSERT INTO Students
VALUES (13, 'Meera', 'Patel', 'meera@gmail.com',
'2005-05-10', '2024-08-01');

select *from Students;

UPDATE Students
SET Email = 'meera.patel@gmail.com'
WHERE StudentID = 13;

select * from Students
where StudentID = 13;

DELETE FROM Students
WHERE StudentID = 13;

select * from Students;


select StudentID, FirstName
from Students;

select * from Students
where Enrollmentdate > '2022-12-31';

SELECT 
    Courses.CourseID,
    Courses.CourseName,
    Departments.DepartmentName
FROM Courses
INNER JOIN Departments
ON Courses.DepartmentID = Departments.DepartmentID
WHERE Departments.DepartmentName = 'Mathematics'
LIMIT 5;

SELECT
    c.CourseID,
    c.CourseName,
    COUNT(e.StudentID) AS TotalStudents
FROM Courses c
INNER JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;

SELECT
    s.StudentID,
    s.FirstName,
    s.LastName
FROM Students s
INNER JOIN Enrollments e
    ON s.StudentID = e.StudentID
INNER JOIN Courses c
    ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID
WHERE c.CourseName IN
('Introduction to SQL', 'Data Structures');

SELECT AVG(Credits) AS AverageCredits
FROM Courses;

Select SUM(Credits) AS TotalCredits
from Courses;

Select MAX(Credits) AS HighCRedits
from Courses;

select MIN(Credits) AS Lowcredits
from Courses;
 
 SELECT
    SUM(Credits) AS TotalCredits,
    AVG(Credits) AS AverageCredits,
    MAX(Credits) AS HighestCredits,
    MIN(Credits) AS LowestCredits,
    COUNT(*) AS TotalCourses
FROM Courses;

SELECT
    MAX(i.Salary) AS MaximumSalary
FROM Instructors i
INNER JOIN Departments d
ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

SELECT
    d.DepartmentName,
    COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments d
LEFT JOIN Courses c
    ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e
    ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID;

SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName
FROM Students s
LEFT JOIN Enrollments e
ON s.StudentID = e.StudentID
LEFT JOIN Courses c
ON e.CourseID = c.CourseID;

SELECT
    StudentID,
    FirstName,
    LastName
FROM Students
WHERE StudentID IN
(
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN
    (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);

SELECT
    StudentID,
    FirstName,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;


SELECT
    EnrollmentID,
    StudentID,
    CourseID,
    EnrollmentDate,
    COUNT(*) OVER (
        ORDER BY EnrollmentID
    ) AS RunningTotal
FROM Enrollments;

SELECT
    StudentID,
    FirstName,
    EnrollmentDate,
    CASE
        WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
        THEN 'Senior'
        ELSE 'Junior'
    END AS StudentStatus
FROM Students;

Show tables;