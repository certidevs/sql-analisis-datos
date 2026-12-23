"""Cliente de consultas con reintentos y registro.

Sirve para llevar una consulta a un proyecto propio sin reescribir el bucle de
reintentos cada vez. Funciona con cualquier conexión que tenga un método
`execute`, como la de DuckDB o la de psycopg:

    import duckdb
    from cliente import Cliente

    con = duckdb.connect()
    cliente = Cliente(con)
    filas = cliente.consultar("SELECT count(*) FROM clientes")

Los reintentos se activan con `intentos` y `espera`. Por defecto, tres
intentos con 0,2 s de espera entre ellos, que se duplica en cada intento.
"""

from __future__ import annotations

import logging
import random
import time
from typing import Any, Callable, Iterable, Sequence

REGISTRO = logging.getLogger("curso_sql.cliente")

# Los errores que vale la pena reintentar: la conexión se cayó o el servidor
# está saturado. Un error de sintaxis no se arregla repitiéndolo.
TRANSITORIOS = (
    "server closed the connection",
    "connection refused",
    "could not connect",
    "the database system is starting up",
    "too many connections",
    "deadlock detected",
)


def es_transitorio(error: BaseException) -> bool:
    """Dice si el error merece otro intento."""
    texto = str(error)
    return any(marca in texto for marca in TRANSITORIOS) or isinstance(
        error, (TimeoutError, ConnectionError)
    )


class Cliente:
    """Ejecuta consultas contra una conexión, con reintentos y registro."""

    def __init__(
        self,
        conexion: Any,
        intentos: int = 3,
        espera: float = 0.2,
        factor: float = 2.0,
        aleatorio: Callable[[], float] = random.random,
    ) -> None:
        self.conexion = conexion
        self.intentos = intentos
        self.espera = espera
        self.factor = factor
        self.aleatorio = aleatorio

    def ejecutar(self, sql: str, parametros: Sequence[Any] | None = None) -> Any:
        """Devuelve el cursor que deja la conexión tras ejecutar la consulta."""
        if parametros is None:
            return self.conexion.execute(sql)
        return self.conexion.execute(sql, parametros)

    def consultar(
        self,
        sql: str,
        parametros: Sequence[Any] | None = None,
        intentos: int | None = None,
    ) -> list[tuple]:
        """Ejecuta la consulta y devuelve sus filas.

        Reintenta los errores transitorios y registra cada intento. Si se
        agotan, vuelve a lanzar el último error.
        """
        total = self.intentos if intentos is None else intentos
        espera = self.espera
        ultimo: BaseException | None = None
        for intento in range(1, total + 1):
            inicio = time.monotonic()
            try:
                cursor = self.ejecutar(sql, parametros)
                filas = list(cursor.fetchall())
            except Exception as error:  # noqa: BLE001
                ultimo = error
                ms = (time.monotonic() - inicio) * 1000
                if intento == total or not es_transitorio(error):
                    REGISTRO.error("Consulta fallida en el intento %d de %d: %s", intento, total, error)
                    raise
                REGISTRO.warning(
                    "Intento %d de %d fallido (%.0f ms), se reintenta: %s",
                    intento, total, ms, error,
                )
            else:
                ms = (time.monotonic() - inicio) * 1000
                REGISTRO.info("Consulta ok en %d ms: %d filas", ms, len(filas))
                return filas
            time.sleep(espera + espera * self.aleatorio())
            espera *= self.factor
        raise RuntimeError("la consulta no se pudo ejecutar")


def consultar_todos(cliente: Cliente, consultas: Iterable[str]) -> dict[str, list[tuple]]:
    """Ejecuta varias consultas y devuelve un diccionario con sus filas."""
    return {sql: cliente.consultar(sql) for sql in consultas}
