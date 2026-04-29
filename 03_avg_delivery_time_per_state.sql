-- Query 3: Average delivery time by state

SELECT ROUND(AVG(julianday(o.order_delivered_customer_date)-julianday(o.order_purchase_timestamp)),2) as average_delivery_time,
-- JULIANDAY converts dates to a number (days since a reference date)
c.customer_state as state, 
COUNT(DISTINCT o.order_id) AS num_orders 
-- This adds order volume so we can see if slow-delivery states also have fewer orders.
FROM orders o INNER JOIN customers c on o.customer_id =c.customer_id
WHERE o.order_delivered_customer_date is not null and o.order_purchase_timestamp is not null 
-- Undelivered orders have NULL delivery dates, and NULL.
-- timestamp = NULL, which would distort the average or get dropped silently. 
GROUP BY c.customer_state
ORDER BY average_delivery_time ASC

-- 1. São Paulo (SP) has the fastest average delivery at 8.76 days,
--    significantly ahead of the next fastest state (Paraná at 11.99 days).
--    This reflects SP's role as Brazil's commercial and logistics hub.
--
-- 2. Southeastern and southern states (SP, PR, MG, DF, SC, RS, RJ) cluster
--    around 12-16 days, suggesting reasonably mature logistics infrastructure
--    in this region.
--
-- 3. Delivery times to northern states are substantially longer, reflecting
--    Brazil's geographic scale and infrastructure challenges in the Amazon
--    region.
--
-- 4. The gap between the fastest state (SP) and slowest states is ~3-4x,
--    indicating a significant regional inequality in delivery experience.