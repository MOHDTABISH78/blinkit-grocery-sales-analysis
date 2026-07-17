# BlinkIT Grocery Sales Analysis

End-to-end sales analysis of BlinkIT grocery retail data using **SQL, Python, Power BI, Tableau, and Excel** — cleaning raw transactional data, deriving business KPIs, and building interactive dashboards for stakeholder reporting.

## Project Overview

This project analyzes grocery sales data across multiple outlets to answer key business questions:
- What are our total and average sales, and how are they trending?
- Which item types, fat-content categories, and outlets drive the most revenue?
- How does outlet type and location affect sales performance and customer ratings?
- Where are the data quality issues (missing weights, inconsistent labels) that need cleaning?

## Tools & Workflow

| Stage | Tool | What I did |
|---|---|---|
| Data Preprocessing | **Python** (Pandas, NumPy) | Exploratory data analysis, checked for missing values, outliers, and inconsistent entries before loading into SQL |
| Data Cleaning & KPI Calculation | **SQL** (SQL Server) | Standardized inconsistent categorical values (e.g., merged `LF`, `low fat` → `Low Fat`), handled nulls, calculated KPIs using aggregate and window functions |
| Dashboard (Primary) | **Power BI** | Interactive dashboard with DAX measures and custom visuals for outlet-wise and category-wise performance |
| Dashboard (Alternate) | **Tableau** | Parallel dashboard replicating the same KPIs for granular, drill-down analysis |
| Dashboard (Lightweight) | **Excel** | PivotTable-based dashboard so non-technical stakeholders can review insights without opening SQL or BI tools |

## Key KPIs Tracked

- **Total Sales** (aggregated across all outlets, in millions)
- **Average Sales** per transaction
- **Average Customer Rating** by item type
- **Distinct Item Count** across the product catalog
- **Sales Breakdown** by:
  - Item Fat Content
  - Item Type
  - Outlet Location Type
  - Outlet Type (with rating and item count overlay)

## Data Cleaning Highlights

A key part of this project was fixing inconsistent categorical data directly in SQL:

```sql
UPDATE [BlinkIT Grocery Data] SET
Item_Fat_Content =
CASE
    WHEN Item_Fat_Content IN ('LF','lOW FAT') THEN 'LOW FAT'
    WHEN Item_Fat_Content IN ('reg') THEN 'Regular'
    ELSE Item_Fat_Content
END
```

This ensured downstream aggregations (sales by fat content, etc.) weren't fragmented by inconsistent labeling.

## Files in This Repo

```
├── SQL_project.sql              # Data cleaning + KPI queries
├── blinkit_dashboard.pbix       # Power BI report
├── dashboard.twb                # Tableau workbook
├── dashboard_project.xlsx       # Excel dashboard (PivotTables/charts)
└── README.md
```

## Dashboard Preview

*(Add 1–2 screenshots of your Power BI and Tableau dashboards here)*

```
![Power BI Dashboard](images/powerbi-dashboard.png)
![Tableau Dashboard](images/tableau-dashboard.png)
```

## Key Insight

Grouping sales by **Outlet Type** revealed clear performance gaps between outlet formats, while standardizing the **Item Fat Content** field alone corrected what had been fragmented, undercounted sales figures — a reminder that data cleaning is often where the real analysis begins.

## Author

**Mohammed Tabish**
[LinkedIn](https://www.linkedin.com/in/md-tabish-b90888275/) · [GitHub](https://github.com/MOHDTABISH78) · tabishmd366@gmail.com
