# Credit Default Risk & Loan Portfolio Segmentation

## Executive Summary
A fintech lending portfolio analysis evaluating **[Total Loans, e.g., 50,000+] consumer loans** (**$[Total Volume] funded volume**) to identify high-default borrower segments and model revised underwriting rules. Using **SQL**, **Excel**, and **Tableau**, this project demonstrates how tightening Debt-to-Income (DTI) thresholds for high-risk credit grades reduces expected default losses while preserving core interest yield.

🔗 **[View Live Interactive Tableau Dashboard](https://public.tableau.com/app/profile/khushi.zaveri8522/viz/ConsumerLoanPortfolioRiskUnderwritingOptimizationDashboard/ConsumerLoanPortfolioRiskUnderwritingOptimizationDashboard?publish=yes)**

![Tableau Dashboard Preview](images/tableau_dashboard.png)

---

## Business Problem
Rising delinquency rates among unsecured personal loan borrowers were eroding net portfolio margins. Leadership needed answers to three core questions:
1. Which **credit grades** and **Debt-to-Income (DTI)** combinations generate disproportionate default losses?
2. How do **loan purpose** and **repayment term (36 vs. 60 months)** impact default probability?
3. What is the net financial trade-off (capital saved vs. interest revenue foregone) of tightening underwriting cutoffs?

---

## Tools & Architecture
* **SQL (PostgreSQL / SQLite):** Normalized raw loan records into relational `borrowers` and `loans` tables, standardized text fields into numeric metrics, and ran cohort/segment aggregations.
* **Microsoft Excel:** Built an Expected Loss ($EL = EAD \times PD \times LGD$) and "What-If" underwriting policy simulator.
* **Tableau Public:** Designed an interactive executive dashboard with dynamic filters across Credit Grade, Term Length, and Home Ownership.

---

## Key Analytical Findings
* **Portfolio Overview:** Across **[Total Loans]** completed loans totaling **$[Funded Volume]**, the overall default rate stood at **[Overall Default Rate]%** with **$[Expected Loss]** in expected losses (at 75% LGD) and an average interest rate of **[Avg Interest Rate]%**.
* **Toxic Risk Concentration:** Borrowers in **Grades E–G with DTI > 20%** accounted for **[X]%** of total loan volume but drove **[Y]%** of total defaulted principal.
* **Term Length Sensitivity:** **60-month loans** exhibited a significantly higher default rate than 36-month loans across identical credit grades due to extended macroeconomic exposure.
* **Loan Purpose Variance:** **Small Business** and **Debt Consolidation** loans carried higher delinquency rates compared to lower-risk consumer borrowing categories.

---

## Underwriting Policy Simulation (Excel Model)
To test an actionable intervention, I modeled rejecting applicants in **Grades E–G with DTI > 20%** (assuming a 75% Loss Given Default and 2.5-year average loan duration):

| Portfolio Metric | Current Policy (Baseline) | Proposed Policy (Reject Grade E–G, DTI > 20%) | Net Impact |
| :--- | :--- | :--- | :--- |
| **Approved Loans (#)** | [Col B9] | [Col C9] | [Col D9] |
| **Funded Volume ($)** | $[Col B10] | $[Col C10] | -$[Col D10] |
| **Est. Interest Revenue ($)** | $[Col B11] | $[Col C11] | -$[Col D11] |
| **Expected Default Loss ($)** | $[Col B12] | $[Col C12] | **-$[Col D12]** |
| **Net Portfolio Profit ($)** | $[Col B13] | $[Col C13] | **+$[Col D13]** |

![Excel Underwriting Model](images/excel_scenario_model.png)

---

## Actionable Recommendations
1. **Implement Hard DTI Caps on Subprime Tiers:** Automatically decline or require co-signers for Grade E–G applicants with DTI above 20%.
2. **Restrict 60-Month Terms for High-DTI Borrowers:** Cap repayment terms at 36 months for borrowers with DTI > 25% to accelerate principal recovery.
3. **Deploy Continuous Cohort Monitoring:** Track 30/60/90-day early delinquency flags via the live Tableau dashboard to adjust risk cutoffs quarterly.

---

## Repository Structure
* `sql/01_data_cleaning.sql` — Relational table splitting, type casting, and view creation.
* `sql/02_risk_segmentation.sql` — Risk matrices by Grade, DTI bracket, Loan Purpose, and Term.
* `excel/Credit_Risk_Underwriting_Model.xlsx` — Expected Loss and underwriting sensitivity workbook.
* `images/` — High-resolution previews of the Tableau dashboard and Excel financial model.
