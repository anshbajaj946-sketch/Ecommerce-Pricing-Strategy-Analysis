use ecommerce_analysis;
select
count(*) as 
products_with_duplicates
from(
select product_id
from amazon_products 
group by product_id
having count(*)>1
) as duplicates;