use pandian_stores;

create table products (
p_id int,
p_name varchar(30) unique,
price decimal(6,2)
);

insert into products
values (1,"rice",300.45);
      
  insert into products
  values(2,"rice",300.50);

select *from products;

drop table products;

create table products (
p_id int,
p_name varchar(30),
price decimal(6,2)
);

alter table products
add constraint unique(p_name);

drop table products;

create table products (
p_id int,
p_name varchar(30) not null,
price decimal(6,2)
);

insert into products(p_id,price)
values (2,300.50);

drop table products;

create table products (
p_id int,
p_name varchar(30),
price decimal(6,2)
);

insert into products
values (1," ",900.89);

alter table products
modify p_name varchar(30) not null;

drop table products;

create table products (
p_id int,
p_name varchar(30),
price decimal(6,2)
constraint check_price check(price < 100)
);

insert into products
values (1,"boost",90);

alter table products
drop constraint check_price;

drop table prducts;

alter table products
add constraint check_price check(price<100);

drop table products;

create table products
(
p_id int,
p_name varchar(30),
price decimal(6,2) default 10);

insert into products(p_id,p_name)
values(1,"rice");

drop table products;

create table products
(
p_id int,
p_name varchar(30),
price decimal(6,2) );

insert into products(p_id,p_name)
values(1,"rice");

alter table products
alter price set default 10;

select *from products;



