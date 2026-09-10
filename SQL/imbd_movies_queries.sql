-- A) Get all data about movies
SELECT * FROM movies;

-- B) Get all data about directors
SELECT * FROM directors;

-- C) Check how many movies are present in IMDb
SELECT COUNT(*) AS total_movies
FROM movies;

-- D) Find James Cameron, Luc Besson and John Woo
SELECT *
FROM directors
WHERE name IN ('James Cameron', 'Luc Besson', 'John Woo');

-- E) Find all directors with name starting with S
SELECT *
FROM directors
WHERE name LIKE 'S%';

-- F) Count female directors
SELECT COUNT(*) AS female_directors
FROM directors
WHERE gender = 1;

-- G) Find the 10th female director
SELECT name
FROM directors
WHERE gender = 1
ORDER BY id
LIMIT 9, 1;

-- H) Find the 3 most popular movies
SELECT title, popularity
FROM movies
ORDER BY popularity DESC
LIMIT 3;

-- I) Find the 3 most bankable movies
SELECT title, revenue
FROM movies
ORDER BY revenue DESC
LIMIT 3;

-- J) Find the highest average vote since January 1, 2000
SELECT title, vote_average, release_date
FROM movies
WHERE release_date >= '2000-01-01'
ORDER BY vote_average DESC
LIMIT 1;

-- K) Find movie(s) directed by Brenda Chapman
SELECT m.title, d.name AS director
FROM movies m
JOIN directors d
    ON m.director_id = d.id
WHERE d.name = 'Brenda Chapman';

-- L) Find the director who made the most movies
SELECT d.name AS director, COUNT(m.id) AS movie_count
FROM directors d
JOIN movies m
    ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY movie_count DESC
LIMIT 1;

-- M) Find the most bankable director
SELECT d.name AS director, SUM(m.revenue) AS total_revenue
FROM directors d
JOIN movies m
    ON d.id = m.director_id
GROUP BY d.id, d.name
ORDER BY total_revenue DESC
LIMIT 1;