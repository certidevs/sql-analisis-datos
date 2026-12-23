# Prácticas del módulo

3 prácticas nuevas, distintas de los ejemplos de las lecciones y de los
retos evaluables del curso.

- `practica_1.sql`: Unir pedidos y clientes
- `practica_2.sql`: Duplicados y unión
- `practica_3.sql`: Preguntas por pasos

El enunciado está al principio de cada `.sql`: escribe tus consultas debajo
de cada marca `-- PREGUNTA N:` y compruébalas desde la carpeta del módulo:

```bash
uv run python practicas/practica_1.py
```

(Cambia el número por el de la práctica que estés haciendo.)

El comprobador ejecuta tus consultas contra los CSV de `datos/` y compara el
resultado con el esperado: falla hasta que todas las preguntas estén resueltas.
Las soluciones están en `soluciones/`:

```bash
uv run python practicas/practica_1.py practicas/soluciones/practica_1_resuelta.sql
```
