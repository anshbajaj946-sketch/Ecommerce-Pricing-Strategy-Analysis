USE ecommerce_analysis;

SELECT
    category,
    COUNT(DISTINCT product_id) AS total_products,
    ROUND(AVG(
        CAST(
            REPLACE(REPLACE(actual_price, '₹', ''), ',', '')
            AS DECIMAL(10,2)
        )
    ), 2) AS avg_actual_price,
    ROUND(AVG(
        CAST(
            REPLACE(REPLACE(discounted_price, '₹', ''), ',', '')
            AS DECIMAL(10,2)
        )
    ), 2) AS avg_discounted_price
FROM amazon_products
WHERE
    REPLACE(REPLACE(actual_price, '₹', ''), ',', '') REGEXP '^[0-9]+(\\.[0-9]+)?$'
    AND
    REPLACE(REPLACE(discounted_price, '₹', ''), ',', '') REGEXP '^[0-9]+(\\.[0-9]+)?$'
GROUP BY category
ORDER BY avg_actual_price DESC;