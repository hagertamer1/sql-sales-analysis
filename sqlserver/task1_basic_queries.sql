--Select the name and website of all accounts.
select name , website
from accounts

--Select the id and total amount (total_amt_usd) of all orders greater than 2000 USD.
select id,total_amt_usd
from orders
where total_amt_usd > 2000

--Select the first 10 accounts ordered by id in ascending order.
select  top 10 *
from accounts
order by ID

--Select all web events that happened on the channel 'facebook'.   We used where like
SELECT * 
FROM web_events 
WHERE channel LIKE '%facebook%';

--Select the id and standard_qty of all orders where the standard quantity is greater than 100.
select id , standard_qty
from orders
where standard_qty>100

--Select the 10 most recent web event[dbo].[account]s ordered by occurred_at in descending order.
select top 10 *
from web_events
order by occurred_at DESC

--Select all accounts whose name starts with the letter 'S'.
select *
from accounts
where name like '%S'

--Select all orders where the total amount in USD is between 1000 and 3000.
select *
from orders
where total_amt_usd between 1000 and 3000

--Select the id and channel of all web events that did not happen on 'facebook'.
select id,channel
from web_events
WHERE channel  not LIKE '%facebook%';

--Select the id and name of the last 5 accounts.
select top 5 id , name 
from accounts
order by id DESC

--Select all orders where poster_qty equals 0.
select *
from orders
where poster_qty=0

--Select all web events that happened before '2020-01-01'.
select *
from web_events
where occurred_at <  '2020-01-01'

--Select the id and name of all sales reps that belong to region_id = 1.

SELECT id, name
FROM sales_reps
WHERE CAST(CAST(region_id AS VARCHAR(50)) AS INT) = 1;

--Select all orders where gloss_amt_usd is greater than standard_amt_usd.
select *
from orders
where gloss_amt_usd > standard_amt_usd 

--Select the id, account_id, and total_amt_usd of the top 5 highest value orders.

Select Top 5 id, account_id, total_amt_usd
from orders
order by total_amt_usd DESC


