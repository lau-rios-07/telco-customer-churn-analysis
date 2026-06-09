-- ============================================================
-- TELCO CUSTOMER CHURN ANALYSIS
-- SQL VALIDATION QUERIES
-------------------------

-- Purpose:
-- Validate all business hypotheses developed during the
-- churn analysis process.
--------------------------

-- Dataset:
-- Telco Customer Churn
-- ============================================================

-- ============================================================
-- HYPOTHESIS 1
-- Customers with month-to-month contracts exhibit higher churn.
-- ============================================================

SELECT
    Contract,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS ChurnRate
FROM customers
GROUP BY Contract
ORDER BY ChurnRate DESC;

-- ============================================================
-- HYPOTHESIS 2
-- New customers are more likely to churn.
-- ============================================================

SELECT
    CASE
        WHEN tenure <= 12 THEN 'New Customers'
        WHEN tenure <= 48 THEN 'Mid-Tenure Customers'
        ELSE 'Long-Tenure Customers'
    END AS CustomerSegment,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS ChurnRate
FROM customers
GROUP BY
    CASE
        WHEN tenure <= 12 THEN 'New Customers'
        WHEN tenure <= 48 THEN 'Mid-Tenure Customers'
        ELSE 'Long-Tenure Customers'
    END
ORDER BY ChurnRate DESC;

-- ============================================================
-- HYPOTHESIS 3
-- Customers without technical support churn more.
-- ============================================================

SELECT
    TechSupport,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS ChurnRate
FROM customers
GROUP BY TechSupport
ORDER BY ChurnRate DESC;

-- ============================================================
-- HYPOTHESIS 4
-- Customers with online security churn less.
-- ============================================================

SELECT
    OnlineSecurity,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS ChurnRate
FROM customers
GROUP BY OnlineSecurity
ORDER BY ChurnRate DESC;

-- ============================================================
-- HYPOTHESIS 5
-- Customers paying higher monthly charges churn more.
-- ============================================================

SELECT
    CASE
        WHEN MonthlyCharges < 35 THEN 'Low'
        WHEN MonthlyCharges < 70 THEN 'Medium'
        ELSE 'High'
    END AS PriceGroup,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS ChurnRate
FROM customers
GROUP BY
    CASE
        WHEN MonthlyCharges < 35 THEN 'Low'
        WHEN MonthlyCharges < 70 THEN 'Medium'
        ELSE 'High'
    END
ORDER BY ChurnRate DESC;

-- ============================================================
-- HYPOTHESIS 6
-- Electronic Check customers exhibit higher churn.
-- ============================================================

SELECT
    PaymentMethod,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS ChurnRate
FROM customers
GROUP BY PaymentMethod
ORDER BY ChurnRate DESC;

-- ============================================================
-- HYPOTHESIS 6.1
-- Electronic Check customers have a higher proportion
-- of month-to-month contracts.
-- ============================================================

SELECT
    PaymentMethod,
    Contract,
    ROUND(
        100.0 * COUNT(*) /
        SUM(COUNT(*)) OVER (PARTITION BY PaymentMethod),
        2
    ) AS ContractPercentage
FROM customers
GROUP BY PaymentMethod, Contract
ORDER BY PaymentMethod;

-- ============================================================
-- HYPOTHESIS 6.2
-- Electronic Check customers pay higher monthly charges.
-- ============================================================

SELECT
    PaymentMethod,
    ROUND(AVG(MonthlyCharges), 2) AS AverageMonthlyCharge
FROM customers
GROUP BY PaymentMethod
ORDER BY AverageMonthlyCharge DESC;

-- ============================================================
-- HYPOTHESIS 6.3
-- Electronic Check customers have the lowest tenure.
-- ============================================================

SELECT
    PaymentMethod,
    ROUND(AVG(tenure), 2) AS AverageTenure
FROM customers
GROUP BY PaymentMethod
ORDER BY AverageTenure ASC;

-- ============================================================
-- SUPPORTING ANALYSIS
----------------------

-- Consolidated view combining:
-- - Churn Rate
-- - Average Tenure
-- - Average Monthly Charges
----------------------------

-- Useful for validating Hypotheses 6, 6.2 and 6.3.
-- ============================================================

SELECT
    PaymentMethod,

    ROUND(AVG(tenure), 2) AS AverageTenure,

    ROUND(AVG(MonthlyCharges), 2) AS AverageMonthlyCharge,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS ChurnRate

FROM customers
GROUP BY PaymentMethod
ORDER BY ChurnRate DESC;