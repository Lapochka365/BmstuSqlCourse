SELECT
    clients.*,
    COALESCE(acc_count, 0) AS acc_count
FROM clients
LEFT JOIN (
    SELECT client_id, COUNT(*) acc_count
    FROM accounts
    GROUP BY client_id
) acc_counts_t
    ON clients.client_id = acc_counts_t.client_id;
