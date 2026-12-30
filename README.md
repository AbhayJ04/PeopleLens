# PeopleLens | HR Attrition Analytics
SQL · Excel · Power BI

Portfolio case study: measure attrition by department, tenure, satisfaction and workload; propose retention interventions. All 1,400 rows are synthetic, generated with seed 42. Early-tenure attrition was deliberately set to 30% versus 10% for longer tenure; the analysis verifies a designed scenario, not a real discovery. Other associations are also influenced by the generation logic. No actual employee data or causal claims.

## Quick start
1. Open `excel/PeopleLens.xlsx` in Excel. Dashboard formulas reference the Employees sheet; the current range covers exactly 1,400 records. Expand references if adding records. Employee table supports sorting/filtering; dashboard shows overall segment summaries (not filter-linked).
2. Open `sql/peoplelens.sqlite` in DB Browser for SQLite or run `python run_sql.py` from this folder. All 11 queries are in `sql/analysis.sql`; verified output in `sql/query_results.txt`. No server required.
3. Open Power BI Desktop and follow `powerbi/BUILD_GUIDE.md` using `powerbi/measures.dax` and `powerbi/PeopleLens-theme.json`. Save the native PBIX in `powerbi/`.
4. Publish the report and add its public URL and screenshots to this README. Upload the project to GitHub.

## Project links
- Live Power BI report: https://public.tableau.com/app/profile/abhaykumar.jha/viz/PeopleLens/Dashboard2
- GitHub repository: https://github.com/AbhayJ04/PeopleLens

## Data dictionary
EmployeeID: unique synthetic ID; Department and JobRole: category; Age: years; TenureYears: completed years; TenureBand: under 2 or 2+; JobSatisfaction and WorkLifeBalance: ordinal 1–4 (low to high); Overtime: Yes/No; MonthlyIncome: illustrative monetary units, not a real currency; Attrition: Yes/No exit status. One record per employee; no observation dates, so this is an exit share, not annual turnover.

## Findings and recommendation
210 of 1,400 employees have exit status (15%). Early tenure: 105/350 (30%); longer tenure: 105/1,050 (10%); ratio 3.0. Sales 15.76%, IT 13.25%; overtime 19.95% vs 13.05%; satisfaction score 4 has 7.11% attrition. These descriptive associations cannot establish causation. Department differences are small and may be confounded by tenure and role.

Propose a 30/60/90-day onboarding plan, buddy system, manager check-ins, workload review and stay interviews. Pilot with new hires; compare 90-day and 12-month retention against a comparable cohort with equal follow-up periods. Monitor completion, survey satisfaction, and retention; collect exit dates and cohort start dates before calculating time-based turnover. Do not use individual risk scores to make employment decisions.

## Reproducibility
The included CSV and SQLite database are the reproducible source snapshot. Run `python run_sql.py` to reproduce the SQL analysis.

## Portfolio description
Built a SQL and Excel HR attrition case study using 1,400 synthetic employee records. Validated a designed 3× early-tenure attrition scenario and proposed a structured onboarding pilot. Power BI implementation kit included; add interactive dashboard claim only after assembling it.
