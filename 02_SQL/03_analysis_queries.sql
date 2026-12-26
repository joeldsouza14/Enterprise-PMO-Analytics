-- Enterprise PMO Analytics | 15 analytical SQL queries
-- MySQL / MariaDB. Synthetic portfolio, financial and resource data Jun-Nov 2026.
-- Read-only analysis: execute individually to inspect each result.
USE enterprise_pmo;

-- Data validation
SELECT 'Projects' AS Table_Name, COUNT(*) AS Total FROM projects
UNION ALL SELECT 'Financials', COUNT(*) FROM financials
UNION ALL SELECT 'Resources', COUNT(*) FROM resources
UNION ALL SELECT 'Milestones', COUNT(*) FROM milestones
UNION ALL SELECT 'Risks', COUNT(*) FROM risks;

-- 01. Portfolio health by RAG status
SELECT RAG_Status, COUNT(*) AS Total_Projects
FROM projects
GROUP BY RAG_Status
ORDER BY Total_Projects DESC;

-- 02. Projects by delivery status
SELECT Status, COUNT(*) AS Total_Projects
FROM projects
GROUP BY Status
ORDER BY Total_Projects DESC;

-- 03. Project completion rate
SELECT COUNT(*) AS Total_Projects,
       SUM(CASE WHEN Status = 'Completed' THEN 1 ELSE 0 END) AS Completed_Projects,
       ROUND(SUM(CASE WHEN Status = 'Completed' THEN 1 ELSE 0 END)
             * 100.0 / NULLIF(COUNT(*), 0), 2) AS Completion_Rate
FROM projects;

-- 04. Portfolio budget versus actual cost
-- Positive cost variance denotes an overrun.
SELECT SUM(Budget_Cost_EUR) AS Total_Budget,
       SUM(Actual_Cost_EUR) AS Total_Actual_Cost,
       SUM(Actual_Cost_EUR) - SUM(Budget_Cost_EUR) AS Cost_Variance
FROM financials;

-- 05. Projects exceeding their recorded budgets
SELECT p.Project_ID, p.Project_Name,
       SUM(f.Budget_Cost_EUR) AS Budget,
       SUM(f.Actual_Cost_EUR) AS Actual_Cost,
       SUM(f.Actual_Cost_EUR) - SUM(f.Budget_Cost_EUR) AS Cost_Variance
FROM projects p
INNER JOIN financials f ON p.Project_ID = f.Project_ID
GROUP BY p.Project_ID, p.Project_Name
HAVING Cost_Variance > 0
ORDER BY Cost_Variance DESC;

-- 06. Portfolio revenue, profit (recorded revenue less cost) and margin
SELECT SUM(Actual_Revenue_EUR) AS Total_Revenue,
       SUM(Actual_Cost_EUR) AS Total_Cost,
       SUM(Actual_Revenue_EUR) - SUM(Actual_Cost_EUR) AS Total_Profit,
       ROUND((SUM(Actual_Revenue_EUR) - SUM(Actual_Cost_EUR))
             * 100.0 / NULLIF(SUM(Actual_Revenue_EUR), 0), 2) AS Profit_Margin_Pct
FROM financials;

-- 07. Portfolio billable utilisation (weighted by available hours)
SELECT SUM(Available_Hours) AS Total_Available_Hours,
       SUM(Worked_Hours) AS Total_Worked_Hours,
       SUM(Billable_Hours) AS Total_Billable_Hours,
       ROUND(SUM(Billable_Hours) * 100.0 /
             NULLIF(SUM(Available_Hours), 0), 2) AS Utilisation_Pct
FROM resources;

-- 08. Ten projects with the lowest billable utilisation
SELECT p.Project_ID, p.Project_Name,
       SUM(r.Available_Hours) AS Available_Hours,
       SUM(r.Billable_Hours) AS Billable_Hours,
       ROUND(SUM(r.Billable_Hours) * 100.0 /
             NULLIF(SUM(r.Available_Hours), 0), 2) AS Utilisation_Pct
FROM projects p
INNER JOIN resources r ON p.Project_ID = r.Project_ID
GROUP BY p.Project_ID, p.Project_Name
ORDER BY Utilisation_Pct ASC
LIMIT 10;

-- 09. In-progress projects forecast to finish late
SELECT Project_ID, Project_Name, Planned_End_Date, Forecast_End_Date,
       DATEDIFF(Forecast_End_Date, Planned_End_Date) AS Delay_Days,
       RAG_Status
FROM projects
WHERE Status = 'In Progress'
  AND Forecast_End_Date > Planned_End_Date
ORDER BY Delay_Days DESC;

-- 10. Milestone status distribution
SELECT Status, COUNT(*) AS Total_Milestones
FROM milestones
GROUP BY Status
ORDER BY Total_Milestones DESC;

-- 11. On-time versus late completed milestones
SELECT COUNT(*) AS Completed_Milestones,
       SUM(CASE WHEN Actual_Date <= Planned_Date THEN 1 ELSE 0 END) AS On_Time,
       SUM(CASE WHEN Actual_Date > Planned_Date THEN 1 ELSE 0 END) AS Late
FROM milestones
WHERE Status = 'Completed';

-- 12. Risk register status distribution
SELECT Risk_Status, COUNT(*) AS Total_Risks
FROM risks
GROUP BY Risk_Status;

-- 13. Active high-scoring risks (probability x impact >= 15)
SELECT p.Project_Name, r.Risk_ID, r.Risk_Category, r.Risk_Description,
       r.Probability, r.Impact,
       r.Probability * r.Impact AS Risk_Score,
       r.Risk_Status, r.Owner
FROM risks r
INNER JOIN projects p ON r.Project_ID = p.Project_ID
WHERE r.Risk_Status <> 'Closed'
  AND r.Probability * r.Impact >= 15
ORDER BY Risk_Score DESC;

-- 14. Financial performance by industry
SELECT p.Industry, COUNT(DISTINCT p.Project_ID) AS Total_Projects,
       SUM(f.Actual_Revenue_EUR) AS Revenue,
       SUM(f.Actual_Cost_EUR) AS Cost,
       SUM(f.Actual_Revenue_EUR) - SUM(f.Actual_Cost_EUR) AS Profit,
       ROUND((SUM(f.Actual_Revenue_EUR) - SUM(f.Actual_Cost_EUR))
             * 100.0 / NULLIF(SUM(f.Actual_Revenue_EUR), 0), 2) AS Margin_Pct
FROM projects p
INNER JOIN financials f ON p.Project_ID = f.Project_ID
GROUP BY p.Industry
ORDER BY Revenue DESC;

-- 15. Consolidated project governance report
-- Aggregate each child table to project grain before joining to avoid fan-out.
-- Delay_Days is forecast end minus planned end (negative means earlier).
WITH Finance AS (
    SELECT Project_ID, SUM(Budget_Cost_EUR) AS Budget,
           SUM(Actual_Cost_EUR) AS Actual_Cost
    FROM financials
    GROUP BY Project_ID
),
Resource AS (
    SELECT Project_ID,
           ROUND(SUM(Billable_Hours) * 100.0 /
                 NULLIF(SUM(Available_Hours), 0), 2) AS Utilisation
    FROM resources
    GROUP BY Project_ID
),
Risk AS (
    SELECT Project_ID, COUNT(*) AS High_Risks
    FROM risks
    WHERE Probability * Impact >= 15 AND Risk_Status <> 'Closed'
    GROUP BY Project_ID
)
SELECT p.Project_ID, p.Project_Name, p.RAG_Status,
       f.Budget, f.Actual_Cost, f.Actual_Cost - f.Budget AS Cost_Variance,
       r.Utilisation, COALESCE(k.High_Risks, 0) AS High_Risks,
       DATEDIFF(p.Forecast_End_Date, p.Planned_End_Date) AS Delay_Days
FROM projects p
LEFT JOIN Finance f ON p.Project_ID = f.Project_ID
LEFT JOIN Resource r ON p.Project_ID = r.Project_ID
LEFT JOIN Risk k ON p.Project_ID = k.Project_ID
ORDER BY Cost_Variance DESC;
