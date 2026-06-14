# 🚚 SwiftRoute Logistics Dashboard

### End-to-End Supply Chain & Logistics Analytics in Power BI

## Executive Summary

SwiftRoute Logistics Dashboard is an end-to-end Business Intelligence solution designed to help logistics managers monitor delivery performance, optimize fleet operations, improve hub efficiency, and enhance customer satisfaction.

Using operational data from orders, drivers, vehicles, and distribution hubs, the dashboard transforms raw logistics records into actionable business insights through interactive Power BI reporting.

The solution enables stakeholders to answer critical operational questions:

* Are deliveries being completed on time?
* Which hubs are operating above capacity?
* Which drivers contribute most to delays?
* Which vehicles have the highest maintenance risk?
* How is customer satisfaction impacted by operational performance?

---

# Business Problem

Logistics organizations operate across multiple hubs, drivers, and vehicle fleets while managing thousands of deliveries.

Without centralized analytics, decision-makers face challenges such as:

* Limited visibility into delivery performance
* Difficulty identifying operational bottlenecks
* Inefficient fleet utilization
* Inconsistent customer experience
* Reactive rather than proactive decision-making

The objective of this project was to build a centralized analytics platform that provides operational transparency and supports data-driven decision-making across the logistics network.

---

# Solution Approach

A multi-page Power BI dashboard was developed to monitor key logistics KPIs and provide drill-down analysis across hubs, drivers, and vehicles.

The solution combines:

* Data Modeling
* Power Query Transformations
* DAX Calculations
* KPI Design
* Interactive Reporting
* Drill-Through Analytics

The dashboard delivers both executive-level summaries and operational-level diagnostics.

---

# Dataset Overview

The solution analyzes logistics operations across:

| Metric            | Scale  |
| ----------------- | ------ |
| Orders            | 1,156+ |
| Drivers           | 55     |
| Vehicles          | 45     |
| Distribution Hubs | 6      |
| Dashboard Pages   | 4      |

The data model includes order transactions, driver information, hub capacity data, vehicle maintenance records, and customer satisfaction metrics.

---

# Key Performance Indicators

The Executive Dashboard focuses on four core business metrics:

### Total Orders

Measures overall operational volume.

### On-Time Delivery Rate

Measures delivery performance against promised timelines.

### Customer Satisfaction (CSAT)

Evaluates customer experience and service quality.

### Average Delivery Time

Tracks operational efficiency across the logistics network.

April 2024 performance snapshot:

| KPI                   |      Result |
| --------------------- | ----------: |
| Total Orders          |       1,156 |
| On-Time Delivery Rate |      80.50% |
| Customer Satisfaction |      84.17% |
| Average Delivery Time | 35.78 Hours |

---

# Dashboard Architecture

## 1. Executive Overview

Provides a high-level summary of operational performance.

### Business Questions Answered

* How many orders were processed?
* Are delivery SLAs being achieved?
* Is customer satisfaction improving?
* How does current performance compare to the previous month?

---

## 2. Driver Performance Analytics

Evaluates workforce efficiency and delivery performance.

### Analysis Included

* Driver Experience vs Rating
* Delay Contribution Analysis
* Driver Performance Profiles
* Monthly Delivery Trends
* Drill-Through Performance Evaluation

### Business Value

Helps management identify high-performing drivers, training opportunities, and delay contributors.

---

## 3. Hub Operations Analytics

Monitors hub capacity utilization and operational efficiency.

### Analysis Included

* Orders Processed vs Capacity
* Hub Performance Ranking
* Daily Processing Time Heatmap
* Workload Distribution

### Business Value

Supports capacity planning and identifies bottlenecks within the logistics network.

---

## 4. Fleet & Vehicle Analytics

Provides visibility into fleet utilization and maintenance risk.

### Analysis Included

* Active vs Inactive Vehicles
* Vehicle Utilization
* Vehicle Age vs Breakdown Analysis
* Breakdown Frequency by Vehicle
* Orders by Vehicle Type

### Business Value

Supports preventive maintenance planning and fleet optimization.

---

# Key Business Insights

### Delivery Performance

* On-Time Delivery Rate achieved 80.5%.
* Average delivery time remained below 36 hours.
* Customer Satisfaction exceeded 84%.

### Hub Performance

* Houston Hub processed the highest order volume.
* Hub processing times varied across locations, indicating operational efficiency differences.

### Driver Performance

* Delay rates varied significantly across drivers.
* Experience and rating analysis revealed opportunities for targeted training.

### Fleet Performance

* 73.33% of vehicles were active.
* Vehicle age showed correlation with breakdown frequency.
* Certain vehicle models generated significantly higher maintenance events.

---

# Technical Implementation

### Power BI

* Multi-page dashboard design
* Interactive navigation
* Drill-through functionality
* Dynamic filtering

### DAX

* KPI calculations
* Month-over-Month comparisons
* Performance ranking measures
* Time intelligence calculations

### Data Modeling

* Star Schema Design
* Fact & Dimension Modeling
* Relationship Optimization

### Power Query

* Data cleansing
* Data transformation
* Feature preparation

---

# Repository Contents

```text
SwiftRoute-Logistics-Dashboard
│
├── SwiftRoute_Dashboard.pbix
├── screenshots/
├── data/
├── docs/
│   ├── Business Requirements.docx
│   ├── Domain Knowledge.docx
│   └── Logistics Dashboard.pdf
├── assets/
└── README.md
```

---

# Dashboard Preview

## Executive Overview

![Overview](screenshots/1_overview.png)

## Drivers Overview

![Drivers](screenshots/2_drivers.png)

## Hubs Overview

![Hubs](screenshots/3_hubs.png)

## Vehicles Overview

![Vehicles](screenshots/4_vehicles.png)

---

# Skills Demonstrated

* Power BI Development
* Business Intelligence Reporting
* Data Modeling
* DAX
* Power Query
* KPI Design
* Logistics Analytics
* Supply Chain Analytics
* Fleet Performance Analysis
* Data Storytelling
* Business Requirement Translation

---

# Conclusion

This project demonstrates the complete lifecycle of a Business Intelligence solution—from understanding business requirements and domain knowledge to designing KPIs, building a scalable data model, developing analytical dashboards, and delivering actionable business insights.

The dashboard enables logistics stakeholders to improve operational efficiency, reduce delays, optimize fleet utilization, and make informed decisions using data.
