## Overview
End-to-end SQL analysis of 100,000+ real Brazilian e-commerce orders from Olist (2016–2018), sourced from Kaggle. Built to answer eight business questions spanning revenue trends, customer behavior, delivery performance, and payment patterns.

**Tools:** SQLite · DB Browser for SQLite  
**Skills:** Aggregation · Joins · CTEs · Window functions (LAG, RANK, DENSE_RANK) · Subqueries

---

## Business Questions Answered

| # | Question | Key Concept |
|---|---|---|
| Q1 | Monthly revenue trend | GROUP BY, date formatting |
| Q2 | Top product categories by revenue | JOIN, aggregation |
| Q3 | Delivery performance by state | CASE, AVG, date math |
| Q4 | Review score vs. delivery delay | JOIN, GROUP BY |
| Q5 | Customer retention (repeat buyers) | Subquery, COUNT DISTINCT |
| Q6 | Top 3 sellers per category | DENSE_RANK window function |
| Q7 | Payment method breakdown | GROUP BY, COUNT DISTINCT |
| Q8 | Month-over-month revenue growth | LAG window function, CTE |

---

## Key Findings

**Q1 — Monthly Revenue**  
Revenue grew from near zero in late 2016 to a peak in late 2017/early 2018. Note: November 2016 is missing from the dataset and December 2016 has only one order ($19.62) — these are data artifacts, not real business months. Meaningful trend analysis begins January 2017.

**Q2 — Top Categories**  
Health & beauty, watches/gifts, and bed/bath/table ranked as the top revenue-generating categories, reflecting strong consumer demand in personal care and home goods on the Olist platform.

**Q3 — Delivery by State**  
Delivery performance varied significantly by state. States closer to São Paulo (Olist's logistics hub) consistently outperformed remote northern states on on-time delivery rates.

**Q4 — Reviews vs. Delay**  
Late deliveries correlate strongly with lower review scores. Orders delivered on time averaged significantly higher ratings, confirming that logistics performance directly drives customer satisfaction.

**Q5 — Customer Retention**  
The majority of customers placed only one order — Olist's repeat purchase rate is low, suggesting the platform relies heavily on new customer acquisition rather than retention.

**Q6 — Top Sellers per Category**  
Seller `7c67e1448b` dominates office_furniture at $219,596 — nearly 5x their nearest competitor ($47,265). Seller `955fee9216` appears in the top 3 across 5 different categories (art, construction_tools_lights, furniture_decor, housewares, industry_commerce_and_business) — the broadest cross-category presence of any seller in the dataset. Revenue gaps between rank 1 and rank 3 vary enormously: watches_gifts top 3 are tightly clustered ($218K / $200K / $171K), while office_furniture shows extreme concentration at the top.

**Q7 — Payment Methods**  
Credit card dominates with 76,000+ orders and $12.4M in revenue — roughly 4x all other payment methods combined. Boleto (a Brazilian bank slip payment system) ranks #2 with ~19,700 orders, reflecting Brazil's large unbanked population who pay bills at convenience stores rather than online. This would not appear in a comparable US dataset and highlights the importance of understanding local financial infrastructure. Voucher average payment (~$62.50) is roughly half that of card methods (~$141–163), suggesting discount or partial-payment use.

**Q8 — Month-over-Month Revenue Growth**  
Strong consistent growth from January 2017 through mid-2018. The extreme percentage swings around late 2016 (e.g., the jump from December 2016's single order to January 2017) are data anomalies and should be excluded from trend analysis. The healthy growth period shows Olist scaling rapidly, with several months exceeding 50% month-over-month revenue growth during 2017.

---

## Repository Structure

```
/
├── README.md
├── 01_monthly_revenue.sql
├── 02_top_categories.sql
├── 03_delivery_by_state.sql
├── 04_review_vs_delay.sql
├── 05_customer_retention.sql
├── 06_top3_sellers_per_category.sql
├── 07_payment_method_breakdown.sql
└── 08_mom_revenue_growth.sql
```

---

## Dataset

- **Source:** [Olist Brazilian E-Commerce on Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Size:** 100,000+ orders from 2016–2018
- **Tables:** 9 relational tables covering orders, customers, products, sellers, payments, and reviews

---

## How to Run

1. Download the dataset from Kaggle (link above)
2. Open DB Browser for SQLite
3. Import the CSV files as tables
4. Run any `.sql` file in the SQL editor

---

## About

Built by **Zane Han** — recent graduate (B.S. Data Analytics, WGU) seeking a first role in data analytics. This project demonstrates real-world SQL across aggregation, multi-table joins, CTEs, and window functions on a production-scale dataset.

[LinkedIn](https://www.linkedin.com/in/zane-han/) · [GitHub](https://github.com/ZaneHann)
