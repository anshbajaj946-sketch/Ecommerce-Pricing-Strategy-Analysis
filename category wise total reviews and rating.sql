USE ecommerce_analysis;

SELECT
    category,
    COUNT(*) AS total_reviews,
    ROUND(AVG(CAST(rating AS DECIMAL(3,2))), 2) AS average_rating
FROM amazon_products
WHERE rating REGEXP '^[0-9]+([.][0-9]+)?$'
GROUP BY category
ORDER BY total_reviews DESC;