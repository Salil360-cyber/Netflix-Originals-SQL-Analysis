-- 03_data_checks.sql : run after loading. Every row of the result should say PASS.
-- "found" = number of problem rows (or the row count for checks 1 and 2).
USE netflix_analysis;

SELECT 1 AS n, 'Netflix_Originals has 584 rows' AS check_name,
       CASE WHEN COUNT(*) = 584 THEN 'PASS' ELSE 'FAIL' END AS result, COUNT(*) AS found
FROM Netflix_Originals
UNION ALL
SELECT 2, 'Genre_Details has 19 rows',
       CASE WHEN COUNT(*) = 19 THEN 'PASS' ELSE 'FAIL' END, COUNT(*)
FROM Genre_Details
UNION ALL
SELECT 3, 'Every title has a matching genre (no orphan GenreID)',
       CASE WHEN COUNT(*) = 0 THEN 'PASS' ELSE 'FAIL' END, COUNT(*)
FROM Netflix_Originals n LEFT JOIN Genre_Details g ON g.GenreID = n.GenreID
WHERE g.GenreID IS NULL
UNION ALL
SELECT 4, 'Every genre has at least one title',
       CASE WHEN COUNT(*) = 0 THEN 'PASS' ELSE 'FAIL' END, COUNT(*)
FROM Genre_Details g LEFT JOIN Netflix_Originals n ON n.GenreID = g.GenreID
WHERE n.TitleID IS NULL
UNION ALL
SELECT 5, 'No duplicate titles',
       CASE WHEN COUNT(*) = COUNT(DISTINCT Title) THEN 'PASS' ELSE 'FAIL' END, COUNT(*) - COUNT(DISTINCT Title)
FROM Netflix_Originals
UNION ALL
SELECT 6, 'No title with leading or trailing space',
       CASE WHEN SUM(CASE WHEN Title <> TRIM(Title) THEN 1 ELSE 0 END) = 0 THEN 'PASS' ELSE 'FAIL' END,
       SUM(CASE WHEN Title <> TRIM(Title) THEN 1 ELSE 0 END)
FROM Netflix_Originals
UNION ALL
SELECT 7, 'IMDb scores are between 0 and 10',
       CASE WHEN SUM(CASE WHEN IMDBScore < 0 OR IMDBScore > 10 THEN 1 ELSE 0 END) = 0 THEN 'PASS' ELSE 'FAIL' END,
       SUM(CASE WHEN IMDBScore < 0 OR IMDBScore > 10 THEN 1 ELSE 0 END)
FROM Netflix_Originals
UNION ALL
SELECT 8, 'All premiere dates fall between 2014 and 2021 (a day/month mix-up often pushes dates outside)',
       CASE WHEN SUM(CASE WHEN Premiere_Date < '2014-01-01' OR Premiere_Date > '2021-12-31' THEN 1 ELSE 0 END) = 0 THEN 'PASS' ELSE 'FAIL' END,
       SUM(CASE WHEN Premiere_Date < '2014-01-01' OR Premiere_Date > '2021-12-31' THEN 1 ELSE 0 END)
FROM Netflix_Originals
UNION ALL
SELECT 9, 'Known release: Drive premiered on 2019-11-01 (day/month swap was fixed)',
       CASE WHEN COUNT(*) = 1 THEN 'PASS' ELSE 'FAIL' END, COUNT(*)
FROM Netflix_Originals WHERE Title = 'Drive' AND Premiere_Date = '2019-11-01'
UNION ALL
SELECT 10, 'Titles "22 July", "15 August" and "1922" exist as text (Excel had changed them)',
       CASE WHEN COUNT(*) = 3 THEN 'PASS' ELSE 'FAIL' END, COUNT(*)
FROM Netflix_Originals WHERE Title IN ('22 July', '15 August', '1922');
