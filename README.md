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
4. The `trg_add_stock` trigger automatically increases product stock.
5. Customers purchase products from the store.
6. Sales transactions are recorded in the Sales table.
7. Sale Details store the sold products.
8. The `trg_reduce_stock` trigger automatically decreases product stock.
9. SQL Views generate sales and purchase reports for reporting purposes.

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

The Entity Relationship Diagram (ERD) illustrates the relationships between all database tables and serves as the blueprint of the database design.

Available files:

- `database/ERD.png`
- `docs/ERD.drawio`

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

The query results are available in the **screenshots** folder.

---

# Data Dictionary

The complete database documentation is available in:

```text
database/Data_Dictionary.xlsx.pdf
```

---

# How to Run the Project

1. Install XAMPP.
2. Start Apache and MySQL.
3. Open phpMyAdmin.
4. Create a new database named:

```sql
retail_mis
```

5. Click **Import**.
6. Select:

```text
database/retail_mis.sql
```

7. Click **Go**.
8. Wait until the import process is completed.
9. The database, tables, relationships, indexes, views, stored procedures, triggers, and sample data will be created automatically.
10. Execute SQL queries using the **SQL** tab in phpMyAdmin.

---

# Project Highlights

- Relational Database Design
- Database Normalization
- Entity Relationship Diagram (ERD)
- Primary Key & Foreign Key Implementation
- Inventory Management
- Sales Management
- Purchase Management
- Automatic Stock Update using Triggers
- SQL Views for Reporting
- Stored Procedures
- SQL Indexing
- Database Documentation

---

# Folder Description

| Folder | Description |
|----------|-------------|
| database | Contains the SQL database, ERD image, and Data Dictionary. |
| docs | Contains the editable Draw.io ERD file. |
| screenshots | Contains SQL query result screenshots. |
| README.md | Project documentation. |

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
- Produce complete database documentation.
- Organize a professional SQL portfolio project using GitHub.

---

# Author

**Kristanta Tirta**

Bachelor of Information Systems

Portfolio Project — Retail Management System Database (MySQL)