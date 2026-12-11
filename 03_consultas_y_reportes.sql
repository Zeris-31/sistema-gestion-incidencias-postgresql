SET search_path TO helpdesk, public;

-- 1. Ver todos los tickets.
SELECT * FROM tickets ORDER BY fecha_creacion DESC;

-- 2. Filtrar tickets abiertos.
SELECT id_ticket, titulo, prioridad, fecha_creacion
FROM tickets
WHERE estado = 'Abierto'
ORDER BY fecha_creacion DESC;

-- 3. Tickets de prioridad alta o crítica.
SELECT id_ticket, titulo, prioridad, estado
FROM tickets
WHERE prioridad IN ('Alta', 'Critica')
ORDER BY prioridad, fecha_creacion DESC;

-- 4. JOIN: ticket con usuario, técnico y categoría.
SELECT
    t.id_ticket,
    t.titulo,
    u.nombres || ' ' || u.apellidos AS usuario,
    COALESCE(te.nombres || ' ' || te.apellidos, 'Sin asignar') AS tecnico,
    c.nombre AS categoria,
    t.prioridad,
    t.estado
FROM tickets t
JOIN usuarios u ON u.id_usuario = t.id_usuario
LEFT JOIN tecnicos te ON te.id_tecnico = t.id_tecnico
JOIN categorias c ON c.id_categoria = t.id_categoria
ORDER BY t.id_ticket;

-- 5. Cantidad de tickets por categoría.
SELECT c.nombre AS categoria, COUNT(*) AS total_tickets
FROM tickets t
JOIN categorias c ON c.id_categoria = t.id_categoria
GROUP BY c.nombre
ORDER BY total_tickets DESC;

-- 6. Cantidad de tickets por estado.
SELECT estado, COUNT(*) AS total
FROM tickets
GROUP BY estado
ORDER BY total DESC;

-- 7. Tickets por técnico, incluyendo técnicos sin tickets.
SELECT
    te.nombres || ' ' || te.apellidos AS tecnico,
    COUNT(t.id_ticket) AS tickets_asignados
FROM tecnicos te
LEFT JOIN tickets t ON t.id_tecnico = te.id_tecnico
GROUP BY te.id_tecnico, te.nombres, te.apellidos
ORDER BY tickets_asignados DESC;

-- 8. Usuarios que tienen más de un ticket.
SELECT u.id_usuario, u.nombres, u.apellidos, COUNT(t.id_ticket) AS total
FROM usuarios u
JOIN tickets t ON t.id_usuario = u.id_usuario
GROUP BY u.id_usuario, u.nombres, u.apellidos
HAVING COUNT(t.id_ticket) > 1
ORDER BY total DESC;

-- 9. Vista para consulta recurrente de tickets.
CREATE OR REPLACE VIEW vw_resumen_tickets AS
SELECT
    t.id_ticket,
    t.titulo,
    u.nombres || ' ' || u.apellidos AS usuario,
    c.nombre AS categoria,
    t.prioridad,
    t.estado,
    t.fecha_creacion,
    t.fecha_cierre
FROM tickets t
JOIN usuarios u ON u.id_usuario = t.id_usuario
JOIN categorias c ON c.id_categoria = t.id_categoria;

SELECT * FROM vw_resumen_tickets;

-- 10. Actualizar un ticket dentro de una transacción.
BEGIN;
UPDATE tickets
SET estado = 'En curso', id_tecnico = 2
WHERE id_ticket = 1;
-- Revisar el resultado antes de confirmar:
SELECT * FROM tickets WHERE id_ticket = 1;
COMMIT;
-- Para deshacer antes de confirmar, usar ROLLBACK en lugar de COMMIT.
