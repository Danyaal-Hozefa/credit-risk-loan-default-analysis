select * from loan_performance;

-- 	Question 1 
-- Analyse overall loan portfolio performance by calculating
-- total loans, total disbursed amount, default rate and average ticket size.
select
count(distinct(lp.loan_id)) as total_loans,
sum(a.loan_amount) as total_disbursed_amount,
sum(case when lp.default = 1 then 1 else 0 end) as defaulted_loans,
sum(case when lp.default = 0 then 1 else 0 end) as non_defaulted_loans,
(sum(case when lp.default = 1 then 1 else 0 end)/count(distinct(lp.loan_id)))*100 as default_rate,
(sum(a.loan_amount)/count(distinct(lp.loan_id))) as average_ticket_size
from applications a 
join loan_performance lp 
on a.loan_id = lp.loan_id;
-- The analysis provides an overall view of the lender's portfolio size, disbursement volume, default exposure and average loan size. These KPIs establish a baseline for evaluating portfolio performance and credit risk.

-- Question 2 
-- Analyse loan default rates across loan purpose, employment type
-- and city tier by calculating total loans and default percentages.
select
'Loan Purpose' AS segment_type,
a.loan_purpose AS segment_value,
count(distinct(lp.loan_id)) as total_loans,
sum(case when lp.default = 1 then 1 else 0 end) as defaulted_loans,
sum(case when lp.default = 0 then 1 else 0 end) as non_defaulted_loans,
(sum(case when lp.default = 1 then 1 else 0 end)/count(distinct(lp.loan_id)))*100 as default_rate
from applications a 
join loan_performance lp 
on a.loan_id = lp.loan_id
group by a.loan_purpose
union all 
select
'Employment Type' AS segment_type,
a.employment_type AS segment_value,
count(distinct(lp.loan_id)) as total_loans,
sum(case when lp.default = 1 then 1 else 0 end) as defaulted_loans,
sum(case when lp.default = 0 then 1 else 0 end) as non_defaulted_loans,
(sum(case when lp.default = 1 then 1 else 0 end)/count(distinct(lp.loan_id)))*100 as default_rate
from applications a 
join loan_performance lp 
on a.loan_id = lp.loan_id
group by a.employment_type
union all 
select
'City Tier' AS segment_type,
a.city_tier AS segment_value,
count(distinct(lp.loan_id)) as total_loans,
sum(case when lp.default = 1 then 1 else 0 end) as defaulted_loans,
sum(case when lp.default = 0 then 1 else 0 end) as non_defaulted_loans,
(sum(case when lp.default = 1 then 1 else 0 end)/count(distinct(lp.loan_id)))*100 as default_rate
from applications a 
join loan_performance lp 
on a.loan_id = lp.loan_id
group by a.city_tier;
-- This analysis identifies which loan purposes, employment types and city tiers have higher default rates. It helps the lender identify riskier borrower segments and make more informed lending decisions.

-- Question 3
-- Analyse loan default rates across credit score and DTI bands
-- to understand borrower creditworthiness and affordability risk.
select
'Credit Score' AS segment_type,
case 
when a.credit_score is null then 'Unknown'
when a.credit_score < 600 then "Below 600"
when a.credit_score between 600 and 649 then "600-649"
when a.credit_score between 650 and 699 then "650-699"
when a.credit_score between 700 and 749 then "700-749"
when a.credit_score between 750 and 799 then "750-799"
else "800 and above"
end as segment_value,
count(distinct(lp.loan_id)) as total_loans,
sum(case when lp.default = 1 then 1 else 0 end) as defaulted_loans,
sum(case when lp.default = 0 then 1 else 0 end) as non_defaulted_loans,
(sum(case when lp.default = 1 then 1 else 0 end)/count(distinct(lp.loan_id)))*100 as default_rate
from applications a 
join loan_performance lp 
on a.loan_id = lp.loan_id
group by case 
when a.credit_score is null then 'Unknown'
when a.credit_score < 600 then "Below 600"
when a.credit_score between 600 and 649 then "600-649"
when a.credit_score between 650 and 699 then "650-699"
when a.credit_score between 700 and 749 then "700-749"
when a.credit_score between 750 and 799 then "750-799"
else "800 and above" end
union all 
select
'DTI' AS segment_type,
case 
when a.dti_after_new_loan is null then 'Unknown'
when dti_after_new_loan < 0.3 then "Below 30%"
when dti_after_new_loan >= 0.30 and dti_after_new_loan < 0.40 then  "30%–39.99%"
when dti_after_new_loan >= 0.40 and dti_after_new_loan < 0.50 then  "40%–49.99%"
when dti_after_new_loan >= 0.50 and dti_after_new_loan < 0.60 then  "50%–59.99%"
else "60% and above"
end as segment_value,
count(distinct(lp.loan_id)) as total_loans,
sum(case when lp.default = 1 then 1 else 0 end) as defaulted_loans,
sum(case when lp.default = 0 then 1 else 0 end) as non_defaulted_loans,
(sum(case when lp.default = 1 then 1 else 0 end)/count(distinct(lp.loan_id)))*100 as default_rate
from applications a 
join loan_performance lp 
on a.loan_id = lp.loan_id
group by 
case 
when a.dti_after_new_loan is null then 'Unknown'
when dti_after_new_loan < 0.3 then "Below 30%"
when dti_after_new_loan >= 0.30 and dti_after_new_loan < 0.40 then  "30%–39.99%"
when dti_after_new_loan >= 0.40 and dti_after_new_loan < 0.50 then  "40%–49.99%"
when dti_after_new_loan >= 0.50 and dti_after_new_loan < 0.60 then  "50%–59.99%"
else "60% and above"
end;
-- This analysis helps identify how default rates vary across credit score and DTI categories, supporting the identification of higher-risk borrower segments and more informed lending decisions.

-- Question 4
-- Vintage Analysis
-- Analyse loan default rates across disbursement quarters
-- to understand how credit risk varies across different loan vintages.
select
year(disbursement_date) as disbursement_year,
quarter(disbursement_date) as disbursement_quarter,
count(distinct(lp.loan_id)) as total_loans,
sum(case when lp.default = 1 then 1 else 0 end) as defaulted_loans,
sum(case when lp.default = 0 then 1 else 0 end) as non_defaulted_loans,
(sum(case when lp.default = 1 then 1 else 0 end)/count(distinct(lp.loan_id)))*100 as default_rate
from applications a 
join loan_performance lp 
on a.loan_id = lp.loan_id
group by 
year(disbursement_date),
quarter(disbursement_date)
order by disbursement_year asc, disbursement_quarter asc;
-- This analysis helps the lender understand how default rates vary across different loan disbursement periods. It can reveal whether loans issued during certain quarters show higher default rates, helping assess changes in portfolio quality and lending risk over time.

-- Question 5 
-- Analyse monthly delinquency movements across DPD buckets
-- to understand how loans progress or recover through different risk stages.
with dpd_buckets as (
select 
loan_id,
days_past_due,
observation_month,
case
when days_past_due = 0 then '0 DPD'
when days_past_due between 1 and 30 then '1-30 DPD'
when days_past_due between 31 and 60 then '31-60 DPD'
when days_past_due >= 61 then '61+ DPD'
else 'Unknown'
end as dpd_bucket
from repayment_history)select loan_id,
DATE_FORMAT(observation_month, '%Y-%m') AS observation_month,
lag(dpd_bucket) over(partition by loan_id order by observation_month) as previous_dpd_bucket,
dpd_bucket as current_dpd_bucket,
lag(days_past_due) over(order by observation_month) as previous_dpd,
days_past_due as current_dpd
from dpd_buckets
order by loan_id ,observation_month;
-- This analysis tracks how loans transition between delinquency buckets over time, helping the lender identify worsening repayment behaviour, recoveries and potential credit risk patterns.

-- Question 6 
-- Analyse whether loans that missed at least one of their first three EMIs
-- have a higher default rate than loans that paid all three EMIs.
with first_three_emi as (
select
loan_id,
count(distinct installment_number) as emi_count,
max(case when actual_payment_date is null then 1 else 0 end) as missed_emi
from repayment_history
where installment_number between 1 and 3
group by loan_id
having count(distinct installment_number) = 3
),
loan_categories as (
select
lp.loan_id,
lp.`default`,
case
when f.missed_emi = 1 then 'Missed at least one of first three EMIs'
else 'Paid all first three EMIs'
end as repayment_category
from loan_performance lp
join first_three_emi f
on lp.loan_id = f.loan_id
)
select
repayment_category,
count(*) as total_loans,
sum(case when `default` = 1 then 1 else 0 end) as defaulted_loans,
sum(case when `default` = 0 then 1 else 0 end) as non_defaulted_loans,
round(sum(case when `default` = 1 then 1 else 0 end) / count(*) * 100, 2) as default_rate
from loan_categories
group by repayment_category;
-- This analysis helps determine whether missed payments during the initial repayment period are an early warning indicator of future loan defaults. It enables lenders to identify potentially risky borrowers and take proactive collection measures.

-- Question 7 
-- Identify the top 10 riskiest borrower segments by default rate,
-- considering only segments with at least 100 loans.
with segment_analysis as (
select
a.loan_purpose,
a.employment_type,
a.city_tier,
count(lp.loan_id) as total_loans,
sum(case when lp.`default` = 1 then 1 else 0 end) as defaulted_loans,
round(sum(case when lp.`default` = 1 then 1 else 0 end) * 100.0 / count(lp.loan_id), 2) as default_rate
from applications a
join loan_performance lp
on a.loan_id = lp.loan_id
group by
a.loan_purpose,
a.employment_type,
a.city_tier
having count(lp.loan_id) >= 100
)
select
loan_purpose,
employment_type,
city_tier,
total_loans,
defaulted_loans,
default_rate,
rank() over (order by default_rate desc) as risk_rank
from segment_analysis
order by risk_rank
limit 10;
-- This analysis identifies borrower segments with the highest default rates while ensuring a minimum sample size of 100 loans. It helps lenders recognise higher-risk borrower combinations and make more informed credit underwriting and risk management decisions.

-- Quetion 8 
-- Analyse monthly collection efficiency by comparing total paid amounts
-- against total scheduled repayment amounts.
select
date_format(payment_due_date, '%Y-%m') as collection_month,
sum(scheduled_installment_amount) as total_scheduled_amount,
sum(amount_paid) as total_paid_amount,
round(sum(amount_paid) * 100.0 / sum(scheduled_installment_amount), 2) as collection_efficiency
from repayment_history
where payment_due_date is not null
group by date_format(payment_due_date, '%Y-%m')
order by collection_month;
-- This analysis evaluates the lender's monthly repayment collection performance by comparing actual payments received against scheduled instalments. It helps identify months with weaker collection efficiency and potential repayment collection issues.

-- Question 9
-- Analyse realised losses and recovery amounts across loan purposes
-- to identify which loan categories contribute most to credit losses.
select
a.loan_purpose,
count(lp.loan_id) as total_defaulted_loans,
sum(lp.realized_loss) as total_realized_loss,
sum(lp.recovery_amount) as total_recovery_amount,
round(avg(lp.realized_loss), 2) as average_realized_loss,
round(avg(lp.recovery_amount), 2) as average_recovery_amount
from applications a
join loan_performance lp
on a.loan_id = lp.loan_id
where lp.`default` = 1
group by a.loan_purpose
order by total_realized_loss desc;
-- This analysis compares realised losses and recovery amounts across different loan purposes. It helps lenders identify loan categories contributing most to credit losses and evaluate the effectiveness of their recovery efforts.

-- Question 10
-- Compare approved and rejected applicant profiles
-- using credit score, monthly income, loan amount and DTI.
select
count(case when application_status = 'Approved' then application_id end) as approved_applications,
count(case when application_status = 'Rejected' then application_id end) as rejected_applications,
round(avg(case when application_status = 'Approved' then credit_score end), 2) as approved_avg_credit_score,
round(avg(case when application_status = 'Rejected' then credit_score end), 2) as rejected_avg_credit_score,
round(avg(case when application_status = 'Approved' then monthly_income end), 2) as approved_avg_monthly_income,
round(avg(case when application_status = 'Rejected' then monthly_income end), 2) as rejected_avg_monthly_income,
round(avg(case when application_status = 'Approved' then loan_amount end), 2) as approved_avg_loan_amount,
round(avg(case when application_status = 'Rejected' then loan_amount end), 2) as rejected_avg_loan_amount,
round(avg(case when application_status = 'Approved' then dti_after_new_loan end) * 100, 2) as approved_avg_dti_pct,
round(avg(case when application_status = 'Rejected' then dti_after_new_loan end) * 100, 2) as rejected_avg_dti_pct
from applications
where application_status in ('Approved', 'Rejected');
-- This analysis compares the financial and credit profiles of approved and rejected applicants. It helps identify differences in creditworthiness, income and repayment affordability that may influence lending decisions.




