SELECT COUNT(*) FROM SQL_Retail_Sales

SELECT * FROM SQL_Retail_Sales

SELECT * 
FROM SQL_Retail_Sales sales
WHERE sales.transactions_id IS NULL

SELECT * 
FROM SQL_Retail_Sales sales
WHERE sales.sale_date IS NULL

SELECT * 
FROM SQL_Retail_Sales sales
WHERE sales.sale_time IS NULL

SELECT * 
FROM SQL_Retail_Sales S
WHERE S.sale_date IS NULL 
	or 
	S.age IS NULL
	OR
	S.category IS NULL
	OR
	S.cogs IS NULL
	OR
	S.customer_id  IS NULL
	OR 
	S.gender  IS NULL
	OR
	S.price_per_unit  IS NULL
	OR 
	S.quantiy  IS NULL
	OR
	S.sale_time  IS NULL
	OR
	S.transactions_id  IS NULL
--DATA CLEANING
DELETE FROM SQL_Retail_Sales
WHERE sale_date IS NULL 
	or 
	age IS NULL
	OR
	category IS NULL
	OR
	cogs IS NULL
	OR
	customer_id  IS NULL
	OR 
	gender  IS NULL
	OR
	price_per_unit  IS NULL
	OR 
	quantiy  IS NULL
	OR
	sale_time  IS NULL
	OR
	transactions_id  IS NULL



--HOW MANY SALES WE HAVE
SELECT COUNT(*) AS total_sales from SQL_Retail_Sales


--HOW MANY CUSTOMERS WE HAVE
SELECT COUNT(DISTINCT(customer_id)) AS total_sales from SQL_Retail_Sales

--HOW MANY CATEGORIES WE HAVE
SELECT COUNT(DISTINCT(category)) AS total_sales from SQL_Retail_Sales

-- DATA ANALYSIS & BUSINESS KEY PROBLEMS ANSWER

--Write a SQL query to retrieve all columns for sales made on '2022-11-05**:
SELECT * FROM SQL_Retail_Sales
WHERE sale_date = '2022-11-05'

--Write a SQL query to retrieve all transactions 
--where the category is 'Clothing' and 
--the quantity sold is more than 4 in the month of Nov-2022
SELECT *
FROM SQL_Retail_Sales
WHERE category = 'Clothing' AND quantiy >= 4 AND MONTH(sale_date) = 11  AND YEAR(sale_date) = 2022

--Write a SQL query to calculate the total sales (total_sale) for each category.
SELECT category, SUM(total_sale) AS net_sale, COUNT(*) as total_orders
FROM SQL_Retail_Sales
GROUP BY category

--Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
SELECT  ROUND(AVG(age), 2) as avg_age
FROM SQL_Retail_Sales
WHERE category = 'Beauty'

--Write a SQL query to find all transactions where the total_sale is greater than 1000.
SELECT * 
FROM SQL_Retail_Sales
WHERE total_sale > 1000

--Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
SELECT 
    category,
    gender,
    COUNT(*) as total_trans
FROM SQL_Retail_Sales
GROUP BY category, gender
ORDER BY 2

--Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
SELECT AVG(sale_date), SUM(total_sale)
FROM SQL_Retail_Sales
GROUP BY MONTH(sale_date)
ORDER BY 2 DESC

--Write a SQL query to find the top 5 customers based on the highest total sales
SELECT TOP 5 
    customer_id, 
    SUM(total_sale) AS total_sales
FROM SQL_Retail_Sales
GROUP BY customer_id
ORDER BY total_sales DESC

--Write a SQL query to find the number of unique customers who purchased items from each category.
SELECT category, COUNT(DISTINCT(customer_id)) as cnt_unique_cs
FROM SQL_Retail_Sales
GROUP BY category
SELECT * FROM SQL_Retail_Sales
--Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)
SELECT 'Morning' AS Shift, COUNT(transactions_id) as total_orders  
FROM SQL_Retail_Sales
WHERE DATEPART(HOUR, sale_time) < 12
UNION
SELECT  'Afternoon' AS Shift, COUNT(transactions_id) as total_orders  
FROM SQL_Retail_Sales
WHERE DATEPART(HOUR, sale_time) BETWEEN 12 AND 17
UNION
SELECT 'Evening' AS Shift, COUNT(transactions_id) as total_orders  
FROM SQL_Retail_Sales
WHERE DATEPART(HOUR, sale_time) >17






