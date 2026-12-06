-- =====================================================================
--  D' La Finca San José Mini Mart
--  Script de estructura de la base de datos
--
-- =====================================================================

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS `minimart_dlafinca`;
CREATE DATABASE `minimart_dlafinca`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `minimart_dlafinca`;

-- =================
--  1. SEGURIDAD
-- =================

CREATE TABLE `usuario` (
  `usercod`      BIGINT(10)   NOT NULL AUTO_INCREMENT,
  `useremail`    VARCHAR(80)  DEFAULT NULL,
  `username`     VARCHAR(80)  DEFAULT NULL,
  `userpswd`     VARCHAR(128) DEFAULT NULL,
  `userfching`   DATETIME     DEFAULT NULL COMMENT 'Fecha de ingreso',
  `userpswdest`  CHAR(3)      DEFAULT NULL COMMENT 'Estado de la contraseña ACT/INA',
  `userpswdexp`  DATETIME     DEFAULT NULL COMMENT 'Expiración de la contraseña',
  `userest`      CHAR(3)      DEFAULT NULL COMMENT 'ACT, INA, BLQ, SUS',
  `useractcod`   VARCHAR(128) DEFAULT NULL COMMENT 'Código de activación',
  `userpswdchg`  VARCHAR(128) DEFAULT NULL,
  `usertipo`     CHAR(3)      DEFAULT NULL COMMENT 'PBL = Público, ADM = Administrador, AUD = Auditor',
  PRIMARY KEY (`usercod`),
  UNIQUE KEY `useremail_UNIQUE` (`useremail`),
  KEY `usertipo` (`usertipo`, `useremail`, `usercod`, `userest`)
) ENGINE = InnoDB;

CREATE TABLE `roles` (
  `rolescod` VARCHAR(128) NOT NULL,
  `rolesdsc` VARCHAR(45)  DEFAULT NULL,
  `rolesest` CHAR(3)      DEFAULT NULL,
  PRIMARY KEY (`rolescod`)
) ENGINE = InnoDB;

CREATE TABLE `roles_usuarios` (
  `usercod`     BIGINT(10)   NOT NULL,
  `rolescod`    VARCHAR(128) NOT NULL,
  `roleuserest` CHAR(3)      DEFAULT NULL,
  `roleuserfch` DATETIME     DEFAULT NULL,
  `roleuserexp` DATETIME     DEFAULT NULL,
  PRIMARY KEY (`usercod`, `rolescod`),
  KEY `rol_usuario_key_idx` (`rolescod`),
  CONSTRAINT `rol_usuario_key` FOREIGN KEY (`rolescod`) REFERENCES `roles` (`rolescod`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `usuario_rol_key` FOREIGN KEY (`usercod`) REFERENCES `usuario` (`usercod`)
    ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE TABLE `funciones` (
  `fncod` VARCHAR(255) NOT NULL COMMENT 'Controlador, menú o funcionalidad',
  `fndsc` VARCHAR(255) DEFAULT NULL,
  `fnest` CHAR(3)      DEFAULT NULL,
  `fntyp` CHAR(3)      DEFAULT NULL COMMENT 'CTR = Controlador, MNU = Menú, FNC = Funcionalidad',
  PRIMARY KEY (`fncod`)
) ENGINE = InnoDB;

CREATE TABLE `funciones_roles` (
  `rolescod` VARCHAR(128) NOT NULL,
  `fncod`    VARCHAR(255) NOT NULL,
  `fnrolest` CHAR(3)      DEFAULT NULL,
  `fnexp`    DATETIME     DEFAULT NULL,
  PRIMARY KEY (`rolescod`, `fncod`),
  KEY `rol_funcion_key_idx` (`fncod`),
  CONSTRAINT `funcion_rol_key` FOREIGN KEY (`rolescod`) REFERENCES `roles` (`rolescod`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `rol_funcion_key` FOREIGN KEY (`fncod`) REFERENCES `funciones` (`fncod`)
    ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE TABLE `bitacora` (
  `bitacoracod`    INT(11)      NOT NULL AUTO_INCREMENT,
  `bitacorafch`    DATETIME     DEFAULT NULL,
  `bitprograma`    VARCHAR(255) DEFAULT NULL,
  `bitdescripcion` VARCHAR(255) DEFAULT NULL,
  `bitobservacion` MEDIUMTEXT,
  `bitTipo`        CHAR(3)      DEFAULT NULL,
  `bitusuario`     BIGINT(18)   DEFAULT NULL,
  PRIMARY KEY (`bitacoracod`)
) ENGINE = InnoDB;

-- ==================
--  2. CATALOGO
-- ==================

-- "Grupo de Productos" del archivo de inventario
CREATE TABLE `categorias` (
  `categoriaId`     INT(11)      NOT NULL AUTO_INCREMENT,
  `categoriaNombre` VARCHAR(100) NOT NULL,
  `categoriaSlug`   VARCHAR(100) NOT NULL COMMENT 'Valor usado en la URL: index.php?page=Categoria&cat=abarrotes',
  `categoriaEst`    CHAR(3)      NOT NULL DEFAULT 'ACT',
  PRIMARY KEY (`categoriaId`),
  UNIQUE KEY `categoriaNombre_UNIQUE` (`categoriaNombre`),
  UNIQUE KEY `categoriaSlug_UNIQUE` (`categoriaSlug`)
) ENGINE = InnoDB;

CREATE TABLE `products` (
  `productId`          INT(11)       NOT NULL AUTO_INCREMENT,
  `productSku`         VARCHAR(30)   NOT NULL,
  `productBarcode`     VARCHAR(30)   DEFAULT NULL,
  `productName`        VARCHAR(255)  NOT NULL,
  `productDescription` TEXT          DEFAULT NULL,
  `categoriaId`        INT(11)       NOT NULL,
  `productCost`        DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `productPrice`       DECIMAL(10,2) NOT NULL,
  `productImgUrl`      VARCHAR(255)  DEFAULT NULL,
  `productStock`       INT(11)       NOT NULL DEFAULT 0,
  `productStatus`      CHAR(3)       NOT NULL DEFAULT 'ACT' COMMENT 'ACT = Activo, INA = Inactivo',
  `productCreated`     DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`productId`),
  UNIQUE KEY `productSku_UNIQUE` (`productSku`),
  UNIQUE KEY `productBarcode_UNIQUE` (`productBarcode`),
  KEY `products_categoria_idx` (`categoriaId`),
  KEY `products_status_idx` (`productStatus`),
  CONSTRAINT `products_categoria_key` FOREIGN KEY (`categoriaId`) REFERENCES `categorias` (`categoriaId`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `chk_products_precio` CHECK (`productPrice` >= 0 AND `productCost` >= 0),
  CONSTRAINT `chk_products_stock`  CHECK (`productStock` >= 0)
) ENGINE = InnoDB;

-- Precios de oferta por rango de fechas (página "Ofertas")
CREATE TABLE `ofertas` (
  `ofertaId`     INT(11)       NOT NULL AUTO_INCREMENT,
  `productId`    INT(11)       NOT NULL,
  `ofertaPrecio` DECIMAL(10,2) NOT NULL,
  `ofertaInicio` DATETIME      NOT NULL,
  `ofertaFin`    DATETIME      NOT NULL,
  `ofertaEst`    CHAR(3)       NOT NULL DEFAULT 'ACT',
  PRIMARY KEY (`ofertaId`),
  KEY `ofertas_producto_idx` (`productId`),
  KEY `ofertas_vigencia_idx` (`ofertaEst`, `ofertaInicio`, `ofertaFin`),
  CONSTRAINT `ofertas_producto_key` FOREIGN KEY (`productId`) REFERENCES `products` (`productId`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `chk_ofertas_precio` CHECK (`ofertaPrecio` >= 0),
  CONSTRAINT `chk_ofertas_fechas` CHECK (`ofertaFin` > `ofertaInicio`)
) ENGINE = InnoDB;

-- Vista: productos activos con oferta vigente hoy
CREATE VIEW `vw_ofertas_vigentes` AS
SELECT p.`productId`, p.`productSku`, p.`productName`, p.`productDescription`,
       p.`productImgUrl`, p.`productStock`, c.`categoriaNombre`, c.`categoriaSlug`,
       p.`productPrice`                 AS `precioNormal`,
       o.`ofertaPrecio`                 AS `precioOferta`,
       ROUND(100 - (o.`ofertaPrecio` * 100 / NULLIF(p.`productPrice`, 0)), 0) AS `porcentajeDescuento`,
       o.`ofertaInicio`, o.`ofertaFin`
FROM `ofertas` o
INNER JOIN `products`   p ON p.`productId`   = o.`productId`
INNER JOIN `categorias` c ON c.`categoriaId` = p.`categoriaId`
WHERE o.`ofertaEst` = 'ACT'
  AND p.`productStatus` = 'ACT'
  AND NOW() BETWEEN o.`ofertaInicio` AND o.`ofertaFin`;

-- =====================================================================
--  3. CARRITO
-- =====================================================================

CREATE TABLE `carretilla` (
  `usercod`   BIGINT(10)    NOT NULL,
  `productId` INT(11)       NOT NULL,
  `crrctd`    INT(5)        NOT NULL COMMENT 'Cantidad',
  `crrprc`    DECIMAL(12,2) NOT NULL COMMENT 'Precio unitario al agregar',
  `crrfching` DATETIME      NOT NULL COMMENT 'Fecha en que se agregó',
  PRIMARY KEY (`usercod`, `productId`),
  KEY `productId_idx` (`productId`),
  CONSTRAINT `carretilla_user_key` FOREIGN KEY (`usercod`) REFERENCES `usuario` (`usercod`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `carretilla_prd_key` FOREIGN KEY (`productId`) REFERENCES `products` (`productId`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `chk_carretilla_ctd` CHECK (`crrctd` > 0)
) ENGINE = InnoDB;

CREATE TABLE `carretillaanon` (
  `anoncod`   VARCHAR(128)  NOT NULL COMMENT 'Identificador de la sesión anónima',
  `productId` INT(11)       NOT NULL,
  `crrctd`    INT(5)        NOT NULL,
  `crrprc`    DECIMAL(12,2) NOT NULL,
  `crrfching` DATETIME      NOT NULL,
  PRIMARY KEY (`anoncod`, `productId`),
  KEY `productId_idx` (`productId`),
  CONSTRAINT `carretillaanon_prd_key` FOREIGN KEY (`productId`) REFERENCES `products` (`productId`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `chk_carretillaanon_ctd` CHECK (`crrctd` > 0)
) ENGINE = InnoDB;

-- =================
--  4. ÓRDENES Y TRANSACCIONES
-- ================

-- Encabezado de la compra. Se crea al iniciar el checkout (estado PEN)
-- y pasa a PAG cuando PayPal confirma el pago.
CREATE TABLE `ordenes` (
  `orderId`        BIGINT(18)    NOT NULL AUTO_INCREMENT,
  `usercod`        BIGINT(10)    NOT NULL,
  `orderFecha`     DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `orderSubtotal`  DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  `orderImpuesto`  DECIMAL(12,2) NOT NULL DEFAULT 0.00 COMMENT 'ISV',
  `orderTotal`     DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  `orderMoneda`    CHAR(3)       NOT NULL DEFAULT 'HNL',
  `orderEstado`    CHAR(3)       NOT NULL DEFAULT 'PEN' COMMENT 'PEN = Pendiente, PAG = Pagada, CAN = Cancelada, ERR = Error',
  `paypalOrderId`  VARCHAR(64)   DEFAULT NULL COMMENT 'Id de la orden devuelto por PayPal',
  PRIMARY KEY (`orderId`),
  UNIQUE KEY `paypalOrderId_UNIQUE` (`paypalOrderId`),
  KEY `ordenes_usuario_idx` (`usercod`, `orderFecha`),
  CONSTRAINT `ordenes_usuario_key` FOREIGN KEY (`usercod`) REFERENCES `usuario` (`usercod`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `chk_ordenes_total` CHECK (`orderTotal` >= 0)
) ENGINE = InnoDB;

-- Productos de cada orden. Se guarda el nombre y el precio del momento
-- de la compra para que el histórico no cambie si luego se edita el producto.
CREATE TABLE `ordenes_detalle` (
  `orderId`      BIGINT(18)    NOT NULL,
  `productId`    INT(11)       NOT NULL,
  `odNombre`     VARCHAR(255)  NOT NULL,
  `odCantidad`   INT(5)        NOT NULL,
  `odPrecio`     DECIMAL(12,2) NOT NULL COMMENT 'Precio unitario cobrado',
  `odSubtotal`   DECIMAL(12,2) AS (`odCantidad` * `odPrecio`) STORED,
  PRIMARY KEY (`orderId`, `productId`),
  KEY `ordenes_detalle_producto_idx` (`productId`),
  CONSTRAINT `ordenes_detalle_orden_key` FOREIGN KEY (`orderId`) REFERENCES `ordenes` (`orderId`)
    ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `ordenes_detalle_producto_key` FOREIGN KEY (`productId`) REFERENCES `products` (`productId`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `chk_ordenes_detalle_ctd` CHECK (`odCantidad` > 0)
) ENGINE = InnoDB;

-- Respuesta de la pasarela de pago (PayPal sandbox).
CREATE TABLE `transacciones` (
  `transaccionId`   BIGINT(18)    NOT NULL AUTO_INCREMENT,
  `orderId`         BIGINT(18)    NOT NULL,
  `usercod`         BIGINT(10)    NOT NULL,
  `txProveedor`     VARCHAR(20)   NOT NULL DEFAULT 'PAYPAL',
  `txPaypalOrderId` VARCHAR(64)   DEFAULT NULL,
  `txCaptureId`     VARCHAR(64)   DEFAULT NULL COMMENT 'purchase_units[0].payments.captures[0].id',
  `txEstado`        VARCHAR(20)   NOT NULL COMMENT 'COMPLETED, DECLINED, ERROR...',
  `txMonto`         DECIMAL(12,2) NOT NULL DEFAULT 0.00 COMMENT 'Monto cobrado por PayPal',
  `txMoneda`        CHAR(3)       NOT NULL DEFAULT 'USD' COMMENT 'PayPal no acepta HNL',
  `txPayerEmail`    VARCHAR(128)  DEFAULT NULL,
  `txPayerId`       VARCHAR(64)   DEFAULT NULL,
  `txRespuesta`     LONGTEXT      DEFAULT NULL COMMENT 'JSON completo devuelto por PayPal',
  `txFecha`         DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`transaccionId`),
  KEY `transacciones_orden_idx` (`orderId`),
  KEY `transacciones_usuario_idx` (`usercod`, `txFecha`),
  CONSTRAINT `transacciones_orden_key` FOREIGN KEY (`orderId`) REFERENCES `ordenes` (`orderId`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `transacciones_usuario_key` FOREIGN KEY (`usercod`) REFERENCES `usuario` (`usercod`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `chk_transacciones_json` CHECK (`txRespuesta` IS NULL OR JSON_VALID(`txRespuesta`))
) ENGINE = InnoDB;

-- Vista para el histórico de transacciones por usuario
CREATE VIEW `vw_historial_transacciones` AS
SELECT o.`orderId`, o.`usercod`, u.`useremail`, u.`username`,
       o.`orderFecha`, o.`orderSubtotal`, o.`orderImpuesto`, o.`orderTotal`,
       o.`orderMoneda`, o.`orderEstado`,
       t.`transaccionId`, t.`txPaypalOrderId`, t.`txCaptureId`, t.`txEstado`,
       t.`txMonto`, t.`txMoneda`, t.`txFecha`,
       (SELECT COALESCE(SUM(d.`odCantidad`), 0)
          FROM `ordenes_detalle` d WHERE d.`orderId` = o.`orderId`) AS `cantidadArticulos`
FROM `ordenes` o
INNER JOIN `usuario` u ON u.`usercod` = o.`usercod`
LEFT  JOIN `transacciones` t ON t.`orderId` = o.`orderId`;

-- =====================================================================
--  5. TABLA TEMPORAL PARA IMPORTAR EL ARCHIVO DE 50PRODUCTOS
-- =====================================================================

CREATE TABLE `productos_import` (
  `sku`           VARCHAR(50)  DEFAULT NULL,
  `codigo_barras` VARCHAR(50)  DEFAULT NULL,
  `nombre`        VARCHAR(255) DEFAULT NULL,
  `grupo`         VARCHAR(100) DEFAULT NULL,
  `costo`         VARCHAR(30)  DEFAULT NULL,
  `precio`        VARCHAR(30)  DEFAULT NULL,
  `cantidad`      VARCHAR(30)  DEFAULT NULL
) ENGINE = InnoDB;

-- =====================================
--  6. DATOS INICIALES DE SEGURIDAD
-- =====================================

INSERT INTO `roles` (`rolescod`, `rolesdsc`, `rolesest`) VALUES
  ('ADMIN',   'Administrador', 'ACT'),
  ('CLIENTE', 'Cliente',       'ACT');

-- 'Controllers\\Checkout\\Checkout' se guarda como Controllers\Checkout\Checkout,
-- que es exactamente lo que PrivateController compara (get_class).
INSERT INTO `funciones` (`fncod`, `fndsc`, `fnest`, `fntyp`) VALUES
  -- Cliente
  ('Controllers\\Checkout\\Checkout',         'Pagar carretilla',                 'ACT', 'CTR'),
  ('Controllers\\Checkout\\Accept',           'Pago aceptado',                    'ACT', 'CTR'),
  ('Controllers\\Checkout\\Error',            'Pago con error',                   'ACT', 'CTR'),
  ('Controllers\\Transacciones\\Historial',   'Mi historial de compras',          'ACT', 'CTR'),
  ('Controllers\\Transacciones\\Detalle',     'Detalle de una compra',            'ACT', 'CTR'),
  ('Menu_PaymentCheckout',                    'Menú Carretilla de Compra',        'ACT', 'MNU'),
  ('Menu_Historial',                          'Menú Mis Compras',                 'ACT', 'MNU'),
  -- Administrador
  ('Controllers\\Mnt\\Productos',             'Lista de productos',               'ACT', 'CTR'),
  ('Controllers\\Mnt\\Producto',              'Formulario de producto',           'ACT', 'CTR'),
  ('Controllers\\Mnt\\Categorias',            'Lista de categorías',              'ACT', 'CTR'),
  ('Controllers\\Mnt\\Categoria',             'Formulario de categoría',          'ACT', 'CTR'),
  ('Controllers\\Mnt\\Ofertas',               'Lista de ofertas',                 'ACT', 'CTR'),
  ('Controllers\\Mnt\\Oferta',                'Formulario de oferta',             'ACT', 'CTR'),
  ('Controllers\\Transacciones\\Todas',       'Transacciones de todos los usuarios', 'ACT', 'CTR'),
  ('Menu_Mnt_Productos',                      'Menú Productos',                   'ACT', 'MNU'),
  ('Menu_Mnt_Categorias',                     'Menú Categorías',                  'ACT', 'MNU'),
  ('Menu_Mnt_Ofertas',                        'Menú Ofertas',                     'ACT', 'MNU'),
  ('Menu_Transacciones_Todas',                'Menú Todas las Transacciones',     'ACT', 'MNU'),
  ('Mnt_Productos_New',                       'Crear productos',                  'ACT', 'FNC'),
  ('Mnt_Productos_Update',                    'Editar productos',                 'ACT', 'FNC'),
  ('Mnt_Productos_Delete',                    'Desactivar productos',             'ACT', 'FNC');

-- El cliente tiene acceso a las funciones de cliente
INSERT INTO `funciones_roles` (`rolescod`, `fncod`, `fnrolest`, `fnexp`)
SELECT 'CLIENTE', `fncod`, 'ACT', DATE_ADD(NOW(), INTERVAL 10 YEAR)
FROM `funciones`
WHERE `fncod` IN (
  'Controllers\\Checkout\\Checkout', 'Controllers\\Checkout\\Accept', 'Controllers\\Checkout\\Error',
  'Controllers\\Transacciones\\Historial', 'Controllers\\Transacciones\\Detalle',
  'Menu_PaymentCheckout', 'Menu_Historial'
);

-- El administrador tiene acceso a todo
INSERT INTO `funciones_roles` (`rolescod`, `fncod`, `fnrolest`, `fnexp`)
SELECT 'ADMIN', `fncod`, 'ACT', DATE_ADD(NOW(), INTERVAL 10 YEAR)
FROM `funciones`;

-- Todo usuario nuevo (registrado desde Sec_Register) recibe el rol CLIENTE
CREATE TRIGGER `tr_usuario_rol_cliente`
AFTER INSERT ON `usuario`
FOR EACH ROW
  INSERT INTO `roles_usuarios` (`usercod`, `rolescod`, `roleuserest`, `roleuserfch`, `roleuserexp`)
  VALUES (NEW.`usercod`, 'CLIENTE', 'ACT', NOW(), DATE_ADD(NOW(), INTERVAL 10 YEAR));













-- =====================================================================
--  Para convertir a un usuario en ADMINISTRADOR (después de registrarlo
--  desde la página Crear Cuenta), ejecutar cambiando el correo:
--
-- INSERT INTO roles_usuarios (usercod, rolescod, roleuserest, roleuserfch, roleuserexp)
-- SELECT usercod, 'ADMIN', 'ACT', NOW(), DATE_ADD(NOW(), INTERVAL 10 YEAR)
-- FROM usuario WHERE useremail = 'admin@gmail.com';
-- UPDATE usuario SET usertipo = 'ADM' WHERE useremail = 'admin@gmail.com';
-- =====================================================================