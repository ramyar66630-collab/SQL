use rr_hospital;

create table students(
id int ,
name varchar(50),
age int 
);

alter table students
add Grade varchar(50);

alter table students 
rename column Grade to finalgrade;

insert into students(id,name,age,finalgrade)
values(101,"john doe",20,"A"),
      (102,"jone smith",20,"b"),
      (103,"bob johnson",20,"c"),
        (104,"alice brown",21,"A"),
          (105,"charlie davis",22,"b");

set sql_safe_updates=0;

update students
set age = 21
where id = 101;

delete from students
where id=101;

select *from students
where age>20;

select *from students
where name = "jone smith" or name ="charlie davis";

select *from students
where finalgrade in("A","b") && age>=20;

select *from students
where age between 18 and 20;

select *from students
where age<18;

select *from students
where finalgrade>"b";

-- aggregate function--

select count(name) from students;

select sum(age) from students
where finalgrade in("A","b");

select avg(age) as age from students;

select count(name),finalgrade from students
group by finalgrade
order by finalgrade;

select avg(age),finalgrade from students
group by finalgrade
order by finalgrade;

select *from students;

insert into students
values(106,"Ramya",25,"A"),
	  (107,"Rakkesh",26,"A"),
      (108,"Rohit",28,"b"),
      (109,"santhiya",25,"c"),
      (110,"priya",27,"c"),
      (106,"pradeepa",25,"A");
      
select count(*),finalgrade from students
group by finalgrade
order by finalgrade limit 1;

select avg(age),finalgrade from students
group by finalgrade
having avg(age)>24;

select count(name),finalgrade from students
group by finalgrade
having count(name)>3;

select avg(age) ,finalgrade from students
group by finalgrade
having avg(age) between 20 and 23;

select  name ,age from students
order by age;

select age,finalgrade from students
having finalgrade in("A","b")
order by age desc;

select name ,finalgrade from students
order by finalgrade;s


















select *from students;

drop table students;
