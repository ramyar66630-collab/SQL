use rr_hospital;

create table bills(
  id int primary key auto_increment,
  name varchar(30),
  amount int
  );
  
  select *from bills;
  
  insert into bills(name,amount)
  values("Ramya",2500),
		("Rakkesh",1500),
        ("lakshmi",1000);
        
        
create table expenses(
  id int primary key auto_increment,
  name varchar(50),
  amount int
  );
	
insert into expenses(name,amount)
values("salary",150000),
("supplies",100000),
("Electricity Bill",100000);

select *from bills
union
select *from expenses;

select *from employees
union 
select *from expenses;
-- so diffrent column in both of them

select name,salary from employees
union -- dosn't accept the duplicates
select name,amount from expenses; 
-- so we can join extracting two column particularly

select name,salary from employees
union all  -- also accept the duplicates
select name,amount from expenses; 

update bills
set amount=50000

insert into expenses(name,amount)
values("Ramya",100000);






