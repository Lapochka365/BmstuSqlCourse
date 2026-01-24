SELECT
    loans.*,
    COALESCE(paid, 0.0) paid
FROM loans
LEFT JOIN (
    SELECT loan_id, SUM(amount) AS paid
    FROM loan_payments
    WHERE status = 'success'
    GROUP BY loan_id
) pays
    ON loans.loan_id = pays.loan_id
WHERE loans.status <> 'closed'
    AND COALESCE(paid, 0.0) < principal * 0.5;
