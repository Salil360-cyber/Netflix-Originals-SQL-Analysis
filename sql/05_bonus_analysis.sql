-- 05_bonus_analysis.sql : extra questions that make the project stronger. MySQL 8.0+
USE netflix_analysis;

-- B1. Fairer version of Q10: top 3 genres by average score, but only genres with at least 10 titles.
-- (A genre with 2 titles can top an average list because of one or two good films.)
SELECT g.Genre,
       ROUND(AVG(n.IMDBScore), 2) AS avg_imdb_score,
       COUNT(*)                   AS total_titles
FROM Netflix_Originals n
JOIN Genre_Details g ON g.GenreID = n.GenreID
GROUP BY g.Genre
HAVING COUNT(*) >= 10
ORDER BY AVG(n.IMDBScore) DESC
LIMIT 3;

-- B2. One summary table per genre: titles, average score, best score, average runtime.
SELECT g.Genre,
       COUNT(*)                    AS total_titles,
       ROUND(AVG(n.IMDBScore), 2)  AS avg_imdb_score,
       MAX(n.IMDBScore)            AS best_score,
       ROUND(AVG(n.Runtime), 0)    AS avg_runtime_min
FROM Netflix_Originals n
JOIN Genre_Details g ON g.GenreID = n.GenreID
GROUP BY g.Genre
ORDER BY total_titles DESC;

-- B3. Best title in every genre (ROW_NUMBER picks exactly one per genre; Title breaks ties).
WITH ranked AS (
    SELECT g.Genre, n.Title, n.IMDBScore,
           ROW_NUMBER() OVER (PARTITION BY g.Genre ORDER BY n.IMDBScore DESC, n.Title) AS rn
    FROM Netflix_Originals n
    JOIN Genre_Details g ON g.GenreID = n.GenreID
)
SELECT Genre, Title AS best_title, IMDBScore
FROM ranked
WHERE rn = 1
ORDER BY IMDBScore DESC, Genre;

-- B4. Titles released per year and the change from the year before (LAG looks at the previous row).
-- Note: the data ends in October 2021, so 2021 is a part-year and the drop vs 2020 is not a real fall.
SELECT EXTRACT(YEAR FROM Premiere_Date) AS release_year,
       COUNT(*)            AS titles,
       COUNT(*) - LAG(COUNT(*)) OVER (ORDER BY EXTRACT(YEAR FROM Premiere_Date)) AS change_vs_previous_year
FROM Netflix_Originals
GROUP BY EXTRACT(YEAR FROM Premiere_Date)
ORDER BY release_year;

-- B5. Languages with at least 10 titles: how many titles and average score.
SELECT Language,
       COUNT(*)                   AS total_titles,
       ROUND(AVG(IMDBScore), 2)   AS avg_imdb_score
FROM Netflix_Originals
GROUP BY Language
HAVING COUNT(*) >= 10
ORDER BY total_titles DESC;

-- B6. Score bands with CASE, and the share of all titles in each band.
SELECT CASE WHEN IMDBScore < 5 THEN '1. Below 5'
            WHEN IMDBScore < 7 THEN '2. 5.0 to 6.9'
            WHEN IMDBScore < 8 THEN '3. 7.0 to 7.9'
            ELSE '4. 8.0 and above' END                                  AS score_band,
       COUNT(*)                                                           AS titles,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)                   AS pct_of_all_titles
FROM Netflix_Originals
GROUP BY score_band
ORDER BY score_band;

-- B7. Titles that are both above the overall average score AND longer than the average runtime of their own genre.
SELECT g.Genre, n.Title, n.IMDBScore, n.Runtime
FROM Netflix_Originals n
JOIN Genre_Details g ON g.GenreID = n.GenreID
WHERE n.IMDBScore > (SELECT AVG(IMDBScore) FROM Netflix_Originals)
  AND n.Runtime  > (SELECT AVG(n2.Runtime) FROM Netflix_Originals n2 WHERE n2.GenreID = n.GenreID)
ORDER BY n.IMDBScore DESC, n.Title
LIMIT 15;
