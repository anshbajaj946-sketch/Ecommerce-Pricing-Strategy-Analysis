use ecommerce_analysis;
select count(*) as total_rows,
count(distinct product_id) as 
unique_products,
count(*)-count(distinct
product_id) as extra_rows
from amazon_products;