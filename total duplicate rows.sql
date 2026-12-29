use ecommerce_analysis;
select
count(*) as
total_duplicate_rows
from amazon_products
where product_id in(
select product_id
from amazon_products
group by product_id
having count(*)>1);