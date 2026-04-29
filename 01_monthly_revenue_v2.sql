-- Question 1: Monthly Revenue Trends (v2 - excluding canceled)

-- Notes: Excluded canceled orders because they represent transactions 
--        that didn't complete and shouldn't count as realized revenue.
-- Impact: Excluding canceled orders reduced revenue by ~5-6% in early months 
--        (2016-10: $56,808 → $53,495, a 5.8% reduction).
--        In peak months like 2017-11, impact was smaller in percentage terms.

SELECT 
    strftime('%Y-%m', o.order_purchase_timestamp) AS month,
    SUM(op.payment_value) AS total_revenue,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM order_payments op
INNER JOIN orders o ON op.order_id = o.order_id
WHERE o.order_status != 'canceled'
GROUP BY month
ORDER BY month;