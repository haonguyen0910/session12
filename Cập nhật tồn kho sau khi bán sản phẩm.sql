create table products(
    product_id serial primary key,
    name varchar(50),
    stock int
);

create table sales(
    sale_id serial primary key,
    product_id int references products(product_id),
    quantity int
);

-- Viết TRIGGER AFTER INSERT để giảm số lượng stock trong products
create or replace function reduce_stock_after_sale()
returns trigger
language plpgsql
as $$
begin
    update products
    set stock = stock - new.quantity
    where product_id = new.product_id;

    return new;
end;
$$;

create trigger after_insert_sales
after insert on sales
for each row
execute function reduce_stock_after_sale();

insert into products(name, stock) values
('ban phim', 10),
('chuot', 5);

insert into sales(product_id, quantity) values (1, 3);























