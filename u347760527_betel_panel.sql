-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 10-04-2026 a las 16:42:57
-- Versión del servidor: 11.8.6-MariaDB-log
-- Versión de PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `u347760527_betel_panel`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `username` varchar(60) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(120) DEFAULT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'admin',
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Volcado de datos para la tabla `admins`
--

INSERT INTO `admins` (`id`, `username`, `password_hash`, `full_name`, `role`, `active`, `created_at`) VALUES
(1, 'admin', '$2y$12$2gBS6AjV/7fHK9QKiIaQbe.6PQG3zBMwXErFCURSpqEp8CFp7cmq2', 'Administrador Betel TV', 'admin', 1, '2026-03-30 00:42:10');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL,
  `actor_admin_id` int(11) DEFAULT NULL,
  `action` varchar(60) NOT NULL,
  `entity_type` varchar(40) NOT NULL,
  `entity_id` int(11) DEFAULT NULL,
  `device_ref_id` int(11) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Volcado de datos para la tabla `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `actor_admin_id`, `action`, `entity_type`, `entity_id`, `device_ref_id`, `details`, `created_at`) VALUES
(1, 1, 'block_device', 'device', 4, 4, 'Dispositivo bloqueado y expulsado del contenido en la siguiente sincronización.', '2026-04-02 23:04:57'),
(2, 1, 'enable_device', 'device', 4, 4, 'Dispositivo habilitado nuevamente.', '2026-04-02 23:05:19'),
(3, 1, 'create_message', 'panel_message', 1, 4, 'Mensaje creado.', '2026-04-02 23:07:17'),
(4, 1, 'delete_message', 'panel_message', 1, 4, 'Mensaje eliminado.', '2026-04-02 23:45:59'),
(5, 1, 'create_message', 'panel_message', 2, 4, 'Mensaje creado y enviado al control remoto.', '2026-04-02 23:46:54'),
(6, 1, 'block_device', 'device', 4, 4, 'Dispositivo bloqueado y expulsado del contenido en la siguiente sincronización.', '2026-04-02 23:47:34'),
(7, 1, 'enable_device', 'device', 4, 4, 'Dispositivo habilitado nuevamente.', '2026-04-02 23:48:16'),
(8, 1, 'delete_message', 'panel_message', 2, 4, 'Mensaje eliminado.', '2026-04-02 23:48:56'),
(9, 1, 'delete_device', 'device', 4, 4, 'Dispositivo eliminado desde panel.', '2026-04-03 12:15:14'),
(10, 1, 'create_device', 'device', 13, 13, 'Cliente / dispositivo creado.', '2026-04-03 12:18:06'),
(11, 1, 'create_assignment', 'assignment', 13, 13, 'Asignación creada.', '2026-04-03 12:18:19'),
(12, 1, 'create_message', 'panel_message', 3, 13, 'Mensaje creado y enviado al control remoto.', '2026-04-03 15:04:06'),
(13, 1, 'delete_message', 'panel_message', 3, 13, 'Mensaje eliminado.', '2026-04-03 15:04:33'),
(14, 1, 'create_message', 'panel_message', 4, NULL, 'Mensaje creado y enviado al control remoto.', '2026-04-03 15:05:30'),
(15, 1, 'delete_message', 'panel_message', 4, NULL, 'Mensaje eliminado.', '2026-04-03 15:05:51'),
(16, 1, 'block_device', 'device', 13, 13, 'Dispositivo bloqueado y expulsado del contenido en la siguiente sincronización.', '2026-04-03 15:06:29'),
(17, 1, 'enable_device', 'device', 13, 13, 'Dispositivo habilitado nuevamente.', '2026-04-03 15:07:00'),
(18, 1, 'delete_device', 'device', 7, 7, 'Dispositivo eliminado desde panel.', '2026-04-03 15:24:32'),
(19, 1, 'create_device', 'device', 14, 14, 'Cliente / dispositivo creado.', '2026-04-03 15:27:19'),
(20, 1, 'create_assignment', 'assignment', 14, 14, 'Asignación creada.', '2026-04-03 15:27:34'),
(21, 1, 'create_message', 'panel_message', 5, 14, 'Mensaje creado y enviado al control remoto.', '2026-04-03 15:28:56'),
(22, 1, 'delete_message', 'panel_message', 5, 14, 'Mensaje eliminado.', '2026-04-03 15:29:18'),
(23, 1, 'delete_device', 'device', 5, 5, 'Dispositivo eliminado desde panel.', '2026-04-03 15:42:39'),
(24, 1, 'update_device', 'device', 13, 13, 'Cliente / dispositivo actualizado.', '2026-04-03 15:43:17'),
(25, 1, 'delete_device', 'device', 6, 6, 'Dispositivo eliminado desde panel.', '2026-04-03 15:43:24'),
(26, 1, 'delete_device', 'device', 8, 8, 'Dispositivo eliminado desde panel.', '2026-04-03 15:43:29'),
(27, 1, 'delete_device', 'device', 12, 12, 'Dispositivo eliminado desde panel.', '2026-04-03 15:43:39'),
(28, 1, 'delete_device', 'device', 11, 11, 'Dispositivo eliminado desde panel.', '2026-04-03 15:43:46'),
(29, 1, 'delete_device', 'device', 10, 10, 'Dispositivo eliminado desde panel.', '2026-04-03 15:43:51'),
(30, 1, 'delete_device', 'device', 9, 9, 'Dispositivo eliminado desde panel.', '2026-04-03 15:43:58'),
(31, 1, 'create_device', 'device', 15, 15, 'Creado: BETEL QUEREMAL (BT-B2941939)', '2026-04-03 19:23:13'),
(32, 1, 'create_assignment', 'assignment', 15, 15, 'Asignación creada: BETEL QUEREMAL (BT-B2941939) → BETEL', '2026-04-03 19:23:25'),
(33, 1, 'create_message', 'panel_message', 6, 13, 'Mensaje creado: HOLA', '2026-04-03 19:24:42'),
(34, 1, 'delete_message', 'panel_message', 6, 13, 'Mensaje eliminado: HOLA', '2026-04-03 19:24:49'),
(35, 1, 'create_device', 'device', 16, 16, 'Creado: DIEGO CASTILLO (BT-43DF4D63)', '2026-04-03 20:46:14'),
(36, 1, 'create_assignment', 'assignment', 16, 16, 'Asignación creada: DIEGO CASTILLO (BT-43DF4D63) → BETEL', '2026-04-03 20:46:22'),
(37, 1, 'create_message', 'panel_message', 7, 16, 'Mensaje creado: RECORDATORIO', '2026-04-03 20:50:39'),
(38, 1, 'delete_message', 'panel_message', 7, 16, 'Mensaje eliminado: RECORDATORIO', '2026-04-03 20:51:36'),
(39, 1, 'create_device', 'device', 17, 17, 'Creado: DIEGO CASTILLO (BT-E25664C8)', '2026-04-03 22:28:49'),
(40, 1, 'create_assignment', 'assignment', 17, 17, 'Asignación creada: DIEGO CASTILLO (BT-E25664C8) → BETEL', '2026-04-03 22:29:04'),
(41, 1, 'create_device', 'device', 18, 18, 'Creado: Lizeth Gomez (BT-E9B96B16)', '2026-04-04 00:33:14'),
(42, 1, 'create_assignment', 'assignment', 18, 18, 'Asignación creada: Lizeth Gomez (BT-E9B96B16) → BETEL', '2026-04-04 00:33:28'),
(43, 1, 'create_message', 'panel_message', 8, 13, 'Mensaje creado: Recordatirio', '2026-04-04 14:48:11'),
(44, 1, 'delete_message', 'panel_message', 8, 13, 'Mensaje eliminado: Recordatirio', '2026-04-04 14:48:28'),
(45, 1, 'create_device', 'device', 19, 19, 'Creado: Victor (BT-382BBB41)', '2026-04-06 00:52:08'),
(46, 1, 'create_assignment', 'assignment', 19, 19, 'Asignación creada: Victor (BT-382BBB41) → BETEL', '2026-04-06 00:58:38'),
(47, 1, 'update_assignment', 'assignment', 13, 13, 'Asignación actualizada: YOR JERBERT (BT-C2A83F6E) → Luzury', '2026-04-06 01:04:49'),
(48, 1, 'delete_playlist', 'playlist', 2, NULL, 'Lista eliminada: Luzury', '2026-04-06 01:16:10'),
(49, 1, 'create_playlist', 'playlist', 3, NULL, 'Lista creada: Gaffy', '2026-04-06 01:17:01'),
(50, 1, 'create_assignment', 'assignment', 20, 13, 'Asignación creada: YOR JERBERT (BT-C2A83F6E) → Gaffy', '2026-04-06 01:18:35'),
(51, 1, 'update_assignment', 'assignment', 20, 13, 'Asignación actualizada: YOR JERBERT (BT-C2A83F6E) → BETEL', '2026-04-06 01:19:44'),
(52, 1, 'create_device', 'device', 20, 20, 'Creado: Tv punto gorgona (BT-B9D5BBA4)', '2026-04-06 14:45:42'),
(53, 1, 'create_assignment', 'assignment', 21, 20, 'Asignación creada:  (BT-B9D5BBA4) → BETEL', '2026-04-06 14:45:55'),
(54, 1, 'queue_command', 'device_command', NULL, 20, 'Mantenimiento programado: clear_cache', '2026-04-08 10:33:31'),
(55, 1, 'delete_playlist', 'playlist', 3, NULL, 'Lista eliminada: Gaffy', '2026-04-08 10:33:54'),
(56, 1, 'queue_command', 'device_command', NULL, 13, 'Mantenimiento programado: reload_playlist', '2026-04-08 10:54:28'),
(57, 1, 'queue_command', 'device_command', NULL, 20, 'Mantenimiento programado: reload_playlist', '2026-04-08 10:55:25'),
(58, 1, 'queue_command', 'device_command', NULL, 20, 'Mantenimiento programado: restart_player', '2026-04-08 10:55:27'),
(59, 1, 'queue_command', 'device_command', NULL, 20, 'Mantenimiento programado: restart_player', '2026-04-08 10:55:32'),
(60, 1, 'queue_command', 'device_command', NULL, 20, 'Mantenimiento programado: low_bandwidth_on', '2026-04-08 10:55:37'),
(61, 1, 'queue_command', 'device_command', NULL, 13, 'Mantenimiento programado: restart_player', '2026-04-08 10:55:49'),
(62, 1, 'queue_command', 'device_command', NULL, 13, 'Mantenimiento programado: restart_app', '2026-04-08 10:56:02'),
(63, 1, 'queue_command', 'device_command', NULL, 20, 'Mantenimiento programado: clear_cache', '2026-04-08 10:56:35'),
(64, 1, 'queue_command', 'device_command', NULL, 13, 'Mantenimiento programado: clear_cache', '2026-04-08 10:56:44'),
(65, 1, 'queue_command', 'device_command', NULL, 13, 'Mantenimiento programado: low_bandwidth_on', '2026-04-08 10:56:57'),
(66, 1, 'create_playlist', 'playlist', 4, NULL, 'Lista creada: Luzury', '2026-04-09 14:01:01'),
(67, 1, 'update_assignment', 'assignment', 20, 13, 'Asignación actualizada: YOR JERBERT (BT-C2A83F6E) → Luzury', '2026-04-09 14:02:23'),
(68, 1, 'queue_command', 'device_command', NULL, 13, 'Mantenimiento programado: clear_cache', '2026-04-09 14:02:39'),
(69, 1, 'update_playlist', 'playlist', 4, NULL, 'Lista actualizada: Luzury', '2026-04-09 14:08:24'),
(70, 1, 'queue_command', 'device_command', NULL, 18, 'Mantenimiento programado: clear_cache', '2026-04-10 00:05:08'),
(71, 1, 'queue_command', 'device_command', NULL, 18, 'Mantenimiento programado: reload_playlist', '2026-04-10 00:05:15'),
(72, 1, 'queue_command', 'device_command', NULL, 18, 'Mantenimiento programado: low_bandwidth_on', '2026-04-10 00:06:13'),
(73, 1, 'update_assignment', 'assignment', 20, 13, 'Asignación actualizada: YOR JERBERT (BT-C2A83F6E) → BETEL', '2026-04-10 00:07:12'),
(74, 1, 'queue_command', 'device_command', NULL, 13, 'Mantenimiento programado: restart_app', '2026-04-10 00:07:34'),
(75, 1, 'queue_command', 'device_command', NULL, 13, 'Mantenimiento programado: clear_cache', '2026-04-10 00:08:13'),
(76, 1, 'queue_command', 'device_command', NULL, 13, 'Mantenimiento programado: restart_app', '2026-04-10 00:10:26'),
(77, 1, 'create_playlist', 'playlist', 5, NULL, 'Lista creada: gaffy', '2026-04-10 00:20:34'),
(78, 1, 'update_assignment', 'assignment', 20, 13, 'Asignación actualizada: YOR JERBERT (BT-C2A83F6E) → gaffy', '2026-04-10 00:20:58'),
(79, 1, 'update_assignment', 'assignment', 18, 18, 'Asignación actualizada: Lizeth Gomez (BT-E9B96B16) → gaffy', '2026-04-10 00:47:50'),
(80, 1, 'queue_command', 'device_command', NULL, 18, 'Mantenimiento programado: reload_playlist', '2026-04-10 00:48:11'),
(81, 1, 'queue_command', 'device_command', NULL, 13, 'Mantenimiento programado: clear_cache', '2026-04-10 09:57:37'),
(82, 1, 'queue_command', 'device_command', NULL, 13, 'Mantenimiento programado: restart_app', '2026-04-10 09:57:43'),
(83, 1, 'queue_command', 'device_command', NULL, 18, 'Mantenimiento programado: restart_app', '2026-04-10 09:57:50'),
(84, 1, 'delete_device', 'device', 18, 18, 'Eliminado: Lizeth Gomez (BT-E9B96B16)', '2026-04-10 16:37:42'),
(85, 1, 'delete_device', 'device', 13, 13, 'Eliminado: YOR JERBERT (BT-C2A83F6E)', '2026-04-10 16:37:45'),
(86, 1, 'delete_device', 'device', 20, 20, 'Eliminado: Tv punto gorgona (BT-B9D5BBA4)', '2026-04-10 16:37:48'),
(87, 1, 'delete_device', 'device', 19, 19, 'Eliminado: Victor (BT-382BBB41)', '2026-04-10 16:37:51'),
(88, 1, 'delete_device', 'device', 16, 16, 'Eliminado: DIEGO CASTILLO (BT-43DF4D63)', '2026-04-10 16:37:55'),
(89, 1, 'delete_device', 'device', 17, 17, 'Eliminado: DIEGO CASTILLO (BT-E25664C8)', '2026-04-10 16:37:57'),
(90, 1, 'delete_device', 'device', 15, 15, 'Eliminado: BETEL QUEREMAL (BT-B2941939)', '2026-04-10 16:38:00'),
(91, 1, 'delete_device', 'device', 14, 14, 'Eliminado: Holman Orozco (BT-521D03EF)', '2026-04-10 16:38:03'),
(92, 1, 'create_device', 'device', 21, 21, 'Creado: YO JERBERT (BT-77DEC9A9)', '2026-04-10 16:38:42'),
(93, 1, 'create_assignment', 'assignment', 22, 21, 'Asignación creada: YO JERBERT (BT-77DEC9A9) → BETEL', '2026-04-10 16:38:57'),
(94, 1, 'update_assignment', 'assignment', 22, 21, 'Asignación actualizada: YO JERBERT (BT-77DEC9A9) → gaffy', '2026-04-10 16:39:41'),
(95, 1, 'queue_command', 'device_command', NULL, 21, 'Mantenimiento programado: low_bandwidth_on', '2026-04-10 16:40:51');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `devices`
--

CREATE TABLE `devices` (
  `id` int(11) NOT NULL,
  `device_id` varchar(30) NOT NULL,
  `device_name` varchar(120) NOT NULL,
  `customer_name` varchar(150) DEFAULT NULL,
  `customer_phone` varchar(40) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `service_started_at` datetime DEFAULT NULL,
  `service_expires_at` datetime DEFAULT NULL,
  `managed_by_admin_id` int(11) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `panel_message` text DEFAULT NULL,
  `message_type` varchar(20) NOT NULL DEFAULT 'info',
  `message_active` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `last_sync_at` datetime DEFAULT NULL,
  `last_status_at` datetime DEFAULT NULL,
  `current_screen` varchar(40) DEFAULT NULL,
  `current_channel_name` varchar(190) DEFAULT NULL,
  `is_playing` tinyint(1) NOT NULL DEFAULT 0,
  `network_mode` varchar(20) NOT NULL DEFAULT 'normal',
  `app_version_code` int(11) NOT NULL DEFAULT 0,
  `app_version_name` varchar(40) DEFAULT NULL,
  `control_nonce` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Volcado de datos para la tabla `devices`
--

INSERT INTO `devices` (`id`, `device_id`, `device_name`, `customer_name`, `customer_phone`, `notes`, `service_started_at`, `service_expires_at`, `managed_by_admin_id`, `active`, `status`, `panel_message`, `message_type`, `message_active`, `created_at`, `updated_at`, `last_sync_at`, `last_status_at`, `current_screen`, `current_channel_name`, `is_playing`, `network_mode`, `app_version_code`, `app_version_name`, `control_nonce`) VALUES
(21, 'BT-77DEC9A9', 'YOR JERBERT', 'YO JERBERT', '', '', NULL, NULL, NULL, 1, 'active', '', 'info', 0, '2026-04-10 16:38:42', '2026-04-10 16:39:41', '2026-04-10 16:42:48', '2026-04-10 16:42:49', 'player', 'GOURMET', 1, 'low_bandwidth', 15, '2.0.2', 2);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `device_commands`
--

CREATE TABLE `device_commands` (
  `id` int(11) NOT NULL,
  `device_ref_id` int(11) NOT NULL,
  `command_key` varchar(40) NOT NULL,
  `payload_json` text DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `created_by_admin_id` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `delivered_at` datetime DEFAULT NULL,
  `executed_at` datetime DEFAULT NULL,
  `acknowledged_at` datetime DEFAULT NULL,
  `result_message` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Volcado de datos para la tabla `device_commands`
--

INSERT INTO `device_commands` (`id`, `device_ref_id`, `command_key`, `payload_json`, `status`, `created_by_admin_id`, `created_at`, `delivered_at`, `executed_at`, `acknowledged_at`, `result_message`) VALUES
(23, 21, 'low_bandwidth_on', NULL, 'done', 1, '2026-04-10 16:40:51', NULL, '2026-04-10 16:40:56', '2026-04-10 16:40:56', 'Modo red lenta activado.');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `device_playlist_assignments`
--

CREATE TABLE `device_playlist_assignments` (
  `id` int(11) NOT NULL,
  `device_id` int(11) NOT NULL,
  `playlist_id` int(11) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Volcado de datos para la tabla `device_playlist_assignments`
--

INSERT INTO `device_playlist_assignments` (`id`, `device_id`, `playlist_id`, `active`, `created_at`, `updated_at`) VALUES
(22, 21, 5, 1, '2026-04-10 16:38:57', '2026-04-10 16:39:41');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `panel_messages`
--

CREATE TABLE `panel_messages` (
  `id` int(11) NOT NULL,
  `scope` varchar(20) NOT NULL DEFAULT 'global',
  `device_ref_id` int(11) DEFAULT NULL,
  `title` varchar(150) DEFAULT NULL,
  `message_text` text NOT NULL,
  `message_type` varchar(20) NOT NULL DEFAULT 'info',
  `display_mode` varchar(20) NOT NULL DEFAULT 'ticker',
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `created_by_admin_id` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `playlists`
--

CREATE TABLE `playlists` (
  `id` int(11) NOT NULL,
  `list_name` varchar(150) NOT NULL,
  `m3u_url` text NOT NULL,
  `epg_url` text DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Volcado de datos para la tabla `playlists`
--

INSERT INTO `playlists` (`id`, `list_name`, `m3u_url`, `epg_url`, `active`, `created_at`, `updated_at`) VALUES
(1, 'BETEL', 'http://10.31.255.198:8025/getlink?username=prueba2&password=824913949&type=m3u&output=ts', '', 1, '2026-03-30 01:46:39', '2026-03-30 01:46:39'),
(4, 'Luzury', 'http://latinostream.xyz:80/get.php?username=25ALEXANdra2026&password=KfJNwzs22D&type=m3u_plus&output=mpegts', '', 1, '2026-04-09 14:01:01', '2026-04-09 14:08:24'),
(5, 'gaffy', 'http://vionixtv.lat:80/get.php?username=poas2026yoR&password=hn2pzAQmZZ&type=m3u_plus&output=mpegts', '', 1, '2026-04-10 00:20:34', '2026-04-10 00:20:34');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_admins_username` (`username`);

--
-- Indices de la tabla `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_audit_logs_actor` (`actor_admin_id`),
  ADD KEY `idx_audit_logs_entity` (`entity_type`,`entity_id`),
  ADD KEY `idx_audit_logs_device` (`device_ref_id`);

--
-- Indices de la tabla `devices`
--
ALTER TABLE `devices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_devices_device_id` (`device_id`);

--
-- Indices de la tabla `device_commands`
--
ALTER TABLE `device_commands`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_device_commands_device_status` (`device_ref_id`,`status`,`id`);

--
-- Indices de la tabla `device_playlist_assignments`
--
ALTER TABLE `device_playlist_assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_assign_device` (`device_id`),
  ADD KEY `idx_assign_playlist` (`playlist_id`);

--
-- Indices de la tabla `panel_messages`
--
ALTER TABLE `panel_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_panel_messages_scope` (`scope`),
  ADD KEY `idx_panel_messages_device` (`device_ref_id`),
  ADD KEY `idx_panel_messages_active` (`active`);

--
-- Indices de la tabla `playlists`
--
ALTER TABLE `playlists`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=96;

--
-- AUTO_INCREMENT de la tabla `devices`
--
ALTER TABLE `devices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT de la tabla `device_commands`
--
ALTER TABLE `device_commands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT de la tabla `device_playlist_assignments`
--
ALTER TABLE `device_playlist_assignments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT de la tabla `panel_messages`
--
ALTER TABLE `panel_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `playlists`
--
ALTER TABLE `playlists`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `device_commands`
--
ALTER TABLE `device_commands`
  ADD CONSTRAINT `fk_device_commands_device` FOREIGN KEY (`device_ref_id`) REFERENCES `devices` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `device_playlist_assignments`
--
ALTER TABLE `device_playlist_assignments`
  ADD CONSTRAINT `fk_assign_device` FOREIGN KEY (`device_id`) REFERENCES `devices` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_assign_playlist` FOREIGN KEY (`playlist_id`) REFERENCES `playlists` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
