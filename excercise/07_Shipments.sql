SELECT c.Name
FROM Client c
JOIN Package p ON c.AccountNumber = p.Recipient
WHERE p.Weight = 1.5;

SELECT SUM(p.Weight)
FROM Client c
JOIN Package p ON c.AccountNumber = p.Sender
WHERE c.Name = 'Al Gore''s Head';