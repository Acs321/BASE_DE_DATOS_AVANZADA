CREATE DATABASE db_trigders
GO
use db_trigders
GO
CREATE table Productos
(
    id INT PRIMARY KEY,
    nombre VARCHAR(50),
    precio DECIMAL(10,2)

);


--Ejercicio 1, Evento inserte
GO
CREATE OR ALTER TRIGGER trg_test_insert --CREAR EL ETRIGER
--CREAL LA TABALA PRIDUCTOS }
ON Productos -- TABLA ASOCIADA AL TRIGER
AFTER INSERT -- EVENTO QUE SE VA A DISPARARAR CON INSERT
AS 
BEGIN 
    SELECT * FROM inserted;
    SELECT * FROM Productos;
END

INSERT into Productos (id, nombre, precio)
VALUES(1, 'Bacalo', 300.5 )

INSERT into Productos (id, nombre, precio)
VALUES(2, 'oso negro', 95 )

INSERT into Productos (id, nombre, precio)
VALUES(3, 'kosako', 42 )

INSERT into Productos (id, nombre, precio)
VALUES(4, '30X30', 18 ),
      (5, 'CHARANDA' ,5.50)

INSERT into Productos (id, nombre, precio)
VALUES(6, 'Don peter', 18 ),
      (7, 'Presidente' ,5.50)

-- Eveto Delete

GO 
CREATE OR ALTER TRIGGER trg_test_delete
ON Productos
AFTER DELETE
AS 
BEGIN
    SELECT * FROM deleted
    SELECT * from inserted 
    SELECT * from Productos
END;



DELETE FROM Productos WHERE id = 1
GO

-- EVENTO UPDATE 
CREATE OR ALTER TRIGGER trg_test_update 
ON Productos
AFTER UPDATE 
AS 
BEGIN
    SELECT * FROM inserted;
    SELECT * FROM deleted;
END;


--REALIZAR UN TRIGGER QUE PERMITA CANSELAR LA OPERACION SI SE INSERTAN MAS DE UN REGISTRO AL MISMO TIEMPO

CREATE table Productos2
(
    id INT PRIMARY KEY,
    nombre VARCHAR(50),
    precio DECIMAL(10,2)

);



GO

CREATE OR ALTER TRIGGER trg_un_solo_registro
ON Productos2
AFTER INSERT
AS 
BEGIN 
--CONTAR EL NUMERO DE REGISTROS INSERTADOS 
    IF(SELECT COUNT(*) FROM inserted ) > 1
    BEGIN 
        RAISERROR ('Solo se permite insertar un registro a la vez ',16,1);
        ROLLBACK TRANSACTION;
    END
END


GO
INSERT into Productos2 (id, nombre, precio)
VALUES(1, 'Bacalo', 300.5 ),
(2, 'oso negro', 95 )


--REALIZAR UN TRIGGER QUE DETECTE UN CAMBIO EN EL PRECIO Y MANDE UN MESAJE QUE EL PRECIO SE CAMBIO

GO
CREATE OR ALTER TRIGGER trg_validar_cambio
ON Productos2
AFTER UPDATE 
AS 
BEGIN
    IF EXISTS (
        SELECT 1
        FROM inserted AS i
        INNER JOIN deleted AS d
            ON i.id = d.id
        WHERE i.precio <> d.precio
    )
    BEGIN 
        PRINT 'EL PRECIO SE CAMBIO';
    END
END

--TRIGGER QUE EVITE QUE SE CAMBIE EL PRECIO
GO
CREATE OR ALTER TRIGGER trg_evitar_cambio_precio
ON Productos2
AFTER UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM inserted AS i
        INNER JOIN deleted AS d
            ON i.id = d.id
        WHERE i.precio <> d.precio
    )
    BEGIN
       PRINT ('IMPOCIBLE, NO SE PUEDE CAMBIA EL PRECIO')
        ROLLBACK TRANSACTION;
    END
END
