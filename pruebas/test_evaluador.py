"""Pruebas del evaluador de consultas."""

import json
import sys
from pathlib import Path

import duckdb

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "piezas"))

from evaluador import a_json, a_markdown, evaluar_texto, partes_de  # noqa: E402

FICHERO = """-- Consultas de prueba
-- PREGUNTA 1: cuántos canales hay
SELECT count(DISTINCT canal) AS canales FROM pedidos;
-- ESPERADO: SELECT count(DISTINCT canal) FROM pedidos;

-- PREGUNTA 2: los canales
SELECT canal FROM pedidos GROUP BY canal ORDER BY canal;

-- PREGUNTA 3: una consulta que falla
SELECT canal FROM pedidos_inventada;
"""


def conexion():
    con = duckdb.connect()
    con.execute("""
        CREATE TABLE pedidos AS
        SELECT unnest([1, 2, 3, 4]) AS pedido_id,
               unnest(['Web', 'App', 'Tienda', 'Web']) AS canal
    """)
    return con


def test_separa_las_preguntas():
    preguntas = partes_de(FICHERO)
    assert [pregunta["numero"] for pregunta in preguntas] == [1, 2, 3]
    assert "ESPERADO" not in preguntas[0]["sql"]
    assert preguntas[1]["esperado_sql"] == ""


def test_una_pregunta_cuadra():
    resultados = evaluar_texto(FICHERO, conexion())
    assert resultados[0].ok
    assert resultados[0].filas == [(3,)]


def test_sin_esperado_se_ejecuta_pero_no_se_comprueba():
    resultados = evaluar_texto(FICHERO, conexion())
    assert not resultados[1].comprobado
    assert not resultados[1].ok
    assert len(resultados[1].filas) == 3


def test_una_pregunta_que_falla_se_anota():
    resultados = evaluar_texto(FICHERO, conexion())
    assert resultados[2].error.startswith("CatalogException")
    assert not resultados[2].ok


def test_el_informe_dice_el_recuento():
    resultados = evaluar_texto(FICHERO, conexion())
    informe = a_markdown(resultados)
    assert "1 de 3 preguntas cuadran." in informe
    assert "| 1. cuántos canales hay | cuadra |" in informe
    assert "sin esperado" in informe


def test_el_informe_en_json_se_puede_leer():
    resultados = evaluar_texto(FICHERO, conexion())
    datos = json.loads(a_json(resultados))
    assert datos[0]["ok"] is True
    assert datos[2]["ok"] is False
