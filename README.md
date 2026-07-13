# olist-sql-retention-analysis
# Olist Customer Retention & Delivery Analysis

## Business Question
Which regions should be prioritized for retention efforts, and does late
delivery meaningfully affect customer satisfaction?

## Data
Brazilian E-Commerce Public Dataset by Olist (Kaggle), ~100k orders, 2016-2018,
across 9 relational tables (orders, customers, order_items, payments, reviews,
products, sellers, geolocation, category translation).

## Key Findings
1. **Retention is a structural problem, not a minor gap.** Only 3.1% of
   customers (2,997 of 96,096) placed more than one order.
2. **Late delivery measurably hurts satisfaction.** Orders delivered late
   (3,105 of ~96,359, ~3.2%) average a 3.74 review score vs. 4.17 for
   on-time orders — a 0.43-point gap.
3. **Rio de Janeiro (RJ) is the key operational priority.** It's the
   platform's second-largest state by order volume (12,853 orders, behind
   São Paulo's 41,746) and has a 4.9% late-delivery rate on 12,353
   delivered orders — high volume combined with elevated lateness makes it
   the most actionable region to fix, more so than smaller states like
   Rondônia (RO) which has a higher rate (9.5%) but only 243 orders.
4. **Top revenue categories** are Health & Beauty (~$1.26M), Watches &
   Gifts (~$1.21M), and Bed/Bath/Table (~$1.04M) — natural targets for any
   retention campaign given their revenue weight.

## Recommendations
1. Prioritize a logistics/fulfillment review in Rio de Janeiro — the
   combination of high volume and elevated late-delivery rate means fixes
   there affect the most customers.
2. Since delivery issues alone (3.2% of orders) can't fully explain a 96.9%
   non-return rate, investigate post-purchase engagement (email
   re-engagement, loyalty incentives) as a complementary retention lever.
3. Pilot retention campaigns (reorder discounts, follow-up outreach) in the
   top three revenue categories, where a small lift in repeat rate has the
   largest dollar impact.
4. Benchmark São Paulo's fulfillment setup (best-performing high-volume
   state) against RJ/PE/BA to identify a fixable operational root cause.

## Tools
SQLite (DB Browser for SQLite) — multi-table joins, correlated subqueries
for repeat-purchase segmentation, CASE statements, and custom date-parsing
logic (source dates were stored as DD/MM/YYYY text and required manual
ISO-8601 conversion for accurate comparison).

## Files
- `queries/01_orders_by_state.sql`
- `queries/02_repeat_purchase_rate.sql`
- `queries/03_delivery_delay_vs_review_score.sql`
- `queries/04_late_delivery_by_state.sql`
- `queries/05_top_categories_by_revenue.sql`
