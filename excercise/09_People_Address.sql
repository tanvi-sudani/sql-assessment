USE SqlAssessmentDB;
GO

-- 1. Get latest address for each person
SELECT 
    p.id,
    p.name,
    a.address
FROM People p
LEFT JOIN (
    SELECT 
        id,
        address,
        ROW_NUMBER() OVER (
            PARTITION BY id 
            ORDER BY updatedate DESC
        ) AS rn
    FROM Address
) a 
    ON p.id = a.id 
    AND a.rn = 1;