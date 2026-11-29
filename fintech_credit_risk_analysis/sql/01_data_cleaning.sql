DROP VIEW IF EXISTS clean_portfolio;

CREATE VIEW clean_portfolio AS
SELECT 
	l.loan_id,
	b.borrower_id,
	CAST(l.loan_amnt AS FLOAT) AS loan_amount,
	CAST(REPLACE(l.int_rate,'%','')AS FLOAT) AS interest_rate,
	CAST(TRIM(REPLACE(l.term,'months',''))AS INT)AS term_months,
	TRIM(l.grade)AS grade,
	TRIM(l.purpose) AS purpose,
	l.issue_d AS issue_date,
	CASE	
		WHEN TRIM(LOWER(l.loan_status)) LIKE '%charged off%'
		OR TRIM(LOWER(l.loan_status)) LIKE '%default%' THEN 1
		WHEN TRIM(LOWER(l.loan_status)) LIKE '%fully paid%' THEN 0
		ELSE NULL
	END AS is_default,
	CAST(b.annual_inc AS FLOAT) AS annual_income,
	CAST(b.dti AS FLOAT) AS dti_ratio,
	b.home_ownership,
	b.addr_state

FROM loans l
JOIN borrowers b ON b.borrower_id=l.borrower_id
WHERE (
	TRIM(LOWER(l.loan_status))LIKE '%charged off%'
	OR TRIM(LOWER(l.loan_status)) LIKE '%default%'
	OR TRIM(LOWER(l.loan_status))LIKE '%fully paid%'
	)
	AND b.dti IS NOT NULL
	AND CAST (b.annual_inc AS FLOAT)>0;

	
SELECT * FROM clean_portfolio
LIMIT 5;


