use ecommerce_analysis;
select 
rating,
count(distinct product_id) as 
total_products
from amazon_products
where rating regexp'^[0-9]+([.]
[0-9]+)?$'
group by rating
order by cast(rating as
decimal(3,2)) desc;