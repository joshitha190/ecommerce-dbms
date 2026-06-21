create database ecommerce_db;
use ecommerce_db;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);
INSERT INTO Customers VALUES
(1,'Arjun','arjun@gmail.com','Mumbai'),
(2,'Meera','meera@gmail.com','Delhi'),
(3,'Ravi','ravi@gmail.com','Chennai'),
(4,'Anita','anita@gmail.com','Pune'),
(5,'Kiran','kiran@gmail.com','Hyderabad');

CREATE TABLE Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);
INSERT INTO Categories VALUES
(1,'Electronics'),
(2,'Fashion'),
(3,'Books'),
(4,'Home Appliances');

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price INT,
    stock_quantity INT,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);
INSERT INTO Products VALUES
(1,'Mobile',15000,10,1),
(2,'Laptop',55000,5,1),
(3,'T-Shirt',500,20,2),
(4,'Novel',300,15,3),
(5,'Microwave',8000,7,4),
(6,'Headphones',2000,25,1);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
INSERT INTO Orders VALUES
(1,1,'2026-06-10'),
(2,2,'2026-06-11'),
(3,3,'2026-06-12'),
(4,4,'2026-06-13'),
(5,5,'2026-06-14');

CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
INSERT INTO Order_Items VALUES
(1,1,1,1,15000),
(2,1,3,2,500),
(3,2,2,1,55000),
(4,3,4,3,300),
(5,4,5,1,8000),
(6,5,6,2,2000);
select * from  Order_Items;
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    amount INT,
    payment_method VARCHAR(50),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);
INSERT INTO Payments VALUES
(1,1,16000,'UPI'),
(2,2,55000,'Card'),
(3,3,900,'Cash'),
(4,4,8000,'UPI'),
(5,5,4000,'Card');
select * from Payments;
CREATE TABLE Cart (
    cart_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
INSERT INTO Cart VALUES
(1,1,2,1),
(2,2,3,2),
(3,3,1,1),
(4,4,6,1);
select * from Cart;
CREATE TABLE Shipping (
    shipping_id INT PRIMARY KEY,
    order_id INT,
    address VARCHAR(200),
    status VARCHAR(50),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);
INSERT INTO Shipping VALUES
(1,1,'Mumbai Address','Delivered'),
(2,2,'Delhi Address','Shipped'),
(3,3,'Chennai Address','Processing'),
(4,4,'Pune Address','Delivered'),
(5,5,'Hyderabad Address','Shipped');
select * from Shipping;
CREATE TABLE Suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(100),
    phone VARCHAR(15)
);
INSERT INTO Suppliers VALUES
(1,'ABC Traders','9876543210'),
(2,'XYZ Suppliers','9123456780'),
(3,'Tech Mart','9988776655');
select * from Suppliers;
CREATE TABLE Inventory (
    inventory_id INT PRIMARY KEY,
    product_id INT,
    supplier_id INT,
    quantity_added INT,
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
);
INSERT INTO Inventory VALUES
(1,1,1,50),
(2,2,3,30),
(3,3,2,100),
(4,4,1,40),
(5,5,3,20);
select * from Inventory;
CREATE TABLE Reviews (
    review_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    rating INT,
    comment VARCHAR(200),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
INSERT INTO Reviews VALUES
(1,1,1,5,'Excellent product'),
(2,2,2,4,'Good laptop'),
(3,3,4,5,'Nice book'),
(4,4,3,3,'Average quality');
select * from Reviews;
CREATE TABLE Wishlist (
    wishlist_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
INSERT INTO Wishlist VALUES
(1,1,2),
(2,2,1),
(3,3,6),
(4,5,5);
select * from Wishlist;

-- 1.Display all customers
select*from Customers;
-- 2.Display all categories
select*from Categories;
-- 3.Display all products
select * from Products;
-- 4.Display products sorted by price (low to high)
select * from Products order by price asc;
-- 5. Display unique cities of customers
select distinct city from Customers;
-- 6. Find products whose name contains 'a'
select * from Products where product_name like "%a%";
-- 7.Show products in category 1 or 2.
select * from products where category_id in(1,2);
-- 8. Find products between price between 500 and 20000.
select * from Products where price between 500 and 20000;
-- 9.Show filtered customers from mumbai AND id>0
select * from Customers where city="Mumbai" and customer_id > 0;
-- 10.Show products cheaper than 1000 OR expensive than 50000.
select * from Products where price < 1000 or price > 50000;
-- 11.Display the total number of customers.
select count(*) as total_customers
from Customers;
-- 12.Count the total number of products
select count(*) as total_products
from Products;
-- 13.Display the average product price.
select avg(price) as avg_price from Products ;
-- 14.Find the highest product price
select max(price) as max_price from Products;
-- 15.Find the lowest product price
select min(price) as lowest_price from Products;
-- 16.Display the first 3 products (LIMIT)
select * from Products limit 3;
-- 17. Skip the first 2 products and display the next 3 products.
select * from Products limit 3 offset 2;
-- 18.Count the number of products in each category
select category_id,count(*) as total_products from Products  group by category_id;
-- 19.Count the number of orders placed by each customer
select customer_id,count(*) as total_orders from Orders group by customer_id;
-- 20.Calculate the total payment amount made through each payment method
select payment_method,sum(amount) as total_amount from Payments group by payment_method ;
-- 21. Display customers who have placed at least one order.
select customer_id , count(*) as total_orders from Orders group by customer_id having count(*) >=1;
-- 22.Display payment methods whose total payment amount is greater than 5000
select payment_method, sum(amount) as total_amount from Payments group by payment_method having sum(amount)>5000;
-- 23.Display customer names along with their order IDs
select c.name,o.order_id from Customers c inner join Orders o on c.customer_id = o.customer_id;
-- 24.Display all products along with their category names.left join
select p.product_name, c.category_name from Products p left join Categories c on p.category_id=c.category_id;
-- 25.Display all payments along with their order IDs.right join
select o.order_id, p.amount, p.payment_method from Orders o right join Payments p on o.order_id = p.order_id;
-- 26.Display every product with every category.cross join
select p.product_name, c.category_name from Products p cross join Categories c;
-- 27.Display customer name, order ID, payment amount, and payment method.multiple inner join
select c.name,
       o.order_id,
       p.amount,
       p.payment_method
from Customers c
inner join Orders o
on c.customer_id = o.customer_id
inner join Payments p
on o.order_id = p.order_id;
-- 28.Display the names of customers who have placed an order.Subquery (IN)
select name from Customers where customer_id in (
    select customer_id
    from Orders
);
-- 29.Display the product(s) with the highest price.Subquery (MAX)
select product_name, price from Products where price = (
    select MAX(price)
    from Products
);
-- 30.Create an index on the product name column.Index
create index idx_product_name on Products(product_name);
-- 31.Rank products based on price (highest to lowest).Window Function
select product_name,price,rank() over (order by price DESC) as price_rank from Products;
-- 32.Create a stored procedure to display all products.Stored Procedure
DELIMITER //
create PROCEDURE ShowProducts()
BEGIN
    select * from Products;
END //
DELIMITER ;
call ShowProducts();
-- 33.Create a trigger to prevent inserting a product with a negative price.Trigger

DROP TRIGGER IF EXISTS check_price;
DELIMITER $$

CREATE TRIGGER check_price
BEFORE INSERT ON Products
FOR EACH ROW
BEGIN
    IF NEW.price <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Price must be greater than 0';
    END IF;
END$$

DELIMITER ;
insert into Products
(product_id, product_name, price, stock_quantity, category_id)
values
(101, 'Test Product', 500, 20, 1);

-- 34. Display the indexes created on the Products table.

SHOW INDEX FROM Products;

-- 35.Display all products along with their price ranking from highest to lowest using a window function.
select
    product_id,
    product_name,
    price,
    RANK() OVER (order by price DESC) as price_rank
from Products;



















