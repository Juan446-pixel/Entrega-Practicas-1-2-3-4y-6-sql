-- Base de datos: world.db
WITH medias AS (
    SELECT continent, ROUND(AVG(lifeexpectancy), 1) AS esperanza_media
    FROM country
    GROUP BY continent
)
SELECT p.name, p.continent, p.lifeexpectancy, m.esperanza_media
FROM country AS p
JOIN medias AS m ON m.continent = p.continent
WHERE p.continent = 'Africa' AND p.lifeexpectancy > m.esperanza_media
ORDER BY p.lifeexpectancy DESC;
