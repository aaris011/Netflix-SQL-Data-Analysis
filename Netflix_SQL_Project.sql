-- ==========================================================
-- NETFLIX DATA ANALYSIS USING SQL
-- Author : Md Aaris
-- Database : netflix_db
-- Table : netflix_titles
-- ==========================================================

USE netflix_db;

-- 1. Total Number of Records
SELECT COUNT(*) AS Total_Records
FROM netflix_titles;

-- 2. Movies vs TV Shows
SELECT type, COUNT(*) AS Total
FROM netflix_titles
GROUP BY type;

-- 3. Top 10 Countries by Content
SELECT country, COUNT(*) AS total_content
FROM netflix_titles
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_content DESC
LIMIT 10;

-- 4. Top 10 Directors
SELECT director, COUNT(*) AS Total
FROM netflix_titles
WHERE director IS NOT NULL
GROUP BY director
ORDER BY Total DESC
LIMIT 10;

-- 5. Rating Distribution
SELECT rating, COUNT(*) AS Total
FROM netflix_titles
GROUP BY rating
ORDER BY Total DESC;

-- 6. Content Released Per Year
SELECT release_year, COUNT(*) AS Total
FROM netflix_titles
GROUP BY release_year
ORDER BY release_year DESC;

-- 7. Movies vs TV Shows Percentage
SELECT
type,
ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM netflix_titles),2) AS Percentage
FROM netflix_titles
GROUP BY type;

-- 8. Country Ranking using Window Function
SELECT
country,
COUNT(*) AS total_content,
RANK() OVER(ORDER BY COUNT(*) DESC) AS Ranking
FROM netflix_titles
WHERE country IS NOT NULL
GROUP BY country;

-- 9. Average Release Year
SELECT AVG(release_year) AS Average_Release_Year
FROM netflix_titles;

-- 10. Content Added by Month
SELECT
MONTHNAME(STR_TO_DATE(date_added,'%M %d, %Y')) AS Month_Name,
COUNT(*) AS Total_Content
FROM netflix_titles
WHERE date_added IS NOT NULL
GROUP BY Month_Name;

-- 11. Movies Released After 2015
SELECT COUNT(*) AS Movies_After_2015
FROM netflix_titles
WHERE type='Movie'
AND release_year > 2015;

-- 12. First 10 Titles Alphabetically
SELECT title
FROM netflix_titles
ORDER BY title
LIMIT 10;

-- 13. Number of Unique Ratings
SELECT COUNT(DISTINCT rating) AS Unique_Ratings
FROM netflix_titles;

-- 14. Average Movie Duration
SELECT AVG(CAST(REPLACE(duration,' min','') AS UNSIGNED)) AS Avg_Duration
FROM netflix_titles
WHERE type='Movie';

-- 15. Top 10 Latest Releases
SELECT title, release_year
FROM netflix_titles
ORDER BY release_year DESC
LIMIT 10;

-- 16. Movies and TV Shows by Rating
SELECT type, rating, COUNT(*) AS Total
FROM netflix_titles
GROUP BY type, rating
ORDER BY Total DESC;

-- 17. Longest Movie
SELECT title, duration
FROM netflix_titles
WHERE type='Movie'
ORDER BY CAST(REPLACE(duration,' min','') AS UNSIGNED) DESC
LIMIT 1;

-- 18. Top Genres
SELECT listed_in, COUNT(*) AS Total
FROM netflix_titles
GROUP BY listed_in
ORDER BY Total DESC
LIMIT 10;

-- 19. Content Count by Decade
SELECT
FLOOR(release_year/10)*10 AS Decade,
COUNT(*) AS Total_Content
FROM netflix_titles
GROUP BY Decade
ORDER BY Decade;

-- 20. Top 10 Oldest Titles
SELECT title, release_year
FROM netflix_titles
ORDER BY release_year ASC
LIMIT 10;

-- ==========================================================
-- END OF PROJECT
-- ==========================================================