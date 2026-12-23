# Instalar DuckDB y cargar los datos

`consultas.sql`: Instalar y abrir; Crear las tablas; Comprobar que no falta nada; Cuando algo falla

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 01-introduccion-entorno/02-instalar-duckdb/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
