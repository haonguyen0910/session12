create table customers(
    customer_id serial primary key,
    name varchar(50),
    email varchar(50)
);

create table customer_log(
    log_id serial primary key,
    customer_name varchar(50),
    action_time timestamp default current_timestamp
);


-- Tạo TRIGGER để tự động ghi log khi INSERT vào customers
create or replace function log_new_customer()
returns trigger
language plpgsql
as $$
begin
    insert into customer_log (customer_name, action_time)
    values (new.name, current_timestamp);
    return new;
end;
$$;

-- Thêm vài bản ghi vào customers và kiểm tra customer_log
create trigger after_insert_customers
after insert on customers
for each row
execute function log_new_customer();

