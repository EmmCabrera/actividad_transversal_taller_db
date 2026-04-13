SELECT * FROM empleados;
INSERT INTO permisos (descripcion) VALUES 
('ver_ventas_totales'), 
('editar_inventario'), 
('soporte_sistemas'), 
('gestionar_nomina');
-- Permisos para el Gerente 
INSERT INTO puesto_permisos (puesto, id_permiso) 
SELECT 'Gerente de Tienda', id_permiso FROM permisos; 

-- Permisos para Soporte y Redes 
INSERT INTO puesto_permisos (puesto, id_permiso) VALUES 
('Soporte Técnico', 3),
('Especialista en Redes', 3);

-- Permisos para Ventas
INSERT INTO puesto_permisos (puesto, id_permiso) VALUES 
('Asesor de Ventas', 1);

-- Permisos para Almacén (Fernando Ortiz)
INSERT INTO puesto_permisos (puesto, id_permiso) VALUES 
('Almacenista', 2);
SELECT 
    e.nombre, 
    e.puesto, 
    p.descripcion AS permiso_asignado
FROM empleados e
JOIN puesto_permisos pp ON e.puesto = pp.puesto
JOIN permisos p ON pp.id_permiso = p.id_permiso
WHERE e.id_empleado = 2;