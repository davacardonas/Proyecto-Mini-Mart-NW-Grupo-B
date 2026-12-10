-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 10-12-2026 a las 03:53:58
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET FOREIGN_KEY_CHECKS=0;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `minimart_dlafinca`
--
CREATE DATABASE IF NOT EXISTS `minimart_dlafinca` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `minimart_dlafinca`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `bitacora`
--

DROP TABLE IF EXISTS `bitacora`;
CREATE TABLE `bitacora` (
  `bitacoracod` int(11) NOT NULL,
  `bitacorafch` datetime DEFAULT NULL,
  `bitprograma` varchar(255) DEFAULT NULL,
  `bitdescripcion` varchar(255) DEFAULT NULL,
  `bitobservacion` mediumtext DEFAULT NULL,
  `bitTipo` char(3) DEFAULT NULL,
  `bitusuario` bigint(18) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carretilla`
--

DROP TABLE IF EXISTS `carretilla`;
CREATE TABLE `carretilla` (
  `usercod` bigint(10) NOT NULL,
  `productId` int(11) NOT NULL,
  `crrctd` int(5) NOT NULL COMMENT 'Cantidad',
  `crrprc` decimal(12,2) NOT NULL COMMENT 'Precio unitario al agregar',
  `crrfching` datetime NOT NULL COMMENT 'Fecha en que se agregó'
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carretillaanon`
--

DROP TABLE IF EXISTS `carretillaanon`;
CREATE TABLE `carretillaanon` (
  `anoncod` varchar(128) NOT NULL COMMENT 'Identificador de la sesión anónima',
  `productId` int(11) NOT NULL,
  `crrctd` int(5) NOT NULL,
  `crrprc` decimal(12,2) NOT NULL,
  `crrfching` datetime NOT NULL
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

DROP TABLE IF EXISTS `categorias`;
CREATE TABLE `categorias` (
  `categoriaId` int(11) NOT NULL,
  `categoriaNombre` varchar(100) NOT NULL,
  `categoriaSlug` varchar(100) NOT NULL COMMENT 'Valor usado en la URL: index.php?page=Categoria&cat=abarrotes',
  `categoriaEst` char(3) NOT NULL DEFAULT 'ACT'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`categoriaId`, `categoriaNombre`, `categoriaSlug`, `categoriaEst`) VALUES
(1, 'Abarrotes', 'abarrotes', 'ACT'),
(2, 'Licores', 'licores', 'ACT'),
(3, 'Cerdo', 'cerdo', 'ACT');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `funciones`
--

DROP TABLE IF EXISTS `funciones`;
CREATE TABLE `funciones` (
  `fncod` varchar(255) NOT NULL COMMENT 'Controlador, menú o funcionalidad',
  `fndsc` varchar(255) DEFAULT NULL,
  `fnest` char(3) DEFAULT NULL,
  `fntyp` char(3) DEFAULT NULL COMMENT 'CTR = Controlador, MNU = Menú, FNC = Funcionalidad'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `funciones`
--

INSERT INTO `funciones` (`fncod`, `fndsc`, `fnest`, `fntyp`) VALUES
('Controllers\\Checkout\\Accept', 'Pago aceptado', 'ACT', 'CTR'),
('Controllers\\Checkout\\Checkout', 'Pagar carretilla', 'ACT', 'CTR'),
('Controllers\\Checkout\\Error', 'Pago con error', 'ACT', 'CTR'),
('Controllers\\Mnt\\Categoria', 'Formulario de categoría', 'ACT', 'CTR'),
('Controllers\\Mnt\\Categorias', 'Lista de categorías', 'ACT', 'CTR'),
('Controllers\\Mnt\\Oferta', 'Formulario de oferta', 'ACT', 'CTR'),
('Controllers\\Mnt\\Ofertas', 'Lista de ofertas', 'ACT', 'CTR'),
('Controllers\\Mnt\\Producto', 'Formulario de producto', 'ACT', 'CTR'),
('Controllers\\Mnt\\Productos', 'Lista de productos', 'ACT', 'CTR'),
('Controllers\\Transacciones\\Detalle', 'Detalle de una compra', 'ACT', 'CTR'),
('Controllers\\Transacciones\\Historial', 'Mi historial de compras', 'ACT', 'CTR'),
('Controllers\\Transacciones\\Todas', 'Transacciones de todos los usuarios', 'ACT', 'CTR'),
('Menu_Historial', 'Menú Mis Compras', 'ACT', 'MNU'),
('Menu_Mnt_Categorias', 'Menú Categorías', 'ACT', 'MNU'),
('Menu_Mnt_Ofertas', 'Menú Ofertas', 'ACT', 'MNU'),
('Menu_Mnt_Productos', 'Menú Productos', 'ACT', 'MNU'),
('Menu_PaymentCheckout', 'Menú Carretilla de Compra', 'ACT', 'MNU'),
('Menu_Transacciones_Todas', 'Menú Todas las Transacciones', 'ACT', 'MNU'),
('Mnt_Productos_Delete', 'Desactivar productos', 'ACT', 'FNC'),
('Mnt_Productos_New', 'Crear productos', 'ACT', 'FNC'),
('Mnt_Productos_Update', 'Editar productos', 'ACT', 'FNC');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `funciones_roles`
--

DROP TABLE IF EXISTS `funciones_roles`;
CREATE TABLE `funciones_roles` (
  `rolescod` varchar(128) NOT NULL,
  `fncod` varchar(255) NOT NULL,
  `fnrolest` char(3) DEFAULT NULL,
  `fnexp` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `funciones_roles`
--

INSERT INTO `funciones_roles` (`rolescod`, `fncod`, `fnrolest`, `fnexp`) VALUES
('ADMIN', 'Controllers\\Checkout\\Accept', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Controllers\\Checkout\\Checkout', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Controllers\\Checkout\\Error', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Controllers\\Mnt\\Categoria', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Controllers\\Mnt\\Categorias', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Controllers\\Mnt\\Oferta', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Controllers\\Mnt\\Ofertas', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Controllers\\Mnt\\Producto', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Controllers\\Mnt\\Productos', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Controllers\\Transacciones\\Detalle', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Controllers\\Transacciones\\Historial', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Controllers\\Transacciones\\Todas', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Menu_Historial', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Menu_Mnt_Categorias', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Menu_Mnt_Ofertas', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Menu_Mnt_Productos', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Menu_PaymentCheckout', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Menu_Transacciones_Todas', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Mnt_Productos_Delete', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Mnt_Productos_New', 'ACT', '2036-12-09 20:50:42'),
('ADMIN', 'Mnt_Productos_Update', 'ACT', '2036-12-09 20:50:42'),
('CLIENTE', 'Controllers\\Checkout\\Accept', 'ACT', '2036-12-09 20:50:42'),
('CLIENTE', 'Controllers\\Checkout\\Checkout', 'ACT', '2036-12-09 20:50:42'),
('CLIENTE', 'Controllers\\Checkout\\Error', 'ACT', '2036-12-09 20:50:42'),
('CLIENTE', 'Controllers\\Transacciones\\Detalle', 'ACT', '2036-12-09 20:50:42'),
('CLIENTE', 'Controllers\\Transacciones\\Historial', 'ACT', '2036-12-09 20:50:42'),
('CLIENTE', 'Menu_Historial', 'ACT', '2036-12-09 20:50:42'),
('CLIENTE', 'Menu_PaymentCheckout', 'ACT', '2036-12-09 20:50:42');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ofertas`
--

DROP TABLE IF EXISTS `ofertas`;
CREATE TABLE `ofertas` (
  `ofertaId` int(11) NOT NULL,
  `productId` int(11) NOT NULL,
  `ofertaPrecio` decimal(10,2) NOT NULL,
  `ofertaInicio` datetime NOT NULL,
  `ofertaFin` datetime NOT NULL,
  `ofertaEst` char(3) NOT NULL DEFAULT 'ACT'
) ;

--
-- Volcado de datos para la tabla `ofertas`
--

INSERT INTO `ofertas` (`ofertaId`, `productId`, `ofertaPrecio`, `ofertaInicio`, `ofertaFin`, `ofertaEst`) VALUES
(1, 35, 25.00, '2026-12-09 19:34:00', '2026-12-16 19:34:00', 'ACT'),
(2, 34, 29.00, '2026-12-09 19:36:00', '2026-12-30 19:36:00', 'ACT'),
(3, 39, 30.00, '2026-12-09 19:36:00', '2026-12-31 19:36:00', 'ACT'),
(4, 1, 20.00, '2026-12-09 19:37:00', '2026-12-25 19:37:00', 'ACT');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ordenes`
--

DROP TABLE IF EXISTS `ordenes`;
CREATE TABLE `ordenes` (
  `orderId` bigint(18) NOT NULL,
  `usercod` bigint(10) NOT NULL,
  `orderFecha` datetime NOT NULL DEFAULT current_timestamp(),
  `orderSubtotal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `orderImpuesto` decimal(12,2) NOT NULL DEFAULT 0.00 COMMENT 'ISV',
  `orderTotal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `orderMoneda` char(3) NOT NULL DEFAULT 'HNL',
  `orderEstado` char(3) NOT NULL DEFAULT 'PEN' COMMENT 'PEN = Pendiente, PAG = Pagada, CAN = Cancelada, ERR = Error',
  `paypalOrderId` varchar(64) DEFAULT NULL COMMENT 'Id de la orden devuelto por PayPal'
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ordenes_detalle`
--

DROP TABLE IF EXISTS `ordenes_detalle`;
CREATE TABLE `ordenes_detalle` (
  `orderId` bigint(18) NOT NULL,
  `productId` int(11) NOT NULL,
  `odNombre` varchar(255) NOT NULL,
  `odCantidad` int(5) NOT NULL,
  `odPrecio` decimal(12,2) NOT NULL COMMENT 'Precio unitario cobrado',
  `odSubtotal` decimal(12,2) GENERATED ALWAYS AS (`odCantidad` * `odPrecio`) STORED
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos_import`
--

DROP TABLE IF EXISTS `productos_import`;
CREATE TABLE `productos_import` (
  `sku` varchar(50) DEFAULT NULL,
  `codigo_barras` varchar(50) DEFAULT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  `grupo` varchar(100) DEFAULT NULL,
  `costo` varchar(30) DEFAULT NULL,
  `precio` varchar(30) DEFAULT NULL,
  `cantidad` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `productId` int(11) NOT NULL,
  `productSku` varchar(30) NOT NULL,
  `productBarcode` varchar(30) DEFAULT NULL,
  `productName` varchar(255) NOT NULL,
  `productDescription` text DEFAULT NULL,
  `categoriaId` int(11) NOT NULL,
  `productCost` decimal(10,2) NOT NULL DEFAULT 0.00,
  `productPrice` decimal(10,2) NOT NULL,
  `productImgUrl` varchar(255) DEFAULT NULL,
  `productStock` int(11) NOT NULL DEFAULT 0,
  `productStatus` char(3) NOT NULL DEFAULT 'ACT' COMMENT 'ACT = Activo, INA = Inactivo',
  `productCreated` datetime NOT NULL DEFAULT current_timestamp()
) ;

--
-- Volcado de datos para la tabla `products`
--

INSERT INTO `products` (`productId`, `productSku`, `productBarcode`, `productName`, `productDescription`, `categoriaId`, `productCost`, `productPrice`, `productImgUrl`, `productStock`, `productStatus`, `productCreated`) VALUES
(1, '432', '7401005904011', 'Pepsi Lata Grande 355ml', NULL, 1, 16.66, 21.00, 'public/imgs/productos/432.jpg', 25, 'ACT', '2026-11-30 19:38:29'),
(2, '445', '7421601103373', 'Pepsi 1.25L', NULL, 1, 26.67, 35.00, 'public/imgs/productos/445.jpg', 13, 'ACT', '2026-11-30 19:38:29'),
(3, '555', '7401005956010', 'Pepsi Lata Pequeña mini 237ml', NULL, 1, 16.67, 20.00, 'public/imgs/productos/555.jpg', 8, 'ACT', '2026-11-30 19:38:29'),
(4, '647', '7421601100013', 'Pepsi 2 litros(2000ml)', NULL, 1, 45.25, 57.00, 'public/imgs/productos/647.jpg', 9, 'ACT', '2026-11-30 19:38:29'),
(5, '648', '7401005941016', 'Pepsi Portatil de 600ml', NULL, 1, 21.58, 26.00, 'public/imgs/productos/648.jpg', 11, 'ACT', '2026-11-30 19:38:29'),
(6, '1313', '7401005988813', 'Pepsi 355ml Botellita', NULL, 1, 16.00, 21.00, 'public/imgs/productos/1313.jpg', 64, 'ACT', '2026-11-30 19:38:29'),
(7, '1517', '7421601102109', 'Pepsi 3L', NULL, 1, 57.00, 78.00, 'public/imgs/productos/1517.jpg', 32, 'ACT', '2026-11-30 19:38:29'),
(8, '1859', '7421601100037', 'Pepsi 1.5 litros', NULL, 1, 35.00, 45.00, 'public/imgs/productos/1859.jpg', 18, 'ACT', '2026-11-30 19:38:29'),
(9, '1969', '7401005908538', 'Pepsi Zero Lata 355ml', NULL, 1, 15.00, 21.00, 'public/imgs/productos/1969.jpg', 94, 'ACT', '2026-11-30 19:38:29'),
(10, '421', '784562010652', 'Cocacola Portatil 500ml', NULL, 1, 21.00, 27.00, 'public/imgs/productos/421.jpg', 82, 'ACT', '2026-11-30 19:38:29'),
(11, '433', '7422110100556', 'Cocacola 3L', NULL, 1, 62.50, 78.00, 'public/imgs/productos/433.jpg', 62, 'ACT', '2026-11-30 19:38:29'),
(12, '557', '7411001800903', 'Cocacola 2.5L', NULL, 1, 45.00, 70.00, 'public/imgs/productos/557.jpg', 14, 'ACT', '2026-11-30 19:38:29'),
(13, '735', '784562010508', 'Cocacola 2L', NULL, 1, 50.00, 65.00, 'public/imgs/productos/735.jpg', 20, 'ACT', '2026-11-30 19:38:29'),
(14, '790', '7422110101249', 'Cocacola 1.1LT', NULL, 1, 31.67, 45.00, 'public/imgs/productos/790.jpg', 31, 'ACT', '2026-11-30 19:38:29'),
(15, '799', '784562010553', 'Cocacola 1.5L', NULL, 1, 41.67, 52.00, 'public/imgs/productos/799.jpg', 52, 'ACT', '2026-11-30 19:38:29'),
(16, '1501', '7422110107418', 'Cocacola dietetica 500ml(lite)', NULL, 1, 21.00, 27.00, 'public/imgs/productos/1501.jpg', 47, 'ACT', '2026-11-30 19:38:29'),
(17, '1659', '7411001800231', 'Cocacola Lata Grande 354ml', NULL, 1, 13.00, 22.00, 'public/imgs/productos/1659.jpg', 41, 'ACT', '2026-11-30 19:38:29'),
(18, '491', '89415985961', 'Cheetos Crunchy Queso Naranjas', NULL, 1, 4.44, 8.00, 'public/imgs/productos/491.jpg', 62, 'ACT', '2026-11-30 19:38:29'),
(19, '499', '721282411659', 'Cheetos Surtidos 28g', NULL, 1, 4.44, 8.00, 'public/imgs/productos/499.jpg', 35, 'ACT', '2026-11-30 19:38:29'),
(20, '1120', '721282301042', 'Cheetos Horneados Azules Grandes', NULL, 1, 17.07, 40.00, 'public/imgs/productos/1120.jpg', 14, 'ACT', '2026-11-30 19:38:29'),
(21, '2040', '456161541461', 'Cheetos Crunchy Flamin Hot', NULL, 1, 4.44, 8.00, 'public/imgs/productos/2040.jpg', 52, 'ACT', '2026-11-30 19:38:29'),
(22, '111189', '721282405573', 'Cheetos Flamin Hot Grandes', NULL, 1, 15.00, 40.00, 'public/imgs/productos/111189.jpg', 14, 'ACT', '2026-11-30 19:38:29'),
(23, '494', '721282407799', 'Dorito Picante', NULL, 1, 5.00, 8.00, 'public/imgs/productos/494.jpg', 84, 'ACT', '2026-11-30 19:38:29'),
(24, '684', '721282407805', 'Dorito queso', NULL, 1, 5.00, 8.00, 'public/imgs/productos/684.jpg', 62, 'ACT', '2026-11-30 19:38:29'),
(25, '997', '721282300397', 'Doritos Nacho Atrevido Picante Familiar', NULL, 1, 21.54, 40.00, 'public/imgs/productos/997.jpg', 52, 'ACT', '2026-11-30 19:38:29'),
(26, '1000', '721282300434', 'Doritos Queso Familiar', NULL, 1, 21.54, 40.00, 'public/imgs/productos/1000.jpg', 10, 'ACT', '2026-11-30 19:38:29'),
(27, '2045', '721282410638', 'Doritos Verde Radiante', NULL, 1, 4.44, 8.00, 'public/imgs/productos/2045.jpg', 16, 'ACT', '2026-11-30 19:38:29'),
(28, '2050', '721282411307', 'Doritos Ruleta Flamin Hot', NULL, 1, 7.39, 12.00, 'public/imgs/productos/2050.jpg', 14, 'ACT', '2026-11-30 19:38:29'),
(29, '23', '7429905700182', 'Azucar 460g (1 Libra)', NULL, 1, 11.75, 20.00, 'public/imgs/productos/23.jpg', 35, 'ACT', '2026-11-30 19:38:29'),
(30, '24', '7429905700168', 'Azucar Blanca 1800g (5 Libras)', NULL, 1, 46.00, 60.00, 'public/imgs/productos/24.jpg', 64, 'ACT', '2026-11-30 19:38:29'),
(31, '25', '7429905700113', 'Azucar Morena 1800g(5 Libras)', NULL, 1, 46.00, 60.00, 'public/imgs/productos/25.jpg', 58, 'ACT', '2026-11-30 19:38:29'),
(32, '1145', '7429905700908', 'Azucar 920g (2 Libras)', NULL, 1, 24.00, 32.00, 'public/imgs/productos/1145.jpg', 66, 'ACT', '2026-11-30 19:38:29'),
(33, '447', '7503034941200', 'Corona Extra Botella 355ml', NULL, 2, 32.08, 40.00, 'public/imgs/productos/447.jpg', 62, 'ACT', '2026-11-30 19:38:29'),
(34, '452', '75031602', 'Cerveza Modelo 355ml', NULL, 1, 27.92, 35.00, 'public/imgs/productos/452.jpg', 64, 'ACT', '2026-11-30 19:38:29'),
(35, '448', '189', 'Barena Botella 354ml', NULL, 2, 20.00, 30.00, 'public/imgs/productos/448.jpg', 94, 'ACT', '2026-11-30 19:38:29'),
(36, '456', '7422110101003', 'Barena Lata 12oz', NULL, 2, 23.54, 33.00, 'public/imgs/productos/456.jpg', 51, 'ACT', '2026-11-30 19:38:29'),
(37, '446', '7422110104967', 'Michelob Ultra Botella 355ml', NULL, 2, 30.41, 40.00, 'public/imgs/productos/446.jpg', 63, 'ACT', '2026-11-30 19:38:29'),
(38, '111274', '7422110101331', 'Barena Lata 16oz', NULL, 2, 31.04, 38.00, 'public/imgs/productos/111274.jpg', 25, 'ACT', '2026-11-30 19:38:29'),
(39, '111116', '7422110104950', 'Michelob Ultra Lata 355ml', NULL, 2, 30.45, 40.00, 'public/imgs/productos/111116.jpg', 85, 'ACT', '2026-11-30 19:38:29'),
(40, '449', '190', 'Salvavida Botella', NULL, 2, 19.58, 30.00, 'public/imgs/productos/449.jpg', 45, 'ACT', '2026-11-30 19:38:29'),
(41, '458', '784562401054', 'Salvavida Lata', NULL, 2, 22.50, 28.00, 'public/imgs/productos/458.jpg', 35, 'ACT', '2026-11-30 19:38:29'),
(42, '1653', '7422110101348', 'Salvavida Lata Grande', NULL, 2, 30.00, 42.00, 'public/imgs/productos/1653.jpg', 15, 'ACT', '2026-11-30 19:38:29'),
(43, '492', '750894612420', 'Cappy Infladitos Azules', NULL, 1, 4.17, 6.00, 'public/imgs/productos/492.jpg', 42, 'ACT', '2026-11-30 19:38:29'),
(44, '999', '750894610129', 'Cappy Gordito Amarillo', NULL, 1, 2.50, 4.00, 'public/imgs/productos/999.jpg', 62, 'ACT', '2026-11-30 19:38:29'),
(45, '1144', '750894603824', 'Cappy familiar', NULL, 1, 20.50, 28.00, 'public/imgs/productos/1144.jpg', 74, 'ACT', '2026-11-30 19:38:29'),
(46, '1316', '750894612437', 'Cappy Infladitos Picositos', NULL, 1, 4.16, 6.00, 'public/imgs/productos/1316.jpg', 74, 'ACT', '2026-11-30 19:38:29'),
(47, '111113', '750894612727', 'Cappy Palitos de Papas', NULL, 1, 5.22, 8.00, 'public/imgs/productos/111113.jpg', 52, 'ACT', '2026-11-30 19:38:29'),
(48, '80', '7421001654512', 'Frijoles Campofresco 210g', NULL, 1, 16.00, 28.00, 'public/imgs/productos/80.jpg', 63, 'ACT', '2026-11-30 19:38:29'),
(49, '1049', '742100161341', 'Frijoles Campofresco 380g', NULL, 1, 27.50, 45.00, 'public/imgs/productos/1049.jpg', 41, 'ACT', '2026-11-30 19:38:29'),
(50, '1963', '74210016345', 'Frijoles Campofresco 780g', NULL, 1, 51.67, 68.00, 'public/imgs/productos/1963.jpg', 52, 'ACT', '2026-11-30 19:38:29'),
(51, '2097', '2603271343043', 'Frijoles libra', NULL, 1, 19.00, 27.00, 'public/imgs/productos/2097.jpg', 63, 'ACT', '2026-11-30 19:38:29'),
(52, '779', '7798422620410', 'Jamon de Pavo', NULL, 3, 20.00, 30.00, 'public/imgs/productos/779.jpg', 12, 'ACT', '2026-12-09 19:08:52');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles` (
  `rolescod` varchar(128) NOT NULL,
  `rolesdsc` varchar(45) DEFAULT NULL,
  `rolesest` char(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`rolescod`, `rolesdsc`, `rolesest`) VALUES
('ADMIN', 'Administrador', 'ACT'),
('CLIENTE', 'Cliente', 'ACT');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles_usuarios`
--

DROP TABLE IF EXISTS `roles_usuarios`;
CREATE TABLE `roles_usuarios` (
  `usercod` bigint(10) NOT NULL,
  `rolescod` varchar(128) NOT NULL,
  `roleuserest` char(3) DEFAULT NULL,
  `roleuserfch` datetime DEFAULT NULL,
  `roleuserexp` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `roles_usuarios`
--

INSERT INTO `roles_usuarios` (`usercod`, `rolescod`, `roleuserest`, `roleuserfch`, `roleuserexp`) VALUES
(1, 'ADMIN', 'ACT', '2026-12-09 20:50:42', '2030-12-31 00:00:00'),
(1, 'CLIENTE', 'ACT', '2026-12-09 20:50:42', '2036-12-09 20:50:42'),
(2, 'CLIENTE', 'ACT', '2026-12-09 20:50:42', '2036-12-09 20:50:42');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `transacciones`
--

DROP TABLE IF EXISTS `transacciones`;
CREATE TABLE `transacciones` (
  `transaccionId` bigint(18) NOT NULL,
  `orderId` bigint(18) NOT NULL,
  `usercod` bigint(10) NOT NULL,
  `txProveedor` varchar(20) NOT NULL DEFAULT 'PAYPAL',
  `txPaypalOrderId` varchar(64) DEFAULT NULL,
  `txCaptureId` varchar(64) DEFAULT NULL COMMENT 'purchase_units[0].payments.captures[0].id',
  `txEstado` varchar(20) NOT NULL COMMENT 'COMPLETED, DECLINED, ERROR...',
  `txMonto` decimal(12,2) NOT NULL DEFAULT 0.00 COMMENT 'Monto cobrado por PayPal',
  `txMoneda` char(3) NOT NULL DEFAULT 'USD' COMMENT 'PayPal no acepta HNL',
  `txPayerEmail` varchar(128) DEFAULT NULL,
  `txPayerId` varchar(64) DEFAULT NULL,
  `txRespuesta` longtext DEFAULT NULL COMMENT 'JSON completo devuelto por PayPal',
  `txFecha` datetime NOT NULL DEFAULT current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

DROP TABLE IF EXISTS `usuario`;
CREATE TABLE `usuario` (
  `usercod` bigint(10) NOT NULL,
  `useremail` varchar(80) DEFAULT NULL,
  `username` varchar(80) DEFAULT NULL,
  `userpswd` varchar(128) DEFAULT NULL,
  `userfching` datetime DEFAULT NULL COMMENT 'Fecha de ingreso',
  `userpswdest` char(3) DEFAULT NULL COMMENT 'Estado de la contraseña ACT/INA',
  `userpswdexp` datetime DEFAULT NULL COMMENT 'Expiración de la contraseña',
  `userest` char(3) DEFAULT NULL COMMENT 'ACT, INA, BLQ, SUS',
  `useractcod` varchar(128) DEFAULT NULL COMMENT 'Código de activación',
  `userpswdchg` varchar(128) DEFAULT NULL,
  `usertipo` char(3) DEFAULT NULL COMMENT 'PBL = Público, ADM = Administrador, AUD = Auditor'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`usercod`, `useremail`, `username`, `userpswd`, `userfching`, `userpswdest`, `userpswdexp`, `userest`, `useractcod`, `userpswdchg`, `usertipo`) VALUES
(1, 'admin@minimart.hn', 'Administrador Mini Mart', '$2y$10$1pPpKUmucYezjBoEbTBzVe6m0pPfvNktzxjjjrGCDnhh/L6LtID16', '2026-12-09 20:50:42', 'ACT', '2030-12-31 00:00:00', 'ACT', 'aabd25c77a1853040ad7aa3b698ed6c8ac9de3013128398d9c88fc5ee09cf326', '2026-12-09 20:50:42', 'ADM'),
(2, 'cliente@minimart.hn', 'Cliente de Prueba', '$2y$10$XD9cLa4Qc6VY4cwv0kJL5uZfOPlA4YI4J2/bBu4Dyu2B8K.ygjq2i', '2026-12-09 20:50:42', 'ACT', '2030-12-31 00:00:00', 'ACT', 'f84783f770cf44eb1e339a5389856c465af8dd1195ada0ff9728c93ec3ae936b', '2026-12-09 20:50:42', 'PBL');

--
-- Disparadores `usuario`
--
DROP TRIGGER IF EXISTS `tr_usuario_rol_cliente`;
DELIMITER $$
CREATE TRIGGER `tr_usuario_rol_cliente` AFTER INSERT ON `usuario` FOR EACH ROW INSERT INTO `roles_usuarios` (`usercod`, `rolescod`, `roleuserest`, `roleuserfch`, `roleuserexp`)
  VALUES (NEW.`usercod`, 'CLIENTE', 'ACT', NOW(), DATE_ADD(NOW(), INTERVAL 10 YEAR))
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vw_historial_transacciones`
-- (Véase abajo para la vista actual)
--
DROP VIEW IF EXISTS `vw_historial_transacciones`;
CREATE TABLE `vw_historial_transacciones` (
`orderId` bigint(18)
,`usercod` bigint(10)
,`useremail` varchar(80)
,`username` varchar(80)
,`orderFecha` datetime
,`orderSubtotal` decimal(12,2)
,`orderImpuesto` decimal(12,2)
,`orderTotal` decimal(12,2)
,`orderMoneda` char(3)
,`orderEstado` char(3)
,`transaccionId` bigint(18)
,`txPaypalOrderId` varchar(64)
,`txCaptureId` varchar(64)
,`txEstado` varchar(20)
,`txMonto` decimal(12,2)
,`txMoneda` char(3)
,`txFecha` datetime
,`cantidadArticulos` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vw_ofertas_vigentes`
-- (Véase abajo para la vista actual)
--
DROP VIEW IF EXISTS `vw_ofertas_vigentes`;
CREATE TABLE `vw_ofertas_vigentes` (
`productId` int(11)
,`productSku` varchar(30)
,`productName` varchar(255)
,`productDescription` text
,`productImgUrl` varchar(255)
,`productStock` int(11)
,`categoriaNombre` varchar(100)
,`categoriaSlug` varchar(100)
,`precioNormal` decimal(10,2)
,`precioOferta` decimal(10,2)
,`porcentajeDescuento` decimal(15,0)
,`ofertaInicio` datetime
,`ofertaFin` datetime
);

-- --------------------------------------------------------

--
-- Estructura para la vista `vw_historial_transacciones`
--
DROP TABLE IF EXISTS `vw_historial_transacciones`;

DROP VIEW IF EXISTS `vw_historial_transacciones`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_historial_transacciones`  AS SELECT `o`.`orderId` AS `orderId`, `o`.`usercod` AS `usercod`, `u`.`useremail` AS `useremail`, `u`.`username` AS `username`, `o`.`orderFecha` AS `orderFecha`, `o`.`orderSubtotal` AS `orderSubtotal`, `o`.`orderImpuesto` AS `orderImpuesto`, `o`.`orderTotal` AS `orderTotal`, `o`.`orderMoneda` AS `orderMoneda`, `o`.`orderEstado` AS `orderEstado`, `t`.`transaccionId` AS `transaccionId`, `t`.`txPaypalOrderId` AS `txPaypalOrderId`, `t`.`txCaptureId` AS `txCaptureId`, `t`.`txEstado` AS `txEstado`, `t`.`txMonto` AS `txMonto`, `t`.`txMoneda` AS `txMoneda`, `t`.`txFecha` AS `txFecha`, (select coalesce(sum(`d`.`odCantidad`),0) from `ordenes_detalle` `d` where `d`.`orderId` = `o`.`orderId`) AS `cantidadArticulos` FROM ((`ordenes` `o` join `usuario` `u` on(`u`.`usercod` = `o`.`usercod`)) left join `transacciones` `t` on(`t`.`orderId` = `o`.`orderId`)) ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vw_ofertas_vigentes`
--
DROP TABLE IF EXISTS `vw_ofertas_vigentes`;

DROP VIEW IF EXISTS `vw_ofertas_vigentes`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_ofertas_vigentes`  AS SELECT `p`.`productId` AS `productId`, `p`.`productSku` AS `productSku`, `p`.`productName` AS `productName`, `p`.`productDescription` AS `productDescription`, `p`.`productImgUrl` AS `productImgUrl`, `p`.`productStock` AS `productStock`, `c`.`categoriaNombre` AS `categoriaNombre`, `c`.`categoriaSlug` AS `categoriaSlug`, `p`.`productPrice` AS `precioNormal`, `o`.`ofertaPrecio` AS `precioOferta`, round(100 - `o`.`ofertaPrecio` * 100 / nullif(`p`.`productPrice`,0),0) AS `porcentajeDescuento`, `o`.`ofertaInicio` AS `ofertaInicio`, `o`.`ofertaFin` AS `ofertaFin` FROM ((`ofertas` `o` join `products` `p` on(`p`.`productId` = `o`.`productId`)) join `categorias` `c` on(`c`.`categoriaId` = `p`.`categoriaId`)) WHERE `o`.`ofertaEst` = 'ACT' AND `p`.`productStatus` = 'ACT' AND current_timestamp() between `o`.`ofertaInicio` and `o`.`ofertaFin` ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `bitacora`
--
ALTER TABLE `bitacora`
  ADD PRIMARY KEY (`bitacoracod`);

--
-- Indices de la tabla `carretilla`
--
ALTER TABLE `carretilla`
  ADD PRIMARY KEY (`usercod`,`productId`),
  ADD KEY `productId_idx` (`productId`);

--
-- Indices de la tabla `carretillaanon`
--
ALTER TABLE `carretillaanon`
  ADD PRIMARY KEY (`anoncod`,`productId`),
  ADD KEY `productId_idx` (`productId`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`categoriaId`),
  ADD UNIQUE KEY `categoriaNombre_UNIQUE` (`categoriaNombre`),
  ADD UNIQUE KEY `categoriaSlug_UNIQUE` (`categoriaSlug`);

--
-- Indices de la tabla `funciones`
--
ALTER TABLE `funciones`
  ADD PRIMARY KEY (`fncod`);

--
-- Indices de la tabla `funciones_roles`
--
ALTER TABLE `funciones_roles`
  ADD PRIMARY KEY (`rolescod`,`fncod`),
  ADD KEY `rol_funcion_key_idx` (`fncod`);

--
-- Indices de la tabla `ofertas`
--
ALTER TABLE `ofertas`
  ADD PRIMARY KEY (`ofertaId`),
  ADD KEY `ofertas_producto_idx` (`productId`),
  ADD KEY `ofertas_vigencia_idx` (`ofertaEst`,`ofertaInicio`,`ofertaFin`);

--
-- Indices de la tabla `ordenes`
--
ALTER TABLE `ordenes`
  ADD PRIMARY KEY (`orderId`),
  ADD UNIQUE KEY `paypalOrderId_UNIQUE` (`paypalOrderId`),
  ADD KEY `ordenes_usuario_idx` (`usercod`,`orderFecha`);

--
-- Indices de la tabla `ordenes_detalle`
--
ALTER TABLE `ordenes_detalle`
  ADD PRIMARY KEY (`orderId`,`productId`),
  ADD KEY `ordenes_detalle_producto_idx` (`productId`);

--
-- Indices de la tabla `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`productId`),
  ADD UNIQUE KEY `productSku_UNIQUE` (`productSku`),
  ADD UNIQUE KEY `productBarcode_UNIQUE` (`productBarcode`),
  ADD KEY `products_categoria_idx` (`categoriaId`),
  ADD KEY `products_status_idx` (`productStatus`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`rolescod`);

--
-- Indices de la tabla `roles_usuarios`
--
ALTER TABLE `roles_usuarios`
  ADD PRIMARY KEY (`usercod`,`rolescod`),
  ADD KEY `rol_usuario_key_idx` (`rolescod`);

--
-- Indices de la tabla `transacciones`
--
ALTER TABLE `transacciones`
  ADD PRIMARY KEY (`transaccionId`),
  ADD KEY `transacciones_orden_idx` (`orderId`),
  ADD KEY `transacciones_usuario_idx` (`usercod`,`txFecha`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`usercod`),
  ADD UNIQUE KEY `useremail_UNIQUE` (`useremail`),
  ADD KEY `usertipo` (`usertipo`,`useremail`,`usercod`,`userest`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `bitacora`
--
ALTER TABLE `bitacora`
  MODIFY `bitacoracod` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `categoriaId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `ofertas`
--
ALTER TABLE `ofertas`
  MODIFY `ofertaId` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `ordenes`
--
ALTER TABLE `ordenes`
  MODIFY `orderId` bigint(18) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `products`
--
ALTER TABLE `products`
  MODIFY `productId` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `transacciones`
--
ALTER TABLE `transacciones`
  MODIFY `transaccionId` bigint(18) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `usercod` bigint(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `carretilla`
--
ALTER TABLE `carretilla`
  ADD CONSTRAINT `carretilla_prd_key` FOREIGN KEY (`productId`) REFERENCES `products` (`productId`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `carretilla_user_key` FOREIGN KEY (`usercod`) REFERENCES `usuario` (`usercod`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `carretillaanon`
--
ALTER TABLE `carretillaanon`
  ADD CONSTRAINT `carretillaanon_prd_key` FOREIGN KEY (`productId`) REFERENCES `products` (`productId`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `funciones_roles`
--
ALTER TABLE `funciones_roles`
  ADD CONSTRAINT `funcion_rol_key` FOREIGN KEY (`rolescod`) REFERENCES `roles` (`rolescod`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `rol_funcion_key` FOREIGN KEY (`fncod`) REFERENCES `funciones` (`fncod`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `ofertas`
--
ALTER TABLE `ofertas`
  ADD CONSTRAINT `ofertas_producto_key` FOREIGN KEY (`productId`) REFERENCES `products` (`productId`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `ordenes`
--
ALTER TABLE `ordenes`
  ADD CONSTRAINT `ordenes_usuario_key` FOREIGN KEY (`usercod`) REFERENCES `usuario` (`usercod`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `ordenes_detalle`
--
ALTER TABLE `ordenes_detalle`
  ADD CONSTRAINT `ordenes_detalle_orden_key` FOREIGN KEY (`orderId`) REFERENCES `ordenes` (`orderId`) ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `ordenes_detalle_producto_key` FOREIGN KEY (`productId`) REFERENCES `products` (`productId`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_categoria_key` FOREIGN KEY (`categoriaId`) REFERENCES `categorias` (`categoriaId`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `roles_usuarios`
--
ALTER TABLE `roles_usuarios`
  ADD CONSTRAINT `rol_usuario_key` FOREIGN KEY (`rolescod`) REFERENCES `roles` (`rolescod`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `usuario_rol_key` FOREIGN KEY (`usercod`) REFERENCES `usuario` (`usercod`) ON DELETE NO ACTION ON UPDATE NO ACTION;

--
-- Filtros para la tabla `transacciones`
--
ALTER TABLE `transacciones`
  ADD CONSTRAINT `transacciones_orden_key` FOREIGN KEY (`orderId`) REFERENCES `ordenes` (`orderId`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  ADD CONSTRAINT `transacciones_usuario_key` FOREIGN KEY (`usercod`) REFERENCES `usuario` (`usercod`) ON DELETE NO ACTION ON UPDATE NO ACTION;
SET FOREIGN_KEY_CHECKS=1;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
