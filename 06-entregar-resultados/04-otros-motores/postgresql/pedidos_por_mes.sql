-- Pedidos de enero y febrero de 2025 por mes, con to_char de PostgreSQL.
SELECT to_char(fecha, 'YYYY-MM') AS mes, count(*) AS pedidos
FROM pedidos
WHERE fecha >= DATE '2025-01-01' AND fecha < DATE '2025-03-01'
GROUP BY mes
ORDER BY mes;
