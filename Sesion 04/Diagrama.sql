CREATE TABLE `CLIENTE` (
  `ID_CLIENTE` char(6),
  `Nombres` varchar(100),
  `Apellidos` varchar(100),
  `Direccion` varchar(100),
  `Fono` char(9),
  `Email` varchar(50)
);

CREATE TABLE `DIRECCION` (
  `ID_DIREC` char(6),
  `Departamento` varchar(50),
  `Nombre_Distrito` varchar(20),
  `Provincia` varchar(20),
  `Detalle_Direccion` varchar(100),
  `Referencia` varchar(100)
);

CREATE TABLE `CLIENTE_DIRECCION` (
  `ID_CLIENTE` char(6),
  `ID_DIREC` char(6)
);

CREATE TABLE `EMPLEADO` (
  `COD_EMPLE` char(6),
  `Nombres` varchar(100),
  `Apellidos` varchar(100),
  `DNI_EMPLE` char(8),
  `Direccion` varchar(100),
  `Estado_Civil` varchar(20),
  `Nivel_Educa` varchar(50),
  `Telefono` char(9),
  `Email` varchar(50),
  `Sueldo_Basico` decimal(10,2),
  `Fecha_Ingreso` date,
  `COD_CARGO` char(6),
  `ID_SEDE` char(6)
);

CREATE TABLE `CARGOS` (
  `COD_CARGO` char(6),
  `NOMBRE_CARGO` varchar(100)
);

CREATE TABLE `BOLETA` (
  `NUM_BOLETA` char(6),
  `FECHA_EMI` date,
  `ID_CLIENTE` char(6),
  `COD_EMPLE` char(6),
  `ESTADO_BOLETA` varchar(20),
  `TOTAL` decimal(10,2)
);

CREATE TABLE `DETALLEBOLETA` (
  `NUM_BOLETA` char(6),
  `ID_PRODUCTO` char(6),
  `CANTIDAD` int,
  `IMPORTE` decimal(10,2),
  `IGV` decimal(5,2)
);

CREATE TABLE `PRODUCTO` (
  `ID_PRODUCTO` char(6),
  `DESCRIPCION` varchar(100),
  `PRECIO_VENTA` decimal(10,2),
  `STOCK_MINIMO` int,
  `STOCK_ACTUAL` int,
  `COD_CATE` char(6)
);

CREATE TABLE `CATEGORIAS` (
  `COD_CATE` char(6),
  `NOMBRE` varchar(100)
);

CREATE TABLE `SEDE` (
  `COD_SEDE` char(6),
  `Nombre_Sede` varchar(100),
  `ID_DIREC` char(6)
);

ALTER TABLE `CLIENTE_DIRECCION` ADD FOREIGN KEY (`ID_CLIENTE`) REFERENCES `CLIENTE` (`ID_CLIENTE`);

ALTER TABLE `CLIENTE_DIRECCION` ADD FOREIGN KEY (`ID_DIREC`) REFERENCES `DIRECCION` (`ID_DIREC`);

ALTER TABLE `EMPLEADO` ADD FOREIGN KEY (`COD_CARGO`) REFERENCES `CARGOS` (`COD_CARGO`);

ALTER TABLE `EMPLEADO` ADD FOREIGN KEY (`ID_SEDE`) REFERENCES `SEDE` (`COD_SEDE`);

ALTER TABLE `CLIENTE` ADD FOREIGN KEY (`ID_CLIENTE`) REFERENCES `BOLETA` (`ID_CLIENTE`);

ALTER TABLE `EMPLEADO` ADD FOREIGN KEY (`COD_EMPLE`) REFERENCES `BOLETA` (`COD_EMPLE`);

ALTER TABLE `BOLETA` ADD FOREIGN KEY (`NUM_BOLETA`) REFERENCES `DETALLEBOLETA` (`NUM_BOLETA`);

ALTER TABLE `PRODUCTO` ADD FOREIGN KEY (`ID_PRODUCTO`) REFERENCES `DETALLEBOLETA` (`ID_PRODUCTO`);

ALTER TABLE `PRODUCTO` ADD FOREIGN KEY (`COD_CATE`) REFERENCES `CATEGORIAS` (`COD_CATE`);

ALTER TABLE `SEDE` ADD FOREIGN KEY (`ID_DIREC`) REFERENCES `DIRECCION` (`ID_DIREC`);
