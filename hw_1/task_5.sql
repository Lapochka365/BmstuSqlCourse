WITH in_transacts_sums AS (
    SELECT account_id, SUM(amount) AS amount_total
    FROM transactions
    WHERE txn_type IN ('deposit', 'transfer_in')
    GROUP BY account_id
)
SELECT accounts.*
FROM accounts
JOIN (
    SELECT *
    FROM in_transacts_sums
    WHERE amount_total > (SELECT AVG(amount_total) FROM in_transacts_sums)
) amounts_in
    ON accounts.account_id = amounts_in.account_id;
