SELECT *
FROM accounts
WHERE currency = 'EUR'
    AND opened_at > '2024-01-01'
    AND status = 'active'
ORDER BY opened_at;
