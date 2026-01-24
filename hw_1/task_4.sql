SELECT clients.*
FROM clients
JOIN (
    SELECT client_id, COUNT(*) acc_count
    FROM accounts
    WHERE status = 'active'
    GROUP BY client_id
) acc_counts_t
    ON clients.client_id = acc_counts_t.client_id
        AND acc_counts_t.acc_count > 2;
