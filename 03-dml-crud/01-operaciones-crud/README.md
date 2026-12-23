# Las cuatro operaciones CRUD

`consultas.sql`: Insertar; Comprobar; Actualizar; Comprobar otra vez; Borrar; Comprobar el borrado

Se ejecuta solo, crea las tablas al principio desde los CSV de `datos/` y se
lanza desde la raíz del repositorio:

```bash
duckdb -batch < 03-dml-crud/01-operaciones-crud/consultas.sql
```

Las consultas son de DuckDB. La explicación está en la lección del curso.
