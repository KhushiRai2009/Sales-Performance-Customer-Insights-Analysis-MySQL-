CREATE DATABASE SALES_PERFORMANCE_ANALYSISS;
USE SALES_PERFORMANCE_ANALYSISS;

-- 1. Create table: Customers

CREATE TABLE CUSTOMERS (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50)
);

INSERT INTO Customers (customer_id, name, email, phone, city) VALUES
(1,'Ravi Kumar', 'ravi.kumar@gmail.com', '9876543210', 'Delhi'),
(2,'Anita Sharma', 'anita.sharma@gmail.com', '9123456780', 'Mumbai'),
(3,'Vikram Singh', 'vikram.singh@gmail.com', '9988776655', 'Bangalore'),
(4,'Pooja Mehta', 'pooja.mehta@gmail.com', '9871234567', 'Delhi'),
(5,'Rajesh Patel', 'rajesh.patel@gmail.com', '9812345678', 'Ahmedabad'),
(6,'Neha Reddy', 'neha.reddy@gmail.com', '9765432109', 'Hyderabad'),
(7,'Suresh Yadav', 'suresh.yadav@gmail.com', '9876541230', 'Noida'),
(8,'Amit Joshi', 'amit.joshi@gmail.com', '9870987654', 'Pune'),
(9,'Kavita Rao', 'kavita.rao@gmail.com', '9876549876', 'Chennai'),
(10,'Deepak Verma', 'deepak.verma@gmail.com', '9870012345', 'Delhi'),
(11,'Anjali Singh', 'anjali.singh@gmail.com', '9876543211', 'Mumbai'),
(12,'Rohan Gupta', 'rohan.gupta@gmail.com', '9876543212', 'Bangalore'),
(13,'Priya Nair', 'priya.nair@gmail.com', '9876543213', 'Kochi'),
(14,'Manish Kumar', 'manish.kumar@gmail.com', '9876543214', 'Delhi'),
(15,'Sneha Sharma', 'sneha.sharma@gmail.com', '9876543215', 'Mumbai');

-- 2. Create table: Products

CREATE TABLE PRODUCTS (
    product_id VARCHAR(10)PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock_qty INT
);

INSERT INTO PRODUCTS (product_id, name, category, price, stock_qty) VALUES
('P01','Laptop', 'Electronics', 55000.00, 50),
('P02','Smartphone', 'Electronics', 25000.00, 100),
('P03','Headphones', 'Electronics', 2000.00, 200),
('P04','Desk Chair', 'Furniture', 4500.00, 30),
('P05','Dining Table', 'Furniture', 12000.00, 20),
('P06','Notebook', 'Stationery', 50.00, 500),
('P07','Pen', 'Stationery', 10.00, 1000),
('P08','Printer', 'Electronics', 12000.00, 15),
('P09','Water Bottle', 'Lifestyle', 300.00, 150),
('P10','Backpack', 'Lifestyle', 1500.00, 100),
('P11','Mouse', 'Electronics', 700.00, 150),
('P12','Keyboard', 'Electronics', 1200.00, 120),
('P13','Sofa', 'Furniture', 22000.00, 10),
('P14','Lamp', 'Furniture', 1500.00, 50),
('P15','Planner', 'Stationery', 250.00, 200);

-- 3. Create table: Orders

CREATE TABLE ORDERS (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES CUSTOMERS(customer_id)
);

INSERT INTO ORDERS (order_id, customer_id, order_date, total_amount) VALUES
(1,1,'2025-09-01',57000.00),
(2,2,'2025-09-02',27000.00),
(3,3,'2025-09-03',2200.00),
(4,4,'2025-09-04',4600.00),
(5,5,'2025-09-05',12100.00),
(6,6,'2025-09-06',60.00),
(7,7,'2025-09-07',1010.00),
(8,8,'2025-09-08',12200.00),
(9,9,'2025-09-09',1800.00),
(10,10,'2025-09-10',750.00),
(11,11,'2025-09-11',1250.00),
(12,12,'2025-09-12',22000.00),
(13,13,'2025-09-13',1500.00),
(14,14,'2025-09-14',1550.00),
(15,15,'2025-09-15',250.00);

-- 4.Create table: Sales

CREATE TABLE SALES(
    sale_id VARCHAR(10)PRIMARY KEY,
    order_id INT,
    product_id VARCHAR(10),
    quantity INT,
    discount DECIMAl(4,2),
    profit DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES ORDERS (order_id),
    FOREIGN KEY (product_id) REFERENCES PRODUCTS (product_id)
);

INSERT INTO SALES VALUES
('S001', 1, 'P01', 2, 0.10, 5000.00),
('S002', 2, 'P02', 1, 0.05, 2500.00),
('S003', 3, 'P03', 3, 0.20, 1800.00),
('S004', 4, 'P04', 1, 0.00, 3000.00),
('S005', 5, 'P05', 5, 0.15, 4200.00),
('S006', 6, 'P06', 2, 0.10, 2200.00),
('S007', 7, 'P07', 4, 0.25, 3600.00),
('S008', 8, 'P08', 1, 0.05, 900.00),
('S009', 9, 'P09', 6, 0.30, 7500.00),
('S010', 10, 'P10', 3, 0.10, 2800.00),
('S011', 11, 'P11', 2, 0.20, 2100.00),
('S012', 12, 'P12', 4, 0.15, 6200.00),
('S013', 13, 'P13', 1, 0.00, 1500.00),
('S014', 14, 'P14', 3, 0.10, 3300.00),
('S015', 15, 'P15', 2, 0.05, 1700.00);

-- 7. Create table: Payments

CREATE TABLE PAYMENTS (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
	payment_date DATE,
    amount DECIMAL(10,2),
    method ENUM('Cash','Card','Online'),
    FOREIGN KEY (order_id) REFERENCES ORDERS(order_id)
);

INSERT INTO PAYMENTS (payment_id, order_id, payment_date, amount, method) VALUES
(1,1,'2025-09-01',57000.00,'Card'),
(2,2,'2025-09-02',27000.00,'Online'),
(3,3,'2025-09-03',2200.00,'Cash'),
(4,4,'2025-09-04',4600.00,'Card'),
(5,5,'2025-09-05',12100.00,'Online'),
(6,6,'2025-09-06',60.00,'Cash'),
(7,7,'2025-09-07',1010.00,'Card'),
(8,8,'2025-09-08',12200.00,'Online'),
(9,9,'2025-09-09',1800.00,'Cash'),
(10,10,'2025-09-10',750.00,'Card'),
(11,11,'2025-09-11',1250.00,'Online'),
(12,12,'2025-09-12',22000.00,'Card'),
(13,13,'2025-09-13',1500.00,'Online'),
(14,14,'2025-09-14',1550.00,'Cash'),
(15,15,'2025-09-15',250.00,'Card');


-- What is the total revenue generated across all sales?

select SUM(total_amount) as total_revenue
From Orders;

-- What is the total profit generated?

select SUM(profit) as total_profit
From Sales;

-- which product generates the highest profit?

select p.name AS product_name, 
SUM(profit) AS total_profit
From Sales s 
Join Products p 
ON s.product_id=p.product_id
group by p.name
order by total_profit DESC limit 1;

-- top 5 best-selling products (by quantity sold)

select p.name AS product_name,
sum(s.quantity) AS total_quantity
from Sales s 
join Products p 
ON s.product_id=p.product_id
group by p.name
order by total_quantity DESC Limit 5;

-- which customer contributes the most revenue?

SELECT c.name AS customer_name, SUM(o.total_amount) AS revenue
FROM ORDERS o
JOIN CUSTOMERS c ON o.customer_id = c.customer_id
GROUP BY c.name
ORDER BY revenue DESC
LIMIT 1;

-- which city generates the highest revenue?

SELECT c.city, SUM(o.total_amount) AS total_revenue
FROM ORDERS o
JOIN CUSTOMERS c ON o.customer_id = c.customer_id
GROUP BY c.city
ORDER BY total_revenue DESC;

-- what is the average order value(AOV)?

SELECT AVG(total_amount) AS avg_order_value
FROM ORDERS;

-- How does discount impact profit?

SELECT discount, AVG(profit) AS avg_profit
FROM SALES
GROUP BY discount
ORDER BY discount;

-- which payment method is most used?

SELECT method, COUNT(*) AS total_transactions
FROM PAYMENTS
GROUP BY method
ORDER BY total_transactions DESC;

-- monthly sales trend(revenue)

SELECT MONTH(order_date) AS month, SUM(total_amount) AS monthly_revenue
FROM ORDERS
GROUP BY MONTH(order_date)
ORDER BY month;

-- which product category performs best?

SELECT p.category, SUM(s.profit) AS total_profit
FROM SALES s
JOIN PRODUCTS p ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY total_profit DESC;

-- identify repeat customers

SELECT c.name AS customer_name, COUNT(o.order_id) AS total_orders
FROM ORDERS o
JOIN CUSTOMERS c ON o.customer_id = c.customer_id
GROUP BY c.name
HAVING total_orders > 1;

-- which products have high discount but low profit?

SELECT p.name, s.discount, SUM(s.profit) AS total_profit
FROM SALES s
JOIN PRODUCTS p ON s.product_id = p.product_id
GROUP BY p.name, s.discount
HAVING s.discount > 0.15 AND total_profit < 3000;

-- products with low sales and low profit(Discontinuation candidates)

SELECT p.name, SUM(s.quantity) AS total_quantity, SUM(s.profit) AS total_profit
FROM SALES s
JOIN PRODUCTS p ON s.product_id = p.product_id
GROUP BY p.name
HAVING total_quantity < 3 AND total_profit < 2000;

-- verify payment vs order consistency

SELECT o.order_id, o.total_amount, p.amount
FROM ORDERS o
JOIN PAYMENTS p ON o.order_id = p.order_id
WHERE o.total_amount <> p.amount;


show tables;