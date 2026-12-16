# Clasificar con CASE y sacar porcentajes

`consultas.sql`: las consultas de la lección (Tramos con CASE; Qué pasa sin ELSE; Contar y sumar solo lo que cumple una condición; Porcentaje sobre el total; Dividir entre cero).

El fichero crea las tablas desde los CSV de `datos/` al principio, así que se
ejecuta solo. Desde la raíz del repositorio, con DuckDB instalado (la lección
"Instalar DuckDB" enseña cómo):

```bash
duckdb -batch < 03-agrupar-resumir/04-case-porcentajes/consultas.sql
```

La explicación paso a paso está en la lección del curso.
