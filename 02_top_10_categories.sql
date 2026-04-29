-- Query 2: Top 10 Product Categories by Revenue
-- Excludes canceled orders for consistency with Q1.
-- Joins through products → category_translation to get English category names.

SELECT ct.product_category_name_english as category,
sum(oi.price + oi.freight_value) as total_revenue
FROM order_items oi 
INNER JOIN products p on oi.product_id = p.product_id
INNER JOIN category_translation ct on ct.product_category_name = p.product_category_name
INNER JOIN orders o on oi.order_id = o.order_id
WHERE o.order_status != 'canceled'
GROUP BY ct.product_category_name_english
ORDER BY total_revenue DESC
LIMIT 10;

-- Health & beauty, watches & gifts, and bed/bath are the revenue leaders, each generating over $1M. The top category generates ~2.5x the revenue of #10. 
-- Further analysis is needed to understand profitability, growth rates, and customer retention by category before making strategic decisions.