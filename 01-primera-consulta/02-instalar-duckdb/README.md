# Instalar DuckDB

Esta lección no tiene consultas propias: prepara el ordenador. Estas son las
órdenes que se usan, en la terminal de VS Code dentro de la carpeta del
proyecto.

En Windows, para instalar uv:

```powershell
winget install --id=astral-sh.uv -e
```

En macOS o Linux:

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Y para instalar DuckDB, que queda disponible desde cualquier carpeta:

```bash
uv tool install duckdb-cli
duckdb --version
```

Con brujula.zip descargado y descomprimido, la base se abre con la interfaz:

```bash
duckdb brujula.duckdb -ui
```

En este repositorio las tablas se crean solas al principio de cada `consultas.sql`,
así que no hace falta crearlas a mano. La explicación paso a paso está en la
lección del curso.