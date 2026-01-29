create table products(
    product_id serial primary key,
    name varchar(50),
    price numeric(10,2)
);

create table orders(
    order_id serial primary key,
    product_id int references products(product_id),
    quantity int,
    total_amount numeric(10,2)
);

-- Viết TRIGGER BEFORE INSERT để tự động tính total_amount
create or replace function calculate_total_amount()
returns trigger
language plpgsql
as $$
declare
    product_price numeric(10,2);
begin
    select price
    into product_price
    from products
    where product_id = new.product_id;

    if product_price is null then
        raise exception 'Sản phẩm không tồn tại';
    end if;

    new.total_amount := new.quantity * product_price;

    return new;
end;
$$;

create trigger before_insert_orders
before insert on orders
for each row
execute function calculate_total_amount();

insert into products(name, price) values
('ban phim', 100000),
('chuot', 50000);

insert into orders(product_id, quantity) values (1, 3);






