insert into employees
values ( 1,"goms",3000.50,"2021-03-15","1234567890");

insert into employees
values 
       (2,"goms",3000.50,"2021-03-15","1234567890"),
	   (3,"ram",4000.50,"2021-03-25","1234567455"),
       (4,"sam",4000.50,"2021-03-25","1234567455");
       
insert into employees(emp_id,emp_name,salary)
values(3,"logic",10000.90);
       
select *from employees;

select emp_name,salary from employees;

select emp_name as name,salary from employees;

select salary,emp_id from employees;

select *from employees where emp_id = 2;
select *from employees where emp_id!= 2;

select *from employees where emp_name = "goms";

select emp_name,salary from employees where emp_name="goms";

select *from employees where salary > 5000;

select *from employees where emp_id < 3;

select *from employees where join_date is null;

select *from employees where join_date is not null;

