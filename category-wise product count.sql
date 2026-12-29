select
category,
count(*) as total_products
from amazon_products
group by category
order by total_products desc;