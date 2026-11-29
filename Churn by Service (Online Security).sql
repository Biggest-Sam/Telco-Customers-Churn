-- online security
SELECT
    OnlineSecurity AS Online_Security, COUNT(*) AS Total_Customers,
    SUM(  CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) AS Churned_Customers,
    ROUND(
        SUM(CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END) * 100.0 / COUNT(*)
    ) AS Churn_Rate_Percentage
FROM telco_customer_churn
GROUP BY OnlineSecurity
ORDER BY Churn_Rate_Percentage DESC;
