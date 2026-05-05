USE SqlAssessmentDB;
GO

-- Create Country table
CREATE TABLE Country (
    Id INT PRIMARY KEY IDENTITY(1,1),
    CountryName VARCHAR(100),
    CountryNameEng VARCHAR(100),
    CountryCode VARCHAR(3)
);

-- Insert data into Country
INSERT INTO Country (CountryName, CountryNameEng, CountryCode) VALUES 
('Deutschland', 'Germany', 'DEU'),
('Srbija','Serbia','SRB'),
('Hrvatska','Croatia','HRV'),
('United States of America','United States of America','USA'),
('Polska','Poland','POL'),
('Espana','Spain','ESP'),
('Rossiya','Russia','RUS'),
('Canada', 'Canada', 'CAN'),
('Europe', 'Europe', 'EUR'),
('Switzerland', 'Switzerland', 'CHE'),
('India', 'India', 'IND');

SELECT * FROM Country;

-- Create City table
CREATE TABLE City (
    Id INT PRIMARY KEY IDENTITY(1,1),
    CityName VARCHAR(50),
    Lat DECIMAL(8,6),
    [Long] FLOAT,
    CountryId INT,
    FOREIGN KEY (CountryId) REFERENCES Country(Id)
);

-- Insert data into City
INSERT INTO City (CityName, Lat, [Long], CountryId) VALUES
('Berlin',52.520008,13.404954,1),
('Belgrade',44.787197,20.457272,2),
('Zagreb',45.815399,15.966568,3),
('New York',40.730610,-73.935242,4),
('Los Angeles',34.052235,-118.243683,4),
('Warsaw',52.237049,21.017532,5);

SELECT * FROM City;

-- Create Customer table
CREATE TABLE Customer (
    Id INT PRIMARY KEY IDENTITY(1,1),
    CustomerName VARCHAR(20),
    CityId INT,
    CustomerAddress VARCHAR(100),
    NextCallDate DATE,
    TsInserted DATETIME,
    FOREIGN KEY (CityId) REFERENCES City(Id)
);

-- Insert data into Customer
INSERT INTO Customer (CustomerName, CityId, CustomerAddress, NextCallDate, TsInserted) VALUES 
('Jewelry store',4, 'Long Street 120','2020-01-21','2020-01-09 14:01:20.000'),
('Bakery', 1, 'Kurfurstendamm 25', '2020-02-21','2020-01-09 17:52:15.000'),
('Cafe',1,'Tauentzienstrabe 44', '2020-01-21','2020-01-10 08:02:49.000'),
('Restaurant',3,'Ulica lipa 15','2020-01-21','2020-01-10 09:20:21.000');

SELECT * FROM Customer;

-- 1. List all Countries and customers related to these countries.
-- For each country displaying its name in English, the name of the city customer is located in as well as the name of the customer.
-- Return even countries without related cities and customers.

SELECT 
    Country.CountryNameEng,
    City.CityName,
    Customer.CustomerName
FROM Country
LEFT JOIN City
    ON City.CountryId = Country.Id
LEFT JOIN Customer
    ON Customer.CityId = City.Id;

-- 2. Return the list of all countries that have pairs (exclude countries which are not referenced by any city).
-- For such pairs return all customers.
-- Return even pairs of not having a single customer.

SELECT 
    Country.CountryNameEng,
    City.CityName,
    Customer.CustomerName
FROM Country
INNER JOIN City
    ON City.CountryId = Country.Id
LEFT JOIN Customer
    ON Customer.CityId = City.Id;