## TASK_DECODE_LAB_SQL_ANALYSIS

# 📊 MySQL Data Analysis Project

## 📌 Project Overview

This project demonstrates basic SQL data analysis using MySQL on a sales dataset stored in the `data` table. The purpose is to explore the dataset, validate data quality, identify duplicates and missing values, and generate business insights such as total revenue, product sales, and monthly revenue.

---

# 🎯 Objectives

- Explore the dataset
- Check the first few records
- Count total orders
- Detect missing values
- Identify duplicate records
- Count unique products
- Calculate total revenue
- Calculate total quantity sold
- Find minimum and average product prices
- Determine best-selling products
- Analyze monthly revenue trends

---

# 🛠 Technologies Used

- MySQL
- SQL
- CSV Dataset

---

# 📂 Dataset Information

**Table Name**

```
data
```

Example Columns

| Column Name | Description |
|-------------|-------------|
| OrderID | Unique Order ID |
| CustomerID | Customer Identifier |
| Product | Product Name |
| Quantity | Quantity Purchased |
| UnitPrice | Price per Unit |
| TotalPrice | Total Amount |
| PaymentMethod | Payment Method |
| Date | Order Date |

---

# 📋 SQL Analysis Steps

## 1. View Complete Dataset

```sql
SELECT *
FROM data;
```

Purpose:
Displays every record in the dataset.

---

## 2. View First 10 Rows

```sql
SELECT *
FROM data
LIMIT 10;
```

Purpose:
Quick preview of the dataset.

---

## 3. Count Total Orders

```sql
SELECT COUNT(*) AS Total_Orders
FROM data;
```

Purpose:
Returns the total number of records.

---

## 4. Check Missing Values

```sql
SELECT *
FROM data
WHERE PaymentMethod IS NULL
OR CustomerID IS NULL
OR Product IS NULL
OR Quantity IS NULL
OR UnitPrice IS NULL
OR TotalPrice IS NULL;
```

Purpose:
Finds records containing NULL values.

---

## 5. Detect Duplicate Orders

```sql
SELECT OrderID,
COUNT(*) AS Duplicate_Count
FROM data
GROUP BY OrderID
HAVING COUNT(*) > 1;
```

Purpose:
Identifies duplicate Order IDs.

---

## 6. Count Unique Products

```sql
SELECT COUNT(DISTINCT Product) AS Total_Products
FROM data;
```

Purpose:
Returns the number of different products.

---

## 7. Calculate Total Revenue

```sql
SELECT SUM(TotalPrice) AS Total_Revenue
FROM data;
```

Purpose:
Calculates total sales revenue.

---

## 8. Calculate Total Items Sold

```sql
SELECT SUM(Quantity) AS Total_Items_Sold
FROM data;
```

Purpose:
Returns total quantity sold.

---

## 9. Find Minimum Product Price

```sql
SELECT MIN(UnitPrice) AS Minimum_Price
FROM data;
```

Purpose:
Finds the lowest unit price.

---

## 10. Calculate Average Unit Price

```sql
SELECT AVG(UnitPrice) AS Average_Unit_Price
FROM data;
```

Purpose:
Calculates the average selling price.

---

## 11. Find Best Selling Products

```sql
SELECT Product,
SUM(Quantity) AS Total_Sold
FROM data
GROUP BY Product
ORDER BY Total_Sold DESC;
```

Purpose:
Ranks products by total quantity sold.

---

## 12. Monthly Revenue Analysis

```sql
SELECT
YEAR(Date) AS Year,
MONTH(Date) AS Month,
SUM(TotalPrice) AS Revenue
FROM data
GROUP BY YEAR(Date), MONTH(Date)
ORDER BY Year, Month;
```

Purpose:
Shows monthly revenue trends.

---

# 📈 Business Insights

This project helps answer questions such as:

- How many total orders exist?
- Are there missing values?
- Are duplicate orders present?
- How many unique products are sold?
- What is the total revenue?
- How many products have been sold?
- What is the minimum product price?
- What is the average selling price?
- Which products are the best sellers?
- How does revenue change month by month?

---

# 📊 Skills Demonstrated

- Data Exploration
- Data Validation
- Data Cleaning
- Aggregate Functions
- GROUP BY
- ORDER BY
- HAVING Clause
- COUNT()
- SUM()
- AVG()
- MIN()
- DISTINCT
- Date Functions
- Business Intelligence using SQL

---

# 📚 SQL Concepts Used

- SELECT
- FROM
- WHERE
- LIMIT
- COUNT()
- SUM()
- AVG()
- MIN()
- DISTINCT
- GROUP BY
- ORDER BY
- HAVING
- YEAR()
- MONTH()

---

# 🚀 Learning Outcomes

After completing this project, you will understand how to:

- Explore a database using SQL
- Validate data quality
- Detect missing and duplicate records
- Perform sales analysis
- Calculate revenue metrics
- Analyze product performance
- Create monthly business reports
- Write SQL queries for real-world business analysis

---

# 👨‍💻 Author

**Mishkat Ullah**

Data Analyst | Python Developer | SQL | Machine Learning | FastAPI

---

# ⭐ Project Summary

This project demonstrates fundamental SQL data analysis techniques using MySQL. It covers data exploration, data quality checks, aggregation, product performance analysis, and monthly revenue reporting, providing practical experience with real-world business analytics using SQL.
