-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Servidor: sql211.byetcluster.com
-- Tiempo de generación: 26-09-2025 a las 10:30:37
-- Versión del servidor: 11.4.7-MariaDB
-- Versión de PHP: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `if0_39865571_TecnoMundo_SA`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `BOLETA`
--

CREATE TABLE `BOLETA` (
  `NUM_BOLETA` char(6) DEFAULT NULL,
  `FECHA_EMI` date DEFAULT NULL,
  `ID_CLIENTE` char(6) DEFAULT NULL,
  `COD_EMPLE` char(6) DEFAULT NULL,
  `ESTADO_BOLETA` varchar(20) DEFAULT NULL,
  `TOTAL` decimal(10,2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `CARGOS`
--

CREATE TABLE `CARGOS` (
  `COD_CARGO` char(6) DEFAULT NULL,
  `NOMBRE_CARGO` varchar(100) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `CATEGORIAS`
--

CREATE TABLE `CATEGORIAS` (
  `COD_CATE` char(6) DEFAULT NULL,
  `NOMBRE` varchar(100) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `CLIENTE`
--

CREATE TABLE `CLIENTE` (
  `ID_CLIENTE` char(6) DEFAULT NULL,
  `Nombres` varchar(100) DEFAULT NULL,
  `Apellidos` varchar(100) DEFAULT NULL,
  `Direccion` varchar(100) DEFAULT NULL,
  `Fono` char(9) DEFAULT NULL,
  `Email` varchar(50) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `CLIENTE_DIRECCION`
--

CREATE TABLE `CLIENTE_DIRECCION` (
  `ID_CLIENTE` char(6) DEFAULT NULL,
  `ID_DIREC` char(6) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `DETALLEBOLETA`
--

CREATE TABLE `DETALLEBOLETA` (
  `NUM_BOLETA` char(6) DEFAULT NULL,
  `ID_PRODUCTO` char(6) DEFAULT NULL,
  `CANTIDAD` int(11) DEFAULT NULL,
  `IMPORTE` decimal(10,2) DEFAULT NULL,
  `IGV` decimal(5,2) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `DIRECCION`
--

CREATE TABLE `DIRECCION` (
  `ID_DIREC` char(6) DEFAULT NULL,
  `Departamento` varchar(50) DEFAULT NULL,
  `Nombre_Distrito` varchar(20) DEFAULT NULL,
  `Provincia` varchar(20) DEFAULT NULL,
  `Detalle_Direccion` varchar(100) DEFAULT NULL,
  `Referencia` varchar(100) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `EMPLEADO`
--

CREATE TABLE `EMPLEADO` (
  `COD_EMPLE` char(6) DEFAULT NULL,
  `Nombres` varchar(100) DEFAULT NULL,
  `Apellidos` varchar(100) DEFAULT NULL,
  `DNI_EMPLE` char(8) DEFAULT NULL,
  `Direccion` varchar(100) DEFAULT NULL,
  `Estado_Civil` varchar(20) DEFAULT NULL,
  `Nivel_Educa` varchar(50) DEFAULT NULL,
  `Telefono` char(9) DEFAULT NULL,
  `Email` varchar(50) DEFAULT NULL,
  `Sueldo_Basico` decimal(10,2) DEFAULT NULL,
  `Fecha_Ingreso` date DEFAULT NULL,
  `COD_CARGO` char(6) DEFAULT NULL,
  `ID_SEDE` char(6) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `PRODUCTO`
--

CREATE TABLE `PRODUCTO` (
  `ID_PRODUCTO` char(6) DEFAULT NULL,
  `DESCRIPCION` varchar(100) DEFAULT NULL,
  `PRECIO_VENTA` decimal(10,2) DEFAULT NULL,
  `STOCK_MINIMO` int(11) DEFAULT NULL,
  `STOCK_ACTUAL` int(11) DEFAULT NULL,
  `COD_CATE` char(6) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `SEDE`
--

CREATE TABLE `SEDE` (
  `COD_SEDE` char(6) DEFAULT NULL,
  `Nombre_Sede` varchar(100) DEFAULT NULL,
  `ID_DIREC` char(6) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `BOLETA`
--
ALTER TABLE `BOLETA`
  ADD KEY `NUM_BOLETA` (`NUM_BOLETA`);

--
-- Indices de la tabla `CLIENTE`
--
ALTER TABLE `CLIENTE`
  ADD KEY `ID_CLIENTE` (`ID_CLIENTE`);

--
-- Indices de la tabla `CLIENTE_DIRECCION`
--
ALTER TABLE `CLIENTE_DIRECCION`
  ADD KEY `ID_CLIENTE` (`ID_CLIENTE`),
  ADD KEY `ID_DIREC` (`ID_DIREC`);

--
-- Indices de la tabla `EMPLEADO`
--
ALTER TABLE `EMPLEADO`
  ADD KEY `COD_CARGO` (`COD_CARGO`),
  ADD KEY `ID_SEDE` (`ID_SEDE`),
  ADD KEY `COD_EMPLE` (`COD_EMPLE`);

--
-- Indices de la tabla `PRODUCTO`
--
ALTER TABLE `PRODUCTO`
  ADD KEY `ID_PRODUCTO` (`ID_PRODUCTO`),
  ADD KEY `COD_CATE` (`COD_CATE`);

--
-- Indices de la tabla `SEDE`
--
ALTER TABLE `SEDE`
  ADD KEY `ID_DIREC` (`ID_DIREC`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
