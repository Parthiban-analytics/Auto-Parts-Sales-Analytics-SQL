# Auto Parts Sales & Operations Analytics (PostgreSQL)

An end-to-end SQL data analytics project analyzing multi-table relational sales data for an auto-parts distribution business. The queries answer real-world business questions across revenue trends, order funnels, customer/dealer performance, product profitability, and warehouse operations.

## Tech Stack & SQL Concepts Used
- **Database:** PostgreSQL
- **SQL Client:** DBeaver
- **Key Techniques:** Recursive CTEs, Window Functions (`SUM`, `DENSE_RANK`, `ROW_NUMBER`), `LATERAL` Joins, `DISTINCT ON` for historical price lookup, conditional aggregation (`FILTER` & `CASE`), and query optimization.

## Project Modules & Key Findings
- **FR01 – Sales & Revenue Analysis:** Analyzed monthly revenue trends, MoM/YoY growth, and realised (`Delivered`) revenue metrics.
- **FR02 – Order Performance Funnel:** Tracked order lifecycle conversion rates, cancellations, and fulfilment bottlenecks.
- **FR03 – Customer & Dealer Analytics:** Evaluated retail vs. dealer sales channels and high-value customer segments.
- **FR04 – Product, Profit & Pricing Analysis:**
  - Built a category hierarchy using Recursive CTEs and mapped historical effective unit costs from `price_history`.
  - Conducted Pareto (80/20) revenue analysis: **38.49% of parts (9,531 items)** generate **80% of total realised revenue**.
- **FR05 – Sales Rep, Region & Warehouse Performance:**
  - Ranked Top 10 Sales Representatives by realised revenue using `DENSE_RANK()` with tie-breaking rules.
  - Identified Top 3 Regions by Average Order Value (AOV) via warehouse regional mapping (**Southeast Asia** leading at ₹41,094.29 AOV).
  - Evaluated warehouse utilisation rates and return rates (highlighting **Latin America Distribution Center 9** at 4.29% return rate).
