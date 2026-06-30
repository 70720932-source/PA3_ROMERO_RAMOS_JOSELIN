-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 30-06-2026 a las 06:09:29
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
-- Base de datos: `uc_academico`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cursos`
--

CREATE TABLE `cursos` (
  `id` int(11) NOT NULL,
  `codigo` varchar(10) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `creditos` int(11) NOT NULL,
  `docente` varchar(150) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cursos`
--

INSERT INTO `cursos` (`id`, `codigo`, `nombre`, `creditos`, `docente`, `created_at`) VALUES
(1, 'CUR001', 'Calculo Diferencial', 4, 'Ig. Rocio Maria Gallardo', '2026-06-28 11:17:56'),
(2, 'CUR002', 'Matemática Superior', 4, 'Ig. Jesus Mauro Ruiz', '2026-06-28 11:17:56'),
(3, 'CUR003', 'Programación Orientada a Objetos', 4, 'Ig. Luis Carlos De la Cruz', '2026-06-28 11:17:56'),
(4, 'CUR004', 'Matemática Discreta', 3, 'Ig. Rodolfo Juan Rios', '2026-06-28 11:17:56'),
(5, 'CUR005', 'Algelbra lineal y Geometria Analitica', 3, 'Ig. Sara Dalila Rincon', '2026-06-28 11:17:56');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estudiantes`
--

CREATE TABLE `estudiantes` (
  `id` int(11) NOT NULL,
  `codigo` varchar(10) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `correo` varchar(150) NOT NULL,
  `carrera` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `estudiantes`
--

INSERT INTO `estudiantes` (`id`, `codigo`, `nombres`, `apellidos`, `correo`, `carrera`, `created_at`) VALUES
(1, 'UC001', 'Jesus Diaz', 'Diaz Arquinigo', 'jesusdiazarquinigo@gmail.com', 'mecanica automotriz', '2026-06-28 11:17:56'),
(2, 'UC002', 'Luisa Reyna', 'Ramos Rosario', 'luisaramos@gmail.com', 'ingenieria ambiental', '2026-06-28 11:17:56'),
(3, 'UC003', 'Juan Trifilo', 'Romero Roca', 'juanrocaromero@gmail.com', 'Negocios Internacionales', '2026-06-28 11:17:56'),
(4, 'UC004', 'Mia Alessia', 'Diaz Trujillo', 'miaalessia@gmail.com', 'Derecho', '2026-06-28 11:17:56'),
(5, 'UC005', 'Jonathan Angel', 'Romero Ramos', 'romeroramosangel@gmail.com', 'Ingenieria de sistemas', '2026-06-28 11:17:56'),
(10, 'UC010', 'Rolando Rigoberto', 'Cerda Proleon', 'rolacerda@gmail.com', 'Negocios Internacionales', '2026-06-28 13:48:19'),
(11, 'UC999', 'Thania Esperanza', 'Diaz Arquinigo', 'saul@uc.com', 'Gastronomia', '2026-06-28 14:04:57'),
(12, 'UC1000', 'Wacson ', 'Diaz Arquinigo', 'diazarquinigo@gmail.com', 'Arquitectura', '2026-06-28 14:10:38'),
(13, 'UC12000', 'Joselin Brigite', 'Romero Ramos', 'brigiteromeroramos@gmail.com', 'Ingenieria de sistemas e informatica', '2026-06-28 14:34:35');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cursos`
--
ALTER TABLE `cursos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

--
-- Indices de la tabla `estudiantes`
--
ALTER TABLE `estudiantes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cursos`
--
ALTER TABLE `cursos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `estudiantes`
--
ALTER TABLE `estudiantes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
