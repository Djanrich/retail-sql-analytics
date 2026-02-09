# 📊 Sales & Product Performance Analytics (SQL)

## Project Overview
This project analyzes retail sales data using SQL to uncover business insights related to revenue performance, customer behavior, and product effectiveness.

The goal is to simulate how an analytics team transforms raw transactional data into decision-ready metrics for reporting, dashboards, and strategic evaluation.

---

## Business Objectives
The analysis answers key questions such as:

- How is revenue trending over time?
- Which products drive the majority of sales?
- How concentrated is revenue across the catalog?
- Which products are high vs low performers?
- How do customer purchasing patterns evolve?
- Who are the most valuable customers?

---

## Dataset
The project uses a star-schema retail dataset consisting of:

- **fact_sales** → transactional order data  
- **dim_products** → product attributes  
- **dim_customers** → customer information  

---

## Skills Demonstrated
- SQL aggregation & grouping  
- KPI design  
- Window functions  
- Time-series analysis  
- Cohort & lifespan logic  
- Segmentation strategies  
- Reporting layer design  
- Data modeling using views  

---

## Project Structure
---

## Key Analyses Performed

### Exploratory & Foundations
- database & schema inspection  
- dimension distribution  
- measure validation  
- date coverage  

### Revenue Intelligence
- revenue over time  
- cumulative growth  
- customer acquisition  
- category contribution  
- product contribution to total revenue  

### Product Analytics
- total revenue per product  
- total orders  
- total customers  
- quantity sold  
- average selling price (ASP)  
- product lifespan  
- recency  
- performance tiering  

### Customer Analytics
- lifetime value  
- recency  
- tenure  
- order frequency  
- customer segmentation (VIP / Regular / New)  

---

## Reporting Deliverables

Two production-style views were built:

### `report_products`
Provides product-level KPIs including:
- sales performance  
- recency  
- lifespan  
- average revenue metrics  
- performance segments  

### `report_customers`
Provides customer intelligence including:
- lifetime spend  
- tenure  
- recency  
- order behavior  
- age grouping  
- customer tier  

These views are designed to be consumed by BI tools like Tableau or Power BI.

---

## Example Insight
A small percentage of products generate a disproportionately large share of total revenue, indicating strong portfolio concentration and opportunities for prioritization or risk diversification.

---

## Tools Used
- SQL Server  
- SSMS  
---

## Author
Richard Djangmah  
Data / BI Analyst focused on analytics engineering, financial intelligence, and scalable reporting systems.
