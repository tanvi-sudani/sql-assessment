SELECT s.Name, p.Name, p.Hours
FROM Scientists s
JOIN AssignedTo a ON s.SSN = a.Scientist
JOIN Projects p ON a.Project = p.Code
ORDER BY p.Name, s.Name;

SELECT Name
FROM Projects
WHERE Code NOT IN (SELECT Project FROM AssignedTo);