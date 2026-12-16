# Chuleta del módulo 3: agrupar y resumir

Agregados, grupos, filtros sobre grupos y fechas.

| Pieza | Qué hace | Ejemplo |
|---|---|---|
| `count(*)` | Número de filas del grupo | `SELECT count(*) FROM ventas;` |
| `count(DISTINCT columna)` | Valores distintos, sin repetir filas | `count(DISTINCT pedido_id)` |
| `sum(columna)` | Suma del grupo | `round(sum(importe), 2)` |
| `avg(columna)` | Media del grupo | `avg(precio)` |
| `min(columna)`, `max(columna)` | Extremos del grupo | `max(importe)` |
| `median(columna)` | Valor del centro (DuckDB) | `median(importe)` |
| `percentile_cont(0.5) WITHIN GROUP (ORDER BY columna)` | La mediana, forma estándar | |
| `round(x, 2)` | Redondea a dos decimales | `round(sum(importe), 2)` |
| `GROUP BY columna` | Un grupo por valor distinto | `GROUP BY canal` |
| `GROUP BY ALL` | Agrupa por todo lo que no se agregue (DuckDB) | |
| `HAVING condición` | Filtra grupos, después de agrupar | `HAVING sum(importe) > 150000` |
| `CASE WHEN c THEN x ELSE y END` | Clasifica fila a fila | `CASE WHEN descuento > 0 THEN 'con dto' ELSE 'sin dto' END` |
| `100.0 * parte / total` | Porcentaje con decimales | |
| `strftime(fecha, '%Y-%m')` | La fecha como texto "2025-01" | `GROUP BY mes` |
| `date_trunc('month', fecha)` | La fecha al primer día del mes | |
| `year(fecha)`, `month(fecha)`, `day(fecha)` | Partes de la fecha | |
| `EXTRACT(YEAR FROM fecha)` | Lo mismo, forma estándar | |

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