use ecommerce_analysis;
select
product_id,
product_name,
rating,
rating_count
from amazon_products
where rating_count regexp
'^[0-9,]+$'
order by
cast(replace(rating_count,
',','') as unsigned) desc
limit 10;