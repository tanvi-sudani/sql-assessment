USE SqlAssessmentDB;
GO

DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Manufacturers;

CREATE TABLE Manufacturers (
    ManufacturerID INT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    ManufacturerID INT NOT NULL,
    FOREIGN KEY (ManufacturerID) REFERENCES Manufacturers(ManufacturerID)
);

INSERT INTO Manufacturers VALUES
(1,'Sony'),
(2,'Creative Labs'),
(3,'Hewlett-Packard'),
(4,'Iomega'),
(5,'Fujitsu'),
(6,'Winchester');

INSERT INTO Products VALUES
(1,'Hard drive',240,5),
(2,'Memory',120,6),
(3,'ZIP drive',150,4),
(4,'Floppy disk',5,6),
(5,'Monitor',240,1),
(6,'DVD drive',180,2),
(7,'CD drive',90,2),
(8,'Printer',270,3),
(9,'Toner cartridge',66,3),
(10,'DVD burner',180,2);

-- Queries
SELECT Name FROM Products;
SELECT Name, Price FROM Products;
SELECT Name, Price FROM Products WHERE Price <= 200;
SELECT * FROM Products WHERE Price BETWEEN 60 AND 120;
SELECT Name, Price * 100 AS PriceInCents FROM Products;
SELECT AVG(Price) FROM Products;
SELECT COUNT(*) FROM Products WHERE Price >= 180;

SELECT Name, Price 
FROM Products 
WHERE Price >= 180 
ORDER BY Price DESC, Name;

SELECT p.*, m.Name AS ManufacturerName
FROM Products p
JOIN Manufacturers m ON p.ManufacturerID = m.ManufacturerID;

SELECT TOP 1 Name, Price FROM Products ORDER BY Price ASC;