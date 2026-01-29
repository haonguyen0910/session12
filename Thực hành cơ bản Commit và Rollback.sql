create table accounts(
    account_id serial primary key,
    account_name varchar(50),
    balance numeric
);

insert into accounts(account_name, balance) values
('nguyen van a', 1000000),
('tran thi b', 500000);

create or replace procedure transfer_money(
    sender_id int,
    receiver_id int,
    amount numeric
)
language plpgsql
as $$
declare
    sender_balance numeric;
begin
    -- kiểm tra số dư tài khoản gửi
    select balance
    into sender_balance
    from accounts
    where account_id = sender_id;

    -- nếu không đủ tiền thì rollback
    if sender_balance < amount then
        raise notice 'không đủ tiền, rollback giao dịch';
        rollback;
        return;
    end if;

    -- trừ tiền tài khoản gửi
    update accounts
    set balance = balance - amount
    where account_id = sender_id;

    -- cộng tiền tài khoản nhận
    update accounts
    set balance = balance + amount
    where account_id = receiver_id;

    -- commit giao dịch
    commit;

    raise notice 'chuyển tiền thành công, đã commit';
end;
$$;

call transfer_money(1, 2, 200000);

call transfer_money(1, 2, 5000000);
