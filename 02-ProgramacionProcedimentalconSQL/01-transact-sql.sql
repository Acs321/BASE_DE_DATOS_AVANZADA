/*=======================Variables========================*/
DECLARE @Edad INT
SET @Edad = 43

SELECT @Edad AS Edad

PRINT CONCAT ('La edad es: ', ' ',@Edad)


/*==============================Ejercicios con variables=================================*/
/*
    1.Declarar una variable llamada precio
    -Asiganrle el valor de 150
    -Calcular el iva del 16%
    -Mostrar el total
 */

 DECLARE @Precio MONEY = 150 --Se le asigna un valor inicial
 DECLARE @Total MONEy 

 SET @Total = (150 * 1.16)
SELECT @Total AS [Total]



/*====================================== IF/ELSE ===============================*/


DECLARE @Edad2 INT 
SET @Edad2 = 17

IF @Edad2 >= 18
BEGIN
    PRINT 'ES MAYOR '
    PRINT 'FELICIDADES' 
END
ELSE 
    PRINT 'ES MENOR DE EDAD'




/*======================================EJERCICIO IF/ELSE ===============================*/
/*
1. Crear una variable 
2. Evaluar si es mayor a 70, imprimir 'Aprobado', sino 'Reprobado'

*/

DECLARE @Calificacion DECIMAL
SET @Calificacion = 75

IF @Calificacion >= 70
    BEGIN
    PRINT 'APROBADO'
    PRINT 'FELICIDADES'
    END
ELSE 
PRINT 'REPROBADO'




--TODO: CICLO WHIELW

DECLARE @contador INT  = 1;

DECLARE @contador2 INT;
SET @contador2 = 1;


WHILE @contador <= 5
BEGIN
    WHILE @contador2 <=5
BEGIN
PRINT CONCAT(@contador, '-' , @contador2);
SET @contador2 = @contador2 +1;
END

    SET @contador2 = 1;
    SET @contador = @contador2 +1;
END;
GO


--imprime los numeros del 10 al 1


DECLARE @number INT
SET @number = 10

WHILE @number >=1
BEGIN
PRINT @number 
SET @number = @number -1

END




/*====================== STORED PROCEDURE ====================*/

USE NORTHWND
GO
CREATE OR ALTER PROCEDURE usp_mensaje_saludar 
AS
BEGIN
    PRINT (' 
    Hola mundo TRANSACT-SQL
    ');

END;


EXECUTE usp_mensaje_saludar
GO

EXEC usp_mensaje_saludar
GO
/*
Elimina un sp

DROP PROCEDURE usp_mensaje_saludar
*/


/*========================== Ejecicion=============================*/

--Crear un store proceduder que imprima la fecha actual

CREATE OR ALTER PROCEDURE usp_fecha_actual
AS 
BEGIN
PRINT SYSDATETIME() 
END

EXEC usp_fecha_actual

--========================================================
GO
CREATE OR ALTER PROC usp_fecha_mostrar
AS 
BEGIN
SELECT GETDATE(); 
END

EXEC usp_fecha_mostrar


--========================================================
GO
CREATE OR ALTER PROC usp_fecha_mostrar_print
AS 
BEGIN
PRINT GETDATE(); 
END
EXEC usp_fecha_mostrar_print
GO

--Crear un store proceduder que muestre el nombre de la base datos actual

CREATE OR ALTER PROCEDURE usp_nombredb_mostrar
AS
BEGIN
SELECT DB_NAME()AS [Nombre db]
END 

EXEC usp_nombredb_mostrar


--Store Procedure

CREATE DATABASE bdstored;
go
CREATE OR ALTER spu_persona_saludar
    @nombre VARCHAR (50) --Parametro de entrada
AS
BEGIN
    PRINT 'HOLA' +@nombre;
END;
go





