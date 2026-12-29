use ecommerce_analysis;
select
count(*) as
total_unrated_products
from amazon_products
where rating is null
or rating ='';