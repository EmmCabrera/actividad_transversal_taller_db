-- Creación dela base de datos
CREATE DATABASE If NOT EXISTS techgadgetsdb;
-- Selección de la base de datos 
USE techgadgetsdb;
-- Cración y definición de bases de datos
CREATE TABLE productos (
sku VARCHAR(50) PRIMARY KEY,
categoria VARCHAR(50) NOT NULL,
nombre VARCHAR(100) NOT NULL,
costo_promedio  DECIMAL(12,2) NOT NULL,
fecha_creacion DATE DEFAULT (current_date())
);
CREATE TABLE clientes (
id_cliente VARCHAR(50) PRIMARY KEY,
nombre VARCHAR(100) NOT NULL,
telefono VARCHAR(10) NOT NULL,
correo  VARCHAR(100) NOT NULL,
rfc  VARCHAR(13) NOT NULL,
fecha_alta DATE DEFAULT (current_date())
);
CREATE TABLE pedidos (
id_pedido INT AUTO_INCREMENT PRIMARY KEY,
fecha DATE DEFAULT (current_date()),
id_cliente VARCHAR(50) NOT NULL,
items JSON NOT NULL,
total DECIMAL(10, 2) NOT NULL,
-- Definición de la Clave Foránea para los ids de clientes en los pedidos
CONSTRAINT fk_cliente_venta 
	FOREIGN KEY (id_cliente) 
	REFERENCES clientes(id_cliente)
ON DELETE CASCADE 
ON UPDATE CASCADE
);
CREATE TABLE empleados (
id_empleado INT AUTO_INCREMENT PRIMARY KEY,
puesto VARCHAR(50) NOT NULL,
horario VARCHAR(50) NOT NULL,
nombre VARCHAR(100) NOT NULL,
telefono VARCHAR(10) NOT NULL,
correo  VARCHAR(100) NOT NULL,
rfc  VARCHAR(13) NOT NULL,
fecha_alta DATE DEFAULT (current_date())
);


