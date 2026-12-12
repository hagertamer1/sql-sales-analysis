-- List all accounts whose name starts with 'A', ordered alphabetically.
select *
from accounts
where name like 'A%'
order by name ASC

--Show the top 5 most expensive orders (by total_amt_usd).
select * 
from orders
order by total_amt_usd DESC
limit 5  

-- Find all orders where poster_qty is greater than both standard_qty and gloss_qty.

select * 
from orders
where poster_qty > standard_qty and  poster_qty > gloss_qty 

-- List all web events that happened on the channel 'linkedin' before 2021.
select *
from web_events
where channel LIKE '%linkedin%' and occurred_at < '2021-01-01'

--. Show the total number of orders placed by each account (grouped by account_id).

select account_id , count(id) as total_orders
from orders
group by account_id

-- Show the total revenue (sum of total_amt_usd) for each account_id.
select account_id , sum(total_amt_usd) as total_revenue
from orders
group by account_id

-- Find accounts that have placed more than 5 orders.
select account_id , count(id) as total_orders
from orders
group by account_id
having  count(id) > 5


-- Find accounts whose total revenue (sum of total_amt_usd) is greater than 20,000 USD
select a.id , a.name , sum(o.total_amt_usd) as total_revenue
from accounts a join orders o on a.id = o.account_id
group by 1,2
having sum(o.total_amt_usd) > 20000

-- For each sales_rep_id, count how many accounts they manage.
select sales_rep_id, count(id) 
from accounts 
group by 1

--. For each region, count how many sales reps are in that region.
select r.id , r.name , count(sr.id) as total_sales_rep
from sales_reps sr join region r on  r.id = cast(sr.region_id as int) 
group by 1,2

--. For each account, show the earliest order date (MIN) and the latest 
select account_id , min(occurred_at) as min_date , max(occurred_at) as max_date
from orders
group by 1

--. Find the average order value (AVG total_amt_usd) for each account, but only return accounts with an average above 2000 USD.

select account_id , avg(total_amt_usd) as  avg_total_amt_usd
from orders
group by 1
having  avg(total_amt_usd) > 2000

-- Find which channel (from web_events) has the highest number of events.
select channel , count(id) as total_events
from web_events
group by 1
order by total_events desc
limit 1

--For each account, show how many web events they had on 'facebook'. Only include accounts with more than 10 facebook events.

select account_id , count(id) as facebook_events
from web_events
where channel like 'facebook'
group by 1
having count(id) > 10 

--Show the region name and the total revenue generated from all orders in that region. Only include regions with revenue above 50,000 USD.

SELECT r.name , SUM(o.total_amt_usd) AS total_revenue 
FROM region r 
JOIN sales_reps s ON r.id = cast(s.region_id as int) 
JOIN accounts a ON s.id = a.sales_rep_id 
JOIN orders o ON a.id = o.account_id 
GROUP BY r.name 
HAVING SUM(o.total_amt_usd) > 50000;