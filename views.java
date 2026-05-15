use rr_hospital;

-- views --

create view workers_salary as
select name,salary from workers;

select *from workers_salary
where salary>4000
order by salary;

select *from workers;

insert into workers (name,age,salary,manager_id)
values ("ak",50,8000,1);

select *from workers_salary;


create view Reports_to as
select a.name,a.salary,b.name as manager from workers a
inner join workers b
on a.manager_id = b.w_id;

select *from Reports_to;

-- to drop view

drop view workers_salary;






