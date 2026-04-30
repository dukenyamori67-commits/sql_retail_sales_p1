# 📊 Retail Sales SQL Analysis Project

## 📌 Overview

This project analyzes a retail sales dataset using PostgreSQL to extract meaningful business insights. It focuses on data cleaning, exploratory data analysis (EDA), and solving real-world business questions using SQL.

The dataset contains transactional retail data including customer demographics, product categories, and sales performance metrics.

---

## 🧰 Tools & Technologies

- PostgreSQL (SQL)
- Git & GitHub
- PowerShell (Git clone setup)
- CSV Data Import Tools

---

## 🗂️ Dataset Structure

| Column | Description |
|--------|------------|
| transactions_id | Unique transaction ID (Primary Key) |
| sale_date | Date of purchase |
| sale_time | Time of purchase |
| customer_id | Unique customer identifier |
| gender | Customer gender |
| age | Customer age |
| category | Product category |
| quantity | Quantity purchased |
| price_per_unit | Unit price |
| cogs | Cost of goods sold |
| total_sale | Total transaction value |

---

## 🧹 Data Cleaning

- Renamed column `quantiy` → `quantity`
- Removed NULL values across all critical fields
- Ensured data consistency for accurate analysis

---

## 📊 Exploratory Data Analysis

- Total number of transactions
- Unique customers in the dataset
- Number of product categories
- Overall sales distribution

---

## 📈 Business Questions Solved

### Q1: Sales on Specific Date
Retrieve all sales made on **2022-11-05**

---

### Q2: High Quantity Clothing Sales
Retrieve all transactions where:
- Category = Clothing  
- Quantity > 10  
- Month = November 2022  

---

### Q3: Total Sales by Category
Calculate:
- Total revenue per category  
- Total number of orders per category  

---

### Q4: Average Age of Beauty Customers
Find the average age of customers who purchased Beauty products.

---

### Q5: High Value Transactions
Find all transactions where:
- Total sales > 1000

---

### Q6: Gender vs Category Analysis
Find the total number of transactions grouped by:
- Gender  
- Category  

---

### Q7: Monthly Sales Performance (Advanced Analysis)
Calculate:
- Average sales per month  
- Identify best performing month in each year using ranking functions  

---

### Q8: Top Customers by Revenue
Identify the top 5 customers based on highest total sales.

---

### Q9: Unique Customers per Category
Find the number of unique customers who purchased items in each category.

---

### Q10: Sales Shift Analysis
Create shifts based on time of purchase:
- Morning (Before 12 PM)  
- Afternoon (12 PM – 5 PM)  
- Evening (After 5 PM)  

Then count total orders per shift.

---

## 📌 Key Insights

- Sales performance varies significantly across months
- A small group of customers contributes a large share of revenue
- Product categories show different customer behavior patterns
- Peak sales activity occurs in specific time shifts

---

## 🧠 SQL Skills Demonstrated

- Data Cleaning & Transformation
- Aggregations (SUM, AVG, COUNT)
- GROUP BY & Filtering
- Window Functions (RANK)
- Common Table Expressions (CTEs)
- Date & Time Functions (EXTRACT, TO_CHAR)
- Business problem solving with SQL

---

## 🚀 Outcome

This project demonstrates the ability to:
- Clean and structure raw data
- Perform exploratory data analysis
- Solve business problems using SQL
- Generate actionable insights for decision-making

---

## 👨‍💻 Duke Mfalme

**Duke Mfalme**  
Aspiring Data Analyst | SQL | Power BI | Excel
