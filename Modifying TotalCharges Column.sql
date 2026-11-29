-- Converting TotalCharges Column to Numbers/Numeric
ALTER TABLE telco_customer_churn
MODIFY COLUMN TotalCharges DECIMAL(10,2);
