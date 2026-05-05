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

-- 1.1 Select the names of all the products in the store.
SELECT Name FROM Products;

-- 1.2 Select the names and the prices of all the products in the store.
SELECT Name, Price FROM Products;

-- 1.3 Select the name of the products with a price less than or equal to $200.
SELECT Name, Price 
FROM Products 
WHERE Price <= 200;

-- 1.4 Select all the products with a price between $60 and $120.
SELECT * FROM Products WHERE Price BETWEEN 60 AND 120;

-- 1.5 Select the name and price in cents 
-- (i.e., the price must be multiplied by 100).
SELECT Name, Price * 100 AS PriceInCents 
FROM Products;

-- 1.6 Compute the average price of all the products.
SELECT AVG(Price) FROM Products;

-- 1.7 Compute the average price of all products with manufacturer code equal to 2.
SELECT AVG(Price) AS AveragePrice
FROM Products
WHERE ManufacturerID = 2;

-- 1.8 Compute the number of products with a price larger than or equal to $180.
SELECT COUNT(*) AS ProductCount
FROM Products
WHERE Price >= 180;

-- 1.9 Select the name and price of all products with a price larger than or equal to $180, and sort first by price (in descending order), and then by name (in ascending order).
SELECT name,price 
FROM products 
WHERE price >= 180 
ORDER BY price DESC,name;

-- 1.10 Select all the data from the products, including all the data for each product's manufacturer.
SELECT 
    p.ProductID,
    p.Name AS Product_Name,
    p.Price,
    p.ManufacturerID,
    m.Name AS Manufacturer_Name
FROM Products p
JOIN Manufacturers m
ON p.ManufacturerID = m.ManufacturerID;

-- 1.11 Select the product name, price, and manufacturer name of all the products.
SELECT 
    p.Name AS Product_Name,
    p.Price,
    m.Name AS Manufacturer_Name
FROM Products p
INNER JOIN Manufacturers m
    ON p.ManufacturerID = m.ManufacturerID;

-- 1.12 Select the average price of each manufacturer's products, showing only the manufacturer's code.
SELECT 
    ManufacturerID,
    AVG(Price) AS AveragePrice
FROM Products
GROUP BY ManufacturerID

-- 1.13 Select the average price of each manufacturer's products, showing the manufacturer's name.
SELECT 
    m.Name AS Manufacturer_Name,
    AVG(p.Price) AS AveragePrice
FROM Products p
INNER JOIN Manufacturers m
    ON p.ManufacturerID = m.ManufacturerID
GROUP BY m.Name;

-- 1.13 It might be possible to given same name output. So, we should include Id as well. 
SELECT 
    m.ManufacturerID,
    m.Name AS Manufacturer_Name,
    AVG(p.Price) AS AveragePrice
FROM Products p
JOIN Manufacturers m
    ON p.ManufacturerID = m.ManufacturerID
GROUP BY m.ManufacturerID, m.Name;

-- 1.14 Select the names of manufacturer whose products have an average price larger than or equal to $150.
-- Select manufacturers whose average product price >= 150
SELECT 
    m.ManufacturerID, -- This Id is optional but we add due to avoid ambiguity if names will repeat. 
    m.Name AS Manufacturer_Name
FROM Products p
JOIN Manufacturers m
    ON p.ManufacturerID = m.ManufacturerID
GROUP BY m.ManufacturerID, m.Name
HAVING AVG(p.Price) >= 150;

-- 1.15 Select the name and price of the cheapest product.
-- Here, We can use subquery and Top 1 both but if we say in short where we should use it. 
-- Need one row? - TOP 1  
SELECT TOP 1 Name, Price
FROM Products
ORDER BY Price ASC;

-- Need all matching rows (including ties)? - subquery with MIN()/MAX()
SELECT Name, Price
FROM Products
WHERE Price = (SELECT MIN(Price) FROM Products);

-- 1.16 Select the name of each manufacturer along with the name and price of its most expensive product.
WITH RankedProducts AS (
    SELECT 
        m.Name AS Manufacturer_Name,
        p.Name AS Product_Name,
        p.Price,
        ROW_NUMBER() OVER (
            PARTITION BY p.ManufacturerID
            ORDER BY p.Price DESC
        ) AS rn
    FROM Products p
    JOIN Manufacturers m
        ON p.ManufacturerID = m.ManufacturerID
)
SELECT 
    Manufacturer_Name,
    Product_Name,
    Price
FROM RankedProducts
WHERE rn = 1;

-- 1.17 Add a new product: Loudspeakers, $70, manufacturer 2.
INSERT INTO Products (Name, Price, ManufacturerID)
VALUES ('Loudspeakers', 70, 2);

-- 1.18 Update the name of product 8 to "Laser Printer".
UPDATE Products
SET Name = 'Laser Printer'
WHERE ProductID = 8;

-- 1.19.1 Display a 10% discount to all products
SELECT 
    ProductID,
    Name,
    Price,
    Price * 0.90 AS DiscountedPrice
FROM Products;

-- 1.19.2 Apply a 10% discount to all products
UPDATE Products
SET Price = Price * 0.90;

-- 1.20 Apply a 10% discount to all products with a price larger than or equal to $120.
UPDATE Products
SET Price = Price * 0.90
WHERE Price >= 120;