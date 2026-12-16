-- En el curso esta consulta falla en PostgreSQL: GROUP BY ALL no existe ahí.
-- La versión que funciona en todos los motores es GROUP BY p.canal.
SELECT
    p.canal,
    round(sum(l.unidades * l.precio * (1 - l.descuento)), 2) AS importe
FROM pedidos AS p
JOIN lineas AS l ON l.pedido_id = p.pedido_id
WHERE p.estado = 'Entregado'
GROUP BY ALL
ORDER BY importe DESC;
