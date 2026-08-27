DROP VIEW IF EXISTS cleaned_credit_data;

CREATE VIEW cleaned_credit_data AS
SELECT 
    id, 
    emp_length,
    home_ownership, 
    annual_inc, 
    loan_amnt, 
    term, 
    purpose, 
    int_rate, 
    grade, 
    dti,
    loan_status, 
    
    CASE 
        WHEN dti < 15 THEN '1. Risiko Sangat Rendah'
        WHEN dti >= 15 AND dti < 25 THEN '2. Risiko Menengah'
        WHEN dti >= 25 AND dti < 35 THEN '3. Batas Waspada'
        ELSE '4. Berisiko Tinggi'
    END AS risk_category_dti,
    
    CASE 
        WHEN emp_length IN ('< 1 year', '1 year') THEN '1. Pegawai Baru (<2 thn)'
        WHEN emp_length IN ('2 years', '3 years', '4 years', '5 years') THEN '2. Menengah (2-5 thn)'
        WHEN emp_length IS NULL THEN 'Tidak Diketahui'
        ELSE '3. Stabil (>5 thn)'
    END AS employment_stability

FROM loan
WHERE 
    annual_inc IS NOT NULL 
    AND annual_inc < 5000000 
    AND dti >= 0 AND dti <= 100 
    AND loan_status IN ('Fully Paid', 'Charged Off');
