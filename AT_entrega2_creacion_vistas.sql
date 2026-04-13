-- vista de top 3 clientes por monto
CREATE VIEW v_top3_clientes AS
SELECT 
    c.nombre,
    c.telefono,
    MONTH(p.fecha) AS mes,
    YEAR(p.fecha) AS anio,
    SUM(p.total) AS monto_total
FROM clientes c
LEFT JOIN pedidos p on c.id_cliente = p.id_cliente
GROUP BY c.id_cliente, anio, mes
ORDER BY monto_total DESC
LIMIT 3;
SELECT * FROM v_productos_clientes;
-- vista de items por cliente 
CREATE VIEW v_productos_clientes AS
SELECT 
    c.nombre AS cliente,
    c.telefono,
    p.fecha,
    jt.sku,
    jt.cantidad,
    jt.precio_unitario,
    (jt.cantidad * jt.precio_unitario) AS subtotal_producto
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente
CROSS JOIN JSON_TABLE(
    p.items,
    "$[*]" COLUMNS(
        sku VARCHAR(50) PATH "$.sku",
        cantidad INT PATH "$.qty",
        precio_unitario DECIMAL(10,2) PATH "$.price"
    )
) AS jt;