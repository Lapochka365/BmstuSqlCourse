SELECT
    clients.*,
    SUM(amount) AS txn_amounts
FROM clients
JOIN accounts
    ON accounts.client_id = clients.client_id
JOIN transactions
    ON accounts.account_id = transactions.account_id
WHERE txn_date >= '2025-01-01'
    AND txn_date < '2026-01-01'
GROUP BY clients.client_id
ORDER BY txn_amounts DESC
LIMIT 5;
