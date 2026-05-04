DROP TABLE IF EXISTS MovieTheaters;
DROP TABLE IF EXISTS Movies;

CREATE TABLE Movies (
    MovieID INT PRIMARY KEY,
    Title VARCHAR(255),
    Rating VARCHAR(10)
);

CREATE TABLE MovieTheaters (
    TheaterID INT PRIMARY KEY,
    Name VARCHAR(255),
    MovieID INT NULL,
    FOREIGN KEY (MovieID) REFERENCES Movies(MovieID)
);

-- Queries
SELECT Title FROM Movies;
SELECT DISTINCT Rating FROM Movies;
SELECT * FROM Movies WHERE Rating IS NULL;

SELECT *
FROM MovieTheaters mt
LEFT JOIN Movies m ON mt.MovieID = m.MovieID;

SELECT m.Title
FROM Movies m
LEFT JOIN MovieTheaters mt ON m.MovieID = mt.MovieID
WHERE mt.MovieID IS NULL;