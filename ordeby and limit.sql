use rr_hospital;

select *from employees;

insert into employees(name,age,salary,emp_date)
values("Rakkesh",26,40000,"2023-08-11");

insert into employees(name,age,salary,emp_date)
values("muthu",25,40000,"2023-08-11");

select *from employees
order by name asc;

select *from employees
order by name desc;

select *from employees
order by emp_date desc;

select *from employees
order by salary,emp_date,name asc;

select *from employees
limit 1;

select *from employees
order by salary desc
limit 1;


select *from employees 
limit 4,2;
-- offset,limit







