<div align="center">

<!-- Header Banner -->
<img src="[https://capsule-render.vercel.app/api?type=waving&color=0:005C84,100:00A8E8&height=200&section=header&text=Student%20Tracker%20System&fontSize=42&fontColor=ffffff&fontAlignY=38&desc=Relational%20Database%20%26%20SQL%20Analytics%20Engine%20(student_tracker2)&descAlignY=58&descSize=16](https://camo.githubusercontent.com/6678d3a273dcc268f962e04a33f642e87726d762222ed3d91e635dffb1d7c2e2/68747470733a2f2f63617073756c652d72656e6465722e76657263656c2e6170702f6170693f747970653d776176696e6726636f6c6f723d303a3030354338342c3130303a303041384538266865696768743d3230302673656374696f6e3d68656164657226746578743d53747564656e74253230547261636b657225323053797374656d26666f6e7453697a653d343226666f6e74436f6c6f723d66666666666626666f6e74416c69676e593d333826646573633d52656c6174696f6e616c253230446174616261736525323025323625323053514c253230416e616c7974696373253230456e67696e652532302873747564656e745f747261636b657232292664657363416c69676e593d3538266465736353697a653d3136)" width="100%" alt="Header Banner"/>

<p align="center">
  <img src="https://img.shields.io/badge/MySQL-8.0+-005C84?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL Badge"/>
  <img src="https://img.shields.io/badge/SQL-Relational_Database-00758F?style=for-the-badge&logo=databricks&logoColor=white" alt="SQL Badge"/>
  <img src="https://img.shields.io/badge/Analytics-Window_Functions_%26_Joins-2EA44F?style=for-the-badge" alt="Analytics Badge"/>
  <img src="https://img.shields.io/badge/Status-Production_Ready-success?style=for-the-badge" alt="Status Badge"/>
</p>

<p align="center">
  <a href="#-project-overview">Overview</a> •
  <a href="#%EF%B8%8F-database-schema--architecture">Schema</a> •
  <a href="#-key-sql-features-demonstrated">Features</a> •
  <a href="#-complete-query-showcase--visual-outputs">Query Outputs (1–30)</a> •
  <a href="#%EF%B8%8F-how-to-run-this-project">Setup</a>
</p>

</div>

---

## 📌 Project Overview
The **Student Tracker Management System (`student_tracker2`)** is a comprehensive relational database solution built in **MySQL** designed to streamline academic administration and institutional reporting. It efficiently manages students, faculty members, academic departments, course enrollments, daily attendance logs, and exam grades.

Beyond standard CRUD (Create, Read, Update, Delete) operations, this project demonstrates advanced SQL data engineering and analytics—including multi-table `JOIN` operations, anti-joins, scalar & derived subqueries, aggregate filtering, string/date manipulations, `CASE` classification logic, and **Window Functions** (`RANK()`, running totals, and cumulative percentages)—to uncover actionable insights into student performance and attendance behavior.

---

## 🗄️ Database Schema & Architecture

The database (`student_tracker2`) is normalized and structured into **7 interconnected tables** enforced with Primary Keys (`PK`), Foreign Keys (`FK`), `ENUM` constraints, and `UNIQUE` composite keys to guarantee strict referential integrity.

### Entity Relationship Diagram (ERD)
```text
+---------------+       +---------------+       +---------------+
|  Departments  |1     *|   Students    |1     *|  Enrollments  |
|---------------|-------|---------------|-------|---------------|
| department_id |       | student_id    |       | enrollment_id |
| department_nm |       | name, dob...  |       | student_id(FK)|
+---------------+       | department_id |       | course_id(FK) |
        |1              +---------------+       +---------------+
        |                       |1                      |
        |                       +-----------+           |
        |*                                  |           |*
+---------------+       +---------------+   |   +---------------+
|    Faculty    |1     *|    Courses    |1  |  *|  Attendance   |
|---------------|-------|---------------|---|---|---------------|
| faculty_id    |       | course_id     |   +---| attendance_id |
| name, email.. |       | course_name   |       | student_id(FK)|
| department_id |       | faculty_id(FK)|       | course_id(FK) |
+---------------+       +---------------+       | status        |
                                |1              +---------------+
                                |
                                |*
                        +---------------+
                        |    Grades     |
                        |---------------|
                        | grade_id      |
                        | student_id(FK)|
                        | course_id(FK) |
                        | marks_obtained|
                        | grade         |
                        +---------------+
```

### Table Breakdown
| Table Name | Description | Key Constraints & Columns |
| :--- | :--- | :--- |
| **`Departments`** | Stores academic faculties/departments. | `department_id` (PK), `department_name` |
| **`Students`** | Stores student personal and admission details. | `student_id` (PK), `gender` (`ENUM`), `department_id` (FK) |
| **`Faculty`** | Stores professor details and hire dates. | `faculty_id` (PK), `department_id` (FK), `hire_date` |
| **`Courses`** | Catalog of courses and assigned instructors. | `course_id` (PK), `faculty_id` (FK - nullable) |
| **`Enrollments`** | Junction table linking students to courses. | `enrollment_id` (PK), `UNIQUE(student_id, course_id)` |
| **`Attendance`** | Logs daily class attendance records. | `attendance_id` (PK), `status` (`Present`, `Absent`, `Late`) |
| **`Grades`** | Records student marks and letter grades. | `grade_id` (PK), `marks_obtained` (`DECIMAL(5,2)`), `grade` |

---

## 🚀 Key SQL Features Demonstrated

* **DDL & DML Operations:** Database/table schema creation, bulk data insertion, conditional `UPDATE` statements, and targeted `DELETE` operations.
* **Joins & Set Operations:** `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, anti-joins (`IS NULL`), and `UNION` (simulating a `FULL OUTER JOIN` in MySQL).
* **Aggregations & Filtering:** `COUNT()`, `SUM()`, `AVG()`, `MAX()`, `MIN()`, `GROUP BY`, and `HAVING` clauses to flag academic defaulters and top scorers.
* **Subqueries:** Scalar subqueries and derived tables (`FROM (...) AS subquery`) for comparative institutional metrics.
* **Date & String Manipulations:** `TIMESTAMPDIFF()`, `DATE_FORMAT()`, `MONTH()`, `YEAR()`, `UPPER()`, `TRIM()`, and `IFNULL()`.
* **Window Functions & Conditional Logic:**
  * `RANK() OVER (ORDER BY ...)` for academic leaderboards.
  * `COUNT(...) OVER (PARTITION BY ...)` & `SUM(...) OVER (ORDER BY ...)` for cumulative attendance percentages and running enrollment totals.
  * `CASE` expressions for multi-tier performance and attendance categorization.

---

## 📊 Complete Query Showcase & Visual Outputs

Below are all **30 analytical queries** executed in `final practical exam sql.sql`, paired with both their MySQL Workbench screenshot outputs (`1.png` – `30.png`) and structured Markdown result tables.

### 1. Filter Students by Department (`Computer Science`)
Retrieves all students enrolled in the Computer Science department using an `INNER JOIN`.
```sql
SELECT s.* FROM Students s 
JOIN Departments d ON s.department_id = d.department_id 
WHERE d.department_name = 'Computer Science';
```
**Output:**
![Computer Science Students](1.png)

| student_id | name | dob | gender | email | phone_number | address | admission_date | department_id |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | om jani | 2002-05-14 | Male | om.j@email.com | 1234567890 | 107 High st | 2022-08-01 | 1 |
| 2 | shlok shah | 2001-11-20 | Male | *NULL* | 0987654321 | 3 strelly road | 2021-08-01 | 1 |
| 4 | Bhumi patel | 2002-09-05 | Female | Bhumi.p@email.com | 4444444444 | 7 newbold st | 2022-08-01 | 1 |
| 6 | parth dholakia | 2002-01-01 | Male | parth.d@email.com | 9998887777 | 272 radford Rd | 2023-08-01 | 1 |

---

### 2. Top Performing Students (Total Marks Leaderboard)
Calculates the cumulative marks across all enrolled courses per student and ranks them in descending order.
```sql
SELECT s.name, SUM(g.marks_obtained) AS total_marks 
FROM Students s 
JOIN Grades g ON s.student_id = g.student_id 
GROUP BY s.student_id, s.name 
ORDER BY total_marks DESC 
LIMIT 10;
```
**Output:**
![Top Students Total Marks](2.png)

| name | total_marks |
| :--- | :--- |
| om jani | 183.50 |
| shlok shah | 177.00 |
| arya joshi | 78.50 |
| Bhumi patel | 35.00 |

---

### 3. Low Attendance Alert (`< 75%`)
Identifies students whose attendance percentage falls below the mandatory 75% threshold.
```sql
SELECT s.name, 
       (SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) / COUNT(a.attendance_id)) * 100 AS attendance_percentage
FROM Students s 
JOIN Attendance a ON s.student_id = a.student_id 
GROUP BY s.student_id, s.name
HAVING attendance_percentage < 75;
```
**Output:**
![Low Attendance Students](3.png)

| name | attendance_percentage |
| :--- | :--- |
| arya joshi | 0.0000 |
| Bhumi patel | 0.0000 |

---

### 4. Critical Academic Risk Students (`< 50%` Attendance & `< 40` Avg Marks)
Combines attendance and grade metrics to flag students at critical academic risk.
```sql
SELECT s.name 
FROM Students s 
JOIN Attendance a ON s.student_id = a.student_id 
JOIN Grades g ON s.student_id = g.student_id 
GROUP BY s.student_id, s.name 
HAVING ((SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) / COUNT(a.attendance_id)) * 100 < 50) 
   AND AVG(g.marks_obtained) < 40;
```
**Output:**
![At-Risk Students](4.png)

| name |
| :--- |
| Bhumi patel |

---

### 5. Merit & Perfect Attendance Recognition
Finds students who either scored above 90 in a subject or maintained a 100% present attendance record.
```sql
SELECT DISTINCT s.name 
FROM Students s 
LEFT JOIN Grades g ON s.student_id = g.student_id 
LEFT JOIN Attendance a ON s.student_id = a.student_id 
WHERE g.marks_obtained > 90 
   OR (a.status = 'Present' AND a.student_id NOT IN 
       (SELECT student_id FROM Attendance WHERE status != 'Present'));
```
**Output:**
![Merit and Perfect Attendance](5.png)

| name |
| :--- |
| om jani |
| shlok shah |

---

### 6. Unassigned Faculty Check
Checks if there are any faculty members who have not yet been assigned to teach a course.
```sql
SELECT f.name FROM Faculty f 
LEFT JOIN Courses c ON f.faculty_id = c.faculty_id 
WHERE c.course_id IS NULL;
```
**Output:**
![Unassigned Faculty](6.png)

*(0 rows returned — all faculty members are currently assigned to courses)*

---

### 7. Alphabetical Student Directory
Displays all active students sorted alphabetically by name.
```sql
SELECT name FROM Students ORDER BY name ASC;
```
**Output:**
![Alphabetical Student List](7.png)

| name |
| :--- |
| arya joshi |
| Bhumi patel |
| om jani |
| parth dholakia |
| shlok shah |

---

### 8. Department-Wise Student Distribution
Uses a `LEFT JOIN` to ensure departments with zero active students (such as Physics and Arts) are still represented in the report.
```sql
SELECT d.department_name, COUNT(s.student_id) AS total_students 
FROM Departments d 
LEFT JOIN Students s ON d.department_id = s.department_id 
GROUP BY d.department_id, d.department_name;
```
**Output:**
![Department Distribution](8.png)

| department_name | total_students |
| :--- | :--- |
| Computer Science | 4 |
| Mathematics | 1 |
| Physics | 0 |
| Arts | 0 |

---

### 9. Course-Wise Average Marks
Calculates the mean score achieved by students in each active course.
```sql
SELECT c.course_name, AVG(g.marks_obtained) AS average_marks 
FROM Courses c 
JOIN Grades g ON c.course_id = g.course_id 
GROUP BY c.course_id, c.course_name;
```
**Output:**
![Course Average Marks](9.png)

| course_name | average_marks |
| :--- | :--- |
| database Systems | 71.833333 |
| Calculus I | 83.250000 |
| Data Structures | 92.000000 |

---

### 10. Overall Institutional Attendance Rate
Uses a derived-table subquery to calculate the average attendance percentage across all tracked students.
```sql
SELECT AVG(att_percent) AS overall_avg_attendance FROM (
    SELECT (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS att_percent 
    FROM Attendance GROUP BY student_id
) AS subquery;
```
**Output:**
![Overall Average Attendance](10.png)

| overall_avg_attendance |
| :--- |
| 43.75000000 |

---

### 11. Course-Wise Highest & Lowest Marks
Determines the score range (`MAX` and `MIN`) for each course with recorded grades.
```sql
SELECT c.course_name, MAX(g.marks_obtained) AS highest_marks, MIN(g.marks_obtained) AS lowest_marks 
FROM Courses c 
JOIN Grades g ON c.course_id = g.course_id 
GROUP BY c.course_id, c.course_name;
```
**Output:**
![Highest and Lowest Marks per Course](11.png)

| course_name | highest_marks | lowest_marks |
| :--- | :--- | :--- |
| database Systems | 95.50 | 35.00 |
| Calculus I | 88.00 | 78.50 |
| Data Structures | 92.00 | 92.00 |

---

### 12. Department Enrollment Headcount
Counts the number of enrolled students per academic department.
```sql
SELECT d.department_name, COUNT(s.student_id) AS student_count 
FROM Departments d 
LEFT JOIN Students s ON d.department_id = s.department_id 
GROUP BY d.department_id, d.department_name;
```
**Output:**
![Department Student Count](12.png)

| department_name | student_count |
| :--- | :--- |
| Computer Science | 4 |
| Mathematics | 1 |
| Physics | 0 |
| Arts | 0 |

---

### 13. Student & Department Directory (`INNER JOIN`)
Maps each active student to their respective academic department.
```sql
SELECT s.name AS student_name, d.department_name 
FROM Students s 
INNER JOIN Departments d ON s.department_id = d.department_id;
```
**Output:**
![Student Department Mapping](13.png)

| student_name | department_name |
| :--- | :--- |
| om jani | Computer Science |
| shlok shah | Computer Science |
| arya joshi | Mathematics |
| Bhumi patel | Computer Science |
| parth dholakia | Computer Science |

---

### 14. Unenrolled Students Check (`LEFT JOIN` Anti-Join)
Identifies newly admitted students who have not yet enrolled in any courses.
```sql
SELECT s.name 
FROM Students s 
LEFT JOIN Enrollments e ON s.student_id = e.student_id 
WHERE e.enrollment_id IS NULL;
```
**Output:**
![Unenrolled Students](14.png)

| name |
| :--- |
| parth dholakia |

---

### 15. Unassigned Courses Check (`RIGHT JOIN` Anti-Join)
Identifies courses in the catalog that do not currently have an assigned faculty instructor.
```sql
SELECT c.course_name 
FROM Faculty f 
RIGHT JOIN Courses c ON f.faculty_id = c.faculty_id 
WHERE f.faculty_id IS NULL;
```
**Output:**
![Unassigned Courses](15.png)

| course_name |
| :--- |
| Unassigned Course |

---

### 16. Ungraded Students Check (`FULL OUTER JOIN` via `UNION`)
Simulates a `FULL OUTER JOIN` in MySQL to identify students who do not have any recorded exam grades yet.
```sql
SELECT s.name FROM Students s 
LEFT JOIN Grades g ON s.student_id = g.student_id 
WHERE g.grade_id IS NULL
UNION
SELECT s.name FROM Students s 
RIGHT JOIN Grades g ON s.student_id = g.student_id 
WHERE g.grade_id IS NULL;
```
**Output:**
![Ungraded Students](16.png)

| name |
| :--- |
| parth dholakia |

---

### 17. Above-Average Scorers (Scalar Subquery)
Filters individual grade records that exceed the overall institutional average score.
```sql
SELECT student_id, marks_obtained 
FROM Grades 
WHERE marks_obtained > (SELECT AVG(marks_obtained) FROM Grades);
```
**Output:**
![Above Average Marks](17.png)

| student_id | marks_obtained |
| :--- | :--- |
| 1 | 95.50 |
| 1 | 88.00 |
| 2 | 85.00 |
| 2 | 92.00 |

---

### 18. Courses Taught by Senior Faculty (`>= 5` Years Tenure)
Uses `TIMESTAMPDIFF()` to filter courses instructed by faculty members with at least 5 years of service.
```sql
SELECT c.course_name 
FROM Courses c 
JOIN Faculty f ON c.faculty_id = f.faculty_id 
WHERE TIMESTAMPDIFF(YEAR, f.hire_date, CURDATE()) >= 5;
```
**Output:**
![Senior Faculty Courses](18.png)

| course_name |
| :--- |
| database Systems |
| Calculus I |
| Data Structures |

---

### 19. Chronic Absenteeism Check (`> 10` Absences)
Checks for students who have accumulated more than 10 absent records (returns 0 rows in the current sample dataset).
```sql
SELECT s.name 
FROM Students s 
JOIN Attendance a ON s.student_id = a.student_id 
WHERE a.status = 'Absent' 
GROUP BY s.student_id, s.name 
HAVING COUNT(a.attendance_id) > 10;
```
**Output:**
![Chronic Absenteeism Check](19.png)

*(0 rows returned — no student has exceeded 10 absences)*

---

### 20. Monthly Attendance Log Volume
Aggregates total attendance records logged by calendar month using `MONTH()`.
```sql
SELECT MONTH(attendance_date) AS month, COUNT(*) AS total_records 
FROM Attendance 
GROUP BY MONTH(attendance_date);
```
**Output:**
![Monthly Attendance Volume](20.png)

| month | total_records |
| :--- | :--- |
| 10 | 11 |

---

### 21. Student Tenure (Years Since Admission)
Calculates how many years have elapsed since each student's admission year.
```sql
SELECT name, YEAR(CURDATE()) - YEAR(admission_date) AS years_since_admission 
FROM Students;
```
**Output:**
![Years Since Admission](21.png)

| name | years_since_admission |
| :--- | :--- |
| om jani | 4 |
| shlok shah | 5 |
| arya joshi | 3 |
| Bhumi patel | 4 |
| parth dholakia | 3 |

---

### 22. Standardized Date Formatting (`DD-MM-YYYY`)
Formats raw `DATE` values into `DD-MM-YYYY` strings using `DATE_FORMAT()`.
```sql
SELECT attendance_id, DATE_FORMAT(attendance_date, '%d-%m-%Y') AS formatted_date 
FROM Attendance;
```
**Output:**
![Formatted Attendance Dates](22.png)

| attendance_id | formatted_date |
| :--- | :--- |
| 1 | 01-10-2023 |
| 2 | 02-10-2023 |
| 3 | 03-10-2023 |
| 4 | 01-10-2023 |
| 5 | 02-10-2023 |
| 6 | 03-10-2023 |
| 7 | 01-10-2023 |
| 8 | 02-10-2023 |
| 9 | 03-10-2023 |
| 10 | 01-10-2023 |
| 11 | 01-10-2023 |

---

### 23. Faculty Name Standardization (`UPPER`)
Converts all faculty names to uppercase for official reporting headers.
```sql
SELECT UPPER(name) AS uppercase_name FROM Faculty;
```
**Output:**
![Uppercase Faculty Names](23.png)

| uppercase_name |
| :--- |
| DR. BHAVESH |
| PROF. AMIT |
| DR. RISHIT |

---

### 24. Whitespace Sanitization (`TRIM`)
Strips leading and trailing spaces from student names using `TRIM()`.
```sql
SELECT TRIM(name) AS trimmed_name FROM Students;
```
**Output:**
![Trimmed Student Names](24.png)

| trimmed_name |
| :--- |
| om jani |
| shlok shah |
| arya joshi |
| Bhumi patel |
| parth dholakia |

---

### 25. Null Email Handling (`IFNULL`)
Replaces `NULL` email fields with a user-friendly fallback message (`Email not Provided`).
```sql
SELECT name, IFNULL(email, 'Email not Provided') AS email_status FROM Students;
```
**Output:**
![Null Email Handling](25.png)

| name | email_status |
| :--- | :--- |
| om jani | om.j@email.com |
| shlok shah | Email not Provided |
| arya joshi | arya.j@email.com |
| Bhumi patel | Bhumi.p@email.com |
| parth dholakia | parth.d@email.com |

---

### 26. Student Rank Leaderboard (`RANK()` Window Function)
Ranks students based on their cumulative exam marks using the `RANK()` window function.
```sql
SELECT student_id, SUM(marks_obtained) AS total_marks,
       RANK() OVER (ORDER BY SUM(marks_obtained) DESC) AS student_rank
FROM Grades 
GROUP BY student_id;
```
**Output:**
![Student Rank Leaderboard](26.png)

| student_id | total_marks | student_rank |
| :--- | :--- | :--- |
| 1 | 183.50 | 1 |
| 2 | 177.00 | 2 |
| 3 | 78.50 | 3 |
| 4 | 35.00 | 4 |

---

### 27. Cumulative Course Attendance Percentage (`PARTITION BY`)
Tracks the running cumulative attendance percentage per course over chronological dates.
```sql
SELECT course_id, attendance_date,
       (COUNT(CASE WHEN status = 'Present' THEN 1 END) 
        OVER (PARTITION BY course_id ORDER BY attendance_date) / 
        COUNT(*) OVER (PARTITION BY course_id ORDER BY attendance_date)) * 100 AS cumulative_attendance_percent
FROM Attendance;
```
**Output:**
![Cumulative Course Attendance](27.png)

| course_id | attendance_date | cumulative_attendance_percent |
| :--- | :--- | :--- |
| 1 | 2023-10-01 | 66.6667 |
| 1 | 2023-10-01 | 66.6667 |
| 1 | 2023-10-01 | 66.6667 |
| 1 | 2023-10-02 | 50.0000 |
| 1 | 2023-10-02 | 50.0000 |
| 1 | 2023-10-02 | 50.0000 |
| 1 | 2023-10-03 | 55.5556 |
| 1 | 2023-10-03 | 55.5556 |
| 1 | 2023-10-03 | 55.5556 |
| 2 | 2023-10-01 | 50.0000 |
| 2 | 2023-10-01 | 50.0000 |

---

### 28. Monthly Enrollment Running Total (`SUM() OVER`)
Calculates both monthly enrollment counts and a cumulative running total across months.
```sql
SELECT MONTH(enrollment_date) AS month, COUNT(*) AS enrolled_count,
       SUM(COUNT(*)) OVER (ORDER BY MONTH(enrollment_date)) AS running_total
FROM Enrollments 
GROUP BY MONTH(enrollment_date);
```
**Output:**
![Running Enrollment Total](28.png)

| month | enrolled_count | running_total |
| :--- | :--- | :--- |
| 1 | 5 | 5 |
| 2 | 2 | 7 |

---

### 29. Academic Performance Tier Classification (`CASE`)
Categorizes each student's exam mark into `Excellent` (`> 90`), `Good` (`75–90`), or `Needs Improvement` (`< 75`).
```sql
SELECT student_id, marks_obtained,
       CASE 
           WHEN marks_obtained > 90 THEN 'Excellent'
           WHEN marks_obtained BETWEEN 75 AND 90 THEN 'Good'
           ELSE 'Needs Improvement'
       END AS performance_level
FROM Grades;
```
**Output:**
![Performance Level Classification](29.png)

| student_id | marks_obtained | performance_level |
| :--- | :--- | :--- |
| 1 | 95.50 | Excellent |
| 1 | 88.00 | Good |
| 2 | 85.00 | Good |
| 2 | 92.00 | Excellent |
| 3 | 78.50 | Good |
| 4 | 35.00 | Needs Improvement |

---

### 30. Attendance Standing Classification (`CASE` + Aggregation)
Classifies each student's overall attendance standing into `Regular` (`> 80%`), `Irregular` (`50–80%`), or `Defaulter` (`< 50%`).
```sql
SELECT student_id,
       (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS attendance_percent,
       CASE 
           WHEN (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 > 80 THEN 'Regular'
           WHEN (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 BETWEEN 50 AND 80 THEN 'Irregular'
           ELSE 'Defaulter'
       END AS attendance_category
FROM Attendance 
GROUP BY student_id;
```
**Output:**
![Attendance Standing Classification](30.png)

| student_id | attendance_percent | attendance_category |
| :--- | :--- | :--- |
| 1 | 75.0000 | Irregular |
| 2 | 100.0000 | Regular |
| 3 | 0.0000 | Defaulter |
| 4 | 0.0000 | Defaulter |

---

## 🛠️ How to Run This Project

1. **Prerequisites:** Ensure you have **MySQL Server (8.0+)** and **MySQL Workbench** (or any compatible SQL client) installed.
2. **Repository Setup:** Place `final practical exam sql.sql` and all output screenshots (`1.png` – `30.png`) in the same root directory as `README.md`.
3. **Execute Script:**
   * Open MySQL Workbench and connect to your local MySQL instance.
   * Open `final practical exam sql.sql` via `File > Open SQL Script`.
   * Click the **Execute (⚡)** icon to create the `student_tracker2` database, populate the tables, and execute all 30 analytical queries.

---

<div align="center">

### 👨‍💻 Created by **Om Jani**

*Designed & Developed as a Comprehensive Relational Database & SQL Analytics Project*

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:00A8E8,100:005C84&height=120&section=footer" width="100%" alt="Footer Banner"/>

</div>
