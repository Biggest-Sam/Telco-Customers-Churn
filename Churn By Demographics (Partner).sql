-- Churn by partner
SELECT
    Partner AS Has_Partner,
    COUNT(*) AS Total_Customers,    SUM(        CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END    ) AS Churned_Customers,
    ROUND(
        SUM(            CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END        ) * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM telco_customer_churn
GROUP BY Partner
ORDER BY Churn_Rate_Percentage DESC;

