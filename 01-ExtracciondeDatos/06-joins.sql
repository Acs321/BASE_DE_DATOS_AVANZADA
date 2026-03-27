USE Northwind;

SELECT TOP 0 CategoryID, CategoryName
INTO categoriesnew
FROM Categories;


ALTER TABLE categoriesnew
ADD CONSTRAINT pk_categories_new
PRIMARY KEY (Categoryid);

SELECT TOP 0 productid, ProductName, CategoryID
INTO productsnew
FROM Products;


ALTER TABLE productsnew
ADD CONSTRAINT pk_products_new
PRIMARY KEY (productid);

ALTER TABLE productsnew
ADD CONSTRAINT fk_products_categories2
FOREIGN KEY (categoryid)
REFERENCES categoriesnew (categoryid)
ON DELETE CASCADE;

INSERT INTO categoriesnew
VALUES
('C1'),
('C2'),
('C3'),
('C4');

INSERT INTO productsnew
VALUES
('P1', 1),
('P2', 1),
('P3', 2),
('P4', 2),
('P5', 4),
('P6', NULL);


SELECT *
FROM categoriesnew as c
inner join 
productsnew as  p
on p.CategoryID = c.CategoryID

SELECT *
FROM categoriesnew as c 
left join 
productsnew as p 
on  p.CategoryID = c.CategoryID
where ProductID is null;


SELECT *
FROM categoriesnew as c 
right join 
productsnew as p 
on  p.CategoryID = c.CategoryID
where ProductID is null;


SELECT *
FROM categoriesnew as  c
right join
productsnew as p
on p.CategoryID = c.CategoryID
where c.CategoryID is null;






select  top 0

CategoryID as [Numero],
CategoryName as [Nombre],
[Description] as [Descripcion]
into categorias_nuevas


from Categories;


SELECT CategoryID, CategoryName
INTO categoriesnew
FROM Categories;



insert into Categories
values('Ropa','Ropa de paca',null),

('Linea blanca','Ropa de Robin', null);

select *
from Categories As c
inner join categorias_nuevas as cn
on c.CategoryID = cn. Numero ;


select *
from categorias_nuevas;

select c.CategoryID,c.CategoryName,c. Description
from Categories As c
inner join categorias_nuevas as cn
on c.CategoryID = cn. Numero ;




Insert into  categorias_nuevas
select c.CategoryName,c. Description
from Categories As c
inner join categorias_nuevas as cn
on c.CategoryID = cn. Numero

where cn.Numero is null;




select c.CategoryName,c. Description
from Categories As c
inner join categorias_nuevas as cn
on c.CategoryID = cn. Numero

where cn.Numero is null;


insert into Categories
values('Bevidas','Bevidas corrientes',null),

('Deportes','para los que perdieron ', null);

select c.CategoryName,c. Description
from Categories As c
inner join categorias_nuevas as cn
on c.CategoryID = cn. Numero

where cn.Numero is null;



delete from categorias_nuevas;


Insert into categorias_nuevas
select
UPPER(c.CategoryName) as [categories],
UPPER(CAST(c.Description AS varchar)) as [Descripcion]


c.CategoryName,c. Description
from Categories As c
inner join categorias_nuevas as cn
on c.CategoryID = cn. Numero
where cn. Numero is null;



select c.CategoryName,c. Description
from Categories As c
inner join categorias_nuevas as cn
on c.CategoryID = cn. Numero


DELETE categorias_nuevas ;

--Reinicia los identitis (No se puede cuando las tablas tienen identitad referncial,
--Si no utilizar truncate)
DBCC CHECKIDENT ('categorias_nuevas', RESEED, 0)

--El truncate elimina los datos de la tabala al igual que el delete
--pero solo funcioan si nop tiene identidad referencial, 
--ademas reinicia los identiti
TRUNCATE TABLE categorias_nuevas;


--full join 
select * from 
categoriesnew as c
full join 
 
productsnew as p
on.c.CategoryID = p.CategoryID;



--Cross join (Producto carteciano)
select * from 

categoriesnew as c
cross join 
productsnew as p;




