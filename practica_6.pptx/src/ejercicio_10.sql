-- Base de datos: world.db
SELECT c.name AS ciudad, p.name AS pais, c.population
FROM city AS c
INNER JOIN country AS p ON p.code = c.countrycode
WHERE c.population > 8000000
ORDER BY c.population DESC;
