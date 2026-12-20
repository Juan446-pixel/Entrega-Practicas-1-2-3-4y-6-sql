# Prácticas 1, 2, 3, 4 y 6 de SQL con SQLite

Los 44 ejercicios cubren la creación de tablas, la inserción de registros y las consultas sobre animales, películas, países y accidentes aéreos. Cada práctica incluye los scripts numerados en `src/`, las bases SQLite en `data/` y una explicación de las decisiones y del uso de IA en `docs/uso_de_ia.md`.

| Práctica | Base de datos | Contenido |
| --- | --- | --- |
| [1 · ParaiZoo](practica_1.pptx/) | `parazoo.db` | 5 scripts que crean la tabla `ParaiZooHuesped` e insertan cinco animales, con restricciones de datos y fechas de nacimiento opcionales. |
| [2 · Catálogo de películas](practica_2.pptx/) | `moviebig.db` | 10 consultas sobre `movies` que filtran por título, sinopsis, estado, fecha, duración, presupuesto, ingresos y valoraciones. |
| [3 · Producción cinematográfica](practica_3.pptx/) | `moviebig.db` | 6 consultas sobre `movies` que filtran por país, ordenan los resultados y eligen un título alternativo cuando falta el original. |
| [4 · Presupuestos y votaciones](practica_4.pptx/src/) | `moviebig.db` | 3 consultas sobre el presupuesto máximo, las calificaciones y las películas que superan la media de su idioma. |
| [6 · Repaso de SQL](practica_6.pptx/src/) | `world.db`, `moviebig.db`, `crash.db` | 20 ejercicios de filtros, agrupaciones, uniones, subconsultas, CTE y corrección de errores. |

## Cómo ejecutar los ejercicios

1. Abre en un cliente SQLite la base de `data/` **dentro de la carpeta de la práctica**. Las bases de las prácticas 2 y 3 comparten el nombre `moviebig.db`. Si usas SQLTools en VS Code, selecciona la conexión correspondiente y ajusta las rutas absolutas de [`.vscode/settings.json`](.vscode/settings.json) si el repositorio está en otra ubicación.
2. En la práctica 1, ejecuta los scripts del `01` al `05` en orden. Los scripts del `02` al `05` insertan filas cada vez que se ejecutan. Usa una copia de la base si quieres conservar los datos originales.
3. En las prácticas 2, 3, 4 y 6 puedes ejecutar cada consulta por separado. La primera línea de cada archivo de las prácticas 4 y 6 indica qué base abrir. Este ejemplo usa PowerShell y `sqlite3` desde la raíz del repositorio.

   ```powershell
   Get-Content -Raw .\practica_2.pptx\src\ejercicio_01.sql | sqlite3 .\practica_2.pptx\data\moviebig.db
   ```

El ejercicio 03 de la práctica 3 devuelve cero filas porque `release_date` contiene fechas sin hora y el filtro requiere una hora de estreno.

## Conexiones para la práctica 6

| Conexión en SQLTools | Ejercicios |
| --- | --- |
| `world` | 01, 02, 06, 09, 10, 13, 14, 15, 16 |
| `moviebig` | 03, 04, 07, 11, 19, 20 |
| `crash` | 05, 08, 12, 17, 18 |

Las notas de la [práctica 4](practica_4.pptx/docs/uso_de_ia.md) explican cómo se clasificó la nota 7. Las de la [práctica 6](practica_6.pptx/docs/uso_de_ia.md) recogen las comprobaciones y la corrección del ejercicio 20.
