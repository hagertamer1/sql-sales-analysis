-- Q1. Show all customers who do not have a website registered.
SELECT id, name
FROM accounts
WHERE website IS NULL;

-- Q2. Retrieve all orders where one product quantity is more than double another.
SELECT *
FROM orders
WHERE standard_qty > 2 * gloss_qty  OR standard_qty > 2 * poster_qty
   OR gloss_qty > 2 * standard_qty  OR gloss_qty > 2 * poster_qty
   OR poster_qty > 2 * standard_qty OR poster_qty > 2 * gloss_qty;

-- Q3. List all customers whose names contain more than one word.
SELECT id, name
FROM accounts
WHERE name LIKE '% %';

-- Q4. Number of orders per customer, only customers with more than 2 orders.
SELECT account_id, COUNT(id) AS total_orders
FROM orders
GROUP BY account_id
HAVING COUNT(id) > 2;

-- Q5. Average sales amount handled by each sales representative.
SELECT s.id,cast(s.name as nvarchar(500)), AVG(o.total_amt_usd) AS avg_sales
FROM sales_reps s
JOIN accounts a ON s.id = a.sales_rep_id
JOIN orders o ON a.id = o.account_id
GROUP BY s.id, cast(s.name as nvarchar(500));

-- Q6. Total number of customers in each region.
SELECT r.id, cast(r.name as nvarchar(500)), COUNT(a.id) AS total_customers
FROM region r
JOIN sales_reps s ON r.id = TRY_CAST(CAST(s.region_id AS VARCHAR(50)) AS INT)
JOIN accounts a ON s.id = a.sales_rep_id
GROUP BY r.id, cast(r.name as nvarchar(500));

-- Q7. Total sales of each product type per customer, where the total exceeds 10000.
SELECT account_id,
       SUM(standard_amt_usd) AS total_standard,
       SUM(gloss_amt_usd) AS total_gloss,
       SUM(poster_amt_usd) AS total_poster
FROM orders
GROUP BY account_id
HAVING SUM(total_amt_usd) > 10000;

-- Q8. All customers with the names of their assigned regions.
SELECT a.name AS customer_name, r.name AS region_name
FROM accounts a
JOIN sales_reps s ON s.id = a.sales_rep_id
JOIN region r ON r.id = TRY_CAST(CAST(s.region_id AS VARCHAR(50)) AS INT)

-- Q9. All orders with the marketing channels of the same customer's web events.
SELECT DISTINCT o.id AS order_id, o.account_id, we.channel
FROM orders o
LEFT JOIN web_events we ON o.account_id = we.account_id
ORDER BY o.id;

-- Q10. Sales representatives responsible for more than one customer.
SELECT s.id, cast(s.name as nvarchar(500)), COUNT(a.id) AS customer_count
FROM sales_reps s
JOIN accounts a ON s.id = a.sales_rep_id
GROUP BY s.id,cast(s.name as nvarchar(500))
HAVING COUNT(a.id) > 1;

-- Q11. Top three regions by number of customers.
SELECT TOP 3 r.id, cast(r.name as nvarchar(500)), COUNT(a.id) AS customer_count
FROM region r
JOIN sales_reps s ON r.id = TRY_CAST(CAST(s.region_id AS VARCHAR(50)) AS INT)
JOIN accounts a ON s.id = a.sales_rep_id
GROUP BY r.id,cast(r.name as nvarchar(500))
ORDER BY customer_count DESC;

-- Q12. Number of web events per day in January 2014.
SELECT CAST(occurred_at AS DATE) AS event_date, COUNT(id) AS total_events
FROM web_events
WHERE occurred_at >= '2014-01-01' AND occurred_at < '2014-02-01'
GROUP BY CAST(occurred_at AS DATE)
ORDER BY event_date;

-- Q13. Total sales value by quarter.
SELECT YEAR(occurred_at) AS [year],
       DATEPART(quarter, occurred_at) AS [quarter],
       SUM(total_amt_usd) AS total_sales
FROM orders
GROUP BY YEAR(occurred_at), DATEPART(quarter, occurred_at)
ORDER BY [year], [quarter];

-- Q14. Number of orders for each month in 2014.
SELECT MONTH(occurred_at) AS [month], COUNT(id) AS total_orders
FROM orders
WHERE occurred_at >= '2014-01-01' AND occurred_at < '2015-01-01'
GROUP BY MONTH(occurred_at)
ORDER BY [month];

-- Q15. Top five marketing channels by number of web events.
SELECT TOP 5 channel, COUNT(id) AS total_events
FROM web_events
GROUP BY channel
ORDER BY total_events DESC;

-- Q16. Customers with an order where one product quantity was higher than the others.
SELECT DISTINCT a.id, cast(a.name as nvarchar(500))
FROM accounts a
JOIN orders o ON a.id = o.account_id
WHERE (o.standard_qty > o.gloss_qty AND o.standard_qty > o.poster_qty)
   OR (o.gloss_qty > o.standard_qty AND o.gloss_qty > o.poster_qty)
   OR (o.poster_qty > o.standard_qty AND o.poster_qty > o.gloss_qty);

-- Q17. Top three regions by total sales value.
SELECT TOP 3 cast(r.name as nvarchar(500)) AS region_name, SUM(o.total_amt_usd) AS total_sales
FROM region r
JOIN sales_reps s ON r.id = TRY_CAST(CAST(s.region_id AS VARCHAR(50)) AS INT)
JOIN accounts a ON s.id = a.sales_rep_id
JOIN orders o ON a.id = o.account_id
GROUP BY cast(r.name as nvarchar(500))
ORDER BY total_sales DESC;



-- Q18. Compare regions by number of customers and total sales value.
SELECT cast(r.name as nvarchar(500)) AS region_name,
       COUNT(DISTINCT a.id) AS customer_count,
       SUM(o.total_amt_usd) AS total_sales
FROM region r
LEFT JOIN sales_reps s ON r.id =TRY_CAST(CAST(s.region_id AS VARCHAR(50)) AS INT)
LEFT JOIN accounts a ON s.id = a.sales_rep_id
LEFT JOIN orders o ON a.id = o.account_id
GROUP BY cast(r.name as nvarchar(500))
ORDER BY total_sales DESC;

-- Q19. First and last order date for each customer.
SELECT a.id, cast(a.name as nvarchar(500)),
       MIN(o.occurred_at) AS first_order,
       MAX(o.occurred_at) AS last_order
FROM accounts a
LEFT JOIN orders o ON a.id = o.account_id
GROUP BY a.id,cast(a.name as nvarchar(500));
