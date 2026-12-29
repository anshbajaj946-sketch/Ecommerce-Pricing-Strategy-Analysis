use ecommerce_analysis;
select
product_id,
count(*) as duplicate_count
from amazon_products
group by product_id
having count(*)>1
order by duplicate_count desc;