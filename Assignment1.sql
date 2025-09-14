use siva
create table department
(
department_id int primary key,
department_name varchar(50) NOT NULL unique
)

insert into department(department_id,department_name)
select 101,'CHE' union all
select 102,'PHY' union all
select 103,'MAT' union all
select 104,'CSE' union all
select 105,'Mech' union all
select 106,'Civil' union all
select 107,'EEE' union all
select 108,'ECE'

create table student
( student_id int primary key,
name varchar(50) NOT NULL,
age int check age>=17,
department_id int foreign key references department(department_id)
)
 insert into student(student_id,student_name,age,department_id)
 select 1,'siva',20,101 union all
 select 2,'Raju',31,102 union all
 select 3,'Ravi',29,103 union all
 select 4,'Vishnu',38,104 union all
 select 5,'Mahesh',45,105 union all
 select 6,'Ramesh',51,106 union all
 select 7,'Kalyan',22,107 union all
 select 8,'Ganesh',24,108

 create table course
 (
 course_id int primary key,
 course_name varchar(50) not null
 department_id int foreign key references department(department_id)
 )

 insert into course(course_id,course_name,deparment_id)
 select 301,'Linear Algebra',103 union all
 select 302,'Optics',102 union all
 select 303,'Organic Chemistry',101 union all
 select 304,'Web devlopment',104 union all
 select 305,'mechanic fluids',105 union all
 select 306,'Geometrical Engeeniring',106 union all
 select 307,'Control System',107 union all
 select 308,'Network Theory',108

 select * from student where age>=20

 select c.course_id,c.course_name from course c inner join deparment d 
 on c.deparment_id=d.deparment_id where d.deparment_name='CSE'

 select s.student_id,s.student_name from student s inner join deparment d 
 on s.department_id=d.deparment_id where d.department_name='ECE'

 select * from student where age between 18 and 22
 
 select s.*,d.* from student s inner join department d 
 on s.department_id=d.dedparment_id

 select c.*,d.* from course c left join deparment d 
 on c.department_id = d.department_id

 create table enroll
 (
 student_id int foreign key references student(student_id),
 course_id int foreign key references course(course_id),
 primary key (student_id,course_id)
 )

 select e.student_id,s.student_name,c.course_id,c.course_name
 from enroll e right join course c on e.course_id=c.course_id
 left join student s on e.student_id = s.student_id

