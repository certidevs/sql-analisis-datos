# El mejor de cada grupo con ventanas

`consultas.sql`: Ventas por producto; Empates y posiciones; Filtrar una ventana con WHERE falla; Tres productos por categoría; La parte de cada producto; Otras funciones de ventana

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 08-sintaxis-avanzada/03-ventana-ranking/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
