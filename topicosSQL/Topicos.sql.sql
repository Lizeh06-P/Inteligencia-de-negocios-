IF NOT EXISTS (SELECT name From sys.databases WHERE name = N'miniBD')
BEGIN
	CREATE DATABASE miniBD
	COLLATE Latin1_General_100_CI_AS_SC_UTF8;
END
Go

USE miniBD;
go

--Creación de tablas
IF OBJECT_ID ('clientes', 'U') IS NOT NULL DROP TABLE clientes;

CREATE TABLE clientes(
 IdCliente INT NOT NULL,
 Nombre NVARCHAR(100),
 Edad INT,
 Ciudad NVARCHAR(100),
 CONSTRAINT pk_clientes
 PRIMARY KEY (idcliente)
);
go

IF OBJECT_ID ('productos', 'U') IS NOT NULL DROP TABLE productos;

CREATE TABLE productos(
 Idproducto int primary key,
 NombreProducto NVARCHAR(200),
 Categoria NVARCHAR(200),
 Precio DECIMAL(12,2)
);
GO

/*
 ====================== Inserción de regristros en las tablas =================
 */


 INSERT INTO clientes
 VALUES(1, 'Ana Torres', 25, 'Ciudad de México');

 INSERT INTO clientes (IdCliente, Nombre, Edad, Ciudad)
 VALUES(2, 'Luis Perez', 34, 'Guadalajara');

 INSERT INTO clientes (IdCliente, Edad, Nombre, Ciudad)
 VALUES (3, 29, 'Soyla Vaca', NULL);

 INSERT INTO clientes (IdCliente, Nombre, Edad)
 VALUES (4, 'Natacha', 41);

 INSERT INTO clientes (IdCliente, Nombre, Edad, Ciudad)
 VALUES (5, 'Sofia Lopez', 19, 'Chapulhuacan'),
		(6, 'Laura Hernandez', 38, NULL),
		(7, 'Victor Trujillo', 25, 'Zacualtipan');
GO

CREATE OR ALTER PROCEDURE sp_add_customer
@Id INT, @Nombre NVARCHAR (100), @edad INT, @ciudad NVARCHAR (100)
AS
BEGIN
	INSERT INTO clientes (IdCliente, Nombre, Edad, Ciudad)
	VALUES (@Id, @Nombre, @edad, @ciudad);
END;
GO

EXEC sp_add_customer 8, 'Carlos Ruiz', 41, 'Monterrey';
EXEC sp_add_customer 9, 'Jose Angel Perez', 41, 'Salte si Puedes';

SELECT * 
FROM clientes;

SELECT COUNT(*) AS [Numero de Clientes]
FROM clientes;

--Mostrar todos los clientes ordenados por edad de menor a mayor
SELECT UPPER (Nombre) AS [Cliente], edad, UPPER (Ciudad) AS [Ciudad]
FROM clientes
ORDER BY Edad DESC;

--Listar los clientes que viven en Guadalajara
SELECT UPPER (Nombre) AS [Cliente], edad, UPPER (Ciudad) AS [Ciudad]
FROM clientes
WHERE Ciudad = 'Guadalajara';

--Listar los clientes con una edad mayor o igual a 30
SELECT UPPER (Nombre) AS [Cliente], edad, UPPER (Ciudad) AS [Ciudad]
FROM clientes
WHERE Edad >= 30;

--Listar los clientes cuya ciudad sea nula
SELECT UPPER (Nombre) AS [Cliente], edad, UPPER (Ciudad) AS [Ciudad]
FROM clientes
WHERE Ciudad IS NULL;

--Reeplaxar en la consulta las ciudades nulas por la palabra DESCONOCIDA 
--(sin modificar los datos originales)
SELECT UPPER (Nombre) AS [Cliente], edad, 
ISNULL (UPPER (ciudad), 'DESCONOCIDO') AS [ciudad]
FROM clientes;

SELECT UPPER (Nombre) AS [Cliente], edad, 
ISNULL (UPPER (ciudad), 'DESCONOCIDO') AS [ciudad]
FROM clientes
WHERE Edad BETWEEN 20 AND 35
	  AND
	  Ciudad IN ('Guadalajara', 'Chapulguacan');

/*
==================== Actualización de Datos ===========================
*/

SELECT * 
FROM clientes;

UPDATE clientes
SET Ciudad = 'Xochitlan'
WHERE IdCliente = 5;

UPDATE clientes
SET Ciudad = 'Sin ciudad'
WHERE Ciudad IS NULL;

UPDATE clientes
SET Edad = 30
WHERE IdCliente BETWEEN 3 AND 6;

UPDATE clientes
SET Ciudad = 'Metropoli'
WHERE Ciudad IN ('ciudad de México', 'Guadalajara', 'Monterrey');

UPDATE clientes
SET Nombre = 'Juan Perez',
	Edad = 27,
	Ciudad = 'Ciudad Gotica'
WHERE IdCliente = 2;

UPDATE clientes
SET Nombre = 'Cliente Premiun'
WHERE Nombre LIKE 'A%';

UPDATE clientes
SET Nombre = 'Silver customer'
WHERE Nombre LIKE 'er%';

UPDATE clientes
SET Edad = (Edad * 2)
WHERE Edad >= 30 AND Ciudad = 'Metropili';

/*
==================== Eliminación de Datos ===========================
*/

SELECT * 
FROM clientes;

DELETE FROM clientes
WHERE Edad BETWEEN 25 AND 30;

DELETE clientes
WHERE Nombre LIKE '%r';

TRUNCATE TABLE clientes;

/*
=================== Store prosedures de update, delete y select ========================
*/
go

CREATE OR ALTER PROCEDURE  sp_update_customers

	@id INT,
	@nombre NVARCHAR(100),
	@edad INT,
	@ciudad NVARCHAR(100)
AS
BEGIN
	UPDATE clientes
	SET Nombre= @nombre,
		Edad = @edad,
		Ciudad = @ciudad
	WHERE IdCliente = @id;
END;
GO

EXEC sp_update_customers 
7, 'Benito Kano', 24, 'Lima los Pies'

EXEC sp_update_customers 
@ciudad = 'Martinez de la Torre', 
@edad = 56, @id = 3, 
@nombre = 'Toribio Trompudo';



-- Ejercicio completo donde se pueda insertar  datos en una tabla 
--principal (encabezado ) y en una tabla de talle utilizando sp.

--esta es la tabla  principal 

CREATE TABLE Ventas(
IdVenta int identity (1,1) primary key,
FechaVenta datetime  not null default getdate(),
Cliente nvarchar(100) not null,
Total Decimal (10,2) null
);


--tabla detalle 
create table  Detalledeventa (
IdDetalle int identity (1,1) primary key,
IdVenta int not null,
Producto nvarchar(100) not null,
Cantidad int not null,
PRECIO DECIMAL (10,2) NOT NULL,
CONSTRAINT pk_detalleVenta_venta
FOREIGN KEY (IdVenta)
REFERENCES Ventas(IdVenta)

);


--create un tipo de tabla (Table Type)
-- este tipo de tabla servira como estructura para enviar los detalles al sp

GO

create type TipoDetalleVentas as table(
Producto nvarchar(100),
Cantidad int,
Precio Decimal(10,2)

);

GO
--crear el store procedure 

--el sp insertara el encabezado y luego todo los detalles utilizando el tipo de talla 
GO
create or alter procedure InsertarVentaConDetalle
@Cliente nvarchar (100),
@Detalle TipoDetalleVentas READONLY
AS
BEGIN
SET NOCOUNT ON;


DECLARE @IdVenta INT;

BEGIN TRY
BEGIN TRANSACTION;


--INSERTAR TABLE PRINCIPAL 
INSERT INTO ventas (Cliente)
values(@Cliente);

--optener el id recien generado

set @IdVenta = SCOPE_IDENTITY();

---INSERTAR EN LOS DETALLER (TABLA DETALLER )
INSERT INTO  Detalledeventa(IdVenta,Producto,Cantidad,PRECIO)

SELECT @IdVenta, Producto,Cantidad, Precio
FROM @Detalle;


--total de ventas calcular 

update  Ventas
SET Total =(SELECT SUM(Cantidad * Precio) FROM @Detalle)

WHERE IdVenta =@IdVenta
;



COMMIT TRANSACTION;

END TRY
BEGIN CATCH

 ROLLBACK TRANSACTION;
 THROW;
 END CATCH;

END;
GO

--EJECUTAR  EL SP CON DATOS DE PRUEBAS 

DECLARE  @MisDetalles as TipoDetalleVentas

--insertar los productos en el type table

insert into @MisDetalles (Producto,Cantidad,Precio)
values 
('Laptop',1,15000),
('Mouse',2,300),
('Teclado',1,500),
('Pantalla',5,4500);


-- Ejecutar el sp
Exec InsertarVentaConDetalle @cliente='uriel edgar', @Detalles = @MisDetalles

GO 

select * from ventas

select * from DetalleDeVenta


---funciones integradas (Built-in functions)