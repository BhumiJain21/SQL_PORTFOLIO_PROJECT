# 📚 Online Book Store SQL Project

## 📌 Project Overview
This project demonstrates the design and analysis of an Online Book Store database using SQL.  
It includes database creation, table relationships, data queries, and business insights using SQL joins and aggregations.

The goal of this project is to practice SQL skills required for Data Analyst roles, including data retrieval, filtering, aggregation, and reporting.

---

## 🗂 Database Schema

The database contains three main tables:

### 1️⃣ Books Table
Stores book-related information.

Columns:
- Book_ID (Primary Key)
- Title
- Author
- Genre
- Published_Year
- Price
- Stock

---

### 2️⃣ Customers Table
Stores customer details.

Columns:
- customer_id (Primary Key)
- Name
- Email
- Phone
- City
- Country

---

### 3️⃣ Orders Table
Stores customer orders.

Columns:
- order_id (Primary Key)
- customer_id (Foreign Key)
- book_id (Foreign Key)
- order_date
- quantity
- total_amount

Relationships:
- One customer can place multiple orders
- One book can be ordered multiple times

---

## 🛠 Technologies Used

- PostgreSQL
- pgAdmin 4
- SQL (DDL + DML + Advanced Queries)

---

## 🔍 Key SQL Concepts Covered

This project includes:

- CREATE DATABASE
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- JOINS (INNER JOIN, LEFT JOIN)
- GROUP BY
- ORDER BY
- Aggregate Functions
  - SUM()
  - COUNT()
  - AVG()
  - MAX()
- Filtering using WHERE
- DISTINCT
- COALESCE()
- Date Filtering
- Sorting and Limiting Results

---

## 📊 Business Queries Implemented

The project answers real-world business questions such as:

✔ Retrieve all books in the Fiction genre  
✔ Find books published after 1950  
✔ List customers from Canada  
✔ Show orders placed in November 2023  
✔ Calculate total stock available  
✔ Find the most expensive book  
✔ Identify customers who placed multiple orders  
✔ Calculate total revenue from orders  
✔ Find total books sold by each genre  
✔ Identify most frequently ordered book  
✔ Find top 3 expensive Fantasy books  
✔ Calculate total quantity sold by each author  
✔ Identify cities with high-value orders  
✔ Find customers who spent the most  
✔ Calculate remaining stock after orders  

---

## 📈 Sample Advanced Query Example

**Most Frequently Ordered Book**

```sql
select o.book_id,
       b.title,
       count(o.order_id) as order_count
from orders o
join books b
on o.book_id = b.book_id
group by o.book_id, b.title
order by order_count desc
limit 1;
