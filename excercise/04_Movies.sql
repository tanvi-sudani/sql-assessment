USE SqlAssessmentDB;
GO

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

-- 1. Select all movie titles
SELECT Title FROM Movies;

-- 2. Select all unique movie ratings
SELECT DISTINCT Rating
FROM Movies;

-- 3. Select movies that have no rating
SELECT *
FROM Movies
WHERE Rating IS NULL;

-- 4. Show all theaters with their assigned movies (if any)
SELECT *
FROM MovieTheaters mt
LEFT JOIN Movies m 
    ON mt.MovieID = m.MovieID;

-- 5. Select movies that are not being shown in any theater
SELECT m.Title
FROM Movies m
LEFT JOIN MovieTheaters mt 
    ON m.MovieID = mt.MovieID
WHERE mt.MovieID IS NULL;

-- 6. Count how many theaters are showing each movie
SELECT 
    m.Title,
    COUNT(mt.TheaterID) AS TheaterCount
FROM Movies m
LEFT JOIN MovieTheaters mt
    ON m.MovieID = mt.MovieID
GROUP BY m.Title;