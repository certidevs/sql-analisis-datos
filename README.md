# sql-analisis-datos

Código, datos y prácticas del curso **SQL** de [CertiDevs](https://certidevs.com/itinerarios/data-analytics/),
uno de los repositorios que acompañan a la carrera de Data Analytics.

Aquí está el material de trabajo del curso: las consultas de cada lección,
ejecutables de principio a fin con los datos de Brújula en DuckDB y en
PostgreSQL, y algún extra para practicar. **No sustituye al curso**: las
explicaciones, las capturas y los retos evaluables están en el campus.

## Cómo empezar

Necesitas [uv](https://docs.astral.sh/uv/) y [VS Code](https://code.visualstudio.com/).
Desde esta carpeta:

```bash
# Crea el entorno y baja Python y las bibliotecas
uv sync

# Descarga y descomprime los datos de Brújula en datos/
uv run python datos/descargar.py

# Instala el programa duckdb, si aún no lo tienes
uv tool install duckdb-cli
```

Los datos no se suben al repositorio: se descargan, porque son grandes y
siempre salen iguales.

Para las lecciones de PostgreSQL, arranca el contenedor del `compose.yaml`:

```bash
docker compose up -d postgres
```

## Qué hay dentro

| Módulo | Lecciones | Carpeta |
|---|---|---|
| 1. Introducción e instalación | 9 | [`01-introduccion-entorno`](01-introduccion-entorno/) |
| 2. SELECT, filtros y clasificación | 7 | [`02-select-filtros-orden`](02-select-filtros-orden/) |
| 3. DML: insertar, actualizar y borrar | 4 | [`03-dml-crud`](03-dml-crud/) |
| 4. DDL: crear y modificar tablas | 5 | [`04-ddl`](04-ddl/) |
| 5. Funciones, agregación y grupos | 7 | [`05-funciones-agrupacion`](05-funciones-agrupacion/) |
| 6. Relaciones entre tablas | 5 | [`06-relaciones-entre-tablas`](06-relaciones-entre-tablas/) |
| 7. JOIN y subconsultas | 7 | [`07-joins-subconsultas`](07-joins-subconsultas/) |
| 8. Sintaxis avanzada | 17 | [`08-sintaxis-avanzada`](08-sintaxis-avanzada/) |
| 9. Programación en el servidor | 4 | [`09-programacion`](09-programacion/) |
| 10. Seguridad y administración | 3 | [`10-seguridad-administracion`](10-seguridad-administracion/) |
| 11. Concurrencia y optimización | 5 | [`11-concurrencia-optimizacion`](11-concurrencia-optimizacion/) |
| 12. Tipos avanzados y arquitectura | 5 | [`12-tipos-avanzados-arquitectura`](12-tipos-avanzados-arquitectura/) |
| 13. PostgreSQL moderno | 12 | [`13-postgres-moderno`](13-postgres-moderno/) |
| 14. Alta disponibilidad y CDC | 8 | [`14-alta-disponibilidad-cdc`](14-alta-disponibilidad-cdc/) |

Cada lección con código es una carpeta `NN-nombre` con su `README.md`, que dice
qué hay dentro y con qué motor se ejecuta. El `README` de cada módulo lista sus
lecciones y enlaza solo las que tienen carpeta.

Los módulos del 1 al 8 traen además una carpeta `practicas/` con prácticas
nuevas y sus soluciones en `practicas/soluciones/`, y los módulos del 1 al 8 y
el 13 tienen una [chuleta](01-introduccion-entorno/chuleta.md) con las órdenes
del módulo, que además se comprueba en el flujo: se ejecuta cada ejemplo.

## Cómo se ejecuta el código

Las consultas de DuckDB leen los CSV de `datos/` y crean las tablas al
principio, así que se ejecutan solas. Desde la raíz del repositorio:

```bash
duckdb -batch < 01-introduccion-entorno/01-que-es-una-base-de-datos/consultas.sql
```

Las de PostgreSQL usan el contenedor del `compose.yaml`:

```bash
psql -h localhost -p 5433 -U certidevs -d curso_sql -f 13-postgres-moderno/01-merge/consultas.sql
```

Tres detalles que conviene saber antes de ejecutar:

- **Las rutas de los datos.** Los ficheros leen `datos/` respecto de donde se
  ejecutan: lánzalos siempre desde la raíz del repositorio.
- **Los ficheros que se generan.** El cuaderno de Python guarda `ventas.csv` y
  `ventas.parquet` en su carpeta. Esos ficheros no están en el repositorio:
  `.gitignore` los deja fuera.
- **Los errores a propósito.** Varias lecciones ejecutan una consulta sabiendo
  que falla, para ver el error. En los `.sql` de aquí va comentada y explicada,
  para que el fichero se ejecute entero.

El cuaderno de Python se abre en VS Code con el entorno del proyecto, o se
comprueba entero:

```bash
uv run jupyter nbconvert --to notebook --execute --stdout 08-sintaxis-avanzada/07-sql-python/consultas_python.ipynb > /dev/null
```

Ningún ejemplo de este repositorio llama a un modelo de lenguaje: todo se
ejecuta con DuckDB o con PostgreSQL en tu ordenador, y no gasta saldo.

## Las prácticas y su comprobador

Cada práctica trae el enunciado al principio del `.sql` y un comprobador que
falla hasta que la resuelves:

```bash
cd 07-joins-subconsultas
uv run python practicas/practica_1.py
uv run python practicas/practica_1.py practicas/soluciones/practica_1_resuelta.sql
```

## Las piezas para llevar a un proyecto

En [`piezas/`](piezas/) hay dos piezas que no salen en ninguna lección y que
sirven para empezar un proyecto propio: un cliente de consultas con reintentos
y registro, y un evaluador de `.sql` con su informe. Tienen sus pruebas en
[`pruebas/`](pruebas/):

```bash
uv run pytest
```

## El flujo de comprobación

Está en [`.github/workflows/comprobar.yml`](.github/workflows/comprobar.yml):
instala las bibliotecas y DuckDB, levanta PostgreSQL, descarga los datos,
comprueba la estructura del repositorio, ejecuta todas las consultas, el
cuaderno, los ejemplos de las chuletas, las pruebas y las soluciones de las
prácticas. También comprueba que las plantillas, sin resolver, fallan.

## Los datos: Brújula

Brújula es una tienda de material de montaña que no existe. Los datos son
inventados y van de enero de 2024 a diciembre de 2025. `datos/LEEME.txt`, que
trae el zip, explica qué hay en cada fichero.

| Fichero | Qué es |
|---|---|
| `ventas.csv` | Dos años de ventas, una fila por producto vendido |
| `pedidos.csv` | Un pedido por fila: cliente, fecha, canal y estado |
| `lineas_pedido.csv` | Los productos de cada pedido |
| `productos.csv` | Catálogo: categoría, precio y coste |
| `clientes.csv` | Clientes: ciudad, fecha de alta y captación |
| `opiniones.csv` | Puntuación de 1 a 5 de algunos pedidos |
| `exportacion_pedidos.csv` | Una exportación sin limpiar, con sus errores |
| `ventas_semana.csv` | Una semana de ventas, una fila por producto vendido |

## Lo que no está aquí

Las lecciones del curso, sus vídeos y sus capturas; los retos evaluables, con
sus plantillas y sus soluciones; y el proyecto final del curso. Eso está en el
campus, en el [itinerario de Data Analytics](https://certidevs.com/itinerarios/data-analytics/).

## Licencia

El código se publica con la licencia [MIT](LICENSE), titular CertiDevs. Úsalo,
cópialo y adáptalo.
