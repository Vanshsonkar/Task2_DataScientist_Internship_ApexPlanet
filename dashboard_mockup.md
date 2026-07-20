# Dashboard Mock-up Notes

This is a rough plan for a "key metrics" dashboard, sketched out based on what actually turned out to matter in the EDA (not just a generic template of KPIs).

## Layout idea (single page, roughly 4 rows)

**Top row — 4 KPI cards side by side**

| Total Revenue | Avg Order Value | Total Orders | Active Customers |
|---|---|---|---|
| $1,275,378 | $190.60 | 6,002 | 800 |

**Second row** — one big line chart across the full width: monthly revenue trend, with order count plotted as a second line so you can see if revenue growth is coming from more orders or bigger orders.

**Third row** — two charts side by side: revenue by region (bar chart), revenue by sales channel (bar chart)

**Fourth row** — two more side by side: top 5 products by revenue (horizontal bar, easier to read product names), and the age-group x category heatmap since that turned out to be one of the more interesting findings

**Filters at the top:** date range, region, channel, category — pretty standard but useful for anyone slicing the data themselves later.

## Why these KPIs and not others

I went back and forth on this a bit. Ended up picking:
- Total Revenue + AOV because those are the two numbers any e-commerce stakeholder is going to ask about first
- Total Orders and Active Customers separately, since revenue growth could come from either more customers or the same customers spending more, and you'd want to know which
- Region/Channel breakdowns because they're actionable — you can shift marketing spend based on these
- Top Products and the age/category heatmap because those came directly out of the EDA as things worth watching, not just boilerplate

This is just the static plan — the actual working version of this gets built in Task 3 as a live interactive dashboard.
