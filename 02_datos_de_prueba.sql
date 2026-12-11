SET search_path TO helpdesk, public;

INSERT INTO categorias (nombre, descripcion) VALUES
('Hardware', 'Equipos, periféricos y componentes'),
('Software', 'Aplicaciones y sistemas operativos'),
('Redes', 'Conectividad, Wi-Fi, VPN y direccionamiento'),
('Accesos', 'Cuentas, contraseñas y permisos'),
('Correo', 'Outlook y servicios de correo');

INSERT INTO usuarios (nombres, apellidos, correo, area) VALUES
('Ana', 'Torres', 'ana.torres@empresa.demo', 'Finanzas'),
('Luis', 'Ramirez', 'luis.ramirez@empresa.demo', 'Operaciones'),
('Carla', 'Mendoza', 'carla.mendoza@empresa.demo', 'Recursos Humanos'),
('Pedro', 'Vargas', 'pedro.vargas@empresa.demo', 'Ventas'),
('Maria', 'Quispe', 'maria.quispe@empresa.demo', 'Logistica'),
('Jose', 'Salas', 'jose.salas@empresa.demo', 'Finanzas');

INSERT INTO tecnicos (nombres, apellidos, correo, nivel) VALUES
('Diego', 'Rojas', 'diego.rojas@empresa.demo', 'N1'),
('Sofia', 'Castillo', 'sofia.castillo@empresa.demo', 'N2'),
('Miguel', 'Paredes', 'miguel.paredes@empresa.demo', 'N3');

-- Se insertan tickets abiertos/en curso y tickets resueltos/cerrados.
INSERT INTO tickets
(titulo, descripcion, prioridad, estado, fecha_creacion, fecha_cierre,
 id_usuario, id_tecnico, id_categoria)
VALUES
('No enciende laptop', 'El equipo no inicia luego de presionar el boton.', 'Alta', 'Abierto',
 CURRENT_TIMESTAMP - INTERVAL '2 days', NULL, 1, 1, 1),
('Error al abrir ERP', 'La aplicacion muestra un mensaje de error al iniciar.', 'Media', 'En curso',
 CURRENT_TIMESTAMP - INTERVAL '1 day', NULL, 2, 2, 2),
('Sin acceso a Wi-Fi', 'No obtiene direccion IP en la red corporativa.', 'Alta', 'Resuelto',
 CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '4 days', 3, 2, 3),
('Restablecer contraseña', 'El usuario bloqueo su cuenta por intentos fallidos.', 'Baja', 'Cerrado',
 CURRENT_TIMESTAMP - INTERVAL '7 days', CURRENT_TIMESTAMP - INTERVAL '6 days', 4, 1, 4),
('Outlook no sincroniza', 'La bandeja de entrada no actualiza mensajes.', 'Media', 'Abierto',
 CURRENT_TIMESTAMP - INTERVAL '3 hours', NULL, 5, NULL, 5),
('Monitor sin imagen', 'El monitor no muestra señal.', 'Critica', 'En curso',
 CURRENT_TIMESTAMP - INTERVAL '6 hours', NULL, 6, 3, 1),
('VPN desconectada', 'No logra establecer conexion remota.', 'Alta', 'Resuelto',
 CURRENT_TIMESTAMP - INTERVAL '3 days', CURRENT_TIMESTAMP - INTERVAL '2 days', 2, 2, 3),
('Instalacion de software', 'Solicita instalacion de una herramienta autorizada.', 'Baja', 'Cerrado',
 CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP - INTERVAL '9 days', 1, 1, 2),
('Permisos de carpeta', 'No puede acceder a carpeta compartida.', 'Media', 'Abierto',
 CURRENT_TIMESTAMP - INTERVAL '4 hours', NULL, 3, NULL, 4),
('Teclado defectuoso', 'Varias teclas no responden.', 'Baja', 'Resuelto',
 CURRENT_TIMESTAMP - INTERVAL '8 days', CURRENT_TIMESTAMP - INTERVAL '7 days', 4, 1, 1);
