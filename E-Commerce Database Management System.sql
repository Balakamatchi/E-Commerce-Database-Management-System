CREATE DATABASE IF NOT EXISTS E_Commerce_Database_Management_System;
USE E_Commerce_Database_Management_System;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    city VARCHAR(50),
    state VARCHAR(50),
    pincode VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255)
);
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    category_id INT NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    brand VARCHAR(100),
    price DECIMAL(10,2) NOT NULL CHECK(price > 0),
    stock_quantity INT NOT NULL DEFAULT 0,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (category_id)
    REFERENCES Categories(category_id)
);
CREATE TABLE Suppliers (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255),
    city VARCHAR(50),
    state VARCHAR(50)
);
CREATE TABLE Product_Supplier (
    ps_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    supplier_id INT NOT NULL,
    supply_price DECIMAL(10,2) NOT NULL,
    supply_date DATE NOT NULL,

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id),

    FOREIGN KEY (supplier_id)
    REFERENCES Suppliers(supplier_id)
);
CREATE TABLE Cart (
    cart_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    created_date DATE DEFAULT (CURRENT_DATE),
    status VARCHAR(20) DEFAULT 'Active',

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);
CREATE TABLE Cart_Items (
    cart_item_id INT PRIMARY KEY AUTO_INCREMENT,
    cart_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK(quantity > 0),
    price DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (cart_id)
    REFERENCES Cart(cart_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12,2) NOT NULL,
    order_status VARCHAR(30) DEFAULT 'Pending',

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);
CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK(quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(12,2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'Completed',

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id)
);
CREATE TABLE Shipping (
    shipping_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    shipping_address VARCHAR(255) NOT NULL,
    shipping_date DATE,
    delivery_date DATE,
    shipping_status VARCHAR(30) DEFAULT 'Processing',

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id)
);
CREATE TABLE Reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    rating INT CHECK(rating BETWEEN 1 AND 5),
    comments VARCHAR(500),
    review_date DATE DEFAULT (CURRENT_DATE),

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);
CREATE TABLE Wishlist (
    wishlist_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    added_date DATE DEFAULT (CURRENT_DATE),

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);
CREATE TABLE Discounts (
    discount_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    discount_percentage DECIMAL(5,2)
        CHECK(discount_percentage BETWEEN 0 AND 100),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);
CREATE TABLE Returns (
    return_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    return_date DATE NOT NULL,
    reason VARCHAR(255),
    return_status VARCHAR(30) DEFAULT 'Pending',

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);
SELECT DATABASE();
SHOW TABLES;




-- BASIC (1–15)
-- SELECT
-- 1. Write a query to display all records from the `Customers` table.
select * from customers;


-- DISTINCT
-- 2. Write a query to display all unique cities where customers live.
select distinct(city) from customers;


-- WHERE
-- 3. Write a query to find all products whose price is greater than ₹40,000.
select product_name, price from products where price > 40000;


-- ORDER BY
-- 4. Write a query to display all products ordered by price in descending order.
select product_name, price from products order by price desc;


-- LIMIT
-- 5. Write a query to display the first 5 products.
select * from products limit 5;


-- OFFSET
-- 6. Write a query to display 5 products after skipping the first 3 products.
select * from products limit 5 offset 3;


-- LIKE
-- 7. Write a query to retrieve customers whose first name starts with the letter 'A'.
select * from customers where first_name like "a%";


-- 8. Write a query to find products whose product name ends with 'Lamp'.
select * from products where product_name like "%Lamp";


-- BETWEEN
-- 9. Write a query to display products priced between ₹1,000 and ₹5,000.
select product_name, price from products where price between 1000 and 5000;


-- IN
-- 10. Write a query to retrieve customers who belong to Chennai, Coimbatore, or Madurai.
select * from customers where city in ("chennai", "coimbatore", "madurai");


-- AS
-- 11. Write a query to display the customer's full name using an alias.
select concat(first_name," ",last_name) as Full_Name from customers;


-- IS NULL
-- 12. Write a query to find all customers whose address is NULL.
select * from customers where address is null;


-- IS NOT NULL
-- 13. Write a query to display customers whose address is available.
select * from customers where address is not null;


-- IFNULL / COALESCE
-- 14. Write a query to display customers name and show 'Not Available' if the address is NULL.
select first_name, ifnull(address,"Not Available") as address from customers;


-- Aggregate Functions
-- 15. Write queries to:
-- Find the total number of products.
select count(product_id) as total_products from products;

-- Find the average product price.
select avg(price) as avg_price from products;

-- Find the highest product price.
select max(price) from products;

-- Find the lowest product price.
select min(price) from products;

-- Find the total stock quantity available.
select sum(stock_quantity) from products;

-- INTERMEDIATE (16–30)
-- GROUP BY
-- 16. Write a query to find the total number of products available in each brand.
select brand, count(product_id) as Total_Products from products group by brand; 


-- HAVING
-- 17. Write a query to find brands having more than 15 products.
select brand, count(product_id) as Total_Products from products group by brand having Total_Products>15;


-- INNER JOIN
-- 18. Write a query to display customer names along with their order details.
select c.customer_id, CONCAT(c.first_name,' ',c.last_name) as Customer_Name, o.order_id, o.order_date, o.total_amount, o.order_status
from Customers c
inner join Orders o on c.customer_id = o.customer_id;


-- LEFT JOIN
-- 19. Write a query to display all customers, including those who have not placed any orders.
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS Customer_Name, o.order_id, o.order_date, o.total_amount
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id;


-- RIGHT JOIN
-- 20. Write a query to display all orders along with customer details, including orders without matching customer records.
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS Customer_Name, o.order_id, o.order_date, o.total_amount
FROM Customers c
RIGHT JOIN Orders o ON c.customer_id = o.customer_id;


-- CROSS JOIN
-- 21. Write a query to display every possible combination of products and suppliers.
SELECT p.product_id, p.product_name, s.supplier_id, s.supplier_name
FROM Products p
CROSS JOIN Suppliers s;


-- SELF JOIN
-- 22. Write a query to find customers who belong to the same city using a self join.
SELECT c1.customer_id AS Customer1_ID, CONCAT(c1.first_name,' ',c1.last_name) AS Customer1, c2.customer_id AS Customer2_ID, CONCAT(c2.first_name,' ',c2.last_name) AS Customer2, c1.city
FROM Customers c1
JOIN Customers c2 ON c1.city = c2.city AND c1.customer_id < c2.customer_id;


-- UNION
-- 23. Write a query to display customer emails and supplier emails without duplicate values.
SELECT email FROM Customers
UNION
SELECT email FROM Suppliers;


-- UNION ALL
-- 24. Write a query to display customer emails and supplier emails including duplicate values.
SELECT email FROM Customers
UNION ALL
SELECT email FROM Suppliers;


-- Aggregate + GROUP BY
-- 25. Write a query to find the total sales amount made by each customer.
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS Customer_Name, SUM(o.total_amount) AS Total_Sales
FROM Customers c 
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;


-- ORDER BY + LIMIT
-- 26. Write a query to display the top 5 most expensive products.
SELECT * FROM Products ORDER BY price DESC LIMIT 5;


-- LIKE
-- 27. Write a query to retrieve products whose name contains the word 'Phone'.
SELECT * FROM Products WHERE product_name LIKE '%Phone%';


-- Multiple Conditions
-- 28. Write a query to display products whose stock quantity is less than 20 and price is greater than ₹1,000.
SELECT * FROM Products WHERE stock_quantity < 20 AND price > 1000;


-- Date Function
-- 29. Write a query to retrieve all orders placed in the current month.
SELECT * FROM Orders WHERE MONTH(order_date) = MONTH(CURDATE());


-- CASE Function
-- 30. Write a query to display product names along with their stock status as 'In Stock', 'Low Stock', or 'Out of Stock'.
SELECT product_name, stock_quantity,
    CASE
        WHEN stock_quantity = 0 THEN 'Out of Stock'
        WHEN stock_quantity <= 30 THEN 'Low Stock'
        ELSE 'In Stock'
    END AS Stock_Status
FROM Products;


-- ADVANCED (31–58)
-- Single-row Subquery
-- 31. Write a query to display the most expensive product.
SELECT * FROM Products
WHERE price =
(
    SELECT MAX(price) FROM Products
);


-- Multiple-row Subquery
-- 32. Write a query to retrieve customers who have placed at least one order.
SELECT * FROM Customers
WHERE customer_id IN
(
    SELECT customer_id FROM Orders
);


-- Scalar Subquery
-- 33. Write a query to find products priced above the average product price.
SELECT * FROM Products
WHERE price >
(
    SELECT AVG(price) FROM Products
);


-- Non-Correlated Subquery
-- 34. Write a query to retrieve products belonging to the 'Unisex Automotive' category.
SELECT * FROM Products
WHERE category_id =
(
    SELECT category_id FROM Categories
    WHERE category_name = 'Unisex Automotive'
);


-- Correlated Subquery
-- 35. Write a query to display customers who have placed more than one order.
SELECT * FROM Customers c
WHERE
(
    SELECT COUNT(*)
    FROM Orders o
    WHERE o.customer_id = c.customer_id
) > 1;


-- CREATE VIEW
-- 36. Write a query to create a view named `Customer_Order_Details` that displays customer and order information.
CREATE VIEW Customer_Order_Details AS
SELECT
    c.customer_id,
    CONCAT(c.first_name,' ',c.last_name) AS Customer_Name,
    o.order_id,
    o.order_date,
    o.total_amount
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id;

SELECT * FROM Customer_Order_Details;


-- REPLACE / ALTER VIEW
-- 37. Write a query to modify the `Customer_Order_Details` view by including the order status.
CREATE OR REPLACE VIEW Customer_Order_Details AS
SELECT
    c.customer_id,
    CONCAT(c.first_name,' ',c.last_name) AS Customer_Name,
    o.order_id,
    o.order_date,
    o.total_amount,
    o.order_status
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id;

SELECT * FROM Customer_Order_Details;


-- DROP VIEW
-- 38. Write a query to delete the `Customer_Order_Details` view.
DROP VIEW Customer_Order_Details;


-- Window Functions
-- 39. Write a query to rank products based on their creation date using the `RANK()` function and `DENSE_RANK()` function.
SELECT
    product_id,
    product_name,
    created_at,
    RANK() OVER (ORDER BY created_at asc) AS P_Rank,
    DENSE_RANK() OVER (ORDER BY created_at asc) AS P_Dense_Rank
FROM Products;


-- 40. Write a query to assign row numbers to all orders using the `ROW_NUMBER()` function.
SELECT
	ROW_NUMBER() OVER (ORDER BY order_date desc) AS Row_Num,
    order_id,
    customer_id,
    total_amount
FROM Orders;


-- 41. Write a query to display the previous order amount using the `LAG()` function and next order amount using the `LEAD()` function.
SELECT
    order_id,
    total_amount,
    LAG(total_amount) OVER (ORDER BY total_amount) AS Previous_Order_Amount,
    LEAD(total_amount) OVER (ORDER BY total_amount) AS Next_Order_Amount
FROM Orders;


-- 42. Write a query to display the total and average order amount for each order status using the SUM() and AVG() window functions.
SELECT
    order_id,
    total_amount,
    order_status,
    SUM(total_amount) OVER (PARTITION BY order_status) AS Total_Amount,
    Avg(total_amount) OVER (PARTITION BY order_status) AS Avg_Amount
FROM Orders;


-- User-defined Function
-- 43. Write a user-defined function to calculate the discounted price after applying a given discount percentage.
DELIMITER $$
CREATE FUNCTION CalculateDiscountedPrice(
    original_price DECIMAL(10,2),
    discount_percent DECIMAL(5,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN original_price - (original_price * discount_percent / 100);
END $$
DELIMITER ;

SELECT product_name,
       price,
       CalculateDiscountedPrice(price,10) AS Discounted_Price
FROM Products;


-- Stored Procedure (IN Parameter)
-- 44. Write a stored procedure that displays products for a given category.
DELIMITER $$
CREATE PROCEDURE GetProductsByCategory(IN cat_name VARCHAR(100))
BEGIN
    SELECT p.*
    FROM Products p
    JOIN Categories c ON p.category_id = c.category_id
    WHERE c.category_name = cat_name;
END $$
DELIMITER ;

call GetProductsByCategory("Unisex Automotive");


-- Stored Procedure (OUT Parameter)
-- 45. Write a stored procedure that returns the total number of customers.
DELIMITER $$
CREATE PROCEDURE GetCustomerCount(OUT totalCustomers INT)
BEGIN
    SELECT COUNT(*) INTO totalCustomers
    FROM Customers;
END $$
DELIMITER ;

CALL GetCustomerCount(@result);
SELECT @result AS Total_Customers;


-- Stored Procedure (INOUT Parameter)
-- 46. Write a stored procedure that accepts a product price and returns the price after adding 18% GST.
DELIMITER $$
CREATE PROCEDURE AddGST(INOUT productPrice DECIMAL(10,2))
BEGIN
    SET productPrice = productPrice + (productPrice * 18 / 100);
END $$
DELIMITER ;

SET @price = 8000;
CALL AddGST(@price);
SELECT @price AS Price_After_GST;


-- CALL Procedure
-- 47. Write statements to execute the stored procedures created above.
-- IN Parameter
call GetProductsByCategory("Unisex Automotive");

-- OUT Parameter
CALL GetCustomerCount(@total);
SELECT @total AS Total_Customers;

-- INOUT Parameter
SET @price = 5000;
CALL AddGST(@price);
SELECT @price AS Price_After_GST;


-- DROP Procedure
-- 48. Write a query to drop the stored procedure.
DROP PROCEDURE IF EXISTS GetProductsByCategory;
DROP PROCEDURE IF EXISTS GetCustomerCount;
DROP PROCEDURE IF EXISTS AddGST;


-- BEFORE INSERT Trigger
-- 49. Write a trigger to prevent inserting a product if its price is less than or equal to zero.
DELIMITER $$
CREATE TRIGGER Before_Product_Insert
BEFORE INSERT
ON Products
FOR EACH ROW
BEGIN
    IF NEW.price <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Product price must be greater than zero';
    END IF;
END $$
DELIMITER ;

INSERT INTO Products(product_name, price) VALUES ('Laptop', 0), ('Bike', 0) ;


-- AFTER INSERT Trigger
-- 50. Write a trigger to automatically reduce the product stock quantity after a new order item is inserted.
DELIMITER $$
CREATE TRIGGER After_OrderItem_Insert
AFTER INSERT
ON Order_Items
FOR EACH ROW
BEGIN
    UPDATE Products
    SET stock_quantity = stock_quantity - NEW.quantity
    WHERE product_id = NEW.product_id;
END $$
DELIMITER ;


-- BEFORE UPDATE Trigger
-- 51. Write a trigger to prevent updating a product with a negative stock quantity.
DELIMITER $$
CREATE TRIGGER Before_Product_Update
BEFORE UPDATE
ON Products
FOR EACH ROW
BEGIN
    IF NEW.stock_quantity < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Stock cannot be negative';
    END IF;
END $$
DELIMITER ;


-- AFTER UPDATE Trigger
-- 52. Write a trigger to record an entry in a delivery log table when an order status is updated to 'Delivered'.
CREATE TABLE Delivery_Log
(
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    delivered_date DATETIME
);
DELIMITER $$

CREATE TRIGGER After_Order_Update
AFTER UPDATE
ON Orders
FOR EACH ROW
BEGIN
    IF NEW.order_status = 'Delivered'
       AND OLD.order_status <> 'Delivered' THEN

        INSERT INTO Delivery_Log(order_id, delivered_date) VALUES(NEW.order_id, NOW());

    END IF;
END $$
DELIMITER ;


-- BEFORE DELETE Trigger
-- 53. Write a trigger to prevent deleting a customer who has already placed orders.
DELIMITER $$
CREATE TRIGGER Before_Customer_Delete
BEFORE DELETE
ON Customers
FOR EACH ROW
BEGIN
    IF EXISTS
    (
        SELECT 1
        FROM Orders
        WHERE customer_id = OLD.customer_id
    )
    THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Customer has placed orders and cannot be deleted';
    END IF;
END $$
DELIMITER ;


-- AFTER DELETE Trigger
-- 54. Write a trigger to store deleted review details in a backup table.
CREATE TABLE Reviews_Backup
(
    review_id INT,
    customer_id INT,
    product_id INT,
    rating INT,
    comments VARCHAR(500),
    review_date DATE,
    deleted_at DATETIME
);
DELIMITER $$
CREATE TRIGGER After_Review_Delete
AFTER DELETE
ON Reviews
FOR EACH ROW
BEGIN
    INSERT INTO Reviews_Backup
    VALUES
    (
        OLD.review_id,
        OLD.customer_id,
        OLD.product_id,
        OLD.rating,
        OLD.comments,
        OLD.review_date,
        NOW()
    );
END $$
DELIMITER ;


-- String Functions
-- 55. Write queries using:
-- UPPER()
-- 1. Write a query to display all customer first names in uppercase.
SELECT UPPER(first_name) AS Customer_Name FROM Customers;


-- LOWER()
-- 2. Write a query to display all customer email addresses in lowercase.
SELECT LOWER(email) AS Email FROM Customers;


-- LENGTH()
-- 3. Write a query to display each product name along with the length of its name.
SELECT product_name, LENGTH(product_name) AS Name_Length FROM Products;


-- CONCAT()
-- 4. Write a query to display the customer's full name by concatenating the first name and last name.
SELECT CONCAT(first_name,' ',last_name) AS Full_Name FROM Customers;


-- SUBSTRING()
-- 5. Write a query to display the first 5 characters of each product name.
SELECT product_name, SUBSTRING(product_name,1,5) AS First_Five_Characters FROM Products;


-- TRIM()
-- 6. Write a query to remove leading and trailing spaces from supplier names.
SELECT TRIM(supplier_name) AS Supplier_Name FROM Suppliers;


-- REPLACE()
-- 7. Write a query to replace the word 'HP' with 'Hewlett-Packard' in product names.
SELECT product_name, REPLACE(product_name,'HP','Hewlett-Packard') AS Product_Name FROM Products;


-- Numeric Functions
-- 56. Write queries using:
-- ROUND()
-- 8. Write a query to round the product price to the nearest whole number.
SELECT product_name, price, ROUND(price) AS Rounded_Price FROM Products;


-- CEIL()
-- 9. Write a query to display the ceiling value of each product price.
SELECT product_name, price, CEIL(price) AS Ceiling_Value FROM Products;


-- FLOOR()
-- 10. Write a query to display the floor value of each product price.
SELECT product_name, price, FLOOR(price) AS Floor_Value FROM Products;


-- ABS()
-- 11. Write a query to display the absolute difference between the product price and ₹50,000.
SELECT product_name, price, ABS(price - 50000) AS Difference FROM Products;


-- MOD()
-- 12. Write a query to display the remainder when each product price is divided by 100.
SELECT product_name, price, MOD(price,100) AS Remainder FROM Products;


-- POWER()
-- 13. Write a query to display the square of each product price using the POWER() function.
SELECT product_name, price, POWER(price,2) AS Price_Square FROM Products;


-- Date & Time Functions
-- 57. Write queries using:
-- NOW()
-- 14. Write a query to display the current date and time.
SELECT NOW() as Present_Date_Time;

-- CURDATE()
-- 15. Write a query to display the current date.
SELECT CURDATE() as Present_Date;

-- CURTIME()
-- 16. Write a query to display the current time.
SELECT CURTIME() as Present_Time;

-- YEAR()
-- 17. Write a query to display all orders along with the year in which they were placed.
SELECT order_id, YEAR(order_date) AS Order_Year FROM Orders;

-- MONTH()
-- 18. Write a query to display all orders along with the month in which they were placed.
SELECT order_id, MONTH(order_date) AS Order_Month FROM Orders;


-- DAY()
-- 19. Write a query to display all orders along with the day of the month they were placed.
SELECT order_id, DAY(order_date) AS Order_Day FROM Orders;

-- DATEDIFF()
-- 20. Write a query to find the number of days between the shipping date and the delivery date for each order.
SELECT order_id, shipping_date, delivery_date, DATEDIFF(delivery_date, shipping_date) AS Days_Taken FROM Shipping;


-- DATE_ADD()
-- 21. Write a query to display the expected delivery date by adding 7 days to the shipping date where shipping_status is Processing.
SELECT order_id, shipping_status, shipping_date, DATE_ADD(shipping_date, INTERVAL 7 DAY) AS Expected_Delivery FROM Shipping where shipping_status = "Processing";


-- Control Flow Functions
-- 58. Write queries using:
-- CASE
-- 22. Write a query to display product names along with their stock status as 'Out of Stock', 'Low Stock', or 'In Stock' based on the stock quantity.
SELECT product_name,
    CASE
        WHEN stock_quantity = 0 THEN 'Out of Stock'
        WHEN stock_quantity <= 10 THEN 'Low Stock'
        ELSE 'In Stock'
    END AS Stock_Status
FROM Products;


-- IF()
-- 23. Write a query to display product names and indicate 'Available' if the stock quantity is greater than 30; otherwise display 'Out of Stock'.
SELECT product_name,
    IF(stock_quantity > 30,
       'Available',
       'Out of Stock') AS Availability
FROM Products;


-- IFNULL()
-- 24. Write a query to display customers name and show 'Not Available' if the address is NULL.
select first_name, ifnull(address,"Not Available") as address from customers;


-- COALESCE()
-- 25. Write a query to display the customer's address; if it is NULL, display the phone numbe; if both are NULL, display 'No Contact Information'.
select first_name, COALESCE(address,phone,"No Contact Information") as Contact_Details from customers;


-- DCL (Data Control Language)
-- 59. Create a database user, grant SELECT permission on the E_Commerce_Database_Management_System database, display the granted privileges, and then revoke the SELECT permission.

-- Create User
CREATE USER 'user_name'@'localhost' IDENTIFIED BY 'user_password';

-- Grant Permission
GRANT SELECT ON E_Commerce_Database_Management_System.* TO 'user_name'@'localhost';
FLUSH PRIVILEGES;

-- Display Permissions
SHOW GRANTS FOR 'user_name'@'localhost';

-- Revoke Permission
REVOKE SELECT ON E_Commerce_Database_Management_System.* FROM 'user_name'@'localhost';
FLUSH PRIVILEGES;

-- Drop Created User
DROP USER 'user_name'@'localhost';


-- TCL (Transaction Control Language)
-- 60. Start a transaction, reduce the stock quantity of a product, create a savepoint, update an order status, rollback to the savepoint, and commit the transaction.

select stock_quantity from products where product_id = 4;
select order_status from orders where order_id = 4;

START TRANSACTION;

UPDATE Products SET stock_quantity = stock_quantity - 2 WHERE product_id = 4;

SAVEPOINT After_Stock_Update;

UPDATE Orders SET order_status = 'Shipped' WHERE order_id = 4;

ROLLBACK TO After_Stock_Update;

COMMIT;

select stock_quantity from products where product_id = 4;
select order_status from orders where order_id = 4;


-- Rollback Complete Transaction
-- 61. Start a transaction, update a product price, and rollback the entire transaction.

select price from products where product_id = 2;

START TRANSACTION;

UPDATE Products SET price = price + 1000 WHERE product_id = 2;

ROLLBACK;

select price from products where product_id = 2;


-- CREATE INDEX
-- 62. Create indexes on the product name and customer email columns to improve query performance.

CREATE INDEX idx_product_name ON Products(product_name);

CREATE INDEX idx_customer_email ON Customers(email);


-- EXPLAIN
-- 63. Use the EXPLAIN statement to analyze the execution plan of queries that search products by product name and customers by email.

EXPLAIN
SELECT * FROM Products WHERE product_name = 'Realme Yoga Pants';

EXPLAIN
SELECT * FROM Customers WHERE email = 'mahi@yahoo.com';


-- Common Table Expression (CTE)
-- 64. Write a Common Table Expression (CTE) to display customers whose total purchase amount exceeds ₹50,000.
WITH CustomerSales AS
(
    SELECT customer_id, SUM(total_amount) AS Total_Purchase_Amount FROM Orders GROUP BY customer_id
)
SELECT * FROM CustomerSales WHERE Total_Purchase_Amount > 50000;


-- CTE with JOIN
-- 65. Write a CTE to calculate the average rating of each product and display the product name along with its average rating.
WITH ProductRating AS
(
    SELECT product_id, AVG(rating) AS Avg_Rating FROM Reviews GROUP BY product_id
)
SELECT p.product_name, pr.Avg_Rating
FROM Products p
JOIN ProductRating pr ON p.product_id = pr.product_id;


-- INSERT Query
-- 66. Insert a new category named 'Accessories' into the Categories table and display the inserted record.

INSERT INTO Categories(category_name, description) VALUES ('Accessories', 'Electronic Accessories');

SELECT * FROM Categories WHERE category_name = 'Accessories';


-- INSERT Multiple Rows
-- 67. Insert multiple supplier records into the Suppliers table and display the newly inserted suppliers.

INSERT INTO Suppliers (supplier_name, contact_person, phone, email, city, state) VALUES
('ABC Traders','Ramesh','9876543210','abc@gmail.com','Chennai','Tamil Nadu'),
('XYZ Suppliers','Suresh','9876543211','xyz@gmail.com','Coimbatore','Tamil Nadu');

SELECT * FROM Suppliers WHERE supplier_name IN ('ABC Traders','XYZ Suppliers');


-- UPDATE Query
-- 68. Increase the price of all products in category 1 by ₹500 and display the updated products.

UPDATE Products SET price = price + 500 WHERE category_id = 1;

SELECT * FROM Products WHERE category_id = 1;


-- UPDATE Multiple Columns
-- 69. Update the city and state of customer with customer_id = 1 and display the updated customer record.

UPDATE Customers SET city = 'Bangalore', state = 'Karnataka' WHERE customer_id = 1;

SELECT * FROM Customers WHERE customer_id = 1;


-- DELETE Query
-- 70. Delete a wishlist item with wishlist_id = 500 and verify that the record has been deleted.

SELECT COUNT(wishlist_id) FROM Wishlist;

DELETE FROM Wishlist WHERE wishlist_id = 500;

SELECT * FROM Wishlist WHERE wishlist_id = 500;

SELECT COUNT(wishlist_id) FROM Wishlist;


-- ALTER TABLE - ADD COLUMN
-- 71. Add a new column named 'gender' to the Customers table.

ALTER TABLE Customers ADD gender VARCHAR(10);

SELECT * FROM Customers;


-- ALTER TABLE - MODIFY COLUMN*
-- 72. Modify the phone column in the Customers table to increase its size to VARCHAR(20).

ALTER TABLE Customers MODIFY phone VARCHAR(20);

SELECT * FROM Customers;


-- ALTER TABLE - RENAME COLUMN
-- 73. Rename the 'gender' column to 'customer_gender' in the Customers table.

ALTER TABLE Customers RENAME COLUMN gender TO customer_gender;

SELECT * FROM Customers;


-- ALTER TABLE - DROP COLUMN
-- 74. Remove the 'customer_gender' column from the Customers table.

ALTER TABLE Customers DROP COLUMN customer_gender;

SELECT * FROM Customers;


-- ADDITIONAL PRACTICE QUESTIONS (59–73)
-- INNER JOIN
-- 75. Write a query to display all products present in each customer's cart.
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS Customer_Name, p.product_name, ci.quantity, ci.price
FROM Customers c
INNER JOIN Cart ct ON c.customer_id = ct.customer_id
INNER JOIN Cart_Items ci ON ct.cart_id = ci.cart_id
INNER JOIN Products p ON ci.product_id = p.product_id;


-- Aggregate + GROUP BY
-- 76. Write a query to find the total number of products in every cart.
SELECT cart_id, SUM(quantity) AS Total_Products FROM Cart_Items GROUP BY cart_id;


-- WHERE
-- 77. Write a query to display all completed payments.
SELECT * FROM Payments WHERE payment_status = 'Completed';


-- Aggregate Function
-- 78. Write a query to find the total payment received.
SELECT SUM(amount) AS Total_Payment_Received FROM Payments;


-- WHERE
-- 79. Write a query to find payments made using UPI.
SELECT * FROM Payments WHERE payment_method = 'UPI';


-- INNER JOIN
-- 80. Write a query to display returned products.
SELECT r.return_id, p.product_name, r.return_date, r.reason, r.return_status
FROM Returns r
INNER JOIN Products p ON r.product_id = p.product_id;


-- INNER JOIN + WHERE
-- 81. Write a query to display products having active discounts.
SELECT p.product_name, d.discount_percentage, d.start_date, d.end_date
FROM Products p
INNER JOIN Discounts d ON p.product_id = d.product_id
WHERE CURDATE() BETWEEN d.start_date AND d.end_date;


-- Aggregate + GROUP BY
-- 82. Write a query to display the average rating of every product.
SELECT p.product_name, AVG(r.rating) AS Average_Rating
FROM Products p
INNER JOIN Reviews r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name;


-- HAVING
-- 83. Write a query to find products with an average rating greater than 4.
SELECT p.product_name, AVG(r.rating) AS Average_Rating
FROM Products p
INNER JOIN Reviews r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name HAVING AVG(r.rating) > 4;



-- INNER JOIN
-- 84. Write a query to display wishlist items of each customer.
SELECT CONCAT(c.first_name,' ',c.last_name) AS Customer_Name, p.product_name, w.added_date
FROM Wishlist w
INNER JOIN Customers c ON w.customer_id = c.customer_id
INNER JOIN Products p ON w.product_id = p.product_id;


-- EXISTS
-- 85. Write a query to display customers who have placed at least one order using EXISTS.
SELECT * FROM Customers c
WHERE EXISTS
(
    SELECT 1 FROM Orders o WHERE o.customer_id = c.customer_id
);


-- NOT EXISTS
-- 86. Write a query to display customers who have never placed an order using NOT EXISTS.
SELECT * FROM Customers c
WHERE NOT EXISTS
(
    SELECT 1 FROM Orders o WHERE o.customer_id = c.customer_id
);


-- ANY
-- 87. Write a query to find products priced higher than ANY product in the 'Unisex Automotive' category.
SELECT * FROM Products
WHERE price > ANY
(
    SELECT price FROM Products WHERE category_id =
    (
        SELECT category_id FROM Categories WHERE category_name = 'Unisex Automotive'
    )
);


-- ALL
-- 88. Write a query to find products priced higher than ALL products in the 'Unisex Automotive' category.
SELECT * FROM Products
WHERE price > ALL
(
    SELECT price FROM Products WHERE category_id =
    (
        SELECT category_id FROM Categories WHERE category_name = 'Unisex Automotive'
    )
);


-- Correlated Subquery
-- 89. Write a query to display customers whose total order amount is greater than the average total order amount of customers in the same city.
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS Customer_Name, c.city FROM Customers c
WHERE
(
    SELECT SUM(o.total_amount) FROM Orders o WHERE o.customer_id = c.customer_id
)
>
(
    SELECT AVG(Customer_Total) FROM
    (
        SELECT c2.customer_id, SUM(o2.total_amount) AS Customer_Total
        FROM Customers c2
        JOIN Orders o2 ON c2.customer_id = o2.customer_id
        WHERE c2.city = c.city GROUP BY c2.customer_id
    ) AS City_Average
);
