create database global_electronics;
use global_electronics;

SELECT order_date, delivery_date
FROM sales_clean
LIMIT 5;

ALTER TABLE sales_clean
ADD COLUMN order_date_dt DATE,
ADD COLUMN delivery_date_dt DATE;

select count(*) from sales_clean
where delivery_date is null;

-- 1
select count(distinct order_number) as total_orders
from sales_clean;

-- 2
select sum(quantity) as total_quantity 
from sales_clean;

-- 3
select category, count(*) as total_products
from products_clean
group by(category);

-- 4
select subcategory, count(*) as total_products
from products_clean
group by(subcategory);

-- 5
select category,
sum(quantity*unit_price_usd) as Revenue_usd
from sales_clean s
join products_clean p on s.productkey = p.productkey
group by(category)
order by(Revenue_usd) desc
limit 5;

-- 6
select country,
sum(quantity*unit_price_usd) as revenue_usd
from sales_clean s
join customers_clean cc on s.customerkey=cc.customerkey
join products_clean pc on pc.productkey = s.productkey
group by country
order by(revenue_usd) desc;

-- 7
select year(order_date) as years,
sum(quantity*unit_price_usd) as revenue_usd
from sales_clean s
join products_clean pc on s.productkey=pc.productkey
group by years
order by years;

-- 8
select Age_Group,
sum(quantity*unit_price_usd) as revenue_usd
from sales_clean s
join customers_clean cc on s.customerkey=cc.customerkey
join products_clean pc on s.productkey=pc.productkey
group by(Age_Group)
order by revenue_usd desc;

-- 9
select product_name, count(product_name),
sum(quantity) as total_quantity
from sales_clean s
join products_clean pc on s.productkey=pc.productkey
group by(product_name)
order by (total_quantity) desc 
limit 10 ;

-- 10
select country, count(Distinct order_number) as ons
from customers_clean as cc
join sales_clean s on s.customerkey=cc.customerkey
group by country 
order by ons desc
;

-- 11
select country,
sum(quantity) as total_quantity_sold
from sales_clean s
join stores_clean stc on s.storekey= stc.storekey
group by country 
order by total_quantity_sold desc;

-- Advance Queries

-- 1
select date_format(order_date, '%Y-%M') as months,
sum(quantity) as q
from sales_clean 
group by(months)
;

-- 2
select 
AVG(datediff(delivery_date, order_date)) as delivery_days
from sales_clean
where delivery_date;

-- 3
select country,
avg(datediff(delivery_date, order_date)) as avg_delivery_days
from sales_clean s
join customers_clean cc on s.customerkey=cc.customerkey
group by(country);

-- 4
select category,
sum((unit_price_usd - unit_cost_usd)*quantity) as profit 
from sales_clean s
join products_clean pc
on s.productkey=pc.productkey
group by(category)
order by profit desc
;

-- 5
select customerkey,
count(distinct order_number) as oc
from sales_clean 
group by customerkey 
having oc> 5
order by oc desc;

-- 6
select country,
count(distinct order_number) as total_order_number,
sum(quantity) as total_quantity
from sales_clean s
join stores_clean sc
on s.storekey=sc.storekey
group by country
order by total_quantity desc;

-- 1
select count(distinct order_number) as total_count,
sum(quantity) as total_quantity
from sales_clean;

-- 2
select * from (select product_name,
category,
sum(quantity) as total_qt,
rank() over(partition by category order by sum(quantity) desc) as rnk
from sales_clean s
join products_clean pc
on s.productkey=pc.productkey
group by pc.category, pc.product_name ) t
where rnk<=3;

-- 3
select * from 
sales_clean
where delivery_date < order_date;

-- 4 Customer(country)
select country, (category) as cat,
sum((pc.unit_price_usd - pc.unit_cost_usd) * s.quantity) as profit_usd
-- rank() over(partition by category order by sum((pc.unit_price_usd - pc.unit_cost_usd) * s.quantity)) as rnk
from sales_clean s
join customers_clean cc
on s.customerkey=cc.customerkey
join products_clean pc
on s.productkey=pc.productkey
group by country, cat
order by profit_usd desc;

-- 5 store (country)
SELECT
    st.country,
    p.category,
    SUM((p.unit_price_usd - p.unit_cost_usd) * s.quantity) AS profit
FROM sales_clean s
JOIN products_clean p ON s.productkey = p.productkey
JOIN stores_clean st ON s.storekey = st.storekey
GROUP BY st.country, p.category
ORDER BY profit DESC;

















