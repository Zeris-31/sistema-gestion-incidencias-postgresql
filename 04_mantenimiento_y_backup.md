# Mantenimiento, transacciones y respaldos (PostgreSQL)

## Verificar índices
```sql
SELECT schemaname, tablename, indexname
FROM pg_indexes
WHERE schemaname = 'helpdesk'
ORDER BY tablename, indexname;
```

## Revisar tamaño de la base
```sql
SELECT pg_size_pretty(pg_database_size('sistema_mesa_ayuda'));
```

## Respaldo lógico con pg_dump
Ejecutar desde una terminal del sistema operativo, no desde el editor SQL:
```bash
pg_dump -U postgres -d sistema_mesa_ayuda -F c -f sistema_mesa_ayuda.backup
```

## Restauración en una base nueva
Primero crear la base destino:
```sql
CREATE DATABASE sistema_mesa_ayuda_restaurada;
```
Luego, desde terminal:
```bash
pg_restore -U postgres -d sistema_mesa_ayuda_restaurada sistema_mesa_ayuda.backup
```

## Buenas prácticas
- Probar restauraciones en una base separada.
- No almacenar contraseñas reales en scripts.
- Ejecutar respaldos periódicos y comprobar que los archivos se puedan restaurar.
- En ambientes reales, definir retención, permisos, cifrado y monitoreo.
