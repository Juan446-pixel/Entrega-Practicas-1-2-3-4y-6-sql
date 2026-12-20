-- Base de datos: moviebig.db
WITH duraciones AS (
    SELECT CASE
               WHEN runtime < 90 THEN 'Corta'
               WHEN runtime <= 120 THEN 'Normal'
               ELSE 'Larga'
           END AS tipo
    FROM movies
    WHERE runtime > 0
)
SELECT tipo, COUNT(*) AS peliculas
FROM duraciones
GROUP BY tipo
ORDER BY peliculas DESC;
