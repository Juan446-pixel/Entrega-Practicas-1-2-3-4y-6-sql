-- Base de datos: moviebig.db
-- El enunciado deja el 7 sin clasificar. Lo incluimos en «buena».
SELECT CASE
           WHEN vote_average < 5 THEN 'mala'
           WHEN vote_average < 7 THEN 'regular'
           ELSE 'buena'
       END AS calificacion,
       COUNT(*) AS peliculas
FROM movies
WHERE vote_average IS NOT NULL
GROUP BY calificacion;
