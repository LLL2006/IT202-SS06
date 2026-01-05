create database XS1;
use XS1;

create table customers(
	customer_id int primary key,
    full_name varchar(50),
    city varchar(50)
);

create table orders (
	order_id int primary key,
    customer_id INT,
    order_date DATE,
    total_amount decimal(10,2),
    status ENUM('pending', 'completed', 'cancelled'),
    CONSTRAINT fk_orders_customers FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers (customer_id, full_name, city) VALUES
(1, 'Nguyen Van An', 'Ha Noi'),
(2, 'Tran Thi Binh', 'Da Nang'),
(3, 'Le Van Cuong', 'Ho Chi Minh'),
(4, 'Pham Thi Dao', 'Ha Noi'),
(5, 'Hoang Van Em', 'Can Tho');

INSERT INTO orders (order_id, customer_id, order_date, total_amount, status) VALUES
(101, 1, '2025-01-01', '1500000', 'completed'),
(102, 2, '2025-01-02', '200000','pending'),
(103, 1, '2025-01-03', '500000','completed'),
(104, 3, '2025-01-04',  '1200000','cancelled'),
(105, 5, '2025-01-05', '800000','completed');

SELECT 
    c.full_name AS `Khách hàng`,
    COUNT(o.order_id) AS `Tổng số đơn hàng`,
    SUM(o.total_amount) AS `Tổng số tiền đã chi`,
    AVG(o.total_amount) AS `Giá trị đơn hàng trung bình`
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
HAVING `Tổng số đơn hàng` >= 3 
   AND `Tổng số tiền đã chi` > 10000000
ORDER BY `Tổng số tiền đã chi` DESC;