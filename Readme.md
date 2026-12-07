# Credit Risk & Loan Default Analysis

An end-to-end credit risk analytics project using a **synthetic Indian
fintech lending dataset**. The project examines portfolio performance,
borrower risk, loan defaults, repayment behaviour, collections,
recoveries and realised losses using Python, SQL and Power BI.

> **Data disclaimer:** The datasets are synthetic and do not represent
> real borrowers, financial institutions or actual lending activity. All
> findings are specific to this simulated dataset and should not be
> interpreted as evidence about the real-world lending market.

## Project Overview

A fintech lender needs to understand the factors and borrower segments
associated with loan defaults, monitor repayment performance and
identify areas of credit risk. This project uses application,
loan-performance and instalment-level repayment data to answer practical
lending and risk-management questions.

The analysis follows this workflow:

1.  **Python -- Data loading and initial inspection**
2.  **SQL -- Business analysis**
3.  **Python -- Exploratory data analysis (EDA)**
4.  **Power BI -- Interactive dashboard**

## Project Objectives

-   Establish baseline portfolio KPIs, including loan volume, disbursed
    amount and default rate.
-   Compare observed default rates across borrower and loan segments.
-   Examine credit score and debt-to-income (DTI) patterns associated
    with default.
-   Analyse loan vintages and monthly delinquency movements.
-   Assess whether early missed or late instalments are associated with
    subsequent defaults.
-   Evaluate monthly collection efficiency, recoveries and realised
    credit losses.
-   Present the findings in an interactive, three-page Power BI report.

## Dataset

The project uses three synthetic source datasets, with separate Power
BI-ready analytical tables.

  -----------------------------------------------------------------------------------
  Source dataset                          Records Grain            Description
  ------------------------- --------------------- ---------------- ------------------
  `applications.csv`                       20,000 One row per      Applicant profile,
                                                  application      financial
                                                                   information,
                                                                   credit
                                                                   characteristics,
                                                                   loan details and
                                                                   application
                                                                   decision

  `loan_performance.csv`                   16,000 One row per      Disbursement
                                                  disbursed loan   details, loan
                                                                   outcome, default
                                                                   indicator,
                                                                   delinquency and
                                                                   loss/recovery
                                                                   information

  `repayment_history.csv`                 192,000 One row per      Scheduled and
                                                  instalment       actual payments,
                                                                   due dates, days
                                                                   past due and
                                                                   instalment status
  -----------------------------------------------------------------------------------

The Power BI model uses the prepared tables:

  --------------------------------------------------------------------------------------
  Power BI table                         Records              Columns Purpose
  ------------------------- -------------------- -------------------- ------------------
  `loan_master.csv`                       16,000                   25 Loan-level
                                                                      portfolio, risk
                                                                      segmentation,
                                                                      default, exposure
                                                                      and early-warning
                                                                      fields

  `repayment_history.csv`                192,000                    9 Instalment-level
                                                                      repayment and
                                                                      delinquency
                                                                      analysis
  --------------------------------------------------------------------------------------

The `data_dictionary.csv` file documents source-table fields and their
analytical roles.

**Important:** The application, loan-performance and repayment tables
have different levels of detail. `loan_id` is used to connect related
records. Repayment data contains multiple instalments per loan, so it
must not be joined directly to loan-level data for simple loan counts or
loan-amount totals without accounting for the difference in grain.

## Tools & Technologies

-   **Python:** Pandas, NumPy
-   **Jupyter Notebook:** Data inspection, cleaning and exploratory
    analysis
-   **SQL / MySQL:** Joins, aggregations, `CASE`, CTEs, date functions
    and window functions
-   **Power BI Desktop:** Data modelling and interactive dashboard
-   **Power Query:** Data preparation
-   **DAX:** Measures and KPI calculations
-   **Matplotlib and Seaborn:** EDA visualisations

## Project Workflow

### 1. Data Loading and Initial Inspection

**Notebook:** `Credit_Risk_Loading_and_Inspection.ipynb`

Loaded the three source CSV files into Pandas and inspected their
structure before analysis.

Work included: - Reviewing dataset dimensions, column names, data types
and descriptive statistics. - Checking exact duplicate records and
missing values. - Validating loan identifiers and relationships across
the three datasets. - Converting relevant fields into date types. -
Reviewing missing-value patterns and distinguishing genuine missingness
from structurally expected nulls. - Applying documented cleaning
decisions: - Deriving missing monthly income from annual income where
available. - Creating missingness indicators and applying median
imputation to selected applicant fields. - Retaining missing collateral
and LTV values for unsecured applications. - Retaining missing actual
payment dates where an instalment was not paid. - Flagging approved
applications with DTI above 100% for review rather than silently
changing the values. - Exporting cleaned versions of the source tables
and loading the cleaned tables into MySQL.

The original raw files are kept separate from the cleaned outputs.

### 2. SQL Business Analysis

**SQL file:** `Credit Risk SQL.sql`

Used SQL to answer ten business questions:

  ------------------------------------------------------------------------
                            \# Business question     Main SQL concepts
  ---------------------------- --------------------- ---------------------
                             1 What are the overall  `JOIN`, aggregation
                               portfolio KPIs: total 
                               loans, disbursed      
                               amount, defaults,     
                               default rate and      
                               average ticket size?  

                             2 How do default rates  `GROUP BY`, `CASE`,
                               vary by loan purpose, `UNION ALL`
                               employment type and   
                               city tier?            

                             3 How do default rates  `CASE`, conditional
                               vary across           aggregation
                               credit-score and DTI  
                               bands?                

                             4 How does default rate Date functions,
                               vary by disbursement  grouping
                               year and quarter      
                               (vintage analysis)?   

                             5 How do loans move     CTEs, `LAG()`
                               between delinquency   
                               buckets over time?    

                             6 Do loans that miss at CTEs, joins,
                               least one of their    conditional
                               first three EMIs have aggregation
                               a higher subsequent   
                               default rate?         

                             7 Which are the ten     CTEs, `HAVING`,
                               highest-risk          `RANK()`
                               combinations of loan  
                               purpose, employment   
                               type and city tier,   
                               considering segments  
                               with at least 100     
                               loans?                

                             8 How does monthly      Date formatting,
                               collection efficiency aggregation
                               compare paid amounts  
                               with scheduled        
                               amounts?              

                             9 How do realised       Filtering,
                               losses and recoveries aggregation
                               vary by loan purpose? 

                            10 How do approved and   Conditional
                               rejected applicant    aggregation
                               profiles compare      
                               across credit score,  
                               income, loan amount   
                               and DTI?              
  ------------------------------------------------------------------------

The queries are designed to translate lending questions into measurable
portfolio and repayment analysis.

### 3. Exploratory Data Analysis (EDA)

**Notebook:** `Credit_Risk_EDA.ipynb`

Combined application and loan-performance information into a loan-level
analytical dataset containing 16,000 disbursed loans. Repayment history
was kept separate for instalment-level and early-warning analysis to
avoid duplicating loan-level records.

EDA covered:

-   **Portfolio summary:** loan count, default count, disbursed amount,
    average ticket size and default rate.
-   **Univariate analysis:** distributions of monthly income, loan
    amount, credit score, DTI, annual interest rate and monthly EMI.
-   **Segment analysis:** default rates by credit-score band, DTI band,
    loan purpose, employment type, city tier and secured status.
-   **Default vs non-default comparison:** borrower and loan
    characteristics, including credit score, income, DTI and interest
    rate.
-   **Correlation analysis:** relationships among selected numerical
    variables.
-   **Combined risk analysis:** credit-score and DTI default-rate pivot
    table and heatmap.
-   **Feature engineering and validation:** credit-score bands, DTI
    bands and income per household member.
-   **Early-warning analysis:** first-three-instalment repayment
    behaviour and subsequent default patterns.
-   **Data leakage audit:** separation of application-time information
    from repayment and post-outcome information.

#### Selected findings from the EDA

The following figures are calculated from the supplied synthetic
dataset:

  -----------------------------------------------------------------------
  Area                                Observed finding
  ----------------------------------- -----------------------------------
  Portfolio                           16,000 disbursed loans and 1,639
                                      defaults; overall observed default
                                      rate of **10.24%**

  Credit score                        The **Below 600** credit-score band
                                      has the highest observed default
                                      rate at **37.13%**

  DTI                                 The **60% and above** DTI band has
                                      the highest observed default rate
                                      at **13.96%**

  Loan purpose                        **Business** loans have the highest
                                      observed default rate by loan
                                      purpose at **14.80%**

  Borrower comparison                 Median DTI is **69.9%** for
                                      defaulted loans versus **57.7%**
                                      for non-defaulted loans

  Combined risk                       The highest populated
                                      credit-score/DTI combination is
                                      **Below 600** with **60% and above
                                      DTI**, at **46.38%** observed
                                      default rate

  Early repayment behaviour           Subsequent default rate is
                                      **10.47%** for loans with at least
                                      one late, partial or defaulted EMI
                                      in the first three instalments,
                                      versus **8.91%** for loans whose
                                      first three instalments were all
                                      paid on time
  -----------------------------------------------------------------------

These are descriptive patterns in synthetic data. Segment sizes should
be considered alongside default rates, and the observed relationships do
not establish causation.

### 4. Power BI Dashboard

**Report:** `Credit_Risk_Analysis.pbix`

Built a three-page interactive dashboard to communicate the portfolio,
risk segmentation and repayment findings. The report includes slicers
for loan purpose, city tier and disbursement year.

#### Page 1 -- Portfolio Overview

Provides a high-level view of portfolio size and performance.

-   KPI cards: Total Loans, Default Rate, Total Loan Amount and
    Defaulted Loans.
-   Quarterly portfolio trend: loan volume and default rate by
    disbursement quarter.
-   Loan portfolio composition by loan purpose.

#### Page 2 -- Risk Segmentation

Compares observed default risk across borrower creditworthiness and
affordability segments.

-   KPI cards: Total Loans, Defaulted Loans, Default Rate and High-Risk
    Loans.
-   Default rate by credit-score band.
-   Default rate by DTI band.
-   Credit-score and DTI risk matrix.
-   Highest-risk borrower-segment comparison.

#### Page 3 -- Repayment and Performance

Focuses on repayment quality, collections and realised credit losses.

-   KPI cards: EAD, Recovery Amount, Realised Loss and LGD.
-   Delinquency mix by instalment number, showing the share of
    instalments across delinquency buckets.
-   Monthly collection efficiency, comparing amounts collected with
    scheduled instalments.
-   Early-warning analysis: subsequent default rate by the number of
    late or missed EMIs in the first three instalments.

The dashboard uses DAX measures for reusable calculations and
interactive filtering. Loan-level and instalment-level tables are
modelled separately to preserve their different grains.

## Repository Structure

A suggested GitHub structure for the files in this project:

``` text
credit-risk-loan-default-analysis/
│
├── data/
│   ├── raw/
│   │   ├── applications.csv
│   │   ├── loan_performance.csv
│   │   └── repayment_history.csv
│   │
│   ├── cleaned/
│   │   ├── applications_cleaned.csv
│   │   ├── loan_performance_cleaned.csv
│   │   └── repayment_history_cleaned.csv
│   │
│   └── power_bi/
│       ├── loan_master.csv
│       └── repayment_history.csv
│
├── notebooks/
│   ├── Credit_Risk_Loading_and_Inspection.ipynb
│   └── Credit_Risk_EDA.ipynb
│
├── sql/
│   └── Credit_Risk_SQL.sql
│
├── dashboard/
│   ├── Credit_Risk_Analysis.pbix
│   └── screenshots/
│
├── data_dictionary.csv
└── README.md
```

Adjust the folder and file names to match the final repository. Do not
commit duplicate copies of the same dataset unless their different
purposes are clearly labelled.

## How to Reproduce the Analysis

1.  Clone or download this repository.
2.  Install Python and the libraries used in the notebooks (`pandas`,
    `numpy`, `matplotlib`, `seaborn`, and the database
    connector/SQLAlchemy packages used for MySQL).
3.  Place the source CSV files in the expected data folder and update
    the notebook data paths if required.
4.  Run `Credit_Risk_Loading_and_Inspection.ipynb` to inspect, clean and
    export the datasets.
5.  Load the cleaned tables into a MySQL database and execute the
    queries in `Credit_Risk_SQL.sql`.
6.  Run `Credit_Risk_EDA.ipynb` using the cleaned datasets.
7.  Open `Credit_Risk_Analysis.pbix` in Power BI Desktop and refresh the
    data sources after updating their paths if needed.

Database connection settings and local file paths must be configured for
the environment in which the project is run. **Never commit database
passwords, API keys or other credentials to GitHub.**

## Limitations

-   The data is synthetic and does not represent actual borrowers or a
    real lender.
-   The analysis describes patterns in the supplied dataset; it does not
    establish causal relationships.
-   Repayment history is observed over a defined 12-instalment period in
    the supplied data.
-   Results can be affected by segment size, data-generation
    assumptions, missing values and the definitions used for default and
    delinquency.
-   The project currently documents descriptive analytics and
    dashboarding. Predictive modelling and application deployment are
    not included as completed deliverables in this repository.

## Conclusion

This project demonstrates an end-to-end analytical workflow for a
simulated lending portfolio: inspecting and preparing source data,
answering business questions with SQL, exploring borrower and repayment
patterns with Python, and communicating findings through an interactive
Power BI dashboard.

It brings together data preparation, relational analysis, exploratory
analysis, risk segmentation and business-focused visualisation to
support a clearer understanding of loan portfolio performance and credit
risk.

------------------------------------------------------------------------

*Created as a data analytics portfolio project. All data and findings
are synthetic and intended for educational and demonstration purposes
only.*
