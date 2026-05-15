use rr_hospital;
-- select avg(salary) from workers --- this is query
-- using this query we doing dame thing called sub quert--
select w_id,name,salary from workers
where salary>(select avg(salary) from workers);
----- sub query ---

-- now i need to know who's manager rakkesh is? --

select name,salary from workers
where manager_id=3;

-- in case if 1 dont know the w_id of rakkeh -- 
select *from workers;

select w_id from workers 
where name="Rakkesh";  -- this is query-- making it as sub query
-- using open and close paremtheses --

select name,salary from workers
where manager_id=(select w_id from workers 
where name="Rakkesh");  -- do same thing it is combinaition of two querys --

-- who are all reporting to Rakkesh and ramya --\


select *from workers
where manager_id in (select w_id from workers
where name = "Rakkesh" or name = "Ramya");

-- more then one value store pandrathunala in use pandrom illana = potukalma --

-- print the manager name of workers whos salary is 5000 --

select name from workers
where w_id =(select manager_id from workers
where salary = 5000);



