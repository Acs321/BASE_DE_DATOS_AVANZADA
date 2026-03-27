


# Subqueries (Subconsultas)

Una subconsulta es una consulta anidada dento de otra consultqa que permite resolver problemas en varios niveles de informacion 

Dependiendo de donde se coloque y que retorne, cambia su comportamiento

**Clasificacion**
1. Subconsultas escalares
2. Subconsultas con IN, ANY, ALL
3. Subconsultas correlacionadas 
4. Subconsultas en SELECT
5. Subconsultas en FROM (TABLAS DERIVADAS)

##E
Devueleve un unico valor, es por ello que se pueden utilizar con operadores = ,<,>

Eejemplo 

``` sql 
--Consulta prinsipal
SELECT *
FROM pedidos
WHERE total = 
(
SELECT 
MAX (total)
FROM pedidos
);

```

Orden de ejecucion 
1. Se ejecuta la subconsulta 
2. Devuelve 1500
3. La consulta principal ocupa es valor 




## Subconsultas de una columna (IN, ANY, ALL)
Devuelve varios valores pero en una sola columna 
1. cleinetes que han echo pedidos

```sql
select * 
from cliente 
where id_cliente in (
	SELECT id_cliente
	FROM pedidos
); 
```



como se declaran las variables, los tipos de datos en sql server (transact sql), operadores (relaciones, aritmeticos, logios), estructras de control (ciclos), manejo de excepciones y como trabajan con una transacción, funciones creadas por el usuario, store procedures, triggers, funciones de Cadena, Funciones de fecha, funciones de valores nulos, format, case.