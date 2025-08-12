# HotelDatabase - Advanced SQL Queries

## 📌 Overview
This project demonstrates the use of **scalar subqueries**, **correlated subqueries**, and subqueries with **IN**, **EXISTS**, and **=** in SQL Server.  
The database used is **HotelDatabase**, which contains two tables:
- **Customers** – Stores customer details such as name, email, and contact information.
- **Orders** – Stores order details such as order date, total amount, payment mode, and shipping address.

---

## 🗂 Queries Implemented

### 1. Display All Customers and Orders
- Fetches all records from both **Customers** and **Orders** tables for reference.

### 2. Find the Customer Who Spent the Maximum Total Amount  
- Uses a **scalar subquery** to return the customer whose total spending is the highest.

### 3. Show Each Customer with Their Total Orders  
- Uses a **correlated subquery** to count the number of orders for each customer.

### 4. Find Customers Who Have Placed At Least One Order  
- Uses a subquery with **IN** to return only customers who have at least one order.

### 5. Find Customers Who Have Orders Worth More Than 2000  
- Uses a subquery with **EXISTS** to filter customers with high-value orders.

### 6. Find the Customer with the Highest Single Order Value  
- Uses a subquery with **=** to find the customer who placed the single largest order.

---

## 🛠 Technologies Used
- **Database:** Microsoft SQL Server  
- **Language:** T-SQL (Transact-SQL)  

---

## 🚀 How to Use
1. Create and populate the **HotelDatabase** with `Customers` and `Orders` tables.
2. Run the queries in SQL Server Management Studio (SSMS) to view results.
3. Modify conditions in the queries to explore different data insights.

---

## 📈 Learning Outcomes
Through this project, you will learn:
- How to use **scalar subqueries** to return single values.
- How to write **correlated subqueries** that depend on outer queries.
- How to apply subqueries with **IN**, **EXISTS**, and **=** for filtering.
- How to combine advanced SQL techniques for meaningful data analysis.
