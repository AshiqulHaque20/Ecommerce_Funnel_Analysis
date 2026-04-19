-- Funnel user counts by stage
SELECT
    event_type,
    COUNT(DISTINCT user_id) AS users
FROM events
WHERE event_type IN ('view', 'cart', 'purchase')
GROUP BY event_type
ORDER BY users DESC;
