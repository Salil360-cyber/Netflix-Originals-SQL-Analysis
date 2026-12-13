-- 04_analysis_queries.sql : the 10 analyses asked in the project brief, in the same order. MySQL 8.0+
-- (Window functions in Q6 need MySQL 8. They do not work in MySQL 5.7.)
USE netflix_analysis;

-- Q1. What are the average IMDb scores for each genre of Netflix Originals?
-- JOIN brings the genre name next to each title; GROUP BY makes one row per genre; AVG works inside each group.
SELECT g.Genre,
       ROUND(AVG(n.IMDBScore), 2) AS avg_imdb_score
FROM Netflix_Originals n
JOIN Genre_Details g ON g.GenreID = n.GenreID
GROUP BY g.Genre
ORDER BY avg_imdb_score DESC, g.Genre;

-- Q2. Which genres have an average IMDb score higher than 7.5?
-- WHERE filters rows before grouping. HAVING filters groups after grouping, so it is the one to use on AVG().
SELECT g.Genre,
       ROUND(AVG(n.IMDBScore), 2) AS avg_imdb_score
FROM Netflix_Originals n
JOIN Genre_Details g ON g.GenreID = n.GenreID
GROUP BY g.Genre
HAVING AVG(n.IMDBScore) > 7.5
ORDER BY avg_imdb_score DESC;

-- Q3. List Netflix Original titles in descending order of their IMDb scores.
-- Second sort column (Title) decides the order between titles that have the same score, so the result is always the same.
SELECT Title, IMDBScore
FROM Netflix_Originals
ORDER BY IMDBScore DESC, Title;

-- Q4. Retrieve the top 10 longest Netflix Originals by runtime.
SELECT Title, Runtime AS runtime_minutes
FROM Netflix_Originals
ORDER BY Runtime DESC, Title
LIMIT 10;

-- Q5. Retrieve the titles of Netflix Originals along with their respective genres.
SELECT n.Title, g.Genre
FROM Netflix_Originals n
JOIN Genre_Details g ON g.GenreID = n.GenreID
ORDER BY g.Genre, n.Title;

-- Q6. Rank Netflix Originals based on their IMDb scores within each genre.
-- PARTITION BY restarts the ranking for every genre. RANK gives equal scores the same rank and then skips numbers
-- (1, 2, 2, 4). Use DENSE_RANK() instead if you do not want gaps (1, 2, 2, 3).
SELECT g.Genre,
       n.Title,
       n.IMDBScore,
       RANK() OVER (PARTITION BY g.Genre ORDER BY n.IMDBScore DESC) AS rank_in_genre
FROM Netflix_Originals n
JOIN Genre_Details g ON g.GenreID = n.GenreID
ORDER BY g.Genre, rank_in_genre, n.Title;

-- Q7. Which Netflix Originals have IMDb scores higher than the average IMDb score of all titles?
-- The subquery in brackets runs first and returns one number (the overall average), then the outer query compares with it.
SELECT Title, IMDBScore
FROM Netflix_Originals
WHERE IMDBScore > (SELECT AVG(IMDBScore) FROM Netflix_Originals)
ORDER BY IMDBScore DESC, Title;

-- Q8. How many Netflix Originals are there in each genre?
SELECT g.Genre,
       COUNT(*) AS total_titles
FROM Netflix_Originals n
JOIN Genre_Details g ON g.GenreID = n.GenreID
GROUP BY g.Genre
ORDER BY total_titles DESC, g.Genre;

-- Q9. Which genres have more than 5 Netflix Originals with an IMDb score higher than 8?
-- First WHERE keeps only titles scoring above 8, then GROUP BY counts them per genre, then HAVING keeps genres with more than 5.
SELECT g.Genre,
       COUNT(*) AS titles_above_8
FROM Netflix_Originals n
JOIN Genre_Details g ON g.GenreID = n.GenreID
WHERE n.IMDBScore > 8
GROUP BY g.Genre
HAVING COUNT(*) > 5
ORDER BY titles_above_8 DESC;

-- Q10. What are the top 3 genres with the highest average IMDb scores, and how many Netflix Originals do they have?
SELECT g.Genre,
       ROUND(AVG(n.IMDBScore), 2) AS avg_imdb_score,
       COUNT(*)                   AS total_titles
FROM Netflix_Originals n
JOIN Genre_Details g ON g.GenreID = n.GenreID
GROUP BY g.Genre
ORDER BY AVG(n.IMDBScore) DESC
LIMIT 3;
