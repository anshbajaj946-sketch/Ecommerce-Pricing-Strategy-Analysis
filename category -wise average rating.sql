USE ecommerce_analysis;

SELECT
    category,
    COUNT(DISTINCT product_id) AS total_products,
    ROUND(
        AVG(
            CAST(
                REPLACE(rating, ' ', '') AS DECIMAL(3,2)
            )
        ), 2
    ) AS average_rating
FROM amazon_products
WHERE REPLACE(rating, ' ', '') REGEXP '^[0-9]+(\\.[0-9]+)?$'
GROUP BY category
HAVING COUNT(DISTINCT product_id) >= 5
ORDER BY average_rating DESC;