create database finance_and_loan;
use finance_and_loan;
select * from financeloan;

#Goodloan Vs Badloan
select
loan_category,
count(id) as total_application,
round(count(id)*100.0/sum(count(id)) over(),2)as pct_of_application,
sum(loan_amount)as total_funded_amount,
sum(total_payment)as total_amount_received,
sum(total_payment-loan_amount) as net_profit_or_loss,
round(avg(int_rate)*100,2)as avg_interest_rate_pct,
round(avg(dti)*100,2)as avg_dti_pct
from financeloan group by loan_category;

#Default Risk by Loan purpose & Credit grade
select
purpose,
grade,
count(id)as total_loans,
sum(case when loan_category='Bad Loan' then 1 else 0 end)as bad_loans,
round(sum(case when loan_category='Bad Loan' then 1 else 0 end)*100.0/count(id),2) as default_rate_pct,
sum(loan_amount)as funded_amount,
sum(total_payment)as recovered_amount
from financeloan group by purpose, grade
having count(id)>=50
order by default_rate_pct DESC;

#Impact of Income bracket,DTI,and Term on Defaults
select
term_months,
case when annual_income<40000 then 'Low(<40k)'
when annual_income between 40000 and 75000 then 'lower=Mid(40k-75k)'
when annual_income>75000 and annual_income<=120000 then 'Upper-Mid(75k-120k)'
else 'High(120+)'
end as income_bracket,
verification_status,
count(id) as total_loans,
round(avg(dti)*100,2) as avg_dti_pct,
round(sum(case when loan_status='Charged off' then 1 else 0 end)*100.0/count(id),2)as charged_off_rate_pct,
sum(total_payment-loan_amount)as total_net_return
from financeloan
group by term_months,income_bracket,verification_status
order by term_months,charged_off_rate_pct Desc;
