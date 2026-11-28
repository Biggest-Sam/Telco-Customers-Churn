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
