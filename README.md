# Proyecto 1 — Sistema de Gestión de Incidencias con PostgreSQL

## Objetivo
Construir una base de datos relacional para registrar usuarios, técnicos, categorías y tickets de una mesa de ayuda.

## Requisitos
- PostgreSQL 14 o superior (recomendado).
- pgAdmin 4 o `psql`.

## Orden de ejecución
1. Ejecutar `00_crear_base_datos.sql` conectado a la base `postgres`.
2. Conectarse a `sistema_mesa_ayuda`.
3. Ejecutar `01_esquema_y_tablas.sql`.
4. Ejecutar `02_datos_de_prueba.sql`.
5. Ejecutar `03_consultas_y_reportes.sql`.
6. Leer `04_mantenimiento_y_backup.md` y practicar los comandos de respaldo desde terminal.

## Modelo de datos
- `usuarios`: personas que reportan incidencias.
- `tecnicos`: personal que atiende incidencias.
- `categorias`: clasificación de tickets.
- `tickets`: registro central que referencia a las otras tres tablas.

## Qué debes comprender
- PRIMARY KEY: identifica cada fila.
- FOREIGN KEY: conecta tablas y mantiene integridad referencial.
- NOT NULL y UNIQUE: evitan datos ausentes o duplicados en campos clave.
- CHECK: limita valores permitidos.
- JOIN: combina información relacionada.
- GROUP BY: agrupa filas para calcular indicadores.
- INDEX: puede acelerar búsquedas, pero también tiene costo de almacenamiento y mantenimiento.
- VIEW: guarda una consulta con nombre para reutilizarla.

## Evidencias para GitHub
Incluye capturas de:
1. Tablas creadas en pgAdmin.
2. Datos insertados.
3. Consulta JOIN mostrando ticket, usuario, técnico y categoría.
4. Reporte de tickets por categoría.
5. Vista `vw_resumen_tickets`.
6. Respaldo creado y restauración de prueba.

Los datos son ficticios. No utilizar información de clientes o empleadores reales.
