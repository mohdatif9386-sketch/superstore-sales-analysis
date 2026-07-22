create database sales_db;
use sales_db;


-- : Basic Analysis

select * from sales;

-- total sales
select sum(sales) 
from sales;

-- Total Orders
select 
	count(distinct(`order id`)) as total_order
from sales;

-- Total Unique Customers
select
	count(distinct(`customer name`)) as total_unique_customer
from sales;

-- Average Order Value
select 
	sum(sales) / count(distinct `order id`) as average_order_value
from sales;

-- Formula: Total Sales ÷ Total Unique Orders

-- Total Products
select 
	count(distinct `product name`)
from sales;


-- : Product Analysis

-- Top 10 Products by Sales
select `product name`, sum(sales) as total_sales
from sales
group by `product name`
order by total_sales desc
limit 10;

-- Top-performing Category
select 
	`category`, sum(sales) as total
from sales
group by `category`
order by total desc
limit 1;

-- Sub-Category-wise Sales
select 
	`Sub-Category`, sum(sales) as total_sale
from sales
group by `Sub-Category`;

-- Top 10 Sub-Categories
select 
	`Sub-Category`, sum(sales) as total_sale
from sales
group by `Sub-Category`
order by total_sale desc
limit 10;

-- Category + Region Sales
select 
	`category`,
    `region`,
    sum(sales) as total_sale
from sales
group by `category`, `region`
order by total_sale desc;


-- : -- : -- : Customer Analysis : -- : -- : --

-- Top 10 Customers by Sales
select 
	`customer name`, 
    sum(sales) as total_sale
from sales
group by `customer name`
order by total_sale desc
limit 10;

-- Customer-wise Sales
select 
	`customer name`, 
	sum(sales) as total_sale
from sales
group by `customer name`;

-- Customer id by Segment
select 
	`segment`, 
    count(distinct `customer id`) as total_customer
from sales
group by `segment`
order by total_customer desc;

-- Top Customer in Each Segment
-- pass


-- : -- : -- : Geographic Analysis : -- : -- : --

-- Region-wise Sales
select 
	`region`, 
    sum(sales) as total_sale
from sales
group by `region`
order by total_sale desc;

-- Top 10 States wise sales
select 
	`state`,
    sum(Sales) as total_sale
from sales
group by `state`
order by total_sale desc
limit 10;

-- Top 10 Cities wise sales
select 
	`city`,
    sum(sales) as total_Sale
from sales
group by `city`
order by total_sale desc
limit 10;

-- Lowest-performing States
select 
	`state`,
    sum(sales) as low_performance
from sales
group by `state`
order by low_performance asc
limit 10;

-- State + Category Analysis
select 
	`state`, 
    `category`, 
    sum(sales) as total_sale
from sales
group by `state`, `category`
order by total_sale desc;


-- : -- : -- : Shipping Analysis : -- : -- : --

select * from sales;

-- most used ship mode
select `ship mode`, count(*) as order_count
from sales
group by `ship mode`
order by order_count desc;

-- Average Shipping Time
select 
	avg(datediff(`ship date`, `order date`)) as avg_shipping_time
from sales;
-- Average Shipping Time

SELECT 
    AVG(DATEDIFF(`Ship Date`, `Order Date`)) AS Average_Shipping_Days
FROM sales;

SELECT 
    AVG(
        DATEDIFF(
            STR_TO_DATE(`Ship Date`, '%d/%m/%Y'),
            STR_TO_DATE(`Order Date`, '%d/%m/%Y')
        )
    ) AS Average_Shipping_Days
FROM sales;



-- -- Shipping Time by Ship Mode
SELECT
    `Ship Mode`,
    AVG(DATEDIFF(`Ship Date`, `Order Date`)) AS Average_Shipping_Days
FROM sales
GROUP BY `Ship Mode`
ORDER BY Average_Shipping_Days ASC;

-- -- Region-wise Shipping Performance

SELECT
    Region,
    AVG(DATEDIFF(`Ship Date`, `Order Date`)) AS Average_Shipping_Days
FROM sales
GROUP BY Region
ORDER BY Average_Shipping_Days ASC;


SELECT 
    `Order Date`,
    `Ship Date`
FROM sales
LIMIT 10;

