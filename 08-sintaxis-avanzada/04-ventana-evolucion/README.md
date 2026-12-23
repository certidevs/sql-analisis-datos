# Acumulados y comparación con el mes anterior

`consultas.sql`: Una fila por mes; El mes y el año anteriores; La variación en porcentaje; Sumar desde el comienzo del año; La media de los últimos tres meses; El mes que falta no avisa

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 08-sintaxis-avanzada/04-ventana-evolucion/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
