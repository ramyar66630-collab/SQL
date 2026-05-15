create database rr_hospital;

use rr_hospital;

create table employees
( 
   emp_id int primary key auto_increment,
   name varchar(50)not null,
   age int not null,
   salary int,
   emp_date varchar(50)
);

select *from employees;

describe employees;

insert into employees(name,age,salary,emp_date)
values ("Ramya",40,100000,"2025-5-25");

insert into employees(name,age,salary,emp_date)
values ("Reens",23,50000,"2024-4-25");

insert into employees(name,age,salary,emp_date)
values ("vijay",40,150000,"2026-08-11");

insert into employees(name,age,salary,emp_date)
values ("santhiya",25,150000,"2025-11-7");

select *from employees;

select count(name) as count from employees
where age>20;

select max(salary) as Highsalary from employees
where age<25;

select min(age) as yongest from employees;

select sum(salary) as Total from employees;

select avg(age) as Age from employees;

select concat(name,"-",emp_id) as username from employees;

select *from employees
where age = 40 and salary < 150000;

select *from employees
where age>30 or salary >150000;

select *from employees
where not age = 40;

select *from employees
where age between 25 and 40;

select *from employees
where age in (23,25);

select *from employees
where salary in(50000,150000);

select *from employees
where name in("Ramya","vijay");

select *from employees
where emp_date between  1995 and 2005;





drop table employees







