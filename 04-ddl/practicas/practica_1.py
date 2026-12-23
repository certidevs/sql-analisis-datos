"""Comprobador de la práctica 1: Crear, ampliar y renombrar una tabla.

Uso, desde la carpeta del módulo:

    uv run python practicas/practica_1.py

Comprueba la plantilla practica_1.sql. Si se le pasa otra ruta, comprueba
ese fichero, por ejemplo la solución:

    uv run python practicas/practica_1.py practicas/soluciones/practica_1_resuelta.sql

Cada pregunta va marcada en el fichero con `-- PREGUNTA` seguida de su número.
El script ejecuta tus consultas contra los CSV de datos/ y comprueba el
resultado: falla hasta que todas las preguntas estén resueltas.
"""

import os
import re
import sys
from datetime import date, datetime
from pathlib import Path

import duckdb

AQUI = Path(__file__).resolve().parent
DATOS = AQUI.parent.parent / "datos"
RUTA = (Path(sys.argv[1]) if len(sys.argv) > 1 else AQUI / "practica_1.sql").resolve()
# Las consultas pueden leer 'datos/...' con ruta relativa: el script se pone
# en la raíz del repositorio para que funcione desde cualquier carpeta.
os.chdir(DATOS.parent)

TABLAS = [('clientes', 'clientes.csv'), ('productos', 'productos.csv'), ('pedidos', 'pedidos.csv'), ('lineas', 'lineas_pedido.csv'), ('opiniones', 'opiniones.csv'), ('ventas', 'ventas.csv'), ('exportacion_pedidos', 'exportacion_pedidos.csv')]

# Filas que debe devolver cada pregunta que solo consulta.
ESPERADO = {}

# Preguntas que cambian la base: en su lugar se comprueba el estado con la
# consulta que va con cada una. Se ejecutan en orden, sobre la misma base.
COMPROBACION = {1: ("SELECT column_name FROM information_schema.columns WHERE table_name = 'valoraciones' ORDER BY ordinal_position", [('valoracion_id',), ('pedido_id',), ('comentario',)]), 2: ("SELECT count(*) FROM information_schema.columns WHERE table_name = 'valoraciones'", [(4,)]), 3: ("SELECT count(*) FROM information_schema.tables WHERE table_name = 'valoraciones_cerradas'", [(1,)])}

# Preguntas que la base debe rechazar.
ESPERA_ERROR = {}


def consultas_de(ruta):
    """Devuelve el SQL de cada pregunta, según las marcas `-- PREGUNTA N:`."""
    texto = Path(ruta).read_text(encoding="utf-8")
    partes = re.split(r"^-- PREGUNTA (\d+):.*$", texto, flags=re.M)
    salida = {}
    for i in range(1, len(partes), 2):
        salida[int(partes[i])] = partes[i + 1]
    return salida


def sin_comentarios(sql):
    lineas = [linea for linea in sql.splitlines() if not linea.strip().startswith("--")]
    return "\n".join(lineas).strip()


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
    return all(normalizar(a) == normalizar(b) for a, b in zip(obtenido, esperado))


def main():
    con = duckdb.connect()
    for tabla, fichero in TABLAS:
        con.execute(f"CREATE OR REPLACE TABLE {tabla} AS FROM '{DATOS / fichero}'")
    preguntas = consultas_de(RUTA)
    fallos = 0
    for numero in sorted(set(ESPERADO) | set(COMPROBACION) | set(ESPERA_ERROR)):
        sql = sin_comentarios(preguntas.get(numero, ""))
        if not sql:
            print(f"PREGUNTA {numero}: FALLA (sin consulta)")
            fallos += 1
            continue
        error = None
        obtenido = []
        try:
            obtenido = con.execute(sql).fetchall()
        except Exception as fallo:
            error = fallo
        if numero in ESPERA_ERROR:
            if error is None:
                print(f"PREGUNTA {numero}: FALLA (la base debió rechazar la fila)")
                fallos += 1
            else:
                print(f"PREGUNTA {numero}: OK")
            continue
        if error is not None:
            print(f"PREGUNTA {numero}: FALLA ({type(error).__name__})")
            print(f"  {error}")
            fallos += 1
            continue
        if numero in COMPROBACION:
            verificacion, esperado = COMPROBACION[numero]
            obtenido = con.execute(verificacion).fetchall()
        else:
            esperado = ESPERADO[numero]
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
