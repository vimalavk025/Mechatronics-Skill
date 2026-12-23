drop table if exists student;
create table student
(
    id int primary key,
    name varchar(50),
    age int,
    mark int
);
insert into student
values
(1,'ravi',20,85),
(2,'kumar',19,65),
(3,'priya',20,95),
(4,'arun',21,45),
(5,'vijay',20,90);

select * from student;

select name, mark from student;

select * from student
where age=20;

select * from student
where mark>70;

update student
set mark=95
where name='kumar';

update student
set age=22
where name='vijay';

delete from student
where id=4;

select * from student
order by mark desc;

select * from student ;

drop table student;
