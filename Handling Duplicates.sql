-- Checking for duplicates

SELECT COUNT(*) AS Total_Duplicate_IDs
FROM (
    SELECT customerID
    FROM telco_customer_churn
    GROUP BY customerID
    HAVING COUNT(*) > 1
) AS duplicates;
