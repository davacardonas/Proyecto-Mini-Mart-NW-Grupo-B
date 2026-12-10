-- =====================================================================
--  D' La Finca San José Mini Mart
--  Usuarios de demostración para revisar el proyecto
--
--    Administrador:  admin@minimart.hn    /  Admin2026!
--    Cliente:        cliente@minimart.hn  /  Cliente2026!
--
-- =====================================================================

USE `minimart_dlafinca`;
SET NAMES utf8mb4;

-- El trigger tr_usuario_rol_cliente les asigna el rol CLIENTE automáticamente
INSERT INTO `usuario`
  (`useremail`, `username`, `userpswd`, `userfching`, `userpswdest`, `userpswdexp`,
   `userest`, `useractcod`, `userpswdchg`, `usertipo`)
VALUES
  ('admin@minimart.hn', 'Administrador Mini Mart',
   '$2y$10$1pPpKUmucYezjBoEbTBzVe6m0pPfvNktzxjjjrGCDnhh/L6LtID16',
   NOW(), 'ACT', '2030-12-31', 'ACT', SHA2('admin@minimart.hn', 256), NOW(), 'ADM'),
  ('cliente@minimart.hn', 'Cliente de Prueba',
   '$2y$10$XD9cLa4Qc6VY4cwv0kJL5uZfOPlA4YI4J2/bBu4Dyu2B8K.ygjq2i',
   NOW(), 'ACT', '2030-12-31', 'ACT', SHA2('cliente@minimart.hn', 256), NOW(), 'PBL');

-- Rol ADMIN para el administrador (además de CLIENTE)
INSERT INTO `roles_usuarios` (`usercod`, `rolescod`, `roleuserest`, `roleuserfch`, `roleuserexp`)
SELECT `usercod`, 'ADMIN', 'ACT', NOW(), '2030-12-31'
FROM `usuario`
WHERE `useremail` = 'admin@minimart.hn';


