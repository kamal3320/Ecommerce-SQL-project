-- E-Commerce Sales & Customer Analysis
-- SQL Portfolio Project
-- Total 20 Business Questions


create database ecommerce;
use ecommerce;


#Question 1: Total orders

select count(*) as total_orders
from orders;

#Question 2: Total customers

select count(*) as total_cus 
from customers;

#Question 3 — Customer Geographic Analysis

select count(distinct city) from customers;

#Question 4 — Product & Category Analysis

select count(product_id) as total_products,
count(distinct category) as uniq_category
from products;


#Question 5 — Total Quantity Sold

select sum(quantity) as total_quantity
from orders;


#Question 6 — Total Sales Revenue

select round(sum(orders.quantity*products.price),2) as total_sales
from orders
join products
using(product_id);


#Question 7 — Payment Method Analysis

select count(order_id) as total_orders,
payment_method
from orders
group by payment_method;

#Question 8 — City Wise Customer Analysis

select count(customer_id) as totalcustomers,
city
from customers
group by city;


#Question 9 — Category Wise Revenue Analysis

select sum(orders.quantity*products.price) as category_wise_sales,
products.category
from orders
join products
using(product_id)
group by products.category;


#Question 10 — Top 5 Best-Selling Products

select products.product_name, sum(orders.quantity) as total_quantity
from orders
join products
using(product_id)
group by products.product_name
order by sum(orders.quantity) desc
limit 5;


#Question 11 — Monthly Revenue Analysis

select year(orders.order_date) as order_year,
month(orders.order_date) as month_order,
sum(orders.quantity*products.price) as total_revenue
from orders
join products 
using(product_id)
group by month(orders.order_date), year(orders.order_date)
order by total_revenue desc;


#Question 12 — Year-Wise Revenue Comparison

select year(orders.order_date) as year_order,
sum(orders.quantity*products.price) as total_revenue
from orders
join products
using(product_id)
group by year(orders.order_date)
order by total_revenue desc;


#Question 13 — Average Order Quantity Analysis

select avg(quantity) as average_order_quan
from orders;

#Question 14 — Top 10 Customers by Spending

select customers.customer_name as customer_name,
sum(orders.quantity*products.price) as total_spending
from customers
join orders
using(customer_id)
join products
using(product_id)
group by customers.customer_name, customers.customer_id
order by total_spending desc
limit 10;

#Question 15 — Repeat Customer Analysis

select customers.customer_name as repeat_customer, 
count(orders.order_id) as total_orders
from customers
join orders
using(customer_id)
group by customers.customer_name, customers.customer_id
having total_orders > 1
order by total_orders desc;

#Question 16 — Customers Who Never Ordered

select customers.customer_name as inactive_customer, 
count(orders.order_id) as total_orders
from customers
left join orders
using(customer_id)
where orders.order_id is null
group by customers.customer_name, customers.customer_id;


#Question 17 — Products Never Sold

select products.product_name,
products.product_id , orders.order_id
from products
left join orders
using(product_id)
where orders.order_id is null;


#Question 18 — City Wise Highest Revenue Category

with city_category_revenue as (select customers.city, products.category,
sum(orders.quantity*products.price) as total_revenue
from customers
join orders
using(customer_id)
join products
using(product_id)
group by customers.city, products.category)
select city, category, total_revenue
from city_category_revenue c1
where total_revenue = ( 
select max(c2.total_revenue)
from city_category_revenue c2
where c2.city = c1.city)
order by city;

#Question 19 — Monthly Revenue Ranking

with monthly_revenue as (select year(orders.order_date) as year_order,
month(orders.order_date) as month_order,
sum(orders.quantity*products.price) as total_revenue
from orders
join products
using(product_id)
group by year(orders.order_date), month(orders.order_date)
)
select year_order, month_order, total_revenue,
rank() over (order by total_revenue desc) as revenue_rank
from monthly_revenue;


#Question 20. Customer Segmentation by Spending

select customers.customer_name, 
sum(orders.quantity*products.price) as total_spending,
case
when sum(orders.quantity*products.price) > 50000 then 'High Value'
when sum(orders.quantity*products.price) >= 20000 then 'Medium Value'
else 'Low Value'
end as customer_segment
from customers
join orders
using(customer_id)
join products
using(product_id)
group by customers.customer_id, customers.customer_name
order by total_spending desc;

