USE SqlAssessmentDB;
GO

DROP TABLE IF EXISTS Boxes;
DROP TABLE IF EXISTS Warehouses;

CREATE TABLE Warehouses (
    WarehouseID INT PRIMARY KEY,
    Location VARCHAR(255),
    Capacity INT
);

CREATE TABLE Boxes (
    BoxID CHAR(4) PRIMARY KEY,
    Contents VARCHAR(255),
    Value FLOAT,
    WarehouseID INT,
    FOREIGN KEY (WarehouseID) REFERENCES Warehouses(WarehouseID)
);

-- 1. Display all warehouses
SELECT * FROM Warehouses;

-- 2. List out all boxes with value greater than 150
SELECT * FROM Boxes WHERE Value > 150;

-- 3. Select distinct box contents
SELECT DISTINCT Contents FROM Boxes;

-- 4. Calculate average value of all boxes
SELECT AVG(Value) FROM Boxes;

-- 5. Calculate average value of boxes per warehouse
SELECT 
    WarehouseID,
    AVG(Value) AS AverageValue
FROM Boxes
GROUP BY WarehouseID;

-- 6. Count number of boxes in each warehouse
SELECT 
    WarehouseID,
    COUNT(*) AS BoxCount
FROM Boxes
GROUP BY WarehouseID;

-- 7. Show box ID and warehouse location
SELECT 
    b.BoxID,
    w.Location
FROM Boxes b
JOIN Warehouses w 
    ON b.WarehouseID = w.WarehouseID;
SELECT b.BoxID, w.Location
FROM Boxes b
JOIN Warehouses w ON b.WarehouseID = w.WarehouseID;

-- 8. Select the most expensive box per warehouse
SELECT *
FROM Boxes b
WHERE Value = (
    SELECT MAX(Value)
    FROM Boxes
    WHERE WarehouseID = b.WarehouseID
);

-- 9. Calculate total value of boxes per warehouse
SELECT 
    WarehouseID,
    SUM(Value) AS TotalValue
FROM Boxes
GROUP BY WarehouseID;