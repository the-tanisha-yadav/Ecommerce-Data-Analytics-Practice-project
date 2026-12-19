# IKEA Customer Analytics: RFM Segmentation & Power BI Dashboard

A practice project where I cleaned retail transaction data, segmented customers
using RFM analysis, and built an interactive 3-page Power BI dashboard.

> **Note:** This is a learning project. I followed a YouTube tutorial
> Complete Data Analyst project SQL, Python, power bi(Full Tutorial) by Mansi Goel and then added my own design and improvements.
> The IKEA branding is only for dashboard design practice. The data is a public
> retail dataset, not real IKEA data.

## Business Problem
A retail company wants to know:
- Who are our best customers?
- Which customers are about to leave (churn)?
- Which countries and segments bring the most revenue?

The dashboard helps marketing and sales teams decide who to reward,
who to win back, and where to focus.

## Tools Used
- **SQL Server**: combined the 2009-2010 and 2010-2011 tables (UNION ALL),
  cleaned dates and prices (TRY_CONVERT)
- **Python (pandas)**: RFM calculation, scoring (qcut), customer segments,
  churn flag
- **Power BI**: dashboard with slicers, KPI cards, charts, page navigation buttons

## Project Steps
1. Combined two yearly tables in SQL Server and fixed date and price formats
2. Removed missing Customer IDs and cancelled orders (negative quantity)
3. Calculated **Recency, Frequency, Monetary** for each customer
4. Gave each customer R, F, M scores (1 to 5) and made segments:
   Champions, Loyal, At Risk, New, Needs Attention, Lost
5. Marked customers as churned if Recency is more than 90 days
6. Merged results back and built the Power BI dashboard

## Dashboard Pages
| Page | What it shows |
|------|---------------|
| Home | Navigation with buttons and a metrics glossary |
| Business Overview | Customers, revenue, churn %, revenue by segment, month, quarter, year |
| RFM Analysis | Segment and country performance, churn trends |

## Key Insights
- Total customers: **5,881**, total revenue: **$17.4M**
- Churn rate: **50.86%**
- **Champions** bring about **69%** of total revenue
- Churn is highest in 2010 (56.3%) and lower in 2011

## What I Learned
- How RFM analysis works and how it is used in real marketing
- Combining tables in SQL and handling bad date formats with TRY_CONVERT
- Using pandas qcut for scoring, and groupby with named aggregation
- Building a Power BI report with slicers, buttons, page navigation,
  hover and press states, and a custom background design
- Thinking like a business team: turning data into decisions, not just charts

## Files
- `sql/` : SQL query for combining tables
- `python/` : RFM notebook
- `dashboard/` : screenshots and PDF
- `demo/` : demo video

## Credits
Tutorial: [YouTuber Mansi goel.
Dashboard design and customization: Tanisha Yadav
