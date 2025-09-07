USE sales;

CREATE TABLE Customers (
  customer_id INT PRIMARY KEY,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  email VARCHAR(100),
  phone VARCHAR(20),
  address TEXT,
  city VARCHAR(50),
  state VARCHAR(50),
  postal_code VARCHAR(10)
);

CREATE TABLE Categories (
  category_id INT PRIMARY KEY,
  category_name VARCHAR(50)
);

CREATE TABLE Products (
  product_id INT PRIMARY KEY,
  name VARCHAR(100),
  description TEXT,
  price DECIMAL(10,2),
  stock_quantity INT,
  category_id INT,
  FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  status VARCHAR(20),
  total_amount DECIMAL(10,2),
  FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
  order_item_id INT PRIMARY KEY,
  order_id INT,
  product_id INT,
  quantity INT,
  unit_price DECIMAL(10,2),
  FOREIGN KEY (order_id) REFERENCES Orders(order_id),
  FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

CREATE TABLE Payments (
  payment_id INT PRIMARY KEY,
  order_id INT,
  payment_date DATE,
  payment_method VARCHAR(20),
  amount DECIMAL(10,2),
  FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Categories VALUES (1, 'Electronics'), (2, 'Books');
INSERT INTO Products VALUES
(101, 'Laptop', 'Gaming Laptop', 75000.00, 10, 1),
(102, 'Book', 'SQL for Beginners', 500.00, 100, 2),
(103, 'Mobile', 'Iphone', 50000.00, 20, 1),
(104, 'Video Game', 'XBox', 20000.00, 25, 1),
(105, 'Book', 'Rich Dad', 150.00, 100.00, 2),
(106, 'Book', 'The Power Of Habit', 300.00, 12, 2);

SELECT*FROM Products;

INSERT INTO Customers VALUES
(1, 'Suyog', 'Deshumukh', 'suyog@gmail.com', '1234567890', '123 Main St', 'Mumbai', 'MH', '401009'),
(2, 'Ganesh', 'Muley', 'Ganu@gmail.com', '2825362252', '456 Warje St', 'Pune', 'MH', '402542'),
(3, 'Pradip', 'MUley', 'pradip@gmail.com', '5453259761', '789 Pune St', 'Warje', 'MH', 451202);

INSERT INTO Orders VALUES
(201, 1, '2025-08-18', 'Shipped', 75500.00),
(202, 2, '2025-08-17', 'Deliverd', 50000.00),
(203, 3, '2025-08-19', 'Confirmed', 25000.00);

INSERT INTO Order_Items VALUES
(301, 201, 101, 1, 75000.00),
(302, 202, 102, 1, 50000.00),
(303, 202, 103, 1, 25000.00);
UPDATE Order_Items SET unit_price = 75500.00
WHERE order_item_id = 301;

SELECT*FROM Order_Items;

INSERT INTO Payments VALUES
(401, 201, '2025-08-18', 'credit_card', 75500.00),
(402, 202, '2025-08-17', 'UPI', 50000.00),
(403, 203, '2025-08-19', 'COD' , 25000.00);

SELECT o.order_id, o.order_date, c.first_name, c.last_name, o.total_amount
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id;

SELECT p.name, SUM(oi.quantity) AS total_sold
FROM Order_Items oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.name;

CREATE VIEW Sales_Report AS
SELECT o.order_id, o.order_date, c.first_name, c.last_name,
       p.name AS product, oi.quantity, oi.unit_price, (oi.quantity * oi.unit_price) AS line_total
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id;

SELECT*FROM Sales_Report;