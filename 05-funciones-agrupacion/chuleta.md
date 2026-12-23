# Chuleta del módulo 5: funciones, agregación y grupos

Agregados, grupos, filtros sobre grupos y fechas.

| Pieza | Qué hace | Ejemplo |
|---|---|---|
| `count(*)` | Número de filas del grupo | `SELECT count(*) FROM ventas;` |
| `count(DISTINCT columna)` | Valores distintos, sin repetir filas | `SELECT count(DISTINCT pedido_id) FROM ventas;` |
| `sum(columna)` | Suma del grupo | `SELECT round(sum(importe), 2) FROM ventas;` |
| `avg(columna)` | Media del grupo | `SELECT round(avg(precio), 2) FROM productos;` |
| `min(columna)`, `max(columna)` | Extremos del grupo | `SELECT min(precio), max(precio) FROM productos;` |
| `median(columna)` | Valor del centro (DuckDB) | `SELECT median(precio) FROM productos;` |
| `percentile_cont(0.5) WITHIN GROUP (ORDER BY columna)` | La mediana, forma estándar | `SELECT percentile_cont(0.5) WITHIN GROUP (ORDER BY precio) FROM productos;` |
| `quantile_cont(columna, 0.5)` | Lo mismo, forma de DuckDB | `SELECT quantile_cont(precio, 0.5) FROM productos;` |
| `round(x, 2)` | Redondea a dos decimales | `SELECT round(1.23456, 2);` |
| `GROUP BY columna` | Un grupo por valor distinto | `SELECT canal, count(*) FROM pedidos GROUP BY canal;` |
| `GROUP BY ALL` | Agrupa por todo lo que no se agregue (DuckDB) | `SELECT canal, count(*) FROM pedidos GROUP BY ALL;` |
| `HAVING condición` | Filtra grupos, después de agrupar | `SELECT canal, count(*) FROM pedidos GROUP BY canal HAVING count(*) > 100;` |
| `CASE WHEN c THEN x ELSE y END` | Clasifica fila a fila | `SELECT CASE WHEN descuento > 0 THEN 'con dto' ELSE 'sin dto' END FROM ventas LIMIT 3;` |
| `100.0 * parte / total` | Porcentaje con decimales | `SELECT round(100.0 * count(*) / (SELECT count(*) FROM ventas), 2) FROM ventas;` |
| `strftime(fecha, '%Y-%m')` | La fecha como texto "2025-01" | `SELECT strftime(fecha, '%Y-%m') AS mes FROM pedidos LIMIT 3;` |
| `date_trunc('month', fecha)` | La fecha al primer día del mes | `SELECT date_trunc('month', fecha) FROM pedidos LIMIT 3;` |
| `year(fecha)`, `month(fecha)`, `day(fecha)` | Partes de la fecha | `SELECT year(fecha), month(fecha) FROM pedidos LIMIT 3;` |
| `EXTRACT(YEAR FROM fecha)` | Lo mismo, forma estándar | `SELECT EXTRACT(YEAR FROM fecha) FROM pedidos LIMIT 3;` |
| `datediff('day', a, b)` | Días entre dos fechas (DuckDB) | `SELECT datediff('day', DATE '2025-01-01', DATE '2025-03-01');` |
| `concat(a, b)`, `upper(a)`, `lower(a)` | Texto | `SELECT upper(ciudad) FROM clientes LIMIT 3;` |
| `length(texto)`, `trim(texto)` | Largo y sin espacios de los bordes | `SELECT length(trim(ciudad)) FROM clientes LIMIT 3;` |

## El orden de una consulta con grupos

```sql
SELECT   canal, round(sum(importe), 2) AS importe   -- 5
FROM     ventas                                      -- 1
WHERE    fecha >= DATE '2025-01-01'                  -- 2
GROUP BY canal                                       -- 3
HAVING   sum(importe) > 1000                         -- 4
ORDER BY importe DESC;                               -- 6
```

`WHERE` filtra filas antes de agrupar; `HAVING` filtra grupos después de
agrupar. Una condición sobre un agregado (`sum(...) > 1000`) solo puede ir en
`HAVING`.
