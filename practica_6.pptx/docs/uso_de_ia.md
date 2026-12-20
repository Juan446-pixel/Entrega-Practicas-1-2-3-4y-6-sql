# Uso de IA en la práctica 6

Pedí a la IA que resolviera los 20 ejercicios de las páginas 1 a 5 del PDF. La IA revisó las tablas de `world.db`, `moviebig.db` y `crash.db` y anotó al principio de cada archivo SQL qué base debía seleccionar en SQLTools.

## Decisiones de las consultas

- En el ejercicio 7, la IA utilizó el operador de SQLite `||` para unir el título en mayúsculas con el año entre paréntesis. En el 8 extrajo el año desde el séptimo carácter porque las fechas de los accidentes siguen el formato `MM/DD/AAAA`.
- En el 11 interpretó una duración de cero como desconocida, siguiendo el criterio de la práctica 2. En el 12 restó `COUNT(flight_number)` de `COUNT(*)` para contar los accidentes sin número de vuelo.
- En el 15 redondeó la esperanza de vida media de África a 52,6 antes de comparar cada país con ella. En el 16 contó ciudades e idiomas por separado antes de unir los resultados. Así, las 250 ciudades de Brasil se cuentan una sola vez aunque figuren cinco idiomas.

## Corrección del ejercicio 20

La IA eliminó `title` porque una fila por idioma puede representar muchos títulos. Sustituyó `runtime = NULL` por `runtime > 0`, que descarta tanto los nulos como las duraciones no positivas. Trasladó el filtro de la media a `HAVING` porque `WHERE` se aplica antes de calcular los promedios. También añadió la condición que faltaba para exigir al menos 20 películas por idioma.

## Comprobación

La IA ejecutó las 20 consultas en SQLite sobre las copias de `data/`. En todos los ejercicios coincidieron el número de filas y la primera fila con los valores del PDF. Por ejemplo, el ejercicio 20 devolvió cinco idiomas y el primero fue `es`, con una media de 6,659375.
