SELECT
    acc.account_id,
    COUNT(tr.transaction_id) AS operations_count,
    COALESCE(
        SUM(
            CASE
                WHEN txn_type IN ('withdrawal', 'transfer_out', 'fee') THEN amount
                ELSE 0
            END
        ),
    0) AS out_amount
FROM accounts acc
LEFT JOIN transactions tr ON acc.account_id = tr.account_id
GROUP BY acc.account_id;
