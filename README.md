# 🚚 Supply Chain Analysis & Performance Dashboard

An end-to-end **Supply Chain Analytics project** built using **Python, MySQL and Microsoft Power BI** to analyze shipment performance, logistics costs, supplier operations, product distribution, delivery efficiency, and supply chain KPIs.

![Supply Chain Dashboard](Screenshot/dashboard_overview.png)

## 📌 Project Overview

Supply chain operations generate large volumes of transactional data related to shipments, vendors, products, freight, and delivery performance. This project transforms raw supply chain data into a structured analytical dataset and an interactive Power BI dashboard designed to support data-driven operational and management decisions.

## 📊 Dataset

- **10,324 shipments**
- **43 countries**
- **73 vendors**

## 🛠️ Tools Used

- **Python (Pandas, NumPy, Matplotlib, Seaborn)** — data cleaning and exploratory analysis in `Python/shipment_Data.ipynb`: fixing column names and data types, handling missing values (median/zero/Unknown fill, dropping rows without load date), removing encoding issues, creating Total Cost and Freight Percentage, exporting the cleaned CSV, and charts including top countries, shipment mode, product groups, distributions and a correlation heatmap
- **MySQL** — supporting analysis queries only; data cleaning was done in Python
- **Microsoft Power BI** — dashboard design, KPI reporting, and data visualization

## 📈 Dashboard Analysis Areas

- Shipment performance and delivery efficiency
- Freight and logistics costs
- Vendor and supplier performance
- Product distribution and country-wise performance
- Supply chain KPIs

## 🔍 Key Insights

- A small number of vendors contribute the majority of shipment volume, indicating high supplier dependency.
- Delivery performance varies significantly across countries and regions.
- Freight cost contributes a substantial share of overall shipment cost, highlighting logistics optimization opportunities.
- Certain product categories show higher shipment frequency but lower delivery efficiency.
- Shipment delays are concentrated among specific vendors and destinations rather than uniformly distributed.

## 🎯 Business Value

The dashboard helps operations and management teams identify delivery bottlenecks, evaluate vendor performance, monitor freight costs, and improve supply chain efficiency through data-driven decisions.
