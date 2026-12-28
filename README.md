# Ola Ride Booking Analysis

*A data analytics portfolio project using SQL and Power BI*

**Author:** [Ankit Dutta]

> Independent portfolio project, not affiliated with or endorsed by Ola. The figures come from the project dataset and do not describe Ola's actual performance.

## Project Overview

This project analyses ride booking data to understand ride demand, cancellations, revenue and ratings. SQL answers specific business questions, and a five-page Power BI dashboard presents the results.

## Business Problem

Cancelled and incomplete rides mean lost bookings, and poor ratings can affect repeat use. The aim is to find where these happen and which vehicle types, payment methods and customers matter most.

## Business Questions

- How do ride volume and booking status change over time?
- Why are rides cancelled or left incomplete?
- How much booking value comes from each payment method?
- Who are the top customers?
- How do distance and ratings differ by vehicle type?

## Key Findings

- **Success rate:** [X]% of [N] bookings were successful.
- **Cancellations:** the most common reason was [reason], at [X]%.
- **Revenue:** [payment method] contributed the most booking value.
- **Vehicle type:** [type] had the highest total ride distance.
- **Ratings:** [main pattern in driver and customer ratings].

## Data

- **Source:** [name and link, and say if it is synthetic]
- **Size:** [rows] rows, covering [period]
- **Main fields:** booking status, vehicle type, locations, booking value, payment method, ride distance and ratings

## Tools

| Tool | Used for |
|---|---|
| SQL Server | Querying the data |
| Power BI | Interactive dashboard |

## Project Workflow

1. **Requirements:** documented the objectives, questions and KPIs in a [BRD](BRD.pdf).
2. **SQL:** wrote queries for 10 business questions.
3. **Power BI:** built a five-page dashboard.

## Dashboard

### Overall
![Overall](screenshots/Overall-Dashboard.png)

### Vehicle Type
![Vehicle type](screenshots/Vehicle-Dashboard.png)

### Revenue
![Revenue](screenshots/Revenue-Dashboard.png)

### Cancellation
![Cancellation](screenshots/Cancellation-Dashboard.png)

### Ratings
![Ratings](screenshots/Ratings-Dashboard.png)

## Repository Structure

```
data/          ola_dataset.csv
sql/           ola_queries.sql
powerbi/       ola_dashboard.pbix
screenshots/   dashboard images
               BRD.pdf
```

## How to Reproduce

1. Import `data/ola_dataset.csv` into SQL Server.
2. Run the queries in `sql/ola_queries.sql`, changing the table name if yours differs.
3. Open `powerbi/ola_dashboard.pbix` in Power BI Desktop.
