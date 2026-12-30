/* ==============================================================
   GROUP BY, COUNT, SUM, AVG y HAVING
   Base de datos: Northwind (SQL Server)
   Objetivo: agrupar registros para verificar totales y cantidades
   ============================================================== */

USE Northwind;
GO


/* 1. Cantidad de productos por categoría
   Resultado esperado: 8 filas */
SELECT
    CategoryID,
    COUNT(ProductName) AS Cantidad
FROM Products
GROUP BY CategoryID;


/* 2. Cantidad de productos por categoría, con su nombre
   Ordenado de mayor a menor.
   Resultado esperado: 8 filas. Primera: Confections, con 13 */
SELECT
    c.CategoryName,
    COUNT(p.ProductName) AS Cantidad
FROM Categories AS c
JOIN Products AS p
    ON c.CategoryID = p.CategoryID
GROUP BY c.CategoryName
ORDER BY Cantidad DESC;


/* 3. Cantidad de productos por proveedor
   Ordenado de mayor a menor.
   Resultado esperado: 29 filas. Máximo: 5 productos */
SELECT
    s.CompanyName,
    COUNT(p.ProductName) AS Cantidad
FROM Products AS p
JOIN Suppliers AS s
    ON p.SupplierID = s.SupplierID
GROUP BY s.CompanyName
ORDER BY Cantidad DESC;


/* 4. Categorías con más de 10 productos
   HAVING filtra los grupos después de contar.
   Resultado esperado: 4 filas. Dairy Products no aparece porque
   tiene exactamente 10 */
SELECT
    c.CategoryName,
    COUNT(p.ProductName) AS Cantidad
FROM Categories AS c
JOIN Products AS p
    ON c.CategoryID = p.CategoryID
GROUP BY c.CategoryName
HAVING COUNT(*) > 10
ORDER BY Cantidad DESC;


/* 5. Precio promedio y stock total por categoría
   Ordenado por precio promedio, de mayor a menor.
   Resultado esperado: 8 filas. Primera: Meat/Poultry */
SELECT
    c.CategoryName,
    AVG(p.UnitPrice) AS PrecioPromedio,
    SUM(p.UnitsInStock) AS StockTotal
FROM Categories AS c
JOIN Products AS p
    ON c.CategoryID = p.CategoryID
GROUP BY c.CategoryName
ORDER BY PrecioPromedio DESC;
