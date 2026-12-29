/* ==============================================================
   H3 - JOINs
   Base de datos: Northwind (SQL Server)
   Objetivo: combinar tablas para validar datos relacionados

   Contenido
     INNER JOIN: consultas 1 a 5
     LEFT JOIN:  consultas 6 a 8
   ============================================================== */

USE Northwind;
GO


/* ==============================================================
   INNER JOIN
   Devuelve solo las filas con coincidencia en las dos tablas
   ============================================================== */

/* 1. Productos con su categoría
   Une cada producto con el nombre de su categoría.
   Resultado esperado: 77 filas */
SELECT
    p.ProductName,
    c.CategoryName
FROM Products AS p
INNER JOIN Categories AS c
    ON p.CategoryID = c.CategoryID;


/* 2. Productos con su proveedor
   Une cada producto con la empresa que lo provee.
   Resultado esperado: 77 filas */
SELECT
    p.ProductName,
    s.CompanyName
FROM Products AS p
INNER JOIN Suppliers AS s
    ON p.SupplierID = s.SupplierID;


/* 3. Pedidos con el empleado que los cargó
   Muestra quién registró cada pedido.
   Resultado esperado: 830 filas */
SELECT
    o.OrderID,
    e.LastName,
    e.FirstName
FROM Orders AS o
INNER JOIN Employees AS e
    ON o.EmployeeID = e.EmployeeID;


/* 4. Pedidos de clientes de Argentina
   Combina un JOIN con un filtro por país.
   Resultado esperado: 16 filas */
SELECT
    o.OrderID,
    o.OrderDate,
    c.CompanyName
FROM Orders AS o
INNER JOIN Customers AS c
    ON o.CustomerID = c.CustomerID
WHERE c.Country = 'Argentina';


/* 5. Detalle de los pedidos
   Un pedido puede tener varios productos, por eso hay más filas que pedidos.
   Resultado esperado: 2155 filas */
SELECT
    od.OrderID,
    p.ProductName,
    od.Quantity
FROM Products AS p
INNER JOIN [Order Details] AS od
    ON p.ProductID = od.ProductID;


/* ==============================================================
   LEFT JOIN
   Devuelve todas las filas de la primera tabla y completa con
   NULL cuando no hay coincidencia en la segunda
   ============================================================== */

/* 6a. Todos los clientes con sus pedidos
   Incluye a los clientes que nunca compraron.
   Resultado esperado: 832 filas (830 pedidos + 2 clientes sin pedidos) */
SELECT
    c.CompanyName,
    o.OrderID
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID;


/* 6b. Solo los clientes que nunca compraron
   IS NULL deja únicamente las filas sin coincidencia.
   Resultado esperado: 2 filas */
SELECT
    c.CompanyName,
    o.OrderID
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;


/* 7. Productos que nunca se vendieron
   Control de datos: busca productos sin ninguna venta.
   Resultado esperado: 0 filas */
SELECT
    p.ProductName,
    od.OrderID
FROM Products AS p
LEFT JOIN [Order Details] AS od
    ON p.ProductID = od.ProductID
WHERE od.OrderID IS NULL;


/* 8. Empleados sin pedidos
   Control de datos: busca empleados que nunca cargaron un pedido.
   Resultado esperado: 0 filas */
SELECT
    e.FirstName,
    e.LastName,
    o.OrderID
FROM Employees AS e
LEFT JOIN Orders AS o
    ON e.EmployeeID = o.EmployeeID
WHERE o.OrderID IS NULL;
