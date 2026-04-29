-- Q8: Month-over-Month Revenue Growth
-- Business question: How much did revenue grow compared to the prior month?

WITH monthly_revenue as(
SELECT 
    strftime('%Y-%m', o.order_purchase_timestamp) AS month,
    SUM(op.payment_value) AS total_revenue,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
INNER JOIN order_payments op ON o.order_id = op.order_id
WHERE o.order_status != 'canceled'
GROUP BY month
ORDER BY month),

lagged as (
SELECT 
month, 
total_orders,
total_revenue,
LAG(total_revenue) OVER (ORDER BY month) AS previous_month_revenue
FROM monthly_revenue)

SELECT 
month, 
total_orders,
total_revenue,
previous_month_revenue,
total_revenue - previous_month_revenue AS monthly_difference,
ROUND(100.0* (total_revenue-previous_month_revenue)/previous_month_revenue,2)AS growth_percent
FROM lagged
ORDER BY month;
 
--December 2016 had the highest growth percentage about 39476.82%
--The plateau/decline — Late 2018 the dataset ends and orders taper off.
--Worth noting this is likely a data cutoff, not a real business decline.
--The growth story — From 2017-01 onward you should see strong consistent month-over-month growth through mid-2018, 
--which reflects Olist's actual expansion period.


