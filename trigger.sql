-- CRUD

use rr_hospital;

delimiter $$

create trigger before_insert_workers
before insert on workers
for each row
begin 
      set new.salary = IFNULL(New.salary,2500);
end $$

delimiter ;

insert into workers(w_id,name,age)
values(3,"Rakkesh",25);

select *from workers;

delimiter //
create trigger before_update_workers
before update on workers
for each row
begin 
      set new.salary = old.salary * 1.10;
end //


delimiter ;

update  workers
set salary = 20000 
where w_id= 1;

delimiter //
create trigger before_delete_workers
before delete on workers
for each row
begin 
      insert into expenses
      values(6,old.name,old.salary);
end //

select *from expenses;
delete from workers
where w_id=1;																					