# Fundamentos Progamables
1. ¿Que es la parte programable de T-SQL?
Es todo lo que permite; 
    - usar variables
    - Control de flujo
    - Crear Procedimeintos almacendas  (store procedures)
    - Manejar Errores
    - Crear Funciones
    - Usar transacciones
    - Disparadores (Trigers)

Nota: Es convertir sql en un lenguaje casi com C/Java pero dentro del Engine o del motor

2. Variable
Una variable almacena un avalor temporal
```SQL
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





3. IF/ELSE
Permite ejecutar un codigo segun una condicion


sql 
DECLARE @Calificacion DECIMAL
SET @Calificacion = 75

IF @Calificacion >= 70
    BEGIN
    PRINT 'APROBADO'
    PRINT 'FELICIDADES'
    END
ELSE 
PRINT 'REPROBADO'


```

4. WHILE 
```sql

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


```




## Procedimientos Almacenados (Stored Procedures)

5. 👌 ¿Que es un Stored Procedures? 
Es un bloque de codigo  guardado en la base de datos que 
se puede ejecutar cuando se requiera

```sql

CREATE PROCEDURE usp_objeto_accion
[Parametrs] 
AS 
BEGIN
    --Body 
END

```
```sql

CREATE PROC usp_objeto_accion
[Parametrs] 
AS 
BEGIN
    --Body 
END



```
```sql

CREATE OR ALTER PROCEDURE usp_objeto_accion
[Parametrs] 
AS 
BEGIN
    --Body 
END



```

```sql

CREATE OR ALTER PROC usp_objeto_accion
[Parametrs] 
AS 
BEGIN
    --Body 
END



```

2 Parametros un Store Procedures

Los parameteros permiten enviar datos a los sp
```sql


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

```






3. Parametros OUTPUT

Los parametros OUTPUT devuelven valores alo usuario

```sql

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



DECLARE @res1 INT
EXEC spu_calcular_triangulo 4,8,@res1 OUTPUT;
SELECT @res1 AS [Area];
GO
--UTILIZAR LA VARIABLE DE SALID



```

4. Lógica dentro del sp

Podemos usar:
- IF
- IF/ELSE
- VARIABLES
- CASE

```sql




-Crear un sp que evalue la edad de una persona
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


```

## 5. STORED PROCEDURES CON INSERT, UPDATE Y DELETE 

los SP para el manejo de un CRUD  

- CREATE { INSERT }
- READ { SELECT }
- UPDATE { UPDATE }
- DELETE { DELETE }

```sql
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
```


## 6. Manejo de errores

se utiliza el TRY CATH 

Sintaxis
```SQL
BEGIN TRY
    --CODIGO QUE PUEDE GENERAR ERRORES
END TRY

BEGIN CATCH
    -- CODIGO QUE SE EJECUTA CUANDO SUGE EL ERROR
END CATCH

```

Obtener informacion del error  `CATCH`, SQL Server tiene funciones especiales:
Dentro del 
| Funcion           | Descripcion         |
| :---              | :---                |
| ERROR_MESAGE()    | Mensaje  del error  |
| ERROR_NUMBER()    | Numero del error    |
| ERROR_LINE()      | Linea donde ocurrio |
| ERROR_PROCEDURE() | Procedimineto       |
| ERROR_SEVERITY()  | Nivel de gravedad   |
| ERROR_STATE()     | Estado de error     |

```sql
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

/*======================================== USO DE TRANSACCIONES===============================================*/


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
```

>NOTA : ERRORES QUE NO CAPTURAN EL TRY-CATCH
    -ERRORES DE COMPILAZION(EJ. Tabla que no existe)
    -ERRORES  DE SINTAXIS

```SQL
    BEGIN TRY 
        SELECT * FROM Tblque no existe
    END TRY
    BEGIN CATCH
        PRINT 'NO ENTRA AQUI'
    END 
```
