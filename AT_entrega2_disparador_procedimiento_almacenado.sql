-- procedimiento almacenado
ALTER TABLE pedidos ADD COLUMN id_empleado VARCHAR(50);
DELIMITER //

CREATE PROCEDURE sp_reporte_rendimiento_empleado(
    IN p_id_empleado INT,
    IN p_mes INT,
    IN p_anio INT
)
BEGIN
    -- Validamos si el empleado existe antes de procesar
    IF EXISTS (SELECT 1 FROM empleados WHERE id_empleado = p_id_empleado) THEN
        SELECT 
            e.nombre,
            e.puesto,
            COUNT(p.id_pedido) AS total_pedidos,
            SUM(p.total) AS monto_generado
        FROM empleados e
        INNER JOIN pedidos p ON e.id_empleado = p.id_empleado
        WHERE e.id_empleado = p_id_empleado 
          AND MONTH(p.fecha) = p_mes 
          AND YEAR(p.fecha) = p_anio
        GROUP BY e.id_empleado;
    ELSE
        SELECT 'Error: Empleado no encontrado' AS mensaje;
    END IF;
END //

DELIMITER ;
-- Disparador 
CREATE TABLE auditoria_puestos (
    id_log INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT,
    puesto_anterior VARCHAR(50),
    puesto_nuevo VARCHAR(50),
    fecha_cambio DATETIME,
    usuario_bd VARCHAR(50)
);
DELIMITER //

CREATE TRIGGER tr_auditoria_cambio_puesto
AFTER UPDATE ON empleados
FOR EACH ROW
BEGIN
    -- Solo disparamos si el puesto realmente cambió
    IF OLD.puesto <> NEW.puesto THEN
        INSERT INTO auditoria_puestos (
            id_empleado, 
            puesto_anterior, 
            puesto_nuevo, 
            fecha_cambio, 
            usuario_bd
        )
        VALUES (
            OLD.id_empleado, 
            OLD.puesto, 
            NEW.puesto, 
            NOW(), 
            USER()
        );
    END IF;
END //

DELIMITER ;