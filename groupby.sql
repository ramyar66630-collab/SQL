-- Group by & having --
use rr_hospital;

select *from bills;

alter table bills
add bill_date date;

update bills
set bill_date = "2025-10-07"
where id= 3;

insert into bills(name,amount,bill_date)
values ("Muthu",13000,"2025-10-20");

insert into bills(name,amount,bill_date)
values ("Muthu",19000,"2025-10-20");

insert into bills(name,amount,bill_date)
values ("siva",1900,"2025-10-23");

-- to look total bill on same date -- 
select sum(amount),bill_date from bills
group by bill_date;

select count(amount) as amount,name from bills
group by name;

select avg(amount),bill_date from bills
group by bill_date;

select sum(amount),name from bills
group by name
having sum(amount)>5000;

select avg(amount),name from bills
group by name
having name !="Ramya";

