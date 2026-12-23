"""Comprueba que el repositorio no apunta a ningun sitio que no existe.

Recorre todos los .md, coge los enlaces relativos y comprueba que el archivo o
la carpeta existe. Además mira que cada carpeta de lección tenga su README y
algún fichero de código, y que cada carpeta de módulo aparezca en el README de
la raíz.

Uso, desde la raíz del repositorio:

    uv run python comprobar_estructura.py
"""

import pathlib
import re
import sys

RAIZ = pathlib.Path(__file__).resolve().parent
ENLACE = re.compile(r"\[[^\]]*\]\(([^)]+)\)")


def enlaces(ruta):
    """[(línea, destino)] con los enlaces relativos del fichero."""
    salida = []
    for numero, linea in enumerate(ruta.read_text(encoding="utf-8").splitlines(), start=1):
        for destino in ENLACE.findall(linea):
            destino = destino.split(" ")[0].strip()
            if not destino or destino.startswith(("http://", "https://", "mailto:", "#")):
                continue
            salida.append((numero, destino))
    return salida


def main():
    fallos = 0
    revisados = 0
    for markdown in sorted(RAIZ.rglob("*.md")):
        if any(parte.startswith(".") or parte == "__pycache__" for parte in markdown.parts):
            continue
        for numero, destino in enlaces(markdown):
            revisados += 1
            ruta = (markdown.parent / destino.split("#")[0]).resolve()
            if not ruta.exists():
                fallos += 1
                print(f"FALTA {markdown.relative_to(RAIZ)}:{numero} -> {destino}")

    for readme in sorted(RAIZ.glob("*/README.md")):
        modulo = readme.parent
        if modulo.name.startswith(".") or modulo.name == "__pycache__":
            continue
        for leccion in sorted(p for p in modulo.iterdir()
                              if p.is_dir() and p.name not in {"practicas", "__pycache__"}
                              and not p.name.startswith(".")):
            if not (leccion / "README.md").exists():
                fallos += 1
                print(f"FALTA {leccion.relative_to(RAIZ)}: no tiene README.md")
            elif leccion.name not in readme.read_text(encoding="utf-8"):
                fallos += 1
                print(f"FALTA {leccion.name}: no aparece en el README del módulo")
            elif not any(p.suffix in {".sql", ".py", ".ipynb"} for p in leccion.rglob("*")):
                fallos += 1
                print(f"FALTA {leccion.relative_to(RAIZ)}: no tiene código")

    raiz_readme = (RAIZ / "README.md").read_text(encoding="utf-8")
    for modulo in sorted(p for p in RAIZ.iterdir() if p.is_dir() and p.name[:2].isdigit()):
        if modulo.name not in raiz_readme:
            fallos += 1
            print(f"FALTA {modulo.name}: no se menciona en el README de la raíz")

    print(f"Enlaces comprobados: {revisados}. Fallos: {fallos}.")
    return 1 if fallos else 0


if __name__ == "__main__":
    sys.exit(main())
