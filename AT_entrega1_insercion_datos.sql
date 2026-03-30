-- Selección de la base de datos 
USE techgadgetsdb;
-- Insertar 5 items nuevos
INSERT  productos (sku, categoria, nombre, costo_promedio)
VALUES
('3456-mx', 'televisiones', 'pantalla 32 pulgadas', 3200.00),
('4567-mx', 'laptops', 'laptop gamer i7', 15000.50),
('5678-mx', 'perifericos', 'mouse inalambrico', 450.00),
('6789-mx', 'almacenamiento', 'ssd 1tb nvme', 1200.00),
('7890-mx', 'audio', 'audifonos bluetooth', 850.00);
SELECT * FROM productos;
INSERT  clientes (id_cliente, nombre, telefono, correo,rfc)
VALUES
('2560-cl', 'Jaun Perez', '1234567890', 'juan@email.com','123456789jp10'),
('2561-cl', 'Alejandra Golzales', '3456789012', 'alejandra@email.com','123456789ag10'),
('2562-cl', 'Adrian Valderrama', '4567890123','adrian@email.com','123456789av10'),
('2563-cl', 'Jose Lopez', '4567123489', 'jose@email.com','123456789jl10'),
('2564-cl', 'Ana Castillo', '9876123405', 'ana@email.com','123456789ac10');
INSERT  empleados (id_cliente, nombre, telefono, correo,rfc)
VALUES
('2560-cl', 'Jaun Perez', '1234567890', 'juan@email.com','123456789jp10'),
('2561-cl', 'Alejandra Golzales', '3456789012', 'alejandra@email.com','123456789ag10'),
('2562-cl', 'Adrian Valderrama', '4567890123','adrian@email.com','123456789av10'),
('2563-cl', 'Jose Lopez', '4567123489', 'jose@email.com','123456789jl10'),
('2564-cl', 'Ana Castillo', '9876123405', 'ana@email.com','123456789ac10');
INSERT INTO empleados (puesto, horario, nombre, telefono, correo, rfc) 
VALUES 
('Gerente de Tienda', '09:00 - 18:00', 'Carlos Mendoza Salinas', '5512345678', 'carlos.mendoza@techgadgets.mx', 'MESC850101HDF'),
('Soporte Técnico', '08:00 - 17:00', 'Ana Karen López', '5598765432', 'ana.lopez@techgadgets.mx', 'LOBA920515J32'),
('Asesor de Ventas', '11:00 - 20:00', 'Roberto Gómez Vera', '5544332211', 'roberto.gomez@techgadgets.mx', 'GOVR881120K45'),
('Especialista en Redes', '09:00 - 18:00', 'Elena Ríos Pineda', '5566778899', 'elena.rios@techgadgets.mx', 'RIPE950312L98'),
('Almacenista', '07:00 - 16:00', 'Fernando Ortiz', '5522114455', 'fernando.ortiz@techgadgets.mx', 'OIFL900808MN1');
INSERT INTO pedidos (id_cliente, items, total) 
VALUES 
('2560-cl', '[{"sku": "3456-mx", "qty": 1, "price": 3200.00}]', 3200.00),
('2561-cl', '[{"sku": "4567-mx", "qty": 1, "price": 15000.50}, {"sku": "5678-mx", "qty": 1, "price": 450.00}]', 15450.50),
('2562-cl', '[{"sku": "6789-mx", "qty": 2, "price": 1200.00}]', 2400.00),
('2563-cl', '[{"sku": "7890-mx", "qty": 1, "price": 850.00}]', 850.00),
('2564-cl', '[{"sku": "5678-mx", "qty": 2, "price": 450.00}, {"sku": "7890-mx", "qty": 1, "price": 850.00}]', 1750.00);
INSERT INTO pedidos (id_cliente, items, total) 
VALUES 
('2564-cl', '[{"sku": "3456-mx", "qty": 1, "price": 3200.00}]', 3200.00),
('2563-cl', '[{"sku": "4567-mx", "qty": 1, "price": 15000.50}, {"sku": "5678-mx", "qty": 1, "price": 450.00}]', 15450.50),
('2564-cl', '[{"sku": "6789-mx", "qty": 2, "price": 1200.00}]', 2400.00),
('2561-cl', '[{"sku": "7890-mx", "qty": 1, "price": 850.00}]', 850.00),
('2560-cl', '[{"sku": "5678-mx", "qty": 2, "price": 450.00}, {"sku": "7890-mx", "qty": 1, "price": 850.00}]', 1750.00);