--Básico (1-10)

--Lista todos los clientes mostrando CustomerID, CompanyName, City, Country.


USE NORTHWND;

SELECT *
FROM Customers


SELECT 
CustomerID AS ID,
CompanyName As [Nombre de compania],
City As [Ciudad],
Country AS Pais
FROM Customers;






--Muestra los productos con ProductName y UnitPrice, ordenados por precio ascendente.
SELECT *
FROM Products

SELECT 
ProductName as [Nombre del producto],
UnitPrice as [Presio unitario]
FROM Products
ORDER BY UnitPrice ;

--Obtén los empleados mostrando nombre completo (FirstName + LastName) y Title.
SELECT *
FROM Employees;

SELECT 
(FirstName + ' ' +LastName) AS [Nombre Completo],
Title AS Titulo
FROM Employees





--Lista los productos descontinuados (Discontinued = 1).
SELECT *
FROM Products
WHERE Discontinued =1;


--Muestra los pedidos (Orders) realizados en un año específico (ej. 1997).

SELECT *
FROM Orders	
WHERE DATEPART(YEAR,OrderDate) = 1997;

--Lista clientes de un país específico (ej. Country = 'USA').
SELECT *
FROM Customers
WHERE Country = ('Mexico')



--Muestra los 10 productos más caros.

SELECT TOP 10 *
FROM Products
ORDER BY UnitPrice DESC;


--Cuenta cuántos clientes hay por país.
SELECT Country, COUNT(*) AS [Clientes por pais]

FROM Customers
GROUP BY Country
ORDER BY Country;



	
USE Northwind;
GO

-- =========================================================
-- BASICO
-- =========================================================

-- 1) Obtén el precio promedio de todos los productos.
SELECT AVG(UnitPrice) AS PrecioPromedio
FROM Products;

-- 2) Lista pedidos que todavía no han sido enviados (ShippedDate IS NULL).
SELECT OrderID, CustomerID, OrderDate, RequiredDate, ShippedDate
FROM Orders
WHERE ShippedDate IS NULL;

-- 3) Lista todos los clientes mostrando CustomerID, CompanyName, City, Country.
SELECT CustomerID, CompanyName, City, Country
FROM Customers;

-- 4) Muestra productos con ProductName y UnitPrice ordenados por precio ascendente.
SELECT ProductID, ProductName, UnitPrice
FROM Products
ORDER BY UnitPrice ASC;

-- 5) Lista productos descontinuados.
SELECT ProductID, ProductName, Discontinued
FROM Products
WHERE Discontinued = 1;

-- 6) Muestra pedidos realizados en 1997.
SELECT OrderID, CustomerID, OrderDate
FROM Orders
WHERE YEAR(OrderDate) = 1997;

-- 7) Lista clientes de USA.
SELECT CustomerID, CompanyName, Country
FROM Customers
WHERE Country = 'USA';

-- 8) Muestra los 10 productos más caros.
SELECT TOP 10 ProductID, ProductName, UnitPrice
FROM Products
ORDER BY UnitPrice DESC;

-- 9) Cuenta cuántos clientes hay por país.
SELECT Country, COUNT(*) AS ClientesPorPais
FROM Customers
GROUP BY Country
ORDER BY ClientesPorPais DESC;

-- 10) Cuenta pedidos sin enviar por país de destino.
SELECT ShipCountry, COUNT(*) AS PedidosSinEnviar
FROM Orders
WHERE ShippedDate IS NULL
GROUP BY ShipCountry
ORDER BY PedidosSinEnviar DESC;

-- =========================================================
-- INTERMEDIO (11-20)
-- =========================================================

-- 11) Une Products con Categories para mostrar ProductName y CategoryName.
SELECT p.ProductID, p.ProductName, c.CategoryName
FROM Products AS p
INNER JOIN Categories AS c ON p.CategoryID = c.CategoryID;

-- 12) Une Products con Suppliers para mostrar ProductName y proveedor.
SELECT p.ProductID, p.ProductName, s.CompanyName AS SupplierName
FROM Products AS p
INNER JOIN Suppliers AS s ON p.SupplierID = s.SupplierID;

-- 13) Muestra cada pedido con el nombre del cliente (Orders + Customers).
SELECT o.OrderID, o.OrderDate, o.CustomerID, c.CompanyName AS CustomerName
FROM Orders AS o
INNER JOIN Customers AS c ON o.CustomerID = c.CustomerID;

-- 14) Muestra cada pedido con el empleado que lo atendió (Orders + Employees).
SELECT
    o.OrderID,
    o.OrderDate,
    e.EmployeeID,
    e.FirstName + ' ' + e.LastName AS EmployeeName
FROM Orders AS o
INNER JOIN Employees AS e ON o.EmployeeID = e.EmployeeID;

-- 15) Calcula el total por línea de detalle.
SELECT
    od.OrderID,
    od.ProductID,
    od.UnitPrice,
    od.Quantity,
    od.Discount,
    (od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalLinea
FROM [Order Details] AS od;

-- 16) Calcula el subtotal por pedido.
SELECT
    od.OrderID,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS SubtotalPedido
FROM [Order Details] AS od
GROUP BY od.OrderID
ORDER BY od.OrderID;

-- 17) Muestra cuántos pedidos hizo cada cliente.
SELECT
    o.CustomerID,
    COUNT(*) AS CantidadPedidos
FROM Orders AS o
GROUP BY o.CustomerID
ORDER BY CantidadPedidos DESC;

-- 18) Muestra el total de flete (Freight) por país de envío (ShipCountry).
SELECT ShipCountry, SUM(Freight) AS TotalFreight
FROM Orders
GROUP BY ShipCountry
ORDER BY TotalFreight DESC;

-- 19) Lista productos cuyo stock está por debajo de ReorderLevel.
SELECT ProductID, ProductName, UnitsInStock, ReorderLevel
FROM Products
WHERE UnitsInStock < ReorderLevel;

-- 20) Muestra categorías con cantidad de productos en cada una.
SELECT
    c.CategoryID,
    c.CategoryName,
    COUNT(p.ProductID) AS CantidadProductos
FROM Categories AS c
LEFT JOIN Products AS p ON c.CategoryID = p.CategoryID
GROUP BY c.CategoryID, c.CategoryName
ORDER BY CantidadProductos DESC;

-- =========================================================
-- AVANZADO (21-30)
-- =========================================================

-- 21) Obtén los 5 clientes con mayor monto comprado.
SELECT TOP 5
    o.CustomerID,
    c.CompanyName,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS MontoTotal
FROM Orders AS o
INNER JOIN [Order Details] AS od ON o.OrderID = od.OrderID
INNER JOIN Customers AS c ON o.CustomerID = c.CustomerID
GROUP BY o.CustomerID, c.CompanyName
ORDER BY MontoTotal DESC;

-- 22) Muestra las ventas por año.
SELECT
    YEAR(o.OrderDate) AS Anio,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaAnual
FROM Orders AS o
INNER JOIN [Order Details] AS od ON o.OrderID = od.OrderID
GROUP BY YEAR(o.OrderDate)
ORDER BY Anio;

-- 23) Calcula ventas mensuales (año-mes).
SELECT
    YEAR(o.OrderDate) AS Anio,
    MONTH(o.OrderDate) AS Mes,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaMensual
FROM Orders AS o
INNER JOIN [Order Details] AS od ON o.OrderID = od.OrderID
GROUP BY YEAR(o.OrderDate), MONTH(o.OrderDate)
ORDER BY Anio, Mes;

-- 24) Encuentra productos que nunca se han vendido.
SELECT p.ProductID, p.ProductName
FROM Products AS p
LEFT JOIN [Order Details] AS od ON p.ProductID = od.ProductID
WHERE od.ProductID IS NULL;

-- 25) Encuentra clientes que nunca han hecho pedidos.
SELECT c.CustomerID, c.CompanyName
FROM Customers AS c
LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
WHERE o.CustomerID IS NULL;

-- 26) Muestra empleados y cuántos pedidos atendieron (incluyendo 0).
SELECT
    e.EmployeeID,
    e.FirstName + ' ' + e.LastName AS EmployeeName,
    COUNT(o.OrderID) AS PedidosAtendidos
FROM Employees AS e
LEFT JOIN Orders AS o ON e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeID, e.FirstName, e.LastName
ORDER BY PedidosAtendidos DESC;

-- 27) Muestra el pedido de mayor monto total.
SELECT TOP 1
    od.OrderID,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS MontoPedido
FROM [Order Details] AS od
GROUP BY od.OrderID
ORDER BY MontoPedido DESC;

-- 28) Muestra el promedio de descuento aplicado por producto.
SELECT
    p.ProductID,
    p.ProductName,
    AVG(od.Discount) AS PromedioDescuento
FROM Products AS p
INNER JOIN [Order Details] AS od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY PromedioDescuento DESC;

-- 29) Obtén el top 3 productos más vendidos por cantidad total.
SELECT TOP 3
    p.ProductID,
    p.ProductName,
    SUM(od.Quantity) AS CantidadVendida
FROM Products AS p
INNER JOIN [Order Details] AS od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY CantidadVendida DESC;

-- 30) Compara para cada producto UnitsInStock vs cantidad vendida histórica.
SELECT
    p.ProductID,
    p.ProductName,
    p.UnitsInStock,
    ISNULL(SUM(od.Quantity), 0) AS CantidadVendidaHistorica
FROM Products AS p
LEFT JOIN [Order Details] AS od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName, p.UnitsInStock
ORDER BY CantidadVendidaHistorica DESC;

-- =========================================================
-- DIFICIL (31-40)
-- =========================================================

-- 31) Ranking de clientes por ventas totales usando DENSE_RANK.
SELECT
    o.CustomerID,
    c.CompanyName,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaTotal,
    DENSE_RANK() OVER (
        ORDER BY SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) DESC
    ) AS RankingVentas
FROM Orders AS o
INNER JOIN [Order Details] AS od ON o.OrderID = od.OrderID
INNER JOIN Customers AS c ON o.CustomerID = c.CustomerID
GROUP BY o.CustomerID, c.CompanyName
ORDER BY RankingVentas;

-- 32) Por categoría, producto con mayor venta total.
WITH VentasProducto AS (
    SELECT
        c.CategoryID,
        c.CategoryName,
        p.ProductID,
        p.ProductName,
        SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaProducto,
        ROW_NUMBER() OVER (
            PARTITION BY c.CategoryID
            ORDER BY SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) DESC
        ) AS rn
    FROM Categories AS c
    INNER JOIN Products AS p ON c.CategoryID = p.CategoryID
    INNER JOIN [Order Details] AS od ON p.ProductID = od.ProductID
    GROUP BY c.CategoryID, c.CategoryName, p.ProductID, p.ProductName
)
SELECT CategoryID, CategoryName, ProductID, ProductName, VentaProducto
FROM VentasProducto
WHERE rn = 1
ORDER BY CategoryID;

-- 33) Ventas acumuladas por mes dentro de cada año.
WITH VentasMes AS (
    SELECT
        YEAR(o.OrderDate) AS Anio,
        MONTH(o.OrderDate) AS Mes,
        SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaMensual
    FROM Orders AS o
    INNER JOIN [Order Details] AS od ON o.OrderID = od.OrderID
    GROUP BY YEAR(o.OrderDate), MONTH(o.OrderDate)
)
SELECT
    Anio,
    Mes,
    VentaMensual,
    SUM(VentaMensual) OVER (
        PARTITION BY Anio
        ORDER BY Mes
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS VentaAcumuladaAnual
FROM VentasMes
ORDER BY Anio, Mes;

-- 34) Detecta pedidos atrasados y días de atraso.
SELECT
    OrderID,
    RequiredDate,
    ShippedDate,
    DATEDIFF(DAY, RequiredDate, ShippedDate) AS DiasAtraso
FROM Orders
WHERE ShippedDate > RequiredDate
ORDER BY DiasAtraso DESC;

-- 35) Empleado y su jefe directo (auto-join con ReportsTo).
SELECT
    e.EmployeeID,
    e.FirstName + ' ' + e.LastName AS Empleado,
    j.EmployeeID AS JefeID,
    j.FirstName + ' ' + j.LastName AS Jefe
FROM Employees AS e
LEFT JOIN Employees AS j ON e.ReportsTo = j.EmployeeID
ORDER BY e.EmployeeID;

-- 36) Jerarquía completa de empleados con CTE recursiva.
WITH Jerarquia AS (
    SELECT
        EmployeeID,
        FirstName + ' ' + LastName AS NombreEmpleado,
        ReportsTo,
        0 AS Nivel
    FROM Employees
    WHERE ReportsTo IS NULL
    UNION ALL
    SELECT
        e.EmployeeID,
        e.FirstName + ' ' + e.LastName AS NombreEmpleado,
        e.ReportsTo,
        j.Nivel + 1 AS Nivel
    FROM Employees AS e
    INNER JOIN Jerarquia AS j ON e.ReportsTo = j.EmployeeID
)
SELECT EmployeeID, NombreEmpleado, ReportsTo, Nivel
FROM Jerarquia
ORDER BY Nivel, EmployeeID;

-- 37) Clientes inactivos: sin pedidos en los últimos 12 meses respecto a la última fecha de pedido.
WITH MaxFecha AS (
    SELECT MAX(OrderDate) AS UltimaFechaGlobal
    FROM Orders
),
UltimaCompraCliente AS (
    SELECT c.CustomerID, c.CompanyName, MAX(o.OrderDate) AS UltimaCompra
    FROM Customers AS c
    LEFT JOIN Orders AS o ON c.CustomerID = o.CustomerID
    GROUP BY c.CustomerID, c.CompanyName
)
SELECT u.CustomerID, u.CompanyName, u.UltimaCompra
FROM UltimaCompraCliente AS u
CROSS JOIN MaxFecha AS m
WHERE u.UltimaCompra IS NULL
   OR u.UltimaCompra < DATEADD(MONTH, -12, m.UltimaFechaGlobal)
ORDER BY u.UltimaCompra;

-- 38) Participación porcentual de cada categoría sobre venta total global.
WITH VentasCategoria AS (
    SELECT
        c.CategoryID,
        c.CategoryName,
        SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaCategoria
    FROM Categories AS c
    INNER JOIN Products AS p ON c.CategoryID = p.CategoryID
    INNER JOIN [Order Details] AS od ON p.ProductID = od.ProductID
    GROUP BY c.CategoryID, c.CategoryName
)
SELECT
    CategoryID,
    CategoryName,
    VentaCategoria,
    (VentaCategoria * 100.0 / SUM(VentaCategoria) OVER ()) AS PorcentajeParticipacion
FROM VentasCategoria
ORDER BY PorcentajeParticipacion DESC;

-- 39) Vista de facturación detallada.
IF OBJECT_ID('dbo.vw_FacturacionDetallada', 'V') IS NOT NULL
    DROP VIEW dbo.vw_FacturacionDetallada;
GO
CREATE VIEW dbo.vw_FacturacionDetallada AS
SELECT
    o.OrderID,
    o.OrderDate,
    c.CustomerID,
    c.CompanyName AS CustomerName,
    e.EmployeeID,
    e.FirstName + ' ' + e.LastName AS EmployeeName,
    p.ProductID,
    p.ProductName,
    cat.CategoryName,
    od.UnitPrice,
    od.Quantity,
    od.Discount,
    (od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalLinea
FROM Orders AS o
INNER JOIN Customers AS c ON o.CustomerID = c.CustomerID
INNER JOIN Employees AS e ON o.EmployeeID = e.EmployeeID
INNER JOIN [Order Details] AS od ON o.OrderID = od.OrderID
INNER JOIN Products AS p ON od.ProductID = p.ProductID
INNER JOIN Categories AS cat ON p.CategoryID = cat.CategoryID;
GO

-- Consulta de prueba de la vista:
SELECT TOP 20 *
FROM dbo.vw_FacturacionDetallada
ORDER BY OrderID DESC;

-- 40) Dashboard en una sola salida.
WITH VentasTotales AS (
    SELECT SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalVentas
    FROM [Order Details] AS od
),
PedidosTotales AS (
    SELECT COUNT(*) AS TotalPedidos
    FROM Orders
),
ClienteTop AS (
    SELECT TOP 1
        c.CompanyName AS ClienteTop,
        SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS MontoClienteTop
    FROM Orders AS o
    INNER JOIN Customers AS c ON o.CustomerID = c.CustomerID
    INNER JOIN [Order Details] AS od ON o.OrderID = od.OrderID
    GROUP BY c.CompanyName
    ORDER BY MontoClienteTop DESC
),
ProductoTop AS (
    SELECT TOP 1
        p.ProductName AS ProductoTop,
        SUM(od.Quantity) AS CantidadTop
    FROM Products AS p
    INNER JOIN [Order Details] AS od ON p.ProductID = od.ProductID
    GROUP BY p.ProductName
    ORDER BY CantidadTop DESC
)
SELECT
    vt.TotalVentas,
    pt.TotalPedidos,
    (vt.TotalVentas / NULLIF(pt.TotalPedidos, 0)) AS TicketPromedio,
    ct.ClienteTop,
    ct.MontoClienteTop,
    pr.ProductoTop,
    pr.CantidadTop
FROM VentasTotales AS vt
CROSS JOIN PedidosTotales AS pt
CROSS JOIN ClienteTop AS ct
CROSS JOIN ProductoTop AS pr;

-- =========================================================
-- 20 CONSULTAS EXTRA (41-60)
-- =========================================================

-- 41) Precio mínimo, máximo y promedio por categoría.
SELECT
    c.CategoryName,
    MIN(p.UnitPrice) AS PrecioMin,
    MAX(p.UnitPrice) AS PrecioMax,
    AVG(p.UnitPrice) AS PrecioPromedio
FROM Categories AS c
INNER JOIN Products AS p ON c.CategoryID = p.CategoryID
GROUP BY c.CategoryName
ORDER BY c.CategoryName;

-- 42) Proveedores con cantidad de productos que ofrecen.
SELECT
    s.SupplierID,
    s.CompanyName,
    COUNT(p.ProductID) AS CantidadProductos
FROM Suppliers AS s
LEFT JOIN Products AS p ON s.SupplierID = p.SupplierID
GROUP BY s.SupplierID, s.CompanyName
ORDER BY CantidadProductos DESC;

-- 43) Pedidos por año y país de envío.
SELECT
    YEAR(OrderDate) AS Anio,
    ShipCountry,
    COUNT(*) AS CantidadPedidos
FROM Orders
GROUP BY YEAR(OrderDate), ShipCountry
ORDER BY Anio, CantidadPedidos DESC;

-- 44) Clientes con más de 10 pedidos (HAVING).
SELECT
    CustomerID,
    COUNT(*) AS TotalPedidos
FROM Orders
GROUP BY CustomerID
HAVING COUNT(*) > 10
ORDER BY TotalPedidos DESC;

-- 45) Categorías cuyo precio promedio de productos sea mayor a 30.
SELECT
    c.CategoryName,
    AVG(p.UnitPrice) AS PrecioPromedio
FROM Categories AS c
INNER JOIN Products AS p ON c.CategoryID = p.CategoryID
GROUP BY c.CategoryName
HAVING AVG(p.UnitPrice) > 30
ORDER BY PrecioPromedio DESC;

-- 46) Pedidos con cantidad de líneas y monto total por pedido.
SELECT
    o.OrderID,
    COUNT(od.ProductID) AS LineasPedido,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalPedido
FROM Orders AS o
INNER JOIN [Order Details] AS od ON o.OrderID = od.OrderID
GROUP BY o.OrderID
ORDER BY TotalPedido DESC;

-- 47) Tiempo de envío por pedido (días entre OrderDate y ShippedDate).
SELECT
    OrderID,
    OrderDate,
    ShippedDate,
    DATEDIFF(DAY, OrderDate, ShippedDate) AS DiasEnvio
FROM Orders
WHERE ShippedDate IS NOT NULL
ORDER BY DiasEnvio DESC;

-- 48) Productos con stock en cero.
SELECT ProductID, ProductName, UnitsInStock
FROM Products
WHERE UnitsInStock = 0
ORDER BY ProductName;

-- 49) Monto vendido por empleado.
SELECT
    e.EmployeeID,
    e.FirstName + ' ' + e.LastName AS EmployeeName,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaTotal
FROM Employees AS e
INNER JOIN Orders AS o ON e.EmployeeID = o.EmployeeID
INNER JOIN [Order Details] AS od ON o.OrderID = od.OrderID
GROUP BY e.EmployeeID, e.FirstName, e.LastName
ORDER BY VentaTotal DESC;

-- 50) Promedio de ítems por pedido.
SELECT AVG(CAST(T.Lineas AS DECIMAL(10,2))) AS PromedioLineasPorPedido
FROM (
    SELECT OrderID, COUNT(*) AS Lineas
    FROM [Order Details]
    GROUP BY OrderID
) AS T;

-- 51) Top 5 países por ventas.
SELECT TOP 5
    o.ShipCountry,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaTotal
FROM Orders AS o
INNER JOIN [Order Details] AS od ON o.OrderID = od.OrderID
GROUP BY o.ShipCountry
ORDER BY VentaTotal DESC;

-- 52) Último pedido de cada cliente.
WITH UltimoPedido AS (
    SELECT
        CustomerID,
        MAX(OrderDate) AS FechaUltimoPedido
    FROM Orders
    GROUP BY CustomerID
)
SELECT
    u.CustomerID,
    c.CompanyName,
    u.FechaUltimoPedido
FROM UltimoPedido AS u
INNER JOIN Customers AS c ON u.CustomerID = c.CustomerID
ORDER BY u.FechaUltimoPedido DESC;

-- 53) Extra: pedidos por transportista (Shippers).
SELECT
    s.ShipperID,
    s.CompanyName AS ShipperName,
    COUNT(o.OrderID) AS TotalPedidos
FROM Shippers AS s
LEFT JOIN Orders AS o ON s.ShipperID = o.ShipVia
GROUP BY s.ShipperID, s.CompanyName
ORDER BY TotalPedidos DESC;

-- 54) Extra: venta promedio por pedido y por cliente.
WITH TotalesPedido AS (
    SELECT
        o.OrderID,
        o.CustomerID,
        SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS TotalPedido
    FROM Orders AS o
    INNER JOIN [Order Details] AS od ON o.OrderID = od.OrderID
    GROUP BY o.OrderID, o.CustomerID
)
SELECT
    tp.CustomerID,
    c.CompanyName,
    AVG(tp.TotalPedido) AS PromedioPorPedido
FROM TotalesPedido AS tp
INNER JOIN Customers AS c ON tp.CustomerID = c.CustomerID
GROUP BY tp.CustomerID, c.CompanyName
ORDER BY PromedioPorPedido DESC;

-- 55) Extra: ventas por trimestre.
SELECT
    YEAR(o.OrderDate) AS Anio,
    DATEPART(QUARTER, o.OrderDate) AS Trimestre,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaTrimestral
FROM Orders AS o
INNER JOIN [Order Details] AS od ON o.OrderID = od.OrderID
GROUP BY YEAR(o.OrderDate), DATEPART(QUARTER, o.OrderDate)
ORDER BY Anio, Trimestre;

-- 56) Extra: productos nunca descontinuados y con stock > 0.
SELECT ProductID, ProductName, UnitsInStock, Discontinued
FROM Products
WHERE Discontinued = 0
  AND UnitsInStock > 0
ORDER BY ProductName;

-- 57) Extra: clientes por ciudad (top 10 ciudades).
SELECT TOP 10
    City,
    COUNT(*) AS Clientes
FROM Customers
GROUP BY City
ORDER BY Clientes DESC;

-- 58) Extra: valor de inventario actual por producto (UnitPrice * UnitsInStock).
SELECT
    ProductID,
    ProductName,
    UnitPrice,
    UnitsInStock,
    (UnitPrice * UnitsInStock) AS ValorInventario
FROM Products
ORDER BY ValorInventario DESC;

-- 59) Extra: valor total de inventario por categoría.
SELECT
    c.CategoryName,
    SUM(p.UnitPrice * p.UnitsInStock) AS ValorInventarioCategoria
FROM Categories AS c
INNER JOIN Products AS p ON c.CategoryID = p.CategoryID
GROUP BY c.CategoryName
ORDER BY ValorInventarioCategoria DESC;

-- 60) Extra: top 10 pedidos más recientes con cliente y empleado.
SELECT TOP 10
    o.OrderID,
    o.OrderDate,
    c.CompanyName AS CustomerName,
    e.FirstName + ' ' + e.LastName AS EmployeeName
FROM Orders AS o
INNER JOIN Customers AS c ON o.CustomerID = c.CustomerID
INNER JOIN Employees AS e ON o.EmployeeID = e.EmployeeID
ORDER BY o.OrderDate DESC;


-- =========================================================
-- 40 CONSULTAS EXTRA: INDICES, VISTAS Y HAVING (61-100)
-- =========================================================

-- 61) Crea un indice para acelerar busquedas de pedidos por cliente.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Orders_CustomerID'
      AND object_id = OBJECT_ID('dbo.Orders')
)
CREATE NONCLUSTERED INDEX IX_Orders_CustomerID
ON dbo.Orders(CustomerID);

-- 62) Crea un indice compuesto para filtrar pedidos por empleado y fecha.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Orders_EmployeeID_OrderDate'
      AND object_id = OBJECT_ID('dbo.Orders')
)
CREATE NONCLUSTERED INDEX IX_Orders_EmployeeID_OrderDate
ON dbo.Orders(EmployeeID, OrderDate);

-- 63) Crea un indice para consultas por pais de envio.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Orders_ShipCountry'
      AND object_id = OBJECT_ID('dbo.Orders')
)
CREATE NONCLUSTERED INDEX IX_Orders_ShipCountry
ON dbo.Orders(ShipCountry);

-- 64) Crea un indice sobre ProductID en detalles para analisis de ventas por producto.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_OrderDetails_ProductID'
      AND object_id = OBJECT_ID('dbo.[Order Details]')
)
CREATE NONCLUSTERED INDEX IX_OrderDetails_ProductID
ON dbo.[Order Details](ProductID);

-- 65) Crea un indice sobre CategoryID y SupplierID para filtros frecuentes de productos.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Products_CategoryID_SupplierID'
      AND object_id = OBJECT_ID('dbo.Products')
)
CREATE NONCLUSTERED INDEX IX_Products_CategoryID_SupplierID
ON dbo.Products(CategoryID, SupplierID);

-- 66) Crea un indice para ordenar o filtrar productos por precio.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Products_UnitPrice'
      AND object_id = OBJECT_ID('dbo.Products')
)
CREATE NONCLUSTERED INDEX IX_Products_UnitPrice
ON dbo.Products(UnitPrice);

-- 67) Crea un indice compuesto para consultas geograficas de clientes.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Customers_Country_City'
      AND object_id = OBJECT_ID('dbo.Customers')
)
CREATE NONCLUSTERED INDEX IX_Customers_Country_City
ON dbo.Customers(Country, City);

-- 68) Crea un indice para analizar jerarquia de empleados.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Employees_ReportsTo'
      AND object_id = OBJECT_ID('dbo.Employees')
)
CREATE NONCLUSTERED INDEX IX_Employees_ReportsTo
ON dbo.Employees(ReportsTo);

-- 69) Crea un indice filtrado para productos activos (no descontinuados).
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Products_Active'
      AND object_id = OBJECT_ID('dbo.Products')
)
CREATE NONCLUSTERED INDEX IX_Products_Active
ON dbo.Products(ProductName)
WHERE Discontinued = 0;

-- 70) Lista los indices de tablas principales de Northwind.
SELECT
    t.name AS Tabla,
    i.name AS Indice,
    i.type_desc AS TipoIndice
FROM sys.indexes AS i
INNER JOIN sys.tables AS t ON i.object_id = t.object_id
WHERE t.name IN ('Orders', 'Order Details', 'Products', 'Customers', 'Employees')
  AND i.index_id > 0
ORDER BY t.name, i.name;

-- 71) Crea vista de subtotal por pedido.
IF OBJECT_ID('dbo.vw_NW_OrderSubtotals', 'V') IS NOT NULL
    DROP VIEW dbo.vw_NW_OrderSubtotals;
GO
CREATE VIEW dbo.vw_NW_OrderSubtotals AS
SELECT
    od.OrderID,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS SubtotalPedido
FROM dbo.[Order Details] AS od
GROUP BY od.OrderID;
GO

-- 72) Consulta la vista de subtotales para obtener los 10 pedidos mas altos.
SELECT TOP 10 OrderID, SubtotalPedido
FROM dbo.vw_NW_OrderSubtotals
ORDER BY SubtotalPedido DESC;

-- 73) Crea vista de ventas por cliente.
IF OBJECT_ID('dbo.vw_NW_SalesByCustomer', 'V') IS NOT NULL
    DROP VIEW dbo.vw_NW_SalesByCustomer;
GO
CREATE VIEW dbo.vw_NW_SalesByCustomer AS
SELECT
    c.CustomerID,
    c.CompanyName,
    c.Country,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaTotal
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o ON c.CustomerID = o.CustomerID
INNER JOIN dbo.[Order Details] AS od ON o.OrderID = od.OrderID
GROUP BY c.CustomerID, c.CompanyName, c.Country;
GO

-- 74) Consulta la vista de ventas por cliente para obtener top 10.
SELECT TOP 10 CustomerID, CompanyName, Country, VentaTotal
FROM dbo.vw_NW_SalesByCustomer
ORDER BY VentaTotal DESC;

-- 75) Crea vista de ventas por empleado y año.
IF OBJECT_ID('dbo.vw_NW_SalesByEmployeeYear', 'V') IS NOT NULL
    DROP VIEW dbo.vw_NW_SalesByEmployeeYear;
GO
CREATE VIEW dbo.vw_NW_SalesByEmployeeYear AS
SELECT
    e.EmployeeID,
    e.FirstName + ' ' + e.LastName AS EmployeeName,
    YEAR(o.OrderDate) AS Anio,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaAnual
FROM dbo.Employees AS e
INNER JOIN dbo.Orders AS o ON e.EmployeeID = o.EmployeeID
INNER JOIN dbo.[Order Details] AS od ON o.OrderID = od.OrderID
GROUP BY e.EmployeeID, e.FirstName, e.LastName, YEAR(o.OrderDate);
GO

-- 76) Consulta la vista de ventas por empleado y año.
SELECT EmployeeID, EmployeeName, Anio, VentaAnual
FROM dbo.vw_NW_SalesByEmployeeYear
ORDER BY Anio, VentaAnual DESC;

-- 77) Crea vista de ventas por producto.
IF OBJECT_ID('dbo.vw_NW_ProductSales', 'V') IS NOT NULL
    DROP VIEW dbo.vw_NW_ProductSales;
GO
CREATE VIEW dbo.vw_NW_ProductSales AS
SELECT
    p.ProductID,
    p.ProductName,
    c.CategoryName,
    SUM(od.Quantity) AS CantidadVendida,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaProducto
FROM dbo.Products AS p
INNER JOIN dbo.Categories AS c ON p.CategoryID = c.CategoryID
INNER JOIN dbo.[Order Details] AS od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName, c.CategoryName;
GO

-- 78) Consulta productos cuya venta supere el promedio de la vista de ventas por producto.
SELECT ProductID, ProductName, CategoryName, VentaProducto
FROM dbo.vw_NW_ProductSales
WHERE VentaProducto > (SELECT AVG(VentaProducto) FROM dbo.vw_NW_ProductSales)
ORDER BY VentaProducto DESC;

-- 79) Usa HAVING para clientes con mas de 20 pedidos.
SELECT o.CustomerID, COUNT(*) AS TotalPedidos
FROM dbo.Orders AS o
GROUP BY o.CustomerID
HAVING COUNT(*) > 20
ORDER BY TotalPedidos DESC;

-- 80) Usa HAVING para paises con freight promedio mayor a 50.
SELECT o.ShipCountry, AVG(o.Freight) AS FreightPromedio
FROM dbo.Orders AS o
GROUP BY o.ShipCountry
HAVING AVG(o.Freight) > 50
ORDER BY FreightPromedio DESC;

-- 81) Usa HAVING para categorias con mas de 5 productos.
SELECT c.CategoryName, COUNT(p.ProductID) AS CantidadProductos
FROM dbo.Categories AS c
INNER JOIN dbo.Products AS p ON c.CategoryID = p.CategoryID
GROUP BY c.CategoryName
HAVING COUNT(p.ProductID) > 5
ORDER BY CantidadProductos DESC;

-- 82) Usa HAVING para proveedores cuyo precio promedio de productos sea mayor a 40.
SELECT s.CompanyName, AVG(p.UnitPrice) AS PrecioPromedio
FROM dbo.Suppliers AS s
INNER JOIN dbo.Products AS p ON s.SupplierID = p.SupplierID
GROUP BY s.CompanyName
HAVING AVG(p.UnitPrice) > 40
ORDER BY PrecioPromedio DESC;

-- 83) Usa HAVING para empleados con 50 o mas pedidos atendidos.
SELECT e.EmployeeID, e.FirstName + ' ' + e.LastName AS EmployeeName, COUNT(o.OrderID) AS TotalPedidos
FROM dbo.Employees AS e
INNER JOIN dbo.Orders AS o ON e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeID, e.FirstName, e.LastName
HAVING COUNT(o.OrderID) >= 50
ORDER BY TotalPedidos DESC;

-- 84) Usa HAVING para meses cuya venta total supere 50000.
SELECT YEAR(o.OrderDate) AS Anio, MONTH(o.OrderDate) AS Mes,
       SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaMensual
FROM dbo.Orders AS o
INNER JOIN dbo.[Order Details] AS od ON o.OrderID = od.OrderID
GROUP BY YEAR(o.OrderDate), MONTH(o.OrderDate)
HAVING SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) > 50000
ORDER BY Anio, Mes;

-- 85) Usa HAVING para años con ventas totales superiores a 500000.
SELECT YEAR(o.OrderDate) AS Anio,
       SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaAnual
FROM dbo.Orders AS o
INNER JOIN dbo.[Order Details] AS od ON o.OrderID = od.OrderID
GROUP BY YEAR(o.OrderDate)
HAVING SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) > 500000
ORDER BY Anio;

-- 86) Usa HAVING para productos con mas de 300 unidades vendidas.
SELECT p.ProductID, p.ProductName, SUM(od.Quantity) AS CantidadVendida
FROM dbo.Products AS p
INNER JOIN dbo.[Order Details] AS od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName
HAVING SUM(od.Quantity) > 300
ORDER BY CantidadVendida DESC;

-- 87) Usa HAVING para pedidos con 3 o mas lineas de detalle.
SELECT od.OrderID, COUNT(*) AS LineasDetalle
FROM dbo.[Order Details] AS od
GROUP BY od.OrderID
HAVING COUNT(*) >= 3
ORDER BY LineasDetalle DESC, od.OrderID;

-- 88) Usa HAVING para clientes con mas de 20 productos distintos comprados.
SELECT o.CustomerID, COUNT(DISTINCT od.ProductID) AS ProductosDistintos
FROM dbo.Orders AS o
INNER JOIN dbo.[Order Details] AS od ON o.OrderID = od.OrderID
GROUP BY o.CustomerID
HAVING COUNT(DISTINCT od.ProductID) > 20
ORDER BY ProductosDistintos DESC;

-- 89) Usa HAVING para transportistas con mas de 200 pedidos.
SELECT s.CompanyName, COUNT(o.OrderID) AS TotalPedidos
FROM dbo.Shippers AS s
INNER JOIN dbo.Orders AS o ON s.ShipperID = o.ShipVia
GROUP BY s.CompanyName
HAVING COUNT(o.OrderID) > 200
ORDER BY TotalPedidos DESC;

-- 90) Usa HAVING para empleados cuyo retraso promedio de envio sea mayor a 2 dias.
SELECT e.EmployeeID, e.FirstName + ' ' + e.LastName AS EmployeeName,
       AVG(CAST(DATEDIFF(DAY, o.RequiredDate, o.ShippedDate) AS DECIMAL(10,2))) AS AtrasoPromedioDias
FROM dbo.Employees AS e
INNER JOIN dbo.Orders AS o ON e.EmployeeID = o.EmployeeID
WHERE o.ShippedDate IS NOT NULL
  AND o.RequiredDate IS NOT NULL
GROUP BY e.EmployeeID, e.FirstName, e.LastName
HAVING AVG(CAST(DATEDIFF(DAY, o.RequiredDate, o.ShippedDate) AS DECIMAL(10,2))) > 2
ORDER BY AtrasoPromedioDias DESC;

-- 91) Crea vista con valor de inventario por categoria.
IF OBJECT_ID('dbo.vw_NW_InventoryValueByCategory', 'V') IS NOT NULL
    DROP VIEW dbo.vw_NW_InventoryValueByCategory;
GO
CREATE VIEW dbo.vw_NW_InventoryValueByCategory AS
SELECT
    c.CategoryID,
    c.CategoryName,
    SUM(p.UnitPrice * p.UnitsInStock) AS ValorInventario
FROM dbo.Categories AS c
INNER JOIN dbo.Products AS p ON c.CategoryID = p.CategoryID
GROUP BY c.CategoryID, c.CategoryName;
GO

-- 92) Consulta la vista de inventario por categoria filtrando valores por encima del promedio.
SELECT CategoryID, CategoryName, ValorInventario
FROM dbo.vw_NW_InventoryValueByCategory
WHERE ValorInventario > (SELECT AVG(ValorInventario) FROM dbo.vw_NW_InventoryValueByCategory)
ORDER BY ValorInventario DESC;

-- 93) Crea un indice para acelerar consultas de pedidos por fecha.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Orders_OrderDate'
      AND object_id = OBJECT_ID('dbo.Orders')
)
CREATE NONCLUSTERED INDEX IX_Orders_OrderDate
ON dbo.Orders(OrderDate);

-- 94) Muestra productos activos con stock bajo, util para validar indice filtrado.
SELECT ProductID, ProductName, UnitsInStock, ReorderLevel
FROM dbo.Products
WHERE Discontinued = 0
  AND UnitsInStock <= ReorderLevel
ORDER BY UnitsInStock ASC;

-- 95) Crea vista con top clientes por ventas (vista base, sin TOP).
IF OBJECT_ID('dbo.vw_NW_TopCustomersBase', 'V') IS NOT NULL
    DROP VIEW dbo.vw_NW_TopCustomersBase;
GO
CREATE VIEW dbo.vw_NW_TopCustomersBase AS
SELECT
    c.CustomerID,
    c.CompanyName,
    SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaTotal
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o ON c.CustomerID = o.CustomerID
INNER JOIN dbo.[Order Details] AS od ON o.OrderID = od.OrderID
GROUP BY c.CustomerID, c.CompanyName;
GO

-- 96) Consulta top 10 clientes con mayor venta total desde la vista.
SELECT TOP 10 CustomerID, CompanyName, VentaTotal
FROM dbo.vw_NW_TopCustomersBase
ORDER BY VentaTotal DESC;

-- 97) Usa HAVING para clientes con venta total mayor a 15000.
SELECT o.CustomerID, SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) AS VentaTotal
FROM dbo.Orders AS o
INNER JOIN dbo.[Order Details] AS od ON o.OrderID = od.OrderID
GROUP BY o.CustomerID
HAVING SUM(od.UnitPrice * od.Quantity * (1 - od.Discount)) > 15000
ORDER BY VentaTotal DESC;

-- 98) Muestra estadisticas de uso de indices para tablas clave.
SELECT
    OBJECT_NAME(s.object_id) AS Tabla,
    i.name AS Indice,
    s.user_seeks,
    s.user_scans,
    s.user_lookups,
    s.user_updates
FROM sys.dm_db_index_usage_stats AS s
INNER JOIN sys.indexes AS i
    ON s.object_id = i.object_id
   AND s.index_id = i.index_id
WHERE s.database_id = DB_ID()
  AND OBJECT_NAME(s.object_id) IN ('Orders', 'Order Details', 'Products', 'Customers', 'Employees')
ORDER BY Tabla, Indice;

-- 99) Muestra sugerencias de indices faltantes reportadas por SQL Server.
SELECT
    DB_NAME(mid.database_id) AS BaseDatos,
    OBJECT_NAME(mid.object_id, mid.database_id) AS Tabla,
    mid.equality_columns,
    mid.inequality_columns,
    mid.included_columns
FROM sys.dm_db_missing_index_details AS mid
WHERE mid.database_id = DB_ID()
ORDER BY Tabla;

-- 100) Usa HAVING para paises con mas de 50 pedidos y freight total mayor a 5000.
SELECT o.ShipCountry, COUNT(*) AS TotalPedidos, SUM(o.Freight) AS FreightTotal
FROM dbo.Orders AS o
GROUP BY o.ShipCountry
HAVING COUNT(*) > 50
   AND SUM(o.Freight) > 5000
ORDER BY FreightTotal DESC;
