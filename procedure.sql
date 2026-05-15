use rr_hospital;

delimiter //
create procedure get_workers_by_id(in id int)
begin
      select *from workers
      where w_id =id;
end//
delimiter ;

call get_workers_by_id(5);

drop procedure get_workers_by_id;
delimiter //
create procedure count_workers(out w_count int)
begin
      select count(name) 
      into w_count
      from workers;
end//
delimiter ;

call count_workers(@w_count);
select @w_count;