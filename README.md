# Retail Management System Database (MySQL)

A portfolio project demonstrating the design and implementation of a Retail Management System database using MySQL. This project focuses on designing a relational database to manage retail business operations, including products, suppliers, customers, purchases, sales, and inventory management.

---

# Project Overview

Retail Management System Database is a MySQL-based relational database project designed to manage daily retail business operations. The system stores and organizes essential business data, including product categories, suppliers, products, customers, purchase transactions, sales transactions, and inventory management.

The project demonstrates the implementation of relational database concepts such as Primary Keys, Foreign Keys, SQL Views, Stored Procedures, Triggers, Indexing, and database documentation through an Entity Relationship Diagram (ERD) and Data Dictionary.

---

# Business Problem

Many small and medium-sized retail businesses still manage their inventory, sales, and purchasing records manually using spreadsheets or paper-based systems. This approach often leads to duplicate records, inconsistent data, stock inaccuracies, and difficulties in generating business reports.

Without a structured relational database, managing products, suppliers, customers, purchases, and sales becomes inefficient and increases the risk of data inconsistency.

---

# Solution

This project provides a relational database solution using MySQL to organize retail business data efficiently. It integrates product management, supplier management, customer management, purchasing, sales, and inventory tracking into a single database system.

The database also implements SQL Views for reporting, Stored Procedures for reusable operations, Triggers for automatic stock updates, and proper relational database design to maintain data integrity.

---

# Technologies

- MySQL
- MariaDB
- phpMyAdmin
- XAMPP
- Draw.io
- GitHub

---

# Database Features

## Tables

- Categories
- Suppliers
- Products
- Customers
- Purchases
- Purchase Details
- Sales
- Sale Details

## Database Objects

- Primary Keys
- Foreign Keys
- Indexes
- Views
- Stored Procedures
- Triggers

---

# Database Relationships

| Relationship | Type |
|--------------|------|
| Categories ? Products | One-to-Many (1:N) |
| Suppliers ? Products | One-to-Many (1:N) |
| Suppliers ? Purchases | One-to-Many (1:N) |
| Customers ? Sales | One-to-Many (1:N) |
| Purchases ? Purchase Details | One-to-Many (1:N) |
| Products ? Purchase Details | One-to-Many (1:N) |
| Sales ? Sale Details | One-to-Many (1:N) |
| Products ? Sale Details | One-to-Many (1:N) |

---

# System Workflow

1. Suppliers provide products to the store.
2. Purchase transactions are recorded in the Purchases table.
3. Purchase Details store the purchased products.
4. Trigger **trg_add_stock** automatically increases product stock.
5. Customers purchase products from the store.
6. Sales transactions are recorded in the Sales table.
7. Sale Details store the sold products.
8. Trigger **trg_reduce_stock** automatically decreases product stock.
9. SQL Views generate sales and purchase reports.

---

# Project Structure

```text
Retail-Management-System-SQL
¦
+-- database
¦   +-- retail_mis.sql
¦   +-- ERD.png
¦   +-- Data_Dictionary.xlsx.pdf
¦
+-- docs
¦   +-- ERD.drawio
¦
+-- screenshots
¦   +-- Database_Tables.png
¦   +-- Query_01_Products.png
¦   +-- Query_02_Customers.png
¦   +-- Query_03_Suppliers.png
¦   +-- Query_04_Sales_Report.png
¦   +-- Query_05_Purchase_Report.png
¦
+-- README.md
```

---

# Database Schema (ERD)

The following Entity Relationship Diagram (ERD) illustrates the database structure and relationships between all tables.

![Database ERD](database/ERD.png)

The database consists of eight main tables connected through Primary Keys and Foreign Keys to maintain data consistency and integrity.

---

# SQL Features Implemented

## Stored Procedures

- GetAllProducts()
- GetAllCustomers()

## Triggers

- trg_add_stock
- trg_reduce_stock

## Views

- vw_sales_report
- vw_purchase_report

---

# Sample SQL Queries

The project includes SQL queries for:

- Display all products
- Display all customers
- Display all suppliers
- Generate sales reports
- Generate purchase reports

Query results are available in the **screenshots** folder.

---

# Data Dictionary

Database documentation is available in:

```text
database/Data_Dictionary.xlsx.pdf
```

---

# How to Run the Project

1. Install XAMPP.
2. Start Apache and MySQL.
3. Open phpMyAdmin.
4. Create a database named:

```sql
retail_mis
```

5. Import the following file:

```text
database/retail_mis.sql
```

6. Click **Go**.
7. Wait until the import process finishes.
8. All tables, relationships, indexes, views, triggers, stored procedures, and sample data will be created automatically.
9. Execute SQL queries using the **SQL** tab in phpMyAdmin.

---

# Project Highlights

- Relational Database Design
- Database Normalization
- Entity Relationship Diagram (ERD)
- Primary Key & Foreign Key Implementation
- Inventory Management
- Sales Management
- Purchase Management
- SQL Views
- SQL Stored Procedures
- SQL Triggers
- SQL Indexing
- Database Documentation

---

# Folder Description

| Folder | Description |
|----------|-------------|
| database | SQL database, ERD image, and Data Dictionary |
| docs | Editable ERD (.drawio) |
| screenshots | SQL query result screenshots |
| README.md | Project documentation |

---

# Learning Outcomes

Through this project, I learned how to:

- Design a relational database using MySQL.
- Create normalized database tables.
- Implement Primary Keys and Foreign Keys.
- Build SQL Views for reporting.
- Develop Stored Procedures.
- Create Triggers for inventory automation.
- Optimize query performance using Indexes.
- Produce database documentation.
- Organize a SQL portfolio project using GitHub.

---

# Author

**Kristanta Tirta**

Bachelor of Information Systems

Portfolio Project — Retail Management System Database (MySQL)