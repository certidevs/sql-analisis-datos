-- El primer pedido de cada canal con un CTE: la forma de evitar QUALIFY,
-- que PostgreSQL no tiene.
WITH numerada AS (
    SELECT
        pedido_id,
        canal,
        fecha,
        row_number() OVER (PARTITION BY canal ORDER BY fecha) AS orden
    FROM pedidos
)
SELECT canal, pedido_id, fecha
FROM numerada
WHERE orden = 1
ORDER BY canal;
