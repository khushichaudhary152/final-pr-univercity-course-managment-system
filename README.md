<div align="center">
<h1>
  🎓 ✦ <b>UNIVERSITY COURSE MANAGEMENT SYSTEM</b> ✦ 🎓
</h1>
<img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=900&size=25&pause=1000&color=00BFFF&center=true&vCenter=true&width=750&lines=UNIVERSITY+COURSE+MANAGEMENT;SQL+%7C+MYSQL+%7C+DATABASE+MANAGEMENT;DESIGNING+RELATIONAL+DATABASES" />
<br>
  
</div>

## 📌 Project Overview

A MySQL-based relational database project designed to manage university records, including students, courses, instructors, departments, and enrollments.

It demonstrates practical SQL operations, database relationships, and advanced query techniques.


## 🎯 Project Objectives

The main objectives of this project are:

- To design and develop a structured University Course Management Database.
- To create and manage relational tables using MySQL.
- To establish relationships using Primary Keys and Foreign Keys.
- To perform CRUD operations on student, instructor, course, and department records.
- To retrieve and filter data using SQL queries.
- To apply aggregate functions, GROUP BY, HAVING, and DISTINCT.
- To understand and implement INNER JOIN, LEFT JOIN, and RIGHT JOIN.
- To use subqueries, date functions, string functions, and window functions.
- To generate meaningful results and improve database management skills.


 ## 🗄️ Database Structure

The project consists of five relational tables:

| No. | Table Name | Primary Key | Foreign Key | Purpose |
|---|---|---|---|---|
| 1 | Departments | DepartmentID | — | Stores department details |
| 2 | Instructors | InstructorID | DepartmentID | Stores instructor information |
| 3 | Students | StudentID | — | Stores student details |
| 4 | Courses | CourseID | InstructorID, DepartmentID | Stores course information |
| 5 | Enrollments | EnrollmentID | StudentID, CourseID | Manages student course registrations |

### Database Summary

| Database Detail | Count |
|---|---:|
| Database Name | UniversityDB |
| Total Tables | 5 |
| Departments Records | 2 |
| Instructors Records | 4 |
| Students Records | 12 |
| Courses Records | 6 |
| Enrollments Records | 45 |

## 🔄 Project Workflow

```mermaid
flowchart TD
    A(["🎓 University Course Management System"])
    B["Create Database: UniversityDB"]
    C["Create Tables"]
    
    D["Departments"]
    E["Instructors"]
    F["Students"]
    G["Courses"]
    H["Enrollments"]

    I["Insert Sample Records"]
    J["Perform CRUD Operations"]
    K["Execute SQL Queries"]

    L["Filtering & Sorting"]
    M["Aggregate Functions"]
    N["Joins: INNER, LEFT, RIGHT"]
    O["Subqueries"]
    P["String & Date Functions"]
    Q["Window Functions"]
    R["CASE Statement"]

    S["Generate Query Results"]
    T(["Project Completed"])

    A --> B --> C
    C --> D
    C --> E
    C --> F
    C --> G
    C --> H

    D --> I
    E --> I
    F --> I
    G --> I
    H --> I

    I --> J --> K

    K --> L
    K --> M
    K --> N
    K --> O
    K --> P
    K --> Q
    K --> R

    L --> S
    M --> S
    N --> S
    O --> S
    P --> S
    Q --> S
    R --> S

    S --> T

    style A fill:#243B55,color:#fff,stroke:#141E30
    style T fill:#198754,color:#fff,stroke:#146C43
    style B fill:#DCEBFA,color:#222
    style C fill:#DCEBFA,color:#222
    style S fill:#FFF0C2,color:#222
```
## 📚 SQL Tasks Performed


| No. | SQL Task | Description |
|---|---|---|
| 1 | Database Creation | Created UniversityDB database |
| 2 | Table Creation | Created 5 relational tables |
| 3 | Constraints | Applied Primary Keys and Foreign Keys |
| 4 | Data Insertion | Inserted records into all tables |
| 5 | CRUD Operations | Performed INSERT, SELECT, UPDATE and DELETE |
| 6 | WHERE Clause | Filtered student records by enrollment date |
| 7 | LIMIT | Retrieved Mathematics courses with a limit of 5 |
| 8 | GROUP BY | Grouped students according to courses |
| 9 | HAVING | Filtered courses having more than 5 students |
| 10 | DISTINCT | Retrieved unique student records |
| 11 | Aggregate Functions | Used COUNT, SUM, AVG, MAX and MIN |
| 12 | INNER JOIN | Retrieved matching student and course records |
| 13 | LEFT JOIN | Retrieved all students with course details |
| 14 | RIGHT JOIN | Retrieved all students using RIGHT JOIN |
| 15 | Subqueries | Retrieved students based on enrollment conditions |
| 16 | Date Functions | Used YEAR() and DATE_SUB() |
| 17 | String Functions | Combined instructor names using CONCAT() |
| 18 | Window Functions | Calculated running totals using SUM() OVER() |
| 19 | CASE Statement | Classified students as Senior or Junior |
| 20 | Data Analysis | Performed queries to generate meaningful results |
## 📸 Database Table Screenshots

### 1. Students Table

<img width="1682" height="427" alt="student table" src="https://github.com/user-attachments/assets/d682badb-b1a1-47df-9d0d-5990ce14c2fe" />

### 2. Courses Table

<img width="1470" height="292" alt="course table" src="https://github.com/user-attachments/assets/efd24ccb-d3d1-4d38-844d-cb2f3a87aa56" />

### 3. Instructors Table

<img width="1646" height="257" alt="instructor table" src="https://github.com/user-attachments/assets/1fcf6574-3921-4a3f-bbcb-51157afcc5a2" />

### 4. Enrollments Table
<img width="1150" height="397" alt="enrollment table" src="https://github.com/user-attachments/assets/93738bfa-4f21-4cac-ba14-2b9670979f21" />

### 5. Departments Table

<img width="1662" height="162" alt="department table" src="https://github.com/user-attachments/assets/276bbdee-c8fc-461d-a180-70e6300721ec" />

## 💻 SQL Query Output Screenshots

### 1.  CRUD 

<img width="1246" height="155" alt="CRUD Oparation" src="https://github.com/user-attachments/assets/002e4975-a883-40ba-83f6-642e9164f634" />

### 5. Aggregate Functions

<img width="1662" height="142" alt="aggregate function" src="https://github.com/user-attachments/assets/776279d4-c578-44c2-93b7-e636a739bdaf" />


### 6. INNER JOIN
<img width="1210" height="325" alt="inner join" src="https://github.com/user-attachments/assets/6063db01-d12b-4165-bab2-4362b5498069" />


### 7. LEFT JOIN
<img width="1667" height="371" alt="left join" src="https://github.com/user-attachments/assets/6b13de30-b36b-4de8-a23b-08a7346ca751" />


### 8. CASE Statement

<img width="1626" height="341" alt="case statement" src="https://github.com/user-attachments/assets/3c3eb150-9e9d-4fad-8421-5aed8b7a44e6" />

## 🎥 Project Explanation Video

[▶️ Watch Project Explanation Video](PASTE_YOUR_VIDEO_LINK_HERE)

---

<div align="center">

## 👩‍💻 Author

### **Khushi Chaudhary**

Computer Engineering Student

**SQL | MySQL | Database Management**

---

### ✨ Thank You for Visiting! ✨

</div>

