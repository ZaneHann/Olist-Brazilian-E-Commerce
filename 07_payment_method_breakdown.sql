-- Q7 Payment method breakdown
-- Business question: How do customers pay, and does payment method
-- correlate with order value?

SELECT op.payment_type, ROUND(AVG(op.payment_value), 2) as average_payment, 
COUNT(DISTINCT op.order_id) as total_orders, ROUND(SUM(op.payment_value), 2) as total_revenue
from order_payments op 
inner join orders o 
on op.order_id = o.order_id
where o.order_status != 'canceled'
group by op.payment_type
order by total_revenue DESC;

--Credit card dominates everything
--76,061 orders and $12.4M in revenue, that's roughly 4x the next payment method by revenue.
--Any business decision about checkout UX, fraud prevention, or payment processing fees should be laser-focused on credit cards first.
--Boleto is a strong #2 and that's culturally significant
--19,689 orders via boleto reflects Brazil's large unbanked/underbanked population. Many Brazilians don't have credit cards or prefer not to use them online. 
--Vouchers have a notably lower average payment ($62.50 vs ~$141-163 for card methods)
--Two possible reads: vouchers are used for smaller purchases, or vouchers are covering part of a larger order (discount scenario). 
--Either way, voucher customers aren't your high-value segment.
--Debit card is surprisingly rare (1,521 orders)
--Given that boleto is popular among cash-oriented customers, you might expect debit to be higher.
--Its low volume suggests Brazilians in this dataset either go full card-credit or use boleto — not much middle ground.