# Auditor Performance Analysis (MySQL + Tableau)

Analysis of auditor quality and productivity using 8 business questions in MySQL and an interactive Tableau dashboard.

![Auditor Performance Dashboard](dashboard_preview.png)

🔗 **Live dashboard:** [View on Tableau Public](https://public.tableau.com/app/profile/suhas.mr/viz/AuditorPerformanceDashboard/Dashboard1)

---

## Overview

The goal is to understand who is performing well, who is fast but sloppy, and whether shift differences are real. The project covers 316 auditors across 6 teams (Alpha to Foxtrot) and 3 shifts (Morning, Afternoon, Night).

| Metric | Value |
|---|---|
| Average quality score | 85.16 |
| Average productivity score | 79.32 |
| Total cases audited | 40,427 |

---

## Tools Used

- MySQL 8.0 and MySQL Workbench (joins, CTEs, window functions)
- Tableau (dashboard)

---

## Data

Two tables in the `amazon` schema, available in the [`data/`](data) folder:

- `auditors`: auditor_id, team, shift
- `daily_metrics`: auditor_id, date, quality_score, productivity_score, cases_audited

> **Note:** All data in this project is synthetic and created for learning purposes. It contains no real or sensitive information.

---

## Business Questions

| # | Question |
|---|---|
| Q1 | Average quality and productivity score per auditor, with team and shift |
| Q2 | Rank auditors within each team by average quality score |
| Q3 | Day-over-day change in quality score; flag drops of more than 5 points |
| Q4 | Auditors with top 10% productivity but bottom 25% quality |
| Q5 | 3-day moving average of cases audited per auditor |
| Q6 | Which shift has the best average quality, and is the difference meaningful? |
| Q7 | Teams where night underperforms morning by more than X points |
| Q8 | Auditors with no metrics for 10+ consecutive days (data gap detection) |

All queries are in [`auditor_analysis.sql`](auditor_analysis.sql). Answers and insights are in [`docs/analysis.md`](docs/analysis.md). Exported results are in [`results/`](results).

---

## Key Insights

- **Fast but sloppy:** 6 auditors (117, 261, 271, 334, 88, 116) have top productivity but low quality and are good candidates for coaching.
- **Shifts:** Night has the highest average quality (85.82), but the gap between shifts is only about 1.3 points and is most likely noise.
- **Night vs morning:** With X = 3 points (an assumed value), only team Delta is flagged, with night 4.72 points below morning.
- **Data gaps:** Many auditors have gaps of 10+ days between records, so some averages rest on few records.

---

## Dashboard

The Tableau dashboard includes KPI cards (quality, productivity, total cases), top 3 auditors by quality, a "Fast but Sloppy" scatter plot, a quality trend with drops above 5 points flagged, quality by shift, and a team filter.

---

## Repository Structure

```
├── README.md
├── auditor_analysis.sql
├── auditor_dashboard.twbx
├── dashboard_preview.png
├── data/
├── results/
└── docs/
    └── analysis.md
```

---

## How to Run

1. Create the schema: `CREATE SCHEMA amazon;`
2. Import the CSV files from `data/` as tables `auditors` and `daily_metrics`.
3. Open `auditor_analysis.sql` and run the queries.
4. Open `auditor_dashboard.twbx` in Tableau Desktop or Tableau Public.

---

## Author

**Suhas M R** · [GitHub](https://github.com/suhasmr29)
