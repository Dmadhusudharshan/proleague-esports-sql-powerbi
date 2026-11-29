# ProLeague Esports & Gaming Analytics Platform

End-to-end relational database design, SQL ETL pipeline, automated data quality validation, and interactive Power BI reporting built from a raw 21-sheet Excel dataset.

---

## Project Overview
Designed and implemented a normalized **16-table MySQL 8.0 database** for an esports and competitive gaming platform, complete with staging tables, ETL transformation scripts, **26 audit triggers**, **10 reporting views**, stored procedures, and a multi-page interactive **Power BI** dashboard.

---

## Tech Stack
* **Database & SQL:** MySQL 8.0 (DDL, DML, Joins, CTEs, Window Functions, Views, Stored Procedures, Triggers)
* **ETL & Data Quality:** Staging tables, data cleaning & type casting, composite key resolution, automated validation test cases, audit logging
* **BI & Visualization:** Power BI Desktop, Power Query, DAX (CALCULATE, iterators, time intelligence), Star Schema & Role-Playing Date Dimensions

---

## Database Architecture & Engineering Highlights
* **3NF Schema Design:** Normalized 21 raw Excel sheets into 16 relational tables with primary/foreign key constraints (`proleague_esports DDL scripts.sql`).
* **Staging & ETL Pipeline:** Built structured staging loads and transformation scripts to clean, standardize, and populate production tables (`proleague_esports_etl scripts.sql`).
* **Automated Data Quality & Auditing:** Implemented **26 audit triggers** to log every `INSERT`, `UPDATE`, and `DELETE` operation, enforced domain validation rules, and wrote **10 validation test cases** (`proleague_esports audit & triggers, views and test cases.sql`).

### Entity-Relationship (ER) Diagram
![ER Diagram](ER%20diagram_proleague%20esports.png)

---

## Power BI Dashboard Previews
The Power BI report features a custom navigation sidebar, role-playing date dimensions, and interactive drill-through pages. Below are four core analytical views from the report:

### 1. Executive Overview
High-level KPIs covering user growth (1.2K users), player/team counts, match completion rates, and regional distribution across India.
![Executive Overview](Screenshot%202026-11-29%20081621.png)

### 2. Tournament Management
Tournament pipeline analysis, ₹33.10M total prize pool breakdown by game title (waterfall chart), LAN vs. Online format split, and participant types.
![Tournament Management](Screenshot%202026-11-29%20081642.png)

### 3. Global Insights & Transaction Health
Cross-platform revenue split by category and status (Entry Fee, Refund, Subscription, Topup), transaction success rates, and state-level platform reach.
![Global Insights](Screenshot%202026-11-29%20081721.png)

### 4. Admin Dashboard & Fraud Monitoring
Operational monitoring of daily active users (DAU), revenue streams over time, dispute tracking, and fraud severity vs. traffic correlation.
![Admin Dashboard](Screenshot%202026-11-29%20081809.png)
