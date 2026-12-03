# NYC 311 Service Request Analysis (October 2026)

End-to-end data cleaning, exploratory SQL analysis, and interactive Tableau dashboard analyzing **347,650** NYC 311 service requests from October 2026.

## Interactive Dashboard
- **Live Tableau Public Viz:** [NYC 311 Service Request Analysis](https://public.tableau.com/app/profile/jonathan.spiff/viz/NYC311ServiceRequestAnalysis/Dashboard1)

![NYC 311 Service Request Analysis Dashboard](docs/dashboard_preview.png)

## Key Findings
- **Top Complaint Drivers:** `Illegal Parking` (59,708 tickets) and `Noise - Residential` (35,425 tickets) account for the largest share of October 2026 service volume.
- **Agency Workload vs. Resolution Speed:** NYPD handled the highest request volume (~157K tickets) with an average resolution time under 3 hours, whereas housing and infrastructure agencies (HPD, DOB, DPR) averaged 180–300 hours per ticket.
- **Borough Turnaround:** Brooklyn generated the highest complaint volume (113,754 tickets), while Queens recorded the slowest average resolution time across boroughs.
- **Submission Channels:** Mobile app submissions resolved significantly faster (~18.7 hours on average) than online (~82.7 hours) or phone (~103.5 hours) requests.

## Repository Structure
- `01_staging.sql` — Raw table schema and bulk CSV ingestion into MySQL
- `02_cleaning.sql` — Deduplication, timestamp standardization, null handling, and SLA/resolution feature engineering
- `03_analysis.sql` — Exploratory SQL queries covering complaint rankings, borough equity, agency SLAs, and channel performance
- `04_exporting.sql` — Clean dataset export query for Tableau visualization
- `docs/dashboard_preview.png` — Static preview of the published Tableau Public dashboard
