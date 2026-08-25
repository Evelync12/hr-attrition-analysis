SELECT
    YearsAtCompany,
    SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END) AS attrition_this_year,
    SUM(SUM(CASE WHEN Attrition = TRUE THEN 1 ELSE 0 END)) 
        OVER (ORDER BY YearsAtCompany) AS running_total_attrition
FROM `hr-analytics-506603.HRAnalyticsSQL.HR-Employee-Attrition`
GROUP BY YearsAtCompany
ORDER BY YearsAtCompany;