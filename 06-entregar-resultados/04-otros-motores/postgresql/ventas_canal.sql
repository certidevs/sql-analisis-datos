-- La consulta de siempre, sin cambios: en PostgreSQL sale igual que en DuckDB.
SELECT
    p.canal,
    count(DISTINCT p.pedido_id) AS pedidos,
    round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) AS importe
FROM pedidos AS p
JOIN lineas AS l ON l.pedido_id = p.pedido_id
WHERE p.estado = 'Entregado'
GROUP BY p.canal
ORDER BY importe DESC;
