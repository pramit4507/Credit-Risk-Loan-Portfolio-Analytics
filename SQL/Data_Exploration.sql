-- =====================================================
-- PROJECT: Credit Risk & Loan Portfolio Analytics
-- DATABASE: credit_risk_analytics
-- TABLE: loan_data_cleaned_mysql
-- FILE: Data_Exploration.sql
-- PURPOSE: Exploratory Data Analysis using SQL
-- =====================================================

USE credit_risk_analytics;

-- Query 1: Loan Distribution by Purpose

SELECT
    purpose,
    COUNT(*) AS total_loans
FROM loan_data_cleaned_mysql
GROUP BY purpose
ORDER BY total_loans DESC;


-- Query 2: Loan Purpose Percentage Distribution

SELECT
    purpose,
    COUNT(*) AS total_loans,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM loan_data_cleaned_mysql),
        2
    ) AS loan_percentage
FROM loan_data_cleaned_mysql
GROUP BY purpose
ORDER BY loan_percentage DESC;

-- Query 3: Overall Financial Statistics

SELECT
    ROUND(AVG(annual_income), 2) AS avg_annual_income,
    ROUND(MIN(annual_income), 2) AS min_annual_income,
    ROUND(MAX(annual_income), 2) AS max_annual_income,
    ROUND(AVG(installment), 2) AS avg_installment,
    ROUND(MIN(installment), 2) AS min_installment,
    ROUND(MAX(installment), 2) AS max_installment,
    ROUND(AVG(`int.rate`) * 100, 2) AS avg_interest_rate,
    ROUND(MIN(`int.rate`) * 100, 2) AS min_interest_rate,
    ROUND(MAX(`int.rate`) * 100, 2) AS max_interest_rate
FROM loan_data_cleaned_mysql;

-- Query 4: FICO Statistics by Credit Risk Category

SELECT
    credit_risk_category,
    COUNT(*) AS total_borrowers,
    ROUND(AVG(fico), 2) AS avg_fico_score,
    MIN(fico) AS min_fico_score,
    MAX(fico) AS max_fico_score
FROM loan_data_cleaned_mysql
GROUP BY credit_risk_category
ORDER BY avg_fico_score DESC;

-- Query 5: Financial Statistics by Income Category

SELECT
    income_category,
    COUNT(*) AS total_borrowers,
    ROUND(AVG(annual_income), 2) AS avg_annual_income,
    ROUND(AVG(fico), 2) AS avg_fico_score,
    ROUND(AVG(`int.rate`) * 100, 2) AS avg_interest_rate
FROM loan_data_cleaned_mysql
GROUP BY income_category
ORDER BY avg_annual_income DESC;

-- Query 6: Revolving Utilization by Category

SELECT
    utilization_category,
    COUNT(*) AS total_borrowers,
    ROUND(AVG(`revol.util`), 2) AS avg_utilization,
    ROUND(MIN(`revol.util`), 2) AS min_utilization,
    ROUND(MAX(`revol.util`), 2) AS max_utilization,
    ROUND(AVG(fico), 2) AS avg_fico_score
FROM loan_data_cleaned_mysql
GROUP BY utilization_category
ORDER BY avg_utilization DESC;

-- Query 7: Repayment Outcomes by Loan Purpose

SELECT
    purpose,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN repayment_status = 'Fully Paid' THEN 1 ELSE 0 END) AS fully_paid,
    SUM(CASE WHEN repayment_status = 'Not Fully Paid' THEN 1 ELSE 0 END) AS not_fully_paid,
    ROUND(
        SUM(CASE WHEN repayment_status = 'Not Fully Paid' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS not_fully_paid_percentage
FROM loan_data_cleaned_mysql
GROUP BY purpose
ORDER BY not_fully_paid_percentage DESC;

-- Query 8: Repayment Outcomes by Credit Risk Category

SELECT
    credit_risk_category,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN repayment_status = 'Fully Paid' THEN 1 ELSE 0 END) AS fully_paid,
    SUM(CASE WHEN repayment_status = 'Not Fully Paid' THEN 1 ELSE 0 END) AS not_fully_paid,
    ROUND(
        SUM(CASE WHEN repayment_status = 'Not Fully Paid' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS not_fully_paid_percentage
FROM loan_data_cleaned_mysql
GROUP BY credit_risk_category
ORDER BY not_fully_paid_percentage DESC;

-- Query 9: Repayment Outcomes by Income Category

SELECT
    income_category,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN repayment_status = 'Fully Paid' THEN 1 ELSE 0 END) AS fully_paid,
    SUM(CASE WHEN repayment_status = 'Not Fully Paid' THEN 1 ELSE 0 END) AS not_fully_paid,
    ROUND(
        SUM(CASE WHEN repayment_status = 'Not Fully Paid' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS not_fully_paid_percentage
FROM loan_data_cleaned_mysql
GROUP BY income_category
ORDER BY not_fully_paid_percentage DESC;

-- Query 10: Repayment Outcomes and Financial Indicators

SELECT
    repayment_status,
    COUNT(*) AS total_loans,
    ROUND(AVG(`int.rate`) * 100, 2) AS avg_interest_rate,
    ROUND(AVG(installment), 2) AS avg_installment,
    ROUND(AVG(fico), 2) AS avg_fico_score
FROM loan_data_cleaned_mysql
GROUP BY repayment_status
ORDER BY avg_interest_rate DESC;

-- Query 11: Repayment Outcomes by FICO Score Range

SELECT
    CASE
        WHEN fico < 650 THEN 'Below 650'
        WHEN fico BETWEEN 650 AND 699 THEN '650-699'
        WHEN fico BETWEEN 700 AND 749 THEN '700-749'
        ELSE '750 and Above'
    END AS fico_range,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN repayment_status = 'Fully Paid' THEN 1 ELSE 0 END) AS fully_paid,
    SUM(CASE WHEN repayment_status = 'Not Fully Paid' THEN 1 ELSE 0 END) AS not_fully_paid,
    ROUND(
        SUM(CASE WHEN repayment_status = 'Not Fully Paid' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS not_fully_paid_percentage
FROM loan_data_cleaned_mysql
GROUP BY fico_range
ORDER BY not_fully_paid_percentage DESC;

-- Query 12: Repayment Outcomes by Interest Rate Range

SELECT
    CASE
        WHEN `int.rate` < 0.08 THEN 'Below 8%'
        WHEN `int.rate` < 0.12 THEN '8%-12%'
        WHEN `int.rate` < 0.16 THEN '12%-16%'
        ELSE '16% and Above'
    END AS interest_rate_range,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN repayment_status = 'Fully Paid' THEN 1 ELSE 0 END) AS fully_paid,
    SUM(CASE WHEN repayment_status = 'Not Fully Paid' THEN 1 ELSE 0 END) AS not_fully_paid,
    ROUND(
        SUM(CASE WHEN repayment_status = 'Not Fully Paid' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS not_fully_paid_percentage
FROM loan_data_cleaned_mysql
GROUP BY interest_rate_range
ORDER BY not_fully_paid_percentage DESC;

-- Query 13: Repayment Outcomes by Installment Range

SELECT
    CASE
        WHEN installment < 100 THEN 'Below $100'
        WHEN installment < 200 THEN '$100-$199'
        WHEN installment < 300 THEN '$200-$299'
        WHEN installment < 500 THEN '$300-$499'
        ELSE '$500 and Above'
    END AS installment_range,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN repayment_status = 'Fully Paid' THEN 1 ELSE 0 END) AS fully_paid,
    SUM(CASE WHEN repayment_status = 'Not Fully Paid' THEN 1 ELSE 0 END) AS not_fully_paid,
    ROUND(
        SUM(CASE WHEN repayment_status = 'Not Fully Paid' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS not_fully_paid_percentage
FROM loan_data_cleaned_mysql
GROUP BY installment_range
ORDER BY not_fully_paid_percentage DESC;

-- Query 14: Repayment Outcomes by Debt-to-Income (DTI) Range

SELECT
    CASE
        WHEN dti < 5 THEN 'Below 5'
        WHEN dti < 10 THEN '5-9.99'
        WHEN dti < 15 THEN '10-14.99'
        WHEN dti < 20 THEN '15-19.99'
        ELSE '20 and Above'
    END AS dti_range,
    COUNT(*) AS total_loans,
    SUM(CASE WHEN repayment_status = 'Fully Paid' THEN 1 ELSE 0 END) AS fully_paid,
    SUM(CASE WHEN repayment_status = 'Not Fully Paid' THEN 1 ELSE 0 END) AS not_fully_paid,
    ROUND(
        SUM(CASE WHEN repayment_status = 'Not Fully Paid' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS not_fully_paid_percentage
FROM loan_data_cleaned_mysql
GROUP BY dti_range
ORDER BY not_fully_paid_percentage DESC;