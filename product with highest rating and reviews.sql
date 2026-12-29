use ecommerce_analysis;
select
product_id,
product_name,
rating, 
rating_count,
category
from amazon_products
where rating regexp '^[0-9]+([.]
[0-9]+)?$'
order by 
cast(rating as decimal(3,2))desc
limit 10;