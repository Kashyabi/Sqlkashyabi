create database LMS_DB;
use LMS_DB;
create table Students(
student_id int auto_increment primary key,
first_name varchar(50),
last_name varchar(50),
email varchar(100),
registration_date date,
country varchar(50)
);

create table Instructors(
instructor_id int auto_increment primary key,
instructor_name varchar(100),
specialization varchar(100),
joining_date date
);

create table courses (
    course_id int primary key auto_increment,
    course_name varchar(100),
    category varchar(50),
    course_fee decimal(10,2),
    instructor_id int,
    foreign key (instructor_id) references instructors(instructor_id)
);

create table enrollments (
    enrollment_id int primary key auto_increment,
    student_id int,
    course_id int,
    enrollment_date date,
    completion_status varchar(20),
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references courses(course_id)
);

create table assignments (
    assignment_id int primary key auto_increment,
    course_id int,
    assignment_title varchar(100),
    max_marks int,
    due_date date,
    foreign key (course_id) references courses(course_id)
);

create table assignment_submissions (
    submission_id int auto_increment primary key,
    assignment_id int,
    student_id int,
    marks_obtained int,
    submission_date date,
	foreign key (assignment_id) references assignments(assignment_id),
    foreign key (student_id) references students(student_id)
);

create table payments (
    payment_id int primary key auto_increment,
    student_id int,
    amount_paid decimal(10,2),
    payment_date date,
    payment_method varchar(20),
    foreign key (student_id) references students(student_id)
);

insert into students(first_name,last_name,email,registration_date,country)
values
('ram','shrestha','ram@gmail.com','2025-01-10','nepal'),
('sita','gurung','sita@gmail.com','2025-01-12','nepal'),
('hari','thapa','hari@gmail.com','2025-01-15','india'),
('gita','rai','gita@gmail.com','2025-01-18','nepal'),
('sunil','karki','sunil@gmail.com','2025-01-20','bhutan'),
('anita','lama','anita@gmail.com','2025-01-22','nepal'),
('rohan','adhikari','rohan@gmail.com','2025-01-25','india'),
('priya','basnet','priya@gmail.com','2025-01-28','nepal'),
('nabin','pandey','nabin@gmail.com','2025-02-01','bangladesh'),
('manisha','kc','manisha@gmail.com','2025-02-03','nepal'),
('suman','sharma','suman@gmail.com','2025-02-05','nepal'),
('rekha','poudel','rekha@gmail.com','2025-02-08','india'),
('bikash','oli','bikash@gmail.com','2025-02-10','nepal'),
('sarita','bhattarai','sarita@gmail.com','2025-02-12','bhutan'),
('dipesh','regmi','dipesh@gmail.com','2025-02-15','nepal'),
('kiran','khadka','kiran@gmail.com','2025-02-18','bangladesh'),
('asmita','shahi','asmita@gmail.com','2025-02-20','nepal'),
('ramesh','joshi','ramesh@gmail.com','2025-02-22','india'),
('sabina','maharjan','sabina@gmail.com','2025-02-25','nepal'),
('suresh','bista','suresh@gmail.com','2025-02-28','bhutan');

select * from students;

insert into instructors(instructor_name,specialization,joining_date)
values
('john smith','web development','2022-01-10'),
('susan lee','data science','2022-02-15'),
('david brown','java programming','2022-03-20'),
('emma wilson','cyber security','2022-04-05'),
('michael scott','database systems','2022-05-12'),
('lisa ray','machine learning','2022-06-18'),
('robert king','cloud computing','2022-07-22'),
('jennifer white','python programming','2022-08-14'),
('andrew green','mobile development','2022-09-09'),
('nancy hall','networking','2022-10-11');

select * from instructors;

insert into courses(course_name,category,course_fee,instructor_id)
values
('html and css','web',2000,1),
('data analytics','data science',5000,2),
('advanced java','programming',4500,3),
('ethical hacking','security',5500,4),
('sql database','database',3000,5),
('machine learning basics','ai',6000,6),
('aws fundamentals','cloud',5000,7),
('python for beginners','programming',2500,8),
('android development','mobile',4500,9),
('computer networking','network',3500,10);

insert into courses(course_name,category,course_fee,instructor_id)
values
('react js','web',4000,1),
('power bi','data science',4500,2),
('spring boot','programming',5500,3),
('cyber security fundamentals','security',5000,4),
('mysql advanced','database',3500,5);

select * from courses;

insert into enrollments (student_id, course_id, completion_status) values
(1, 1, 'Completed'),
(1, 3, 'Ongoing'),
(2, 2, 'Completed'),
(2, 4, 'Ongoing'),
(3, 1, 'Ongoing'),
(3, 5, 'Completed'),
(4, 6, 'Ongoing'),
(5, 7, 'Completed'),
(6, 8, 'Ongoing'),
(7, 9, 'Completed'),
(8, 10, 'Ongoing'),
(9, 11, 'Completed'),
(10, 12, 'Ongoing'),
(11, 13, 'Completed'),
(12, 14, 'Ongoing'),
(13, 15, 'Completed'),
(14, 2, 'Ongoing'),
(15, 3, 'Completed'),
(16, 4, 'Ongoing'),
(17, 5, 'Completed'),
(18, 6, 'Ongoing'),
(19, 7, 'Completed'),
(20, 8, 'Ongoing'),
(1, 9, 'Completed'),
(2, 10, 'Ongoing'),
(3, 11, 'Completed'),
(4, 12, 'Ongoing'),
(5, 13, 'Completed'),
(6, 14, 'Ongoing'),
(7, 15, 'Completed'),
(8, 1, 'Ongoing'),
(9, 2, 'Completed'),
(10, 3, 'Ongoing'),
(11, 4, 'Completed'),
(12, 5, 'Ongoing'),
(13, 6, 'Completed'),
(14, 7, 'Ongoing'),
(15, 8, 'Completed'),
(16, 9, 'Ongoing'),
(17, 10, 'Completed'),
(18, 11, 'Ongoing'),
(19, 12, 'Completed'),
(20, 13, 'Ongoing'),
(1, 14, 'Completed'),
(2, 15, 'Ongoing'),
(3, 6, 'Completed'),
(4, 7, 'Ongoing'),
(5, 8, 'Completed'),
(6, 9, 'Ongoing');

select * from enrollments;

insert into assignments(course_id, assignment_title, max_marks, due_date)
values
(1,'html project',100,'2025-04-01'),
(1,'css design task',100,'2025-04-15'),
(2,'data analysis report',100,'2025-04-02'),
(2,'data visualization project',100,'2025-04-16'),
(3,'java application',100,'2025-04-03'),
(3,'java gui project',100,'2025-04-17'),
(4,'security audit',100,'2025-04-04'),
(4,'vulnerability assessment',100,'2025-04-18'),
(5,'sql queries',100,'2025-04-05'),
(5,'database design',100,'2025-04-19'),
(6,'ml model',100,'2025-04-06'),
(6,'prediction system',100,'2025-04-20'),
(7,'cloud deployment',100,'2025-04-07'),
(7,'aws configuration',100,'2025-04-21'),
(8,'python project',100,'2025-04-08'),
(8,'automation script',100,'2025-04-22'),
(9,'android app',100,'2025-04-09'),
(9,'mobile ui design',100,'2025-04-23'),
(10,'network design',100,'2025-04-10'),
(10,'routing configuration',100,'2025-04-24'),
(11,'web development project',100,'2025-04-11'),
(11,'responsive website',100,'2025-04-25'),
(12,'operating system lab',100,'2025-04-12'),
(12,'process scheduling task',100,'2025-04-26'),
(13,'software testing',100,'2025-04-13'),
(13,'unit testing project',100,'2025-04-27'),
(14,'computer graphics design',100,'2025-04-14'),
(14,'animation project',100,'2025-04-28'),
(15,'ai chatbot',100,'2025-04-15'),
(15,'nlp assignment',100,'2025-04-29');

select * from assignments;

insert into assignment_submissions
(assignment_id, student_id, marks_obtained, submission_date)
values
(1,1,85,'2025-04-02'),
(2,2,90,'2025-04-03'),
(3,3,78,'2025-04-04'),
(4,4,88,'2025-04-05'),
(5,5,92,'2025-04-06'),
(6,6,70,'2025-04-07'),
(7,7,95,'2025-04-08'),
(8,8,80,'2025-04-09'),
(9,9,89,'2025-04-10'),
(10,10,91,'2025-04-11'),
(11,11,76,'2025-04-12'),
(12,12,84,'2025-04-13'),
(13,13,93,'2025-04-14'),
(14,14,67,'2025-04-15'),
(15,15,88,'2025-04-16'),

(1,16,90,'2025-04-17'),
(2,17,85,'2025-04-18'),
(3,18,79,'2025-04-19'),
(4,19,92,'2025-04-20'),
(5,20,81,'2025-04-21'),

(6,1,87,'2025-04-22'),
(7,2,90,'2025-04-23'),
(8,3,75,'2025-04-24'),
(9,4,88,'2025-04-25'),
(10,5,93,'2025-04-26'),

(11,6,80,'2025-04-27'),
(12,7,85,'2025-04-28'),
(13,8,91,'2025-04-29'),
(14,9,77,'2025-04-30'),
(15,10,89,'2025-05-01'),

(1,11,94,'2025-05-02'),
(2,12,82,'2025-05-03'),
(3,13,86,'2025-05-04'),
(4,14,90,'2025-05-05'),
(5,15,73,'2025-05-06'),

(6,16,88,'2025-05-07'),
(7,17,91,'2025-05-08'),
(8,18,79,'2025-05-09'),
(9,19,84,'2025-05-10'),
(10,20,92,'2025-05-11'),

(11,1,87,'2025-05-12'),
(12,2,90,'2025-05-13'),
(13,3,76,'2025-05-14'),
(14,4,89,'2025-05-15'),
(15,5,95,'2025-05-16'),

(1,6,80,'2025-05-17'),
(2,7,83,'2025-05-18'),
(3,8,91,'2025-05-19'),
(4,9,88,'2025-05-20'),
(5,1,88,'2025-05-21'),
(6,2,90,'2025-05-22'),
(7,3,75,'2025-05-23'),
(8,4,92,'2025-05-24'),
(9,5,81,'2025-05-25'),
(10,6,86,'2025-05-26'),
(11,7,93,'2025-05-27'),
(12,8,78,'2025-05-28'),
(13,9,90,'2025-05-29'),
(14,10,84,'2025-05-30'),

(15,11,89,'2025-05-31'),
(1,12,91,'2025-06-01'),
(2,13,76,'2025-06-02'),
(3,14,88,'2025-06-03'),
(4,15,95,'2025-06-04'),
(5,16,80,'2025-06-05'),
(6,17,87,'2025-06-06'),
(7,18,90,'2025-06-07'),
(8,19,79,'2025-06-08'),
(9,20,92,'2025-06-09'),

(10,1,85,'2025-06-10'),
(11,2,88,'2025-06-11'),
(12,3,90,'2025-06-12'),
(13,4,77,'2025-06-13'),
(14,5,93,'2025-06-14'),
(15,6,81,'2025-06-15'),
(1,7,89,'2025-06-16'),
(2,8,92,'2025-06-17'),
(3,9,86,'2025-06-18'),
(4,10,90,'2025-06-19');

select * from assignment_submissions;

insert into payments
(student_id, amount_paid, payment_date, payment_method)
values
(1,2000,'2025-03-01','cash'),
(1,2500,'2025-03-15','esewa'),

(2,5000,'2025-03-02','card'),
(2,3000,'2025-03-16','bank'),

(3,4500,'2025-03-03','esewa'),
(3,2000,'2025-03-17','cash'),

(4,5500,'2025-03-04','card'),
(4,3500,'2025-03-18','bank'),

(5,3000,'2025-03-05','cash'),
(5,4000,'2025-03-19','esewa'),

(6,6000,'2025-03-06','card'),
(6,2500,'2025-03-20','bank'),

(7,5000,'2025-03-07','cash'),
(7,3000,'2025-03-21','esewa'),

(8,4500,'2025-03-08','card'),
(8,2000,'2025-03-22','bank'),

(9,3500,'2025-03-09','cash'),
(9,5000,'2025-03-23','esewa'),
(10,3000,'2025-03-10','card'),
(10,6000,'2025-03-24','bank'),
(11,2500,'2025-03-11','cash'),
(11,4500,'2025-03-25','esewa'),
(12,5000,'2025-03-12','card'),
(12,3000,'2025-03-26','bank'),
(13,4000,'2025-03-13','cash'),
(13,5500,'2025-03-27','esewa'),
(14,6000,'2025-03-14','card'),
(14,2500,'2025-03-28','bank'),
(15,3000,'2025-03-15','cash'),
(15,4500,'2025-03-29','esewa'),
(16,5000,'2025-03-16','card'),
(16,3500,'2025-03-30','bank'),
(17,2000,'2025-03-17','cash'),
(17,6000,'2025-03-31','esewa'),
(18,4500,'2025-03-18','card'),
(18,3000,'2025-04-01','bank'),
(19,5000,'2025-03-19','cash'),
(19,2500,'2025-04-02','esewa'),
(20,6000,'2025-03-20','card'),
(20,3500,'2025-04-03','bank');

insert into instructors (instructor_name, specialization)
values ('Test Instructor', 'Data Analytics');



select * from payments;

-- Perform Basic Subqueries :
-- Q.1 Find students who paid more than the average payment amount

select s.student_id, s.first_name, s.last_name
from students s
join payments p on s.student_id = p.student_id
where p.amount_paid > (
    select avg(amount_paid) from payments
);

-- Q.2 Find courses whose fee is greater than the average course fee.

select course_id, course_name, course_fee
from courses
where course_fee > (
    select avg(course_fee) from courses
);

-- Q.3 find instructors teaching the most expensive course.

select instructor_id, instructor_name, specialization
from instructors
where instructor_id = (
    select instructor_id
    from courses
    where course_fee = (select max(course_fee) from courses)
);

-- Q4. find students who enrolled in the course with the highest fee.

select distinct s.student_id, s.first_name, s.last_name
from students s
join enrollments e on s.student_id = e.student_id
where e.course_id = (
    select course_id
    from courses
    where course_fee = (select max(course_fee) from courses)
);

-- Q.5 find assignments whose maximum marks are greater than the average maximum marks.

select assignment_id, assignment_title, max_marks
from assignments
where max_marks > (
    select avg(max_marks) from assignments
);


-- In and not in subqueries

-- Q.6 find students who have submitted at least one assignment.
select student_id, first_name, last_name
from students
where student_id in (
    select distinct student_id from assignment_submissions
);

-- Q.7 find students who have never submitted any assignment.
select student_id, first_name, last_name
from students
where student_id not in (
    select distinct student_id from assignment_submissions
);

-- Q.8 find courses that have enrollments.
select course_id, course_name
from courses
where course_id in (
    select distinct course_id from enrollments
);

-- Q.9 find courses that have no enrollments.
select course_id, course_name
from courses
where course_id not in (
    select distinct course_id from enrollments
);

-- Q10. find instructors who are not assigned to any course.
select instructor_id, instructor_name
from instructors
where instructor_id not in (
    select distinct instructor_id from courses where instructor_id is not null
);

-- Q11. find students whose total payment is higher than the average payment of all students.
select s.student_id, s.first_name, s.last_name,
       (select sum(p.amount_paid)
        from payments p
        where p.student_id = s.student_id) as total_paid
from students s
where (select sum(p.amount_paid)
       from payments p
       where p.student_id = s.student_id)
      > (select avg(amount_paid) from payments)
having total_paid is not null;

