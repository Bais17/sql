
-- =========================================
-- ARCHIVO: init.sql
-- BASE DE DATOS: usermanager_db
-- MOTOR: PostgreSQL
-- =========================================

-- Crear tabla de usuarios
CREATE TABLE IF NOT EXISTS usuarios (
    id_usuario SERIAL PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    correo VARCHAR(150) UNIQUE NOT NULL,
    edad INTEGER,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insertar registros
INSERT INTO usuarios
    (nombres, apellidos, correo, edad)
VALUES
    ('Juan', 'Perez', 'juan@gmail.com', 25),
    ('Maria', 'Lopez', 'maria@gmail.com', 23),
    ('Carlos', 'Ramirez', 'carlos@gmail.com', 28),
    ('Ana', 'Torres', 'ana@gmail.com', 21),
    ('Luis', 'Garcia', 'luis@gmail.com', 30);

-- Crear tabla de roles
CREATE TABLE IF NOT EXISTS roles (
    id_rol SERIAL PRIMARY KEY,
    nombre_rol VARCHAR(50) UNIQUE NOT NULL
);

-- Insertar roles
INSERT INTO roles (nombre_rol)
VALUES
    ('Administrador'),
    ('Usuario'),
    ('Supervisor')
ON CONFLICT (nombre_rol) DO NOTHING;

-- Consultar usuarios
SELECT * FROM usuarios;

-- Consultar roles
SELECT * FROM roles;

