USE coffeeshop_db;

-- =========================================================
-- BASICS PRACTICE
-- Instructions: Answer each prompt by writing a SELECT query
-- directly below it. Keep your work; you'll submit this file.
-- =========================================================

-- Q1) List all products (show product name and price), sorted by price descending.
select name, price 
from products 
order by price desc;

-- Q2) Show all customers who live in the city of 'Lihue'.
select * from customers where city = 'Lihue';

-- Q3) Return the first 5 orders by earliest order_datetime (order_id, order_datetime).
describe orders;
select * from orders order by order_datetime;

-- Q4) Find all products with the word 'Latte' in the name.
select * from products where name like '%Latte%';

-- Q5) Show distinct payment methods used in the dataset.
describe orders;
select distinct(payment_method) from orders;

-- Q6) For each store, list its name and city/state (one row per store).
select * from stores;
select name, city, state from stores;

-- Q7) From orders, show order_id, status, and a computed column total_items that counts how many items are in each order.
-- This query cannot be completed because there is not 'items_quantity' nor 'item_id' column in orders table that helps us to figure out the total_items with count()
describe orders;
-- 'describe orders;' only returns order_id, customer_id, store_id, order_datetime, status, and payment_method.

-- Q8) Show orders placed on '2025-09-04' (any time that day).
select * from orders;
select * from orders where order_datetime like "2025-09-04%";

-- Q9) Return the top 3 most expensive products (price, name).
select * from products order by price desc limit 3;

-- Q10) Show customer full names as a single column 'customer_name' in the format "Last, First".
select customer_id, concat(last_name, ', ', first_name) as customer_name, email, city, state from customers;