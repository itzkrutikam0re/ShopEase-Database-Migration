SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS Order_Items;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Categories;
DROP TABLE IF EXISTS Shipping_Addresses;
DROP TABLE IF EXISTS Customers;

SET FOREIGN_KEY_CHECKS = 1;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    shipping_address VARCHAR(200),

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
) ENGINE=InnoDB;

CREATE TABLE Order_Items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
) ENGINE=InnoDB;
INSERT INTO Customers VALUES
(1, 'Rahul', 'rahul@gmail.com'),
(2, 'Priya', 'priya@gmail.com'),
(3, 'Amit', 'amit@gmail.com');

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics'),
(102, 'T-Shirt', 'Clothing'),
(103, 'Mobile', 'Electronics'),
(104, 'Shoes', 'Footwear');

INSERT INTO Orders VALUES
(501, 1, 'Mumbai'),
(502, 2, 'Pune'),
(503, 3, 'Nashik');

INSERT INTO Order_Items VALUES
(1, 501, 101, 1),
(2, 502, 102, 2),
(3, 503, 104, 1);
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL
) ENGINE=InnoDB;
INSERT INTO Categories (category_name)
SELECT DISTINCT category
FROM Products;
ALTER TABLE Products
ADD COLUMN category_id INT;

UPDATE Products p
JOIN Categories c
ON p.category = c.category_name
SET p.category_id = c.category_id;

ALTER TABLE Products
MODIFY category_id INT NOT NULL;

ALTER TABLE Products
ADD CONSTRAINT fk_product_category
FOREIGN KEY (category_id)
REFERENCES Categories(category_id);

ALTER TABLE Products
DROP COLUMN category;
CREATE TABLE Shipping_Addresses (
    address_id INT AUTO_INCREMENT PRIMARY KEY,
    address VARCHAR(200) UNIQUE NOT NULL
) ENGINE=InnoDB;
INSERT INTO Shipping_Addresses (address)
SELECT DISTINCT shipping_address
FROM Orders;
ALTER TABLE Orders
ADD COLUMN address_id INT;

UPDATE Orders o
JOIN Shipping_Addresses s
ON o.shipping_address = s.address
SET o.address_id = s.address_id;

ALTER TABLE Orders
MODIFY address_id INT NOT NULL;

ALTER TABLE Orders
ADD CONSTRAINT fk_order_address
FOREIGN KEY (address_id)
REFERENCES Shipping_Addresses(address_id);

ALTER TABLE Orders
DROP COLUMN shipping_address;
SELECT * FROM Customers;

SELECT * FROM Categories;

SELECT * FROM Products;

SELECT * FROM Shipping_Addresses;

SELECT * FROM Orders;

SELECT * FROM Order_Items;
SELECT
    p.product_id,
    p.product_name,
    c.category_name
FROM Products p
JOIN Categories c
ON p.category_id = c.category_id;
SELECT
    o.order_id,
    c.name AS customer_name,
    s.address AS shipping_address
FROM Orders o
JOIN Customers c
ON o.customer_id = c.customer_id
JOIN Shipping_Addresses s
ON o.address_id = s.address_id;
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
AND REFERENCED_TABLE_NAME IS NOT NULL;
-- ROLLBACK: RESTORE ORIGINAL DATABASE STRUCTURE

ALTER TABLE Products
ADD COLUMN category VARCHAR(50);

UPDATE Products p
JOIN Categories c
ON p.category_id = c.category_id
SET p.category = c.category_name;

ALTER TABLE Products
DROP FOREIGN KEY fk_product_category;

ALTER TABLE Products
DROP COLUMN category_id;


ALTER TABLE Orders
ADD COLUMN shipping_address VARCHAR(200);

UPDATE Orders o
JOIN Shipping_Addresses s
ON o.address_id = s.address_id
SET o.shipping_address = s.address;

ALTER TABLE Orders
DROP FOREIGN KEY fk_order_address;

ALTER TABLE Orders
DROP COLUMN address_id;


DROP TABLE Shipping_Addresses;
DROP TABLE Categories;

-- ROLLBACK COMPLETED
