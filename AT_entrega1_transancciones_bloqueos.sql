-- Iniciamos el bloque atómico
START TRANSACTION;
-- 1. Verificamos existencia del cliente
SELECT id_cliente INTO @cliente_existe FROM clientes WHERE id_cliente = '2560-cl';
-- 2. Verificamos existencia del SKU
SELECT sku INTO @producto_existe FROM productos WHERE sku = '3456-mx';
-- 3. Lógica de inserción condicionada
-- Si ambos SELECT devolvieron datos, procedemos. 
INSERT INTO pedidos (id_cliente, items, total) 
SELECT '2560-cl', '[{"sku": "3456-mx", "qty": 1, "price": 3200.00}]', 3200.00
WHERE @cliente_existe IS NOT NULL AND @producto_existe IS NOT NULL;
COMMIT;
-- Iniciamos el bloque atómico

START TRANSACTION;
-- 1. Verificamos existencia del cliente
SELECT id_cliente INTO @cliente_existe 
FROM clientes 
WHERE id_cliente = '2560-cl';
-- 2. BLOQUEO: Verificamos el SKU y bloqueamos la fila para otros procesos
-- El 'FOR UPDATE' impide que otra transacción modifique este producto 
-- mientras procesamos el pedido.
SELECT sku INTO @producto_existe 
FROM productos 
WHERE sku = '3456-mx' 
FOR UPDATE;
-- 3. Lógica de inserción condicionada
-- Solo se ejecuta si ambos registros fueron encontrados y bloqueados
INSERT INTO pedidos (id_cliente, items, total) 
SELECT '2560-cl', '[{"sku": "3456-mx", "qty": 1, "price": 3200.00}]', 3200.00
WHERE @cliente_existe IS NOT NULL AND @producto_existe IS NOT NULL;
-- 4. Al hacer COMMIT, se liberan automáticamente los bloqueos
COMMIT;