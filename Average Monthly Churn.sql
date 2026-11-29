-- Average monthly charges for churned vs retained customers
SELECT
    Churn AS Customer_Status,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(MonthlyCharges)) AS Average_Monthly_Charges
FROM telco_customer_churn
WHERE Churn IN ('Yes', 'No')
GROUP BY Churn
ORDER BY Average_Monthly_Charges DESC;
