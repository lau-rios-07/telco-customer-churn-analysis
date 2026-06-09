# Telco Customer Churn Analysis

Business-focused customer churn analysis using SQL, Python, Pandas, and Power BI to identify the main factors associated with customer attrition and provide data-driven recommendations to improve customer retention.

---

# Executive Summary

Customer churn represents one of the most important challenges for subscription-based businesses, directly impacting revenue, customer lifetime value, and long-term growth.

This project analyzes customer churn patterns using the Telco Customer Churn dataset and follows a hypothesis-driven approach to identify the factors most strongly associated with customer attrition.

The analysis combines exploratory data analysis, SQL validation, hypothesis-driven investigation, and interactive dashboard development to investigate the relationship between churn and key business variables such as contract type, customer tenure, payment methods, service adoption, and monthly charges.

The results reveal that customer churn is particularly concentrated among customers with month-to-month contracts, low tenure, high monthly charges, and customers who do not subscribe to value-added services such as Technical Support and Online Security.

The final deliverable includes a four-page Power BI dashboard designed to support business decision-making through executive-level insights and actionable retention recommendations.

---

# Dataset

**Dataset:** Telco Customer Churn

**Source:** Kaggle

**Link:** https://www.kaggle.com/datasets/blastchar/telco-customer-churn

### Dataset Overview

* 7,043 customer records
* 21 customer-related attributes
* Binary churn target variable (Yes / No)

### Key Variables

* Customer Tenure
* Contract Type
* Monthly Charges
* Payment Method
* Internet Service
* Online Security
* Technical Support
* Multiple Lines
* Streaming Services
* Customer Churn Status

---

# Methodology

The project was developed following a structured analytics workflow.

### 1. Data Preparation

* Imported CSV data into Python and Power BI.
* Performed data quality checks and validation.
* Reviewed data types, missing values, and categorical variables.

### 2. Exploratory Data Analysis (EDA)

Explored customer behavior patterns and churn distribution across multiple business dimensions, including:

* Contract Type
* Customer Tenure
* Monthly Charges
* Payment Methods
* Online Security
* Technical Support

### 3. Hypothesis Validation

Business hypotheses were formulated and validated using SQL queries and data analysis techniques.

Validated hypotheses included:

* Customers with month-to-month contracts are more likely to churn.
* New customers exhibit higher churn rates.
* Customers without Technical Support have higher churn rates.
* Customers without Online Security have higher churn rates.
* High monthly charges are associated with increased churn.
* Electronic Check customers exhibit higher churn rates than other payment methods.

### 4. Dashboard Development

Built a multi-page Power BI dashboard to communicate insights through:

* Executive KPIs
* Churn Drivers Analysis
* Customer Segmentation
* Business Recommendations

---

# Key Findings

### Contract Type

Customers with month-to-month contracts exhibit the highest churn rate in the dataset.

* Month-to-Month: 42.7%
* One Year: 11.3%
* Two Year: 2.8%

Long-term contracts show a strong relationship with customer retention.

### Customer Tenure

Customer churn is heavily concentrated during the early stages of the customer lifecycle.

* 0–12 Months: 47.4% churn rate

The first year represents the highest-risk retention period.

### Technical Support

Customers without Technical Support are significantly more likely to leave.

* No Technical Support: 41.6%
* Technical Support: 15.2%

### Online Security

Online Security adoption is strongly associated with lower churn.

* No Online Security: 41.8%
* Online Security: 14.6%

### Monthly Charges

Customers paying higher monthly fees are more likely to churn.

* High Monthly Charges (>$80): 35.5%
* Low Monthly Charges: 10.8%

### Payment Method

Electronic Check emerged as the strongest churn indicator among payment methods.

* Electronic Check: 45.3%

Further analysis suggests that this behavior may be influenced by contract structure and higher monthly charges rather than payment method alone.

---

# Dashboard Preview

## Page 1 — Executive Overview

![Executive Overview](Images/dashboard_page1_executive_overview.png)

Provides a high-level overview of customer churn performance, key KPIs, and contract-related churn patterns.

---

## Page 2 — Churn Drivers

![Churn Drivers](Images/dashboard_page2_churn_drivers.png)

Analyzes the primary factors associated with customer attrition, including tenure, payment methods, Technical Support, and Online Security.

---

## Page 3 — Customer Segmentation

![Customer Segmentation](Images/dashboard_page3_customer_segmentation.png)

Explores customer distribution across contract types, payment methods, and monthly charge groups.

---

## Page 4 — Recommendations

![Recommendations](Images/dashboard_page4_recommendations.png)

Summarizes the main findings, business recommendations, and the profile of the highest-risk customer segment.

---

# Project Structure

```text
Telco-Customer-Churn-Analysis/
│
├── README.md
│
├── Dashboard/
│   └── Dashboard_telco_analysis.pbix
│
├── Reports/
│   ├── executive_report.md
│   └── hypothesis_validation.md
│
├── SQL/
│   └── sql_validation_queries.sql
│
└── Images/
    ├── dashboard_page1_executive_overview.png
    ├── dashboard_page2_churn_drivers.png
    ├── dashboard_page3_customer_segmentation.png
    └── dashboard_page4_recommendations.png
```

---

This project demonstrates an end-to-end business analytics workflow, combining data preparation, SQL validation, exploratory analysis, hypothesis testing, and dashboard development to generate actionable customer retention insights.
