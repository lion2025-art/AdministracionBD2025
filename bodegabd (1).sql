-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 04-09-2025 a las 11:50:36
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
-- Base de datos: `bodegabd`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `idFactura` int(11) NOT NULL,
  `Nombre` varchar(45) NOT NULL,
  `Direccion` varchar(45) NOT NULL,
  `Telefono` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`idFactura`, `Nombre`, `Direccion`, `Telefono`) VALUES
(1, 'Juan Pérez', 'Av. Los Álamos 123', '987654321'),
(2, 'María López', 'Jr. Las Flores 456', '956874123'),
(3, 'Carlos Ramírez', 'Av. San Martín 789', '945612378'),
(4, 'Lucía Torres', 'Calle Los Olivos 321', '912345678'),
(5, 'Pedro Gómez', 'Av. Grau 654', '934567890'),
(6, 'Ana Fernández', 'Jr. Independencia 876', '923456781'),
(7, 'José Castillo', 'Av. Universitaria 147', '956123478'),
(8, 'Rosa Vargas', 'Calle Primavera 258', '978654123'),
(9, 'Miguel Sánchez', 'Av. La Marina 369', '965478123'),
(10, 'Carmen Rojas', 'Jr. Amazonas 741', '912478965'),
(11, 'Luis Medina', 'Av. Los Próceres 852', '987412356'),
(12, 'Elena Morales', 'Calle Central 963', '956789123'),
(13, 'Ricardo Herrera', 'Jr. Ayacucho 159', '934125678'),
(14, 'Patricia Cruz', 'Av. Perú 357', '945612789'),
(15, 'Andrés Díaz', 'Jr. Huancayo 951', '912789456'),
(16, 'Sofía Chávez', 'Calle Sol 753', '923478561'),
(17, 'Fernando Aguilar', 'Av. La Paz 159', '956874231'),
(18, 'Gabriela Ramos', 'Jr. Tacna 357', '978123654'),
(19, 'Raúl Delgado', 'Calle Lima 951', '965789321'),
(20, 'Marta Jiménez', 'Av. Bolívar 753', '912365478'),
(21, 'Héctor Silva', 'Calle Unión 852', '987456321'),
(22, 'Claudia Romero', 'Av. Los Cedros 951', '956321478'),
(23, 'Jorge Navarro', 'Jr. Los Pinos 753', '945789123'),
(24, 'Isabel Campos', 'Av. Túpac Amaru 159', '912456987'),
(25, 'Daniel Flores', 'Calle Los Rosales 357', '934512678'),
(26, 'Paola Soto', 'Jr. Cusco 654', '965123478'),
(27, 'Álvaro Peña', 'Av. Angamos 741', '978231654'),
(28, 'Silvia Cornejo', 'Calle Los Sauces 147', '923654789'),
(29, 'Mario Gutiérrez', 'Av. Javier Prado 369', '956478321'),
(30, 'Natalia Cabrera', 'Jr. Bolívar 258', '934789123'),
(31, 'Óscar Lozano', 'Calle Libertad 753', '945321987'),
(32, 'Teresa Castro', 'Av. Arica 951', '912345987'),
(33, 'Víctor Paredes', 'Jr. San Pedro 357', '987321654'),
(34, 'Inés Fuentes', 'Av. Miraflores 147', '923789456'),
(35, 'Rodrigo Vega', 'Calle Colón 852', '965478231'),
(36, 'Julia Molina', 'Av. Primavera 753', '956987123'),
(37, 'Hernán Bravo', 'Jr. Lima 951', '978456321'),
(38, 'Rocío Herrera', 'Calle San Juan 159', '912789123'),
(39, 'Santiago Palacios', 'Av. Los Álamos 357', '945123789'),
(40, 'Mónica Arias', 'Jr. Callao 258', '987654123'),
(41, 'Fabián Ramos', 'Calle Grau 741', '956147258'),
(42, 'Beatriz Ortiz', 'Av. América 369', '934258147'),
(43, 'Cristian León', 'Calle Perú 753', '923147589'),
(44, 'Diana Cabrera', 'Av. Arequipa 951', '965214378'),
(45, 'Gustavo Rivas', 'Calle San Miguel 654', '978369214'),
(46, 'Florencia Torres', 'Jr. Trujillo 852', '912478321'),
(47, 'Martín Castro', 'Av. Huancayo 159', '987231456'),
(48, 'Angela Espinoza', 'Calle Cuzco 753', '956987321'),
(49, 'Edgar Castillo', 'Jr. Tarma 951', '934512789'),
(50, 'Pilar Villanueva', 'Av. Piura 147', '923456987'),
(51, 'Alfonso Rojas', 'Calle Amazonas 357', '978214365'),
(52, 'Yesenia Campos', 'Av. Libertad 852', '965987123'),
(53, 'Hugo Méndez', 'Calle Los Olivos 741', '945321654'),
(54, 'Laura Jiménez', 'Jr. Tacna 258', '912365789'),
(55, 'Ramiro Salazar', 'Av. Cusco 951', '987456987'),
(56, 'Elvira Suárez', 'Calle Central 753', '956321987'),
(57, 'Tomás Quispe', 'Av. San Borja 147', '923654321'),
(58, 'Liliana Pacheco', 'Jr. Amazonas 852', '965789456'),
(59, 'Arturo Medina', 'Av. La Victoria 951', '978456987'),
(60, 'Sara Valdez', 'Calle Arequipa 159', '945987321'),
(61, 'Manuel Ortega', 'Jr. Independencia 357', '912789654'),
(62, 'Gloria Díaz', 'Av. Miraflores 741', '987321987'),
(63, 'Adrián Torres', 'Calle San Isidro 753', '956478987'),
(64, 'Pamela Ruiz', 'Av. Santa Anita 258', '923987456'),
(65, 'Esteban Cárdenas', 'Jr. Breña 951', '965741258'),
(66, 'Carolina Castro', 'Calle Surco 147', '978951357'),
(67, 'Felipe Lozano', 'Av. Ate 753', '987951123'),
(68, 'Sandra Palomino', 'Jr. San Luis 852', '956789654'),
(69, 'Javier Olivares', 'Av. Ceres 951', '934789456'),
(70, 'Milagros Delgado', 'Calle Pachacamac 741', '912951357'),
(71, 'Sebastián Torres', 'Av. La Molina 753', '965951741'),
(72, 'Verónica Silva', 'Jr. Vitarte 852', '978654987'),
(73, 'Renato Muñoz', 'Calle Rimac 159', '945951852'),
(74, 'Fiorella Chávez', 'Av. Villa El Salvador 951', '987654789'),
(75, 'Iván Ramos', 'Calle Comas 357', '956951753'),
(76, 'Nathaly Gamboa', 'Av. San Juan 741', '923951456'),
(77, 'Cristóbal Guzmán', 'Calle Carabayllo 753', '965753951'),
(78, 'Lorena Vargas', 'Av. Callao 852', '978357951'),
(79, 'Diego Fernández', 'Jr. Chosica 951', '912357951'),
(80, 'Marcela Flores', 'Calle Los Laureles 147', '987159753'),
(81, 'Ángel Morales', 'Av. Santa Clara 753', '956357159'),
(82, 'Ruth Navarro', 'Calle Huaycán 852', '934159357'),
(83, 'Mauricio Ponce', 'Av. Cajamarca 951', '965159357');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalles`
--

CREATE TABLE `detalles` (
  `idDetalls` int(11) NOT NULL,
  `idFactura` int(11) NOT NULL,
  `idProductos` int(11) NOT NULL,
  `Cantidad` int(11) NOT NULL,
  `Total` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalles`
--

INSERT INTO `detalles` (`idDetalls`, `idFactura`, `idProductos`, `Cantidad`, `Total`) VALUES
(1, 1, 5, 2, 2200),
(2, 1, 10, 1, 321),
(3, 1, 15, 3, 690),
(4, 1, 20, 1, 75),
(5, 2, 1, 1, 2500),
(6, 2, 7, 2, 190),
(7, 2, 18, 4, 720),
(8, 2, 25, 1, 100),
(9, 3, 3, 3, 360),
(10, 3, 8, 1, 150),
(11, 3, 12, 1, 890),
(12, 3, 28, 2, 450),
(13, 4, 2, 1, 46),
(14, 4, 6, 2, 1341),
(15, 4, 14, 1, 140),
(16, 4, 30, 1, 80),
(17, 5, 4, 2, 1562),
(18, 5, 9, 4, 140),
(19, 5, 16, 1, 1850),
(20, 5, 32, 1, 200),
(21, 6, 11, 2, 420),
(22, 6, 19, 1, 120),
(23, 6, 21, 3, 270),
(24, 6, 35, 2, 180),
(25, 7, 13, 1, 651),
(26, 7, 22, 2, 60),
(27, 7, 26, 3, 450),
(28, 7, 38, 1, 300),
(29, 8, 17, 2, 700),
(30, 8, 23, 1, 180),
(31, 8, 29, 2, 260),
(32, 8, 40, 1, 75),
(33, 9, 24, 3, 210),
(34, 9, 27, 1, 220),
(35, 9, 33, 2, 280),
(36, 9, 44, 1, 150),
(37, 10, 31, 4, 360),
(38, 10, 36, 2, 190),
(39, 10, 42, 1, 90),
(40, 10, 48, 1, 110);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `factura`
--

CREATE TABLE `factura` (
  `idFactura` int(11) NOT NULL,
  `idCliente` int(11) NOT NULL,
  `Fecha` date NOT NULL,
  `Total` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `factura`
--

INSERT INTO `factura` (`idFactura`, `idCliente`, `Fecha`, `Total`) VALUES
(1, 1, '2024-01-05', 251),
(2, 2, '2024-01-06', 120),
(3, 3, '2024-01-07', 981),
(4, 4, '2024-01-08', 310),
(5, 5, '2024-01-09', 4500),
(6, 6, '2024-01-10', 150),
(7, 7, '2024-01-11', 280),
(8, 8, '2024-01-12', 721),
(9, 9, '2024-01-13', 65),
(10, 10, '2024-01-14', 540),
(11, 11, '2024-01-15', 1250),
(12, 12, '2024-01-16', 390),
(13, 13, '2024-01-17', 870),
(14, 14, '2024-01-18', 1500),
(15, 15, '2024-01-19', 80),
(16, 16, '2024-01-20', 220),
(17, 17, '2024-01-21', 511),
(18, 18, '2024-01-22', 345),
(19, 19, '2024-01-23', 1980),
(20, 20, '2024-01-24', 670),
(21, 21, '2024-01-25', 830),
(22, 22, '2024-01-26', 105),
(23, 23, '2024-01-27', 76),
(24, 24, '2024-01-28', 312),
(25, 25, '2024-01-29', 200),
(26, 26, '2024-01-30', 650),
(27, 27, '2024-02-01', 2200),
(28, 28, '2024-02-02', 145),
(29, 29, '2024-02-03', 331),
(30, 30, '2024-02-04', 560),
(31, 31, '2024-02-05', 80),
(32, 32, '2024-02-06', 1020),
(33, 33, '2024-02-07', 640),
(34, 34, '2024-02-08', 741),
(35, 35, '2024-02-09', 120),
(36, 36, '2024-02-10', 315),
(37, 37, '2024-02-11', 920),
(38, 38, '2024-02-12', 151),
(39, 39, '2024-02-13', 2150),
(40, 40, '2024-02-14', 185),
(41, 41, '2024-02-15', 700),
(42, 42, '2024-02-16', 210),
(43, 43, '2024-02-17', 80),
(44, 44, '2024-02-18', 305),
(45, 45, '2024-02-19', 1900),
(46, 46, '2024-02-20', 280),
(47, 47, '2024-02-21', 870),
(48, 48, '2024-02-22', 196),
(49, 49, '2024-02-23', 450),
(50, 50, '2024-02-24', 1300),
(51, 51, '2024-02-25', 200),
(52, 52, '2024-02-26', 350),
(53, 53, '2024-02-27', 480),
(54, 54, '2024-02-28', 275),
(55, 55, '2024-03-01', 90),
(56, 56, '2024-03-02', 630),
(57, 57, '2024-03-03', 420),
(58, 58, '2024-03-04', 1550),
(59, 59, '2024-03-05', 275),
(60, 60, '2024-03-06', 310),
(61, 61, '2024-03-07', 640),
(62, 62, '2024-03-08', 240),
(63, 63, '2024-03-09', 980),
(64, 64, '2024-03-10', 175),
(65, 65, '2024-03-11', 1280),
(66, 66, '2024-03-12', 335),
(67, 67, '2024-03-13', 215),
(68, 68, '2024-03-14', 670),
(69, 69, '2024-03-15', 150),
(70, 70, '2024-03-16', 2500),
(71, 71, '2024-03-17', 300),
(72, 72, '2024-03-18', 490),
(73, 73, '2024-03-19', 1050),
(74, 74, '2024-03-20', 210),
(75, 75, '2024-03-21', 590),
(76, 76, '2024-03-22', 350),
(77, 77, '2024-03-23', 875),
(78, 78, '2024-03-24', 1990),
(79, 79, '2024-03-25', 440),
(80, 80, '2024-03-26', 360);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `IdProductos` int(11) NOT NULL,
  `PrecioVentas` decimal(10,0) NOT NULL,
  `Nombre` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`IdProductos`, `PrecioVentas`, `Nombre`) VALUES
(1, 2500, 'Laptop Lenovo'),
(2, 46, 'Mouse inalámbrico'),
(3, 120, 'Teclado mecánico'),
(4, 781, 'Monitor Samsung 24\"'),
(5, 1100, 'Smartphone Xiaomi'),
(6, 670, 'Impresora HP'),
(7, 95, 'Cargador portátil'),
(8, 150, 'Auriculares Bluetooth'),
(9, 35, 'Memoria USB 32GB'),
(10, 321, 'Disco Duro 1TB'),
(11, 210, 'Cámara Web Logitech'),
(12, 890, 'Silla ergonómica'),
(13, 651, 'Escritorio de oficina'),
(14, 140, 'Mochila para laptop'),
(15, 230, 'Parlante portátil JBL'),
(16, 1850, 'Televisor LG 50\"'),
(17, 350, 'Zapatillas deportivas'),
(18, 180, 'Polera Adidas'),
(19, 120, 'Camiseta Nike'),
(20, 75, 'Gorra Puma'),
(21, 2100, 'Refrigeradora Samsung'),
(22, 1350, 'Cocina Mabe 4 hornillas'),
(23, 280, 'Licuadora Oster'),
(24, 450, 'Microondas LG'),
(25, 90, 'Hervidor eléctrico'),
(26, 180, 'Olla arrocera'),
(27, 250, 'Ventilador de pie'),
(28, 370, 'Aspiradora portátil'),
(29, 160, 'Plancha a vapor'),
(30, 1250, 'Colchón ortopédico'),
(31, 210, 'Juego de sábanas'),
(32, 95, 'Toallas de baño'),
(33, 180, 'Cortinas decorativas'),
(34, 1450, 'Ropero de madera'),
(35, 300, 'Zapatero metálico'),
(36, 1200, 'Mesa de comedor'),
(37, 980, 'Juego de sillas'),
(38, 1850, 'Sofá de 3 cuerpos'),
(39, 500, 'Alfombra decorativa'),
(40, 780, 'Guitarra acústica'),
(41, 2400, 'Batería musical'),
(42, 650, 'Micrófono Shure'),
(43, 1800, 'Teclado Yamaha'),
(44, 1300, 'Violín clásico'),
(45, 2100, 'Bocina profesional'),
(46, 3500, 'Consola DJ'),
(47, 120, 'Libro programación Java'),
(48, 95, 'Libro de matemáticas'),
(49, 85, 'Diccionario inglés-español'),
(50, 45, 'Agenda 2025'),
(51, 18, 'Cuaderno universitario'),
(52, 55, 'Lapicero Parker'),
(53, 75, 'Caja de colores Faber'),
(54, 10, 'Corrector líquido'),
(55, 8, 'Regla 30 cm'),
(56, 25, 'Cartuchera escolar'),
(57, 32, 'Arroz 5kg'),
(58, 30, 'Azúcar 5kg'),
(59, 19, 'Aceite vegetal 1L'),
(60, 5, 'Leche evaporada'),
(61, 15, 'Cereal en hojuelas'),
(62, 9, 'Galletas de chocolate'),
(63, 6, 'Refresco en polvo'),
(64, 22, 'Café instantáneo'),
(65, 12, 'Té en bolsitas'),
(66, 4, 'Agua mineral 2L'),
(67, 7, 'Cerveza lata 355ml'),
(68, 45, 'Vino tinto botella'),
(69, 210, 'Whisky Johnnie Walker'),
(70, 65, 'Vodka Smirnoff'),
(71, 95, 'Ron Havana Club'),
(72, 150, 'Champagne'),
(73, 25, 'Helado de vainilla 1L'),
(74, 13, 'Yogurt natural 1L'),
(75, 22, 'Queso fresco 500g'),
(76, 18, 'Jamón de pavo 250g'),
(77, 32, 'Salchicha vienesa 1kg'),
(78, 25, 'Pollo entero'),
(79, 45, 'Carne de res 1kg'),
(80, 28, 'Pescado tilapia 1kg'),
(81, 18, 'Huevos de gallina 15u'),
(82, 8, 'Pan de molde'),
(83, 55, 'Torta de chocolate'),
(84, 12, 'Empanadas de carne');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`idFactura`);

--
-- Indices de la tabla `detalles`
--
ALTER TABLE `detalles`
  ADD PRIMARY KEY (`idDetalls`),
  ADD KEY `idFactura` (`idFactura`),
  ADD KEY `idProductos` (`idProductos`);

--
-- Indices de la tabla `factura`
--
ALTER TABLE `factura`
  ADD PRIMARY KEY (`idFactura`),
  ADD KEY `idCliente` (`idCliente`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`IdProductos`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cliente`
--
ALTER TABLE `cliente`
  MODIFY `idFactura` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=84;

--
-- AUTO_INCREMENT de la tabla `detalles`
--
ALTER TABLE `detalles`
  MODIFY `idDetalls` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT de la tabla `factura`
--
ALTER TABLE `factura`
  MODIFY `idFactura` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `IdProductos` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalles`
--
ALTER TABLE `detalles`
  ADD CONSTRAINT `detalles_ibfk_1` FOREIGN KEY (`idProductos`) REFERENCES `productos` (`IdProductos`),
  ADD CONSTRAINT `detalles_ibfk_2` FOREIGN KEY (`idFactura`) REFERENCES `factura` (`idFactura`);

--
-- Filtros para la tabla `factura`
--
ALTER TABLE `factura`
  ADD CONSTRAINT `factura_ibfk_1` FOREIGN KEY (`idFactura`) REFERENCES `cliente` (`idFactura`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
