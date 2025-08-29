-- phpMyAdmin SQL Dump
-- version 5.1.2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 29-08-2025 a las 14:18:15
-- Versión del servidor: 5.7.24
-- Versión de PHP: 8.3.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `equipocomputo`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleado`
--

CREATE TABLE `empleado` (
  `id_empleado` int(11) NOT NULL,
  `Nombre` varchar(45) NOT NULL,
  `Apellido` varchar(45) NOT NULL,
  `Area` varchar(100) NOT NULL,
  `Cargo` varchar(30) NOT NULL,
  `Fecha_Nacimiento` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `empleado`
--

INSERT INTO `empleado` (`id_empleado`, `Nombre`, `Apellido`, `Area`, `Cargo`, `Fecha_Nacimiento`) VALUES
(1, 'Nelson', 'Vázquez Monjaraz', 'Unidad de apoyo jurídico', 'S/A', '2025-07-24'),
(2, 'Claudia Patricia', 'Gonzales Escobar ', 'Unidad de apoyo jurídico', 'S/A', '2025-07-30'),
(3, 'Jose Roberto', 'Trejo Trujillo', 'Unidad de apoyo jurídico ', 'S/A', '2025-07-30'),
(4, 'Maria Alejandra', 'Chacón Rincón ', 'Unidad de apoyo jurídico', 'S/A', '2025-07-30'),
(5, 'Rey Dario ', 'Valderrama Trujillo', 'Unidad de apoyo jurídico ', 'S/A', '2025-07-30'),
(6, 'Karina ', 'Calderón Landa ', 'Unidad de apoyo juridico', 'S/A', '2025-07-30'),
(7, 'Erika Susana', 'Navarro Vilchis', 'Unidad de planeación ', 'S/A', '2025-07-30'),
(8, 'Laura', 'De La Fuente López', 'Unidad de planeación', 'S/A', '2025-07-30'),
(9, 'Jorge Antonio', 'Penaos Avendaño', 'Unidad de planeación', 'S/A', '2025-07-30'),
(10, 'José Luiz', 'Montoya ', 'Unidad de planeación ', 'S/A', '2025-07-30'),
(11, 'S/N', 'S/A', 'Unidad de planeación', 'S/A', '2025-07-30'),
(12, 'Gladys Eugenia ', 'Granda Cervantes', 'Comisaria', 'S/A', '2025-07-30'),
(13, 'Liliana', 'Ramos de la Torre', 'Unidad de DIFOCYT', 'S/A', '2025-07-30'),
(14, 'Dirección', 'S/A', 'Unidad de DIFOCYT', 'S/A', '2025-07-30'),
(15, 'Ana Maria', 'Herrera Pérez', 'Unidad de DIFOCYT', 'S/A', '2025-07-30'),
(16, 'Claudia', 'Hernández Simán', 'Unidad de DIFOCYT', 'S/A', '2025-07-30'),
(17, 'Rosario Fabiola', 'López Hernández ', 'Unidad de DIFOCYT', 'S/A', '2025-07-30'),
(18, 'Luis Victor', 'Moreno Coutiño', 'Unidad de DIFOCYT', 'S/A', '2025-07-30'),
(19, 'Christian del Carmen', 'Aguilar Vázquez ', 'Unidad de DIFOCYT', 'S/A', '2025-07-30'),
(20, 'Nelson Bellin', 'Vázquez Reyes', 'Unidad de DIFOCYT', 'S/A', '2025-07-30'),
(21, 'Omar Idelfonso', 'Díaz Molina', 'Unidad de DIFOCYT', 'S/A', '2025-07-30'),
(22, 'Raúl', 'Ortiz Mendosa ', 'Unidad de DIFOCYT', 'S/A', '2025-07-30'),
(23, 'Lucero', 'López', 'Unidad de DIFOCYT', 'S/A', '2025-07-30'),
(24, 'Maria Elena', 'Acuña Romero', 'Difución', 'S/A', '2025-07-30'),
(25, 'Eunice ', 'Sanches Gómez ', 'Difución', 'S/A', '2025-07-30'),
(26, 'Carlos Eduardo', 'Velazquez Ramirez', 'Difución', 'S/A', '2025-07-30'),
(27, 'Alexander', 'Pérez Vazquez', 'Difución', 'S/A', '2025-07-30'),
(28, 'Cristopher', 'Pozo', 'Difución', 'S/A', '2025-07-30'),
(29, 'Jacqueline ', 'Paz Corzo', 'Difución', 'S/A', '2025-07-30'),
(30, 'Octavio', 'Flores Cossio', 'Difución', 'S/A', '2025-07-30'),
(31, 'Comisaria', 'S/A', 'Comisaria', 'S/A', '2025-07-30'),
(32, 'Eva Del Carmen', 'Mendez Farrera', 'Difusión y dibulgación de la ciencia y tecnologia', 'S/A', '2025-07-30'),
(33, 'Socorro Del Carmen', 'Trejo Trujillo', 'Difusión y dibulgación de la ciencia y tecnologia', 'S/A', '2025-07-30'),
(34, 'Deily', 'Rojos', 'Difusión y dibulgación de la ciencia y tecnologia', 'S/A', '2025-07-30'),
(35, 'Paulina Itzel', 'Trejo Catillanos', 'Difusión y dibulgación de la ciencia y tecnologia', 'S/A', '2025-07-30'),
(36, 'Jose Rodrigo', 'Hernandez Flores', 'Difusión y dibulgación de la ciencia y tecnologia', 'S/A', '2025-07-30'),
(37, 'Hiliana Del Carmen', 'Aguilar', 'Dirección de museo y planeación de ciencia y tecnologia', 'S/A', '2025-07-30'),
(38, 'Museo', 'S/A', 'Dirección de museo y planeación de ciencia y tecnologia', 'S/A', '2025-07-30'),
(39, 'Ramon', 'Gomez Sanchez', 'Sala de desarrollo sustentable', 'S/A', '2025-07-30'),
(40, 'Maria', 'Hernandez Juares', 'Sala de desarrollo sustentable', 'S/A', '2025-07-30'),
(41, 'Jorge', 'De Los Santos Albores', 'Departamento de formación estimulo y reconocimiento', 'S/A', '2025-07-30'),
(42, 'Edgar Fernando', 'Corodo Carranza', 'Departamento de formación estimulo y reconocimiento', 'S/A', '2025-07-30'),
(43, 'Angel Levi', 'Rodriguez ', 'Infraestructura', 'S/A', '2025-07-30'),
(44, 'Lucero', 'Peréz Peréz', 'Dirección general', 'S/A', '2025-07-30'),
(45, 'Julia Elizabeth ', 'Nucamendi Ochoa', 'Dirección general', 'S/A', '2025-07-30'),
(46, 'Fatima', 'Rabelo', 'Dirección general', 'S/A', '2025-07-30'),
(47, 'Iris Del Carmen', 'Aguilar Trejo', 'Area de vinculación y gestión tenologica', 'S/A', '2025-07-30'),
(48, 'Misael ', 'Nuricumbo Castañon', 'Area de vinculación y gestión tenologica', 'S/A', '2025-07-30'),
(49, 'Area de vinculación y gestión', 'S/A', 'Area de vinculación y gestión tenologica', 'S/A', '2025-07-30'),
(50, 'S/A', 'S/A', 'Sala B energia como motor de cambio', 'S/A', '2025-07-30'),
(51, 'S/A', 'S/A', 'Sala B energia como motor de cambio', 'S/A', '2025-07-30'),
(52, 'S/A', 'S/A', 'Sala B energia como motor de cambio', 'S/A', '2025-07-30'),
(53, 'Maria Isabel ', 'Cruz Hernandez', 'RH', 'S/A', '2025-07-30'),
(54, 'Grudel', 'Vázques Carol', 'RH', 'S/A', '2025-07-30'),
(55, 'Abner', 'Calderón Jiménez', 'RH', 'S/A', '2025-07-30'),
(56, 'Loni Jaqueline', 'Gómez Alvarez', 'RH', 'S/A', '2025-07-30'),
(57, 'Brenda YojonI', 'Martinéz ', 'RH', 'S/A', '2025-07-30'),
(58, 'Yazmin', 'Goméz', 'RH', 'S/A', '2025-07-30'),
(59, 'Laura Cristina ', 'Ramiréz Melchor', 'RH', 'S/A', '2025-07-30'),
(60, 'Karen María ', 'Carpio Solis', 'RH', 'S/A', '2025-07-30'),
(61, 'Jonathan ', 'Vazquez Valancia ', 'RH', 'S/A', '2025-07-30'),
(62, 'Jose Humberto ', 'Enrique Cancinos', 'Area de recursos financieros y contabilidad', 'S/A', '2025-07-30'),
(63, 'Hugo', 'Bautista', 'Area de recursos materiales y servicios generales', 'S/A', '2025-07-30'),
(64, 'Erika Del Carmen', 'Bautista Sanches', 'Area de recursos materiales y servicios generales', 'S/A', '2025-07-30'),
(65, 'Angel ', 'Rabelo Camas', 'Area de recursos materiales y servicios generales', 'S/A', '2025-07-30'),
(66, 'Surani', 'Ovando ', 'Area de recursos materiales y servicios generales', 'S/A', '2025-07-30'),
(67, 'Rafael De Jesus ', 'Robles Castañon', 'Area de recursos materiales y servicios generales', 'S/A', '2025-07-30'),
(68, 'Jorge Luis ', 'Hernández Velázquez ', 'Area de recursos materiales y servicios generales', 'S/A', '2025-07-30'),
(69, 'Unidad de informatica', 'S/A', 'Unidad de informatica', 'S/A', '2025-07-30'),
(70, 'Angel Leonardo', 'Anzueres Ochoa', 'Unidad de informatica', 'S/A', '2025-07-30');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `equipo`
--

CREATE TABLE `equipo` (
  `id_equipo` int(150) NOT NULL,
  `IP` varchar(45) NOT NULL,
  `MAC` varchar(45) NOT NULL,
  `Equipo` varchar(35) NOT NULL,
  `Descripcion` varchar(200) NOT NULL,
  `NInventario` int(20) NOT NULL,
  `id_empleado` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `equipo`
--

INSERT INTO `equipo` (`id_equipo`, `IP`, `MAC`, `Equipo`, `Descripcion`, `NInventario`, `id_empleado`) VALUES
(1, '192.168.42.48', 'fe80::48cb:fb22:221c:22a1%13', 'S/A', 'S/A', 0, 1),
(2, '192.168.42.161', 'fe80::9143:ca1c:81ce:4b40%6', 'Windows 10 Home', 'AMD Radeon R5RAM:6GBDD: 1TB ', 0, 2),
(3, '192.168.42.159', 'fe80::f276:c774:6f54:9ffb%5', 'Windows 11 Pro', 'AMD Ryzen 5\r\nRAM: 24GB\r\nDD: 466GB', 0, 3),
(4, '192.168.42.465', 'fe80::6561:e958:b53e:dd77%6', 'Windows 10 Pro', 'AMD Radeon R4\r\nRAM: 4GB\r\nDD: 112GB', 0, 4),
(5, '192.168.42.468', 'c3:e0:eb:3d:82:54', 'MAC 10.13.16', 'Intel Core i5\r\nRAM: 8GB\r\nDD: 1TB', 0, 5),
(6, 'S/IP', 'S/A', 'MAC 10.11.6', 'Intel Core i5\r\nRAM: 8GB\r\nDD: 1TB', 0, 6),
(7, '192.168.42.20', 'fe80::8b84:9c4e:a460:2505%2', 'Windows 10 Pro', 'AMD Ryzen 5\r\nRAM:16GB\r\nDD: 1TB', 0, 7),
(8, '192.168.42.68', 'fe80::4dcb:8af0:bf7f:d3%46', 'Windows 10 Home', 'AMD Radeon R4\r\nRAM: 16GB\r\nDD: 1TB\r\n', 0, 8),
(9, '192.168.42.26', 'fe80::1d9f:c8f2:ed79:a132%13', 'S/A', 'S/A', 0, 9),
(10, 'S/P', 'S/A', 'Windows 10 Pro', 'AMD Ryzen 5\r\nRAM: 16GB\r\nDD: 1TB', 0, 10),
(11, 'S/P', 'S/A', 'MAC 12.7.6', 'Intel Core i5\r\nRAM: 8GB\r\nDD: 240 GB', 0, 11),
(12, '192.168.42.39', 'fe80::ce03:8dfc: 22a2:1b92%15', 'Windows 8', 'AMD E2-1800 APU\r\nRAM: 6GB\r\nDD: 222GB', 0, 12),
(13, '192.168.42.29', 'fe80::f111:2ff0:a61e:7db2%14', 'Windows 11 Pro', 'AMD Ryzen 5\r\nRAM: 16GB\r\nDD: 1TB\r\n', 0, 13),
(14, '192.168.42.29', 'fe80::d9a:faa5:cbb3:4fg7%a', 'S/A', 'S/A', 0, 14),
(15, '192.168.42.205', 'fe80::4b1:7b0d:baa9:3ffd%7', 'Windows 10 Home', 'Intel Celeron j4005\r\nRAM:8GB\r\nDD:1TB', 0, 15),
(16, '192.168.42.100', 'c8:e0:eb:39:85:47', 'MAC 12.7.6', 'Intel Core i5\r\nRAM:8GB\r\nDD:256GB', 0, 16),
(17, '192.168.42.148', '28:f0:76:4d:40:d8', 'MAC 12.7.6', 'Intel Core i5\r\nRAM: 8GB\r\nDD:1TB', 0, 17),
(18, '192.168.42.9', 'fe8::e06b:c7e8:1655:f272%15', 'Windows 10 pro', 'Intel  Core i5\r\nRAM: 16GB\r\nDD: 2TB', 0, 18),
(19, '192.168.42.149', 'fe80::dd52:d151:ba26:ba48%11', 'Windoews 10 home', 'Intel Celeron J4005\r\nRAM: 8GB\r\nDD:238GB', 0, 19),
(20, '192.168.42.96', 'fe80::64a0:482e:b715:4633%5', 'Windows 10 pro', 'Intel Core i7\r\nRAM:16\r\nDD:2TB', 0, 21),
(21, '192.168.42.213', 'c80::e0:eb:39:85:47', 'S/A', 'S/A', 0, 22),
(22, 'S/P', 'S/A', 'Windows 10  Pro', 'Intel Core i7\r\nRAM: 16GB\r\nDD: 2TB', 0, 23),
(23, '192.168.42.54', 'fe80::bc89:9c6:6af6:a4aa%15', 'S/A', 'S/A', 0, 24),
(24, '192.168.42.55', 'b8:e8:56:1c:58:6a', 'MacBoock 11', 'Intel Core i5\r\nRAM 4GB\r\n', 0, 25),
(25, '192.168.42.56', 'fe80::ab10:e006:5db6:8d65%6', 'S/A', 'S/A', 0, 26),
(26, 'S/P', 'S/A', 'Windows 10  Pro', 'Intel Core i7\r\nRAM: GB\r\nDD: 2TB', 0, 27),
(27, 'S/P', 'S/A', 'MAC 12.2.1', 'Apple M1\r\nRAM: 8GB\r\nDD: 500GB', 0, 27),
(28, 'S/P', 'S/A', 'MAC 12.2.1', 'Apple M1\r\nRAM: 8GB\r\nDD:500GB', 0, 28),
(29, 'S/P', 'S/A', 'MAC 10.15.6', 'Intel Core i5\r\nRAM: 8GB\r\nDD: 250.69GB', 0, 29),
(30, 'S/P', 'S/A', 'MAC', 'Intel Core i5\r\nRAM: GB\r\nDD: 240GB', 0, 29),
(31, 'S/P', 'S/A', 'MAC', 'Intel Core i5\r\nRAM: 8GB', 0, 29),
(32, 'S/P', 'S/A', 'Windows 11  Pro', 'Intel Core i7\r\nRAM: 32GB\r\nDD: 2TB', 0, 30),
(33, 'S/P', 'S/A', 'S/A', 'AMD E2-1800 APU\r\nRAM: 6GB\r\nDD: 222GB', 0, 31),
(34, 'S/P', 'S/A', 'MAC 10.11.6', 'Intel Core i5\r\nRAM: 8GB\r\nDD: 1TB', 0, 32),
(35, 'S/P', 'S/A', 'MAC 10.10.5', 'Intel Core i5\r\nRAM: 8GB\r\nDD: 1TB00', 0, 33),
(36, 'S/P', 'S/A', 'Windows 10  Pro', 'Intel Core i5\r\nRAM: 8GB\r\nDD: 1TB', 0, 34),
(37, 'S/P', 'S/A', 'MacBoock 11.7.10', 'Intel Core i5\r\nRAM: 4GB\r\nDD: 121GB', 0, 35),
(38, 'S/P', 'S/A', 'MAC', 'Intel Core i5\r\nRAM:8GB\r\n', 0, 36),
(39, 'S/P', 'S/A', 'MAC 10.11.6', 'Intel Core i5\r\nRAM: 8GB\r\nDD: 1TB', 0, 37),
(40, 'S/P', 'S/A', 'Windows 10 Pro', 'DD: 2TB', 0, 38),
(41, 'S/P', 'S/A', 'S/A', 'No tiene equipo', 0, 39),
(42, 'S/P', 'S/A', 'S/A', 'No tiene equipo', 0, 40),
(43, 'S/P', 'S/A', 'S/A', 'No tiene equipo', 0, 41),
(44, 'S/P', 'S/A', 'S/A', 'No tiene equipo', 0, 42),
(45, 'S/P', 'S/A', 'Windows 11 Pro', 'AMD Ryzen 5\r\nRAM: 16GB\r\nDD: 224GB', 0, 43),
(46, '192.168.0.117', 'S/A', 'S/A', 'S/A', 0, 44),
(47, '192.168.42.120', 'S/A', 'S/A', 'AMD Ryzen 5\r\nRAM:16GB\r\nDD: 224GB', 0, 45),
(48, 'S/P', 'S/A', 'Windows 10 Pro', 'AMD Ryzen 5\r\nRAM: 16GB\r\nDD: 2TB', 0, 46),
(49, 'S/P', 'S/A', 'MacBoock 10.14.6', 'Intel Core i5\r\nRAM: 4GB\r\nDD: 121GB', 0, 47),
(50, 'S/P', 'S/A', 'MacBoock 10.11.5', 'Intel Core i5\r\nRAM: 4GB\r\nDD: 121GB', 0, 48),
(51, 'S/P', 'S/A', 'Windows 10 Pro', 'Intel Core i7\r\nRAM: 16GB\r\nDD: 2TB', 0, 49),
(52, 'S/P', 'S/A', 'Windows 10  Pro Education', 'Intel Core i5\r\nRAM: 16GB\r\nDD: 238GB', 0, 50),
(53, 'S/P', 'S/A', 'Windows 10  Pro Education', 'Intel Core i5\r\nRAM: 16GB\r\nDD: 238GB', 0, 51),
(54, 'S/P', 'S/A', 'Windows 10  Pro Education', 'Intel Core i5\r\nRAM: 16GB\r\nDD: 235GB', 0, 52),
(55, 'S/P', 'S/A', 'Windows 10  Pro', 'AMD Ryzen 7\r\nRAM:16GB\r\nDD:234GB', 0, 53),
(56, 'S/P', 'S/A', 'Windows 11 Pro', 'AMD Ryzen 5\r\nRAM: 16GB\r\nDD: 1TB', 0, 54),
(57, 'S/P', 'S/A', 'Windows 7', 'Intel core i7\r\nRAM: 8GB\r\nDD: 1TB', 0, 55),
(58, 'S/P', 'S/A', 'Windows 10 Pro', 'AMD Ryzen 5\r\nRAM: 16GB\r\nDD: 1TB', 0, 56),
(59, 'S/P', 'S/A', 'Windows 10 Pro', 'AMD Ryzen 5 5600\r\nRAM: 16GB\r\nDD: 1TB', 0, 57),
(60, 'S/P', 'S/A', 'Windows 10 Pro', 'AMD Ryzen 5 5600\r\nRAM: 16GB\r\nDD: 1TB', 0, 58),
(61, 'S/P', 'S/A', 'Windows 11 Pro', 'AMD Ryzen 5 5600\r\nRAM: 16GB\r\nDD: 1TB', 0, 59),
(62, 'S/P', 'S/A', 'Windows 10 Pro', 'Intel Core i7\r\nRAM: 8GB\r\nDD: 239GB', 0, 60),
(63, 'S/P', 'S/A', 'Windows 11 Pro', 'AMD Ryzen 7\r\nRAM: 16GB\r\nDD: 1TB', 0, 61),
(64, 'S/P', 'S/A', 'S/A', 'No tiene equipo', 0, 62),
(65, 'S/P', 'S/A', 'MAC 10.13.6', 'Intel Core i5\r\nRAM: 8GB\r\nDD: 1TB', 0, 63),
(66, 'S/P', 'S/A', 'Windows 11 Pro', 'AMD Ryzen 5 5600\r\nRAM: 16GB\r\nDD: 1TB', 0, 64),
(67, 'S/P', 'S/A', 'Windows 10 Pro', 'Intel Core i7 6700\r\nRAM: 32GB\r\nDD: 477GB', 0, 65),
(68, 'S/P', 'S/A', 'MAC 10.13.6', 'Intel Core i5\r\nRAM: 8GB\r\nDD: 1TB', 0, 66),
(69, 'S/P', 'S/A', 'Windows 11 Pro', 'AMD Ryzen 5 5600\r\nRAM: 16GB\r\nDD: 1TB', 0, 67),
(70, 'S/P', 'S/A', 'Windows 8 Pro', 'Intel Pentium\r\nRAM: 2.50GB\r\nDD: 149GB', 0, 68),
(71, 'S/P', 'S/A', 'Windows 10  Pro', 'Intel Core i7\r\nRAM: 16GB\r\nDD: 2TB', 0, 69),
(72, 'S/P', 'S/A', 'Windows 10 Pro', 'Intel Core i7\r\nRAM: 16GB\r\nDD: 500GB', 0, 70),
(73, 'S/P', 'S/A', 'S/A', 'AMD Ryzen 5 4600\r\nRAM: 16GB\r\nDD: 224GB', 0, 25);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `email`, `password`) VALUES
(1, 'servicioui@gmail.com', '123456'),
(2, 'vhernandez@gmail.com', '123456'),
(3, 'leoanzures@gmail.com', '123456'),
(4, '@aditech2025@gmail.com', '123456');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD PRIMARY KEY (`id_empleado`);

--
-- Indices de la tabla `equipo`
--
ALTER TABLE `equipo`
  ADD PRIMARY KEY (`id_equipo`),
  ADD KEY `fk_id_empledo` (`id_empleado`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `empleado`
--
ALTER TABLE `empleado`
  MODIFY `id_empleado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=71;

--
-- AUTO_INCREMENT de la tabla `equipo`
--
ALTER TABLE `equipo`
  MODIFY `id_equipo` int(150) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `equipo`
--
ALTER TABLE `equipo`
  ADD CONSTRAINT `fk_id_empledo` FOREIGN KEY (`id_empleado`) REFERENCES `empleado` (`id_empleado`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
