CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    stock INT,
    price NUMERIC(10,2)
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    total_amount NUMERIC(10,2),
    created_at TIMESTAMP DEFAULT NOW()
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    subtotal NUMERIC(10,2)
);
INSERT INTO products (product_name, stock, price) VALUES 
('Laptop Dell XPS', 10, 1500.00),  
('Chuột Logitech', 5, 25.00),     
('Bàn phím cơ', 20, 80.00); 

INSERT INTO orders (customer_name, total_amount, created_at) VALUES 
('Nguyen Van A', 1500.00, NOW() - INTERVAL '1 day');
delete from orders where customer_name = 'Nguyen Van A';
INSERT INTO order_items (order_id, product_id, quantity, subtotal) VALUES 
(1, 1, 1, 1500.00);

begin;
INSERT INTO orders (customer_name, total_amount) 
VALUES ('Nguyen Van A', 3025.00);
update products
set stock =stock - 2
where product_id = 1;
update products
set stock = stock - 1
where product_id = 2;
insert into order_items (order_id,product_id,quantity,subtotal) values
(2,1,2,3000.00),
(2,2,1,25.00);
commit;


begin;
INSERT INTO orders (customer_name, total_amount) 
VALUES ('Nguyen Van A', 3025.00);
update products
set stock =stock - 2
where product_id = 1;
update products
set stock = stock - 1
where product_id = 2;
insert into order_items (order_id,product_id,quantity,subtotal) values
(2,1,2,3000.00),
(2,2,10,25.00);
Rollback;

UPDATE products SET stock = 0 WHERE product_id = 3;

INSERT INTO orders (customer_name, total_amount) 
VALUES ('Nguyen Van B', 160.00);
update products
set stock =stock - 2
where product_id = 3;

begin;
INSERT INTO orders (customer_name, total_amount) 
VALUES ('Nguyen Van B', 160.00);
update products
set stock =stock - 2
where product_id = 3;
rollback;

SELECT * FROM products;    
SELECT * FROM orders;       
SELECT * FROM order_items

/*
-Khi không có transaction thì dữ liệu vẫn tiếp tục chạy nhưng sẽ dẫn đến sai lệch về dữ liệu, 
không đồng nhất dữ liệu khi thực hiện lấy số lượng của mặt hàng 3 thì dẫn đến stock bị âm không phù hợp
-Khi dùng transaction thì khi thấy dữ liệu bị lệch thì sẽ rollback lại trả dữ liệu về trước begin, trả về 
dữ liệu lại như ban đầu
*/
