drop table if exists employee;

create table employee
(
    emp_id int primary key,
    name varchar(20),
    age int,
    salary int,
    city varchar(20)
);

insert into employee
VALUES
(1,'Ravi',25,25000,'Chennai'),
(2,'Kumar',30,35000,'Coimbatore'),
(3,'Priya',25,45000,'Chennai'),
(4,'Arun',28,20000,'Madurai'),
(5,'Vijay',30,50000,'Coimbatore');

select * from employee;

select name,salary from employee;

select * from employee
where salary > 30000;

select * from employee
where age=25 and salary>30000;

select * from employee
where city='Chennai' or city='Madurai';

select * from employee
where age!=30;

select name from employee
where name like 'p%';

select name from employee
where name like '%a%';

select distinct city from employee;

select count(distinct city) as unique_city from employee;

select * from employee
order by salary desc;

update employee
set salary=40000
where name='Kumar';

update employee
set name = 'Ajay'
where emp_id=5;

delete from employee
where name='Arun';

delete from employee
where salary<30000;

alter table employee
add column phone varchar(15);

alter table employee
modify column name varchar(100);

alter table employee
rename column salary to income;

alter table employee
drop column age;

rename table employee to staff;

truncate table staff;

drop table staff;