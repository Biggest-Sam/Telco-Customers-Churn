-- Churn by dependents
SELECT    Dependents AS Has_Dependents,
    COUNT(*) AS Total_Customers,
    SUM(        CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END    ) AS Churned_Customers,
    ROUND(        SUM(
            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END        ) * 100.0 / COUNT(*)
    ) AS Churn_Rate_Percentage
FROM telco_customer_churn
GROUP BY Dependents
ORDER BY Churn_Rate_Percentage DESC;
