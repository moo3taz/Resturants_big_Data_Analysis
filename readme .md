# 🍽️ Arabic Restaurant Orders: End-to-End Big Data Analytics (11M+ Rows)

An end-to-end Data Engineering and Business Intelligence project processing and analyzing over **11 million Arabic restaurant orders** (`3.06B+` in total revenue). The pipeline ingests multi-format raw data (structured CSVs and semi-structured JSONs), cleans and unifies them at scale in **Databricks**, and connects directly to **Power BI** via **DirectQuery** for live interactive analytics.

---

## 🏗️ Project Architecture

```text
[Raw Data Sources]                [Databricks Lakehouse]               [Power BI]
 7x CSV Files (Structured)   ──┐
                               ├──► PySpark / SQL Cleaning ──► Gold Table ──► DirectQuery ──► Interactive
 2x JSON Files (Nested/Logs) ──┘    & Schema Standardization   (11M+ Rows)     Connection      Dashboard
```

1. **Data Ingestion:** Combined 7 structured CSV transactional files with 2 semi-structured/unstructured JSON files containing order details and customer reviews.
2. **Big Data Processing (Databricks):**
   - Parsed and flattened nested JSON structures using PySpark.
   - Standardized schemas, handled missing/malformed records, and removed duplicates.
   - Joined all sources into a unified, analytics-ready master table (`all_restaurants_clean`).
3. **Live Connection (DirectQuery):** Connected Power BI directly to the Databricks SQL Warehouse to query 11M+ rows without local storage overhead.
4. **Data Modeling & Visualization (Power BI):** Built optimized DAX measures and interactive dashboards to track revenue, order volume, branch performance, and customer ratings.

---

## 📊 Key Analytical Insights

Analysis of **11,000,000+ orders** across **2020–2025** uncovered five actionable business findings:

1. **Revenue is Driven by Frequency, Not Basket Size:**
   - **11M orders** generated **3.06B** in revenue, resulting in an Average Order Value (AOV) of **275.81**.
   - *Takeaway:* Upselling and increasing basket size represent the largest untapped revenue levers.
2. **Customers Are Indifferent, Not Angry:**
   - **64%** of orders are rated 4–5 stars, while only **2%** are rated 1–2 stars—leaving **34%** sitting at exactly **3 stars**.
   - *Takeaway:* Converting the neutral 3-star segment into satisfied customers offers the highest ROI.
3. **Quality Has Remained Flat Over Five Years:**
   - Average customer rating held steady at **3.70** from **2020 to 2025** with minimal variance.
   - *Takeaway:* A flat trend line over time signals that performance bottlenecks are operational/location-based rather than seasonal or time-driven.
4. **Location Matters More Than Time:**
   - Average ratings drop from **3.8** in top-performing branches to **3.5** in the weakest branches (**0.3-star gap**).
   - *Takeaway:* Standardizing operations in underperforming branches is the fastest path to improving overall brand rating.
5. **Delivery Channel Is Not the Bottleneck:**
   - All order channels (**Dine-in, Delivery, and Takeaway**) average around **3.7 stars**.
   - *Takeaway:* Focus improvement efforts on branch-level execution rather than specific fulfillment channels.

---

## 🛠️ Tech Stack

- **Data Processing & Engineering:** Databricks, Apache Spark (PySpark), Databricks SQL
- **Data Storage:** Delta Lake (`all_restaurants_clean`)
- **BI & Visualization:** Microsoft Power BI (DirectQuery, DAX, Query Optimization)
- **Data Formats:** CSV, JSON

---

## ⚡ Performance Optimizations

Working with 11M+ rows in **DirectQuery** mode required specific tuning to keep dashboard interactions responsive:
- Utilized **Pause Visuals** during report authoring to batch query execution.
- Optimized DAX measures (minimizing heavy row-by-row iterators and complex `DISTINCTCOUNT` operations over raw columns).
- Designed clean, focused report pages to limit concurrent queries sent to the Databricks SQL endpoint.

---

## 📸 Dashboard Preview

> *Tip: Upload screenshots of your Power BI dashboard into a `/screenshots` folder in your repository and link them below.*

```markdown
![Overview Dashboard](screenshots/overview_dashboard.png)
```

---

## 🚀 How to Reproduce

1. **Databricks Setup:**
   - Upload the raw CSV and JSON files to DBFS or cloud storage.
   - Run the PySpark/SQL notebooks in `/notebooks` to parse, clean, and join the datasets into the final `all_restaurants_clean` Delta table.
2. **Power BI Connection:**
   - Open the `.pbix` file in **Power BI Desktop**.
   - Go to **Transform data > Data source settings** and update the Databricks Server Hostname and HTTP Path to point to your SQL Warehouse.
   - Authenticate using your Databricks Personal Access Token (PAT) or Azure AD credentials.

---

## 📬 Contact

Feel free to connect or reach out if you have questions about the data pipeline or dashboard design!
- **LinkedIn:** [Your LinkedIn Profile Link]
- **GitHub:** [Your GitHub Profile Link]