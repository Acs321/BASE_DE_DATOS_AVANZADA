/*
60 consultas de practica para BDEJEMPLO2
Tablas:
- Clientes
- Oficinas
- Pedidos
- Productos
- Representantes
*/

USE BDEJEMPLO2;
GO

-- =====================================================
-- BLOQUE 1: CONSULTAS SIMPLES (1-15)
-- =====================================================

-- 1) Muestra todos los registros de la tabla Clientes.
SELECT *
FROM Clientes;

-- 2) Muestra todos los registros de la tabla Oficinas.
SELECT *
FROM Oficinas;

-- 3) Muestra todos los registros de la tabla Pedidos.
SELECT *
FROM Pedidos;

-- 4) Muestra todos los registros de la tabla Productos.
SELECT *
FROM Productos;

-- 5) Muestra todos los registros de la tabla Representantes.
SELECT *
FROM Representantes;

-- 6) Lista numero de cliente, empresa y limite de credito ordenado por empresa.
SELECT Num_Cli, Empresa, Limite_Credito
FROM Clientes
ORDER BY Empresa;

-- 7) Lista representantes con puesto y ventas ordenados de mayor a menor.
SELECT Num_Empl, Nombre, Puesto, Ventas
FROM Representantes
ORDER BY Ventas DESC;

-- 8) Muestra pedidos desde el 1 de enero de 1990 en adelante.
SELECT Num_Pedido, Fecha_Pedido, Cliente, Importe
FROM Pedidos
WHERE Fecha_Pedido >= '1990-01-01'
ORDER BY Fecha_Pedido;

-- 9) Muestra productos que tienen stock en cero.
SELECT Id_fab, Id_producto, Descripcion, Precio, Stock
FROM Productos
WHERE Stock = 0;

-- 10) Lista productos con precio mayor a 1000, de mayor a menor.
SELECT Id_fab, Id_producto, Descripcion, Precio
FROM Productos
WHERE Precio > 1000
ORDER BY Precio DESC;

-- 11) Muestra representantes con edad entre 30 y 50 anos.
SELECT Num_Empl, Nombre, Edad, Oficina_Rep
FROM Representantes
WHERE Edad BETWEEN 30 AND 50;

-- 12) Lista clientes con limite de credito mayor o igual a 50000.
SELECT Num_Cli, Empresa, Limite_Credito
FROM Clientes
WHERE Limite_Credito >= 50000
ORDER BY Limite_Credito DESC;

-- 13) Muestra oficinas pertenecientes a la region Este.
SELECT Oficina, Ciudad, Region, Objetivo, Ventas
FROM Oficinas
WHERE Region = 'Este';

-- 14) Lista representantes contratados antes de 1988.
SELECT Num_Empl, Nombre, Fecha_Contrato
FROM Representantes
WHERE Fecha_Contrato < '1988-01-01'
ORDER BY Fecha_Contrato;

-- 15) Muestra los 5 pedidos con mayor importe.
SELECT TOP 5 Num_Pedido, Fecha_Pedido, Importe
FROM Pedidos
ORDER BY Importe DESC;

-- =====================================================
-- BLOQUE 2: FUNCIONES DE AGREGADO Y GROUP BY (16-30)
-- =====================================================

-- 16) Cuenta el total de clientes.
SELECT COUNT(*) AS TotalClientes
FROM Clientes;

-- 17) Cuenta el total de pedidos.
SELECT COUNT(*) AS TotalPedidos
FROM Pedidos;

-- 18) Suma el importe total vendido en pedidos.
SELECT SUM(Importe) AS VentasTotalesPedidos
FROM Pedidos;

-- 19) Calcula el importe promedio de los pedidos.
SELECT AVG(Importe) AS ImportePromedioPedido
FROM Pedidos;

-- 20) Obtiene el importe maximo y minimo de pedidos.
SELECT MAX(Importe) AS ImporteMaximo, MIN(Importe) AS ImporteMinimo
FROM Pedidos;

-- 21) Calcula el precio promedio de los productos.
SELECT AVG(Precio) AS PrecioPromedioProducto
FROM Productos;

-- 22) Cuenta cuantos productos hay por fabricante.
SELECT Id_fab, COUNT(*) AS CantidadProductos
FROM Productos
GROUP BY Id_fab
ORDER BY CantidadProductos DESC;

-- 23) Cuenta cuantos pedidos atendio cada representante.
SELECT Rep, COUNT(*) AS CantidadPedidos
FROM Pedidos
GROUP BY Rep
ORDER BY CantidadPedidos DESC;

-- 24) Cuenta cuantos pedidos realizo cada cliente.
SELECT Cliente, COUNT(*) AS PedidosPorCliente
FROM Pedidos
GROUP BY Cliente
ORDER BY PedidosPorCliente DESC;

-- 25) Suma el total comprado por cada cliente.
SELECT Cliente, SUM(Importe) AS TotalComprado
FROM Pedidos
GROUP BY Cliente
ORDER BY TotalComprado DESC;

-- 26) Suma la cantidad vendida por fabricante.
SELECT Fab, SUM(Cantidad) AS CantidadVendida
FROM Pedidos
GROUP BY Fab
ORDER BY CantidadVendida DESC;

-- 27) Suma la cantidad vendida por producto (fabricante y codigo).
SELECT Fab, Producto, SUM(Cantidad) AS CantidadVendida
FROM Pedidos
GROUP BY Fab, Producto
ORDER BY CantidadVendida DESC;

-- 28) Cuenta representantes por oficina.
SELECT Oficina_Rep, COUNT(*) AS CantRepresentantes
FROM Representantes
GROUP BY Oficina_Rep
ORDER BY CantRepresentantes DESC;

-- 29) Suma ventas de oficinas por region.
SELECT Region, SUM(Ventas) AS VentasPorRegion
FROM Oficinas
GROUP BY Region
ORDER BY VentasPorRegion DESC;

-- 30) Muestra clientes con 2 o mas pedidos, con conteo e importe total.
SELECT Cliente, COUNT(*) AS TotalPedidos, SUM(Importe) AS TotalImporte
FROM Pedidos
GROUP BY Cliente
HAVING COUNT(*) >= 2
ORDER BY TotalImporte DESC;

-- =====================================================
-- BLOQUE 3: JOINS (31-45)
-- =====================================================

-- 31) Une clientes con pedidos para ver empresa y detalle del pedido.
SELECT c.Num_Cli, c.Empresa, p.Num_Pedido, p.Fecha_Pedido, p.Importe
FROM Clientes AS c
INNER JOIN Pedidos AS p ON c.Num_Cli = p.Cliente
ORDER BY p.Fecha_Pedido;

-- 32) Une pedidos con productos para mostrar descripcion del producto vendido.
SELECT p.Num_Pedido, p.Fab, p.Producto, pr.Descripcion, p.Cantidad, p.Importe
FROM Pedidos AS p
INNER JOIN Productos AS pr
    ON p.Fab = pr.Id_fab
   AND p.Producto = pr.Id_producto;

-- 33) Muestra pedidos con el representante asignado (incluyendo nulos).
SELECT p.Num_Pedido, p.Fecha_Pedido, r.Num_Empl, r.Nombre AS Representante
FROM Pedidos AS p
LEFT JOIN Representantes AS r ON p.Rep = r.Num_Empl;

-- 34) Muestra cada cliente con su representante asignado.
SELECT c.Num_Cli, c.Empresa, r.Num_Empl, r.Nombre AS RepCliente
FROM Clientes AS c
LEFT JOIN Representantes AS r ON c.Rep_Cli = r.Num_Empl
ORDER BY c.Num_Cli;

-- 35) Muestra representantes y la oficina a la que pertenecen.
SELECT r.Num_Empl, r.Nombre, o.Oficina, o.Ciudad, o.Region
FROM Representantes AS r
LEFT JOIN Oficinas AS o ON r.Oficina_Rep = o.Oficina
ORDER BY r.Num_Empl;

-- 36) Consulta integral: pedido, cliente, representante, producto, cantidad e importe.
SELECT
    p.Num_Pedido,
    c.Empresa,
    r.Nombre AS Representante,
    pr.Descripcion,
    p.Cantidad,
    p.Importe
FROM Pedidos AS p
INNER JOIN Clientes AS c ON p.Cliente = c.Num_Cli
LEFT JOIN Representantes AS r ON p.Rep = r.Num_Empl
INNER JOIN Productos AS pr
    ON p.Fab = pr.Id_fab
   AND p.Producto = pr.Id_producto
ORDER BY p.Num_Pedido;

-- 37) Encuentra clientes que no tienen pedidos.
SELECT c.Num_Cli, c.Empresa
FROM Clientes AS c
LEFT JOIN Pedidos AS p ON c.Num_Cli = p.Cliente
WHERE p.Num_Pedido IS NULL;

-- 38) Encuentra productos que nunca se han vendido.
SELECT pr.Id_fab, pr.Id_producto, pr.Descripcion
FROM Productos AS pr
LEFT JOIN Pedidos AS p
    ON pr.Id_fab = p.Fab
   AND pr.Id_producto = p.Producto
WHERE p.Num_Pedido IS NULL;

-- 39) Cuenta representantes por oficina usando LEFT JOIN.
SELECT o.Oficina, o.Ciudad, COUNT(r.Num_Empl) AS CantRepresentantes
FROM Oficinas AS o
LEFT JOIN Representantes AS r ON o.Oficina = r.Oficina_Rep
GROUP BY o.Oficina, o.Ciudad
ORDER BY CantRepresentantes DESC;

-- 40) Muestra cada representante y su jefe directo (auto-join).
SELECT r.Num_Empl, r.Nombre, j.Num_Empl AS JefeID, j.Nombre AS NombreJefe
FROM Representantes AS r
LEFT JOIN Representantes AS j ON r.Jefe = j.Num_Empl
ORDER BY r.Num_Empl;

-- 41) Cuenta clientes por region a traves de oficinas y representantes.
SELECT o.Region, COUNT(DISTINCT c.Num_Cli) AS ClientesEnRegion
FROM Oficinas AS o
INNER JOIN Representantes AS r ON o.Oficina = r.Oficina_Rep
INNER JOIN Clientes AS c ON r.Num_Empl = c.Rep_Cli
GROUP BY o.Region
ORDER BY ClientesEnRegion DESC;

-- 42) Muestra total de pedidos e importe por representante.
SELECT
    r.Nombre,
    COUNT(p.Num_Pedido) AS TotalPedidos,
    SUM(p.Importe) AS TotalImporte
FROM Representantes AS r
LEFT JOIN Pedidos AS p ON r.Num_Empl = p.Rep
GROUP BY r.Nombre
ORDER BY TotalImporte DESC;

-- 43) Muestra total de pedidos e importe por cliente.
SELECT
    c.Empresa,
    COUNT(p.Num_Pedido) AS TotalPedidos,
    SUM(p.Importe) AS TotalImporte
FROM Clientes AS c
LEFT JOIN Pedidos AS p ON c.Num_Cli = p.Cliente
GROUP BY c.Empresa
ORDER BY TotalImporte DESC;

-- 44) Compara stock y cantidad vendida historica por producto.
SELECT
    pr.Id_fab,
    pr.Id_producto,
    pr.Descripcion,
    pr.Stock,
    ISNULL(SUM(p.Cantidad), 0) AS CantidadVendida
FROM Productos AS pr
LEFT JOIN Pedidos AS p
    ON pr.Id_fab = p.Fab
   AND pr.Id_producto = p.Producto
GROUP BY pr.Id_fab, pr.Id_producto, pr.Descripcion, pr.Stock
ORDER BY CantidadVendida DESC;

-- 45) Calcula diferencia entre ventas reales y objetivo por oficina.
SELECT
    o.Oficina,
    o.Ciudad,
    o.Objetivo,
    o.Ventas,
    (o.Ventas - o.Objetivo) AS DiferenciaVsObjetivo
FROM Oficinas AS o
ORDER BY DiferenciaVsObjetivo DESC;

-- =====================================================
-- BLOQUE 4: SUBCONSULTAS, CTE, VENTANAS (46-60)
-- =====================================================

-- 46) Obtiene cliente(s) con el limite de credito maximo.
SELECT Num_Cli, Empresa, Limite_Credito
FROM Clientes
WHERE Limite_Credito = (SELECT MAX(Limite_Credito) FROM Clientes);

-- 47) Lista representantes con ventas por encima del promedio general.
SELECT Num_Empl, Nombre, Ventas
FROM Representantes
WHERE Ventas > (SELECT AVG(Ventas) FROM Representantes)
ORDER BY Ventas DESC;

-- 48) Muestra pedidos cuyo importe supera el promedio de su propio cliente.
SELECT Num_Pedido, Cliente, Importe
FROM Pedidos
WHERE Importe > (
    SELECT AVG(Importe)
    FROM Pedidos
    WHERE Cliente = Pedidos.Cliente
);

-- 49) Muestra clientes que tienen al menos un pedido mayor a 10000.
SELECT c.Num_Cli, c.Empresa
FROM Clientes AS c
WHERE EXISTS (
    SELECT 1
    FROM Pedidos AS p
    WHERE p.Cliente = c.Num_Cli
      AND p.Importe > 10000
);

-- 50) Muestra productos con precio superior al promedio de su fabricante.
SELECT pr.Id_fab, pr.Id_producto, pr.Descripcion, pr.Precio
FROM Productos AS pr
WHERE pr.Precio > (
    SELECT AVG(P2.Precio)
    FROM Productos AS P2
    WHERE P2.Id_fab = pr.Id_fab
)
ORDER BY pr.Id_fab, pr.Precio DESC;

-- 51) CTE: total comprado por cliente, incluyendo clientes sin pedidos.
WITH VentasPorCliente AS (
    SELECT Cliente, SUM(Importe) AS TotalImporte
    FROM Pedidos
    GROUP BY Cliente
)
SELECT
    c.Num_Cli,
    c.Empresa,
    ISNULL(v.TotalImporte, 0) AS TotalImporte
FROM Clientes AS c
LEFT JOIN VentasPorCliente AS v ON c.Num_Cli = v.Cliente
ORDER BY TotalImporte DESC;

-- 52) CTE: total vendido por representante, incluyendo representantes sin pedidos.
WITH VentasPorRep AS (
    SELECT Rep, SUM(Importe) AS TotalImporte
    FROM Pedidos
    GROUP BY Rep
)
SELECT
    r.Num_Empl,
    r.Nombre,
    ISNULL(v.TotalImporte, 0) AS TotalImporte
FROM Representantes AS r
LEFT JOIN VentasPorRep AS v ON r.Num_Empl = v.Rep
ORDER BY TotalImporte DESC;

-- 53) Genera ranking de representantes por ventas.
SELECT
    Num_Empl,
    Nombre,
    Ventas,
    RANK() OVER (ORDER BY Ventas DESC) AS RankingVentas
FROM Representantes;

-- 54) Calcula acumulado de importe de pedidos por fecha y numero de pedido.
SELECT
    Num_Pedido,
    Fecha_Pedido,
    Importe,
    SUM(Importe) OVER (
        ORDER BY Fecha_Pedido, Num_Pedido
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS AcumuladoImporte
FROM Pedidos
ORDER BY Fecha_Pedido, Num_Pedido;

-- 55) Asigna numero de fila por cliente para identificar sus pedidos recientes.
SELECT
    Cliente,
    Num_Pedido,
    Fecha_Pedido,
    Importe,
    ROW_NUMBER() OVER (
        PARTITION BY Cliente
        ORDER BY Fecha_Pedido DESC, Num_Pedido DESC
    ) AS rn
FROM Pedidos;

-- 56) Obtiene el ultimo pedido de cada cliente usando ROW_NUMBER().
WITH UltimoPedidoCliente AS (
    SELECT
        Cliente,
        Num_Pedido,
        Fecha_Pedido,
        Importe,
        ROW_NUMBER() OVER (
            PARTITION BY Cliente
            ORDER BY Fecha_Pedido DESC, Num_Pedido DESC
        ) AS rn
    FROM Pedidos
)
SELECT Cliente, Num_Pedido, Fecha_Pedido, Importe
FROM UltimoPedidoCliente
WHERE rn = 1
ORDER BY Cliente;

-- 57) Ranking de representantes por ventas dentro de su region.
WITH RepConOficina AS (
    SELECT
        r.Num_Empl,
        r.Nombre,
        r.Oficina_Rep,
        o.Region,
        r.Ventas
    FROM Representantes AS r
    LEFT JOIN Oficinas AS o ON r.Oficina_Rep = o.Oficina
)
SELECT
    Region,
    Nombre,
    Ventas,
    DENSE_RANK() OVER (
        PARTITION BY Region
        ORDER BY Ventas DESC
    ) AS RankingEnRegion
FROM RepConOficina
ORDER BY Region, RankingEnRegion;

-- 58) Agrupa por producto y filtra los que vendieron mas de 10 unidades.
SELECT
    p.Fab,
    p.Producto,
    SUM(p.Cantidad) AS CantidadTotal,
    SUM(p.Importe) AS ImporteTotal
FROM Pedidos AS p
GROUP BY p.Fab, p.Producto
HAVING SUM(p.Cantidad) > 10
ORDER BY CantidadTotal DESC;

-- 59) Calcula credito disponible por cliente (limite menos compras).
SELECT
    c.Num_Cli,
    c.Empresa,
    ISNULL(SUM(p.Importe), 0) AS TotalComprado,
    c.Limite_Credito,
    c.Limite_Credito - ISNULL(SUM(p.Importe), 0) AS CreditoDisponible
FROM Clientes AS c
LEFT JOIN Pedidos AS p ON c.Num_Cli = p.Cliente
GROUP BY c.Num_Cli, c.Empresa, c.Limite_Credito
ORDER BY CreditoDisponible ASC;

-- 60) Evalua si cada representante cumple su cuota de ventas.
SELECT
    r.Num_Empl,
    r.Nombre,
    r.Cuota,
    r.Ventas,
    CASE
        WHEN r.Cuota IS NULL THEN 'Sin cuota'
        WHEN r.Ventas >= r.Cuota THEN 'Cumple o supera'
        ELSE 'No cumple'
    END AS EstadoCuota
FROM Representantes AS r
ORDER BY r.Num_Empl;


-- =====================================================
-- 40 CONSULTAS EXTRA: INDICES, VISTAS Y HAVING (61-100)
-- =====================================================

-- 61) Crea un indice para acelerar busquedas de pedidos por cliente.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Pedidos_Cliente'
      AND object_id = OBJECT_ID('dbo.Pedidos')
)
CREATE NONCLUSTERED INDEX IX_Pedidos_Cliente
ON dbo.Pedidos(Cliente);

-- 62) Crea un indice para consultas por representante y fecha de pedido.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Pedidos_Rep_Fecha'
      AND object_id = OBJECT_ID('dbo.Pedidos')
)
CREATE NONCLUSTERED INDEX IX_Pedidos_Rep_Fecha
ON dbo.Pedidos(Rep, Fecha_Pedido);

-- 63) Crea un indice compuesto para relacionar pedidos con productos.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Pedidos_Fab_Producto'
      AND object_id = OBJECT_ID('dbo.Pedidos')
)
CREATE NONCLUSTERED INDEX IX_Pedidos_Fab_Producto
ON dbo.Pedidos(Fab, Producto);

-- 64) Crea un indice para consultar clientes por representante asignado.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Clientes_RepCli'
      AND object_id = OBJECT_ID('dbo.Clientes')
)
CREATE NONCLUSTERED INDEX IX_Clientes_RepCli
ON dbo.Clientes(Rep_Cli);

-- 65) Crea un indice para consultas de representantes por oficina.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Representantes_Oficina'
      AND object_id = OBJECT_ID('dbo.Representantes')
)
CREATE NONCLUSTERED INDEX IX_Representantes_Oficina
ON dbo.Representantes(Oficina_Rep);

-- 66) Crea un indice para analizar jerarquia por jefe.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Representantes_Jefe'
      AND object_id = OBJECT_ID('dbo.Representantes')
)
CREATE NONCLUSTERED INDEX IX_Representantes_Jefe
ON dbo.Representantes(Jefe);

-- 67) Crea un indice para filtrar productos por fabricante y precio.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Productos_Fab_Precio'
      AND object_id = OBJECT_ID('dbo.Productos')
)
CREATE NONCLUSTERED INDEX IX_Productos_Fab_Precio
ON dbo.Productos(Id_fab, Precio);

-- 68) Crea un indice filtrado para productos sin stock.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Productos_SinStock'
      AND object_id = OBJECT_ID('dbo.Productos')
)
CREATE NONCLUSTERED INDEX IX_Productos_SinStock
ON dbo.Productos(Id_fab, Id_producto)
WHERE Stock = 0;

-- 69) Crea un indice para consultas por region de oficinas.
IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'IX_Oficinas_Region'
      AND object_id = OBJECT_ID('dbo.Oficinas')
)
CREATE NONCLUSTERED INDEX IX_Oficinas_Region
ON dbo.Oficinas(Region);

-- 70) Lista indices de las tablas principales de BDEJEMPLO2.
SELECT
    t.name AS Tabla,
    i.name AS Indice,
    i.type_desc AS TipoIndice
FROM sys.indexes AS i
INNER JOIN sys.tables AS t ON i.object_id = t.object_id
WHERE t.name IN ('Clientes', 'Oficinas', 'Pedidos', 'Productos', 'Representantes')
  AND i.index_id > 0
ORDER BY t.name, i.name;

-- 71) Crea vista de ventas por cliente.
IF OBJECT_ID('dbo.vw_BD2_VentasPorCliente', 'V') IS NOT NULL
    DROP VIEW dbo.vw_BD2_VentasPorCliente;
GO
CREATE VIEW dbo.vw_BD2_VentasPorCliente AS
SELECT
    c.Num_Cli,
    c.Empresa,
    COUNT(p.Num_Pedido) AS TotalPedidos,
    ISNULL(SUM(p.Importe), 0) AS TotalImporte
FROM dbo.Clientes AS c
LEFT JOIN dbo.Pedidos AS p ON c.Num_Cli = p.Cliente
GROUP BY c.Num_Cli, c.Empresa;
GO

-- 72) Consulta la vista de ventas por cliente ordenada por importe total.
SELECT Num_Cli, Empresa, TotalPedidos, TotalImporte
FROM dbo.vw_BD2_VentasPorCliente
ORDER BY TotalImporte DESC;

-- 73) Crea vista de ventas por representante.
IF OBJECT_ID('dbo.vw_BD2_VentasPorRepresentante', 'V') IS NOT NULL
    DROP VIEW dbo.vw_BD2_VentasPorRepresentante;
GO
CREATE VIEW dbo.vw_BD2_VentasPorRepresentante AS
SELECT
    r.Num_Empl,
    r.Nombre,
    COUNT(p.Num_Pedido) AS TotalPedidos,
    ISNULL(SUM(p.Importe), 0) AS TotalImporte
FROM dbo.Representantes AS r
LEFT JOIN dbo.Pedidos AS p ON r.Num_Empl = p.Rep
GROUP BY r.Num_Empl, r.Nombre;
GO

-- 74) Consulta top 5 representantes por importe de ventas.
SELECT TOP 5 Num_Empl, Nombre, TotalPedidos, TotalImporte
FROM dbo.vw_BD2_VentasPorRepresentante
ORDER BY TotalImporte DESC;

-- 75) Crea vista de ventas por producto.
IF OBJECT_ID('dbo.vw_BD2_VentasPorProducto', 'V') IS NOT NULL
    DROP VIEW dbo.vw_BD2_VentasPorProducto;
GO
CREATE VIEW dbo.vw_BD2_VentasPorProducto AS
SELECT
    pr.Id_fab,
    pr.Id_producto,
    pr.Descripcion,
    ISNULL(SUM(p.Cantidad), 0) AS CantidadVendida,
    ISNULL(SUM(p.Importe), 0) AS ImporteVendido
FROM dbo.Productos AS pr
LEFT JOIN dbo.Pedidos AS p
    ON pr.Id_fab = p.Fab
   AND pr.Id_producto = p.Producto
GROUP BY pr.Id_fab, pr.Id_producto, pr.Descripcion;
GO

-- 76) Consulta productos con mayor cantidad vendida desde la vista.
SELECT TOP 10 Id_fab, Id_producto, Descripcion, CantidadVendida, ImporteVendido
FROM dbo.vw_BD2_VentasPorProducto
ORDER BY CantidadVendida DESC;

-- 77) Crea vista de desempeño de oficinas (objetivo vs ventas).
IF OBJECT_ID('dbo.vw_BD2_DesempenoOficinas', 'V') IS NOT NULL
    DROP VIEW dbo.vw_BD2_DesempenoOficinas;
GO
CREATE VIEW dbo.vw_BD2_DesempenoOficinas AS
SELECT
    Oficina,
    Ciudad,
    Region,
    Objetivo,
    Ventas,
    (Ventas - Objetivo) AS Diferencia
FROM dbo.Oficinas;
GO

-- 78) Consulta oficinas ordenadas por mejor diferencia frente al objetivo.
SELECT Oficina, Ciudad, Region, Objetivo, Ventas, Diferencia
FROM dbo.vw_BD2_DesempenoOficinas
ORDER BY Diferencia DESC;

-- 79) Usa HAVING para clientes con 2 o mas pedidos.
SELECT p.Cliente, COUNT(*) AS TotalPedidos
FROM dbo.Pedidos AS p
GROUP BY p.Cliente
HAVING COUNT(*) >= 2
ORDER BY TotalPedidos DESC;

-- 80) Usa HAVING para clientes con compras totales mayores a 30000.
SELECT p.Cliente, SUM(p.Importe) AS TotalComprado
FROM dbo.Pedidos AS p
GROUP BY p.Cliente
HAVING SUM(p.Importe) > 30000
ORDER BY TotalComprado DESC;

-- 81) Usa HAVING para representantes con mas de 2 pedidos atendidos.
SELECT p.Rep, COUNT(*) AS TotalPedidos
FROM dbo.Pedidos AS p
WHERE p.Rep IS NOT NULL
GROUP BY p.Rep
HAVING COUNT(*) > 2
ORDER BY TotalPedidos DESC;

-- 82) Usa HAVING para representantes con ventas en pedidos mayores a 20000.
SELECT p.Rep, SUM(p.Importe) AS TotalImporte
FROM dbo.Pedidos AS p
WHERE p.Rep IS NOT NULL
GROUP BY p.Rep
HAVING SUM(p.Importe) > 20000
ORDER BY TotalImporte DESC;

-- 83) Usa HAVING para fabricantes con mas de 50 unidades vendidas.
SELECT p.Fab, SUM(p.Cantidad) AS CantidadTotal
FROM dbo.Pedidos AS p
GROUP BY p.Fab
HAVING SUM(p.Cantidad) > 50
ORDER BY CantidadTotal DESC;

-- 84) Usa HAVING para productos con mas de 10 unidades vendidas.
SELECT p.Fab, p.Producto, SUM(p.Cantidad) AS CantidadTotal
FROM dbo.Pedidos AS p
GROUP BY p.Fab, p.Producto
HAVING SUM(p.Cantidad) > 10
ORDER BY CantidadTotal DESC;

-- 85) Usa HAVING para años con ventas totales mayores a 50000.
SELECT YEAR(p.Fecha_Pedido) AS Anio, SUM(p.Importe) AS TotalImporte
FROM dbo.Pedidos AS p
GROUP BY YEAR(p.Fecha_Pedido)
HAVING SUM(p.Importe) > 50000
ORDER BY Anio;

-- 86) Usa HAVING para meses con importe promedio de pedido mayor a 5000.
SELECT YEAR(p.Fecha_Pedido) AS Anio, MONTH(p.Fecha_Pedido) AS Mes, AVG(p.Importe) AS PromedioImporte
FROM dbo.Pedidos AS p
GROUP BY YEAR(p.Fecha_Pedido), MONTH(p.Fecha_Pedido)
HAVING AVG(p.Importe) > 5000
ORDER BY Anio, Mes;

-- 87) Usa HAVING para oficinas con ventas mayores a su objetivo agregado.
SELECT o.Region, SUM(o.Ventas) AS VentasRegion, SUM(o.Objetivo) AS ObjetivoRegion
FROM dbo.Oficinas AS o
GROUP BY o.Region
HAVING SUM(o.Ventas) > SUM(o.Objetivo)
ORDER BY VentasRegion DESC;

-- 88) Usa HAVING para oficinas con al menos 2 representantes.
SELECT r.Oficina_Rep, COUNT(*) AS CantRepresentantes
FROM dbo.Representantes AS r
WHERE r.Oficina_Rep IS NOT NULL
GROUP BY r.Oficina_Rep
HAVING COUNT(*) >= 2
ORDER BY CantRepresentantes DESC;

-- 89) Usa HAVING para fabricantes con precio promedio de producto mayor a 500.
SELECT pr.Id_fab, AVG(pr.Precio) AS PrecioPromedio
FROM dbo.Productos AS pr
GROUP BY pr.Id_fab
HAVING AVG(pr.Precio) > 500
ORDER BY PrecioPromedio DESC;

-- 90) Usa HAVING para fabricantes con valor de inventario mayor a 10000.
SELECT pr.Id_fab, SUM(pr.Precio * pr.Stock) AS ValorInventario
FROM dbo.Productos AS pr
GROUP BY pr.Id_fab
HAVING SUM(pr.Precio * pr.Stock) > 10000
ORDER BY ValorInventario DESC;

-- 91) Usa HAVING para clientes con credito menor al total comprado.
SELECT
    c.Num_Cli,
    c.Empresa,
    c.Limite_Credito,
    SUM(p.Importe) AS TotalComprado
FROM dbo.Clientes AS c
INNER JOIN dbo.Pedidos AS p ON c.Num_Cli = p.Cliente
GROUP BY c.Num_Cli, c.Empresa, c.Limite_Credito
HAVING SUM(p.Importe) > c.Limite_Credito
ORDER BY TotalComprado DESC;

-- 92) Usa HAVING para representantes con diferencia positiva entre ventas y cuota.
SELECT
    r.Num_Empl,
    r.Nombre,
    r.Cuota,
    r.Ventas,
    (r.Ventas - ISNULL(r.Cuota, 0)) AS Diferencia
FROM dbo.Representantes AS r
WHERE r.Cuota IS NOT NULL
GROUP BY r.Num_Empl, r.Nombre, r.Cuota, r.Ventas
HAVING (r.Ventas - ISNULL(r.Cuota, 0)) > 0
ORDER BY Diferencia DESC;

-- 93) Crea vista de clientes con representante y oficina.
IF OBJECT_ID('dbo.vw_BD2_ClientesRepOficina', 'V') IS NOT NULL
    DROP VIEW dbo.vw_BD2_ClientesRepOficina;
GO
CREATE VIEW dbo.vw_BD2_ClientesRepOficina AS
SELECT
    c.Num_Cli,
    c.Empresa,
    r.Num_Empl AS RepID,
    r.Nombre AS Representante,
    o.Oficina,
    o.Ciudad,
    o.Region
FROM dbo.Clientes AS c
LEFT JOIN dbo.Representantes AS r ON c.Rep_Cli = r.Num_Empl
LEFT JOIN dbo.Oficinas AS o ON r.Oficina_Rep = o.Oficina;
GO

-- 94) Consulta clientes con su representante y oficina desde la vista.
SELECT Num_Cli, Empresa, RepID, Representante, Oficina, Ciudad, Region
FROM dbo.vw_BD2_ClientesRepOficina
ORDER BY Empresa;

-- 95) Crea vista de pedidos detallados con descripcion de producto.
IF OBJECT_ID('dbo.vw_BD2_PedidosDetallados', 'V') IS NOT NULL
    DROP VIEW dbo.vw_BD2_PedidosDetallados;
GO
CREATE VIEW dbo.vw_BD2_PedidosDetallados AS
SELECT
    p.Num_Pedido,
    p.Fecha_Pedido,
    p.Cliente,
    p.Rep,
    p.Fab,
    p.Producto,
    pr.Descripcion,
    p.Cantidad,
    p.Importe
FROM dbo.Pedidos AS p
INNER JOIN dbo.Productos AS pr
    ON p.Fab = pr.Id_fab
   AND p.Producto = pr.Id_producto;
GO

-- 96) Consulta pedidos detallados de mayor a menor importe.
SELECT TOP 15 Num_Pedido, Fecha_Pedido, Cliente, Rep, Fab, Producto, Descripcion, Cantidad, Importe
FROM dbo.vw_BD2_PedidosDetallados
ORDER BY Importe DESC;

-- 97) Usa HAVING sobre la vista de ventas por cliente para filtrar importes altos.
SELECT Empresa, TotalPedidos, TotalImporte
FROM dbo.vw_BD2_VentasPorCliente
GROUP BY Empresa, TotalPedidos, TotalImporte
HAVING TotalImporte > 40000
ORDER BY TotalImporte DESC;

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
  AND OBJECT_NAME(s.object_id) IN ('Clientes', 'Oficinas', 'Pedidos', 'Productos', 'Representantes')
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

-- 100) Usa HAVING para regiones con al menos 3 pedidos asociados via representantes.
SELECT
    o.Region,
    COUNT(p.Num_Pedido) AS TotalPedidos,
    SUM(p.Importe) AS TotalImporte
FROM dbo.Oficinas AS o
INNER JOIN dbo.Representantes AS r ON o.Oficina = r.Oficina_Rep
INNER JOIN dbo.Pedidos AS p ON r.Num_Empl = p.Rep
GROUP BY o.Region
HAVING COUNT(p.Num_Pedido) >= 3
ORDER BY TotalImporte DESC;
