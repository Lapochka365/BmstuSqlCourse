WITH clients_with_counts AS (
    SELECT clients.client_id, COUNT(transaction_id) cnt_trs
    FROM clients
    LEFT JOIN accounts
        ON accounts.client_id = clients.client_id
    LEFT JOIN transactions
        ON accounts.account_id = transactions.account_id
            AND txn_date > CURRENT_DATE - INTERVAL '90' DAY
    GROUP BY clients.client_id
)
SELECT
    client_id,
    CASE
        WHEN cnt_trs = 0 THEN 'inactive'
        WHEN cnt_trs <= 5 THEN 'low'
        WHEN cnt_trs <= 20 THEN 'medium'
        ELSE 'high'
    END activity
FROM clients_with_counts;
