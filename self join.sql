-- self joins
use rr_hospital;

create table workers
(  
   w_id int primary key auto_increment,
   name varchar(50),
   age int,
   salary int,
   manager_id int
   );
   
   insert into workers(name,age,salary,manager_id)
   values ("priya",25,6000,5);
   
drop table employees;

select a.w_id,a.name,a.salary,b.name as manager from workers a
inner join workers b
on a.manager_id = b.w_id;
-- joint the same table(inner join)

select a.w_id,a.name,a.salary,b.name as manager from workers a
left join workers b
on a.manager_id = b.w_id;
-- left join

select a.w_id,a.name,a.salary,b.name as manager from workers a
right join workers b
on a.manager_id = b.w_id;
-- right join







