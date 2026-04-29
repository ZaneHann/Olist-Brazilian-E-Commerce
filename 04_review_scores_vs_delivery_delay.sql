-- Query 4: Review Score vs. Delivery Delay

-- Question: Do delivery delays correlate with worse customer reviews?

-- Approach: Calculate delay as actual delivery date minus estimated 
-- delivery date. Bucket orders into 4 categories (Early, On time, 
-- Slightly delayed, Very late) using CASE WHEN. Group by category 
-- and compute order counts + average review scores.

SELECT 
count(o.order_id) as total_orders,
avg(ore.review_score) as average_review_scores,
case 
when julianday(o.order_delivered_customer_date)-julianday(o.order_estimated_delivery_date) > 2 THEN 'Very late'
when julianday(o.order_delivered_customer_date)-julianday(o.order_estimated_delivery_date) >1 and (julianday(o.order_delivered_customer_date)-julianday(o.order_estimated_delivery_date)) <=2 THEN 'Slightly delayed'
when julianday(o.order_delivered_customer_date)-julianday(o.order_estimated_delivery_date) between 0 and 1  THEN 'On time'
when julianday(o.order_delivered_customer_date)-julianday(o.order_estimated_delivery_date) <0 THEN 'Early'
end as delay_status
from orders o inner join order_reviews ore on o.order_id = ore.order_id
where  o.order_status = 'delivered' AND o.order_delivered_customer_date is not NULL AND o.order_estimated_delivery_date is not NULL
group by delay_status

-- Findings:
-- - 92% of orders arrive early (88,653 of ~96,353 delivered)
-- - Early orders avg 4.29 stars; very late orders avg 2.06 stars
-- - Late delivery cuts review scores by more than half (4.29 → 2.06)
-- - The "satisfaction cliff" appears once orders go past 2 days late
