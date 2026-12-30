/* ==============================================================
   H1 - SELECT y WHERE
   Base de datos: Northwind (SQL Server)
   Objetivo: filtrar registros para consultar los datos a validar
   ============================================================== */

USE Northwind;
GO


/* 1. Clientes de Argentina
   Filtro por igualdad con =.
   Resultado esperado: 3 filas */
SELECT *
FROM Customers
WHERE Country = 'Argentina';


/* 2. Clientes de afuera de Estados Unidos
   Filtro por distinto con <>.
   Resultado esperado: 78 filas */
SELECT *
FROM Customers
WHERE Country <> 'USA';


/* 3. Clientes cuyo nombre empieza con A
   Filtro por patrón con LIKE.
   Resultado esperado: 4 filas */
SELECT *
FROM Customers
WHERE CompanyName LIKE 'A%';


/* 4. Clientes de España o México
   Filtro por lista de valores con IN.
   Resultado esperado: 10 filas */
SELECT *
FROM Customers
WHERE Country IN ('Spain', 'Mexico');


/* 5. Productos con precio entre 10 y 20
   Filtro por rango con BETWEEN, que incluye los dos extremos.
   Resultado esperado: 29 filas */
SELECT *
FROM Products
WHERE UnitPrice BETWEEN 10 AND 20;


/* 6. Productos caros con poco stock
   Con AND se tienen que cumplir las dos condiciones.
   Resultado esperado: 6 filas */
SELECT *
FROM Products
WHERE UnitPrice > 20
  AND UnitsInStock < 10;


/* 7. Productos muy caros o discontinuados
   Con OR alcanza con que se cumpla una condición.
   Resultado esperado: 13 filas */
SELECT *
FROM Products
WHERE UnitPrice > 50
   OR Discontinued = 1;


/* 8. Países donde hay clientes, sin repetir
   DISTINCT muestra cada valor una sola vez.
   Resultado esperado: 21 filas */
SELECT DISTINCT Country
FROM Customers;


/* 9. Clientes sin región cargada
   Control de datos: IS NULL encuentra los datos faltantes.
   Resultado esperado: 60 filas */
SELECT *
FROM Customers
WHERE Region IS NULL;


/* 10. Clientes de Argentina o Brasil que son dueños
   Los paréntesis hacen que el OR se resuelva antes que el AND.
   Resultado esperado: 0 filas */
SELECT *
FROM Customers
WHERE (Country = 'Argentina' OR Country = 'Brazil')
  AND ContactTitle = 'Owner';
