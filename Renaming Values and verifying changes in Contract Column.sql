--  Renaming Contract values: Month-to-month = Monthly, 
  -- One year = Annually, Two year = Biennially
UPDATE telco_customer_churn
SET Contract = CASE
    WHEN Contract = 'Month-to-month' THEN 'Monthly'
    WHEN Contract = 'One year' THEN 'Annually'
    WHEN Contract = 'Two year' THEN 'Biennially'
    ELSE Contract
END;

-- confirming the contract column update
SELECT
    Contract,
    COUNT(*) AS Total_Customers
FROM telco_customer_churn
GROUP BY Contract;
