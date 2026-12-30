-- Overview
SELECT COUNT(*) employees, SUM(Attrition='Yes') exits, ROUND(100.0*AVG(Attrition='Yes'),2) attrition_pct FROM employees;

-- Quality checks
SELECT COUNT(*) AS records, COUNT(DISTINCT EmployeeID) AS unique_ids, SUM(CASE WHEN Department IS NULL OR Attrition IS NULL OR TenureYears IS NULL OR JobSatisfaction NOT BETWEEN 1 AND 4 OR WorkLifeBalance NOT BETWEEN 1 AND 4 OR TenureYears<0 OR MonthlyIncome<=0 THEN 1 ELSE 0 END) AS invalid_rows FROM employees;

-- Department
SELECT Department, COUNT(*) employees, SUM(Attrition='Yes') exits, ROUND(100.0*AVG(Attrition='Yes'),2) attrition_pct FROM employees GROUP BY Department ORDER BY attrition_pct DESC;

-- TenureBand
SELECT TenureBand, COUNT(*) employees, SUM(Attrition='Yes') exits, ROUND(100.0*AVG(Attrition='Yes'),2) attrition_pct FROM employees GROUP BY TenureBand ORDER BY attrition_pct DESC;

-- JobSatisfaction
SELECT JobSatisfaction, COUNT(*) employees, SUM(Attrition='Yes') exits, ROUND(100.0*AVG(Attrition='Yes'),2) attrition_pct FROM employees GROUP BY JobSatisfaction ORDER BY attrition_pct DESC;

-- Overtime
SELECT Overtime, COUNT(*) employees, SUM(Attrition='Yes') exits, ROUND(100.0*AVG(Attrition='Yes'),2) attrition_pct FROM employees GROUP BY Overtime ORDER BY attrition_pct DESC;

-- WorkLifeBalance
SELECT WorkLifeBalance, COUNT(*) employees, SUM(Attrition='Yes') exits, ROUND(100.0*AVG(Attrition='Yes'),2) attrition_pct FROM employees GROUP BY WorkLifeBalance ORDER BY attrition_pct DESC;

-- JobRole
SELECT JobRole, COUNT(*) employees, SUM(Attrition='Yes') exits, ROUND(100.0*AVG(Attrition='Yes'),2) attrition_pct FROM employees GROUP BY JobRole ORDER BY attrition_pct DESC;

-- Salary bands
SELECT CASE WHEN MonthlyIncome<5000 THEN 'Under 5000' WHEN MonthlyIncome<10000 THEN '5000-9999' ELSE '10000+' END AS salary_band, COUNT(*) employees, SUM(Attrition='Yes') exits, ROUND(100.0*AVG(Attrition='Yes'),2) attrition_pct FROM employees GROUP BY 1 ORDER BY 4 DESC;

-- Tenure risk ratio
SELECT ROUND(AVG(CASE WHEN TenureYears<2 THEN 1.0*(Attrition='Yes') END)/NULLIF(AVG(CASE WHEN TenureYears>=2 THEN 1.0*(Attrition='Yes') END),0),2) AS rate_ratio FROM employees;

-- Department and tenure
SELECT Department, TenureBand, COUNT(*) employees, SUM(Attrition='Yes') exits, ROUND(100.0*AVG(Attrition='Yes'),2) attrition_pct FROM employees GROUP BY 1,2 ORDER BY 1,2;