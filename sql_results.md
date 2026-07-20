# SQL Query Results — Task 2

## Task 2: SQL for Business Questions

```sql
SELECT product_name, ROUND(SUM(revenue), 2) AS total_revenue, COUNT(*) AS orders
FROM sales
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 5
```

| product_name       |   total_revenue |   orders |
|:-------------------|----------------:|---------:|
| Lip Balm Set       |         55201.9 |      268 |
| Sunscreen SPF50    |         54346.5 |      283 |
| Self-Help Guide    |         52835.1 |      260 |
| Fiction Bestseller |         46217.2 |      244 |
| Yoga Mat           |         45589.4 |      249 |

## Q2: Monthly revenue trend

```sql
SELECT order_year_month, ROUND(SUM(revenue), 2) AS monthly_revenue, COUNT(DISTINCT order_id) AS orders
FROM sales
GROUP BY order_year_month
ORDER BY order_year_month
```

| order_year_month   |   monthly_revenue |   orders |
|:-------------------|------------------:|---------:|
| 2023-08            |           2009.38 |       11 |
| 2023-09            |            698.37 |        6 |
| 2023-10            |           1388.11 |        8 |
| 2023-11            |           1721.69 |       13 |
| 2023-12            |           3365.66 |       20 |
| 2024-01            |           4698.59 |       32 |
| 2024-02            |          10173.2  |       45 |
| 2024-03            |           9611.16 |       50 |
| 2024-04            |           9051.68 |       49 |
| 2024-05            |          11013.1  |       66 |
| 2024-06            |          14042.8  |       76 |
| 2024-07            |          15625.8  |       81 |
| 2024-08            |          11637.9  |       71 |
| 2024-09            |          13590.1  |       82 |
| 2024-10            |          15618.6  |       77 |
| 2024-11            |          24268    |      107 |
| 2024-12            |          22408.5  |      122 |
| 2025-01            |          20293.7  |      116 |
| 2025-02            |          23688.2  |      113 |
| 2025-03            |          29902.2  |      156 |
| 2025-04            |          26774.8  |      131 |
| 2025-05            |          35006    |      162 |
| 2025-06            |          31718    |      182 |
| 2025-07            |          36364.1  |      195 |
| 2025-08            |          39321.7  |      211 |
| 2025-09            |          34571.1  |      215 |
| 2025-10            |          49489.1  |      255 |
| 2025-11            |          49157.6  |      272 |
| 2025-12            |          48689.9  |      287 |
| 2026-01            |          61135.5  |      326 |
| 2026-02            |          65794.2  |      303 |
| 2026-03            |          74200    |      401 |
| 2026-04            |          82515.9  |      435 |
| 2026-05            |         115349    |      535 |
| 2026-06            |         120559    |      628 |
| 2026-07            |          28545.6  |      161 |

## Q3: Revenue and order count by region

```sql
SELECT region, ROUND(SUM(revenue), 2) AS total_revenue, COUNT(*) AS line_items,
       ROUND(AVG(revenue), 2) AS avg_order_value
FROM sales
GROUP BY region
ORDER BY total_revenue DESC
```

| region   |   total_revenue |   line_items |   avg_order_value |
|:---------|----------------:|-------------:|------------------:|
| West     |        240973   |         1221 |            197.36 |
| South    |        235782   |         1159 |            203.44 |
| East     |        212721   |         1105 |            192.51 |
| North    |        211271   |         1201 |            175.91 |
| Central  |        200239   |         1057 |            189.44 |
| Unknown  |         43011.4 |          259 |            166.07 |

## Q4: Which sales channel converts highest average order value?

```sql
SELECT sales_channel, ROUND(AVG(revenue), 2) AS avg_revenue_per_line,
       ROUND(SUM(revenue), 2) AS total_revenue, COUNT(*) AS line_items
FROM sales
GROUP BY sales_channel
ORDER BY total_revenue DESC
```

| sales_channel   |   avg_revenue_per_line |   total_revenue |   line_items |
|:----------------|-----------------------:|----------------:|-------------:|
| Marketplace     |                 192.58 |          389587 |         2023 |
| Mobile App      |                 193.03 |          377371 |         1955 |
| Website         |                 186.28 |          377040 |         2024 |

## Q5: Top category performance by age group (multi-dimension aggregation)

```sql
SELECT age_group, product_category, ROUND(SUM(revenue), 2) AS revenue
FROM sales
GROUP BY age_group, product_category
ORDER BY age_group, revenue DESC
```

| age_group   | product_category   |   revenue |
|:------------|:-------------------|----------:|
| 18-24       | Books              |   31770.2 |
| 18-24       | Beauty             |   30804.9 |
| 18-24       | Apparel            |   28146   |
| 18-24       | Home & Kitchen     |   27802.2 |
| 18-24       | Sports             |   27130.7 |
| 18-24       | Electronics        |   24166.4 |
| 25-34       | Home & Kitchen     |   45680.6 |
| 25-34       | Beauty             |   41766.5 |
| 25-34       | Apparel            |   36849.4 |
| 25-34       | Sports             |   35682.9 |
| 25-34       | Electronics        |   32866.9 |
| 25-34       | Books              |   31606.8 |
| 35-44       | Home & Kitchen     |   42304.9 |
| 35-44       | Beauty             |   40316.9 |
| 35-44       | Apparel            |   36033.4 |
| 35-44       | Books              |   33025.2 |
| 35-44       | Electronics        |   31858.6 |
| 35-44       | Sports             |   27718.8 |
| 45-54       | Apparel            |   45365.7 |
| 45-54       | Home & Kitchen     |   44830.7 |
| 45-54       | Electronics        |   40188.2 |
| 45-54       | Beauty             |   38698.6 |
| 45-54       | Books              |   35510.2 |
| 45-54       | Sports             |   33659.1 |
| 55+         | Home & Kitchen     |   54996.9 |
| 55+         | Apparel            |   51379.7 |
| 55+         | Books              |   49802.5 |
| 55+         | Sports             |   49428.4 |
| 55+         | Beauty             |   48110.2 |
| 55+         | Electronics        |   46496.8 |

## Q6: Average discount given per category and its relationship to revenue

```sql
SELECT product_category,
       ROUND(AVG(discount_pct), 2) AS avg_discount_pct,
       ROUND(SUM(revenue), 2) AS total_revenue,
       ROUND(AVG(revenue), 2) AS avg_revenue_per_line
FROM sales
GROUP BY product_category
ORDER BY total_revenue DESC
```

| product_category   |   avg_discount_pct |   total_revenue |   avg_revenue_per_line |
|:-------------------|-------------------:|----------------:|-----------------------:|
| Home & Kitchen     |               4.48 |          215615 |                 212.01 |
| Beauty             |               4.25 |          199697 |                 192.02 |
| Apparel            |               4.67 |          197774 |                 200.58 |
| Books              |               3.91 |          181715 |                 184.29 |
| Electronics        |               4.24 |          175577 |                 174.01 |
| Sports             |               4.28 |          173620 |                 180.1  |

## Q7: Payment method distribution (join-style question using a derived customer summary)

```sql
SELECT payment_method, COUNT(*) AS line_items,
       ROUND(SUM(revenue), 2) AS total_revenue,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM sales), 1) AS pct_of_orders
FROM sales
GROUP BY payment_method
ORDER BY total_revenue DESC
```

| payment_method   |   line_items |   total_revenue |   pct_of_orders |
|:-----------------|-------------:|----------------:|----------------:|
| Credit Card      |         1040 |          198411 |            17.3 |
| Net Banking      |          957 |          192491 |            15.9 |
| Debit Card       |          999 |          190387 |            16.6 |
| Wallet           |          947 |          184713 |            15.8 |
| Cash on Delivery |          972 |          180067 |            16.2 |
| UPI              |          980 |          172422 |            16.3 |
| Unknown          |          107 |           25507 |             1.8 |

