use amazon;

-- Q1: What is each auditor's average quality and productivity score,
-- along with their team and shift?
select a.auditor_id,round(avg(d.quality_score),2)as qual_avg,round(avg(d.productivity_score),2)as prod_avg,
a.team,a.shift from auditors a inner join daily_metrics d
on a.auditor_id=d.auditor_id group by a.auditor_id,a.team,a.shift;


-- Q2: Rank auditors within each team by average quality_score
with audit as(
select a.auditor_id,round(avg(d.quality_score),2)as qual_avg,a.team
from auditors a inner join daily_metrics d
on a.auditor_id=d.auditor_id group by a.auditor_id,a.team),

ranks as(
select auditor_id,qual_avg,team,
rank()over(partition by team order by qual_avg desc)as rnk
from audit)

select * from ranks;


-- Q3: For each auditor find the day-over-day change in quality_score
-- flag any day where it dropped more than 5 points.
with auditor as(
select a.auditor_id,d.quality_score,str_to_date(date,'%d-%m-%Y')as date
from auditors a inner join daily_metrics d
on a.auditor_id=d.auditor_id ),

proc as(
select auditor_id,quality_score,date,
lag(quality_score)over(partition by auditor_id order by date)as prev,
lag(quality_score)over(partition by auditor_id order by date)-quality_score as scorediff
from auditor)

select *,
case
 when prev is null then 'first recorded day - no comparison'
 when scorediff>5 then 'flag: drop >5 pts'
 else 'ok'
 end as flag_status from proc order by auditor_id,date;
 
  
 -- Q4: Find auditors whose productivity_score is in top 10%
 -- but quality_score is in the bottom 25%.
 with top as(
 select auditor_id,
 round(avg(quality_score),2)as qual_avg,
 round(avg(productivity_score),2)as prod_avg
 from daily_metrics group by auditor_id),
 
 ranks as(
 select auditor_id,qual_avg,prod_avg,
 percent_rank()over(order by prod_avg desc)as rnk,
 percent_rank()over(order by qual_avg asc)as rnk1
 from top)
 
 select auditor_id,qual_avg,prod_avg
 from ranks
 where rnk<=0.10 and rnk1<=0.25
 order by prod_avg desc;
 
 
 -- Q5: Compute a 3-day moving average of casses_audited per auditor.
 with clean as(
 select auditor_id,cases_audited,str_to_date(date,'%d-%m-%Y')as date1
 from daily_metrics)
 
 select auditor_id,date1,cases_audited,round(avg(cases_audited)over(partition by auditor_id order by date1
 rows between 2 preceding and current row),2)as moving_avg
 from clean order by auditor_id,date1;
 
 -- Q6: Which shift has the best average quality_score?
 -- Is the difference statistically meaningful or could
 -- it be noise from sample size?
 with top as(
 select a.shift,round(avg(d.quality_score),2)as qual_avg,
 round(stddev(d.quality_score),2)as qual_stddev,
 count(*)as nrecords
 from auditors a inner join daily_metrics d 
 on a.auditor_id=d.auditor_id group by a.shift),
 
 ranks as(
 select shift,qual_avg,qual_stddev,nrecords,rank()over(order by qual_avg desc)as rnk
 from top)
 
 select * from ranks;
 
 
 -- Q7: Find teams where the night shift underperforms the morning shift
 -- by more than X points explain how you would size X.
with perform as(
select a.team,
avg(case when a.shift='morning'then d.quality_score end)as morning_avg,
avg(case when a.shift='night'then d.quality_score end)as night_avg
from auditors a inner join daily_metrics d 
on a.auditor_id=d.auditor_id
group by a.team)

select team,
round(morning_avg,2)as morning_avg,
round(night_avg,2)as night_avg,
round(morning_avg-night_avg,2)as gap
from perform
where (morning_avg-night_avg)>3 order by gap desc;


-- Q8: Identify auditors with no daily_metrics for 10+ consecutive days
-- (data gap detection)
with clean as (
select auditor_id,str_to_date(date,'%d-%m-%Y')as date
from daily_metrics ),

gap as(
select auditor_id,date,lag(date)over(partition by auditor_id order by date)as prev_date,
datediff(date,lag(date)over(partition by auditor_id order by date))as date_gap
from clean)

select  * from gap where date_gap>10
order by auditor_id,date;








