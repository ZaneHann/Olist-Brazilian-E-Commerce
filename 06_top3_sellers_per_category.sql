-- Query 6: Top 3 Sellers Per Category by Revenue

-- Question: Who are the top 3 performing sellers in each product category?
-- Approach: Two-step CTE pattern.
with seller_revenue as 
(SELECT 
oi.seller_id, 
sum(oi.price+oi.freight_value) as total_revenue,
ct.product_category_name_english as category
from order_items oi 
inner join products p on oi.product_id = p.product_id 
inner join orders o on oi.order_id = o.order_id
inner join category_translation ct on ct.product_category_name = p.product_category_name
where o.order_status != 'canceled' 
group by oi.seller_id, ct.product_category_name_english),


ranked_data as 
(SELECT seller_id, category, total_revenue,
RANK() OVER (PARTITION BY category ORDER BY total_revenue DESC) AS ranking
from seller_revenue
)

select * 
from ranked_data
where ranking<=3
order by category, ranking;
-- Key concept: RANK() is applied AFTER aggregation (in second CTE),
-- not during it. Window functions cannot be mixed with GROUP BY in the same SELECT.

-- Findings:
-- - office_furniture has the most dominant #1 seller in the dataset at $219,596 —
--   nearly 5x rank 2 ($47,265). watches_gifts and computers also show
--   strong winner-take-most patterns where rank 1 earns 3-5x rank 3.
-- - seller 955fee9216 appears in the top 3 across 5 categories (art,
--   construction_tools_lights, furniture_decor, housewares,
--   industry_commerce_and_business) — the broadest cross-category
--   presence of any seller in the dataset.
-- - Revenue gaps between rank 1 and rank 3 vary enormously by category.
--   high-value categories like watches_gifts show a tight top 3
--   ($218K / $200K / $171K), suggesting real competition. Lower-volume
--   categories like arts_and_craftmanship have rank 1 at just $745 —
--   indicating thin, fragmented markets with no dominant seller.