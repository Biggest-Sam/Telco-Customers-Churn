-- Modifying the senior citizen record
ALTER TABLE telco_customer_churn
MODIFY COLUMN SeniorCitizen VARCHAR(3);

-- Updating the SeniorCitizen column
UPDATE telco_customer_churn
SET SeniorCitizen = CASE
    WHEN SeniorCitizen = '0' THEN 'No'
    WHEN SeniorCitizen = '1' THEN 'Yes'
    ELSE 'Unknown'
END;

-- verifying the update
SELECT
    customerID,
    SeniorCitizen
FROM telco_customer_churn;
