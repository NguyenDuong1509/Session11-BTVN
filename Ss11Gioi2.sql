create table accounts (
	account_id serial primary key,
	customer_name varchar(100),
	balance numeric(10,2)
);
create table transactions (
	trans_id serial primary key,
	account_id int references accounts(account_id),
	amount numeric(12,2),
	trans_type varchar(20),
	created_at TIMESTAMP DEFAULT now()
);

INSERT INTO accounts (customer_name, balance) VALUES 
('Nguyen Van A', 1000.00), 
('Tran Thi B', 50.00),      
('Le Van C', 5000.00);

INSERT INTO transactions (account_id, amount, trans_type) VALUES 
(1, 200.00, 'DEPOSIT'), 
(3, 1000.00, 'WITHDRAW');

Do $$
declare 
v_account_id INT;
V_amount numeric;
v_current_balance numeric;
Begin
select balance into v_current_balance
from accounts
where account_id = v_account_id;

if v_current_balance >= v_amount then
Update accounts 
set balance = balance - v_amount
where account_id = v_account_id;
insert into transactions (account_id, amount, trans_type) 
values (v_account_id, v_amount, 'WITHDRAW');
raise notice 'Giao dịch thành công';
else 
raise exception 'Số dư không đủ';
end if;
exception when others then
raise notice 'Xảy ra lỗi!';
end
$$;
--Yeu cau 2
DO $$
DECLARE 
    v_acc_id INT := 1;
    v_amount NUMERIC := 100.00;
BEGIN
    UPDATE accounts 
    SET balance = balance - v_amount 
    WHERE account_id = v_acc_id;
    INSERT INTO transactions (account_id, amount, trans_type) 
    VALUES (999, v_amount, 'WITHDRAW'); 
    RAISE NOTICE 'Giao dịch thành công!';
EXCEPTION WHEN OTHERS THEN
RAISE NOTICE 'LỖI';
END $$;
SELECT * FROM accounts WHERE account_id = 1;
--Yeu cau 3
DO $$
DECLARE 
    v_acc_id INT := 1;
    v_amount NUMERIC := 50.00;
BEGIN
    UPDATE accounts SET balance = balance - v_amount WHERE account_id = v_acc_id;
    INSERT INTO transactions (account_id, amount, trans_type) 
    VALUES (v_acc_id, v_amount, 'WITHDRAW');
END $$;

