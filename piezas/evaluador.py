"""Evaluador de ficheros .sql con informe.

Coge un fichero con consultas marcadas con `-- PREGUNTA N:`, las ejecuta contra
una base y escribe un informe: qué ha cuadrado, qué no y por qué. Sirve para
revisar una tanda de consultas antes de entregarlas.

    from evaluador import evaluar_fichero, informar

    resultado = evaluar_fichero("mis_consultas.sql", conexion=duckdb.connect())
    informar(resultado, "informe.md")

Cada pregunta puede traer su resultado esperado, escrito a mano, con la marca
`-- ESPERADO:` seguida de una consulta que lo devuelva. Si no la trae, el
informe dice que la pregunta se ejecutó pero no se pudo comprobar.
"""

from __future__ import annotations

import json
import re
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any

MARCA = re.compile(r"^-- PREGUNTA (\d+):\s*(.*)$", re.M)
ESPERADO = re.compile(r"^-- ESPERADO:\s*(.+)$", re.M)


@dataclass
class Resultado:
    """Lo que ha pasado con cada pregunta del fichero."""

    numero: int
    enunciado: str
    sql: str
    filas: list[tuple] = field(default_factory=list)
    error: str = ""
    esperado: list[tuple] | None = None
    comprobado: bool = False

    @property
    def ok(self) -> bool:
        return self.comprobado and not self.error and self.filas == self.esperado


def partes_de(texto: str) -> list[dict[str, Any]]:
    """Separa el fichero en preguntas con su enunciado, su SQL y su esperado."""
    marcas = list(MARCA.finditer(texto))
    salida = []
    for indice, marca in enumerate(marcas):
        hasta = marcas[indice + 1].start() if indice + 1 < len(marcas) else len(texto)
        bloque = texto[marca.end():hasta]
        esperado = ESPERADO.search(bloque)
        sql = bloque.replace(esperado.group(0), "") if esperado else bloque
        lineas = [linea for linea in sql.splitlines() if not linea.strip().startswith("--")]
        salida.append({
            "numero": int(marca.group(1)),
            "enunciado": marca.group(2).strip(),
            "sql": "\n".join(lineas).strip(),
            "esperado_sql": esperado.group(1).strip() if esperado else "",
        })
    return salida


def evaluar_texto(texto: str, conexion: Any) -> list[Resultado]:
    """Ejecuta cada pregunta contra la conexión y devuelve sus resultados."""
    resultados = []
    for pregunta in partes_de(texto):
        resultado = Resultado(pregunta["numero"], pregunta["enunciado"], pregunta["sql"])
        if not resultado.sql:
            resultado.error = "sin consulta"
            resultados.append(resultado)
            continue
        try:
            resultado.filas = list(conexion.execute(resultado.sql).fetchall())
        except Exception as error:  # noqa: BLE001
            resultado.error = f"{type(error).__name__}: {error}".strip().splitlines()[0]
            resultados.append(resultado)
            continue
        if pregunta["esperado_sql"]:
            try:
                resultado.esperado = list(conexion.execute(pregunta["esperado_sql"]).fetchall())
                resultado.comprobado = True
            except Exception as error:  # noqa: BLE001
                resultado.error = f"el esperado falla: {error}".splitlines()[0]
        resultados.append(resultado)
    return resultados


def evaluar_fichero(ruta: str | Path, conexion: Any) -> list[Resultado]:
    """Evalúa un fichero .sql entero."""
    return evaluar_texto(Path(ruta).read_text(encoding="utf-8"), conexion)


def a_markdown(resultados: list[Resultado]) -> str:
    """Escribe el informe en markdown."""
    lineas = ["# Informe de las consultas", ""]
    bien = sum(1 for resultado in resultados if resultado.ok)
    lineas += [f"{bien} de {len(resultados)} preguntas cuadran.", ""]
    lineas += ["| Pregunta | Estado | Detalle |", "|---|---|---|"]
    for resultado in resultados:
        if resultado.error:
            estado = "falla"
        elif not resultado.comprobado:
            estado = "sin esperado"
        elif resultado.ok:
            estado = "cuadra"
        else:
            estado = "no cuadra"
        detalle = resultado.error or f"{len(resultado.filas)} filas"
        lineas.append(f"| {resultado.numero}. {resultado.enunciado} | {estado} | {detalle} |")
    return "\n".join(lineas) + "\n"


def a_json(resultados: list[Resultado]) -> str:
    """Escribe el informe en JSON, para tratarlo después."""
    datos = [{
        "numero": resultado.numero,
        "enunciado": resultado.enunciado,
        "ok": resultado.ok,
        "error": resultado.error,
        "filas": [list(fila) for fila in resultado.filas[:20]],
    } for resultado in resultados]
    return json.dumps(datos, ensure_ascii=False, indent=2)


def informar(resultados: list[Resultado], ruta: str | Path) -> None:
    """Guarda el informe en markdown en la ruta dada."""
    Path(ruta).write_text(a_markdown(resultados), encoding="utf-8")
