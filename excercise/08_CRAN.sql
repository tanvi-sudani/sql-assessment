SELECT COUNT(*) FROM cran_logs;

SELECT COUNT(DISTINCT package) FROM cran_logs;

SELECT package, COUNT(*) 
FROM cran_logs
GROUP BY package
ORDER BY COUNT(*) DESC;

SELECT SUBSTRING(r_os,1,5) AS OS,
COUNT(*) AS DownloadCount,
CAST(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM cran_logs) AS DECIMAL(5,2)) AS Percentage
FROM cran_logs
GROUP BY SUBSTRING(r_os,1,5);