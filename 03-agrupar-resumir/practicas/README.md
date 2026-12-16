# Prácticas del módulo

Dos prácticas nuevas, distintas de los ejemplos de las lecciones y de los retos
evaluables del curso. El enunciado está al principio de cada `.sql`: escribe tus
consultas debajo de cada marca `-- PREGUNTA N:` y compruébalas:

```bash
uv run python practicas/practica_1.py
uv run python practicas/practica_2.py
```

El comprobador ejecuta tus consultas contra los CSV de `datos/` y compara el
resultado con el esperado: falla hasta que todas las preguntas estén resueltas.
Las soluciones están en `soluciones/`:

```bash
uv run python practicas/practica_1.py practicas/soluciones/practica_1_resuelta.sql
uv run python practicas/practica_2.py practicas/soluciones/practica_2_resuelta.sql
```
