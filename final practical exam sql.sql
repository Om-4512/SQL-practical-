create database student_tracker2;
use student_tracker2;

create table Departments (
    department_id int primary key auto_increment,
    department_name varchar(100) not null
);

insert into Departments (department_name) values
 ('Computer Science'), ('Mathematics'), ('Physics'), ('Arts');


create table Students (
    student_id int primary key auto_increment,
    name varchar(100) not null,
    dob date,
    gender enum('Male', 'Female', 'Other'),
    email varchar(100),
    phone_number varchar(15),
    address text,
    admission_date date,
    department_id int,
    foreign key (department_id) references Departments(department_id)
);


insert into Students (name, dob, gender, email, phone_number, address, admission_date, department_id) values 
('om jani', '2002-05-14', 'male', 'om.j@email.com', '1234567890', '107 High st', '2022-08-01', 1),
('shlok shah', '2001-11-20', 'Male', null, '0987654321', '3 strelly road', '2021-08-01', 1),
('arya joshi', '2003-02-10', 'Male', 'arya.j@email.com', '5555555555', '192 bramerton rd', '2023-01-15', 2),
('Bhumi patel', '2002-09-05', 'Female', 'Bhumi.p@email.com', '4444444444', '7 newbold st', '2022-08-01', 1),
('Vraj Nasit', '2000-12-12', 'Male', 'vraj.n@email.com', '3333333333', '14 flamesteed rd', '2020-08-01', 3);


create table Faculty (
    faculty_id int primary key auto_increment,
    name varchar(100) not null,
    email varchar(100),
    phone_number varchar(15),
    department_id int,
    hire_date date,
    foreign key (department_id) references Departments(department_id)
);

insert into Faculty (name, email, phone_number, department_id, hire_date) values 
('Dr. Bhavesh', 'bhavesh.p@univ.edu', '1112223333', 1, '2015-06-01'), 
('Prof. amit', 'amit.d@univ.edu', '2223334444', 2, '2021-01-15'),
('Dr. rishit', 'rishit.p@univ.edu', '3334445555', 1, '2018-09-10');

create table Courses (
    course_id int primary key auto_increment,
    course_name varchar(100) not null,
    faculty_id int,
    foreign key (faculty_id) references Faculty(faculty_id)
);

insert into Courses (course_name, faculty_id) values 
('database Systems', 1),
('Calculus I', 2),
('Data Structures', 3),
('Unassigned Course', null);

create table Enrollments (
    enrollment_id int primary key auto_increment,
    student_id int,
    course_id int,
    enrollment_date date,
    foreign key (student_id) references Students(student_id),
    foreign key (course_id) references Courses(course_id),
    unique key unique_enrollment (student_id, course_id) 
);

insert into Enrollments (student_id, course_id, enrollment_date) values 
(1, 1, '2023-01-10'), (1, 2, '2023-01-10'), 
(2, 1, '2023-01-11'), (2, 3, '2023-01-11'),
(3, 2, '2023-01-12'),
(4, 1, '2023-02-01'), (4, 3, '2023-02-01');

create table Attendance (
    attendance_id int primary key auto_increment,
    student_id int,
    course_id int,
    attendance_date date,
    status enum('Present', 'Absent', 'Late'),
    foreign key (student_id) references Students(student_id),
    foreign key (course_id) references Courses(course_id)
);
insert into Attendance (student_id, course_id, attendance_date, status) values 
(1, 1, '2023-10-01', 'Present'), (1, 1, '2023-10-02', 'Absent'), (1, 1, '2023-10-03', 'Present'),
(2, 1, '2023-10-01', 'Present'), (2, 1, '2023-10-02', 'Present'), (2, 1, '2023-10-03', 'Present'),
(4, 1, '2023-10-01', 'Absent'), (4, 1, '2023-10-02', 'Absent'), (4, 1, '2023-10-03', 'Absent'), 
(1, 2, '2023-10-01', 'Present'), (3, 2, '2023-10-01', 'Late');

create table Grades (
    grade_id int primary key auto_increment,
    student_id int,
    course_id int,
    marks_obtained decimal(5,2),
    grade varchar(5),
    foreign key (student_id) references Students(student_id),
    foreign key (course_id) references Courses(course_id)
);

insert into Grades (student_id, course_id, marks_obtained, grade) values 
(1, 1, 95.50, 'A'), (1, 2, 88.00, 'B'),
(2, 1, 85.00, 'B'), (2, 3, 92.00, 'A'),
(3, 2, 78.50, 'C'),
(4, 1, 35.00, 'F'); 

insert into Students (name, dob, gender, email, phone_number, address, admission_date, department_id) 
values ('parth dholakia', '2002-01-01', 'Male', 'parth.d@email.com', '9998887777', '272 radford Rd', '2023-08-01', 1);

update Students set address = 'New Address, Gotham' where student_id = 3;

delete from Students where student_id = 5;

SELECT s.* from Students s 
join Departments d on s.department_id = d.department_id 
where d.department_name = 'Computer Science';

SELECT s.name, sum(g.marks_obtained) as total_marks 
from Students s 
join Grades g on s.student_id = g.student_id 
group by s.student_id, s.name 
order by total_marks desc 
limit 10;

SELECT s.name, 
       (sum(case when a.status = 'Present' then 1 else 0 end) / count(a.attendance_id)) * 100 as attendance_percentage
from Students s 
join Attendance a on s.student_id = a.student_id 
group by s.student_id, s.name
having attendance_percentage < 75;

SELECT s.name 
from Students s 
join Attendance a on s.student_id = a.student_id 
join Grades g on s.student_id = g.student_id 
group by s.student_id, s.name 
having ((sum(case when a.status = 'Present' then 1 else 0 end) / count(a.attendance_id)) * 100 < 50) 
   and avg(g.marks_obtained) < 40;

SELECT distinct s.name 
from Students s 
left join Grades g on s.student_id = g.student_id 
left join Attendance a on s.student_id = a.student_id 
where g.marks_obtained > 90 
   or (a.status = 'Present' and a.student_id not IN 
   (SELECT student_id
    from Attendance 
    where status != 'Present')
    );

SELECT f.name from Faculty f 
left join Courses c 
on f.faculty_id = c.faculty_id 
where c.course_id is null;

SELECT name from Students order by name asc;

SELECT d.department_name, count(s.student_id) as total_students 
from Departments d 
left join Students s on d.department_id = s.department_id 
group by d.department_id, d.department_name;

SELECT c.course_name, avg(g.marks_obtained) as average_marks 
from Courses c 
join Grades g on c.course_id = g.course_id 
group by c.course_id, c.course_name;

SELECT avg(att_percent) as overall_avg_attendance from (
    SELECT (sum(case when status = 'Present' then 1 else 0 end) / count(*)) * 100 as att_percent 
    from Attendance group by student_id)as subquery;

SELECT c.course_name, max(g.marks_obtained) as highest_marks, min(g.marks_obtained) as lowest_marks 
from Courses c 
join Grades g on c.course_id = g.course_id 
group by c.course_id, c.course_name;

SELECT d.department_name, count(s.student_id) as student_count 
from Departments d 
left join Students s on d.department_id = s.department_id 
group by d.department_id, d.department_name;

SELECT s.name as student_name, d.department_name 
from Students s 
inner join Departments d on s.department_id = d.department_id;

SELECT s.name 
from Students s 
left join Enrollments e on s.student_id = e.student_id 
where e.enrollment_id is null;

SELECT c.course_name 
from Faculty f 
right join Courses c on f.faculty_id = c.faculty_id 
where f.faculty_id is null;

SELECT s.name from Students s 
left join Grades g 
on s.student_id = g.student_id 
where g.grade_id is null
union
SELECT s.name from Students s 
right join Grades g on s.student_id = g.student_id 
where g.grade_id is null;

SELECT student_id, marks_obtained 
from Grades 
where marks_obtained > (SELECT avg(marks_obtained) from Grades);

SELECT c.course_name 
from Courses c 
join Faculty f on c.faculty_id = f.faculty_id 
where TIMESTAMPDIFF(year, f.hire_date, curdate()) >= 5;

SELECT s.name 
from Students s 
join Attendance a on s.student_id = a.student_id 
where a.status = 'Absent' 
group by s.student_id, s.name 
having count(a.attendance_id) > 10;

SELECT month(attendance_date) as month, count(*) as total_records 
from Attendance 
group by month(attendance_date);

SELECT name, year(curdate()) - year(admission_date) as years_since_admission 
from Students;

SELECT attendance_id, date_format(attendance_date, '%d-%m-%Y') as formatted_date 
from Attendance;

SELECT upper(name) as uppercase_name from Faculty;

SELECT trim(name) as trimmed_name from Students;

SELECT name, ifnull(email, 'Email not Provided') as email_status from Students;

SELECT student_id, sum(marks_obtained) as total_marks,
       rank() over (order by sum(marks_obtained) desc) as student_rank
from Grades 
group by student_id;

SELECT course_id, attendance_date,
       (count(case when status = 'Present' then 1 end) 
       over (partition by course_id order by attendance_date) / 
        count(*) over (partition by course_id order by attendance_date)) * 100 as cumulative_attendance_percent
from Attendance;

SELECT month(enrollment_date) as month, count(*) as enrolled_count,
       sum(count(*)) over (order by month(enrollment_date)) as running_total
from Enrollments 
group by month(enrollment_date);

SELECT student_id, marks_obtained,
       case 
           when marks_obtained > 90 then 'Excellent'
           when marks_obtained between 75 and 90 then 'Good'
           else 'Needs Improvement'
       end as performance_level
from Grades;

SELECT student_id,
       (sum(case when status = 'Present' then 1 else 0 end) / count(*)) * 100 as attendance_percent,
       case 
           when (sum(case when status = 'Present' then 1 else 0 end) / count(*)) * 100 > 80 then 'Regular'
           when (sum(case when status = 'Present' then 1 else 0 end) / count(*)) * 100 between 50 and 80 then 'Irregular'
           else 'Defaulter'
       end as attendance_category
from Attendance 
group by student_id;