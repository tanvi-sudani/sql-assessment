USE SqlAssessmentDB;
GO

-- 1. Select scientist name, project name, and hours assigned.
-- Show all assignments between scientists and projects ordered by project name and scientist name.

SELECT 
    s.Name AS scientist_name,
    p.Name AS project_name,
    p.Hours AS assigned_hours
FROM Scientists s
JOIN AssignedTo a 
    ON s.SSN = a.Scientist
JOIN Projects p 
    ON a.Project = p.Code
ORDER BY 
    p.Name, 
    s.Name;

-- 2. Select the names of projects that have no assigned scientists.
SELECT Name
FROM Projects
WHERE Code NOT IN (SELECT Project FROM AssignedTo);

-- [Trick] If you want to memorize In, Not In or Not Exists meaning in query you can memorize with like.,
-- IN - "exists in list"
-- NOT IN - "not in list"
-- NOT EXISTS - "no matching row found"

-- 2.1 Select names of projects that have at least one assigned scientist.
SELECT Name
FROM Projects
WHERE Code IN (
    SELECT Project
    FROM AssignedTo
);

-- 2.2 Select names of projects that have no assigned scientists. (Using Not Exists)
SELECT p.Name
FROM Projects p
WHERE NOT EXISTS (
    SELECT 1
    FROM AssignedTo a
    WHERE a.Project = p.Code
);
