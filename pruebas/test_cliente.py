"""Pruebas del cliente de consultas."""

import logging
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "piezas"))

from cliente import Cliente, es_transitorio  # noqa: E402


class ConexionFalsa:
    """Finge una conexión: falla las primeras veces que le digas."""

    def __init__(self, fallos: int = 0, mensaje: str = "the database system is starting up"):
        self.fallos = fallos
        self.mensaje = mensaje
        self.intentos = 0
        self.consultas = []

    def execute(self, sql, parametros=None):
        self.intentos += 1
        self.consultas.append((sql, parametros))
        if self.intentos <= self.fallos:
            raise RuntimeError(self.mensaje)
        return Cursor([(1, "Web"), (2, "App")])


class Cursor:
    def __init__(self, filas):
        self.filas = filas

    def fetchall(self):
        return self.filas


def test_consulta_sin_fallos():
    conexion = ConexionFalsa()
    cliente = Cliente(conexion, espera=0)
    filas = cliente.consultar("SELECT canal FROM pedidos")
    assert filas == [(1, "Web"), (2, "App")]
    assert conexion.intentos == 1


def test_reintenta_hasta_que_cuadra():
    conexion = ConexionFalsa(fallos=2)
    cliente = Cliente(conexion, espera=0)
    filas = cliente.consultar("SELECT canal FROM pedidos")
    assert len(filas) == 2
    assert conexion.intentos == 3


def test_se_cansa_y_lanza_el_error():
    conexion = ConexionFalsa(fallos=10)
    cliente = Cliente(conexion, intentos=3, espera=0)
    with pytest.raises(RuntimeError):
        cliente.consultar("SELECT canal FROM pedidos")
    assert conexion.intentos == 3


def test_un_error_de_sintaxis_no_se_reintenta():
    conexion = ConexionFalsa(fallos=10, mensaje="Parser Error: syntax error")
    cliente = Cliente(conexion, espera=0)
    with pytest.raises(RuntimeError):
        cliente.consultar("SELECT kanal FROM pedidos")
    assert conexion.intentos == 1


def test_registra_lo_que_pasa(caplog):
    conexion = ConexionFalsa(fallos=1)
    cliente = Cliente(conexion, espera=0)
    with caplog.at_level(logging.INFO, logger="curso_sql.cliente"):
        cliente.consultar("SELECT canal FROM pedidos")
    textos = " ".join(registro.getMessage() for registro in caplog.records)
    assert "se reintenta" in textos
    assert "Consulta ok" in textos


def test_pasa_parametros():
    conexion = ConexionFalsa()
    cliente = Cliente(conexion, espera=0)
    cliente.consultar("SELECT canal FROM pedidos WHERE canal = ?", ["Web"])
    assert conexion.consultas == [("SELECT canal FROM pedidos WHERE canal = ?", ["Web"])]


def test_reconoce_un_error_transitorio():
    assert es_transitorio(RuntimeError("deadlock detected"))
    assert not es_transitorio(RuntimeError("Parser Error"))
