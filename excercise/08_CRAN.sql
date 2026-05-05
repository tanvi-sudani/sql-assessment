USE SqlAssessmentDB;
GO

-- 1. Count total number of CRAN log entries
SELECT COUNT(*) AS TotalLogs
FROM cran_logs;

-- 2. Count number of unique packages downloaded
SELECT COUNT(DISTINCT package) AS UniquePackages
FROM cran_logs;

-- 3. Count downloads per package and showing most downloaded first
SELECT 
    package,
    COUNT(*) AS DownloadCount
FROM cran_logs
GROUP BY package
ORDER BY COUNT(*) DESC;

-- 4. Download statistics by OS including only first 5 characters
SELECT 
    SUBSTRING(r_os, 1, 5) AS OS,
    COUNT(*) AS DownloadCount,
    CAST(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM cran_logs)
        AS DECIMAL(5,2)
    ) AS Percentage
FROM cran_logs
GROUP BY SUBSTRING(r_os, 1, 5);