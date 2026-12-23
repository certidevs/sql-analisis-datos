# Chuleta del módulo 13: PostgreSQL moderno

Lo que cambia respecto al SQL que ya sabes. Las órdenes son de PostgreSQL: se
prueban con el contenedor del `compose.yaml`.

| Pieza | Qué hace | Ejemplo |
|---|---|---|
| `MERGE INTO t USING f ON cond` | Actualiza e inserta en una sola orden | `CREATE TABLE precios_destino (sku TEXT PRIMARY KEY, precio NUMERIC(10,2)); CREATE TABLE precios_staging (sku TEXT PRIMARY KEY, precio NUMERIC(10,2)); MERGE INTO precios_destino AS d USING precios_staging AS f ON d.sku = f.sku WHEN MATCHED THEN UPDATE SET precio = f.precio WHEN NOT MATCHED THEN INSERT (sku, precio) VALUES (f.sku, f.precio);` |
| `GENERATED ALWAYS AS (exp) STORED` | Columna calculada por la base | `CREATE TABLE lineas_demo (cantidad INT, precio NUMERIC(10,2), importe NUMERIC(12,2) GENERATED ALWAYS AS (cantidad * precio) STORED);` |
| `WITH RECURSIVE` | Pasos que se repiten hasta acabar | `WITH RECURSIVE cuenta (n) AS (SELECT 1 UNION ALL SELECT n + 1 FROM cuenta WHERE n < 5) SELECT count(*) FROM cuenta;` |
| `unnest(array) WITH ORDINALITY` | Convierte un array en filas, con su posición | `SELECT valor, orden FROM unnest(ARRAY['a', 'b']) WITH ORDINALITY AS t(valor, orden);` |
| `jsonb` | JSON con índice y sin espacios sobrantes | `SELECT '{"a": 1}'::jsonb -> 'a';` |
| `jsonb_path_query(datos, ruta)` | Recorre el JSON con SQL/JSON path | `SELECT jsonb_path_query('[{"n": 1}, {"n": 2}]'::jsonb, '$[*].n');` |
| `@>`, `<@`, `?` | Contiene, contenido por, tiene la clave | `SELECT '{"a": 1}'::jsonb @> '{"a": 1}'::jsonb;` |
| `TSTZRANGE` | Un intervalo con zona horaria | `SELECT tstzrange('2026-04-15 10:00+00', '2026-04-15 11:00+00');` |
| `EXCLUDE USING gist` | Impide que dos filas se solapen | `CREATE EXTENSION IF NOT EXISTS btree_gist; CREATE TABLE salas_demo (sala INT, periodo TSTZRANGE, EXCLUDE USING gist (sala WITH =, periodo WITH &&));` |
| `array_append(array, valor)` | Añade un valor al final del array | `SELECT array_append(ARRAY['a'], 'b');` |
| `array_cat(a, b)` | Une dos arrays | `SELECT array_cat(ARRAY['a'], ARRAY['b']);` |
| `ntile(n) OVER (...)` | Reparte las filas en n grupos | `SELECT ntile(2) OVER (ORDER BY precio) FROM (VALUES (1), (2), (3)) AS t(precio);` |
| `percent_rank()`, `cume_dist()` | Posición relativa entre 0 y 1 | `SELECT percent_rank() OVER (ORDER BY precio) FROM (VALUES (1), (2), (3)) AS t(precio);` |

## MERGE, en tres pasos

1. `USING`: la tabla de dónde salen los cambios.
2. `ON`: cómo emparejar cada fila con su pareja.
3. `WHEN MATCHED` y `WHEN NOT MATCHED`: qué hacer en cada caso.

Antes de ejecutarlo, cuenta cuántas filas cumplirían el `ON` y cuántas no:
esa es la diferencia entre actualizar y duplicar.
