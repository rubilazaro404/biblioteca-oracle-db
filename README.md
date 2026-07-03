# Sistema de Gestión de Biblioteca

## Descripción

Este proyecto implementa una base de datos en Oracle para la gestión de una biblioteca. El sistema permite administrar libros, autores, categorías, editoriales, usuarios, bibliotecarios, préstamos, devoluciones y multas.

## Integrantes

- Carlos Escandon Inga
- Victor Hugo Mercado Herquinio
- Valeria Rubi Lazaro Cortez

## Requisitos

- Oracle Database
- Oracle SQL Developer

## Estructura del proyecto

```
01_tables.sql      -> Creación de tablas, restricciones, secuencias y triggers.
02_inserts.sql     -> Inserción de datos de prueba.
03_queries.sql     -> Consultas de la idea de negocio.
04_views.sql       -> Creación de vistas.
```

## Orden de ejecución

Los scripts deben ejecutarse en el siguiente orden:

1. `01_tables.sql`
2. `02_inserts.sql`
3. `03_queries.sql`
4. `04_views.sql`

## Modelo de datos

La base de datos está compuesta por las siguientes entidades:

- Categoría
- Editorial
- Libro
- Autor
- Usuario
- Bibliotecario
- Préstamo
- Devolución
- Multa

Además, se implementan las relaciones:

- Libro - Autor (N:M)
- Libro - Categoría (N:M)

## Funcionalidades implementadas

- Registro de libros físicos.
- Registro de autores y editoriales.
- Gestión de usuarios.
- Gestión de bibliotecarios.
- Registro de préstamos.
- Registro de devoluciones.
- Registro de multas.
- Consultas de negocio.
- Vistas para facilitar la consulta de información.

## Consultas implementadas

1. Usuarios con préstamos activos.
2. Libros más prestados.
3. Multas pendientes.
4. Disponibilidad de libros por categoría.
5. Historial de préstamos por usuario.
6. Turno con mayor cantidad de préstamos.

## Autor

Proyecto desarrollado como parte del curso de Base de Datos.