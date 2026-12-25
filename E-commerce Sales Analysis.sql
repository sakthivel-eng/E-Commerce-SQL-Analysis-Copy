CREATE DATABASE ecommerce_project;

USE ecommerce_project;
show databases;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    city VARCHAR(50),
    registration_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    brand VARCHAR(50),
    price DECIMAL(10,2),
    stock_quantity INT
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(30),
    payment_method VARCHAR(30),
    shipping_city VARCHAR(50),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    discount DECIMAL(5,2),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

SHOW TABLES;

INSERT INTO customers
(customer_id, customer_name, email, phone, city, registration_date)
VALUES
(1, 'Arun Kumar', 'arun@gmail.com', '9876543210', 'Chennai', '2024-01-10'),
(2, 'Priya Sharma', 'priya@gmail.com', '9876543211', 'Bangalore', '2024-01-15'),
(3, 'Rahul Raj', 'rahul@gmail.com', '9876543212', 'Coimbatore', '2024-02-05'),
(4, 'Sneha Reddy', 'sneha@gmail.com', '9876543213', 'Hyderabad', '2024-02-12'),
(5, 'Vijay Kumar', 'vijay@gmail.com', '9876543214', 'Chennai', '2024-03-01'),
(6, 'Divya S', 'divya@gmail.com', '9876543215', 'Madurai', '2024-03-15'),
(7, 'Karthik M', 'karthik@gmail.com', '9876543216', 'Salem', '2024-04-10'),
(8, 'Anitha R', 'anitha@gmail.com', '9876543217', 'Bangalore', '2024-04-20'),
(9, 'Suresh B', 'suresh@gmail.com', '9876543218', 'Trichy', '2024-05-05'),
(10, 'Meena P', 'meena@gmail.com', '9876543219', 'Chennai', '2024-05-18'),
(11, 'Ajay Kumar', 'ajay@gmail.com', '9876543220', 'Hyderabad', '2024-06-01'),
(12, 'Kavya R', 'kavya@gmail.com', '9876543221', 'Coimbatore', '2024-06-15'),
(13, 'Manoj S', 'manoj@gmail.com', '9876543222', 'Madurai', '2024-07-02'),
(14, 'Pooja N', 'pooja@gmail.com', '9876543223', 'Salem', '2024-07-15'),
(15, 'Dinesh K', 'dinesh@gmail.com', '9876543224', 'Trichy', '2024-08-01'),
(16, 'Harish R', 'harish@gmail.com', '9876543225', 'Chennai', '2024-08-12'),
(17, 'Swathi M', 'swathi@gmail.com', '9876543226', 'Bangalore', '2024-09-05'),
(18, 'Gokul P', 'gokul@gmail.com', '9876543227', 'Hyderabad', '2024-09-20'),
(19, 'Nithya S', 'nithya@gmail.com', '9876543228', 'Coimbatore', '2024-10-10'),
(20, 'Praveen K', 'praveen@gmail.com', '9876543229', 'Madurai', '2024-10-25');

SELECT * FROM customers;

SELECT COUNT(*) AS total_customers
FROM customers;
INSERT INTO customers
(customer_id, customer_name, email, phone, city, registration_date)
VALUES
(21, 'Ramesh Kumar', 'ramesh@gmail.com', '9876543230', 'Chennai', '2024-11-05'),
(22, 'Lakshmi S', 'lakshmi@gmail.com', '9876543231', 'Bangalore', '2024-11-12'),
(23, 'Surya M', 'surya@gmail.com', '9876543232', 'Coimbatore', '2024-11-20'),
(24, 'Deepa R', 'deepa@gmail.com', '9876543233', 'Hyderabad', '2024-12-01'),
(25, 'Naveen K', 'naveen@gmail.com', '9876543234', 'Madurai', '2024-12-10'),
(26, 'Ramya P', 'ramya@gmail.com', '9876543235', 'Salem', '2024-12-15'),
(27, 'Bala S', 'bala@gmail.com', '9876543236', 'Trichy', '2024-12-20'),
(28, 'Shalini M', 'shalini@gmail.com', '9876543237', 'Chennai', '2025-01-05'),
(29, 'Vignesh R', 'vignesh@gmail.com', '9876543238', 'Bangalore', '2025-01-10'),
(30, 'Monisha K', 'monisha@gmail.com', '9876543239', 'Coimbatore', '2025-01-15'),
(31, 'Sanjay P', 'sanjay@gmail.com', '9876543240', 'Hyderabad', '2025-01-20'),
(32, 'Keerthana S', 'keerthana@gmail.com', '9876543241', 'Madurai', '2025-02-01'),
(33, 'Ashwin R', 'ashwin@gmail.com', '9876543242', 'Salem', '2025-02-05'),
(34, 'Janani M', 'janani@gmail.com', '9876543243', 'Trichy', '2025-02-10'),
(35, 'Kishore K', 'kishore@gmail.com', '9876543244', 'Chennai', '2025-02-15'),
(36, 'Pavithra N', 'pavithra@gmail.com', '9876543245', 'Bangalore', '2025-02-20'),
(37, 'Mohan S', 'mohan@gmail.com', '9876543246', 'Coimbatore', '2025-03-01'),
(38, 'Sowmiya R', 'sowmiya@gmail.com', '9876543247', 'Hyderabad', '2025-03-05'),
(39, 'Girish P', 'girish@gmail.com', '9876543248', 'Madurai', '2025-03-10'),
(40, 'Abinaya K', 'abinaya@gmail.com', '9876543249', 'Salem', '2025-03-15');


INSERT INTO products
(product_id, product_name, category, brand, price, stock_quantity)
VALUES
(1, 'Laptop', 'Electronics', 'Dell', 55000, 20),
(2, 'Smartphone', 'Electronics', 'Samsung', 25000, 35),
(3, 'Headphones', 'Electronics', 'Boat', 1500, 100),
(4, 'Smart Watch', 'Electronics', 'Apple', 12000, 15),
(5, 'Keyboard', 'Electronics', 'Logitech', 2000, 50),
(6, 'Mouse', 'Electronics', 'HP', 800, 75),
(7, 'Monitor', 'Electronics', 'LG', 15000, 25),
(8, 'Tablet', 'Electronics', 'Samsung', 18000, 30),
(9, 'Power Bank', 'Electronics', 'MI', 1200, 60),
(10, 'Speaker', 'Electronics', 'JBL', 3500, 40),

(11, 'T-Shirt', 'Clothing', 'Puma', 800, 100),
(12, 'Jeans', 'Clothing', 'Levis', 2000, 60),
(13, 'Shirt', 'Clothing', 'Peter England', 1200, 80),
(14, 'Jacket', 'Clothing', 'Nike', 3500, 30),
(15, 'Sneakers', 'Footwear', 'Adidas', 4500, 25),
(16, 'Running Shoes', 'Footwear', 'Nike', 5000, 35),
(17, 'Sandals', 'Footwear', 'Bata', 900, 70),
(18, 'Formal Shoes', 'Footwear', 'Bata', 2500, 40),
(19, 'Watch', 'Accessories', 'Titan', 3000, 45),
(20, 'Sunglasses', 'Accessories', 'RayBan', 5000, 20),

(21, 'Backpack', 'Accessories', 'Wildcraft', 1800, 50),
(22, 'Wallet', 'Accessories', 'Fastrack', 700, 65),
(23, 'Handbag', 'Accessories', 'Lavie', 2200, 35),
(24, 'Belt', 'Accessories', 'Woodland', 600, 80),
(25, 'Perfume', 'Beauty', 'Fogg', 500, 100),
(26, 'Face Wash', 'Beauty', 'Nivea', 250, 120),
(27, 'Shampoo', 'Beauty', 'Dove', 350, 90),
(28, 'Moisturizer', 'Beauty', 'Nivea', 450, 75),
(29, 'Lipstick', 'Beauty', 'Lakme', 600, 50),
(30, 'Hair Dryer', 'Beauty', 'Philips', 1800, 30),

(31, 'Mixer Grinder', 'Home Appliances', 'Preethi', 3500, 25),
(32, 'Electric Kettle', 'Home Appliances', 'Prestige', 1200, 40),
(33, 'Rice Cooker', 'Home Appliances', 'Panasonic', 2500, 30),
(34, 'Iron Box', 'Home Appliances', 'Philips', 1500, 35),
(35, 'Ceiling Fan', 'Home Appliances', 'Crompton', 2800, 20),
(36, 'Bedsheet', 'Home Decor', 'DDecor', 1200, 50),
(37, 'Pillow', 'Home Decor', 'Sleepwell', 700, 60),
(38, 'Curtains', 'Home Decor', 'DDecor', 1800, 35),
(39, 'Wall Clock', 'Home Decor', 'Ajanta', 900, 40),
(40, 'Table Lamp', 'Home Decor', 'Philips', 1500, 25),

(41, 'Office Chair', 'Furniture', 'Green Soul', 7500, 15),
(42, 'Study Table', 'Furniture', 'Nilkamal', 5500, 20),
(43, 'Bookshelf', 'Furniture', 'Ikea', 4000, 18),
(44, 'Water Bottle', 'Accessories', 'Milton', 500, 100),
(45, 'Lunch Box', 'Accessories', 'Cello', 650, 80),
(46, 'Football', 'Sports', 'Nivia', 900, 45),
(47, 'Cricket Bat', 'Sports', 'MRF', 2500, 25),
(48, 'Yoga Mat', 'Sports', 'Boldfit', 1000, 50),
(49, 'Dumbbells', 'Sports', 'Kore', 1500, 30),
(50, 'Badminton Racket', 'Sports', 'Yonex', 2200, 20);
SELECT COUNT(*) AS total_products
FROM products;

INSERT INTO orders
(order_id, customer_id, order_date, status, payment_method, shipping_city)
VALUES
(1, 1, '2025-01-05', 'Delivered', 'UPI', 'Chennai'),
(2, 2, '2025-01-08', 'Delivered', 'Credit Card', 'Bangalore'),
(3, 3, '2025-01-12', 'Shipped', 'Debit Card', 'Coimbatore'),
(4, 4, '2025-01-15', 'Cancelled', 'UPI', 'Hyderabad'),
(5, 5, '2025-01-20', 'Delivered', 'Cash', 'Chennai'),
(6, 6, '2025-02-02', 'Delivered', 'UPI', 'Madurai'),
(7, 7, '2025-02-05', 'Pending', 'Credit Card', 'Salem'),
(8, 8, '2025-02-10', 'Delivered', 'Debit Card', 'Bangalore'),
(9, 9, '2025-02-14', 'Shipped', 'Net Banking', 'Trichy'),
(10, 10, '2025-02-18', 'Delivered', 'UPI', 'Chennai'),
(11, 11, '2025-02-22', 'Cancelled', 'Cash', 'Hyderabad'),
(12, 12, '2025-03-01', 'Delivered', 'Credit Card', 'Coimbatore'),
(13, 13, '2025-03-05', 'Delivered', 'UPI', 'Madurai'),
(14, 14, '2025-03-10', 'Pending', 'Debit Card', 'Salem'),
(15, 15, '2025-03-15', 'Delivered', 'Cash', 'Trichy'),
(16, 16, '2025-03-20', 'Shipped', 'UPI', 'Chennai'),
(17, 17, '2025-03-25', 'Delivered', 'Credit Card', 'Bangalore'),
(18, 18, '2025-04-02', 'Delivered', 'Net Banking', 'Hyderabad'),
(19, 19, '2025-04-07', 'Cancelled', 'UPI', 'Coimbatore'),
(20, 20, '2025-04-12', 'Delivered', 'Debit Card', 'Madurai'),
(21, 21, '2025-04-17', 'Delivered', 'Cash', 'Chennai'),
(22, 22, '2025-04-22', 'Pending', 'UPI', 'Bangalore'),
(23, 23, '2025-04-27', 'Shipped', 'Credit Card', 'Coimbatore'),
(24, 24, '2025-05-02', 'Delivered', 'Debit Card', 'Hyderabad'),
(25, 25, '2025-05-07', 'Delivered', 'UPI', 'Madurai'),
(26, 26, '2025-05-12', 'Cancelled', 'Cash', 'Salem'),
(27, 27, '2025-05-17', 'Delivered', 'Credit Card', 'Trichy'),
(28, 28, '2025-05-22', 'Shipped', 'Net Banking', 'Chennai'),
(29, 29, '2025-05-27', 'Delivered', 'UPI', 'Bangalore'),
(30, 30, '2025-06-01', 'Delivered', 'Debit Card', 'Coimbatore'),
(31, 31, '2025-06-05', 'Pending', 'Cash', 'Hyderabad'),
(32, 32, '2025-06-10', 'Delivered', 'UPI', 'Madurai'),
(33, 33, '2025-06-15', 'Shipped', 'Credit Card', 'Salem'),
(34, 34, '2025-06-20', 'Delivered', 'Debit Card', 'Trichy'),
(35, 35, '2025-06-25', 'Cancelled', 'UPI', 'Chennai'),
(36, 36, '2025-07-01', 'Delivered', 'Cash', 'Bangalore'),
(37, 37, '2025-07-06', 'Delivered', 'Credit Card', 'Coimbatore'),
(38, 38, '2025-07-11', 'Pending', 'Net Banking', 'Hyderabad'),
(39, 39, '2025-07-16', 'Shipped', 'UPI', 'Madurai'),
(40, 40, '2025-07-21', 'Delivered', 'Debit Card', 'Salem'),
(41, 1, '2025-07-26', 'Delivered', 'Credit Card', 'Chennai'),
(42, 2, '2025-08-01', 'Cancelled', 'Cash', 'Bangalore'),
(43, 3, '2025-08-06', 'Delivered', 'UPI', 'Coimbatore'),
(44, 4, '2025-08-11', 'Shipped', 'Debit Card', 'Hyderabad'),
(45, 5, '2025-08-16', 'Delivered', 'Net Banking', 'Chennai'),
(46, 6, '2025-08-21', 'Pending', 'UPI', 'Madurai'),
(47, 7, '2025-08-26', 'Delivered', 'Cash', 'Salem'),
(48, 8, '2025-09-01', 'Delivered', 'Credit Card', 'Bangalore'),
(49, 9, '2025-09-06', 'Shipped', 'UPI', 'Trichy'),
(50, 10, '2025-09-11', 'Delivered', 'Debit Card', 'Chennai'),
(51, 11, '2025-09-16', 'Pending', 'Cash', 'Hyderabad'),
(52, 12, '2025-09-21', 'Delivered', 'UPI', 'Coimbatore'),
(53, 13, '2025-09-26', 'Cancelled', 'Credit Card', 'Madurai'),
(54, 14, '2025-10-01', 'Delivered', 'Debit Card', 'Salem'),
(55, 15, '2025-10-06', 'Shipped', 'Net Banking', 'Trichy'),
(56, 16, '2025-10-11', 'Delivered', 'UPI', 'Chennai'),
(57, 17, '2025-10-16', 'Delivered', 'Cash', 'Bangalore'),
(58, 18, '2025-10-21', 'Pending', 'Credit Card', 'Hyderabad'),
(59, 19, '2025-10-26', 'Delivered', 'UPI', 'Coimbatore'),
(60, 20, '2025-11-01', 'Shipped', 'Debit Card', 'Madurai'),
(61, 21, '2025-11-06', 'Delivered', 'Cash', 'Chennai'),
(62, 22, '2025-11-11', 'Delivered', 'UPI', 'Bangalore'),
(63, 23, '2025-11-16', 'Cancelled', 'Credit Card', 'Coimbatore'),
(64, 24, '2025-11-21', 'Delivered', 'Debit Card', 'Hyderabad'),
(65, 25, '2025-11-26', 'Pending', 'Net Banking', 'Madurai'),
(66, 26, '2025-12-01', 'Delivered', 'UPI', 'Salem'),
(67, 27, '2025-12-06', 'Shipped', 'Cash', 'Trichy'),
(68, 28, '2025-12-11', 'Delivered', 'Credit Card', 'Chennai'),
(69, 29, '2025-12-16', 'Delivered', 'UPI', 'Bangalore'),
(70, 30, '2025-12-21', 'Cancelled', 'Debit Card', 'Coimbatore');
SELECT COUNT(*) AS total_orders
FROM orders;

INSERT INTO order_items
(order_item_id, order_id, product_id, quantity, unit_price, discount)
VALUES
(1,1,1,1,55000,5),
(2,1,3,2,1500,0),
(3,2,2,1,25000,10),
(4,3,5,2,2000,5),
(5,4,10,1,3500,0),
(6,5,11,3,800,10),
(7,6,12,1,2000,5),
(8,7,15,1,4500,0),
(9,8,4,1,12000,10),
(10,9,8,2,18000,5),
(11,10,6,2,800,0),
(12,11,13,1,1200,5),
(13,12,7,1,15000,10),
(14,13,20,1,5000,0),
(15,14,16,2,5000,5),
(16,15,21,1,1800,0),
(17,16,22,2,700,10),
(18,17,23,1,2200,5),
(19,18,25,3,500,0),
(20,19,26,2,250,5),
(21,20,27,1,350,10),
(22,21,28,2,450,0),
(23,22,29,1,600,5),
(24,23,30,1,1800,10),
(25,24,31,1,3500,5),
(26,25,32,2,1200,0),
(27,26,33,1,2500,10),
(28,27,34,1,1500,5),
(29,28,35,2,2800,0),
(30,29,36,1,1200,5),
(31,30,37,2,700,10),
(32,31,38,1,1800,0),
(33,32,39,1,900,5),
(34,33,40,2,1500,10),
(35,34,41,1,7500,0),
(36,35,42,1,5500,5),
(37,36,43,2,4000,10),
(38,37,44,3,500,0),
(39,38,45,2,650,5),
(40,39,46,1,900,10),
(41,40,47,1,2500,0),
(42,41,48,2,1000,5),
(43,42,49,1,1500,10),
(44,43,50,1,2200,0),
(45,44,1,1,55000,10),
(46,45,2,2,25000,5),
(47,46,3,3,1500,0),
(48,47,4,1,12000,5),
(49,48,5,2,2000,10),
(50,49,6,1,800,0),
(51,50,7,1,15000,5),
(52,51,8,2,18000,10),
(53,52,9,2,1200,0),
(54,53,10,1,3500,5),
(55,54,11,2,800,10),
(56,55,12,1,2000,0),
(57,56,13,2,1200,5),
(58,57,14,1,3500,10),
(59,58,15,2,4500,0),
(60,59,16,1,5000,5),
(61,60,17,3,900,10),
(62,61,18,1,2500,0),
(63,62,19,2,3000,5),
(64,63,20,1,5000,10),
(65,64,21,2,1800,0),
(66,65,22,1,700,5),
(67,66,23,1,2200,10),
(68,67,24,2,600,0),
(69,68,25,2,500,5),
(70,69,26,3,250,10),
(71,70,27,1,350,0),
(72,1,28,2,450,5),
(73,2,29,1,600,10),
(74,3,30,1,1800,0),
(75,4,31,2,3500,5),
(76,5,32,1,1200,10),
(77,6,33,2,2500,0),
(78,7,34,1,1500,5),
(79,8,35,1,2800,10),
(80,9,36,2,1200,0);

SELECT COUNT(*) AS total_order_items
FROM order_items;

#----------------------Customer Analysis-----------------------------------------------
#1	Display all customer records.
select * from customers;

#2	Display only customer name and city.
select customer_name,city from customers;

#Find customers who belong to Chennai.
select * from customers where city='Chennai';

#Find customers who registered after January 2025.
select * from customers
where registration_date > '2025-01-01';

#Display customers from Chennai or Bangalore.
select * from customers where city in ("Chennai","Bangalore");

#Find customers whose names start with 'A'.
select customer_name from customers where customer_name like "A%";

#Display customers in ascending order of registration date.
select * from customers
order by registration_date;

#Find the total number of customers.
select count(customer_id) from customers;

#Find the number of unique cities.
select count(distinct city) as no_of_cities 
from customers;

#Display the first 5 customers.
select * from customers
limit 5;

#----------------------------------Product Analysis-------------------------------------------------
#Display all products.
select * from products;

#Find products with a price greater than ₹5,000.
select * from products where price > 5000;

#Find products belonging to the Electronics category.
select * from products where category='Electronics';

#Find products with prices between ₹1,000 and ₹5,000.
select product_name,price from products where price between 1000 and 5000;

#Display products in descending order of price.
select * from products order by price desc;

#Find the cheapest product.
select * from products 
where price = (select min(price) from products);

#Calculate the average product price.
select avg(price) as Average from products;

#Find the total number of products.
select count(*) from products;

#--------------------------------------Order Analysis--------------------------------
#Display all orders.
select * from orders;

#Find all delivered orders.
select * from orders where status='Delivered';

#Find orders placed during 2025.
SELECT *
FROM orders
WHERE YEAR(order_date) = 2025;

#Count the total number of orders.
select count(*) from orders;

#Find the number of orders for each status.
select status , count(order_id) as total
from orders
group by status;

#Find the latest order.
select * from orders
order by order_date desc
limit 1;

#Find the earliest order.
select * from orders
order by order_date 
limit 1;

#Find the number of orders shipped to Chennai.
SELECT COUNT(order_id) AS total
FROM orders
WHERE shipping_city = 'Chennai';

#--------Stage 2 - Aggregate Function -----------------------
#1. Find the total number of customers.
select count(*) from customers;

#2. Find the number of customers in each city.
select city,count(customer_id) as total from customers

#3. Find the earliest customer registration date.
select min(registration_date) from customers;
group by city;

#9. Find the average stock quantity by category.
select * from products;
select category , avg(stock_quantity) as average from products
group by category;

#8. Calculate the total available stock.
select sum(stock_quantity) from products;

#10. Find the total number of orders.
select count(*) from orders;

#11. Count the number of orders for each payment method.
select * from orders;
select payment_method,count(order_id) as total from orders
group by payment_method;

#12. Find the earliest and latest order dates.
select min(order_date) as earliest_order, max(order_date) as latest_order from orders;

#13. Calculate the total quantity of products sold.
select * from order_items;
select sum(quantity) from order_items;

#Calculate total sales amount before discount
select sum(quantity*unit_price) as total_sales from order_items;

#Calculate total revenue after discount
SELECT
    SUM(quantity * unit_price * (1 - discount / 100))
    AS total_revenue
FROM order_items;

#-----------------Stage 3 – GROUP BY and HAVING----------------------
#1. Find the total number of customers in each city.
select * from customers;
select city,count(customer_id) as total from customers group by city;

#2. Find cities having more than 5 customers.
select * from customers;
select city,count(customer_id) as total from customers
group by city
having count(customer_id)>5;

#3. Find the number of customers registered in each year.
select year(registration_date) as registration_year,
count(customer_id) as total
from customers
group by year(registration_date)
order by registration_year;

#4. Find the average product price in each category.
select * from products;
select category,avg(price) as average_price from products
group by category;

#5. Find categories having an average price greater than ₹2,000.
select category, avg(price) as average_price from products
group by category
having avg(price)>2000;

#6. Find the total stock available in each category.
select category,sum(stock_quantity) as total_stock from products
group by category;

#7. Find brands having more than 2 products.
select brand,count(product_id) as total
from products
group by brand
having count(product_id)>2;

#8. Find the number of orders in each status.
select * from orders;
select status,count(order_id) as total_orders from orders
group by status;

#9. Find payment methods used in more than 10 orders.
select payment_method,count(order_id) as total
from orders
group by payment_method
having count(order_id)>10;

#12. Find the total quantity sold for each product.
select * from order_items;
SELECT
    product_id,
    SUM(quantity) AS total_quantity_sold
FROM order_items
GROUP BY product_id
ORDER BY total_quantity_sold DESC;

#13. Find products with total quantity sold greater than 3.
select product_id,sum(quantity) as total_quantity from order_items
group by product_id
having sum(quantity)>3;

#------------------------------Stage 4: JOIN practice questions--------------------------
#1. Display customer names along with their order IDs.
select c.customer_name,o.order_id 
from customers c
inner join orders o
on c.customer_id=o.customer_id;

#Display order ID, customer name, and order date.
select o.order_id,c.customer_name,o.order_date
from customers c
inner join orders o
on c.customer_id=o.customer_id;

#Display product names along with their order IDs.
select p.product_name,ord.order_id
from products p
inner join order_items ord
on p.product_id=ord.product_id;

#6. Display all customers, including customers who have not placed any orders.
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id;
    
#Find customers who have not placed any orders.
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
where  o.order_id is null;

#Display all products, including products that have never been ordered.
select p.product_id,p.product_name,ord.order_id
from products p 
left join order_items ord
on p.product_id=ord.product_id;

#Find products that have never been ordered.
SELECT
    p.product_id,
    p.product_name
FROM products p
LEFT JOIN order_items oi
    ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;

#Display all orders along with customer names, including unmatched customers if any exist.
SELECT
    o.order_id,
    o.customer_id,
    c.customer_name,
    o.order_date
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id;
    
#Display customer name, order ID, product name, and total quantity.
select c.customer_name,o.order_id,p.product_name,oi.quantity
from customers c
inner join orders o
on c.customer_id=o.customer_id
inner join order_items oi 
on o.order_id=oi.order_id
inner join products p
on oi.product_id=p.product_id;

#Calculate the total amount spent by each customer.
select c.customer_id,c.customer_name,
sum(quantity*unit_price *(1-discount/100)) as total_spending
from customers c
inner join orders o
on c.customer_id=o.customer_id
inner join order_items oi
on o.order_id=oi.order_id
group by c.customer_id,c.customer_name
order by total_spending desc;

#Q13. Find the total revenue generated by each product.
select p.product_id,p.product_name,
sum(quantity*unit_price*(1-oi.discount/100)) as total_revenue
from products p
inner join order_items oi
on p.product_id=oi.product_id
group by p.product_id,p.product_name
order by total_revenue desc;

#Find the top 5 customers based on their total spending.
SELECT
    c.customer_id,
    c.customer_name,
    round(SUM(oi.quantity * oi.unit_price *
        (1 - oi.discount / 100)),2)AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
LIMIT 5;

#16. Find the number of orders placed by each customer.
select c.customer_id,c.customer_name,
count(o.order_id) as total_orders
from customers c
inner join orders o
on c.customer_id=o.customer_id
group by c.customer_id,c.customer_name
order by total_orders desc;

#Find customers who placed more than 2 orders.
select c.customer_id,c.customer_name, count(o.order_id) as total_order
from customers c
inner join orders o
on c.customer_id=o.customer_id
group by c.customer_id,c.customer_name
having count(o.order_id)>2;

#Find the total quantity sold for each product category.
select p.category,sum(oi.quantity) as total_quantity
from products p 
inner join order_items oi
on p.product_id=oi.product_id
group by p.category
order by total_quantity desc;

#Find product categories generating revenue greater than ₹20,000.
select p.category,
round(sum(quantity*unit_price*(1-oi.discount/100)),2) as total_revenue
from products p
inner join order_items oi
on p.product_id=oi.product_id
group by p.category
having total_revenue>20000;

#Find the customer who purchased the highest number of products by quantity.
select c.customer_id,c.customer_name,sum(oi.quantity) as total_quantity
from customers c
inner join orders o
on c.customer_id=o.customer_id
inner join order_items oi
on o.order_id=oi.order_id
group by c.customer_id,c.customer_name
order by total_quantity desc
limit 1;

#--------------------------Stage 5 – Subqueries--------------------------
#1. Find products whose price is greater than the average product price.
select * from products 
where price>(select avg(price) from products);

#2. Find the most expensive product using a subquery.
select * from products where 
price=(select max(price) from products);

#3. Find the cheapest product using a subquery.
select * from products 
where price=(select min(price) from products);

#5. Find customers who registered after the earliest registration date.
select * from customers;
select * from customers
where registration_date>(select min(registration_date) from customers);

#Q6. Find customers who have placed at least one order using IN.
SELECT *
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
);

#Find products that have been ordered using IN.
select * from products where product_id in(select product_id from order_items);

#Find products that have never been ordered using NOT IN.
select * from products where product_id not in (select product_id from order_items);

#Find customers who placed orders using UPI.
SELECT *
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    WHERE payment_method = 'UPI'
);

#Find orders that contain products from the Electronics category.
SELECT *
FROM orders
WHERE order_id IN (
    SELECT oi.order_id
    FROM order_items oi
    INNER JOIN products p
        ON oi.product_id = p.product_id
    WHERE p.category = 'Electronics'
);

#----------------------------CTE Practice – E-Commerce SQL Project----------------
#1. Find the total number of orders placed by each customer.
with total as (
	select customer_id,count(order_id) as total_orders
    from orders
    group by customer_id
)
select c.customer_id,c.customer_name,t.total_orders
from customers c
inner join total t
on c.customer_id=t.customer_id
order by t.total_orders  desc;

#Q2. Find customers who placed more than 2 orders.
with cust as(
	select customer_id,count(order_id)as total_order
    from orders
    group by customer_id
)
select c.customer_id,c.customer_name,cu.total_order
from customers c
inner join cust cu
on c.customer_id=cu.customer_id
where cu.total_order>2;

#Q3. Find the total quantity sold for each product.
with product_quantity as(
	select product_id,sum(quantity)as total
    from order_items
    group by product_id
)
select p.product_id,p.product_name,pq.total
from products p
inner join product_quantity pq
on p.product_id=pq.product_id
order by pq.total desc;

#Q4. Find the total revenue generated by each product.
with total_rev as(
	select product_id,
    round(sum(quantity*unit_price*(1-discount/100)),2) as total_revenue
    from order_items
    group by product_id
)
select p.product_id,p.product_name, tv.total_revenue
from products p
inner join total_rev tv
on p.product_id=tv.product_id
order by tv.total_revenue desc;

#Q5. Find the total revenue generated by each product category.
with product_category as(
	select p.category,
	round(sum(quantity*unit_price*(1-discount/100)),2) as total_revenue
    from products p
    inner join order_items oi
    on p.product_id=oi.product_id
    group by p.category
)
select category,total_revenue
from product_category
order by total_revenue desc;

#Q6. Find the top 5 customers based on total spending.
with customer_spending as(
	select o.customer_id,
    round(sum(oi.quantity*oi.unit_price*(1-oi.discount/100)),2) as total_spending
    from orders o
    inner join order_items oi
    on o.order_id=oi.order_id
    group by o.customer_id
)
select c.customer_id,c.customer_name,cs.total_spending
from customers c
inner join customer_spending cs
on c.customer_id=cs.customer_id
order by cs.total_spending desc
limit 5;

#Q7. Find products whose total revenue is greater than ₹10,000.
with product_revenue as
(
	select product_id,
	round(sum(quantity*unit_price*(1-discount/100)),2) as total_spending
    from order_items
    group by product_id
)
select p.product_id,p.product_name,pv.total_spending
from products p
inner join product_revenue pv
on p.product_id=pv.product_id
where pv.total_spending>10000
order by pv.total_spending desc;

#Q9. Find the top 5 products based on quantity sold.
with top_5 as(
	select product_id,
    sum(quantity) as total_quantity
    from order_items 
    group by product_id
)
select p.product_id,p.product_name,t.total_quantity
from products p
inner join top_5 t
on p.product_id=t.product_id
order by t.total_quantity desc
limit 5;

#Q10. Find categories generating revenue greater than ₹20,000.
with category_revenue as(
	select p.category,
	round(sum(quantity*unit_price*(1-discount/100)),2) as total_spending
    from products p 
    inner join order_items oi
    on p.product_id=oi.product_id
    group by p.category
)
select category, total_spending
from category_revenue
where total_spending>20000
order by total_spending desc;


#--------------------------------------Window Functions-------------------------------------
#Q1. Display all products with a row number based on price in descending order.
SELECT
    product_id,
    product_name,
    category,
    price,
    ROW_NUMBER() OVER (
        ORDER BY price DESC
    ) AS row_num
FROM products;


#Next: Q2 – Rank all products based on price in descending order using RANK().
select product_id,product_name,category,
rank() over(order by price desc) as rank_no
from products;

#Rank all products based on price in descending order without skipping rank numbers.
select product_id,product_name,category,
dense_rank() over(order by price desc) as dense
from products;

#Q4. Find the second-highest product price using DENSE_RANK().
with product_ranking as(
	select product_id,product_name,category,
    dense_rank() over(order by price desc) as prod
    from products
)
select * from product_ranking
where prod=2;


#--------------------------------------E-Commerce SQL – Business Analysis Questions-------------------
#Sales Performance Analysis
#1. Find the total revenue generated by the business.
select round(sum(quantity*unit_price*(1-discount/100)),2) as total_revenue from order_items;

#2. Find the total revenue generated each month.
SELECT
    YEAR(o.order_date) AS order_year,
    MONTH(o.order_date) AS order_month,
    ROUND(
        SUM(oi.quantity * oi.unit_price * (1 - oi.discount / 100)),
        2
    ) AS monthly_revenue
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    YEAR(o.order_date),
    MONTH(o.order_date)
ORDER BY
    order_year,
    order_month;
    
#Q3. Find the total revenue generated each quarter.
SELECT
    YEAR(o.order_date) AS order_year,
    QUARTER(o.order_date) AS order_quarter,
    ROUND(
        SUM(oi.quantity * oi.unit_price * (1 - oi.discount / 100)),
        2
    ) AS quarterly_revenue
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    YEAR(o.order_date),
    QUARTER(o.order_date)
ORDER BY
    order_year,
    order_quarter;

#4. Find the average order value (AOV).
SELECT
    ROUND(
        SUM(oi.quantity * oi.unit_price *
        (1 - oi.discount / 100))
        / COUNT(DISTINCT o.order_id), 2
    ) AS average_order_value
FROM orders o
INNER JOIN order_items oi
ON o.order_id = oi.order_id;

#5. Find the total number of orders placed each month.
select month(o.order_date),count(distinct o.order_id) as total_no_of_orders
from orders o
group by month(o.order_date);

#6. Find the month with the highest revenue.
select month(o.order_date),     YEAR(o.order_date) AS order_year,
 ROUND(
        SUM(oi.quantity * oi.unit_price * (1 - oi.discount / 100)),
        2
    ) as total_revenue
from orders o
inner join order_items oi
on o.order_id=oi.order_id
group by month(o.order_date),YEAR(o.order_date) 
order by total_revenue desc
limit 1;

#Q7. Calculate the percentage contribution of each month to total revenue.
WITH monthly_sales AS (
    SELECT
        YEAR(o.order_date) AS order_year,
        MONTH(o.order_date) AS order_month,
        SUM(oi.quantity * oi.unit_price * (1 - oi.discount / 100)) AS monthly_revenue
    FROM orders o
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY YEAR(o.order_date), MONTH(o.order_date)
)
SELECT
    order_year,
    order_month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(
        monthly_revenue * 100 / SUM(monthly_revenue) OVER (),
        2
    ) AS percentage_contribution
FROM monthly_sales
ORDER BY order_year, order_month;

#8. Find the top 5 customers based on total spending.
select c.customer_id,c.customer_name,
 ROUND(
        SUM(
            oi.quantity * oi.unit_price *
            (1 - oi.discount / 100)
        ), 2
    ) AS total_spending
from customers c
inner join orders o
on c.customer_id=o.customer_id
inner join order_items oi
on o.order_id=oi.order_id
group by c.customer_id,c.customer_name
order by total_spending desc
limit 5;

#Q9. Find customers who have never placed an order.
SELECT
    c.customer_id,
    c.customer_name
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

#12. Find the customer who placed the highest number of orders.
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_orders DESC
LIMIT 1;

#15. Find the top 5 best-selling products based on quantity sold.
SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 5;

#16. Find the top 5 products based on revenue.
SELECT
    p.product_id,
    p.product_name,
    ROUND(
        SUM(
            oi.quantity * oi.unit_price *
            (1 - oi.discount / 100)
        ), 2
    ) AS total_revenue
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY total_revenue DESC
LIMIT 5;

