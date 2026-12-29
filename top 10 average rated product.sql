select
product_id,
product_name,
max(cast(rating as
decimal(3,2))) as avg_rating
from amazon_products
where rating regexp'^[0-9]+(\\.
[0-9]+)?$'
group by  product_id,product_name
order by avg_rating desc
limit 10;