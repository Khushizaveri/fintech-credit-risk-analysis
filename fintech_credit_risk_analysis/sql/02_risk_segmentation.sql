-- GRADE SUMMARY

SELECT
	grade,
	Count(loan_id) AS total_loans,
	SUM(loan_amount) AS total_funded_amt,
	ROUND(AVG(interest_rate),2) AS avg_interest_rate,
	SUM(is_default) AS defaulted_loans,
	ROUND(AVG(is_default)*100,2) AS default_rate_pct,
	SUM(CASE WHEN is_default=1 THEN loan_amount ELSE 0 END) AS defaulted_principle
FROM clean_portfolio
GROUp BY grade
ORDER BY grade;

-- VINTAGE COHORTS
SELECT 
    purpose,
    term_months,
    COUNT(loan_id) AS total_loans,
    ROUND(AVG(loan_amount), 0) AS avg_loan_amnt,
    ROUND(AVG(is_default) * 100, 2) AS default_rate_pct
FROM clean_portfolio
GROUP BY purpose, term_months
HAVING COUNT(loan_id) >= 50 -- Filters out tiny outlier categories
ORDER BY default_rate_pct DESC;


-- DTI SEGMENTS
SELECT 
    grade,
    CASE 
        WHEN dti_ratio < 10 THEN '1. Low (<10%)'
        WHEN dti_ratio BETWEEN 10 AND 20 THEN '2. Moderate (10-20%)'
        WHEN dti_ratio BETWEEN 20.01 AND 30 THEN '3. High (20-30%)'
        ELSE '4. Critical (>30%)'
    END AS dti_bracket,
    COUNT(loan_id) AS total_loans,
    SUM(loan_amount) AS exposure_amt,
	ROUND(AVG(interest_rate),2)AS avg_interest_rate,
    ROUND(AVG(is_default) * 100, 2) AS default_rate_pct,
	SUM(CASE WHEN is_default=1 THEN loan_amount ELSE 0 END) AS defaulted_principle
FROM clean_portfolio
GROUP BY grade, dti_bracket
ORDER BY grade, dti_bracket;