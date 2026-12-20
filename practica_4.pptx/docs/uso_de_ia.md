# Uso de IA en la práctica 4

Pedí a la IA que leyera las diapositivas 27 a 29 y resolviera los tres ejercicios con SQLite. La IA revisó la tabla `movies`, escribió las consultas y las ejecutó sobre una copia de `moviebig.db`.

1. **Presupuesto máximo.** La consulta compara cada presupuesto con `MAX(budget)` para conservar posibles empates. Solo apareció *Pirates of the Caribbean: On Stranger Tides*, con un presupuesto de 380 millones.
2. **Calificaciones.** La diapositiva deja fuera la nota exacta de 7. Para incluir todas las películas con nota, la IA asignó «mala» a las inferiores a 5, «regular» a las que van de 5 a menos de 7 y «buena» a las de 7 o más. Los tres grupos suman las 4803 películas de la tabla (528, 3287 y 988, respectivamente).
3. **Media por idioma.** La IA usó una CTE para calcular la media de cada idioma y unió el resultado con las películas por `original_language`. Hay 2696 películas cuya nota supera la media de su idioma. La comparación usa la media sin redondear.
