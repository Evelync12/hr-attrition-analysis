SELECT
    JobSatisfaction,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) AS left_company,
    ROUND(100.0 * SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) / COUNT(*), 1) AS attrition_rate_pct
FROM `hr-analytics-506603.HRAnalyticsSQL.HR-Employee-Attrition`
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;