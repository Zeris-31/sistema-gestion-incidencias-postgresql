# Sistema de Gestión de Incidencias con PostgreSQL

## Descripción del proyecto

Este proyecto consiste en el diseño e implementación de una base de datos relacional para gestionar incidencias de una mesa de ayuda (Help Desk), utilizando PostgreSQL y SQL.

El sistema permite organizar información de usuarios, técnicos, categorías y tickets, facilitando el seguimiento de incidencias y la generación de reportes.

## Tecnologías utilizadas

- PostgreSQL 19
- pgAdmin 4
- SQL

## Desarrollo del proyecto

Durante el desarrollo se trabajó en:

- Creación de una base de datos y organización mediante esquemas.
- Diseño de tablas y definición de claves primarias y foráneas.
- Establecimiento de relaciones entre usuarios, técnicos, categorías y tickets.
- Inserción de datos ficticios para realizar pruebas.
- Elaboración de consultas SQL utilizando SELECT, WHERE, JOIN, GROUP BY y ORDER BY.
- Generación de reportes para analizar incidencias por categoría, prioridad y estado.
- Creación de vistas e índices.
- Prácticas de mantenimiento, respaldo y restauración de bases de datos.

## Estructura del proyecto

| Archivo | Descripción |
|---|---|
| `00_crear_base_datos.sql` | Creación de la base de datos. |
| `01_esquema_y_tablas.sql` | Creación de tablas y relaciones. |
| `02_datos_de_prueba.sql` | Inserción de datos ficticios. |
| `03_consultas_y_reportes.sql` | Consultas SQL y reportes. |
| `04_mantenimiento_y_backup.md` | Procedimientos de mantenimiento y respaldo. |

## Objetivo de aprendizaje

Fortalecer conocimientos prácticos en SQL, modelado relacional y administración básica de bases de datos PostgreSQL, como parte de mi preparación para desarrollarme profesionalmente en el área de bases de datos.

## Consideraciones

Todos los datos utilizados son ficticios y fueron creados exclusivamente con fines educativos. No se utiliza información de clientes ni de empleadores reales.
