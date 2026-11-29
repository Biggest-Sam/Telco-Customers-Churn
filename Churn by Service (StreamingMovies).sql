-- Streaming Movies
SELECT
    StreamingMovies AS Streaming_Movies, COUNT(*) AS Total_Customers,
    SUM(CASE
            WHEN Churn = 'Yes' THEN 1
            ELSE 0
        END) AS Churned_Customers,
    ROUND(
        SUM(CASE
                WHEN Churn = 'Yes' THEN 1
                ELSE 0
            END) * 100.0 / COUNT(*)
    ) AS Churn_Rate_Percentage
FROM telco_customer_churn
GROUP BY StreamingMovies
ORDER BY Churn_Rate_Percentage DESC;
