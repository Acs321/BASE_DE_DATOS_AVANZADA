USE SalesDB;


--Crear una tabla copia de Costumers
SELECT *
INTO Sales.DBCutomers
FROM Sales.Customers

SELECT *
FROM Sales.DBCutomers
WHERE CustomerID = 1;

--Crear un Clustered Index  on  Sales.DbCustomers usando .CustomerID

CREATE CLUSTERED InDEX idx_DBCustomers_CustomerID
ON  Sales.DBCutomers(CustomerID);