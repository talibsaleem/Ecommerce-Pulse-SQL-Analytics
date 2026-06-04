# Ecommerce Pulse: Business Intelligence & Data Analytics Platform

## 📌 Project Overview
This project demonstrates the design, implementation, and analysis of a relational database for a modern E-commerce platform named **Ecommerce Pulse**. The goal was to build a robust database architecture from scratch, insert realistic business data, and write advanced SQL analytics queries to extract key business insights (KPIs) like total revenue, best-selling categories, customer spending behavior, and inventory management.

## 🗄️ Database Schema & Architecture
The database consists of 4 interconnected tables designed with strict referential integrity using Primary Keys, Foreign Keys, and Cascading Deletes (`ON DELETE CASCADE`):

1. **`users`**: Stores customer profiles (Name, Email, Country, Join Date).
2. **`products`**: Maintains inventory and pricing details (Product Name, Category, Price, Stock).
3. **`orders`**: Records order metadata (Order Date, Payment Status) linked to users.
4. **`order_items`**: A bridge table capturing granular order details (Quantity per product in each order).

---

## 🚀 Advanced Analytics Queries Implemented

### 1. Financial Analytics (Total Revenue)
Calculates the absolute total sales of the platform by joining order items with product pricing.

### 2. Inventory Control (Low Stock Alerts)
An automated filter to capture products with low inventory counts (< 20 units) to prevent out-of-stock scenarios.

### 3. Category Performance (Grouped Revenue)
Aggregates sales performance by product category to identify top-performing sectors.

### 4. Customer Segmentation & Spending
Ranks customers based on their lifetime value (Total money spent) and order frequency.

### 5. Risk Assessment (Conditional Logic)
Uses conditional formatting to flag high-risk orders (e.g., Pending or Refunded status) for managerial action.

### 6. Behavioral Filtering (Subqueries)
Extracts list of active customers who have made at least one successful purchase, filtering out inactive accounts.

### 7. Executive Master Sales Report
The ultimate 4-table join query creating a unified, real-time dashboard for C-level executives.

---

## 🧹 Data Cleaning Standard
Implemented standard data hygiene practices by using `TRIM()` and `LOWER()` functions to remove whitespace anomalies and standardize user email addresses into a uniform lowercase format.

## 🛠️ Tech Stack
- **Database Engine:** MySQL
- **Tool:** MySQL Workbench
- **Language:** SQL (Structured Query Language)
