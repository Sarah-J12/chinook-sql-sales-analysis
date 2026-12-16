# Chinook Sales Analysis

## Overview

I analyzed sales data from the Chinook sample music store database using SQLite and built an interactive Excel dashboard to explore revenue by country, genre, and year. The goal was to identify sales patterns and summarize business performance.

## Dashboard Preview

![Chinook Sales Analysis Excel Dashboard](images/dashboard.png)

The Top N dropdown controls the country and genre revenue charts.

## Tools and SQL Skills

- SQLite: joins, aggregate functions, subqueries, common table expressions (CTEs), and the `LAG()` window function.
- Microsoft Excel: KPI cards, charts, and a Top N dropdown.

## Sales KPIs

| Metric | Value |
| --- | ---: |
| Total revenue | 2,328.60 |
| Total invoices | 412 |
| Unique customers | 59 |
| Average invoice value | 5.65 |

## Key Findings

- The United States generated the highest revenue among countries, at 523.06.
- Rock was the highest-revenue genre, generating 826.65.
- Annual revenue peaked in 2010 at 481.45 during the 2009–2013 period.

## Data Validation

I included a SQL query to compare total revenue from the invoice table with revenue calculated from invoice line quantities and unit prices. Both calculations returned 2,328.60.

## Project Files

- [analysis.sql](analysis.sql) — SQL queries for the analysis and validation.
- [Chinook_Sales_Report.xlsx](Chinook_Sales_Report.xlsx) — Excel dashboard and analysis worksheets.

- [results/](results/) — exported CSV results from the SQL analysis.
- [images/dashboard.png](images/dashboard.png) — dashboard preview.

## Dataset and Usage

The project uses the [Chinook sample database](https://github.com/lerocha/chinook-database). The database file is not included in this repository. To reproduce the analysis, obtain a compatible SQLite copy of Chinook and run `analysis.sql`. Open the Excel workbook in Microsoft Excel to explore the dashboard. Results may differ if a different dataset version is used.

## Author

Sarah Abdullah
