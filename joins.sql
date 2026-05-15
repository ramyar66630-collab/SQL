use pandian_stores;

select *from trans;

select *from customers;

insert into Customers
values (4,"jaya",8);

select *from trans inner join customers 
on trans.Customer_id = Customers.c_id;

select t_id,amount,c_name from trans inner join customers 
on trans.Customer_id = Customers.c_id;

select t_id,amount,c_name from trans left join customers 
on trans.Customer_id = Customers.c_id;

select t_id,amount,c_name from trans right join customers 
on trans.Customer_id = Customers.c_id;