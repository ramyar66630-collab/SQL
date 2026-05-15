show databases;

create database pandian_stores;

use pandian_stores;

Drop DATABASE pandian_stores;

alter database read only = 0;

CREATE table employees (
emp_id int,
emp_name varchar(50),
salary decimal(7,2),
join_date date
);

select * from employees;

rename table employees to family;

select * from family;

rename table family to employees;

drop table employees;

alter table employees
add phone_number varchar(10);

alter table employees
add email varchar(50);

alter table employees
rename column phone_number to ph_number;

alter table employees
modify column email varchar(100)
first;

alter table employees
modify column email varchar(100)
after emp_id;

alter table employees
drop column email;