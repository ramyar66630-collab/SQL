-- indexes ---
use rr_hospital;

select *from workers
where w_id = 5;

show indexes from workers;

create index name_idx
on workers(name);

select *from workers
where name = "Ramya";

alter table workers
drop index name_idx;

create index name_manager_idx
on workers(name,manager_id);

select *from workers
where manager_id = 3 and name="Ramya";

alter table workers
drop index name_manager_idx;