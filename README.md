# Credit Risk & Loan Portfolio Analytics

An end-to-end data analytics project focused on exploring loan portfolio data, understanding borrower characteristics, identifying credit risk patterns, and analysing loan repayment outcomes using Excel, MySQL, and Power BI.

## 1. Project Overview

Credit Risk & Loan Portfolio Analytics is a data analytics project built to examine lending data and understand the factors associated with loan repayment outcomes.

The project uses the LendingClub Loan Data dataset to analyse borrower information, financial indicators, loan purposes, credit scores, and repayment status.

The objective is to transform raw loan data into meaningful insights that can help understand portfolio performance, borrower risk segments, and lending patterns.

## 2. Why This Project?

Loans and credit facilities are important parts of the financial industry. However, lending institutions face challenges in evaluating borrowers and monitoring the performance of their loan portfolios.

I selected this project to explore how data analytics can be applied to a real-world financial problem.

The project aims to answer questions such as:

- Which borrower segments have higher proportions of loans that are not fully paid?
- How does credit score vary across repayment outcomes?
- Does annual income have a relationship with repayment performance?
- Which loan purposes are most common in the dataset?
- How does debt-to-income ratio vary across borrower segments?
- What patterns can be identified in loan interest rates and repayment outcomes?

This project also provides practical experience in Excel data preparation, SQL-based data analysis, and Power BI dashboard development.

## 3. Dataset Information

**Dataset:** Loan Data – LendingClub

**Source:** [Kaggle – Loan Data](https://www.kaggle.com/datasets/itssuru/loan-data)

| Dataset Information | Details |
|---|---|
| Total Records | 9,578 |
| Original Columns | 14 |
| Additional Derived Columns | 5 |
| Final Columns | 19 |
| Missing Values | 0 |
| Duplicate Records | 0 |
| Records Removed | 0 |

### Key Dataset Attributes

- Loan Purpose
- Interest Rate
- Installment Amount
- Annual Income (derived)
- Debt-to-Income Ratio (DTI)
- FICO Credit Score
- Revolving Balance
- Revolving Utilization
- Credit Inquiries
- Delinquencies
- Public Records
- Loan Repayment Outcome

## 4. Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data inspection, cleaning, formatting, and feature creation |
| MySQL | Data storage, querying, and business analysis |
| Power BI | Interactive dashboards and data visualization |
| GitHub | Project documentation and version control |

## 5. Project Workflow

### Phase 1: Data Inspection & Cleaning – Excel

The dataset was initially inspected to understand its structure, column types, and data quality.

Operations performed:

- Checked dataset dimensions and column names.
- Identified missing values and duplicate records.
- Checked numeric columns for negative values.
- Reviewed numerical ranges and potential outliers.
- Standardized percentage and numerical formatting.
- Created a separate data cleaning log to document the preparation process.

No records were removed because the initial quality checks did not identify missing values or duplicate rows.

### Phase 2: Feature Engineering – Excel

Five additional analytical columns were created to improve the usability of the dataset.

| New Column | Description |
|---|---|
| annual_income | Converted log annual income into actual annual income using the exponential function |
| income_category | Grouped borrowers into income segments |
| credit_risk_category | Segmented borrowers using FICO score ranges |
| repayment_status | Classified loans as Fully Paid or Not Fully Paid |
| utilization_category | Categorized revolving credit utilization levels |

These derived categories use project-defined analytical thresholds and are intended for exploratory analysis, not official lending decisions.

### Phase 3: Database Development – MySQL

The cleaned dataset is being prepared for structured storage and analysis using MySQL.

Planned operations:

- Create the `credit_risk_analytics` database.
- Create the `loan_data` table with 19 columns.
- Import the cleaned CSV dataset.
- Validate the imported records.
- Perform exploratory SQL analysis.
- Write business-oriented queries to identify repayment and borrower risk patterns.

### Phase 4: Dashboard Development – Power BI

An interactive dashboard is planned to present the findings in a clear and understandable format.

Planned dashboard elements:

- Total Loan Records
- Fully Paid vs Not Fully Paid Loans
- Loan Distribution by Purpose
- Average Interest Rate
- Borrower Distribution by Income Category
- Credit Risk Category Analysis
- Repayment Outcome Analysis
- Loan Portfolio Insights

## 6. Approaches & Decisions Made

This section documents the reasoning behind important project decisions.

**1. Dataset Selection**

Selected the LendingClub dataset containing 9,578 records and 14 original attributes. This smaller dataset provides a manageable foundation for learning the complete analytics workflow, from Excel preparation to SQL and Power BI.

**2. Data Preservation**

No records were removed during initial cleaning because the dataset contained no missing values or duplicate records. Potential outliers were retained rather than automatically deleted, as unusual financial values may represent genuine borrower behaviour.

**3. Income Transformation**

The original `log.annual.inc` field represents logarithmic annual income. The exponential function was used to derive actual annual income, making the values easier to interpret and analyse.

**4. Borrower Segmentation**

Income, FICO score, and revolving utilization were converted into categories. This makes it easier to compare borrower groups and explore patterns through SQL queries and dashboard visualizations.

**5. Repayment Classification**

The original `not.fully.paid` field was converted into a more readable `repayment_status` field.

- 0 = Fully Paid
- 1 = Not Fully Paid

The term Not Fully Paid is retained instead of automatically labelling every such loan as a default.

**6. Separate Raw and Cleaned Files**

The original dataset was preserved separately from the cleaned workbook to maintain data traceability and make the preparation process easier to review.

**7. Documentation of Cleaning Operations**

A separate Data Cleaning Log was maintained to document the checks, actions, and results during Excel preparation.

## 7. Repository Structure

```text
Credit-Risk-Loan-Portfolio-Analytics/
│
├── Dataset/
│   └── loan_data.csv
│
├── Excel/
│   ├── Loan_Data_Raw.xlsx
│   ├── Loan_Data_Cleaned.xlsx
│   ├── Loan_Data_Cleaned.csv
│   └── Data_Cleaning_Log.xlsx
│
├── SQL/
│   ├── Database_Creation.sql
│   ├── Data_Exploration.sql
│   └── Business_Analysis.sql
│
├── PowerBI/
│   ├── Credit_Risk_Dashboard.pbix
│   └── Dashboard_Screenshots/
│
├── Reports/
│   └── Business_Insights.pdf
│
└── README.md
```

## 8. Current Project Status

- [x] Dataset selection and inspection
- [x] Excel data quality checks
- [x] Excel data cleaning and preparation
- [x] Creation of five derived analytical columns
- [x] Data cleaning documentation
- [x] MySQL database creation
- [x] MySQL table creation
- [ ] Successful CSV data import and validation
- [ ] SQL exploratory analysis
- [ ] Business analysis queries
- [ ] Power BI dashboard development
- [ ] Final business insights and project documentation

## 9. Expected Outcome

The completed project will demonstrate an end-to-end data analytics workflow using financial lending data.

It will provide insights into borrower characteristics, loan distribution, credit risk segments, and repayment outcomes through structured SQL analysis and interactive Power BI visualizations.

## 10. Author

**Pramit Kharjule**

B.Tech – Electronics and Telecommunication Engineering

GitHub: [pramit4507](https://github.com/pramit4507)

LinkedIn: [Pramit Kharjule](https://linkedin.com/in/pramit-kharjule-45pk/)

---

*This project is developed for learning and portfolio purposes. The analytical categories and observations should not be interpreted as official credit underwriting rules or financial recommendations.*
