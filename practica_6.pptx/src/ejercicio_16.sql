-- Base de datos: world.db
-- Contar por separado evita multiplicar cada ciudad por cada idioma.
WITH ciudades AS (
    SELECT countrycode, COUNT(*) AS num_ciudades
    FROM city
    GROUP BY countrycode
), idiomas AS (
    SELECT countrycode, COUNT(*) AS num_idiomas
    FROM countrylanguage
    GROUP BY countrycode
)
SELECT p.name, c.num_ciudades, i.num_idiomas
FROM country AS p
JOIN ciudades AS c ON c.countrycode = p.code
JOIN idiomas AS i ON i.countrycode = p.code
WHERE p.continent = 'South America'
ORDER BY c.num_ciudades DESC;
