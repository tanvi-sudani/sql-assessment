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

-- Queries
SELECT * FROM Warehouses;
SELECT * FROM Boxes WHERE Value > 150;
SELECT DISTINCT Contents FROM Boxes;
SELECT AVG(Value) FROM Boxes;

SELECT WarehouseID, AVG(Value)
FROM Boxes
GROUP BY WarehouseID;

SELECT WarehouseID, COUNT(*) AS BoxCount
FROM Boxes
GROUP BY WarehouseID;

-- Join
SELECT b.BoxID, w.Location
FROM Boxes b
JOIN Warehouses w ON b.WarehouseID = w.WarehouseID;