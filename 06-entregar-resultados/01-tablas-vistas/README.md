# Guardar una consulta como vista o tabla

`consultas.sql`: las consultas de la lección (Escribir la definición una vez; El error de sumar sin filtrar; La tabla es una foto; Cambiar la definición sin borrarla; Una tabla con reglas).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 06-entregar-resultados/01-tablas-vistas/consultas.sql
```

La explicación paso a paso está en la lección del curso.
