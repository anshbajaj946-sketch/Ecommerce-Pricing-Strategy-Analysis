use ecommerce_analysis;
select count(*) as 
unique_product_ids
from(
select product_id
from amazon_products
group by product_id
having count(*)=1
) as unique_products;