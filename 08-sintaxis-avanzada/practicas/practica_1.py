"""Comprobador de la práctica 1: Ventanas para ordenar y comparar.

Uso, desde la carpeta del módulo:

    uv run python practicas/practica_1.py

Comprueba la plantilla practica_2.sql. Si se le pasa otra ruta, comprueba
ese fichero, por ejemplo la solución:

    uv run python practicas/practica_1.py practicas/soluciones/practica_1_resuelta.sql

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

ESPERADO = {1: [('Acampada', 'Tienda Cabrales 4P', 30720.7), ('Acampada', 'Tienda Cabrales 2P', 29748.6), ('Accesorios', 'Bastones Veleta', 38037.0), ('Accesorios', 'Cantimplora térmica Ésera', 23949.9), ('Calzado', 'Botas Teide', 35976.15), ('Calzado', 'Zapatillas Ordesa', 22846.4), ('Electrónica', 'Radiobaliza Alud', 61922.9), ('Electrónica', 'Frontal Alba', 23526.36), ('Mochilas', 'Mochila Peñalara 20 L', 50483.72), ('Mochilas', 'Mochila Almanzor 60 L', 39198.0), ('Ropa', 'Chaqueta Posets', 67339.8), ('Ropa', 'Chaqueta de plumas Vallibierna', 63422.4)], 2: [(4,)], 3: [('Mapa plegable Pirineos', 546)]}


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
