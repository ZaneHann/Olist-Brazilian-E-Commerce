-- Query 5: Customer Retention Rate
-- Question: What percentage of customers place a second order?
--
-- Approach: Two-layer aggregation. First, count orders per unique customer
-- using customer_unique_id (the true person identifier — not customer_id, 
-- which changes per order in Olist's data model). Second, calculate the 
-- percentage of customers with ≥2 orders.
SELECT 
    COUNT(*) AS total_customers,
    sum(CASE WHEN num_orders >= 2 THEN 1 ELSE 0 END) AS repeat_customers,
	ROUND(100.0*sum(CASE WHEN num_orders >= 2 THEN 1 ELSE 0 END) / COUNT(*) , 2) as rentention_rate_percent
FROM (
    
    SELECT 
        c.customer_unique_id,
        COUNT(o.order_id) AS num_orders
    FROM customers c
    INNER JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_status != 'canceled'
    GROUP BY c.customer_unique_id
) AS customer_orders;

-- Findings:
-- - 95,560 unique customers in dataset
-- - Only 2,924 placed a second order
-- - Retention rate: 3.06%
-- - Top repeat customer placed 17 orders (likely small business or power user)