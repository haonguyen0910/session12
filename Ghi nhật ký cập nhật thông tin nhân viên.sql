create table employees(
    emp_id serial primary key,
    name varchar(50),
    position varchar(50)
);

create table employee_log(
    log_id serial primary key,
    emp_name varchar(50),
    action_time timestamp
);

-- Viết TRIGGER AFTER UPDATE để ghi log khi thông tin nhân viên thay đổi
create or replace function log_employee_update()
returns trigger
language plpgsql
as $$
begin
    insert into employee_log(emp_name, action_time)
    values (new.name, now());

    return new;
end;
$$;

create trigger after_update_employees
after update on employees
for each row
execute function log_employee_update();

insert into employees(name, position) values
('nguyen van a', 'nhan vien'),
('tran thi b', 'ke toan');

update employees
set position = 'truong phong'
where emp_id = 1;






