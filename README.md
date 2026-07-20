# Exploratory Data Analysis (EDA) & Business Intelligence – E-commerce Sales Dataset

## Project Overview

This is Task 2 of my ApexPlanet Data Scientist Internship. Building on the cleaned dataset from Task 1, this task was about actually digging into the data — finding patterns, answering business questions with SQL, and figuring out what a useful dashboard for this business would even look like.

The goal wasn't just to make charts, but to understand *why* the numbers look the way they do and what a business would actually do with that information.

## Files in this repo

- `eda_report.md` — the main write-up: stats, charts, and what I actually found
- `sql_queries.sql` — 7 SQL queries I wrote to answer specific business questions
- `sql_results.md` — output of those queries
- `dashboard_mockup.md` — a rough plan for what KPIs matter and how I'd lay them out
- `univariate_overview.png`, `heatmap_age_category.png`, `monthly_revenue_trend.png` — charts from the analysis

## What I did

- Looked at basic stats for every column (mean, median, spread) to understand what "normal" looks like before hunting for anything unusual
- Made histograms/bar charts to see how revenue and order volume are distributed
- Wrote SQL queries for things like top 5 products, monthly revenue trend, region-wise performance, and channel performance
- Built a heatmap to check if revenue patterns change by age group and category — this was the more interesting part
- Sketched out a dashboard mock-up based on what actually showed up as important in the EDA, not just "standard" KPIs

## A few things I found (and one I didn't expect)

- Revenue per order is pretty skewed — most orders are small-to-mid range, but a handful of bigger orders pull the average up. Median ($148.75) is a better "typical order" number than the mean ($190.60).
- I expected Electronics to dominate revenue since unit prices are higher, but it's actually beaten by cheaper, high-volume categories like Beauty and Home & Kitchen. Volume matters more than price point here.
- The 55+ age group spends the most across almost every category, not just one — that surprised me a bit, I assumed younger shoppers would dominate an e-commerce dataset.
- Revenue by sales channel (Website/App/Marketplace) came out almost equal, so there's no single "best" channel in this data — which honestly made the channel-comparison question less interesting than I hoped.

## Challenges I ran into

Writing the SQL for the multi-dimension breakdown (age group x category) took a couple of tries — first version grouped by the wrong column and gave weird totals. Also had to double check the monthly revenue trend since the most recent month is partial (not a full 30 days), so it looks like a dip if you don't account for that.

## Tools used

Python, Pandas, Matplotlib/Seaborn, SQL (SQLite)

## Author

**Vansh Sonkar**
ApexPlanet Data Scientist Internship – Task 2
