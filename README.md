# sql-analisis-datos

Código, datos y prácticas del curso **SQL para análisis de datos** de
[CertiDevs](https://certidevs.com/itinerarios/data-analytics/), uno de los
repositorios que acompañan a la carrera de Data Analytics.

Aquí está el material de trabajo del curso: las consultas de cada lección,
ejecutables de principio a fin con los datos de Brújula en DuckDB, y algún
extra para practicar. **No sustituye al curso**: las explicaciones, las
capturas y los retos evaluables están en el campus.

## Cómo empezar

Necesitas [uv](https://docs.astral.sh/uv/), [VS Code](https://code.visualstudio.com/)
y DuckDB. Desde esta carpeta:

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

## Qué hay dentro

| Módulo | Lecciones | Carpeta |
|---|---|---|
| 1. Tu primera consulta | 4 | [`01-primera-consulta`](01-primera-consulta/) |
| 2. Filtrar y ordenar | 4 | [`02-filtrar-ordenar`](02-filtrar-ordenar/) |
| 3. Agrupar y resumir | 5 | [`03-agrupar-resumir`](03-agrupar-resumir/) |
| 4. Unir tablas | 5 | [`04-unir-tablas`](04-unir-tablas/) |
| 5. Preguntas de varios pasos | 5 | [`05-preguntas-varios-pasos`](05-preguntas-varios-pasos/) |
| 6. Entregar resultados | 4 | [`06-entregar-resultados`](06-entregar-resultados/) |

Cada lección es una carpeta `NN-nombre` con su `README.md` y sus consultas.
Cada `README` dice qué hay y cómo se ejecuta; la explicación del tema está en
la lección del curso.

### Módulo 1. Tu primera consulta

| Lección | Carpeta | Qué lleva |
|---|---|---|
| De la hoja de cálculo a la base de datos | `01-base-de-datos` | `consultas.sql` |
| Instalar DuckDB y cargar los datos | `02-instalar-duckdb` | Solo las órdenes de instalación |
| Elegir columnas con SELECT | `03-select-columnas` | `consultas.sql` |
| Conocer una tabla que no es tuya | `04-conocer-tabla` | `consultas.sql` |

### Módulo 2. Filtrar y ordenar

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Filtrar filas con WHERE | `01-where-condiciones` | `consultas.sql` |
| Buscar textos con LIKE e ILIKE | `02-buscar-textos` | `consultas.sql` |
| Ordenar con ORDER BY y LIMIT | `03-ordenar-resultados` | `consultas.sql` |
| Cuando falta el dato, NULL | `04-valores-nulos` | `consultas.sql` |

### Módulo 3. Agrupar y resumir

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Contar, sumar y calcular medias | `01-agregaciones` | `consultas.sql` |
| Agrupar con GROUP BY | `02-group-by` | `consultas.sql` |
| Filtrar grupos con HAVING | `03-having` | `consultas.sql` |
| Clasificar con CASE y sacar porcentajes | `04-case-porcentajes` | `consultas.sql` |
| Ventas por mes, trimestre y día | `05-fechas-periodos` | `consultas.sql` |

### Módulo 4. Unir tablas

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Claves y relaciones entre tablas | `01-claves-relaciones` | `consultas.sql` |
| Unir dos tablas con INNER JOIN | `02-inner-join` | `consultas.sql` |
| Lo que falta, con LEFT JOIN | `03-left-join` | `consultas.sql` |
| Cuando el total sale de más | `04-totales-duplicados` | `consultas.sql` |
| Apilar resultados con UNION ALL | `05-union-resultados` | `consultas.sql` |

### Módulo 5. Preguntas de varios pasos

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Una consulta dentro de otra | `01-subconsultas` | `consultas.sql` |
| Consultas por pasos con WITH | `02-cte-with` | `consultas.sql` |
| El mejor de cada grupo con ventanas | `03-ventana-ranking` | `consultas.sql` |
| Acumulados y comparación con el mes anterior | `04-ventana-evolucion` | `consultas.sql` |
| Clientes que repiten | `05-clientes-repiten` | `consultas.sql` |

### Módulo 6. Entregar resultados

| Lección | Carpeta | Qué lleva |
|---|---|---|
| Guardar una consulta como vista o tabla | `01-tablas-vistas` | `consultas.sql` |
| Limpiar una exportación con SQL | `02-limpiar-con-sql` | `consultas.sql` |
| SQL desde Python y ficheros Parquet | `03-sql-python` | `consultas_python.ipynb` |
| Tu SQL en PostgreSQL y en la nube | `04-otros-motores` | `consultas_duckdb.sql` y `postgresql/` |

Cada módulo termina con una [chuleta](01-primera-consulta/chuleta.md) con las
órdenes que más se usan y una carpeta `practicas/` con prácticas nuevas y sus
soluciones en `practicas/soluciones/`.

## Cómo se ejecuta el código

Cada `consultas.sql` crea las tablas desde los CSV de `datos/` al principio,
así que se ejecuta solo. Desde la raíz del repositorio:

```bash
duckdb -batch < 01-primera-consulta/01-base-de-datos/consultas.sql
```

El cuaderno de la lección de Python se abre en VS Code con el entorno del
proyecto, o se comprueba entero:

```bash
uv run jupyter nbconvert --to notebook --execute --stdout 06-entregar-resultados/03-sql-python/consultas_python.ipynb > /dev/null
```

Tres detalles que conviene saber antes de ejecutar:

- **Las rutas de los datos.** Los `consultas.sql` leen `datos/` respecto de
  donde se ejecutan: lánzalos siempre desde la raíz del repositorio.
- **Los ficheros que se generan.** El cuaderno de Python guarda `ventas.csv` y
  `ventas.parquet` en su carpeta. Esos ficheros no están en el repositorio:
  `.gitignore` los deja fuera.
- **Los errores a propósito.** Varias lecciones ejecutan una consulta sabiendo
  que falla, para ver el error. En los `.sql` de aquí va comentada y explicada,
  para que el fichero se ejecute entero.

El flujo de comprobación está en
[`.github/workflows/comprobar.yml`](.github/workflows/comprobar.yml): instala
las bibliotecas y DuckDB, descarga los datos y ejecuta todas las consultas, el
cuaderno y las soluciones de las prácticas. Las prácticas, que se rellenan a
mano, no se ejecutan sin resolver: su comprobador compara el resultado de tus
consultas con el esperado y falla hasta que aciertas.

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