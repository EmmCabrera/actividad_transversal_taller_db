SELECT 
    CONCAT(
        '<empleados>\n',
        GROUP_CONCAT(
            CONCAT(
                '  <empleado id="', id_empleado, '">\n',
                '    <nombre>', nombre, '</nombre>\n',
                '    <puesto>', puesto, '</puesto>\n',
                '    <correo>', correo, '</correo>\n',
                '  </empleado>'
            ) SEPARATOR '\n'
        ),
        '\n</empleados>'
    ) AS reporte_xml
FROM empleados;
SET @xml_data = '
<permisos>
    <item><desc>descargar_facturas</desc></item>
    <item><desc>anular_pedidos</desc></item>
</permisos>';

INSERT INTO permisos (descripcion)
SELECT ExtractValue(@xml_data, '/permisos/item[1]/desc')
UNION ALL
SELECT ExtractValue(@xml_data, '/permisos/item[2]/desc');