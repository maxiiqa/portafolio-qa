# Portafolio de QA

Práctica personal de testing: consultas SQL para validar datos, pruebas de API y casos de prueba.

Estoy formándome como QA y uso este repositorio para mostrar lo que voy aprendiendo.

## Contenido

| Carpeta | Qué hay |
|---|---|
| [sql](sql) | Consultas sobre la base Northwind, con el resultado esperado de cada una |
| [postman](postman) | Colección con 6 pedidos a la API pública JSONPlaceholder y su entorno |

### Base de datos

Las consultas SQL usan **Northwind**, una base de ejemplo de Microsoft para practicar. Simula una empresa ficticia que vende alimentos, con sus clientes, pedidos, productos y proveedores. No contiene datos reales.

### Pruebas de API

| Pedido | Método | Código esperado |
|---|---|---|
| Obtener usuario existente | GET | 200 |
| Obtener usuario inexistente | GET | 404 |
| Crear post | POST | 201 |
| Reemplazar post | PUT | 200 |
| Modificar título del post | PATCH | 200 |
| Borrar post | DELETE | 200 |

### Próximamente

- Validaciones automáticas en Postman
- Casos de prueba y reportes de bugs

## Herramientas

- SQL Server Express y SQL Server Management Studio (SSMS)
- Postman

## Cómo ejecutar las consultas

1. Instalar SQL Server Express y SSMS.
2. Cargar la base [Northwind](https://github.com/microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs), de Microsoft.
3. Abrir el archivo `.sql` en SSMS y ejecutarlo con F5.

Las consultas solo leen datos, no modifican la base.
