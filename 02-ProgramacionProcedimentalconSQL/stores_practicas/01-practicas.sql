use bdproyecto
GO
CREATE OR ALTER PROC usp_insertarVenta
@idClente NCHAR (5),
@idproducto INT,
@cantidad INT,
AS  
BEGIN
    DECLARE @exixtencia INT
    BEGIN TRY
        IF  NOT EXISTS (SELECT 1 FROM Cliente WHERE IdCliente = @idClente )
        BEGIN
            THROW 50001, 'EL CLIENTE NO EXIXTE ', 1;
        END
        --INSERCICONA A LA TABALA VENTA,
        --VERIVICAR EN STOCK 
        BEGIN TRANSACTION
        -- INSERTAR VENTAS
        --VERIFICAR EL PRECIO DEL PRODUCTO
        -- INSERTAR EN DETALLEVENTA
        -- ACTUALIZAR EL STOCK EN PRODUCTO
    END TRY
    BEGIN CATCH
        if @@ROWCOUNT > 0
        ROLLBACK;
        PRINT 'ERROR '+ ERROR_MESSAGE(); 

    END CATCH

END 