-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 28-08-2026 a las 12:52:27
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
-- Base de datos: `inventario_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `equipos`
--

CREATE TABLE `equipos` (
  `id` int(11) NOT NULL,
  `codigo_activo` varchar(20) NOT NULL,
  `nombre_equipo` varchar(100) NOT NULL,
  `categoria` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_estimado` decimal(10,2) NOT NULL,
  `estado` varchar(20) NOT NULL,
  `fecha_ingreso` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `equipos`
--

INSERT INTO `equipos` (`id`, `codigo_activo`, `nombre_equipo`, `categoria`, `cantidad`, `precio_estimado`, `estado`, `fecha_ingreso`) VALUES
(3, '50', 'laptop', 'Redes', 30, 1234.56, 'Disponible', '2026-08-28'),
(6, '100', 'PEPE', 'Mobiliario', 40, 60.55, 'En Reparacion', '2026-08-28'),
(8, '1', 'tablet', 'Hardware', 1, 90.50, 'Disponible', '2026-08-28'),
(9, '30', 'hoja', 'Periféricos', 5, 10.25, 'Dado de Baja', '2026-08-28'),
(11, '10', 'paloma', 'Telecomunicaciones', 5, 1.00, 'En Reparacion', '2026-08-28');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `equipos`
--
ALTER TABLE `equipos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo_activo` (`codigo_activo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `equipos`
--
ALTER TABLE `equipos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
