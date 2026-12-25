
-- Total Cleaned Delivered Orders

SELECT
    COUNT(*) AS total_delivered_orders
FROM orders_clean
WHERE status = 'DELIVERED'
  AND is_test = FALSE;

--City-wise Net GMV Since Launch 

SELECT
    d.city,
    ROUND(d.delivered_gmv - r.refunded_gmv, 2) AS net_gmv
FROM (
    SELECT
        city,
        SUM(gmv) AS delivered_gmv
    FROM orders_clean
    WHERE status = 'DELIVERED'
      AND is_test = 0
      AND created_at_ist >= '2026-09-28'
      AND created_at_ist < '2026-11-24'
    GROUP BY city
) d

JOIN (
    SELECT
        city,
        SUM(ABS(gmv)) AS refunded_gmv
    FROM refund_orders
    WHERE is_test = 0
      AND created_at_ist >= '2026-09-28'
      AND created_at_ist < '2026-11-24'
    GROUP BY city
) r
    ON d.city = r.city

ORDER BY net_gmv DESC;

-- Night Orders Percentage Since Launch

SELECT
    COUNT(CASE WHEN hour_band = 'Night' THEN 1 END) AS night_orders,
    COUNT(*) AS total_orders,
    ROUND(
        100.0 * COUNT(CASE WHEN hour_band = 'Night' THEN 1 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS night_order_percentage
FROM orders_clean
WHERE status = 'DELIVERED'
  AND is_test = FALSE
  AND created_at_ist >= '2026-09-28';

-- Day vs Night Average Order Value Since Launch

SELECT
    hour_band,
    COUNT(*) AS total_orders,
    ROUND(AVG(gmv), 2) AS average_order_value
FROM orders_clean
WHERE status = 'DELIVERED'
  AND is_test = FALSE
  AND created_at_ist >= '2026-09-28'
GROUP BY hour_band
ORDER BY hour_band;

-- On-Time Delivery Percentage: Day vs Night

SELECT
    hour_band,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN is_on_time = TRUE THEN 1 ELSE 0 END) AS on_time_orders,
    ROUND(
        100.0 * SUM(CASE WHEN is_on_time = TRUE THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS on_time_percentage
FROM orders_clean
WHERE status = 'DELIVERED'
  AND is_test = FALSE
  AND created_at_ist >= '2026-09-28'
GROUP BY hour_band
ORDER BY hour_band;
--Contribution Margin per Order: Day vs Night

SELECT
    hour_band,
    COUNT(*) AS total_orders,
    ROUND(SUM(net_revenue), 2) AS total_net_revenue,
    ROUND(SUM(rider_cost), 2) AS total_rider_cost,
    ROUND(SUM(packaging_cost), 2) AS total_packaging_cost,
    ROUND(
        SUM(contribution_before_store_cost)
        - CASE
            WHEN hour_band = 'Night' THEN 2097600
            ELSE 0
          END,
        2
    ) AS total_contribution,
    ROUND(
        (
            SUM(contribution_before_store_cost)
            - CASE
                WHEN hour_band = 'Night' THEN 2097600
                ELSE 0
              END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS contribution_per_order
FROM orders_clean
WHERE status = 'DELIVERED'
  AND is_test = FALSE
  AND created_at_ist >= '2026-09-28'
  AND created_at_ist < '2026-11-24'
GROUP BY hour_band
ORDER BY hour_band;
-- Night Repeat Customer Rate Since Launch

WITH night_customer_orders AS (
    SELECT
        customer_id,
        COUNT(*) AS night_orders
    FROM orders_clean
    WHERE status = 'DELIVERED'
      AND is_test = FALSE
      AND hour_band = 'Night'
      AND created_at_ist >= '2026-09-28'
    GROUP BY customer_id
)

SELECT
    COUNT(*) AS total_night_customers,
    SUM(CASE WHEN night_orders > 1 THEN 1 ELSE 0 END) AS repeat_customers,
    ROUND(
        100.0 * SUM(CASE WHEN night_orders > 1 THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS night_repeat_rate
FROM night_customer_orders;

-- Refund Rate: Day vs Night Since Launch

SELECT
    hour_band,
    COUNT(CASE WHEN status = 'DELIVERED' THEN 1 END) AS delivered_orders,
    COUNT(CASE WHEN status = 'REFUNDED' THEN 1 END) AS refund_orders,
    ROUND(
        100.0 * COUNT(CASE WHEN status = 'REFUNDED' THEN 1 END)
        / NULLIF(COUNT(CASE WHEN status = 'DELIVERED' THEN 1 END), 0),
        2
    ) AS refund_rate
FROM orders_clean
WHERE is_test = FALSE
  AND created_at_ist >= '2026-09-28'
GROUP BY hour_band
ORDER BY hour_band;

-- Night Orders per Assigned User: Free Delivery vs Control

SELECT
    ea.experiment_group,
    COUNT(oc.order_id) AS total_night_orders,
    COUNT(DISTINCT ea.customer_id) AS assigned_users,
    ROUND(
        1.0 * COUNT(oc.order_id)
        / NULLIF(COUNT(DISTINCT ea.customer_id), 0),
        4
    ) AS night_orders_per_user
FROM experiment_assignment ea
LEFT JOIN orders_clean oc
    ON ea.customer_id = oc.customer_id
    AND oc.status = 'DELIVERED'
    AND oc.is_test = FALSE
    AND oc.hour_band = 'Night'
    AND oc.created_at_ist >= '2026-09-28'
GROUP BY ea.experiment_group
ORDER BY ea.experiment_group;

-- GMV-based Refund Rate: Day vs Night

-- Uses refund-row timestamp, matching the final report methodology

SELECT
    d.hour_band,
    ROUND(r.refunded_gmv, 2) AS refunded_gmv,
    ROUND(d.delivered_gmv, 2) AS delivered_gmv,
    ROUND(
        r.refunded_gmv * 100.0 / NULLIF(d.delivered_gmv, 0),
        2
    ) AS refund_rate_pct
FROM (
    SELECT
        hour_band,
        SUM(gmv) AS delivered_gmv
    FROM orders_clean
    WHERE status = 'DELIVERED'
      AND is_test = FALSE
      AND created_at_ist >= '2026-09-28'
      AND created_at_ist < '2026-11-24'
    GROUP BY hour_band
) d
JOIN (
    SELECT
        hour_band,
        SUM(ABS(gmv)) AS refunded_gmv
    FROM refund_orders
    WHERE is_test = FALSE
      AND created_at_ist >= '2026-09-28'
      AND created_at_ist < '2026-11-24'
    GROUP BY hour_band
) r
    ON d.hour_band = r.hour_band;

-- City-wise Night Contribution Margin

SELECT
    city,
    COUNT(*) AS night_orders,
    ROUND(SUM(net_revenue), 2) AS total_net_revenue,
    ROUND(SUM(rider_cost), 2) AS total_rider_cost,
    ROUND(SUM(packaging_cost), 2) AS total_packaging_cost,
    ROUND(
        SUM(contribution_before_store_cost) - 524400,
        2
    ) AS contribution_after_store_cost,
    ROUND(
        (SUM(contribution_before_store_cost) - 524400)
        / NULLIF(COUNT(*), 0),
        2
    ) AS contribution_per_order
FROM orders_clean
WHERE status = 'DELIVERED'
    AND is_test = FALSE
    AND hour_band = 'Night'
    AND created_at_ist >= '2026-09-28'
GROUP BY city
ORDER BY contribution_per_order ASC;

-- Duplicate order ID Audit
WITH duplicate_orders AS (
    SELECT
        order_id,
        COUNT(*) AS record_count
    FROM orders_raw
    GROUP BY order_id
    HAVING COUNT(*) > 1
)

SELECT
    COUNT(*) AS repeated_order_ids,
    SUM(record_count) AS total_rows_in_duplicate_groups,
    SUM(record_count - 1) AS extra_duplicate_rows
FROM duplicate_orders;

-- UTC Timestamp Audit

SELECT
    COUNT(*) AS total_raw_rows,
    SUM(
        CASE
            WHEN created_at LIKE '%Z' THEN 1
            ELSE 0
        END
    ) AS utc_timestamp_rows
FROM orders_raw;
