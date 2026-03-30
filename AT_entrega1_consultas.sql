-- Funciones de nivel registro
SELECT 
    id_cliente, 
    UPPER(nombre) AS nombre_mayusculas, 
    LOWER(correo) AS email_minúsculas,
    CONCAT('RFC: ', rfc) AS identificador_fiscal
FROM clientes;
-- Actualización de datos
UPDATE clientes 
SET telefono = '5599887766'
WHERE id_cliente = '2562-cl';
UPDATE clientes 
SET telefono = CASE 
    WHEN id_cliente = '2560-cl' THEN '5511223344'
    WHEN id_cliente = '2564-cl' THEN '5566778899'
END
WHERE id_cliente IN ('2560-cl', '2564-cl');
SELECT * FROM clientes;
-- Eliminación de datos 
DELETE FROM productos 
WHERE SKU = '5678-mx';
-- Consultas con múltiples tablas uso de JOIN
SELECT 
c.nombre,
p.id_pedido,
p.total
FROM pedidos p
INNER JOIN clientes c ON p.id_cliente = c.id_cliente;
SELECT 
    c.nombre, 
    c.correo, 
    p.id_pedido
FROM clientes c
LEFT JOIN pedidos p ON c.id_cliente = p.id_cliente
WHERE p.id_pedido IS NULL; 
-- Uso de Group by y Having
SELECT 
    id_cliente, 
    SUM(total) AS monto_total 
FROM pedidos
GROUP BY id_cliente;