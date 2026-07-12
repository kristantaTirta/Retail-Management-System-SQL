# Retail Management System SQL

A portfolio project demonstrating the design and implementation of a Retail Management System database using MySQL.

---

# Project Overview

This project was developed to simulate a Retail Management System database that manages product information, suppliers, customers, purchasing transactions, sales transactions, and inventory.

The project demonstrates the implementation of relational database concepts using MySQL, including database normalization, foreign keys, indexes, views, stored procedures, and triggers.

---

# Technologies

- MySQL
- MariaDB
- phpMyAdmin
- XAMPP
- Draw.io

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

# Database Diagram

The Entity Relationship Diagram (ERD) is available in:

- database/ERD.png
- docs/ERD.drawio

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
- Sales report
- Purchase report

The query results are available in the **screenshots** folder.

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
4. Create a new database named:

```sql
retail_mis
```

5. Click the **Import** menu.
6. Select the file:

```text
database/retail_mis.sql
```

7. Click **Go**.
8. Wait until the import process finishes.
9. The database, tables, relationships, sample data, indexes, views, triggers, and stored procedures will be created automatically.
10. Execute SQL queries using the **SQL** tab in phpMyAdmin.

---

# Project Highlights

This project demonstrates:

- Relational Database Design
- Database Normalization
- Entity Relationship Diagram (ERD)
- Primary Key & Foreign Key Implementation
- Inventory Management Database
- Sales Reporting
- Purchase Reporting
- SQL Views
- SQL Stored Procedures
- SQL Triggers
- SQL Indexing
- Database Documentation

---

# Folder Description

| Folder | Description |
|----------|-------------|
| database | Contains the MySQL database, ERD image, and Data Dictionary PDF. |
| docs | Contains the editable Draw.io ERD file. |
| screenshots | Contains screenshots of SQL query results. |
| README.md | Project documentation. |

---

# Learning Outcomes

Through this project, I learned:

- Database design using MySQL
- Creating relational databases
- Implementing Primary Keys and Foreign Keys
- Creating Views
- Creating Stored Procedures
- Creating Triggers
- Optimizing queries using Indexes
- Building database documentation
- Managing a complete SQL portfolio project

---

# Author

**Kristanta Tirta**

Bachelor of Information Systems

Portfolio Project for Learning MySQL Database Development