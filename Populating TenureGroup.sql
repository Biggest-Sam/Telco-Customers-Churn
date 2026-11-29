-- Populating the telcogroup column
UPDATE telco_customer_churn
SET TenureGroup =
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN 'Short'
        WHEN tenure BETWEEN 13 AND 24 THEN 'Intermediate'
        WHEN tenure >= 25 THEN 'Long'
        ELSE 'Unknown'
    END;
