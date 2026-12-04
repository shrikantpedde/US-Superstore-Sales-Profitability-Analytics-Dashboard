# US Superstore Sales & Profitability Analysis

This project explores the US Superstore dataset in two ways: business queries in **MySQL** and an interactive dashboard in **Excel**.

---

## Problem Statement

A US retailer generated about $2.3M in sales but earned only a 12.47% profit margin, and some states were losing money despite selling in them. This project analyses 9,994 order lines (2011 to 2014) to answer:

- How are sales and profit changing year over year?
- Which categories, regions and sub-categories drive revenue?
- Which states are the most profitable, and which ones are draining profit?

---

## Dashboard

![Superstore Sales & Profit Dashboard](Dashboard_Overview.png)

The Excel dashboard workbook is `US_Superstore_Sales_Dashboard.xlsx`.

---

## Dataset

| Item | Detail |
|---|---|
| File | `Superstore_Dataset.xlsx` (sheet: `Orders`) |
| Rows / Columns | 9,994 order lines, 21 columns |
| Unique orders | 5,009 |
| Period | 2011 to 2014 |
| Key columns | Order ID, Order Date, Ship Date, Ship Mode, Customer, Segment, City, State, Region, Category, Sub-Category, Sales, Quantity, Discount, Profit |

---

## Workflow

### 1. SQL Analysis (MySQL)

- Export the `Orders` sheet from `Superstore_Dataset.xlsx` as a CSV and import it into the single `superstore_db.orders` table using MySQL Workbench's Table Data Import Wizard.
- Run `sql/01_table_setup.sql` to create the database and table, then use `sql/02_business_queries.sql` for KPIs and sales, profit, discount, and shipping analysis. The first query checks the results against the dashboard totals.
- The table keeps one row per order line. Since an order can have multiple lines, use `COUNT(DISTINCT order_id)` for unique orders.

### 2. Excel Dashboard

- The dashboard workbook is `US_Superstore_Sales_Dashboard.xlsx`; the screenshot is `Dashboard_Overview.png`. It uses the same `Superstore_Dataset.xlsx` source.
- It uses Power Query, the Excel Data Model, 9 Pivot Tables, Pivot Charts, and Slicers. The order KPI uses Distinct Count on `Order ID`.
- Slicers for **Order Date (Year)**, **Region** and **Category** filter the dashboard.
- Custom number format shows values in `$K` and `$M`:
  `[>=1000000]$#,##0.0,,"M";[>=1000]$#,##0,"K";$#,##0`
- Loss-making states are highlighted in red and profitable states in green.

---

## Dashboard Visuals

- KPI cards: Total Sales, Total Profit, Total Orders, Profit Margin
- Year-over-year Sales & Profit trend
- Region vs Sales (donut chart)
- Sub-Category vs Total Sales
- Category: Sales vs Profit
- Top 5 Loss-Making States
- Top 5 Profitable States

---

## Key Findings

| Metric | Value |
|---|---|
| Total Sales | $2,297,201 (about $2.3M) |
| Total Profit | $286,397 |
| Total Unique Orders | 5,009 |
| Units Sold | 37,873 |
| Overall Profit Margin | 12.47% |

- **Sales dipped slightly in 2012, then grew strongly.** Sales went 484K (2011), 471K (2012), 608K (2013), 734K (2014). Profit rose every year: 50K, 62K, 82K, 94K.
- **Technology is the top revenue category** with $836K sales and $145K profit, followed by Furniture ($742K sales, $18K profit) and Office Supplies ($719K sales, $122K profit).
- **Region share of sales:** West 32%, East 29%, Central 22%, South 17%.
- **Most profitable states:** California ($76.4K) and New York ($74K) lead, followed by Washington, Michigan and Virginia.
- **Largest losses:** Texas (-$25.7K) and Ohio (-$17K) have the largest losses, followed by Pennsylvania, Illinois and North Carolina. The SQL state query also reports average discount for these states.

---

## Repository Structure

```
├── Dashboard_Overview.png                 # Dashboard screenshot
├── Superstore_Dataset.xlsx                # Source dataset (9,994 rows)
├── US_Superstore_Sales_Dashboard.xlsx     # Excel dashboard workbook
├── sql/
│   ├── 01_table_setup.sql                 # Database and orders table
│   └── 02_business_queries.sql            # Retail analysis queries
└── README.md
```

## Run the SQL Analysis

1. Open `sql/01_table_setup.sql` in MySQL Workbench and run it.

2. In Excel, open `Superstore_Dataset.xlsx`, select the `Orders` sheet, and save it as a CSV. In MySQL Workbench, right-click the `superstore_db` schema, choose **Table Data Import Wizard**, select the CSV, and import it into the existing `orders` table. Keep the CSV columns in the same order as the table definition.

3. Open `sql/02_business_queries.sql` in MySQL Workbench and run the queries. They use `GROUP BY`, `HAVING`, `CASE WHEN`, date functions, and a simple subquery.

4. Open `US_Superstore_Sales_Dashboard.xlsx` to explore the Excel dashboard built from the same dataset.

---

## Author

**Shrikant Pedde**
- GitHub: [@shrikantpedde](https://github.com/shrikantpedde)
- LinkedIn: [Shrikant Pedde](https://linkedin.com/in/shrikant-pedde-535b24320/)
