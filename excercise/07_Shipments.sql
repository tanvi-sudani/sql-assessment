USE SqlAssessmentDB;
GO

-- 1. Select names of clients who received packages with weight = 1.5
SELECT c.Name
FROM Client c
JOIN Package p 
    ON c.AccountNumber = p.Recipient
WHERE p.Weight = 1.5;

-- 2. Calculate total weight of packages sent by 'Al Gore's Head'
SELECT SUM(p.Weight) AS TotalWeight
FROM Client c
JOIN Package p 
    ON c.AccountNumber = p.Sender
WHERE c.Name = 'Al Gore''s Head';