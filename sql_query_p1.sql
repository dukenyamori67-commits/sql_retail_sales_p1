---- RETAIL SALES SQL PROJECT ---

---We will import the database from github using git clone from powershell.
-- pwd means present working directory and cd means change directory.
-- To use git clone; you first have to download git for windows.
-- Go to github copy raw code, from the green button of code.


CREATE DATABASE sql_project_p2

--The PRIMARY KEY QUERY ensures no duplicate values.


CREATE TABLE retail_sales (
	transactions_id INT PRIMARY KEY,
	sale_date DATE,
	sale_time TIME,
	customer_id INT,
	gender VARCHAR(15),
	age INT,
	category VARCHAR(15),
	quantiy INT,
	price_per_unit FLOAT,
	cogs FLOAT,
	total_sale FLOAT
)

-- To import the csv file; select import/export then make sure to click headers on.

-- Change the column name quantiy to quantity

ALTER TABLE retail_sales
RENAME COLUMN quantiy TO quantity

--1) Let's view the first 10 rows to understand the data

SELECT * 
FROM retail_sales
LIMIT 10

--2) Count the total number of rows.

SELECT 
COUNT(*)
FROM retail_sales

--- DATA CLEANING -----

-- 3) How to check for null values

SELECT*
FROM retail_sales
WHERE
	transactions_id IS NULL
	OR
	sale_date IS NULL
	OR
	sale_time IS NULL
	OR
	customer_id IS NULL
	OR
	gender IS NULL
	OR
	age IS NULL
	OR
	category IS NULL
	OR
	quantity IS NULL
	OR
	price_per_unit IS NULL
	OR 
	cogs IS NULL
	OR
	total_sale IS NULL
	

-- Let's delete the nulls

DELETE FROM retail_sales
WHERE
transactions_id IS NULL
	OR
	sale_date IS NULL
	OR
	sale_time IS NULL
	OR
	customer_id IS NULL
	OR
	gender IS NULL
	OR
	age IS NULL
	OR
	category IS NULL
	OR
	quantity IS NULL
	OR
	price_per_unit IS NULL
	OR 
	cogs IS NULL
	OR
	total_sale IS NULL

-- DATA EXPLORATION---

--1) How many sales we have?

SELECT 
COUNT(*) AS total_sale
FROM
retail_sales

--2) How many unique customers we have?
--We are using unique because same customers might have done multiple transactions.

SELECT 
COUNT(DISTINCT customer_id) AS total_sale
FROM
retail_sales

-- 155 Customers


SELECT 
COUNT(DISTINCT category) AS total_category
FROM
retail_sales

-- 3 Categories


-- DATA ANALYSIS AND BUSINESS KEY PROBLEMS & ANSWERS

-- Q1) Write a SQL query to retrieve all columns for sales made on '2022-11-05'

SELECT*
FROM retail_sales
WHERE sale_date = '2022-11-05'

--Q2) Write a SQL query to retrieve all transactions where the category is 'Clothing' 
-- and the quantity sold is more than 10 in the month Nov-2022

SELECT*
FROM retail_sales
WHERE 
category = 'Clothing'
AND
quantity >= 2
AND
TO_CHAR(sale_date,'YYYY-MM') = '2022-11'



--Q3) Write a SQL query to calculate the total sales for each category.

SELECT 
category,
SUM(total_sale)AS net_sales,
COUNT(*) AS total_orders
FROM retail_sales
GROUP BY 
category


--Q4) Write a SQL query to find the average age of customers who purchased items
--from the Beauty category.

SELECT
ROUND(AVG(age)) AS avg_age
FROM
retail_sales
WHERE
category = 'Beauty'



--Q5) Write a SQL query to find all transactions where the total sales is greater than 1000.

SELECT*
FROM
retail_sales
WHERE total_sale >1000


--Q6) Write a SQL query to find the total number of transactions (transaction_id) made by 
--each gender in each category.

SELECT
category,
gend





SELECT
category,
gender,
COUNT(*) AS total_trans
FROM retail_sales
GROUP BY
category,
gender



--Q7) Write a SQL query to calculate the average sale for each month, find out the best selling month
--in each year.
SELECT*
FROM retail_sales

WITH monthly_sales AS(
	SELECT
		EXTRACT(YEAR FROM sale_date) AS year,
		EXTRACT(MONTH FROM sale_date) AS month,
		ROUND(AVG(total_sale::numeric),2) AS avg_sale
	FROM retail_sales
	GROUP BY
		EXTRACT(YEAR FROM sale_date),
		EXTRACT(MONTH FROM sale_date)
),
ranked_sales AS(
	SELECT*,
	RANK()OVER(
	PARTITION BY year
	ORDER BY avg_sale
	) AS rank_no
	FROM monthly_sales
)
SELECT
year,
month,
avg_sale
FROM ranked_sales
WHERE rank_no = 1


--Q8) Write a SQL query to find the top 5 customers based on the highest total sales.

SELECT 
customer_id,
SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY 1
ORDER BY 2
LIMIT 5


--Q9) Write a SQL query to find the number of unique customers who purchased items from each category.

SELECT
category,
COUNT(DISTINCT customer_id) AS cnt_unique_cs
FROM retail_sales
GROUP BY category



--Q10) Write a SQL query to create each shift and number of orders (Example Morning <= 12, Afternoon Between 12 & 17, Evening >17)

WITH hourly_sale AS(
SELECT*,
	CASE
		WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
		WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
		ELSE 'Evening'
		END AS shift
	FROM retail_sales
)
SELECT
shift,
COUNT(*) AS total_orders
FROM hourly_sale
GROUP BY shift


-- End of project







































































































































