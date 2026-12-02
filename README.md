# Telco-Customers-Churn

Telco Customer Churn Analysis using SQL for data cleaning, transformation, and analysis, and Microsoft Excel for data visualization and Analytical dashboard development to uncover churn patterns and support customer retention strategies.

<img width="1083" height="453" alt="Telco-Customer-Churn" src="https://github.com/user-attachments/assets/e2a2b44b-d2f8-4a5b-a0e8-480dd1052946" />

### Introduction
Customer churn is a major challenge for telecommunications businesses. Losing customers can affect revenue, profitability, and long-term business growth.
This project focuses on analysing customer churn in a telecommunications company using MySQL for data cleaning, transformation, and exploratory data analysis (EDA) and Microsoft Excel for data visualization and dashboard development.
The analysis explores customer demographics, account information, subscribed services, and monthly charges to identify patterns associated with customer attrition.
The project concludes with an interactive, one-page Excel dashboard designed to communicate key findings and support data-driven business decisions.

### Project Objectives
- Analyse customer churn in the telecommunications industry using MySQL and Microsoft Excel.
- Identify customer groups and services associated with higher churn rates.
- Discover patterns in customer attrition.
- Present key findings through an Excel dashboard.

### Data Source
The project uses the Telco Customer Churn dataset from Kaggle.
The dataset includes customer demographics, account details, subscribed services, billing information, and churn status.

Kaggle: https://www.kaggle.com/datasets/blastchar/telco-customer-churn (IBM sample data, 7,043 rows, 21 columns)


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
<img width="799" height="199" alt="Screenshot 2026-11-29 101615" src="https://github.com/user-attachments/assets/b6bd344d-a808-49fd-8878-62c2a85c546a" />

<img width="1056" height="202" alt="Screenshot 2026-11-29 101838" src="https://github.com/user-attachments/assets/e81d22ff-8d43-4c58-b214-e1899a148649" />


##### Handling missing values:

The affected records were investigated to understand why the values were missing.
The records had a tenure of zero months, indicating that the customers had not accumulated any service charges.
Rather than deleting these customer records, the missing TotalCharges values were replaced with zero after verifying their tenure.
This approach preserved valid customer records while ensuring the column could be used for numerical analysis.
<img width="781" height="128" alt="Screenshot 2026-11-29 102012" src="https://github.com/user-attachments/assets/1fbdbbf5-3f32-4090-8368-3cdab91aba5e" />


### Checking for Duplicate Records
Duplicate customer IDs were investigated to ensure that each customer was represented appropriately in the dataset.

<img width="795" height="222" alt="Screenshot 2026-11-29 102328" src="https://github.com/user-attachments/assets/ccb69a34-39fc-40d1-9e13-1a73a71b770d" />

<img width="753" height="183" alt="Screenshot 2026-11-29 102352" src="https://github.com/user-attachments/assets/703476f2-c787-49c5-82d1-b5bc55d972be" />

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
- Records were updated in the dataset

<img width="792" height="211" alt="Screenshot 2026-11-29 102721" src="https://github.com/user-attachments/assets/32dae8f7-6a41-456a-8082-13c5cea8112b" />
<img width="813" height="181" alt="Screenshot 2026-11-29 102759" src="https://github.com/user-attachments/assets/1bb6f5f1-808d-4887-8663-14813d6c87b2" />

<img width="782" height="369" alt="Screenshot 2026-11-29 103107" src="https://github.com/user-attachments/assets/50503e56-cc6a-43b5-b23e-7b405947120a" />
<img width="805" height="141" alt="Screenshot 2026-11-29 103148" src="https://github.com/user-attachments/assets/92d4a867-a23f-412b-a7b2-14da30732e59" />


To improve readability during analysis and visualization, the values were converted into descriptive categories.

### Creating a Tenure Group Column
Customer tenure represents the number of months a customer has remained with the company.

To understand customer retention across different stages of the customer lifecycle, a new column called TenureGroup was created.

The customers were classified into three categories:
Tenure Group Duration
- Short	0–12 months
- Intermediate	13–24 months
- Long	25 months and above
<img width="791" height="301" alt="Screenshot 2026-11-29 103341" src="https://github.com/user-attachments/assets/4f673600-4405-4da4-be5f-7db84a25f51d" />


This classification made it easier to investigate churn patterns across different customer tenure groups.

### Renaming Contract Values
The original contract categories were standardized to make the analysis and dashboard labels shorter and easier to understand.

The following changes were made:
Original Value	Updated Value
- Month-to-month	Monthly
- One year	Annually
- Two years	Biennially
<img width="807" height="339" alt="Screenshot 2026-11-29 103511" src="https://github.com/user-attachments/assets/c1927ea1-9ae0-4d30-a6e6-3458fe47b751" />
<img width="813" height="110" alt="Screenshot 2026-11-29 103554" src="https://github.com/user-attachments/assets/c95c8673-7505-4f52-9aa4-a2701bc5acf9" />

This transformation improved consistency and readability during customer segmentation and reporting.

### Analysing Customer Churn with SQL
After cleaning and transforming the dataset, SQL was used to investigate customer churn patterns and identify factors associated with customer attrition.

The analysis focused on four major areas.
##### 1. Overall Customer Churn Count and Churn Rate
The first analysis established the overall number of customers who discontinued their services and calculated the percentage of customers who churned.

<img width="796" height="360" alt="Screenshot 2026-11-29 104023" src="https://github.com/user-attachments/assets/eb8e1063-8d22-46b5-af8b-26783d9dd410" />
<img width="816" height="152" alt="Screenshot 2026-11-29 104040" src="https://github.com/user-attachments/assets/3efb4eeb-b892-49ec-af37-baa9fbaeaaf1" />


##### 2. Churn by Demographics
Customer demographics were analysed to investigate differences in churn behaviour across various customer groups.

The following variables were examined:
- Gender
<img width="810" height="478" alt="Screenshot 2026-11-29 104310" src="https://github.com/user-attachments/assets/e9a89522-50f6-451e-a66e-063dcc3c379b" />

- Senior Citizen
<img width="817" height="507" alt="Screenshot 2026-11-29 104442" src="https://github.com/user-attachments/assets/5b1c5119-6d32-4c7c-a86c-f457720f2ec0" />

- Partner
<img width="896" height="518" alt="Screenshot 2026-11-29 104746" src="https://github.com/user-attachments/assets/cf3420de-ab20-47fe-a654-50f40a7a73e5" />
   
- Dependents
<img width="902" height="500" alt="Screenshot 2026-11-29 105023" src="https://github.com/user-attachments/assets/8fd84556-be0f-4df9-b257-ba7fd980d93a" />

The same analytical approach was applied to TenureGroup, PaperlessBilling, and PaymentMethod.
<img width="899" height="506" alt="Screenshot 2026-11-29 105410" src="https://github.com/user-attachments/assets/ee7d1332-b121-4dd9-912b-232f9b918090" />

<img width="903" height="526" alt="Screenshot 2026-11-29 105649" src="https://github.com/user-attachments/assets/5a2c1a4d-f77e-475f-b7c6-822b15d3c9c1" />

<img width="904" height="524" alt="Screenshot 2026-11-29 105829" src="https://github.com/user-attachments/assets/41678d76-8c34-432a-8911-0302d767dd97" />

Purpose: Identify account-related characteristics associated with customer attrition and understand their potential impact on customer retention.

##### 3. Churn by Subscribed Services
Customer subscriptions were analysed to investigate whether different service categories were associated with differences in customer churn.

The following variables were examined:
- Phone Service
<img width="896" height="532" alt="Screenshot 2026-11-29 110159" src="https://github.com/user-attachments/assets/4c801e49-033a-49a5-a958-4711e9e4c67f" />


- Internet Service
  <img width="905" height="532" alt="Screenshot 2026-11-29 110417" src="https://github.com/user-attachments/assets/13cba767-83c9-45a2-9fd1-7e95a9d3e9c3" />


- Online Security
<img width="902" height="499" alt="Screenshot 2026-11-29 110629" src="https://github.com/user-attachments/assets/133570a6-7fd6-4ab9-a3b3-2948121fa94c" />

  
- Tech Support
<img width="901" height="524" alt="Screenshot 2026-11-29 110828" src="https://github.com/user-attachments/assets/6befa041-5cff-4972-99c9-ac6e58b562f3" />


- Streaming TV
<img width="903" height="530" alt="Screenshot 2026-11-29 111011" src="https://github.com/user-attachments/assets/6d870ccb-4ce8-4ecc-98ca-ff4a02da7247" />


- Streaming Movies
<img width="895" height="537" alt="Screenshot 2026-11-29 111419" src="https://github.com/user-attachments/assets/b430a3a9-29a9-4b24-bd73-a2d414c25ea8" />


##### 4. Average Monthly Charges: Churned vs Retained Customers
This analysis compared the average monthly charges of customers who discontinued their services against those who remained with the company.
<img width="903" height="413" alt="Screenshot 2026-11-29 111522" src="https://github.com/user-attachments/assets/49a87054-ff5e-4717-ae9f-23c0ceaa2f78" />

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

### Data Visualization and Dashboard Development in Excel
Microsoft Excel was used to transform the SQL analysis results into meaningful visualizations.

PivotTables and PivotCharts were created to summarize customer churn patterns and communicate key findings.

A one-page interactive dashboard was designed to present the results across three major categories.

##### 1. Demographics Dashboard
The demographic section focused on:
- Churn by Gender
- Churn by Senior Citizen
- Churn by Partner
- Churn by Dependents
<img width="682" height="484" alt="Screenshot 2026-12-01 223416" src="https://github.com/user-attachments/assets/412498ce-cba2-436d-9a1c-1ba62943904c" />

##### Key Demographic Insights

| **Demographic Segment** | **Churn Rate** | **Key Finding & Retention Implication** |
|---|---:|---|
| Senior Citizens (Yes) | **41.68%** | Senior citizens have a churn rate of 41.68%, compared to 23.61% for non-seniors, making them the demographic group with the highest churn rate. |
| Customers Without Partner | **32.96%** | Customers without a partner churn more than those with a partner (32.96% vs. 19.66%). |
| Customers Without Dependents | **31.28%** | Customers without dependents have a higher churn rate than those with dependents (31.28% vs. 15.45%). |
| Gender (Female vs. Male) | **26.92%** | Churn is nearly identical across genders (Female: 26.92% vs. Male: 26.16%), suggesting gender is not a major differentiating factor. |

#### 2. Customer Account Dashboard
The customer account section presented:
- Churn by Tenure Group
- Churn by Contract Type
- Churn by Paperless Billing
- Churn by Payment Method
<img width="671" height="470" alt="Screenshot 2026-12-01 223437" src="https://github.com/user-attachments/assets/183875a2-68a9-4453-ba69-6e7d5e524ac7" />

##### Key Account & Billing Insights

| **Account Dimension** | **Churn Rate** | **Key Finding & Retention Implication** |
|---|---:|---|
| Tenure Group (Short) | **47.00%** | Short-tenure customers have a churn rate of 47%, compared to 14% among long-tenure customers. Strengthen onboarding and early customer engagement to improve retention. |
| Payment Method (Electronic Check) | **45.00%** | Electronic check users have a churn rate of 45%, compared to 15% for automatic credit card users. Encourage convenient automatic payment options. |
| Contract Type (Monthly) | **43.00%** | Monthly contract customers have a churn rate of 43%, compared to 11% for annual contracts and 3% for biennial contracts. Encourage longer-term contracts through attractive incentives. |
| Paperless Billing (Yes) | **34.00%** | Customers using paperless billing have a churn rate of 34%, compared to 16% among customers using paper billing. Investigate whether billing experience or other customer characteristics contribute to this difference. |

#### 3. Services Dashboard
The services section covered:
- Churn by Phone Service
- Churn by Internet Service
- Churn by Online Security
- Churn by Tech Support
- Churn by Streaming TV
- Churn by Streaming Movies
<img width="666" height="595" alt="Screenshot 2026-12-01 223509" src="https://github.com/user-attachments/assets/06324592-c97f-4fc8-b112-026972aeef01" />

##### Key Service & Support Insights

| **Service Dimension** | **Churn Rate** | **Key Finding & Retention Implication** |
|---|---:|---|
| Internet Service (Fiber Optic) | **42.0%** | Fiber optic subscribers have a higher churn rate (42%) than DSL subscribers (19%) and customers without internet service (7%). Investigate service quality and customer satisfaction. |
| Online Security (No Add-on) | **42.0%** | Customers without Online Security have a churn rate of 42%, compared to 15% among customers with the service. Explore opportunities to improve service adoption. |
| Tech Support (No Add-on) | **42.0%** | Customers without Tech Support have a churn rate of 42%, compared to 15% among subscribers with support. Improve support accessibility and customer experience. |
| Phone Service (Yes) | **27.0%** | Phone service shows a relatively small churn difference (27% vs. 25%). Streaming subscriptions also show a moderate difference (30% vs. 34%), suggesting weaker churn associations than internet service and support add-ons. |


### Dashboard Features
The Excel dashboard included:
- KPI summaries for key customer churn metrics.
- PivotCharts for visual comparison.
- Clear chart titles and labels.
- Consistent formatting and an organized one-page layout.

Dashboard Objective: Present customer churn patterns in a clear, accessible format to make it easier to identify key trends and communicate findings to business stakeholders.

### The Dashboard-Telco Customer Churn (Key Insight)
<img width="580" height="541" alt="Screenshot 2026-12-01 223800" src="https://github.com/user-attachments/assets/5232e4be-c159-42f9-bed1-f3a78abfeb41" />

## Executive Key Insights Across Dashboards

| **Dashboard Source** | **Primary Churn Driver** | **Key Metric** | **Executive Insight & Retention Action** |
|---|---|---:|---|
| Customer Account Dashboard | Short Tenure & Monthly Contracts | **47.4%** | Customers with short tenure (47.4%) and monthly contracts (42.7%) record the highest churn rates. Encourage longer-term contracts through incentives and strengthen customer onboarding within the first 90 days. |
| Service Dashboard | Fiber Optic & Lack of Additional Services | **41.9%** | Fiber optic customers (41.9%) and customers without Online Security (41.8%) or Tech Support (41.6%) experience higher churn. Investigate service satisfaction and promote relevant add-on services. |
| Demographics Dashboard | Senior Citizens & Customers Without Partners | **41.7%** | Senior citizens (41.7%), customers without partners (33.0%), and those without dependents (31.3%) record higher churn rates. Consider targeted retention offers for these customer groups. |
| Monthly Revenue at Risk | Higher Monthly Charges Among Churned Customers | **$138,306** | Churned customers pay an average of $74.00 monthly (paid by the 1,869 Churned Customers), compared to $61.00 for retained customers. This represents $138,306 in monthly recurring revenue at risk. Investigate pricing concerns and develop targeted retention offers. |

## Recommended Business Actions

| **Area** | **Recommendation** | **Expected Business Impact** |
|---|---|---|
| Customer Onboarding | Introduce a structured 90-day onboarding programme with follow-up calls, welcome offers, and proactive support for new customers. | Reduce early-stage customer churn. |
| Contract Retention | Offer discounts, loyalty benefits, or additional services to encourage monthly customers to upgrade to annual or biennial contracts. | Improve customer loyalty and revenue predictability. |
| Payment Methods | Encourage electronic check users to adopt automatic credit card or bank transfer payments through convenient options and incentives. | Improve payment convenience and potentially reduce churn. |
| Service Quality | Investigate Fiber Optic service complaints relating to connectivity, reliability, and pricing. | Improve customer satisfaction and service retention. |
| Customer Support | Offer free trials or introductory discounts for Online Security and Tech Support services. | Increase service adoption and strengthen customer relationships. |
| Targeted Retention | Develop personalized retention campaigns for senior citizens, customers without partners, and customers without dependents. | Address the needs of customer segments with higher observed churn rates. |
| Billing Experience | Review the billing experience for paperless billing customers and investigate possible communication or payment issues. | Improve billing satisfaction and customer experience. |

### Tools and Technologies
The following tools were used throughout the project:

| Tool | Purpose |
|---|---|
| MySQL | Data cleaning, transformation, querying, and analysis |
| MySQL | Data manipulation, aggregation, and exploratory analysis |
| Microsoft Excel | Data visualization, PivotCharts, and dashboard development |
| GitHub | Project documentation and portfolio presentation |



### Thank you
