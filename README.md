![Dashboard Cover](doc/Screenshot%202026-12-03%20200849.png)

# Services Executive Dashboard

## Overview
Executive dashboard for a professional services firm analyzing **48K services** across **5 departments** and **4 regions** for **2023** (synthetic data), tracking revenue, billable hours, and client KPIs.

## Architecture
* **Database (SQL Server):** Merged raw sources into a clean analytical view (`view table.sql`).
* **BI & Modeling (Power BI):** Import mode with a star schema, dedicated Calendar table, separate Measures table, and custom DAX calculations.

## Key Findings
* **Revenue Concentration:** Total revenue reached **$195M**, with the **UK generating 38%** of the total.
* **Volume vs. Pricing:** Regional revenue differences are driven by service volume rather than pricing—**Avg Hourly Rate** remains consistent (**890–905**) across all regions, while the UK logged **18K services** compared to **6K in Nigeria**.
* **No Seasonality:** Monthly revenue stays steady between **$14.9M and $17.2M**, indicating no seasonal spikes requiring budget shifts.

## Data & Modeling Notes
* **Weighted Avg Hourly Rate:** Calculated as `DIVIDE([Total Revenue], [Total Hours])` instead of a simple `AVERAGE` so short services don't skew the rate.
* **Safe MoM %:** Month-over-Month growth only displays when a single month is selected (`HASONEVALUE`) to prevent misleading time-intelligence totals.
* **Data Limitations:** Client names are truncated at 20 characters with no `Client ID` (making Active Clients an approximation), and the corrupted `service_time` column was excluded.

## Dashboard Preview
![Page 2](doc/Screenshot%202026-12-03%20200858.png)
![Data Model](doc/Screenshot%202026-12-03%20204850.png)

## Repo Structure
```text
├── doc/                   # Dashboard screenshots and cover image
├── services dashboard/    # Power BI Project (.pbip) files
├── view table.sql         # SQL Server data cleaning and view script
└── README.md              # Project documentation
