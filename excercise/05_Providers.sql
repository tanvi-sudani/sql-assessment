USE SqlAssessmentDB;
GO

DROP TABLE IF EXISTS Provides;
DROP TABLE IF EXISTS Providers;
DROP TABLE IF EXISTS Pieces;

CREATE TABLE Pieces (
    PieceID INT PRIMARY KEY,
    Name VARCHAR(100)
);

CREATE TABLE Providers (
    ProviderID VARCHAR(50) PRIMARY KEY,
    Name VARCHAR(100)
);

CREATE TABLE Provides (
    PieceID INT,
    ProviderID VARCHAR(50),
    Price INT,
    PRIMARY KEY (PieceID, ProviderID),
    FOREIGN KEY (PieceID) REFERENCES Pieces(PieceID),
    FOREIGN KEY (ProviderID) REFERENCES Providers(ProviderID)
);

-- Task 1: Display piece name, provider name, and price with the most expensive provider for each piece.
SELECT 
    p.Name AS PieceName,
    pr.Name AS ProviderName,
    pv.Price
FROM Provides pv
JOIN Pieces p 
    ON pv.PieceID = p.PieceID
JOIN Providers pr 
    ON pv.ProviderID = pr.ProviderID
WHERE pv.Price = (
    SELECT MAX(Price)
    FROM Provides
    WHERE PieceID = pv.PieceID
);

-- Task 2: Display all providers who supply at least one piece.
SELECT DISTINCT pr.Name
FROM Providers pr
JOIN Provides pv
    ON pr.ProviderID = pv.ProviderID;

-- Task 3: List out name of providers who do not supply any piece.
SELECT pr.Name
FROM Providers pr
WHERE NOT EXISTS (
    SELECT 1
    FROM Provides pv
    WHERE pv.ProviderID = pr.ProviderID
);

-- Task 4: Count how many providers supply each piece.
SELECT 
    p.Name AS PieceName,
    COUNT(pv.ProviderID) AS ProviderCount
FROM Pieces p
LEFT JOIN Provides pv
    ON p.PieceID = pv.PieceID
GROUP BY p.Name;