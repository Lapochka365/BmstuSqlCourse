SELECT
    clients.full_name,
    cards.account_id,
    cards.expires_at
FROM cards
JOIN accounts
    ON cards.account_id = accounts.account_id
JOIN clients
    ON accounts.client_id = clients.client_id
WHERE cards.status = 'active';
