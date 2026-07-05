# 🛒 E-Commerce Database Management System

A **SQL-based E-Commerce Database Management System** developed using **MySQL** to manage and analyze online shopping operations efficiently. This project demonstrates real-world database management concepts including customer management, product inventory, orders, payments, shipping, reviews, and sales analytics.

---

## 📖 Project Overview

The **E-Commerce Database Management System** is designed to simulate the backend database of an online shopping platform.

This project focuses on:

- Database Design
- Relational Database Management
- SQL Query Optimization

This project is ideal for showcasing **MySQL, SQL, and Database Management** skills for internships, placements, and portfolio projects.

---

## ✨ Features

### 👤 Customer Management
- Store customer details
- Manage addresses and contact information

### 📦 Product Management
- Product catalog management
- Category management
- Inventory tracking

### 🛒 Cart & Order Management
- Shopping cart management
- Order placement
- Order tracking

### 💳 Payment Management
- Payment records
- Payment status tracking

### 🚚 Shipping Management
- Shipping and delivery tracking

### ⭐ Review & Wishlist
- Product reviews and ratings
- Wishlist management

### 📊 Sales Analytics
- Revenue analysis
- Customer purchase reports
- Product performance analysis

---

## 💻 Technologies Used

| Technology        | Description                       |
|-------------------|-----------------------------------|
| MySQL             | Database Management System        |
| SQL               | Query Language                    |
| MySQL Workbench   | Database Design & Query Execution |

---

## 🗄️ Database Tables

- Customers
- Categories
- Products
- Suppliers
- Product_Supplier
- Cart
- Cart_Items
- Orders
- Order_Items
- Payments
- Shipping
- Reviews
- Wishlist
- Discounts
- Returns

---

## 🔗 Database Relationships

- One customer can place multiple orders.
- One product belongs to one category.
- Orders contain multiple products.
- Payments are linked to orders.
- Products can receive multiple reviews.
- Customers can manage carts and wishlists.

---

## 🛠️ SQL Concepts Used

- Joins
- Aggregate Functions
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- Views
- Stored Procedures
- Triggers
- Constraints
- Transactions (TCL)
- Indexing
- String, Numeric & Date Functions

---

## 📈 Sample SQL Queries

### Total Revenue

```sql
SELECT SUM(total_amount) AS Total_Revenue
FROM Orders;
```

### Top 5 Most Expensive Products

```sql
SELECT *
FROM Products
ORDER BY price DESC
LIMIT 5;
```

### Customer Order Details

```sql
SELECT c.customer_id,
       CONCAT(c.first_name,' ',c.last_name) AS Customer_Name,
       o.order_id,
       o.total_amount
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id;
```

### Average Product Rating

```sql
SELECT p.product_name,
       AVG(r.rating) AS Average_Rating
FROM Products p
JOIN Reviews r
ON p.product_id = r.product_id
GROUP BY p.product_name;
```

---

## 🎯 Project Objectives

- Manage e-commerce data efficiently
- Automate order and payment processing
- Improve inventory management
- Generate business insights
- Support data-driven decision making

---

## 📚 Learning Outcomes

This project helped improve:

- Advanced SQL
- Database Design
- Query Optimization
- Relational Database Modeling
- Performance Optimization

---

## ▶️ How to Run the Project

### Step 1: Install MySQL

Install:

- MySQL Server
- MySQL Workbench

### Step 2: Create Database

```sql
CREATE DATABASE E_Commerce_Database_Management_System;
USE E_Commerce_Database_Management_System;
```

### Step 3: Import SQL File

Import the provided `.sql` file into MySQL Workbench.

### Step 4: Execute Queries

Run SQL queries to generate reports and perform analytics.

---

## 👨‍💻 Author

**Balakamatchi S.**

Computer Science Engineering Student

Interested in SQL, Database Management, MERN Stack, and Full Stack Development.

---

## ⭐ Conclusion

The **E-Commerce Database Management System** demonstrates practical knowledge of **MySQL, SQL programming, database design, query optimization, and business analytics**.
