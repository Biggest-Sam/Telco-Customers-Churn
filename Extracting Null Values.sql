-- Getting NULL values
SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE
        WHEN TotalCharges IS NULL
          OR TRIM(TotalCharges) = ''
        THEN 1 ELSE 0
    END) AS Blank_TotalCharges
FROM telco_customer_churn;
