# Piezas para llevar a un proyecto

Dos piezas que no salen en ninguna lección del curso y que sirven de punto de
partida para un proyecto propio. Ninguna depende del curso: copias el fichero a
tu proyecto y lo usas.

| Pieza | Para qué | Pruebas |
|---|---|---|
| [`cliente.py`](cliente.py) | Ejecutar consultas con reintentos y registro | `pruebas/test_cliente.py` |
| [`evaluador.py`](evaluador.py) | Ejecutar un `.sql` con preguntas y escribir un informe | `pruebas/test_evaluador.py` |

## El cliente

Acepta cualquier conexión que tenga un método `execute`, como la de DuckDB o la
de psycopg, y reintenta los errores que suelen pasar en un servidor compartido
(conexión caída, servidor arrancando, bloqueo). Un error de sintaxis no se
reintenta: se lanza en el primer intento.

```python
import duckdb

from cliente import Cliente

con = duckdb.connect()
cliente = Cliente(con, intentos=3, espera=0.2)
filas = cliente.consultar("SELECT canal, count(*) FROM pedidos GROUP BY canal")
```

El registro usa el logger `curso_sql.cliente`, así que desde tu aplicación
decides si esos avisos van a la consola o a un fichero.

## El evaluador

Lee un `.sql` con preguntas marcadas con `-- PREGUNTA N:` y, si la pregunta
lleva su `-- ESPERADO:` (una consulta que devuelve el resultado correcto),
compara. Escribe un informe en markdown o en JSON.

```python
import duckdb

from evaluador import evaluar_fichero, informar

resultados = evaluar_fichero("consultas.sql", duckdb.connect())
informar(resultados, "informe.md")
```

Así se comprueban las consultas antes de entregarlas, sin esperar a que las
ejecute otra persona.
