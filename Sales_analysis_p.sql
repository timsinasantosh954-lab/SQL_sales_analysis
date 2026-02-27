CREATE TABLE transactions (
    transactions_id INT ,
    sale_date DATE NOT NULL,
    sale_time TIME NOT NULL,
    customer_id INT NOT NULL,
    gender VARCHAR(10),
    age INT,
    category VARCHAR(100),
    quantity INT,
    price_per_unit DECIMAL(10,2),
    cogs DECIMAL(10,2),
    total_sale DECIMAL(10,2)
);

Select *from transactions

-- Checking the Null values
SELECT COUNT(*) AS rows_with_nulls
FROM transactions
WHERE transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR quantity IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;



   DELETE FROM transactions
WHERE transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR quantity IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;
-- Data Exploration
-- how many sales we have?
 __ Data Exploration 
Select count(*) from transactions

--How many customer
SELECT COUNT(customer_id) AS total_customers
FROM transactions;


-- Data Analysis and Business key Problems and Answer

--Write a SQL query to retrieve all columns for sales made on '2022-11-05'.
Select *from transactions
where   sale_date='2022-11-05'

--Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022.
Select *from transactions where  category='Clothing' and quantity>2 
AND sale_date BETWEEN '2022-11-01' AND '2022-11-30'; 
--Write a SQL query to calculate the total sales (total_sale) for each category.
Select category, Sum(total_sale) as Total_sales
from 
Transactions
group by category


--Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

select  category,avg(age) as Avera_age_of_customer
from Transactions where category='Beauty'
group by  category

SELECT AVG(age) AS average_age
FROM transactions
WHERE category = 'Beauty';



--Write a SQL query to find all transactions where the total_sale is greater than 1000.

Select * from transactions where total_sale>1000;

--Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
Select gender, category, count(transactions_id) as Total_transaction
from transactions
Group by gender, category

--Write a SQL query to calculate the average sale for each month. Find out best selling month in each year.

Select Extract( Month from sale_date) as Month,
Avg(total_sale) as Average_sale
from transactions
group by Extract( Month from sale_date);

-- best selling month in each year

SELECT year, month, total_sales
FROM (
    SELECT 
        EXTRACT(YEAR FROM sale_date) AS year,
        EXTRACT(MONTH FROM sale_date) AS month,
        SUM(total_sale) AS total_sales,
        ROW_NUMBER() OVER (
            PARTITION BY EXTRACT(YEAR FROM sale_date)
            ORDER BY SUM(total_sale) DESC
        ) AS row_num
    FROM transactions
    GROUP BY 
        EXTRACT(YEAR FROM sale_date),
        EXTRACT(MONTH FROM sale_date)
) ranked_months
WHERE row_num = 1;

--Write a SQL query to find the top 5 customers based on the highest total sales.
Select customer_id, sum(total_sale) as Total_sales
from transactions
group by customer_id 
order by total_sales Desc
limit 5;


--Write a SQL query to find the number of unique customers who purchased items from each category.
Select category, Count( Distinct customer_id) as unique_c
from transactions
group by category ;

 

--Write a SQL query to create each shift and number of orders (Example: Morning <=12, Afternoon Between 12 & 17, Evening >17).
SELECT 
    CASE 
        WHEN EXTRACT(HOUR FROM sale_time) <= 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM sale_time) > 12 
             AND EXTRACT(HOUR FROM sale_time) <= 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(*) AS number_of_orders
FROM transactions
GROUP BY shift
ORDER BY shift;
