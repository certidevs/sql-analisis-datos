"""Comprueba que los ejemplos de las chuletas se ejecutan.

Recorre las tablas de cada `chuleta.md`, coge la columna del ejemplo y la
ejecuta: en DuckDB, salvo en los módulos de PostgreSQL, que usan psycopg.

Uso, desde la raíz del repositorio:

    uv run python comprobar_chuletas.py
"""

import pathlib
import re
import sys

MODULOS_POSTGRESQL = {"13-postgres-moderno"}

INICIOS = ("SELECT", "WITH", "CREATE", "INSERT", "UPDATE", "DELETE", "ALTER",
           "DROP", "TRUNCATE", "EXPLAIN", "MERGE", "GRANT", "REVOKE", "BEGIN",
           "ROLLBACK")

FICHEROS_DATOS = [
    ("clientes", "clientes.csv"),
    ("productos", "productos.csv"),
    ("pedidos", "pedidos.csv"),
    ("lineas", "lineas_pedido.csv"),
    ("opiniones", "opiniones.csv"),
    ("ventas", "ventas.csv"),
    ("exportacion_pedidos", "exportacion_pedidos.csv"),
]


def ejemplos_de(ruta):
    """Devuelve [(línea, ejemplo)] con los ejemplos SQL de la tabla."""
    salida = []
    for numero, linea in enumerate(ruta.read_text(encoding="utf-8").splitlines(), start=1):
        if not linea.startswith("|"):
            continue
        columnas = [columna.strip() for columna in linea.strip().strip("|").split("|")]
        if len(columnas) < 3:
            continue
        ejemplo = columnas[-1].strip().strip("`")
        if not ejemplo:
            continue
        primer = ejemplo.split()[0].upper() if ejemplo.split() else ""
        if primer not in INICIOS:
            continue
        salida.append((numero, ejemplo))
    return salida


def abrir_duckdb(raiz):
    import duckdb

    con = duckdb.connect()
    for tabla, fichero in FICHEROS_DATOS:
        con.execute(f"CREATE OR REPLACE TABLE {tabla} AS FROM '{raiz / 'datos' / fichero}'")
    return con


def abrir_postgresql():
    import os

    import psycopg

    try:
        conexion = psycopg.connect(
            host=os.environ.get("PGHOST", "localhost"),
            port=int(os.environ.get("PGPORT", "5433")),
            user=os.environ.get("PGUSER", "certidevs"),
            password=os.environ.get("PGPASSWORD", "certidevs"),
            dbname=os.environ.get("PGDATABASE", "curso_sql"),
            autocommit=True,
        )
    except psycopg.OperationalError:
        sys.exit("Falta el servidor de PostgreSQL: arráncalo con docker compose up -d postgres")
    with conexion.cursor() as cursor:
        cursor.execute("DROP SCHEMA IF EXISTS curso CASCADE")
        cursor.execute("CREATE SCHEMA curso")
        cursor.execute("SET search_path TO curso")
    return conexion


def ejecutar(con, sql, postgresql):
    """Ejecuta el ejemplo. Devuelve None si va bien o el motivo si falla."""
    try:
        if postgresql:
            with con.cursor() as cursor:
                cursor.execute(sql)
        else:
            con.execute(sql)
    except Exception as error:  # noqa: BLE001
        return str(error).strip().splitlines()[0]
    return None


def main():
    raiz = pathlib.Path(__file__).resolve().parent
    duckdb_con = None
    pg_con = None
    fallos = 0
    probados = 0
    for chuleta in sorted(raiz.glob("*/chuleta.md")):
        modulo = chuleta.parent.name
        postgresql = modulo in MODULOS_POSTGRESQL
        if postgresql:
            if pg_con is None:
                pg_con = abrir_postgresql()
            con = pg_con
        else:
            if duckdb_con is None:
                duckdb_con = abrir_duckdb(raiz)
            con = duckdb_con
        for numero, ejemplo in ejemplos_de(chuleta):
            probados += 1
            motivo = ejecutar(con, ejemplo, postgresql)
            if motivo:
                fallos += 1
                print(f"FALLA {modulo}/chuleta.md:{numero}: {ejemplo}")
                print(f"      {motivo}")
    print(f"Ejemplos de chuleta ejecutados: {probados}. Fallos: {fallos}.")
    return 1 if fallos else 0


if __name__ == "__main__":
    sys.exit(main())
