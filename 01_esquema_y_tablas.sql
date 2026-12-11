-- Proyecto 1: Sistema de Gestión de Incidencias
-- Motor: PostgreSQL
-- Ejecutar conectado a sistema_mesa_ayuda.

CREATE SCHEMA IF NOT EXISTS helpdesk;
SET search_path TO helpdesk, public;

CREATE TABLE categorias (
    id_categoria  INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre        VARCHAR(80) NOT NULL UNIQUE,
    descripcion   VARCHAR(250),
    activa        BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE usuarios (
    id_usuario    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombres       VARCHAR(100) NOT NULL,
    apellidos     VARCHAR(100) NOT NULL,
    correo        VARCHAR(150) NOT NULL UNIQUE,
    area          VARCHAR(80),
    fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    activo        BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE tecnicos (
    id_tecnico    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombres       VARCHAR(100) NOT NULL,
    apellidos     VARCHAR(100) NOT NULL,
    correo        VARCHAR(150) NOT NULL UNIQUE,
    nivel         VARCHAR(2) NOT NULL CHECK (nivel IN ('N1', 'N2', 'N3')),
    activo        BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE tickets (
    id_ticket       INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titulo          VARCHAR(150) NOT NULL,
    descripcion     TEXT NOT NULL,
    prioridad       VARCHAR(10) NOT NULL
                    CHECK (prioridad IN ('Baja', 'Media', 'Alta', 'Critica')),
    estado          VARCHAR(15) NOT NULL DEFAULT 'Abierto'
                    CHECK (estado IN ('Abierto', 'En curso', 'Resuelto', 'Cerrado')),
    fecha_creacion  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fecha_cierre    TIMESTAMP,
    id_usuario      INTEGER NOT NULL REFERENCES usuarios(id_usuario),
    id_tecnico      INTEGER REFERENCES tecnicos(id_tecnico),
    id_categoria    INTEGER NOT NULL REFERENCES categorias(id_categoria),
    CHECK (fecha_cierre IS NULL OR fecha_cierre >= fecha_creacion),
    CHECK (
        (estado IN ('Resuelto', 'Cerrado') AND fecha_cierre IS NOT NULL)
        OR (estado IN ('Abierto', 'En curso') AND fecha_cierre IS NULL)
    )
);

-- Índices para búsquedas y filtros frecuentes.
CREATE INDEX idx_tickets_estado ON tickets(estado);
CREATE INDEX idx_tickets_prioridad ON tickets(prioridad);
CREATE INDEX idx_tickets_fecha_creacion ON tickets(fecha_creacion);
CREATE INDEX idx_tickets_usuario ON tickets(id_usuario);
CREATE INDEX idx_tickets_tecnico ON tickets(id_tecnico);
CREATE INDEX idx_tickets_categoria ON tickets(id_categoria);
