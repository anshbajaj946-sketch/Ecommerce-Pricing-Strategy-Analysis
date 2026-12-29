use ecommerce_analysis;
select 
product_id,
product_name,
max(cast(rating as
decimal(3,2))) as highest_rating
from amazon_products
where rating regexp '^[0-9]+(\\.
[0-9]+)?$'
group by product_id,product_name
order by highest_rating desc
limit 10;