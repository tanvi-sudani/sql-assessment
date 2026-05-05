USE SqlAssessmentDB;
GO

DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    Name VARCHAR(255),
    Budget DECIMAL(10,2)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(255),
    LastName VARCHAR(255),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- Queries
SELECT DISTINCT LastName FROM Employees;

SELECT * FROM Employees WHERE LastName IN ('Smith','Doe');

SELECT DepartmentID, COUNT(*) 
FROM Employees 
GROUP BY DepartmentID;

SELECT e.FirstName, e.LastName, d.Name, d.Budget
FROM Employees e
JOIN Departments d ON e.DepartmentID = d.DepartmentID;

-- Latest department budget > avg
SELECT *
FROM Departments
WHERE Budget > (SELECT AVG(Budget) FROM Departments);