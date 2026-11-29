# Telco-Customers-Churn
A MySQL data analysis project involving data cleaning, demographic segmentation, service analysis, aggregate functions, and an investigation into customer churn.
<img width="1083" height="453" alt="Telco-Customer-Churn" src="https://github.com/user-attachments/assets/e2a2b44b-d2f8-4a5b-a0e8-480dd1052946" />

### Introduction
Customer churn is a major challenge for businesses in the telecommunications industry. Losing customers can affect revenue, profitability, and long-term business growth.
This project focuses on analysing customer churn in a telecommunications company using MySQL for data cleaning, transformation, and exploratory data analysis (EDA) and Microsoft Excel for data visualization and dashboard development.
The analysis explores customer demographics, account information, subscribed services, and monthly charges to identify patterns associated with customer attrition.
The project concludes with an interactive, one-page Excel dashboard designed to communicate key findings and support data-driven business decisions.

### Project Objectives
- Analyse customer churn in the telecommunications industry using MySQL and Microsoft Excel.
- Identify customer groups and services associated with higher churn rates.
- Discover patterns in customer attrition.
- Present key findings through an Excel dashboard.

### Data Source
The project uses the Telco Customer Churn dataset, which contains customer information from Kaggle.
The dataset includes customer demographics, account details, subscribed services, billing information, and churn status.

Kaggle: https://www.kaggle.com/datasets/blastchar/telco-customer-churn (IBM sample data, 7,043 rows, 21 columns)

### Tools Used
- Data Cleaning Tool: MySQL
- Data Visualization Tool: Microsoft Excel
- Project Hosting: GitHub

### Exploratory Data Analysis (EDA)
Exploratory Data Analysis was performed to understand the structure, characteristics, and quality of the dataset before conducting further analysis.

The initial investigation involved:
- Examining the dataset structure and column names.
- Reviewing the number of customer records.
- Identifying missing and blank values.
- Checking for duplicate customer IDs.
- Reviewing column data types.
- Identifying inconsistent values and formatting issues.
- Understanding the distribution of categorical and numerical variables.

### Checking for Empty Rows and Missing Values
- The dataset was checked for missing and blank values, particularly in the TotalCharges column.
- The initial investigation identified 11 blank values in the TotalCharges column.

##### Handling missing values:

The affected records were investigated to understand why the values were missing.
The records had a tenure of zero months, indicating that the customers had not accumulated any service charges.
Rather than deleting these customer records, the missing TotalCharges values were replaced with zero after verifying their tenure.
This approach preserved valid customer records while ensuring the column could be used for numerical analysis.


### Checking for Duplicate Records
Duplicate customer IDs were investigated to ensure that each customer was represented appropriately in the dataset.

SQL query:
SELECT
    customerID,
    COUNT(*) AS Duplicate_Count
FROM telco_customer_churn
GROUP BY customerID
HAVING COUNT(*) > 1;
This query groups records by customer ID and identifies IDs appearing more than once.

Duplicate records were reviewed before any removal to avoid accidentally deleting valid customer information.

### Trimming Extra Spaces and Fixing Data Types

- Data formatting was reviewed to eliminate unnecessary spaces and ensure consistency.
- The TRIM() function was used to remove leading and trailing spaces from text values.
- Other relevant text columns were checked and standardized where necessary.
- The TotalCharges column was also investigated because it was initially stored as text rather than a numerical data type.
- After handling the blank values, the column was converted into a decimal data type.
- This conversion made it possible to perform numerical calculations and aggregate analysis on total customer charges.

### Converting SeniorCitizen from 0/1 to No/Yes
The SeniorCitizen column originally contained numerical values:
- 0 = No
- 1 = Yes

To improve readability during analysis and visualization, the values were converted into descriptive categories.

### Creating a Tenure Group Column
Customer tenure represents the number of months a customer has remained with the company.

To understand customer retention across different stages of the customer lifecycle, a new column called TenureGroup was created.

The customers were classified into three categories:
Tenure Group	Duration
- Short	0–12 months
- Intermediate	13–24 months
- Long	25 months and above
  
This classification made it easier to investigate churn patterns across different customer tenure groups.

### Renaming Contract Values
The original contract categories were standardized to make the analysis and dashboard labels shorter and easier to understand.

The following changes were made:
Original Value	Updated Value
- Month-to-month	Monthly
- One year	Annually
- Two year	Biennially

This transformation improved consistency and readability during customer segmentation and reporting.

### Analysing Customer Churn with SQL
After cleaning and transforming the dataset, SQL was used to investigate customer churn patterns and identify factors associated with customer attrition.

The analysis focused on five major areas.
##### 1. Overall Customer Churn Count and Churn Rate
The first analysis established the overall number of customers who discontinued their services and calculated the percentage of customers who churned.

##### 2. Churn by Demographics
Customer demographics were analysed to investigate differences in churn behaviour across various customer groups.

The following variables were examined:
- Gender
- Senior Citizen
- Partner
- Dependents

##### 3. Churn by Demographics
Customer demographics were analysed to investigate differences in churn behaviour across various customer groups.

The following variables were examined:
- Gender
- Senior Citizen
- Partner
- Dependents

The same analytical approach was applied to TenureGroup, PaperlessBilling, and PaymentMethod.

Purpose: Identify account-related characteristics associated with customer attrition and understand their potential impact on customer retention.

##### 4. Churn by Subscribed Services
Customer subscriptions were analysed to investigate whether different service categories were associated with differences in customer churn.

The following variables were examined:
- Phone Service
- Internet Service
- Online Security
- Tech Support
- Streaming TV
- Streaming Movies

##### 5. Average Monthly Charges: Churned vs Retained Customers
This analysis compared the average monthly charges of customers who discontinued their services against those who remained with the company.

Purpose: Determine whether average monthly charges differ between churned and retained customers and investigate the possible relationship between customer charges and attrition.

### Exporting Cleaned Data from MySQL
After completing the data cleaning, transformation, and analysis, the cleaned dataset and relevant SQL query results were exported from MySQL for further visualization.

The exported data was saved in CSV format and imported into Microsoft Excel.

The exported files included:
- Cleaned customer dataset.
- Overall churn analysis results.
- Demographic churn analysis.
- Customer account churn analysis.
- Service-related churn analysis.
- Average monthly charges comparison.
This process enabled the cleaned data and analytical results to be used for dashboard development.

Data Visualization and Dashboard Development in Excel
Microsoft Excel was used to transform the SQL analysis results into meaningful visualizations.

PivotTables and PivotCharts were created to summarize customer churn patterns and communicate key findings.

A one-page interactive dashboard was designed to present the results across three major categories.

##### 1. Demographics Dashboard
The demographic section focused on:
- Churn by Gender
- Churn by Senior Citizen
- Churn by Partner
- Churn by Dependents

##### 2. Customer Account Dashboard
The customer account section presented:
- Churn by Tenure Group
- Churn by Contract Type
- Churn by Paperless Billing
- Churn by Payment Method

##### 3. Services Dashboard
The services section covered:
- Churn by Phone Service
- Churn by Internet Service
- Churn by Online Security
- Churn by Tech Support
- Churn by Streaming TV
- Churn by Streaming Movies

### Dashboard Features
The Excel dashboard included:
- KPI summaries for key customer churn metrics.
- PivotTables for customer segmentation.
- PivotCharts for visual comparison.
- Clear chart titles and labels.
- Consistent formatting and an organized one-page layout.
- Interactive filters and slicers, where applicable.

Dashboard Objective: Present customer churn patterns in a clear and accessible format, making it easier to identify important trends and communicate findings to business stakeholders.
