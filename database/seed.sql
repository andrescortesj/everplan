SET NAMES utf8mb4;
USE everplan;

INSERT IGNORE INTO roles (nombre, descripcion) VALUES
  ('ADMIN', 'Administrador total del sistema'),
  ('TECNICO', 'Soporte técnico e inventario TI'),
  ('USUARIO', 'Solicitante de soporte');

INSERT IGNORE INTO categorias (nombre, ambito, descripcion) VALUES
  ('Cómputo', 'ACTIVO', 'Equipos de escritorio, portátiles y servidores'),
  ('Periféricos y Red', 'ACTIVO', 'Monitores, impresoras, routers, switches y accesorios'),
  ('Incidente Hardware/Software', 'TICKET', 'Fallas en equipos, programas o conectividad'),
  ('Solicitud de Servicio', 'TICKET', 'Requerimientos de soporte, instalaciones o accesos');