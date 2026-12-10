-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 10-12-2026 a las 02:39:02
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12


USE `minimart_dlafinca`;
SET NAMES utf8mb4;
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

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`categoriaId`, `categoriaNombre`, `categoriaSlug`, `categoriaEst`) VALUES
(1, 'Abarrotes', 'abarrotes', 'ACT'),
(2, 'Licores', 'licores', 'ACT'),
(3, 'Cerdo', 'cerdo', 'ACT');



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


--
-- Volcado de datos para la tabla `ofertas`
--

INSERT INTO `ofertas` (`ofertaId`, `productId`, `ofertaPrecio`, `ofertaInicio`, `ofertaFin`, `ofertaEst`) VALUES
(1, 35, 25.00, '2026-12-09 19:34:00', '2026-12-16 19:34:00', 'ACT'),
(2, 34, 29.00, '2026-12-09 19:36:00', '2026-12-30 19:36:00', 'ACT'),
(3, 39, 30.00, '2026-12-09 19:36:00', '2026-12-31 19:36:00', 'ACT'),
(4, 1, 20.00, '2026-12-09 19:37:00', '2026-12-25 19:37:00', 'ACT');



COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
