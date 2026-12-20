-- Base de datos: world.db
SELECT name, population
FROM country
WHERE population > (SELECT AVG(population) FROM country)
ORDER BY population DESC;
