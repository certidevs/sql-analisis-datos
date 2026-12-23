"""Descarga los datos de Brújula y los deja en esta carpeta.

Uso, desde la carpeta del repositorio:

    uv run python datos/descargar.py

Baja brujula.zip, lo descomprime y copia los CSV junto a este fichero. Si ya
están descargados, no vuelve a bajar nada.
"""

import shutil
import sys
import tempfile
import urllib.request
import zipfile
from pathlib import Path

URL = "https://files.certidevs.com/downloads/a839300e4624dff4/brujula.zip"
AQUI = Path(__file__).resolve().parent
ZIP = AQUI / "brujula.zip"
FICHEROS = [
    "ventas_semana.csv",
    "ventas.csv",
    "pedidos.csv",
    "lineas_pedido.csv",
    "productos.csv",
    "clientes.csv",
    "opiniones.csv",
    "exportacion_pedidos.csv",
]


def descargar() -> None:
    if ZIP.exists():
        print(f"Ya está descargado: {ZIP.name}")
        return
    print("Descargando brujula.zip...")
    with urllib.request.urlopen(URL) as respuesta, ZIP.open("wb") as destino:
        shutil.copyfileobj(respuesta, destino)


def descomprimir() -> None:
    with tempfile.TemporaryDirectory() as temporal:
        with zipfile.ZipFile(ZIP) as archivo:
            archivo.extractall(temporal)
        origen = Path(temporal) / "brujula"
        if not origen.is_dir():
            sys.exit("El zip no contiene la carpeta brujula: revisa la descarga.")
        for fichero in sorted(origen.glob("datos/*.csv")):
            destino = AQUI / fichero.name
            shutil.copyfile(fichero, destino)
            print(f"  {destino.relative_to(AQUI.parent)}")
        leeme = origen / "LEEME.txt"
        if leeme.exists():
            shutil.copyfile(leeme, AQUI / "LEEME.txt")


def comprobar() -> None:
    faltan = [nombre for nombre in FICHEROS if not (AQUI / nombre).exists()]
    if faltan:
        sys.exit("Faltan ficheros de datos: " + ", ".join(faltan))
    print(f"Listo: {len(FICHEROS)} ficheros en {AQUI.relative_to(AQUI.parent)}/")


if __name__ == "__main__":
    descargar()
    descomprimir()
    comprobar()
