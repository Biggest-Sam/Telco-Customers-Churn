-- Convert SeniorCitizen 0/1 to No/Yes
SELECT
    customerID,
    CASE
        WHEN SeniorCitizen = 0 THEN 'No'
        WHEN SeniorCitizen = 1 THEN 'Yes'
        ELSE 'Unknown'
    END AS SeniorCitizen
FROM telco_customer_churn;
