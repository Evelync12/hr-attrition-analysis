WITH risk_flags AS (
    SELECT
        EmployeeNumber,
        Department,
        JobRole,
        YearsAtCompany,
        OverTime,
        JobSatisfaction,
        Attrition,
        CASE WHEN OverTime = TRUE THEN 1 ELSE 0 END AS overtime_flag,
        CASE WHEN JobSatisfaction <= 2 THEN 1 ELSE 0 END AS low_satisfaction_flag,
        CASE WHEN YearsAtCompany <= 2 THEN 1 ELSE 0 END AS low_tenure_flag
    FROM `hr-analytics-506603.HRAnalyticsSQL.HR-Employee-Attrition`
)
SELECT
    Department,
    JobRole,
    COUNT(*) AS total_employees,
    SUM(overtime_flag + low_satisfaction_flag + low_tenure_flag) AS total_risk_score,
    ROUND(AVG(overtime_flag + low_satisfaction_flag + low_tenure_flag), 2) AS avg_risk_score,
    ROUND(100.0 * SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) / COUNT(*), 1) AS actual_attrition_rate_pct
FROM risk_flags
GROUP BY Department, JobRole
ORDER BY avg_risk_score DESC;