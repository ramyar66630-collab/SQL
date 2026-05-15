use pandian_stores;

create table trans
(
  t_id int primary key,
  amount decimal(6,2)
);

insert into trans
values (1,40.5);

insert into trans
values (2,30.5);

insert into trans
values (null,50.6);

insert into trans(amount)
values (50.6);

select *from trans;

drop table trans;

create table trans
(
   t_id int,
   amount decimal(6,2)
 );  
 
 alter table trans
 add constraint primary key(t_id);