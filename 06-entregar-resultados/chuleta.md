# Chuleta del módulo 6: entregar resultados

Vistas, tablas con reglas, Parquet y la API de Python.

| Pieza | Qué hace | Ejemplo |
|---|---|---|
| `CREATE VIEW v AS SELECT ...` | Guarda una consulta con nombre; se recalcula siempre | |
| `CREATE OR REPLACE VIEW v AS ...` | Sustituye la definición de una vista | |
| `CREATE TABLE t AS SELECT ...` | Copia las filas ahora: una foto | |
| `CREATE TABLE t (col TIPO ...)` | Define una tabla con tipos y reglas | |
| `PRIMARY KEY` | Cada valor aparece una sola vez | `mes DATE PRIMARY KEY` |
| `NOT NULL` | La columna no puede quedar vacía | `importe DECIMAL(12, 2) NOT NULL` |
| `CHECK (condición)` | Rechaza las filas que no cumplen | `CHECK (pedidos >= 0)` |
| `DECIMAL(12, 2)` | Número exacto de hasta 12 cifras | |
| `INSERT INTO t SELECT ...` | Carga filas en una tabla ya definida | |

## Desde Python, con el paquete duckdb

| Pieza | Qué hace | Ejemplo |
|---|---|---|
| `duckdb.connect("brujula.duckdb", read_only=True)` | Abre la base, solo lectura | |
| `duckdb.connect()` | Base en memoria | |
| `con.sql("SELECT ...")` | Ejecuta una consulta | |
| `.df()` | El resultado como DataFrame de pandas | `con.sql(sql).df()` |
| `con.execute(sql, [valores])` | Ejecuta con parámetros `?` | `con.execute("SELECT ... WHERE canal = ?", ["Web"])` |
| `resultado.write_csv("fichero.csv")` | Guarda el resultado en CSV | |
| `resultado.write_parquet("fichero.parquet")` | Guarda el resultado en Parquet | |
| `FROM 'fichero.parquet'` | Consulta un Parquet como una tabla | |

## Lo que cambia en otros motores

| Pieza | DuckDB | PostgreSQL |
|---|---|---|
| Mes de una fecha | `strftime(fecha, '%Y-%m')` | `to_char(fecha, 'YYYY-MM')` |
| `GROUP BY ALL` | Sí | No |
| `QUALIFY` | Sí | No |
| Leer un CSV | `FROM 'datos/x.csv'` | `COPY` o `\copy` |
| Cargar una tabla | `CREATE TABLE t AS FROM 'x.csv'` | `CREATE TABLE` + `COPY` |