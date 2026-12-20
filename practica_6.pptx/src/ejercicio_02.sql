-- Base de datos: world.db
SELECT DISTINCT region
FROM country
WHERE continent = 'Africa'
ORDER BY region;
