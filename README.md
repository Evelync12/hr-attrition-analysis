# HR Employee Attrition Analysis (SQL)

## Business Question
What factors are most associated with employee attrition, and which departments/roles are at highest risk of losing people?

## Data Source
[IBM HR Analytics Employee Attrition & Performance dataset](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset) (Kaggle) - 1,470 employee records including department, tenure, overtime status, job satisfaction, and attrition outcome.

## Tools Used
- Google BigQuery (SQL)
- Dataset uploaded and queried directly in BigQuery Studio

## Approach
Starting from basic headcount and attrition-rate breakdowns, the analysis progressively layers in more specific drivers (overtime, tenure, satisfaction) before combining them into a multi-factor risk score using a CTE. Techniques used include aggregate functions, conditional (`CASE WHEN`) logic, window functions, and Common Table Expressions (CTEs).

## Queries & Findings

| # | File | What it does | Key finding |
|---|------|--------------|--------------|
| 1 | `1_headcount_by_department.sql` | Headcount per department | R&D is the largest department at 961 employees, followed by Sales (446) and HR (63) |
| 2 | `2_attrition_rate_by_department.sql` | Attrition rate by department | Sales has the largest attrition rate at 20.6%, followed by HR (19%) and R&D (13.8%) |
| 3 | `3_overtime_attrition_rate.sql` | Attrition rate by overtime status | Employees working overtime left at 30.5% vs 10.4% for those who didn't |
| 4 | `4_attrition_running_total_by_tenure.sql` | Cumulative attrition by years at company | Attrition is heavily front-loaded, with 43% of all departures happening in the first 2 years |
| 5 | `5_job_satisfaction_vs_attrition.sql` | Attrition rate by job satisfaction score | Attrition rate declined steadily with job satisfaction, from 22.8% at the lowest score down to 11.3% at the highest, nearly double the attrition rate for the least satisfied employees |
| 6 | `6_multi_factor_attrition_risk_by_team.sql` | Combines overtime, low satisfaction, and low tenure into a risk score per department/role, compared against actual attrition | Sales Representatives had both the highest average risk score (1.27) and the highest actual attrition rate (39.8%). The risk score tracked closely with real attrition, validating overtime, tenure, and satisfaction as meaningful combined predictors |

## Visuals

**Attrition rate by department**

![Attrition rate by department](SQL%20Screenshots/Screenshot2_attrition_rate_by_department.png)

**Multi-factor attrition risk by team**

![Multi-factor attrition risk by team](SQL%20Screenshots/Screenshot6_multi_factor_attrition_risk_by_team.png)

## Repository Structure
```
├── SQL Queries/
│   ├── 1_headcount_by_department.sql
│   ├── 2_attrition_rate_by_department.sql
│   ├── 3_overtime_attrition_rate.sql
│   ├── 4_attrition_running_total_by_tenure.sql
│   ├── 5_job_satisfaction_vs_attrition.sql
│   └── 6_multi_factor_attrition_risk_by_team.sql
└── SQL Screenshots/
│   ├── Screenshot1_headcount_by_department.png
│   ├── Screenshot2_attrition_rate_by_department.png
│   ├── Screenshot3_overtime_attrition_rate.png
│   ├── Screenshot4_attrition_running_total_by_tenure
│   ├── Screenshot5_job_satisfaction_vs_attrition.png
│   └── Screenshot6_multi_factor_attrition_risk_by_team.png
├── README.md
```

## Skills Demonstrated
- Aggregate functions (`COUNT`, `SUM`, `AVG`)
- Conditional logic (`CASE WHEN`)
- Window functions (`SUM() OVER (ORDER BY ...)`)
- Common Table Expressions (CTEs)
- Translating business questions into SQL and actionable findings
