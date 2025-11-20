# Crear y seleccionar la base de datos
CREATE DATABASE carnes_don_rafa;
USE carnes_don_rafa;

#Tabla De Proveedores
#Almacena información de los proveedores de ganado
CREATE TABLE proveedores (
	id_proveedor INT PRIMARY KEY,
    nombre VARCHAR(80),
    ciudad VARCHAR(50),
    telefono VARCHAR(20)
);

#Inserción de 10 proveedores de diferentes ciudades de Colombia
INSERT INTO proveedores VALUES
(1,'Ganadería La Esperanza','Medellín','3102222222'),
(2,'Ranchos del Norte','Montería','3153333333'),
(3,'Mega Vaca S.A','Sincelejo','3114444444'),
(4,'Cárnicos del Valle','Cali','3125555555'),
(5,'Ganaderos Unidos','Villavicencio','3109999999'),
(6,'Grupo Bovino','Pereira','3108888888'),
(7,'La Mejor Res','Bucaramanga','3111234567'),
(8,'AgroCarne','Medellín','3169876543'),
(9,'Santa María Ganadera','Armenia','3151919191'),
(10,'Zona Ganadera','Ibagué','3172020202');


#Tabla de Compras_Ganado
#Registra las compras de ganado realizadas a los proveedores
CREATE TABLE compras_ganado(
	id_compras INT PRIMARY KEY,
    id_proveedor INT,
    catidad_cabezas INT,
    precio_total DECIMAL(10,2),
    fecha DATE,
	FOREIGN KEY (id_proveedor) REFERENCES proveedores (id_proveedor)
);

#Registro de compras realizadas entre enero y abril de 2025
INSERT INTO compras_ganado VALUES
(1,1,20,40000000,'2025-01-02'),
(2,2,15,31000000,'2025-01-10'),
(3,3,22,45000000,'2025-02-12'),
(4,4,18,37000000,'2025-02-22'),
(5,5,25,52000000,'2025-03-01'),
(6,6,12,25000000,'2025-03-11'),
(7,7,30,61000000,'2025-03-21'),
(8,8,10,20000000,'2025-03-28'),
(9,9,14,29000000,'2025-04-01'),
(10,10,16,31000000,'2025-04-05');


#Tabla Plantas
#Información de las plantas de procesamiento
CREATE TABLE plantas(
	id_planta INT PRIMARY KEY,
    nombre VARCHAR(80),
    ciudad VARCHAR(50),
    capacidad_toneladas INT
);

#10 plantas distribuidas en diferentes ciudades
INSERT INTO plantas VALUES
(1,'Planta Norte','Medellín',400),
(2,'Planta Central','Bogotá',600),
(3,'Planta Valle','Cali',350),
(4,'Planta Llanos','Villavicencio',500),
(5,'Planta Costa','Barranquilla',450),
(6,'Planta Sol','Montería',300),
(7,'Planta Andes','Pereira',380),
(8,'Planta Dorada','Manizales',420),
(9,'Planta Río','Ibagué',390),
(10,'Planta Solinca','Neiva',360);


#Tabla De Empleados
#Registro del personal que trabaja en las plantas
CREATE TABLE empleados (
	id_empleado INT PRIMARY KEY,
    nombre VARCHAR (80),
    cargo VARCHAR (60),
    salario DECIMAL (10,2),
    id_planta INT,
    FOREIGN KEY (id_planta) REFERENCES plantas(id_planta)
);

#Empleados con diferentes cargos: Operarios, Supervisores, Calidad, Administradores
INSERT INTO empleados VALUES
(1,'Carlos Pérez','Operario',1800000,1),
(2,'María Ruiz','Supervisora',2500000,1),
(3,'Jorge Medina','Calidad',2200000,2),
(4,'Laura Díaz','Operaria',1700000,2),
(5,'José Zapata','Administrador',3000000,3),
(6,'Ana Gómez','Operaria',1600000,4),
(7,'Mario López','Calidad',2100000,4),
(8,'Lucía Fernández','Supervisora',2600000,5),
(9,'José Rivera','Operario',1650000,6),
(10,'Natalia Acosta','Operaria',1750000,7);

#Tabla De Productos
#Catálogo de productos cárnicos que se comercializan
CREATE TABLE productos (
	id_producto INT PRIMARY KEY,
    nombre VARCHAR(80),
    tipo VARCHAR(50),
	precio_kg DECIMAL(10,2)
);

#10 productos variados: carnes frescas, embutidos y procesados
INSERT INTO productos VALUES
(1,'Carne de res premium','Carne fresca',20000),
(2,'Chorizo tradicional','Embutido',16000),
(3,'Salchichón ranchero','Embutido',15000),
(4,'Carne molida especial','Carne fresca',18000),
(5,'Morcilla criolla','Embutido',12000),
(6,'Lomo fino','Carne fresca',25000),
(7,'Costilla parrillera','Carne fresca',22000),
(8,'Jamón cocido','Procesado',19000),
(9,'Salchicha económica','Procesado',10000),
(10,'Pepperoni','Embutido',24000);


#Tabla de Inventario
#Control de existencias de productos en kilogramos
CREATE TABLE inventario (
	id_inventario INT PRIMARY KEY,
    id_producto INT,
    cantidad_kg INT,
    fecha DATE,
	FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

#Inventario de productos entre enero y marzo 2025
INSERT INTO inventario VALUES
(1,1,2000,'2025-01-05'),
(2,2,1500,'2025-01-10'),
(3,3,1400,'2025-01-20'),
(4,4,1000,'2025-01-30'),
(5,5,900,'2025-02-05'),
(6,6,700,'2025-02-15'),
(7,7,850,'2025-02-25'),
(8,8,1200,'2025-03-05'),
(9,9,1600,'2025-03-15'),
(10,10,600,'2025-03-22');


#Tabla de Clientes
#Registro de clientes distribuidores
CREATE TABLE clientes (
	id_cliente INT PRIMARY KEY,
	nombre VARCHAR(80),
    ciudad VARCHAR(50),
    estado VARCHAR(50)
);

#10 clientes de diferentes ciudades, algunos activos y otros suspendidos
INSERT INTO clientes VALUES
(1,'Carnes Sabaneta','Medellín','Activo'),
(2,'Supermercado Olimpo','Cali','Activo'),
(3,'Carnicería el Rey','Bogotá','Activo'),
(4,'Charcutería San Luis','Medellín','Suspendido'),
(5,'Distribuidora La 14','Cali','Activo'),
(6,'La Hojita','Bucaramanga','Activo'),
(7,'Carnes Don Chucho','Manizales','Activo'),
(8,'Supermarket Caribe','Barranquilla','Activo'),
(9,'Granero Central','Ibagué','Suspendido'),
(10,'Mercar Fácil','Pereira','Activo');


#Tabla de ventas
#Registro de transacciones de venta
CREATE TABLE ventas(
	id_venta INT PRIMARY KEY,
    id_cliente INT,
    fecha DATE,
    total DECIMAL(10,2),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

#Ventas realizadas entre enero y marzo 2025
INSERT INTO ventas VALUES
(1,1,'2025-01-05',5000000),
(2,2,'2025-01-10',4200000),
(3,3,'2025-01-15',3800000),
(4,4,'2025-01-20',2100000),
(5,5,'2025-02-01',6000000),
(6,6,'2025-02-10',3200000),
(7,7,'2025-02-15',2900000),
(8,8,'2025-03-01',6500000),
(9,9,'2025-03-10',1800000),
(10,10,'2025-03-18',4100000);


#Tabla de detalle_ventas
#Detalle de productos vendidos en cada transacción
CREATE TABLE detalle_ventas (
	id_detalle INT PRIMARY KEY,
    id_venta INT,
    id_producto INT,
    cantidad_kg INT,
    FOREIGN KEY (id_venta) REFERENCES ventas(id_venta),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);


#Detalles de las 10 ventas registradas
INSERT INTO detalle_ventas VALUES
(1,1,1,80),
(2,2,2,60),
(3,3,6,40),
(4,4,9,50),
(5,5,3,120),
(6,6,4,70),
(7,7,5,90),
(8,8,7,100),
(9,9,8,60),
(10,10,6,65);


#Tabla de areas
#Diferentes áreas operativas de la empresa
CREATE TABLE areas(
	id_area INT PRIMARY KEY,
    nombre VARCHAR (80),
    responsable VARCHAR(80)
);

#10 áreas funcionales de la empresa
INSERT INTO areas VALUES
(1,'Corte','Carlos Pérez'),
(2,'Producción','María Ruiz'),
(3,'Empaque','Jorge Medina'),
(4,'Despacho','Laura Díaz'),
(5,'Calidad','José Zapata'),
(6,'Aseguramiento','Ana Gómez'),
(7,'Planeación','Mario López'),
(8,'Compras','Lucía Fernández'),
(9,'Ventas','José Rivera'),
(10,'Logística','Natalia Acosta');

#Mostrar todas las tablas
SELECT * FROM proveedores;
SELECT * FROM compras_ganado;
SELECT * FROM plantas;
SELECT * FROM empleados;
SELECT * FROM productos;
SELECT * FROM inventario;
SELECT * FROM clientes;
SELECT * FROM ventas;
SELECT * FROM detalle_ventas;
SELECT * FROM areas;
show tables;

#Subconsultas (SELECT)
SELECT nombre, precio_kg
FROM productos
WHERE precio_kg >
	(SELECT AVG(precio_kg) FROM productos); -- Subconsulta que calcula el precio promedio

# Consultar los clientes que tengan ventas mayores al promedio
SELECT nombre
FROM clientes
WHERE id_cliente IN(
	SELECT id_cliente FROM ventas
    WHERE total > (SELECT AVG(total) FROM ventas) -- Doble subconsulta
);

#Mostrar productos vendidos por encima del promedio de ventas en kg
SELECT nombre
FROM productos
WHERE id_producto IN (
	SELECT id_producto
    FROM detalle_ventas
    WHERE cantidad_kg > (
		SELECT AVG (cantidad_kg) FROM detalle _ventas)
);

#Sublenguaje DDL(Modificar Estructura)
#Agregar columna de email a proveedores
ALTER TABLE proveedores
ADD email VARCHAR(100);

#Cambiar el tamaño del campo "cargo" de empleados
ALTER TABLE empleados
ADD cargo VARCHAR(100);

#Sublenguaje DML (Modificar Datos)
#Actualizar salario de empleados operarios aumentando 5%
UPDATE empleados
SET salario = salario * 1.05
WHERE cargo = 'Operario';

#Eliminar clientes suspendidos
DELETE FROM clientes
WHERE estado = 'Suspendido';

#TCL(Control de Transacciones)
START TRANSACTION;

UPDATE inventario
SET cantidad_kg = cantidad_kg - 100
WHERE id_producto = 1;
INSERT INTO ventas VALUES (11,3,'2025-04-01',3000000);

#Si algo falla, se puede usar ROLLBACK para deshacer los cambios
COMMIT;

#DCL (Seguridad)

#Crear un nuevo usuario llamado 'aprendiz' con contraseña '12345'
CREATE USER 'aprendiz'@'localhost' IDENTIFIED BY '12345';

#Otorgar permisos de SELECT (consultar) e INSERT (insertar)
#al usuario 'aprendiz' en todas las tablas de la base de datos
GRANT SELECT , INSERT ON carnes_don_rafa.* TO 'aprendiz'@'localhost';