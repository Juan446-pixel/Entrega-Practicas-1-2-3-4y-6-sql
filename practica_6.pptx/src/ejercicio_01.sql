-- Base de datos: world.db
SELECT name, population
FROM country
WHERE continent = 'Europe'
ORDER BY population DESC;
