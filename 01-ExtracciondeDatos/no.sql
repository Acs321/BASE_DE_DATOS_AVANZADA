CREATE DATABASE bdsubqueries;

use bdsubqueries;

CREATE TABLE cliente (
id_cliente int not  null identity (1,1) primary key,
nombre varchar (50) not null,
ciudad varchar (50) not null,

);


CREATE TABLE pedidos (
id_pedidos int not null identity (1, 1) primary key,
id_cliente int not null, 
total money not null,
fecha date not null
constraint fk_pedidos_cleintes
FOREIGN KEY (id_cliente)
REFERENCES cliente (id_cliente)
ON DELETE CASCADE
)


INSERT INTO cliente (nombre, ciudad) VALUES
('Ana', 'CDMX'),
('Luis', 'Guadalajara'),
('Marta', 'CDMX'),
('Pedro', 'Monterrey'),
('Sofia', 'Puebla'),
('Carlos', 'CDMX'), 
('Artemio', 'Pachuca'), 
('Roberto', 'Veracruz');

INSERT INTO pedidos (id_cliente, total, fecha) VALUES
(1, 1000.00, '2024-01-10'),
(1, 500.00,  '2024-02-10'),
(2, 300.00,  '2024-01-05'),
(3, 1500.00, '2024-03-01'),
(3, 700.00,  '2024-03-15'),
(1, 1200.00, '2024-04-01'),
(2, 800.00,  '2024-02-20'),
(3, 400.00,  '2024-04-10');


SELECT * FROM pedidos
SELECT * FROM cliente



--	SUBCONSULTA

SELECT 
MAX (total)
FROM pedidos

--Consulta prinsipal
SELECT *
FROM pedidos
WHERE total = 
(
SELECT 
MAX (total)
FROM pedidos
);



SELECT TOP 1* FROM 
pedidos 
ORDER BY total DESC;


--Selecionar el cliente que hizo el pedido mas caro 

--Subconsulta
SELECT  id_cliente
FROM pedidos
WHERE total = 
(
SELECT MAX(total) FROM pedidos
);

--Consulta prinsipal

SELECT TOP 1 * 
FROM pedidos
WHERE id_cliente= 
(
	SELECT  id_cliente
	FROM pedidos
	WHERE total = 
	(
	SELECT MAX(total) FROM pedidos
	)

);






SELECT  top 1
p.id_cliente, 
c.nombre,
p.total,
p.fecha


FROM pedidos AS p
INNER JOIN 
cliente as c
on p.id_cliente = c.id_cliente
WHERE p.id_cliente= 
(
	SELECT  id_cliente
	FROM pedidos
	WHERE total = 
	(
	SELECT MAX(total) FROM pedidos
	)

);


SELECT  top 1
p.id_cliente, 
c.nombre,
p.total,
p.fecha,
MAX (p.total)


FROM pedidos AS p
INNER JOIN 
cliente as c
on p.id_cliente = c.id_cliente
GROUP BY p.id_cliente, 
c.nombre,
p.total,
p.fecha
ORDER BY total DESC
;


--SELECIONAR LOS PEDIDOS CON MAYERES PROMEDIOS

SELECT AVG(total)
FROM pedidos

SELECT * 
FROM pedidos
WHERE total >(
	SELECT AVG(total)
	FROM pedidos
);

--Mostrar el cliente con menor id

SELECT MIN(id_cliente)
FROM pedidos

SELECT p.fecha, p.id_cliente, c.nombre
FROM pedidos AS p
INNER JOIN 
cliente as c 
ON p.id_cliente = c.id_cliente
WHERE id_cliente = (
SELECT MIN(id_cliente)
FROM pedidos
);

---Mostrar el ultimo pedido realizado 


SELECT MAX(fecha)
FROM	pedidos;


SELECT P.id_cliente, p.total
FROM pedidos AS P
INNER JOIN 
cliente as c 
on p.id_cliente = c.id_cliente
WHERE fecha = (

SELECT MAX(fecha)
FROM	pedidos

);



--Mostrar el pedido con el total mas bajo

SELECT min(total)

from pedidos


SELECT *
FROM pedidos
where total = (

SELECT min(total)

from pedidos
);






--Selecionar los pediodos con el nombre del cliente cuyo total (Freight ) se
-- mayot al promedio general  del Freigt

Select avg (Freight)
from orders


SELECT
    o.orderid,
    c.companyName,
    o.Freight
FROM orders AS o
INNER JOIN
    customers AS c
ON o.customerid = c.customerId;
WHERE o.Freight > (

Select avg (Freight)
from orders
)
ORDER BY Freight DESC 
;





--1. cleinetes que han echo pedidos
SELECT id_cliente
FROM pedidos;


select * 
from cliente 
where id_cliente in (
	SELECT id_cliente
	FROM pedidos
);




select DISTINCT c.id_cliente, c.nombre, c.ciudad
from cliente as c 
INNER JOIN pedidos as p
ON c.id_cliente = p.id_cliente


DECLARE @X INT 
SET @X = 10

SELECT @X 

--Selecionar clientes de la cdmx que han escho pedidos

SELECT * 
FROM pedidos as p
INNER JOIN cliente as c
on p.id_cliente = c.id_cliente
where c.ciudad= 'CDMX';