# 📊 Sales Performance & Profitability Analysis Dashboard (Power BI)

An end-to-end, multi-page **Sales Performance and Profitability Analysis Dashboard** developed in **Microsoft Power BI** using **Python**, **SQL**, and **DAX**. This project evaluates **$7.22M in total sales**, **$2.27M in total profit**, product margins, sales channels, shipping logistics, and regional trends across **10,000+ orders**.

---

## 🛠️ Tools & Repository Files
* **`Sales_performance.pbix`** — Interactive 3-page Power BI Desktop report with custom DAX measures, dynamic slicers, and navigation buttons.
* **`sales_analysis.sql`** — SQL queries used for data exploration, aggregation, and validation.
* **`sales_performance_rich_10k.csv`** — Cleaned 10,000+ row transactional sales dataset.
* **`Page 1.png` / `Page 2.png` / `Page 3.png`** — High-resolution previews of each dashboard view.

---

## 📑 Dashboard Pages & Key Insights

### 1. Overview
![Overview Page](Page%201.png)
* **Executive KPIs:** Dynamically tracks **Total Sales**, **Total Profit**, **Total Orders**, and **Total Margin** across selected **Region**, **Year**, and **Category** filters.
* **Monthly Sales & Profit Trend:** Area comparison tracking monthly revenue and profit trajectories across the year.
* **Category & Product Leaders:** **Electronics** leads category revenue ($1.52M), while **Laptop** and **Smartphone** drive top product sales.
* **Regional Breakdown:** **North** leads overall revenue and profit contribution, followed by **South**, **East**, and **West**.

---

### 2. Product & Margin
![Product & Margin Page](Page%202.png)
* **Overall Performance:** **$7.22M** Total Sales, **$2.27M** Total Profit, **10K** Total Orders, and **$4.94M** Total Cost.
* **Sales Channel Comparison:** **Online Store** leads both revenue and profit, followed by **Mobile App**, **Retail Partner**, and **Marketplace**.
* **Product Revenue Share:** **Laptop (26.96%)** and **Smartphone (23.84%)** contribute over half of total sales, followed by **Table (10.45%)**, **Desk (6.97%)**, and **Chair (6.51%)**.
* **Product Performance Table:** Granular breakdown of **Quantity**, **Total Sales**, **Total Profit**, **Profit Margin %**, and **Return Status** across all items.

---

### 3. Regions & Details
![Regions & Details Page](Page%203.png)
* **City-Level Performance:** Tracks top-performing Indian cities including **Chandigarh**, **Jaipur**, **New Delhi**, **Lucknow**, **Kochi**, **Chennai**, **Hyderabad**, and **Bengaluru**.
* **Shipping & Delivery Operations:**
  * **Standard Shipping** accounts for **48.12% (5K)** of orders, followed by **Express (24.58%)**, **Economy (15.7%)**, and **Same-Day (11.52%)**.
  * Compares cumulative **Delivery Days** and **Returned Order Counts** across regions.
* **Payment Mode Distribution:** **UPI / Card** leads transactions at **45.24% ($3.26M)**, followed by **Net Banking (22.04%)**, **Wallet (17.38%)**, and **COD (15.34%)**.

---

## 📐 Key DAX Measures
```DAX
total sales = SUM('sales_performance_rich_10k'[Sales])

total profit = SUM('sales_performance_rich_10k'[Profit])

total orders = DISTINCTCOUNT('sales_performance_rich_10k'[OrderID])

total margin % = DIVIDE([total profit], [total sales], 0)
