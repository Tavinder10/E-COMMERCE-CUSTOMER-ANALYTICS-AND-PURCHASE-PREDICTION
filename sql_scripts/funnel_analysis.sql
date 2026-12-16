-- Customer Funnel Analysis using CTE

WITH customer_funnel AS (
    SELECT
        user_id,
        total_views,
        total_carts,
        total_removes,
        made_purchase,

        CASE
            WHEN total_views > 0 THEN 1
            ELSE 0
        END AS viewed_product,

        CASE
            WHEN total_carts > 0 THEN 1
            ELSE 0
        END AS added_to_cart,

        CASE
            WHEN made_purchase = 1 THEN 1
            ELSE 0
        END AS completed_purchase

    FROM user_behavior_ml
)

SELECT
    COUNT(*) AS total_customers,
    SUM(viewed_product) AS customers_viewed,
    SUM(added_to_cart) AS customers_added_to_cart,
    SUM(completed_purchase) AS customers_purchased
FROM customer_funnel;

WITH funnel AS (
    SELECT
        SUM(CASE WHEN total_views > 0 THEN 1 ELSE 0 END) AS views,
        SUM(CASE WHEN total_carts > 0 THEN 1 ELSE 0 END) AS carts,
        SUM(made_purchase) AS purchases
    FROM user_behavior_ml
)

SELECT
    views,
    carts,
    purchases,

    ROUND(carts * 100.0 / views, 2) AS view_to_cart_pct,

    ROUND(purchases * 100.0 / carts, 2) AS cart_to_purchase_pct,

    ROUND((views - carts) * 100.0 / views, 2) AS view_dropoff_pct

FROM funnel;


-- 1. Customer Segmentation
SELECT
    CASE
        WHEN total_carts = 0 THEN 'No Cart'
        WHEN made_purchase = 1 THEN 'Purchased'
        ELSE 'Cart Abandoned'
    END AS customer_segment,
    COUNT(*) AS total_customers,
    SUM(total_views) AS total_views,
    SUM(total_carts) AS total_carts
FROM user_behavior_ml
GROUP BY customer_segment;

-- 2. Purchase Rate by Cart Activity
SELECT
    total_carts,
    COUNT(*) AS customer_count,
    SUM(made_purchase) AS purchases,
    ROUND(AVG(made_purchase) * 100, 2) AS purchase_rate
FROM user_behavior_ml
GROUP BY total_carts
ORDER BY total_carts;

-- 3. Engagement Analysis
SELECT
    CASE
        WHEN total_views < 3 THEN 'Low Engagement'
        WHEN total_views < 7 THEN 'Medium Engagement'
        ELSE 'High Engagement'
    END AS engagement_level,
    COUNT(*) AS customers,
    SUM(made_purchase) AS purchases,
    ROUND(AVG(made_purchase) * 100, 2) AS purchase_rate
FROM user_behavior_ml
GROUP BY engagement_level;

-- 4. Overall Business Summary
SELECT
    COUNT(DISTINCT user_id) AS total_customers,
    SUM(total_views) AS total_views,
    SUM(total_carts) AS total_carts,
    SUM(total_removes) AS total_removes,
    SUM(made_purchase) AS total_purchases,
    ROUND(AVG(made_purchase) * 100, 2) AS conversion_rate
FROM user_behavior_ml;
