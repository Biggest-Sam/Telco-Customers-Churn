-- Adding TenureGroup to the list of Column
ALTER TABLE telco_customer_churn
ADD COLUMN TenureGroup VARCHAR(15);
