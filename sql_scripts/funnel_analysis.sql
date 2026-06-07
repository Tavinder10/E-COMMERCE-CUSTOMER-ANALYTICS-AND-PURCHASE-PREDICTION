WITH session_flags AS (
    SELECT 
        user_session,
        DATE(MIN(event_time)) AS session_date,
        MAX(CASE WHEN event_type = 'view' THEN 1 ELSE 0 END) as saw_product,
        MAX(CASE WHEN event_type = 'cart' THEN 1 ELSE 0 END) as added_to_cart,
        MAX(CASE WHEN event_type = 'purchase' THEN 1 ELSE 0 END) as made_purchase
    FROM raw_user_events
    WHERE user_session IS NOT NULL
    GROUP BY user_session
)
SELECT 
    session_date,
    COUNT(user_session) AS total_sessions,
    SUM(saw_product) AS sessions_with_view,
    SUM(added_to_cart) AS sessions_with_cart,
    SUM(made_purchase) AS sessions_with_purchase
FROM session_flags
GROUP BY session_date
ORDER BY session_date;
