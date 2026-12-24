USE maven_toys;

select * from stores;
select * from products;
select * from calendar;
select * from  inventory;
select * from sales;
 
-- Q1 How big is the business? Total transactions, units sold and the period covered by the data.
SELECT COUNT(*)        AS total_transactions,
       SUM(units)      AS total_units_sold,
       MIN(sale_date)  AS first_sale_date,
       MAX(sale_date)  AS last_sale_date
FROM sales;

-- Q2 How many stores do we run in each location type? (Tells us where the chain is concentrated.)
SELECT store_location,
       COUNT(*) AS num_stores
FROM stores
GROUP BY store_location
ORDER BY num_stores DESC;

-- Q3. How many store-product combinations are out of stock?
SELECT COUNT(*) AS out_of_stock FROM inventory WHERE stock_on_hand = 0;

-- Q4. How many products are in each category?
SELECT product_category, COUNT(*) AS products
FROM products GROUP BY product_category ORDER BY products DESC;

-- Q5. How many stores opened in 2012 or later?
SELECT COUNT(*) AS newer_stores FROM stores WHERE store_open_date >= '2012-01-01';

 -- Q6. Display the product name along with its sales units.
SELECT
    p.product_name,
    s.units
FROM sales s
INNER JOIN products p
ON s.product_id = p.product_id;

-- Q7.Find the total units sold for each product category.
SELECT p.product_category, SUM(s.units) AS total_units
FROM sales s
INNER JOIN products p
ON s.product_id = p.product_id
GROUP BY p.product_category;

-- Q8.Display the store name, product name and total units sold.
SELECT st.store_name, p.product_name, SUM(s.units) AS total_units
FROM sales s
INNER JOIN stores st
ON s.store_id = st.store_id
INNER JOIN products p
ON s.product_id = p.product_id
GROUP BY st.store_name, p.product_name;

-- Q9.Classify each sale transaction based on units sold.
-- Conditions:
-- More than 5 units = High Sales
-- Between 3 and 5 = Medium Sales
-- Less than 3 = Low Sales
SELECT sale_id, units, CASE
WHEN units > 5 THEN 'High Sales'
WHEN units BETWEEN 3 AND 5 THEN 'Medium Sales'
ELSE 'Low Sales'
END AS sales_category
FROM sales;

-- Q10.Find products whose selling price is greater than the average selling price of all products.
SELECT product_name, product_price FROM products
WHERE CAST(REPLACE(TRIM(product_price), '$', '') AS DECIMAL(10,2)) > ( SELECT AVG( CAST(REPLACE(TRIM(product_price), '$', '')
 AS DECIMAL(10,2)) ) FROM products );
 
 -- Q11.Find the total units sold by each store using a CTE.
WITH StoreSales AS ( SELECT store_id,
SUM(units) AS total_units FROM sales GROUP BY store_id ) SELECT
st.store_name,
ss.total_units
FROM StoreSales ss
INNER JOIN stores st
ON ss.store_id = st.store_id;

-- Q12.Rank sales transactions based on units sold, from highest to lowest.
SELECT sale_id, units, ROW_NUMBER() OVER( ORDER BY units DESC ) AS sales_rank
FROM sales;

-- Q13.Find the top 5 products based on total units sold.
WITH ProductSales AS ( SELECT p.product_name, SUM(s.units) AS total_units
FROM sales s
INNER JOIN products p
ON s.product_id = p.product_id
GROUP BY p.product_name ) SELECT product_name, total_units, RANK() OVER( ORDER BY total_units DESC ) AS product_rank
FROM ProductSales
ORDER BY product_rank
LIMIT 5;

-- Q14.Find the highest-selling product in each product category.
WITH ProductSales AS( SELECT
p.product_category,
p.product_name,
SUM(s.units) AS total_units
FROM sales s
INNER JOIN products p
ON s.product_id = p.product_id GROUP BY p.product_category, p.product_name ), RankedProducts AS ( SELECT product_category, product_name, total_units,
ROW_NUMBER() OVER(
PARTITION BY product_category
ORDER BY total_units DESC ) AS product_rank
FROM ProductSales ) SELECT *
FROM RankedProducts
WHERE product_rank = 1;

-- Q15.Find the total number of units sold by each city.
SELECT 
    st.store_city,
    SUM(s.units) AS total_units_sold
FROM sales s
INNER JOIN stores st
    ON s.store_id = st.store_id
GROUP BY st.store_city
ORDER BY total_units_sold DESC;