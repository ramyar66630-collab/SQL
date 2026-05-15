use rr_hospitals;

select *from employees
where name like "R%";

select *from employees
where name like "%a";

select *from employees
where emp_date like "2025%";

select *from employees
where emp_date like "%2025";

select *from employees
where name like "Ra%";

select *from employees
where name like "_eens";

select *from employees
where emp_date like "____-11-07";

select *from employees
where name like "_a%";

select *from employees
where emp_date like "____-05-%";


