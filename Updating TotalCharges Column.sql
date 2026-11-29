-- Updating the TotalCharges Column by setting value to 0
UPDATE telco_customer_churn
SET TotalCharges = 0
WHERE trim(TotalCharges) =''
AND tenure = 0;
