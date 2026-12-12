-- List all accounts whose name starts with 'A', ordered alphabetically.
SELECT * 
FROM accounts 
WHERE name LIKE 'A%'
ORDER BY cast(name as VARCHAR(255)) ASC;

--Show the top 5 most expensive orders (by total_amt_usd).
SELECT TOP 5 * 
FROM orders
ORDER BY total_amt_usd DESC;

-- Find all orders where poster_qty is greater than both standard_qty and gloss_qty.
SELECT * 
FROM orders
WHERE poster_qty > standard_qty AND poster_qty > gloss_qty;

-- List all web events that happened on the channel 'linkedin' before 2021.
SELECT * 
FROM web_events
WHERE channel LIKE '%linkedin%' AND occurred_at < '2021-01-01';

--. Show the total number of orders placed by each account (grouped by account_id).
SELECT account_id, COUNT(id) AS total_orders
FROM orders
GROUP BY account_id;

-- Show the total revenue (sum of total_amt_usd) for each account_id.
SELECT account_id, SUM(total_amt_usd) AS total_revenue
FROM orders
GROUP BY account_id;

-- Find accounts that have placed more than 5 orders.
SELECT account_id, COUNT(id) AS total_orders
FROM orders
GROUP BY account_id
HAVING COUNT(id) > 5;

-- Find accounts whose total revenue (sum of total_amt_usd) is greater than 20,000 USD.
SELECT a.id,  CAST(a.name AS NVARCHAR(500)) , SUM(o.total_amt_usd) AS total_revenue
FROM accounts a
JOIN orders o ON a.id = o.account_id
GROUP BY a.id, cast(a.name as NVARCHAR(500))
HAVING SUM(o.total_amt_usd) > 20000;

-- For each sales_rep_id, count how many accounts they manage.
SELECT sales_rep_id, COUNT(id) AS total_accounts
FROM accounts
GROUP BY sales_rep_id;

--. For each region, count how many sales reps are in that region.
SELECT r.id , CAST(r.name AS NVARCHAR(500)) , COUNT(sr.id) AS total_sales_rep
FROM sales_reps sr
JOIN region r ON r.id = TRY_CAST(CAST(sr.region_id AS VARCHAR(50)) AS INT)
GROUP BY r.id, CAST(r.name AS NVARCHAR(500));

--. For each account, show the earliest order date (MIN) and the latest order date (MAX).
SELECT account_id, MIN(occurred_at) AS min_date, MAX(occurred_at) AS max_date
FROM orders
GROUP BY account_id;

--. Find the average order value (AVG total_amt_usd) for each account, but only return accounts with an average above 2000 USD.
SELECT account_id, AVG(total_amt_usd) AS avg_total_amt_usd
FROM orders
GROUP BY account_id
HAVING AVG(total_amt_usd) > 2000;

-- Find which channel (from web_events) has the highest number of events.
SELECT TOP 1 channel, COUNT(id) AS total_events
FROM web_events
GROUP BY channel
ORDER BY total_events DESC;

--For each account, show how many web events they had on 'facebook'. Only include accounts with more than 10 facebook events.
SELECT account_id, COUNT(id) AS facebook_events
FROM web_events
WHERE channel LIKE 'facebook'
GROUP BY account_id
HAVING COUNT(id) > 10;

--Show the region name and the total revenue generated from all orders in that region. Only include regions with revenue above 50,000 USD.
SELECT CAST(r.name AS VARCHAR(255)) AS name,
       SUM(o.total_amt_usd) AS total_revenue
FROM region r
JOIN sales_reps s ON r.id = CAST(CAST(s.region_id AS VARCHAR(20)) AS INT)
JOIN accounts a ON s.id = a.sales_rep_id
JOIN orders o ON a.id = o.account_id
GROUP BY CAST(r.name AS VARCHAR(255))
HAVING SUM(o.total_amt_usd) > 50000;


