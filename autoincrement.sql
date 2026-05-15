use pandian_stores;

create table increment
(   
  i_id int primary key auto_increment,
  amount decimal(6,2)
);

select *from increment;

insert into increment(amount)
values (490.89);

drop table increment;

create table increment
(   
  i_id int,
  amount decimal(6,2)
);

alter table increment
add constraint primary key(i_id);

alter table increment 
modify i_id int auto_increment;

alter table increment 
auto_increment =200;



