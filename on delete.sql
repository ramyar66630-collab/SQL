use rr_hospital;

select *from bills;

alter table bills
add doctor_id int;

update bills
set doctor_id = 3
where id = 6;

alter table bills
add constraint fk_doctor_id
foreign key(doctor_id) references workers(w_id)
on delete set null;

select *from workers;

delete from workers
where w_id=2;
-- ON DELETE SET NULL --
-- ON DELETE CASCADE
alter table bills
drop constraint fk_doctor_id;

alter table bills
add constraint fk_doctor_id
foreign key(doctor_id) references workers(w_id)
on delete cascade;
  
   

