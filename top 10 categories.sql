select 
category,
count(distinct product_id) as
unique_products
from amazon_products
group by category
order by unique_products desc
limit 10;