CREATE DATABASE credit_risk;


## IMPORTING TABLE USING CMD
USE credit_risk;
DROP TABLE cr;
SELECT * FROM cr;
DELETE FROM cr
ORDER BY person_age
LIMIT 1;


## KEY METRIC ONE: Total Number of Loan Applicants(How many loans are in the dataset)
SELECT COUNT(*) AS total_clients
FROM cr;


## KEY METRIC TWO: Number of Defaulting Clients
SELECT COUNT(*) AS total_loan_defaulters
FROM cr
WHERE loan_status = 1;


## KEY METRIC THREE: Total Loan Amount(How much money did we lend out in total?)
SELECT SUM(loan_amnt) AS total_loan_amount
FROM cr;


## KEY METRIC FOUR: Total Loan Amount Already Paid
SELECT 
    SUM(loan_amnt) AS total_paid_amount
FROM cr
WHERE loan_status = 0;


## KEY METRIC FIVE: Total Loan Amount Defaulted / Unpaid
SELECT 
    SUM(loan_amnt) AS total_defaulted_amount
FROM cr
WHERE loan_status = 1;


## KEY METRIC SIX: Defaulters and Non-Defaulters by Age Groups
SELECT 
    CASE 
        WHEN person_age < 25 THEN 'Under 25'
        WHEN person_age BETWEEN 25 AND 34 THEN '25-34'
        WHEN person_age BETWEEN 35 AND 44 THEN '35-44'
        ELSE '45+'
    END AS age_group,
    COUNT(*) AS total_loans,
    SUM(loan_status) AS defaulted_loans,
    COUNT(*) - SUM(loan_status) AS paid_loans
FROM cr
GROUP BY age_group
ORDER BY age_group;


 ## KEY METRIC SEVEN: Defaulters by Home Ownership
 SELECT 
    person_home_ownership,
    SUM(loan_amnt) AS total_defaulted_amount
FROM cr
WHERE loan_status = 1
GROUP BY person_home_ownership;



## KEY METRIC EIGHT: Defaulters by Credit History Length
SELECT 
    CASE 
        WHEN cb_person_cred_hist_length < 2 THEN 'Less than 2 years'
        WHEN cb_person_cred_hist_length BETWEEN 2 AND 5 THEN '2-5 years'
        ELSE '5+ years'
    END AS credit_history_group,
    COUNT(*) AS total_loans,
    SUM(loan_status) AS defaulted_loans
FROM cr
GROUP BY credit_history_group
ORDER BY credit_history_group;


## KEY METRIC NINE: Defaulters by Loan Intent
SELECT 
    loan_intent,
    SUM(loan_amnt) AS total_defaulted_amount,
    COUNT(*) AS number_of_defaults
FROM cr
WHERE loan_status = 1
GROUP BY loan_intent
ORDER BY total_defaulted_amount DESC;

## KEY METRIC TEN: Amount Defaulted per Loan Grade
SELECT
    loan_grade,
    SUM(loan_amnt) AS total_defaulted_amount
FROM cr
WHERE loan_status = 1
GROUP BY loan_grade
ORDER BY loan_grade;





