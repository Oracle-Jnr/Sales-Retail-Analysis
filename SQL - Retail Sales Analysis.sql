--Nwobodo Cukwuebuka

--creting the database named SalesRetail
CREATE DATABASE SalesRetail;

--viewing the first 10 rows of the dataset to familirise with the data
SELECT TOP 10 *
FROM [RetailSalesTb ];

--Correcting the column name quantiy as it was wrongly spelt
EXEC sp_rename
'[RetailSalesTb ].quantiy',
'quantity', 'COLUMN'

----checking for null values
SELECT *
FROM[dbo].[RetailSalesTb ]
WHERE total_sale IS NULL

--deleting the null values
DELETE FROM [RetailSalesTb ]
WHERE age IS NULL OR quantity IS NULL

--1. Write a SQL query to retrieve all columns for sales made on '2022-11-05'
SELECT *
FROM [RetailSalesTb ]
WHERE sale_date = '2022-11-05';

--2. Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022
SELECT *
FROM [RetailSalesTb ]
WHERE category ='clothing' AND quantity >4 AND sale_date BETWEEN  '2022-11-01' AND '2022-11-30'

--3. Write a SQL query to calculate the total sales (total_sale) for each category
SELECT category, SUM(total_sale) AS Total
FROM [RetailSalesTb ]
GROUP BY category;

--4. Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
SELECT category, AVG(age) AS Avg_Age
FROM [RetailSalesTb ]
GROUP BY category
HAVING category = 'Beauty';

--5. Write a SQL query to find all transactions where the total_sale is greater than 1000
SELECT *
FROM [RetailSalesTb ]
WHERE total_sale >1000;

--6.  Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category
SELECT category, gender, COUNT(transactions_id) AS 'No of transactions'
FROM [RetailSalesTb ]
GROUP BY category, gender

--7. Write a SQL query to calculate the average sale for each month. Find out best-selling month in each year
SELECT YEAR(sale_date) AS Year,
	MONTH (sale_date) AS Month,
	AVG(total_sale) AS Avg_sales,
	SUM(total_sale) AS total,
	RANK() OVER (PARTITION BY YEAR(sale_date) ORDER BY AVG(total_sale)DESC)  AS sales_rank
FROM [RetailSalesTb ]
GROUP BY  YEAR(sale_date), MONTH (sale_date)
ORDER BY Year, Month

--8. Write a SQL query to find the top 5 customers based on the highest total sales
SELECT TOP 5 customer_id, SUM(total_sale) AS 'Hightest sales'
FROM [RetailSalesTb ]
GROUP BY customer_id
ORDER BY SUM(total_sale) DESC;

--9. Write a SQL query to find the number of unique customers who purchased items from each category.
SELECT COUNT (DISTINCT customer_id) AS 'No of customer' , category
FROM [RetailSalesTb ]
GROUP BY category

--10.  Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)
SELECT
	CASE
	WHEN sale_time <'12:00:00' THEN 'Morining'
	WHEN sale_time BETWEEN '12:00:00' AND '17:00:00' THEN 'Afternoon'
	ELSE 'Evening'
	END AS Shift,
	COUNT(*) AS 'No of orders'
FROM [RetailSalesTb ]
GROUP BY CASE
	WHEN sale_time <'12:00:00' THEN 'Morining'
	WHEN sale_time BETWEEN '12:00:00' AND '17:00:00' THEN 'Afternoon'
	ELSE 'Evening'
	END;