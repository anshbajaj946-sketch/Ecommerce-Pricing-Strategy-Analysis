use ecommerce_analysis;
select
product_id,
product_name,
actual_price,
discounted_price,
discount_percentage
from amazon_products
where discount_percentage regexp
'^[0-9]+%'
order by 
cast(
replace(discount_percentage,'%',
'')
as decimal(5,2)
) desc
limit 10;