
--Store Procedure

CREATE DATABASE bdstored;
go

CREATE OR ALTER PROC spu_persona_saludar
    @nombre VARCHAR (50) --Parametro de entrada
AS
BEGIN
    PRINT 'HOLA ' +@nombre;
END;







GO
EXEC spu_persona_saludar 'Juan';
EXEC spu_persona_saludar 'Juan';
EXEC spu_persona_saludar 'Juan';

SELECT CustomerID, CompanyName, City, Country
INTO customers
FROM 
NORTHWND.dbo.Customers;
GO





USE bdstored


CREATE OR ALTER PROC spu_cliente_consultarporid
@Id CHAR(10)
AS 
BEGIN
SELECT 
    CustomerID AS [NUMERO],
    CompanyName AS [CLIENTE], 
    City AS [CIUDAD], 
    Country AS [PAIS]
FROM customers
WHERE CustomerID = @Id;
;
END

EXEC spu_cliente_consultarporid 'ALFKI';






SELECT 
    CustomerID AS [NUMERO],
    CompanyName AS [CLIENTE], 
    City AS [CIUDAD], 
    Country AS [PAIS]
FROM customers



SELECT * FROM 
customers
WHERE EXISTS (SELECT 1 
FROM customers
WHERE CustomerID = 'ANTONT')


GO



DECLARE @valor INT 
SET @valor = (SELECT 1 
FROM customers
WHERE CustomerID = 'ANTON')

IF @valor = 1
BEGIN 
    PRINT 'Si existe'

END
ELSE
BEGIN 
PRINT 'No existe'
END





GO


CREATE OR ALTER PROC spu_cliente_consultarporid2
@Id CHAR(10)
AS 
BEGIN
SELECT 
    CustomerID AS [NUMERO],
    CompanyName AS [CLIENTE], 
    City AS [CIUDAD], 
    Country AS [PAIS]
FROM customers
WHERE CustomerID = @Id;
;
END

EXEC spu_cliente_consultarporid 'ALFKI';



GO


GO
CREATE OR ALTER PROC spu_cliente_consultarporid3
    @Id CHAR(10)
AS
BEGIN
    SET NOCOUNT ON;

    IF LEN(@Id) > 5
    BEGIN
       --RAISERROR('El ID del cliente debe ser menor o igual a 5 caracteres.',16,1);
      THROW 50002, 'Operación no permitida: división por cero.', 1;
        RETURN;
    END;
IF EXISTS
(SELECT 1 
FROM customers
WHERE CustomerID =@Id )

BEGIN
 SELECT
        CustomerID AS [NUMERO],
        CompanyName AS [CLIENTE],
        City AS [CIUDAD],
        Country AS [PAIS]
    FROM customers
    WHERE CustomerID = @Id
    --RETURN;
END
   ELSE
   BEGIN
   PRINT 'No hay coincidencia'
   END
END;
GO


EXEC spu_cliente_consultarporid3 'ANTON'

DECLARE @ID AS CHAR(10) = (SELECT CustomerID FROM customers WHERE CustomerID = 'ANTON');
EXEC spu_cliente_consultarporid3 @ID;


DECLARE @id3 CHAR(10)
SELECT @ID3 (SELECT CustomerID FROM customers WHERE CustomerID = 'ANTON');
EXEC spu_cliente_consultarporid3 @id3;


--PARAMETROS OUTPUT
GO
CREATE OR ALTER PROC spu_operacion_sumar
    @a int, 
    @b int, 
    @resultado INT OUTPUT
AS
BEGIN
SET @resultado = @a + @b; 
END

--UTILIZAR LA VARIBLE DE SALIDA 
DECLARE @res INT
EXEC spu_operacion_sumar 4,5 , @res OUTPUT;
SELECT @res AS [SUMA];
GO 


--CREAR UN ESTOR PROCEDURE PARA CALCULAR EL AREA DE UN  TRIANGULO


GO 
CREATE OR ALTER PROC spu_calcular_triangulo
    @h DECIMAL,
    @b DECIMAL,
    @resultado DECIMAL OUTPUT
AS 
    BEGIN
    SET @resultado = (@b*@h)/2
    END

GO
DECLARE @res1 INT
EXEC spu_calcular_triangulo 4,8,@res1 OUTPUT;
SELECT @res1 AS [Area];
GO
--UTILIZAR LA VARIABLE DE SALID





/*============================ Logica dentro del SP ===========================*/

--Crear un sp que evalue la edad de una persona
CREATE OR ALTER PROC usp_Persona_EvaluarEdad 

    @EDAD INT

AS 
BEGIN
    IF @EDAD >= 18 AND @EDAD <=45
    BEGIN
        PRINT('ERES UN ADULTO DIN PENSION')
    END
    ELSE
        PRINT('ERES DE MAYOR DE EDAD')

END


go


EXEC usp_Persona_EvaluarEdad 22;
EXEC usp_Persona_EvaluarEdad @edad =50;
GO
CREATE OR ALTER PROC usp_Valor_Imprimir
    @n AS INT
AS
BEGIN
    IF @n <=0
    BEGIN
        PRINT('ERROR: VALOR NO VALIDO')
        RETURN;
    END 
    DECLARE @i AS INT
    SET @i = 1 

  
    BEGIN
        WHILE (@i<=@n)
        BEGIN
                PRINT CONCAT ('ESTE ES EL NUMERO: ',@i)
                SET @i = @i +1;
                END
    END
END
GO


EXEC usp_Valor_Imprimir 100


GO 
CREATE OR ALTER PROC usp_Valor_Imprimir2
    @n AS INT
AS
BEGIN
    IF @n <=0
    BEGIN
        PRINT('ERROR: VALOR NO VALIDO')
        RETURN;
    END 
    DECLARE @i AS INT
    DECLARE @j INT = 1;
    SET @i = 1 

  
    BEGIN
        WHILE (@i<=@n)
        
                BEGIN
                WHILE(@j <= 10)
                BEGIN
                    PRINT(CONCAT (@i, ' * ', @j, ' = ', @i*@j, CHAR(13) + CHAR(10)))
                    SET @j = @j +1
                END
                    PRINT(CHAR(13) +CHAR(10))
                    SET @i = @i+1
                    SET @j =1

                END
    END
END
GO


EXEC usp_Valor_Imprimir2 10
GO

/*========================================== CASE ==============================================*/

--SIRVE PARA EVALUAR  CONDICIONES COMO UN SWITCH O UN IF MULTIPLE
CREATE OR ALTER PROC usp_Calificacion_Evaular
    @calificacion INT 
AS

BEGIN
  SELECT 
     CASE 
        WHEN @calificacion >=90 THEN 'EXELENTE'
        WHEN @calificacion >=70 THEN 'APROBADO'
        WHEN @calificacion>=60 THEN 'REGULAR'
        ELSE 'NO ACREDITO'
        END AS Resultado;
  
END;
GO

EXEC usp_Calificacion_Evaular 80




USE NORTHWND

SELECT 
ProductName AS [PRODUCTO],
UnitPrice AS [PRECIO],
    CASE 
        WHEN UnitPrice >= 200 THEN 'CARO'
        WHEN UnitPrice >= 100 THEN 'MEDIO'
        ELSE 'BARATO'

    END AS [CATEGORIA]
   -- (SELECT MAX(UnitPrice) FROM Products)
        

FROM Products
/*
GO
CREATE OR ALTER PROC usp_comision_ventas 
    @idCliente NCHAR(10)
AS 
    BEGIN
    IF LEN(@idCliente) > 5
    BEGIN
        PRINT('EL TAÑANO DEL ID DEL CLIENTE DEBE SER DE 5')
        RETURN;
    END


    IF NOT EXISTS(SELECT 1 FROM Customers WHERE CustomerID = @idCliente)
    BEGIN
        PRINT('EL CLIENTE NO EXISTE')
        RETURN;
    END

    DECLARE @comicion DECIMAL (10,2)
    DECLARE @total MONEY 
    
     
     SET @total  = (
        SELECT SUM(UnitPrice*Quantity)
         FROM [Order Details] AS od
         INNER JOIN Orders AS o  
         ON  o.OrderID =od.OrderID
         WHERE CustomerID = @idCliente
         
         )

    SET @comicion = 
    CASE 
        WHEN @total > 19000 THEN 5000
        WHEN    @total >15000 THEN 2000
        WHEN    @total > 10000 THEN 1000
        ELSE 500
    END


    PRINT CONCAT('VENTA TOTAL DEL CLIENTE ',  @total,CHAR(13) + CHAR(10), 'COMICION: ', @comicion
    , 'VENTAS MAS COMICION ' + (@total + @comicion) )

    END;
    GO

*/


EXEC usp_comision_ventas ALFKI

uSE bdstored
SELECT * FROM customers















    
--TODO: CONTINUAR CON EL CASE DE DESCUENTO DE COMISICON Y TERMINAR EL STORED 

    SELECT o.CustomerID, SUM(od.Quantity *od.UnitPrice) AS [TOTAL]
    FROM [Order Details] AS od 
    INNER JOIN Orders AS o 
    ON o.OrderID = od.OrderID
    GROUP BY o.CustomerID






PRINT('HOLA PRUEBA')



    END
GO
}

































GO 
SELECT * FROM [Order Details]








/*=================================== CRUD CON STORED ==================================*/

--EJEMPLO CON INSERT 

USE bdstored

CREATE TABLE productos 
(
    id int IDENTITY,
    nombre VARCHAR(50),
    precio DECIMAL(10,2)

);
GO 
/*SP PARA INSERT*/
CREATE OR ALTER PROC usp_insertarCliente
--PARAMETROS DE ENTRADA 
@nombre VARCHAR(50),
@precio DECIMAL(10,2)

AS 
    BEGIN
    INSERT INTO productos (nombre,precio)
    VALUES(@nombre,@precio)

    END;


EXEC usp_insertarCliente 'Chocolate amargo', 150


GO
--SP PARA UPDATE
USE bdstored
GO
CREATE OR ALTER PROC usp_actuzlizar_precio
--VALORES DE ENTRADA
    @id INT, 
    @precio DECIMAL(10,2)
    
AS 
    BEGIN
    IF EXISTS (SELECT 1 FROM productos WHERE id = @id)
    BEGIN
        UPDATE productos
        SET precio= @precio
        WHERE id =@id
        PRINT 'THE MODICATION WAS FOUND'
        RETURN;
    END;
    PRINT 'the modification was not found'
   
    END;
GO

--Ejecucion}}}
EXEC usp_actuzlizar_precio 12,78.6
EXEC usp_actuzlizar_precio 1, 1006106.9
GO



--SP PARA DELETE
CREATE OR ALTER PROC usp_Eliminar_Producto
@id AS INT 
AS
BEGIN 
    IF EXISTS(SELECT 1 FROM productos   WHERE id =@id)
    BEGIN
        DELETE productos
        WHERE id = @id
    END
    END;


/*=================================== MANEJO DE ERRORER ==================================*/

GO
--SIN MANEJO DE ERRORES
SELECT 10/0
--ESTO GENERA UN ERROR O UNA ECEPCION Y DETIENE LA EJECUCION
BEGIN TRY 
    SELECT 10/0
END TRY
BEGIN CATCH
    PRINT 'OCURRIO UN ERROR :('
END CATCH


GO
BEGIN TRY
    SELECT 10/0
END TRY
BEGIN CATCH
    PRINT 'MENSAJE: '+ ERROR_MESSAGE();
    PRINT 'NUMERO: ' + CAST(ERROR_NUMBER() AS VARCHAR);
    PRINT 'LINEA: ' + CAST(ERROR_LINE() AS VARCHAR);
END CATCH



GO
--USO CON INSERT 

CREATE  TABLE productos2
(
    id int,
    nombre VARCHAR(50),
    precio DECIMAL(10,2)

);
-- Primero asegurarte que no haya valores NULL en id

INSERT INTO productos2
    VALUES(1, 'Pitufo', 359.0)
    
BEGIN TRY
    INSERT INTO productos2
    VALUES(1, 'Quemadita', 359.0)
    

END TRY
BEGIN CATCH
     PRINT 'Error al insertar: '+ ERROR_MESSAGE();
END CATCH






USE bdstored

SELECT * FROM productos2
--EJEMPLO DE USO DE UNA TRANSACCION
BEGIN TRANSACTION;
SELECT * FROM customers;
SELECT * FROM productos2;

INSERT INTO productos2
    VALUES (2, 'Pitufina', 56.900)
ROLLBACK;-- CANCELA LA TRANSACCION
COMMIT;--CONFRIMA LA TRANSACCION






GO 

/*======================================== USO DE TRANSACCIONES ===============================================*/


--EJERCIO PARA VERIFIAR DONDE EL TRY CATCH SE VUELVE PODEROSO

BEGIN TRY
    BEGIN TRANSACTION;
    INSERT INTO productos2 
    VALUES (3, 'Charro negro', 123.0);

    INSERT INTO productos2
    VALUES (3, 'Pantera rosa',345.0)
    COMMIT;  
END TRY
BEGIN CATCH
    ROLLBACK;
    PRINT 'SE HIZO ROLBACK CON ERROR'
    PRINT 'ERROR'+ ERROR_MESSAGE();
END CATCH


-- VALIDAR SI UNA TRANSACCION ESTA ACTIVA 
BEGIN TRY
    BEGIN TRANSACTION;
    INSERT INTO productos2 
    VALUES (3, 'Charro negro', 123.0);

    INSERT INTO productos2
    VALUES (3, 'Pantera rosa',345.0)
    COMMIT;  
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK;
    PRINT 'SE HIZO ROLBACK CON ERROR'
    PRINT 'ERROR'+ ERROR_MESSAGE();
END CATCH




SELECT CustomerID, CompanyName, City, Country
INTO customers
FROM 
NORTHWND.dbo.Customers;
GO

CREATE TABLE clientes(
 cliente_id int not null primary key,     --- primary key
 nombre nvarchar (50) not null,
 apellido_paterno nvarchar (20) not null,
 apellido_materno nvarchar (20)
)


CREATE DATABASE bdProyecto

USE bdProyecto
SELECT ProductID AS [id],
ProductName AS [Nombre],
UnitPrice AS [Precio],
UnitsInStock AS [Existencia]
INTO Productos
FROM 
NORTHWND.dbo.Products

GO

CREATE TABLE Ventas(
 IdVenta int not null primary key IDENTITY,     --- primary key
 Fecha DATETIME NOT NULL,
 Cliente int NOT NULL
)

GO 
 CREATE TABLE  DetalleVenta(
    IdVenta INT NOT NULL,
    IdProducto Int NOT NULL,
    PrecioVenta MONEY NOT NULL,
    Cantidad int NOT NULL CONSTRAINT
    Pk_DetalleVenta
    PRIMARY KEY(IdVenta,IdProducto),
    CONSTRAINT fk_DV_Productos
    FOREIGN KEY (IdProducto)
    REFERENCES INTO Productos(IdProducto)
    

 );



SELECT CustomerID as [IdCliente],
CompanyName as [Nombre],
Country as [Pais],
City as [Ciudad]
INTO Cliente
FROM
NORTHWND.dbo.Customers
















































