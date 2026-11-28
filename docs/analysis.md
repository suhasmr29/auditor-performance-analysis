# Analysis: Answers and Insights

Queries are in [`auditor_analysis.sql`](../auditor_analysis.sql). Full results are in the [`results/`](../results) folder.

---

## Q1: Average quality and productivity per auditor, with team and shift
**Result:** [`q1_auditor_averages.csv`](../results/q1_auditor_averages.csv)

316 auditors, each with average quality and productivity scores, team and shift. Scores vary a lot between auditors.

---

## Q2: Rank auditors within each team by average quality score
**Result:** [`q2_team_ranking.csv`](../results/q2_team_ranking.csv)

Auditors are ranked inside their own team. Tied scores share the same rank. In team Alpha, auditors 403, 363 and 91 are the top three.

---

## Q3: Day-over-day change in quality score (flag drops above 5 points)
**Result:** [`q3_quality_drops.csv`](../results/q3_quality_drops.csv)

Each auditor's first record has no comparison. Any later record where the score fell by more than 5 points is flagged (for example, auditor 5 dropped 11.9 points).

---

## Q4: Top 10% productivity but bottom 25% quality
**Result:** [`q4_fast_but_sloppy.csv`](../results/q4_fast_but_sloppy.csv)

Six auditors are fast but sloppy: 117, 261, 271, 334, 88 and 116. They are the best candidates for quality coaching.

---

## Q5: 3-day moving average of cases audited per auditor
**Result:** [`q5_moving_avg_cases.csv`](../results/q5_moving_avg_cases.csv)

The moving average smooths out daily spikes and shows each auditor's workload trend.

---

## Q6: Which shift has the best average quality? Is the difference meaningful?
**Result:** [`q6_shift_quality.csv`](../results/q6_shift_quality.csv)

| Shift | Avg quality | Std. deviation | Records |
|---|---|---|---|
| Night | 85.82 | 9.16 | 186 |
| Afternoon | 85.01 | 8.07 | 167 |
| Morning | 84.49 | 8.48 | 147 |

**Insight:** Night has the highest average quality, but the gap between shifts is only about 1.3 points, which is small compared with the spread in scores (about 8 to 9 points). The difference is most likely noise, so no shift can be called clearly better. Night also varies the most, while Afternoon is the most consistent.

---

## Q7: Teams where night underperforms morning by more than X points
**Result:** [`q7_night_vs_morning.csv`](../results/q7_night_vs_morning.csv)

| Team | Morning avg | Night avg | Gap |
|---|---|---|---|
| Delta | 90.36 | 85.64 | 4.72 |

**How X was chosen:** I used X = 3 points as an assumed value for this analysis. In a real business, X would come from past performance trends and agreement with operations stakeholders.

**Insight:** Only Delta crosses the 3-point threshold, with night about 4.7 points below morning. Delta's night shift is worth a closer look (staffing, workload, training).

---

## Q8: Auditors with no metrics for 10+ consecutive days
**Result:** [`q8_data_gaps.csv`](../results/q8_data_gaps.csv)

Many auditors have gaps of 10 days or more between records, some much longer. Data is not logged daily, so some averages rest on few records.
