# EDA Report — Task 2

Dataset used: `cleaned_dataset.csv` (6,002 order line items, Aug 2023 – Jul 2026). This is the output from Task 1's cleaning script, so I didn't have to deal with the messy dates/duplicates again here — could just get straight into analysis.

## 1. Basic stats first

Before making any charts I just wanted to see what "normal" looks like. Revenue per line item: mean $190.60, median $148.75, std dev $245.31, and it ranges from $4.36 all the way to $7,030.07.

The gap between mean and median tells you it's right-skewed — most orders are on the smaller side, but there's a long tail of bigger orders dragging the average up. This is basically expected for e-commerce data, so nothing alarming here.

![Univariate overview](univariate_overview.png)

Order volume across the 6 categories is pretty balanced, Home & Kitchen and Beauty are slightly ahead of the rest but not by a huge margin.

## 2. SQL business questions

I wrote 7 queries to answer specific business questions — full SQL and output are in `sql_queries.sql` / `sql_results.md`. Some things that stood out to me:

- **Top products by revenue** — I actually expected electronics to top this list since they have higher unit prices, but it's Lip Balm Set, Sunscreen SPF50, and Self-Help Guide leading. Cheap items sold in volume beat expensive items sold rarely. Kind of an obvious lesson in hindsight but wasn't what I predicted going in.
- **Monthly trend** — revenue grew from around $2K/month at the start to over $100K/month recently. Worth noting: the most recent month in the data is partial (not a full 30 days), so don't read too much into a "drop" at the very end of the trend line, it's not a real decline.
- **Regions** — West ($240,973) and South ($235,782) lead. About 4% of rows have an unknown region — leftover from missing data in the source that got imputed as "Unknown" rather than dropped, since dropping would've lost real revenue from the total.
- **Channels** — Marketplace, Mobile App, and Website are all within about $13K of each other in total revenue, so no channel is clearly "winning." Mobile App has a marginally higher average order value ($193.03) but it's close.
- **Payment methods** — pretty evenly split (15–17% each across 6 methods). I was half expecting one method like UPI to dominate given how common it is, but that's not what the data shows here.

## 3. Digging into relationships between variables

![Age x Category Heatmap](heatmap_age_category.png)

Built this heatmap to check if spending patterns change by age and category, and they do — the 55+ group spends the most in almost every single category, not just one, which I didn't expect. I assumed a younger, more "always shopping online" crowd would dominate. Books and Beauty skew slightly more toward the 18-24 group relative to Electronics, but it's a small effect compared to the 55+ trend.

![Monthly Revenue Trend](monthly_revenue_trend.png)

The trend line shows steady growth with a bump around Nov-Dec each year, which lines up with holiday shopping — makes sense.

I also checked whether discount percentage (roughly 4-5% average across categories) correlates with revenue, and it really doesn't. Home & Kitchen has the highest revenue while sitting at a pretty average discount level, so revenue here seems driven more by order volume and price point than by how much discounting happens.

## 4. Dashboard mock-up

Full layout is in `dashboard_mockup.md`. Since this was just the mock-up stage (before building the actual interactive dashboard in Task 3), I kept it as a text/wireframe spec rather than building it out fully.

KPIs I picked to track, based on what actually mattered in the analysis above:
1. Total Revenue
2. Average Order Value
3. Orders by Region
4. Revenue Trend (monthly)
5. Top 5 Products by Revenue
6. Revenue by Sales Channel
