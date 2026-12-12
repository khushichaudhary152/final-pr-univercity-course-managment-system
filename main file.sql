CREATE DATABASE IF NOT EXISTS UniversityDB;
USE UniversityDB;

CREATE TABLE Departments 
   (DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100));


CREATE TABLE Instructors 
   (InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Salary DECIMAL(10,2),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID));


CREATE TABLE Students 
   (StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE);
    

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    Credits INT,
    InstructorID INT,
    DepartmentID INT,
    FOREIGN KEY (InstructorID)
    REFERENCES Instructors(InstructorID),
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);


CREATE TABLE Enrollments 
   (EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)
    REFERENCES Courses(CourseID));

SHOW Tables;

INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics');
 
 select * from Departments;
 
INSERT INTO Instructors VALUES
(1, 'Amit', 'Shah', 'amit@gmail.com', 90000, 1),
(2, 'Neha', 'Patel', 'neha@gmail.com', 85000, 1),
(3, 'Rahul', 'Mehta', 'rahul@gmail.com', 78000, 2),
(4, 'Priya', 'Joshi', 'priya@gmail.com', 82000, 2);

select * from Instructors;

INSERT INTO Students VALUES
(1, 'Khushi', 'Sharma', 'khushi@gmail.com', '2005-02-22', '2021-08-01'),
(2, 'Riya', 'Patel', 'riya@gmail.com', '2004-05-12', '2022-08-01'),
(3, 'Aarav', 'Shah', 'aarav@gmail.com', '2005-03-15', '2023-08-01'),
(4, 'Diya', 'Mehta', 'diya@gmail.com', '2004-07-20', '2021-07-15'),
(5, 'Krish', 'Joshi', 'krish@gmail.com', '2005-01-10', '2024-08-01'),
(6, 'Anaya', 'Desai', 'anaya@gmail.com', '2004-09-25', '2022-07-01'),
(7, 'Vivaan', 'Patel', 'vivaan@gmail.com', '2005-04-18', '2023-08-15'),
(8, 'Isha', 'Shah', 'isha@gmail.com', '2004-11-30', '2021-08-10'),
(9, 'Reyansh', 'Mehta', 'reyansh@gmail.com', '2005-06-14', '2024-07-01'),
(10, 'Myra', 'Joshi', 'myra@gmail.com', '2004-12-05', '2022-08-15'),
(11, 'Advik', 'Desai', 'advik@gmail.com', '2005-08-22', '2023-07-01'),
(12, 'Sara', 'Patel', 'sara@gmail.com', '2004-10-11', '2025-08-01');

select * from students;

INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 3, 1, 1),
(102, 'Data Structures', 4, 2, 1),
(103, 'Python Programming', 3, 1, 1),
(104, 'Statistics', 3, 3, 2),
(105, 'Calculus', 4, 4, 2),
(106, 'Algebra', 3, 3, 2);

select * from Courses;

INSERT INTO Enrollments VALUES
(1,1,101,'2022-08-01'),
(2,2,101,'2022-08-01'),
(3,3,101,'2023-08-01'),
(4,4,101,'2021-08-01'),
(5,5,101,'2024-08-01'),
(6,6,101,'2022-08-01'),
(7,7,101,'2023-08-01'),
(8,8,101,'2021-08-01'),
(9,9,101,'2024-08-01'),
(10,10,101,'2022-08-01'),
(11,11,101,'2023-08-01'),
(12,12,101,'2025-08-01'),

(13,1,102,'2022-08-01'),
(14,2,102,'2022-08-01'),
(15,3,102,'2023-08-01'),
(16,4,102,'2021-08-01'),
(17,5,102,'2024-08-01'),
(18,6,102,'2022-08-01'),
(19,7,102,'2023-08-01'),
(20,8,102,'2021-08-01'),
(21,9,102,'2024-08-01'),
(22,10,102,'2022-08-01'),
(23,11,102,'2023-08-01'),
(24,12,102,'2025-08-01'),

(25,1,103,'2022-08-01'),
(26,2,103,'2022-08-01'),
(27,3,103,'2023-08-01'),
(28,4,103,'2021-08-01'),
(29,5,103,'2024-08-01'),
(30,6,103,'2022-08-01'),
(31,7,103,'2023-08-01'),
(32,8,103,'2021-08-01'),

(33,1,104,'2022-08-01'),
(34,2,104,'2022-08-01'),
(35,3,104,'2023-08-01'),
(36,4,104,'2021-08-01'),
(37,5,104,'2024-08-01'),
(38,6,104,'2022-08-01'),

(39,1,105,'2022-08-01'),
(40,2,105,'2022-08-01'),
(41,3,105,'2023-08-01'),
(42,4,105,'2021-08-01'),

(43,1,106,'2022-08-01'),
(44,2,106,'2022-08-01'),
(45,3,106,'2023-08-01');


SELECT * FROM Enrollments;

INSERT INTO Departments
VALUES (3, 'Information Technology');

SELECT * FROM Departments;

UPDATE Departments
SET DepartmentName = 'IT Department'
WHERE DepartmentID = 3;

DELETE FROM Departments
WHERE DepartmentID = 3;


INSERT INTO Instructors
VALUES (5, 'Jay', 'Patel', 'jay@gmail.com', 75000, 1);

SELECT * FROM Instructors;

UPDATE Instructors
SET Salary = 80000
WHERE InstructorID = 5;

DELETE FROM Instructors
WHERE InstructorID = 5;


INSERT INTO Students
VALUES (13, 'Meera', 'Shah', 'meera@gmail.com','2005-05-10', '2025-08-01');

SELECT * FROM Students;

UPDATE Students
SET FirstName = 'Meera Patel'
WHERE StudentID = 13;

DELETE FROM Students
WHERE StudentID = 13;

INSERT INTO Courses
VALUES (107, 'Web Development', 3, 1, 1);

SELECT * FROM Courses;

UPDATE Courses
SET Credits = 4
WHERE CourseID = 107;

DELETE FROM Courses
WHERE CourseID = 107;

INSERT INTO Enrollments
VALUES (46, 1, 101, '2025-08-01');

SELECT * FROM Enrollments;

UPDATE Enrollments
SET EnrollmentDate = '2025-09-01'
WHERE EnrollmentID = 46;

DELETE FROM Enrollments
WHERE EnrollmentID = 46;

SELECT *
FROM Students
WHERE EnrollmentDate >= '2023-01-01';


SELECT C.CourseID,
       C.CourseName,
       D.DepartmentName
FROM Courses C
INNER JOIN Departments D
ON C.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Mathematics'
LIMIT 5;


SELECT C.CourseName,
       COUNT(E.StudentID) AS TotalStudents
FROM Courses C
INNER JOIN Enrollments E
ON C.CourseID = E.CourseID
GROUP BY C.CourseID, C.CourseName
HAVING COUNT(E.StudentID) > 5;

SELECT S.StudentID, S.FirstName, S.LastName
FROM Students S
WHERE S.StudentID IN (
    SELECT E.StudentID
    FROM Enrollments E
    INNER JOIN Courses C
    ON E.CourseID = C.CourseID
    WHERE C.CourseName = 'Introduction to SQL'
)
AND S.StudentID IN (
    SELECT E.StudentID
    FROM Enrollments E
    INNER JOIN Courses C
    ON E.CourseID = C.CourseID
    WHERE C.CourseName = 'Data Structures'
);

 
SELECT DISTINCT S.StudentID,
       S.FirstName,
       S.LastName
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID
WHERE C.CourseName IN
('Introduction to SQL', 'Data Structures');


SELECT AVG(Credits) AS AverageCredits
FROM Courses;


SELECT MAX(I.Salary) AS MaximumSalary
FROM Instructors I
INNER JOIN Departments D
ON I.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Computer Science';


SELECT D.DepartmentName,
       COUNT(DISTINCT E.StudentID) AS TotalStudents
FROM Departments D
LEFT JOIN Courses C
ON D.DepartmentID = C.DepartmentID
LEFT JOIN Enrollments E
ON C.CourseID = E.CourseID
GROUP BY D.DepartmentID, D.DepartmentName;

SELECT S.StudentID,
       S.FirstName,
       S.LastName,
       C.CourseName
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID;



SELECT S.StudentID,
       S.FirstName,
       S.LastName,
       C.CourseName
FROM Students S
LEFT JOIN Enrollments E
ON S.StudentID = E.StudentID
LEFT JOIN Courses C
ON E.CourseID = C.CourseID;

SELECT DISTINCT S.StudentID,
       S.FirstName,
       S.LastName
FROM Students S
WHERE S.StudentID IN (
    SELECT E.StudentID
    FROM Enrollments E
    WHERE E.CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);



SELECT StudentID,
       FirstName,
       LastName,
       YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

SELECT InstructorID,
       CONCAT(FirstName, ' ', LastName) AS InstructorName
FROM Instructors;



SELECT C.CourseID,
       C.CourseName,
       COUNT(E.StudentID) AS TotalStudents,
       SUM(COUNT(E.StudentID)) OVER (
           ORDER BY C.CourseID
       ) AS RunningTotal
FROM Courses C
LEFT JOIN Enrollments E
ON C.CourseID = E.CourseID
GROUP BY C.CourseID, C.CourseName;



SELECT StudentID,
       FirstName,
       LastName,
       EnrollmentDate,
       CASE
           WHEN EnrollmentDate <
           DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
           THEN 'Senior'
           ELSE 'Junior'
       END AS StudentCategory
FROM Students;


SELECT SUM(Credits) AS TotalCredits
FROM Courses;

SELECT MIN(Credits) AS MinimumCredits
FROM Courses;

SELECT MAX(Credits) AS MaximumCredits
FROM Courses;

SELECT COUNT(*) AS TotalStudents
FROM Students;

SELECT AVG(Credits) AS AverageCredits
FROM Courses;

SELECT S.StudentID,
       S.FirstName,
       C.CourseName
FROM Enrollments E
RIGHT JOIN Students S
ON E.StudentID = S.StudentID
LEFT JOIN Courses C
ON E.CourseID = C.CourseID;

SHOW TABLES;

SELECT * FROM Courses;

SELECT COUNT(*) AS TotalCourses
FROM Courses;

SELECT COUNT(*) AS TotalInstructors
FROM Instructors;

SELECT COUNT(*) AS TotalEnrollments
FROM Enrollments;

SELECT COUNT(*) AS TotalDepartments
FROM Departments;

SELECT
    COUNT(*) AS Total_Instructors,
    SUM(Salary) AS Total_Salary,
    AVG(Salary) AS Average_Salary,
    MAX(Salary) AS Highest_Salary,
    MIN(Salary) AS Lowest_Salary
FROM Instructors;


