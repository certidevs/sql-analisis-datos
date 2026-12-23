# Chuleta del módulo 8: sintaxis avanzada

Vistas, CTE, funciones ventana y limpieza de datos.

| Pieza | Qué hace | Ejemplo |
|---|---|---|
| `CREATE VIEW v AS SELECT ...` | Guarda una consulta con nombre | `CREATE VIEW pedidos_web AS SELECT pedido_id, canal FROM pedidos WHERE canal = 'Web';` |
| `CREATE OR REPLACE VIEW v AS ...` | Cambia la definición sin borrarla | `CREATE OR REPLACE VIEW pedidos_web AS SELECT pedido_id FROM pedidos;` |
| `DROP VIEW v` | Borra la vista | `DROP VIEW pedidos_web;` |
| `CREATE TABLE t AS SELECT ...` | Guarda el resultado como tabla: es una foto | `CREATE TABLE pedidos_2025 AS SELECT * FROM pedidos WHERE year(fecha) = 2025;` |
| `WITH paso AS (SELECT ...) SELECT ...` | Nombrar pasos y leerlos en orden | `WITH entregados AS (SELECT * FROM pedidos WHERE estado = 'Entregado') SELECT count(*) FROM entregados;` |
| `MATERIALIZED` | Fuerza a calcular la CTE una vez (DuckDB) | `WITH paso AS MATERIALIZED (SELECT cliente_id FROM pedidos) SELECT count(*) FROM paso;` |
| `row_number() OVER (ORDER BY x)` | Numera las filas, sin empates | `SELECT row_number() OVER (ORDER BY precio DESC) AS n, producto FROM productos LIMIT 3;` |
| `rank()`, `dense_rank()` | Puesto con saltos, y sin saltos | `SELECT rank() OVER (ORDER BY precio DESC) AS n FROM productos LIMIT 3;` |
| `PARTITION BY c` | Reinicia el cálculo en cada grupo | `SELECT row_number() OVER (PARTITION BY categoria ORDER BY precio DESC) FROM productos LIMIT 3;` |
| `lag(col)`, `lead(col)` | El valor de la fila anterior o siguiente | `SELECT lag(precio) OVER (ORDER BY producto_id) FROM productos LIMIT 3;` |
| `sum(x) OVER (ORDER BY f)` | Acumulado | `SELECT sum(importe) OVER (ORDER BY mes) FROM (SELECT year(fecha) * 100 + month(fecha) AS mes, sum(importe) AS importe FROM ventas GROUP BY 1);` |
| `QUALIFY condicion` | Filtra el resultado de una ventana (DuckDB) | `SELECT producto FROM productos QUALIFY row_number() OVER (ORDER BY precio DESC) <= 3;` |
| `TRY_CAST(x AS tipo)` | Convierte y devuelve `NULL` si no puede | `SELECT TRY_CAST('12abc' AS INTEGER);` |
| `read_csv('f.csv', all_varchar=true)` | Lee un CSV sin adivinar tipos | `SELECT count(*) FROM read_csv('datos/exportacion_pedidos.csv', all_varchar=true);` |
| `strip_accents(texto)` | Quita las tildes (DuckDB) | `SELECT strip_accents('Órale');` |
| `EXPLAIN SELECT ...` | El plan que va a usar el motor | `EXPLAIN SELECT count(*) FROM pedidos;` |

## Ventana o GROUP BY

`GROUP BY` junta filas en una y devuelve una fila por grupo. Una ventana
devuelve una fila por fila, con un valor calculado mirando las demás. Si el
resultado tiene las mismas filas que la tabla, es una ventana; si tiene una
fila por categoría, es un grupo.

## Orden de una consulta con ventana

1. `FROM` y `JOIN`.
2. `WHERE`, sobre las filas de antes de la ventana.
3. Las funciones del `OVER`.
4. `QUALIFY`, que sí puede mirar el resultado de la ventana.
5. `ORDER BY` y `LIMIT`.
