use ecommerce_analysis;
select
 category,
 count(distinct product_id) as
 total_products,
 round(
 avg(
 cast(
 replace(discount_percentage,'%',
 '')
 as decimal(5,2)
 )),2
 )as average_discount
 from amazon_products
 where discount_percentage regexp
 '^[0-9]+%'
 group by category
 order by average_discount desc;