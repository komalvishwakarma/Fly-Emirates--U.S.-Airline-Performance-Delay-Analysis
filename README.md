# Fly Emirates – U.S. Airline Performance & Delay Analysis

## Project Overview

This project analyzes U.S. airline performance and delay patterns using a large-scale flight dataset. The focus is on understanding operational efficiency, identifying delay causes, and benchmarking airline performance.

An interactive **Power BI dashboard** was developed to visualize key performance indicators such as on-time performance, delays, cancellations, and seasonal trends.

---

## Problem Statement

Airline operations are highly sensitive to delays, cancellations, and inefficiencies, which directly impact customer satisfaction and operational costs.

This project aims to:

- Analyze airline performance using large-scale flight data  
- Identify key factors contributing to delays and cancellations  
- Compare performance across airlines  
- Provide actionable insights to improve operational efficiency  

---

## Tools & Technologies

- SQL (MySQL)  
- Python (Pandas – Data Cleaning)  
- Power BI (Dashboarding)  
- Excel  

---

## Dataset

- 5.8+ million flight records  
- Includes airline data, delays, cancellations, and operational metrics  

Key fields:

- Airline  
- Flight status (on-time, delayed, cancelled)  
- Arrival & departure delays  
- Cancellation reasons  
- Origin & destination airports  
- Monthly and daily flight trends  

---

## Project Workflow

### 1. Data Cleaning
- Cleaned raw dataset using Python (Pandas)  
- Handled missing and inconsistent values  
- Prepared structured dataset for analysis  

### 2. SQL Analysis
- Imported data into MySQL  
- Created queries and views for analysis  
- Extracted KPIs and performance metrics  

### 3. Dashboard Development
- Connected SQL to Power BI  
- Built an interactive dashboard  
- Designed visualizations for business insights  

---

## Key Performance Indicators (KPIs)

- **Total Flights:** 5.8M+  
- **On-Time Performance (OTP):** ~81.87%  
- **Cancellation Rate:** ~2%  
- **Average Departure Delay:** ~9.4 mins  
- **Average Arrival Delay:** ~4.4 mins  

---

## Dashboard Preview

![Airline Dashboard1](dashboard1.png)
![Airline Dashboard2](dashboard2.png)

---

## Key Insights

### Airline Performance
- Hawaiian Airlines (HA), Alaska (AS), and Delta (DL) show the **highest on-time performance**  
- Low-cost carriers like Spirit (NK) and Frontier (F9) show **higher delays and lower OTP**  

---

### Delay Analysis
- **Departure delays are consistently higher than arrival delays**  
- Major delay contributors:
  - Late Aircraft Delays  
  - Airline Delays  
  - Air System Delays  

---

### Seasonal Trends
- **Peak flight volume:** May to July (summer season)  
- **Highest delays:** June  
- **Lowest delays:** September–October  

---

### Cancellation Analysis
- Majority of cancellations are due to **Reason B (dominant cause)**  
- Weather and airline-related issues contribute significantly  

---

### Airport Insights
- Certain airports (e.g., 13964, ILG) show **higher delays**  
- Indicates possible congestion or infrastructure issues  

---

## Business Recommendations

- Improve operations for low-performing airlines (e.g., Spirit, Frontier)  
- Adopt best practices from high-performing airlines (Delta, Alaska)  
- Strengthen planning for peak travel seasons (summer months)  
- Investigate the major cancellation cause (Reason B)  
- Optimize operations at high-delay airports  

---

## Conclusion

This project highlights critical performance gaps and delay patterns in airline operations.

The dashboard enables stakeholders to:

- Monitor KPIs in real-time  
- Identify inefficiencies  
- Make data-driven operational decisions  

It demonstrates strong skills in **SQL analysis, data processing, and business intelligence reporting**.

---

## Repository Structure

```text
Fly-Emirates-U.S.-Airline-Performance-Delay-Analysis
│
├── fly_emirates.sql
├── Fly_Emirates_Delay_Analysis_Presentation.pptx
```
