# Bank-Loan-Portfolio-Credit-Risk-Analytics
An end-to-end financial analytics project evaluating 38,576 retail loan applications ($435.8M funded) to assess portfolio profitability, borrower affordability, and credit default drivers.

**Data Engineering & ETL (Python & MySQL):** Cleaned raw lending records using Pandas (standardizing DD-MM-YYYY dates, imputing missing job titles, parsing loan terms, and engineering Good/Bad Loan, Net Return, and Income Bracket features) and loaded the production dataset into MySQL via SQLAlchemy.

**Business Intelligence & SQL Analysis:** Wrote analytical SQL queries using window functions and conditional aggregations to quantify recovery rates and segment charge-off risks across credit grades (A–G), loan purposes, and verification statuses.

**Interactive Executive Dashboard (Power BI & DAX):** Built a 3-page report (Executive Summary, Credit Risk Deep-Dive, and Loan Explorer) with a star-schema Calendar model, custom DAX KPIs, and synced slicers—uncovering an 86.2% good-loan rate (+$37.3M net return) and identifying that 60-month loans defaulted at more than double the rate of 36-month loans (22.3% vs. 10.7%)  make this description to add to github

## Dashboard Preview

### Page 1: Executive Summary
![Executive Summary](https://github.com/shreyxs004/Bank-Loan-Portfolio-Credit-Risk-Analytics/blob/main/Finance%20%26%20Loan/Summary.png)

### Page 2: Credit Risk & Underwriting Deep-Dive
![Credit Risk Deep-Dive](https://github.com/shreyxs004/Bank-Loan-Portfolio-Credit-Risk-Analytics/blob/main/Finance%20%26%20Loan/Risk.png)

### Page 3: Granular Borrower & Loan Explorer
![Loan Explorer](https://github.com/shreyxs004/Bank-Loan-Portfolio-Credit-Risk-Analytics/blob/main/Finance%20%26%20Loan/Deatails.png)
