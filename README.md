# Food Delivery Operations Analysis (SQL)

Why are deliveries late, and what does lateness do to ratings? Six months (Jul–Dec 2025) of orders.

> **Data note:** the dataset is synthetic (generated for practice). Restaurants, riders and results are not from a real business.

## Tables
`restaurants` → `orders` ← `riders` (60 restaurants, 80 riders, 5,000 orders)

## Key findings
"Late" means preparation plus ride time over 45 minutes, for delivered orders.
- 36.1% of 4,780 delivered orders were late; average time 42.5 minutes.
- Lunch (12–13h) and dinner (19–21h) had about 50–55% late orders, against about 9–19% in most other hours.
- East zone was worst (49.6% late), with longer rides (24.1 min vs about 20 elsewhere).
- In Jul–Sep, rain raised the late rate from 30.7% to 62.1%.
- Average rating fell from 4.46 (up to 30 min) to 3.39 (46+ min).
- Biryani had the longest preparation time (24.9 min).

## Recommendations
- Add rider capacity at lunch and dinner peaks and on rainy days.
- Review East zone rider allocation and routes.
- Start preparation earlier for Biryani at peak hours.
- Show longer delivery estimates when it rains.

## SQL used
Joins, CTEs, CASE bucketing, HAVING, date functions, window functions (DENSE_RANK, running SUM).

## How to run (SQLite)
    sqlite3 food.db < 01_schema.sql
    sqlite3 food.db < 02_data.sql
    sqlite3 -header -column food.db < 03_analysis.sql

Outputs are in [RESULTS.md](RESULTS.md).
