
# 🍕 Pizza Sales Analysis Using SQL

## 📌 Project Overview

This project analyzes a pizza restaurant's sales data using SQL to uncover valuable business insights. The analysis focuses on customer ordering behavior, revenue generation, pizza popularity, category performance, and sales trends.

The project demonstrates practical SQL skills used by Data Analysts to solve real-world business problems through data exploration and reporting.

---

## 🎯 Project Objectives

* Analyze overall sales performance.
* Identify best-selling pizzas.
* Calculate total revenue generated.
* Understand customer ordering patterns.
* Compare sales across pizza categories and sizes.
* Generate business insights using SQL queries.

---

## 🛠️ Technologies Used

* MySQL
* SQL
* Relational Database Management System (RDBMS)

---

## 🗂️ Database Schema

The project uses the following tables:

### Orders

Stores order information.

| Column     | Description     |
| ---------- | --------------- |
| order_id   | Unique Order ID |
| order_date | Date of Order   |
| order_time | Time of Order   |

### Order Details

Stores ordered pizza quantities.

| Column           | Description      |
| ---------------- | ---------------- |
| order_details_id | Order Detail ID  |
| order_id         | Order Reference  |
| pizza_id         | Pizza Reference  |
| quantity         | Quantity Ordered |

### Pizzas

Stores pizza pricing and size information.

| Column        | Description          |
| ------------- | -------------------- |
| pizza_id      | Pizza ID             |
| pizza_type_id | Pizza Type Reference |
| size          | Pizza Size           |
| price         | Pizza Price          |

### Pizza Types

Stores pizza names and categories.

| Column        | Description    |
| ------------- | -------------- |
| pizza_type_id | Pizza Type ID  |
| name          | Pizza Name     |
| category      | Pizza Category |

---

## 📊 Business Questions Solved

### 1. Total Number of Orders

```sql
SELECT COUNT(order_id) AS total_orders
FROM orders;
```

### 2. Total Revenue Generated

```sql
SELECT ROUND(
    SUM(order_details.quantity * pizzas.price),0
) AS total_revenue
FROM order_details
JOIN pizzas
ON order_details.pizza_id = pizzas.pizza_id;
```

### 3. Highest Priced Pizza

```sql
SELECT pizza_types.name,
SUM(pizzas.price) AS highest_price
FROM pizza_types
JOIN pizzas
ON pizza_types.pizza_type_id = pizzas.pizza_type_id
GROUP BY name
ORDER BY highest_price DESC
LIMIT 1;
```

### 4. Most Common Pizza Size Ordered

### 5. Top 5 Most Ordered Pizza Types

### 6. Category-wise Pizza Sales Analysis

### 7. Order Distribution by Hour

### 8. Average Pizzas Ordered Per Day

### 9. Top 3 Pizza Types by Revenue

### 10. Revenue Contribution by Pizza Category

### 11. Cumulative Revenue Trend Analysis

### 12. Top 3 Revenue-Generating Pizzas in Each Category

---

## 📈 SQL Concepts Used

* SELECT Statements
* Aggregate Functions (SUM, COUNT, AVG)
* GROUP BY
* ORDER BY
* LIMIT
* JOINS

  * INNER JOIN
* Subqueries
* Common Table Expressions (CTEs)
* Window Functions

  * RANK()
  * SUM() OVER()
* Date & Time Functions

---

## 🔍 Key Insights

* Identified the highest revenue-generating pizzas.
* Determined the most popular pizza sizes.
* Analyzed hourly ordering trends.
* Compared category-wise sales performance.
* Tracked cumulative revenue growth over time.
* Ranked top-performing pizzas within each category.

---

## 📁 Project Structure

```text
Pizza-Sales-SQL-Analysis/
│
├── pizza_data.sql
├── README.md
│
└── Analysis Queries
    ├── Revenue Analysis
    ├── Sales Trends
    ├── Product Performance
    ├── Category Analysis
    └── Customer Ordering Insights
```

---

## 🚀 Learning Outcomes

Through this project, I gained hands-on experience in:

* SQL Query Writing
* Data Analysis
* Business Intelligence Reporting
* Database Relationships
* Revenue Analysis
* Window Functions
* Advanced SQL Techniques

---

## 📌 Conclusion

This project demonstrates how SQL can be used to analyze sales data and generate actionable business insights. By leveraging joins, aggregations, subqueries, and window functions, meaningful patterns in customer behavior and revenue performance can be identified to support data-driven decision-making.

---

