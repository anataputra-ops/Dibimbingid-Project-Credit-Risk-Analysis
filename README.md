# Credit Risk Portfolio & Default Mitigation

## 📌 Project Overview
This project evaluates the automated decision engine parameters within a consumer credit portfolio. Out of a total exposure of $3.43 Billion, the analysis revealed that the Financial Loss Rate reached 19.20%, outpacing the Account Default Rate of 17.89%. This project identifies critical margin leakage points and recommends data-driven updates to the automated approval parameters to mitigate future financial losses.

**📊 [VIEW THE INTERACTIVE DASHBOARD ON TABLEAU PUBLIC](https://public.tableau.com/views/Book1_17872967678810/CREDITRISKANALYSISLC?:language=en-GB&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**

## 🛠️ Tools Used
*   **SQL (DBeaver):** Data cleaning, feature engineering (DTI & employment stability categorization), and data aggregation.
*   **Tableau:** Advanced data visualization, dynamic financial metric formulation, and narrative structuring using the Pyramid Principle.

## 🔑 Key Findings
1. **Debt Burden Dominates Risk:** The High-Risk DTI category (> 35) recorded a severe default rate of **30.45%**.
2. **High-Risk Loan Intents:** Credit applications aimed at *Small Business* funding suffered the highest failure rate, reaching **28.89%**.
3. **Foundational Stability Buffer:** Mid-level tenured borrowers (2-5 years) exhibited the lowest baseline risk (17.32%). Conversely, an anomaly was found among the most tenured segment (>5 years) with an 18.16% default rate, indicating that excessive loan exposure limits were likely granted to this group.

## 🎯 Strategic Action Plan
Based on the data insights, immediate parameter updates to the automated credit scoring engine are recommended:
*   Implement a **Hard Reject** rule for applications falling into DTI Category 4.
*   Mandate stricter collateral requirements or lower *Loan-to-Value* (LTV) ratios specifically for *Small Business* applications.

## 📂 Repository Contents
*   `credit_risk_query.sql`: DDL script, data manipulation, and feature engineering logic.
*   `Dashboard_Screenshot.png`: Screenshot of the final Tableau visualization.
