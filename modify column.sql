use ecommerce_analysis;
alter table amazon_products
modify column discounted_price
text;
alter table amazon_products
modify column actual_price text;
alter table amazon_products
modify column discount_percentage
text;
alter table amazon_products
modify column rating_count text;
alter table amazon_products
modify column rating text;