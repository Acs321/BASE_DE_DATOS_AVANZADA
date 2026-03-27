/*

una vista (view) es una tabla birtual vasada en una una consulta
sirve para reutilizar logica, simplificar consulstas y controlar accesos
Existen 2 tipos de vista:
--Vistas almacenadas(SQL SERVER vista indexadas)
Sintaxis: 

CREATE OR ALTER VIEW vw_nombre 
as  
definicion de la vista 




*/

use bdexercises;
--Selecionar todas las ventas por cliente 
--Fecha de venta y estado

--Buenas practicas: 
--Nombre de las vista vw_
--Evitar el SELECT * dentro de las vistas
--Si se nesesita oredenar hazlo a al consultar la vista

--DE DEFINICION
CREATE VIEW vw_ventas_totales
AS 
SELECT
	v.VentaId,
	v.ClienteId,
	v.FechaVenta,
	v.Estado,
SUM	(dv.Cantidad * dv.PrecioUnit *(1-dv.Descuento/100)) as [Total]
FROM Ventas as v
INNER JOIN  DetalleVenta as dv
on v.VentaId =dv.VentaId
GROUP BY v.VentaId,
v.ClienteId,
v.FechaVenta,
v.Estado;

--Trabajar con la lista
SELECT 
	vt.VentaId ,
	vt.ClienteId,
	c.Nombre,
	vt.Total
,DATEPART(MONTH, vt.FechaVenta) as [Mes]
FROM vw_ventas_totales  as vt
INNER JOIN Clientes AS c
on vt.ClienteId= c.ClienteId
WHERE DATEPART (MONTH , FechaVenta)  = 1  
AND Total >= 3130;

--CREAR UNA VISTA QUE SE LLAME vw_detalle_extendido 
--que muestre la ventaid, cliente(Nombre), producto
--Categoria(Nombre), cantidad vendida, precio de la venta
--total de cada linea de trabajo, cada transaccion


--En la vista seleccionar 50 lineas ordenada por la venta id 


select 
dv.DetalleId,
dv.VentaId,
v.ClienteID,
dv.ProductoId
from DetalleVenta as dv
INNER JOIN 
Ventas as v
on dv.VentaId = v.VentaId

