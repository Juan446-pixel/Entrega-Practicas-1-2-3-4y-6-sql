-- Base de datos: moviebig.db
WITH medias AS (
    SELECT original_language, AVG(vote_average) AS promedio_idioma
    FROM movies
    GROUP BY original_language
)
SELECT m.title, m.original_language, m.vote_average, p.promedio_idioma
FROM movies AS m
JOIN medias AS p ON p.original_language = m.original_language
WHERE m.vote_average > p.promedio_idioma
ORDER BY m.vote_average DESC;
