# Data Analytics Portfolio: Credit Risk & Default Mitigation

## Portfolio Objective & Mindset
This portfolio is crafted to demonstrate my capability as a **Data Analyst**, focusing on transforming raw financial data into strategic business decisions. My objective is to showcase how automated, data-driven parameters can effectively replace traditional administrative workflows in credit analysis. The chosen project, "Credit Risk & Default Mitigation," perfectly aligns with this goal by highlighting my ability to identify margin leakages and formulate instant risk mitigation strategies without relying on manual reviews.

## About Me
I am an analytical professional with a solid foundation in administration and business operations. My previous career in the multifinance industry, where I worked as a Credit Administration and Customer Service Officer. In this role, I gained hands-on experience in managing loan documentation, analyzing customer profiles, and streamlining daily operational workflows.

My passion for data-driven processes was sparked during my tenure at a provincial government agency in Central Sulawesi. While specifically tasked with managing and organizing complex employee and HR data for the department, I realized the critical importance of accurate, structured data in improving organizational efficiency and decision-making.

To further sharpen my analytical capabilities and transition fully into a data-centric role, I am currently enrolled in the Data Analyst Bootcamp at Dibimbing. My ultimate goal is to bridge my practical operational background with advanced data analysis techniques to solve real business challenges.

## Skills & Tools
* **Analytics & Query:** SQL (DBeaver), Relational Databases
* **Data Visualization & Design:** Tableau, Canva, Interactive Dashboarding
* **Data Processing:** Data Cleaning, Feature Engineering, Outlier Handling
* **Domain Knowledge:** Credit Risk Management, Financial Loss Calculation, Business Storytelling

---

## Project Overview
This project evaluates the automated decision engine parameters within a consumer credit portfolio. Out of a total exposure of $3.43 Billion, the analysis revealed that the Financial Loss Rate reached 19.20%, outpacing the Account Default Rate of 17.89%. This project identifies critical margin leakage points and recommends data-driven updates to the automated approval parameters to mitigate future financial losses.

## Data Source & Dataset Description
The data utilized in this project is sourced from the [Credit Risk Dataset on Kaggle](https://www.kaggle.com/datasets/ranadeep/credit-risk-dataset). 

This dataset provides a comprehensive historical record of consumer loans, capturing diverse borrower profiles and credit attributes. It includes crucial financial variables such as loan amounts, interest rates, annual income, employment length, loan purpose, and the final loan status (e.g., 'Fully Paid' or 'Charged Off'). Using this dataset offers a realistic simulation environment to evaluate credit risk parameters and construct robust, automated default mitigation strategies.

## Data Understanding & Preparation (SQL)
Before visualizing the insights, the raw consumer loan dataset required rigorous cleaning and preparation using SQL to ensure the integrity of the analysis:
1. **Target Variable Isolation:** Filtered the `loan_status` column to include only conclusive data ('Fully Paid' and 'Charged Off'). Active/current loans were excluded to prevent bias in the final default rate calculation.
2. **Outlier & Null Handling:** Excluded extreme anomalies (e.g., annual income > $5,000,000) and ensured all Debt-to-Income (DTI) values fell within a logical 0-100% threshold. Handled missing values in employment length by classifying them safely as 'Unknown' rather than deleting the rows.
3. **Feature Engineering for Automation:** 
   * Utilized SQL `CASE WHEN` statements to transform continuous DTI numbers into 4 categorical risk tiers. 
   * Grouped fragmented employment length texts into 3 concise stability levels. 
   * This logic acts as the foundation for the automated decision engine, instantly categorizing borrower risk profiles without manual administrative intervention.

**[VIEW THE INTERACTIVE DASHBOARD ON TABLEAU PUBLIC](https://public.tableau.com/views/Book1_17872967678810/CREDITRISKANALYSISLC?:language=en-GB&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**

## Tools Used
* **SQL (DBeaver):** Data cleaning, feature engineering (DTI & employment stability categorization), and data aggregation.
* **Tableau:** Advanced data visualization, dynamic financial metric formulation, and narrative structuring using the Pyramid Principle.
* **Canva:** Template narrative visualization.

## Key Findings
1. **Debt Burden Dominates Risk:** The High-Risk DTI category (> 35) recorded a severe default rate of **30.45%**.
2. **High-Risk Loan Intents:** Credit applications aimed at *Small Business* funding suffered the highest failure rate, reaching **28.89%**.
3. **Foundational Stability Buffer:** Mid-level tenured borrowers (2-5 years) exhibited the lowest baseline risk (17.32%). Conversely, an anomaly was found among the most tenured segment (>5 years) with an 18.16% default rate, indicating that excessive loan exposure limits were likely granted to this group.

## Strategic Action Plan
Based on the data insights, immediate parameter updates to the automated credit scoring engine are recommended:
* Implement a **Hard Reject** rule for applications falling into DTI Category 4.
* Mandate stricter collateral requirements or lower *Loan-to-Value* (LTV) ratios specifically for *Small Business* applications.

## Repository Contents
* `credit_risk_query.sql`: DDL script, data manipulation, and feature engineering logic.
* `Dashboard_Screenshot.png`: Screenshot of the final Tableau visualization.
