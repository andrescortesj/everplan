CREATE DATABASE IF NOT EXISTS everplan CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE everplan;

CREATE TABLE roles (
  id_rol INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(30) NOT NULL UNIQUE,
  descripcion VARCHAR(150) NOT NULL
);

CREATE TABLE usuarios (
  id_usuario INT AUTO_INCREMENT PRIMARY KEY,
  id_rol INT NOT NULL,
  nombres VARCHAR(80) NOT NULL,
  apellidos VARCHAR(80) NOT NULL,
  cedula VARCHAR(20) NOT NULL UNIQUE,
  fecha_nacimiento DATE NULL,
  correo VARCHAR(120) NOT NULL UNIQUE,
  telefono VARCHAR(20) NULL,
  password_hash VARCHAR(255) NOT NULL,
  activo TINYINT(1) NOT NULL DEFAULT 1,
  creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_usuarios_rol FOREIGN KEY (id_rol) REFERENCES roles(id_rol)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE categorias (
  id_categoria INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(60) NOT NULL,
  ambito ENUM('ACTIVO', 'TICKET') NOT NULL,
  descripcion VARCHAR(150) NULL,
  UNIQUE KEY uq_categoria_ambito (nombre, ambito)
);

CREATE TABLE activos (
  id_activo INT AUTO_INCREMENT PRIMARY KEY,
  codigo_inventario VARCHAR(30) NOT NULL UNIQUE,
  nombre VARCHAR(100) NOT NULL,
  id_categoria INT NOT NULL,
  marca VARCHAR(60) NOT NULL,
  modelo VARCHAR(60) NOT NULL,
  numero_serie VARCHAR(80) NOT NULL UNIQUE,
  ubicacion VARCHAR(100) NOT NULL,
  estado ENUM('DISPONIBLE', 'ASIGNADO', 'MANTENIMIENTO', 'BAJA') NOT NULL DEFAULT 'DISPONIBLE',
  id_usuario_asignado INT NULL,
  fecha_compra DATE NULL,
  creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_activos_categoria FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_activos_usuario FOREIGN KEY (id_usuario_asignado) REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE ON DELETE SET NULL
);

CREATE TABLE tickets (
  id_ticket INT AUTO_INCREMENT PRIMARY KEY,
  codigo VARCHAR(20) NOT NULL UNIQUE,
  titulo VARCHAR(120) NOT NULL,
  descripcion TEXT NOT NULL,
  prioridad ENUM('BAJA', 'MEDIA', 'ALTA', 'CRITICA') NOT NULL DEFAULT 'MEDIA',
  estado ENUM('NUEVO', 'EN_PROCESO', 'RESUELTO', 'CERRADO') NOT NULL DEFAULT 'NUEVO',
  id_categoria INT NOT NULL,
  id_solicitante INT NOT NULL,
  id_tecnico INT NULL,
  id_activo INT NULL,
  creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  actualizado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  cerrado_en TIMESTAMP NULL,
  CONSTRAINT fk_tickets_categoria FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_tickets_solicitante FOREIGN KEY (id_solicitante) REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_tickets_tecnico FOREIGN KEY (id_tecnico) REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE ON DELETE SET NULL,
  CONSTRAINT fk_tickets_activo FOREIGN KEY (id_activo) REFERENCES activos(id_activo)
    ON UPDATE CASCADE ON DELETE SET NULL
);

CREATE TABLE ticket_seguimientos (
  id_seguimiento INT AUTO_INCREMENT PRIMARY KEY,
  id_ticket INT NOT NULL,
  id_autor INT NOT NULL,
  comentario TEXT NOT NULL,
  es_solucion TINYINT(1) NOT NULL DEFAULT 0,
  creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_seg_ticket FOREIGN KEY (id_ticket) REFERENCES tickets(id_ticket)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_seg_autor FOREIGN KEY (id_autor) REFERENCES usuarios(id_usuario)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Datos semilla base (el usuario ADMIN inicial se crea con script seed.js usando bcryptjs)
INSERT INTO roles (nombre, descripcion) VALUES
('ADMIN', 'Administrador total del sistema'),
('TECNICO', 'Soporte técnico e inventario TI'),
('USUARIO', 'Usuario solicitante de soporte');

INSERT INTO categorias (nombre, ambito, descripcion) VALUES
('Cómputo', 'ACTIVO', 'Portátiles, equipos de escritorio y servidores'),
('Periféricos y Red', 'ACTIVO', 'Impresoras, monitores, routers y switches'),
('Incidente Hardware/Software', 'TICKET', 'Fallas operativas de equipos o aplicaciones'),
('Solicitud de Servicio', 'TICKET', 'Accesos, instalaciones o asignaciones');