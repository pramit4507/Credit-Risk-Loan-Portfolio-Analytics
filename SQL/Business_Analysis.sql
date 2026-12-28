-- Business Query 1: Identify High-Risk Loan Purposes

USE credit_risk_analytics;
SELECT
    purpose,
    COUNT(*) AS total_loans,
    SUM(CASE
        WHEN repayment_status = 'Not Fully Paid' THEN 1
        ELSE 0
    END) AS not_fully_paid_loans,
    ROUND(
        SUM(CASE
            WHEN repayment_status = 'Not Fully Paid' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS not_fully_paid_percentage
FROM loan_data_cleaned_mysql
GROUP BY purpose
ORDER BY not_fully_paid_percentage DESC;

-- Business Query 2: Repayment Risk by Income Category

SELECT
    income_category,
    COUNT(*) AS total_loans,
    SUM(CASE
        WHEN repayment_status = 'Not Fully Paid' THEN 1
        ELSE 0
    END) AS not_fully_paid_loans,
    ROUND(
        SUM(CASE
            WHEN repayment_status = 'Not Fully Paid' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS not_fully_paid_percentage,
    ROUND(AVG(annual_income), 2) AS avg_annual_income
FROM loan_data_cleaned_mysql
GROUP BY income_category
ORDER BY not_fully_paid_percentage DESC;

-- Business Query 3: Repayment Risk by Credit Risk Category

SELECT
    credit_risk_category,
    COUNT(*) AS total_loans,
    SUM(CASE
        WHEN repayment_status = 'Not Fully Paid' THEN 1
        ELSE 0
    END) AS not_fully_paid_loans,
    ROUND(
        SUM(CASE
            WHEN repayment_status = 'Not Fully Paid' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS not_fully_paid_percentage,
    ROUND(AVG(fico), 2) AS avg_fico_score
FROM loan_data_cleaned_mysql
GROUP BY credit_risk_category
ORDER BY not_fully_paid_percentage DESC;

-- Business Query 4: Interest Rate-Based Risk Analysis

SELECT
    CASE
        WHEN `int.rate` < 0.08 THEN 'Below 8%'
        WHEN `int.rate` < 0.12 THEN '8%-12%'
        WHEN `int.rate` < 0.16 THEN '12%-16%'
        ELSE '16% and Above'
    END AS interest_rate_category,
    COUNT(*) AS total_loans,
    SUM(CASE
        WHEN repayment_status = 'Not Fully Paid' THEN 1
        ELSE 0
    END) AS not_fully_paid_loans,
    ROUND(
        SUM(CASE
            WHEN repayment_status = 'Not Fully Paid' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS not_fully_paid_percentage,
    ROUND(AVG(`int.rate`) * 100, 2) AS avg_interest_rate
FROM loan_data_cleaned_mysql
GROUP BY interest_rate_category
ORDER BY not_fully_paid_percentage DESC;

-- Business Query 5: Revolving Utilization Risk Analysis

SELECT
    utilization_category,
    COUNT(*) AS total_loans,
    SUM(CASE
        WHEN repayment_status = 'Not Fully Paid' THEN 1
        ELSE 0
    END) AS not_fully_paid_loans,
    ROUND(
        SUM(CASE
            WHEN repayment_status = 'Not Fully Paid' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS not_fully_paid_percentage,
    ROUND(AVG(`revol.util`), 2) AS avg_revolving_utilization
FROM loan_data_cleaned_mysql
GROUP BY utilization_category
ORDER BY not_fully_paid_percentage DESC;

-- Business Query 6: Debt-to-Income Risk Analysis

SELECT
    CASE
        WHEN dti < 5 THEN 'Below 5'
        WHEN dti < 10 THEN '5-9.99'
        WHEN dti < 15 THEN '10-14.99'
        WHEN dti < 20 THEN '15-19.99'
        ELSE '20 and Above'
    END AS dti_category,
    COUNT(*) AS total_loans,
    SUM(CASE
        WHEN repayment_status = 'Not Fully Paid' THEN 1
        ELSE 0
    END) AS not_fully_paid_loans,
    ROUND(
        SUM(CASE
            WHEN repayment_status = 'Not Fully Paid' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS not_fully_paid_percentage,
    ROUND(AVG(annual_income), 2) AS avg_annual_income
FROM loan_data_cleaned_mysql
GROUP BY dti_category
ORDER BY not_fully_paid_percentage DESC;

-- Business Query 7: Installment-Based Risk Analysis

SELECT
    CASE
        WHEN installment < 100 THEN 'Below $100'
        WHEN installment < 200 THEN '$100-$199'
        WHEN installment < 300 THEN '$200-$299'
        WHEN installment < 500 THEN '$300-$499'
        ELSE '$500 and Above'
    END AS installment_category,
    COUNT(*) AS total_loans,
    SUM(CASE
        WHEN repayment_status = 'Not Fully Paid' THEN 1
        ELSE 0
    END) AS not_fully_paid_loans,
    ROUND(
        SUM(CASE
            WHEN repayment_status = 'Not Fully Paid' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS not_fully_paid_percentage,
    ROUND(AVG(installment), 2) AS avg_installment
FROM loan_data_cleaned_mysql
GROUP BY installment_category
ORDER BY not_fully_paid_percentage DESC;

-- Business Query 8: Credit Policy Performance Analysis

SELECT
    CASE
        WHEN `credit.policy` = 1 THEN 'Meets Credit Policy'
        ELSE 'Does Not Meet Credit Policy'
    END AS credit_policy_status,
    COUNT(*) AS total_loans,
    SUM(CASE
        WHEN repayment_status = 'Fully Paid' THEN 1
        ELSE 0
    END) AS fully_paid_loans,
    SUM(CASE
        WHEN repayment_status = 'Not Fully Paid' THEN 1
        ELSE 0
    END) AS not_fully_paid_loans,
    ROUND(
        SUM(CASE
            WHEN repayment_status = 'Not Fully Paid' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS not_fully_paid_percentage
FROM loan_data_cleaned_mysql
GROUP BY `credit.policy`
ORDER BY not_fully_paid_percentage DESC;

-- Business Query 9: Loan Portfolio Performance by Purpose

SELECT
    purpose,
    COUNT(*) AS total_loans,
    SUM(CASE
        WHEN repayment_status = 'Not Fully Paid' THEN 1
        ELSE 0
    END) AS not_fully_paid_loans,
    ROUND(
        SUM(CASE
            WHEN repayment_status = 'Not Fully Paid' THEN 1
            ELSE 0
        END) * 100.0 /
        (SELECT COUNT(*)
         FROM loan_data_cleaned_mysql
         WHERE repayment_status = 'Not Fully Paid'),
        2
    ) AS contribution_to_not_fully_paid_percentage
FROM loan_data_cleaned_mysql
GROUP BY purpose
ORDER BY not_fully_paid_loans DESC;

-- Business Query 10: Overall Loan Portfolio Summary

SELECT
    COUNT(*) AS total_loans,
    SUM(CASE
        WHEN repayment_status = 'Fully Paid' THEN 1
        ELSE 0
    END) AS fully_paid_loans,
    SUM(CASE
        WHEN repayment_status = 'Not Fully Paid' THEN 1
        ELSE 0
    END) AS not_fully_paid_loans,
    ROUND(
        SUM(CASE
            WHEN repayment_status = 'Fully Paid' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS fully_paid_percentage,
    ROUND(
        SUM(CASE
            WHEN repayment_status = 'Not Fully Paid' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*),
        2
    ) AS not_fully_paid_percentage,
    ROUND(AVG(annual_income), 2) AS avg_annual_income,
    ROUND(AVG(fico), 2) AS avg_fico_score,
    ROUND(AVG(`int.rate`) * 100, 2) AS avg_interest_rate,
    ROUND(AVG(installment), 2) AS avg_installment
FROM loan_data_cleaned_mysql;
