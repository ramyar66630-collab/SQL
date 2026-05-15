use pandian_stores;

set sql_safe_updates =0;

update employees
set join_date = "2025-11-07"
where emp_id=4;

update employees
set ph_number = 0;

update employees
set join_date = "2025-10-07",
    ph_number = "9876543210"
where emp_id = 3;

update employees
set emp_name = null
where emp_id = 4;

delete from employees
where emp_id = 4;

set autocommit=0;

commit;

update employees
set salary = 10;

rollback;

select *from employees;

create table timestamps(
doj date ,
dateandTime dateTime,
neram time
);

select *from timestamps;

insert into timestamps
values(current_date(),now(),current_time() );

delete from timestamps
where doj = current_date();

