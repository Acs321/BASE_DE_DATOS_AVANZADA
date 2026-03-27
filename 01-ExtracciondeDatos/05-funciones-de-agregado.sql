/*
FUNCIONES DE AGREGADO	
COUNT(*)
COUNT(CAMPO)
MAX()
MIN()
AVG()
SUM()

GRUP BY 
HAVING

Nota: Estas funiones por si solas generan un resultado escalar 
En ortas palabras un registro 
*/



USE Northwind;

SELECT * FROM Orders;


--COUNT (*)
SELECT COUNT(*) AS [NUMERO DE ORDENES]  
FROM Orders;



SELECT 
COUNT(ShipRegion) AS [Numero de regiones ]
FROM Orders;


SELECT MAX(OrderDate) AS [ULTIMA FECHA DE C0MPRA]
FROM Orders;


SELECT MAX(UnitPrice) AS [EL PRECIO MAS CARO]
FROM Products;


SELECT MIN(UnitsInStock) AS [ESTOCK MINIMO ]
FROM Products;


--CUAL ES EL TOTAL DE VENTAS REALIZADAS 


SELECT *,(UnitPrice * Quantity -(1-Discount)) AS [IMPORTE]
FROM [Order Details];



SELECT 

SUM(UnitPrice * Quantity -(1-Discount)) AS [TOTAl]
FROM [Order Details];



SELECT 
-- Suma los datos

/*


-------|--------|-------|-------

*/




SELECT
ROUND (SUM(UnitPrice * Quantity -(1-Discount)),2) AS [TOTAl]
FROM [Order Details];



--SELECIONAR EL PROMEDIO DE VENTAS 
SELECT
ROUND (AVG(UnitPrice * Quantity -(1-Discount)),2)
AS [TOTAl]
FROM [Order Details];


--SELECIONAR El NUMERO DE ORDENES REALIZADAS A ALEMANIA

SELECT *
FROM Orders;

SELECT *
FROM Orders
WHERE ShipCountry = 'Germany';

SELECT COUNT(*) AS [Total de ordenes de alemania]
FROM Orders
WHERE ShipCountry = 'Germany';

SELECT COUNT(*) AS [Total de ordenes de alemania]
FROM Orders
WHERE ShipCountry = 'Germany'
AND CustomerID = 'LEHMS';



--GRUP BY 
--SELECIONAR LA SUMA DE LAS CANTIDADES VENDIDAS DE CADA
--OrdenID  (agrupada)

SELECT 

COUNT( OrderID),SUM(Quantity) as [Total de cantidades]

FROM [Order Details];


SELECT 

OrderID,SUM(Quantity) as [Total de cantidades]

FROM [Order Details]
GROUP BY OrderID 
;


select *
from 
[Order Details]




SELECT 

OrderID,Max(Quantity) as [Total de cantidades]

FROM [Order Details]
GROUP BY OrderID 
;



SELECT 

OrderID,count(Quantity) as [Total de cantidades]

FROM [Order Details]
GROUP BY OrderID 
;


--SELECIONAR EL NUMERO DE PRODUCTOS POR CATEGORIA

select *
From Products;


--Va a agrupar
SELECT CategoryID, COUNT(*) AS [PRODUCTOS POR CATEGORIA]
FROM Products
GROUP BY CategoryID 
;

--OBTENER EL TOTAL DE PEDIDOS REALIZADOS POR CADA CLIENTE

SELECT CustomerID, COUNT(*) AS [NO. PRODUCTOS POR CLIENTE]
FROM Orders
GROUP BY CustomerID;

SELECT 
c.CategoryName as [Categorias],
COUNT(*) as [Numero de productos]
FROM  Products as p
INNER JOIN Categories as c
ON p.CategoryID = c.CategoryID
WHERE c.CategoryName in ('Beverages','Meat/Poultry')
group by c.CategoryName;

--OBTENRER EL TOTAL DE PEDIDIDOS QUE HA ATENDIDO CADA EMPLEADO

 


--VENTAS TOTALES POR PRODUCTO


--CALCULAR CUANTOS PEDIDOS SE RELIZARON POR AÑO 


--CUENTOS PRODUCTOS OFRECE CADA PROVEDOR 



en la rama-exteraciondeDatos
git add .
git commit -m "Consultas simples, Operadores relacionales,
logicos, like, in"

git checkOut MAin // Cambiar a main 
 git mernchs rama esctraciondedatos
 git brancha -extracion de datos
 git branch rama-joins
 git MERGE 