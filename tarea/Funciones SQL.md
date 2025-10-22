# Portada

- **Nombre completo:** Meztli Lizeth Pioquinto Aguilar 

- **Materia:** Inteligencia de Negocios 10IEVNDG1

- **Matricula:** 22300081

- **Fecha:**  9/1/2025

- **Actividad :** Funciones SQL
----

# Funciones SQL

## Funciones de cadenas
Las funciones de cadenas en SQL se utilizan para manipular datos de texto. Algunas funciones comunes incluyen `CONCAT()`, `SUBSTRING()`, `LENGTH()`, etc.


### Sintaxis de las funciones de cadenas

SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM employees;

# Ejemplo de funciones de cadenas

```
SELECT UPPER(Nombre) AS [Nombre]
FROM clientes;


SELECT UPPER(Nombre) AS [Cliente], UPPER(Ciudad) AS [Ciudad]
FROM clientes
ORDER BY Edad DESC;
```

| Cliente       | Ciudad           |
|---------------|------------------|
| JUAN PEREZ    | CIUDAD DE MÉXICO |
| MARIA LOPEZ   | GUADALAJARA      |



# Funciones de Fechas

Las funciones de fechas permiten manipular y realizar cálculos con datos de tipo fecha. Algunas funciones útiles son GETDATE(), DATEADD(), y DATEDIFF(). Estas funciones son esenciales para trabajar con datos temporales.

# Sintaxis:
-- Obtener la fecha y hora actuales
SELECT GETDATE() AS [Fecha Actual];

# Ejemplo:
-- Mostrar los clientes cuya ciudad sea 'Guadalajara'
SELECT UPPER(Nombre) AS [Cliente], Edad, UPPER(Ciudad) AS [Ciudad]
FROM clientes
WHERE Ciudad = 'Guadalajara';
````
Resultados:
| Cliente        | Edad | Ciudad     |
|----------------|------|------------|
| LUISA FERNANDEZ| 28   | GUADALAJARA|
| CARLOS PEREZ   | 34   | GUADALAJARA|
````

# Control de Valores Nulos
Explicación teórica:

El control de valores nulos es esencial para evitar errores de interpretación de datos. Las funciones IS NULL y IS NOT NULL se utilizan para verificar si un campo tiene o no un valor nulo.

# Sintaxis:

-- Listar clientes cuya ciudad sea nula
SELECT UPPER(Nombre) AS [Cliente], Edad, UPPER(Ciudad) AS [Ciudad]
FROM clientes
WHERE Ciudad IS NULL;

# Ejemplo:
-- Reemplazar valores nulos en la columna 'Ciudad'
UPDATE clientes
SET Ciudad = 'Sin Ciudad'
WHERE Ciudad IS NULL;
````
Resultados:
| Cliente      | Edad | Ciudad    |
|--------------|------|-----------|
| JUAN PEREZ   | 30   | Sin Ciudad|
| LUIS PEREZ   | 34   | Sin Ciudad|
````
# Uso de MERGE


La instrucción MERGE en SQL permite realizar una combinación de datos entre dos tablas. Se utiliza para hacer actualizaciones, inserciones o eliminaciones basadas en la existencia de coincidencias entre las tablas.

# Sintaxis:
-- Uso de MERGE para actualizar o insertar datos
MERGE INTO clientes AS target
USING nuevos_clientes AS source
ON target.IdCliente = source.IdCliente
WHEN MATCHED THEN
    UPDATE SET target.Nombre = source.Nombre
WHEN NOT MATCHED THEN
    INSERT (IdCliente, Nombre, Ciudad)
    VALUES (source.IdCliente, source.Nombre, source.Ciudad);

# Ejemplo:
MERGE INTO clientes AS target
USING (SELECT 7 AS IdCliente, 'Benito Kano' AS Nombre, 'Lima los Pies' AS Ciudad) AS source
ON target.IdCliente = source.IdCliente
WHEN MATCHED THEN
    UPDATE SET target.Nombre = source.Nombre, target.Ciudad = source.Ciudad
WHEN NOT MATCHED THEN
    INSERT (IdCliente, Nombre, Ciudad)
    VALUES (source.IdCliente, source.Nombre, source.Ciudad);
````
Resultados:
| Cliente     | Ciudad         |
|-------------|----------------|
| Benito Kano | Lima los Pies  |
````

# Uso de CASE


La función CASE en SQL permite realizar expresiones condicionales. Funciona como un "si-entonces", permitiendo retornar valores diferentes según ciertas condiciones.

# Sintaxis:
-- Uso de CASE para clasificar edades
SELECT Nombre, Edad,
    CASE
        WHEN Edad < 18 THEN 'Menor de edad'
        WHEN Edad BETWEEN 18 AND 65 THEN 'Adulto'
        ELSE 'Adulto mayor'
    END AS Clasificacion
FROM clientes;

# Ejemplo:

SELECT Nombre, Edad,
    CASE
        WHEN Edad < 18 THEN 'Menor'
        WHEN Edad BETWEEN 18 AND 35 THEN 'Joven'
        ELSE 'Adulto'
    END AS Categoria
FROM clientes;
````
Resultados:
| Nombre      | Edad | Categoria |
|-------------|------|-----------|
| Ana Torres  | 25   | Joven     |
| Luis Perez  | 34   | Joven     |
| Sofía Lopez | 19   | Joven     |
| Juan Perez  | 17   | Menor     |`
````