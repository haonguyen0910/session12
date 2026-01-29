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

-- Viết TRIGGER BEFORE INSERT để kiểm tra tồn kho
create or replace function check_stock_before_sale()
returns trigger
language plpgsql
as $$
declare
    current_stock int;
begin
    -- lấy tồn kho hiện tại
    select stock into current_stock
    from products
    where product_id = new.product_id;

    -- nếu không tìm thấy sản phẩm
    if current_stock is null then
        raise exception 'Sản phẩm không tìm thấy';
    end if;

    -- nếu số lượng bán vượt tồn kho
    if new.quantity > current_stock then
        raise exception 'Không đủ';
    end if;

    -- trừ tồn kho
    update products
    set stock = stock - new.quantity
    where product_id = new.product_id;
    return new;
end;
$$;

create trigger before_insert_sales
before insert on sales
for each row
execute function check_stock_before_sale();

insert into products(name, stock) values
('ao thun', 5),
('quan jean', 2);

insert into sales(product_id, quantity)
values (2, 5);






