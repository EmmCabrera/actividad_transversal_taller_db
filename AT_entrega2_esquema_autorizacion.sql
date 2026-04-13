-- Crear tabla de permisos
CREATE TABLE permisos (
    id_permiso INT AUTO_INCREMENT PRIMARY KEY,
    descripcion VARCHAR(100) NOT NULL UNIQUE
);

-- Tabla para asignar permisos a puestos
CREATE TABLE puesto_permisos (
    puesto VARCHAR(50), 
    id_permiso INT,
    PRIMARY KEY (puesto, id_permiso),
    FOREIGN KEY (id_permiso) REFERENCES permisos(id_permiso)
);
