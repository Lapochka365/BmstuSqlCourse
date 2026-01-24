SELECT
    full_name,
    account_type,
    currency,
    status
FROM clients
JOIN accounts
    ON clients.client_id = accounts.client_id;
