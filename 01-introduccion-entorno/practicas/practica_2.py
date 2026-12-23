"""Comprobador de la práctica 2: Mirar las tablas.

Uso, desde la carpeta del módulo:

    uv run python practicas/practica_2.py

Comprueba la plantilla practica_2.sql. Si se le pasa otra ruta, comprueba
ese fichero, por ejemplo la solución:

    uv run python practicas/practica_2.py practicas/soluciones/practica_2_resuelta.sql

Cada pregunta va marcada en el fichero con `-- PREGUNTA` seguida de su
número. El script
ejecuta tus consultas contra los CSV de datos/ y compara el resultado con el
esperado: falla hasta que todas las preguntas estén resueltas.
"""

import os
import re
import sys
from datetime import date, datetime
from pathlib import Path

import duckdb

AQUI = Path(__file__).resolve().parent
DATOS = AQUI.parent.parent / "datos"
RUTA = (Path(sys.argv[1]) if len(sys.argv) > 1 else AQUI / "practica_2.sql").resolve()
# Las consultas pueden leer 'datos/...' con ruta relativa: el script se pone
# en la raíz del repositorio para que funcione desde cualquier carpeta.
os.chdir(DATOS.parent)

TABLAS = [('clientes', 'clientes.csv'), ('productos', 'productos.csv'), ('pedidos', 'pedidos.csv'), ('lineas', 'lineas_pedido.csv'), ('opiniones', 'opiniones.csv'), ('ventas', 'ventas.csv')]

ESPERADO = {1: [(50001, 24, 'Tienda'), (50002, 5, 'Web'), (50003, 223, 'App'), (50004, 116, 'Tienda'), (50005, 186, 'Web')], 2: [(13109,)], 3: [('2024-01-01T09:53:00', 'Tienda', 'Entregado')]}


def consultas_de(ruta):
    """Devuelve {número: sql} según las marcas `-- PREGUNTA N:` del fichero."""
    texto = Path(ruta).read_text(encoding="utf-8")
    partes = re.split(r"^-- PREGUNTA (\d+):.*$", texto, flags=re.M)
    salida = {}
    for i in range(1, len(partes), 2):
        salida[int(partes[i])] = partes[i + 1]
    return salida


def normalizar(fila):
    """Fechas a texto y números a dos decimales, para comparar sin sorpresas."""
    salida = []
    for valor in fila:
        if isinstance(valor, (date, datetime)):
            salida.append(valor.isoformat())
        elif isinstance(valor, float):
            salida.append(round(valor, 2))
        else:
            salida.append(valor)
    return tuple(salida)


def iguales(obtenido, esperado):
    if len(obtenido) != len(esperado):
        return False
    return all(
        normalizar(a) == normalizar(b) for a, b in zip(obtenido, esperado)
    )


def main():
    con = duckdb.connect()
    for tabla, fichero in TABLAS:
        con.execute(f"CREATE OR REPLACE TABLE {tabla} AS FROM '{DATOS / fichero}'")
    preguntas = consultas_de(RUTA)
    fallos = 0
    for numero, esperado in sorted(ESPERADO.items()):
        sql = preguntas.get(numero, "")
        sin_comentarios = "\n".join(
            linea for linea in sql.splitlines()
            if not linea.strip().startswith("--")
        ).strip()
        if not sin_comentarios:
            print(f"PREGUNTA {numero}: FALLA (sin consulta)")
            fallos += 1
            continue
        try:
            obtenido = [normalizar(fila) for fila in con.execute(sin_comentarios).fetchall()]
        except Exception as error:
            print(f"PREGUNTA {numero}: FALLA ({type(error).__name__})")
            fallos += 1
            continue
        if iguales(obtenido, esperado):
            print(f"PREGUNTA {numero}: OK")
        else:
            print(f"PREGUNTA {numero}: FALLA (el resultado no cuadra)")
            print(f"  obtenido: {obtenido[:6]}")
            print(f"  esperado: {esperado[:6]}")
            fallos += 1
    if fallos:
        sys.exit(f"La práctica tiene {fallos} pregunta(s) sin resolver o con el resultado equivocado.")
    print("Práctica completa: todas las preguntas cuadran.")


if __name__ == "__main__":
    main()
