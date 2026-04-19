-- Product-level cart vs purchase analysis
SELECT
    product_id,
    COUNT(DISTINCT CASE WHEN event_type = 'cart' THEN user_id END) AS cart_users,
    COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END) AS purchase_users
FROM events
GROUP BY product_id
HAVING COUNT(DISTINCT CASE WHEN event_type = 'cart' THEN user_id END) > 0
ORDER BY cart_users DESC
LIMIT 20;
