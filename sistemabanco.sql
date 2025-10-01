-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3307
-- Tiempo de generación: 01-10-2025 a las 06:31:57
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `sistemabanco`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `DocIDCli` int(10) NOT NULL,
  `NumCli` int(15) NOT NULL,
  `ApeCli` varchar(50) NOT NULL,
  `CiudCli` varchar(50) NOT NULL,
  `CeluCli` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`DocIDCli`, `NumCli`, `ApeCli`, `CiudCli`, `CeluCli`) VALUES
(12, 1, 'Santiago Vasquez', 'Veracruz', 2031561230),
(13, 2, 'Sanjuan Martinez', 'Tlaxiaco', 1034568569),
(14, 3, 'Lopez Lita', 'Miami', 2017895236),
(15, 4, 'Lopez Reyes', 'Huajuapan', 1238569741),
(16, 5, 'Reyes Salazar', 'Tlaxiaco', 1034568569);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuentas`
--

CREATE TABLE `cuentas` (
  `NumCta` int(10) NOT NULL,
  `SaldoCta` int(15) NOT NULL,
  `DocIDCli01` int(15) NOT NULL,
  `DirCli` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci;

--
-- Volcado de datos para la tabla `cuentas`
--

INSERT INTO `cuentas` (`NumCta`, `SaldoCta`, `DocIDCli01`, `DirCli`) VALUES
(123456, 1200, 14, 'Miami'),
(456852, 3200, 13, 'Tlaxiaco'),
(741258, 1000, 15, 'Huajuapan'),
(789520, 5200, 16, 'Tlaxiaco'),
(951263, 2400, 12, 'Veracruz');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`DocIDCli`);

--
-- Indices de la tabla `cuentas`
--
ALTER TABLE `cuentas`
  ADD PRIMARY KEY (`NumCta`),
  ADD KEY `DocIDCli01` (`DocIDCli01`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cuentas`
--
ALTER TABLE `cuentas`
  ADD CONSTRAINT `cuentas_ibfk_1` FOREIGN KEY (`DocIDCli01`) REFERENCES `clientes` (`DocIDCli`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
