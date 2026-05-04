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

-- Most expensive per piece
SELECT p.Name, pr.Name, pv.Price
FROM Provides pv
JOIN Pieces p ON pv.PieceID = p.PieceID
JOIN Providers pr ON pv.ProviderID = pr.ProviderID
WHERE pv.Price = (
    SELECT MAX(Price)
    FROM Provides
    WHERE PieceID = pv.PieceID
);