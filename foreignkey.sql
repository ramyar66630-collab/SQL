use pandian_stores;

create table customers
( 
   c_id int primary key auto_increment,
   c_name varchar(40),
   c_age int
);

insert into customers(c_name,c_age)
values ("rams",20),
       ("rocky",20);

select *from customers;

drop table trans;

create table trans
( 
  t_id int primary key auto_increment,
  amount decimal(6,2),
  Customer_id int,
  foreign key(Customer_id)  references customers(c_id)
);

alter table trans
modify Customer_id int not null;

insert into trans(amount,Customer_id)
values (45.67,null);

insert into trans(amount,Customer_id)
values (45.67,1);

select *from trans;

alter table trans
drop foreign key trans_ibfk_1;

alter table trans
add constraint fk_c_id
foreign key(Customer_id) references Customers(c_id);
