-- Funciones ventana, segundo nivel
-- Curso SQL de CertiDevs.
--
-- El fichero crea sus tablas al principio, así que se ejecuta solo.
-- Con el contenedor de PostgreSQL del compose.yaml arrancado, desde la raíz:
--     psql -h localhost -p 5433 -U certidevs -d curso_sql -f 13-postgres-moderno/03-ventana-avanzadas/consultas.sql
--
--     duckdb -batch < 13-postgres-moderno/03-ventana-avanzadas/consultas.sql
--
-- Los comentarios con texto son los apartados de la lección del curso.



-- El frame GROUPS frente a ROWS y RANGE

WITH ventas_diarias (fecha, ventas) AS (
    VALUES
        (DATE '2026-01-01', 100),
        (DATE '2026-01-01', 200),
        (DATE '2026-01-02', 150),
        (DATE '2026-01-04', 50),   -- el 3 de enero no hubo ventas
        (DATE '2026-01-04', 50)
)
SELECT fecha, ventas,
    SUM(ventas) OVER (ORDER BY fecha, ventas ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) AS suma_rows,
    SUM(ventas) OVER (ORDER BY fecha RANGE BETWEEN INTERVAL '1 day' PRECEDING AND CURRENT ROW) AS suma_range,
    SUM(ventas) OVER (ORDER BY fecha GROUPS BETWEEN 1 PRECEDING AND CURRENT ROW) AS suma_groups
FROM ventas_diarias ORDER BY fecha, ventas;


-- La cláusula EXCLUDE

CREATE TABLE empleados (
    empleado_id INT PRIMARY KEY,
    departamento TEXT NOT NULL,
    salario NUMERIC(10,2) NOT NULL,
    tipo_contrato TEXT NOT NULL
);

INSERT INTO empleados VALUES
    (1, 'Soporte', 24000, 'temporal'),
    (2, 'Soporte', 30000, 'temporal'),
    (3, 'Soporte', 52000, 'indefinido'),
    (4, 'Ventas', 28000, 'indefinido'),
    (5, 'Ventas', 35000, 'temporal'),
    (6, 'Ventas', 42000, 'indefinido');

SELECT
    empleado_id,
    departamento,
    salario,
    ROUND(AVG(salario) OVER (
        PARTITION BY departamento
        ORDER BY empleado_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
        EXCLUDE CURRENT ROW
    ), 2) AS salario_medio_resto
FROM empleados
ORDER BY departamento, empleado_id;


-- IGNORE NULLS en LAG y LEAD

CREATE TABLE lecturas_sensor (
    sensor_id INT,
    instante TIMESTAMPTZ,
    temperatura NUMERIC
);

INSERT INTO lecturas_sensor VALUES
    (1, '2026-01-01 10:00+00', 21.5),
    (1, '2026-01-01 10:05+00', NULL),
    (1, '2026-01-01 10:10+00', NULL),
    (1, '2026-01-01 10:15+00', 22.1),
    (1, '2026-01-01 10:20+00', NULL),
    (1, '2026-01-01 10:25+00', 21.8);

SELECT sensor_id, instante, temperatura,
    LAG(temperatura) OVER w AS temp_anterior,
    LAG(temperatura) IGNORE NULLS OVER w AS temp_anterior_real
FROM lecturas_sensor
WINDOW w AS (PARTITION BY sensor_id ORDER BY instante);


-- Percentiles continuos y discretos

SELECT
    departamento,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY salario) AS mediana,
    PERCENTILE_DISC(0.5) WITHIN GROUP (ORDER BY salario) AS mediana_discreta,
    PERCENTILE_CONT(0.95) WITHIN GROUP (ORDER BY salario) AS p95,
    PERCENTILE_CONT(ARRAY[0.25, 0.5, 0.75]) WITHIN GROUP (ORDER BY salario) AS quartiles
FROM empleados
GROUP BY departamento;


-- Agregaciones ordenadas con WITHIN GROUP

SELECT
    departamento,
    MODE() WITHIN GROUP (ORDER BY tipo_contrato) AS contrato_mas_comun,
    RANK(50000) WITHIN GROUP (ORDER BY salario) AS rank_de_50k
FROM empleados
GROUP BY departamento;


-- Caso práctico: análisis de cohortes con detección de gaps

WITH eventos (user_id, evento_at, valido) AS (
    VALUES
        ('ana', TIMESTAMPTZ '2026-01-01 09:00:00+00', true),
        ('ana', TIMESTAMPTZ '2026-01-01 09:05:00+00', false),
        ('ana', TIMESTAMPTZ '2026-01-01 09:10:00+00', true),
        ('ana', TIMESTAMPTZ '2026-01-01 09:20:00+00', true),
        ('ana', TIMESTAMPTZ '2026-01-02 09:30:00+00', false),
        ('ana', TIMESTAMPTZ '2026-01-02 09:40:00+00', true)
), eventos_con_anterior AS (
    SELECT
        user_id,
        evento_at,
        valido,
        LAG(CASE WHEN valido THEN evento_at END) IGNORE NULLS
            OVER (PARTITION BY user_id ORDER BY evento_at) AS evento_at_anterior_valido
    FROM eventos
), intervalos_validos AS (
    SELECT
        user_id,
        evento_at,
        EXTRACT(EPOCH FROM (evento_at - evento_at_anterior_valido)) AS segundos_desde_anterior_valido
    FROM eventos_con_anterior
    WHERE valido AND evento_at_anterior_valido IS NOT NULL
), medianas_por_usuario AS (
    SELECT
        user_id,
        PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY segundos_desde_anterior_valido) AS mediana_segundos_user
    FROM intervalos_validos
    GROUP BY user_id
)
SELECT
    intervalos_validos.user_id,
    intervalos_validos.evento_at,
    intervalos_validos.segundos_desde_anterior_valido,
    medianas_por_usuario.mediana_segundos_user
FROM intervalos_validos
JOIN medianas_por_usuario USING (user_id)
ORDER BY intervalos_validos.user_id, intervalos_validos.evento_at;


-- Optimización de window functions

CREATE TABLE pagos (
    user_id INT NOT NULL,
    fecha DATE NOT NULL,
    monto NUMERIC(10,2) NOT NULL
);

INSERT INTO pagos
SELECT g % 100, DATE '2026-01-01' + g % 365, (g % 500) + 0.5
FROM generate_series(1, 20000) AS g;

ANALYZE pagos;

EXPLAIN (ANALYZE, BUFFERS)
SELECT
    user_id,
    SUM(monto) OVER (
        PARTITION BY user_id
        ORDER BY fecha
        GROUPS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    )
FROM pagos;

