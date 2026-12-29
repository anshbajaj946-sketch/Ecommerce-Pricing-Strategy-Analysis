USE ecommerce_analysis;

SELECT
    product_id,
    product_name,
    actual_price,
    discounted_price,
    ROUND(
        CAST(REPLACE(REPLACE(actual_price, '₹', ''), ',', '') AS DECIMAL(10,2))
        -
        CAST(REPLACE(REPLACE(discounted_price, '₹', ''), ',', '') AS DECIMAL(10,2)),
        2
    ) AS savings
FROM amazon_products
WHERE
    REPLACE(REPLACE(actual_price, '₹', ''), ',', '') REGEXP '^[0-9]+([.][0-9]+)?$'
    AND
    REPLACE(REPLACE(discounted_price, '₹', ''), ',', '') REGEXP '^[0-9]+([.][0-9]+)?$'
ORDER BY savings DESC
LIMIT 10;