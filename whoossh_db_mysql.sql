-- ========================================================
-- Whoossh Database Dump for MySQL / MariaDB (phpMyAdmin)
-- Generated automatically for XAMPP Migration
-- ========================================================

CREATE DATABASE IF NOT EXISTS `whoossh_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `whoossh_db`;

SET FOREIGN_KEY_CHECKS = 0;

-- --------------------------------------------------------
-- Table structure for `users`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `email` VARCHAR(150) NOT NULL,
  `phone` VARCHAR(20) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `created_at` DATETIME NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `users`
INSERT INTO `users` (`id`, `name`, `email`, `phone`, `password`, `created_at`, `updated_at`) VALUES
('1', 'Rasya Test', 'rasyatest@gmail.com', '08376434273', '$2y$12$0YFZG1rlnD0Ds6aOvmPkQuh/Vd/ouHsD7fD0u3yN4xD8BLhfotGKq', '2026-05-03 21:38:34.517', '2026-05-03 21:38:34.517'),
('2', 'Rasya', 'akunbackupzenn@gmail.com', '08643451516', '$2y$12$u2WHszwYmhJ5C6KgPCRqS.X0MltF/G0TlNn/0oG4ONOCnsgZEYsXy', '2026-05-03 21:39:49.360', '2026-05-04 08:02:53.740'),
('3', 'PPLG', 'ejakbarr14@gmail.com', '085846813612', '$2y$12$UxWqhywufCqnO6qj2rmhmONnlTGCuRFxv4LceKJiJy736nlUFNUGK', '2026-08-10 08:14:46.567', '2026-08-10 08:14:46.567');

-- --------------------------------------------------------
-- Table structure for `admin_users`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `admin_users`;
CREATE TABLE `admin_users` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `email` VARCHAR(150) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `role` VARCHAR(20) NOT NULL DEFAULT 'admin',
  `avatar` VARCHAR(255) NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `remember_token` VARCHAR(100) NULL,
  `created_at` DATETIME NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `admin_users`
INSERT INTO `admin_users` (`id`, `name`, `email`, `password`, `role`, `avatar`, `is_active`, `remember_token`, `created_at`, `updated_at`) VALUES
('3', 'Admin', 'admin@whoosh.id', '$2y$12$zd7tN/qPRZWLHZF3Yzy08.LFwm9B0Yd9i8PxmTw0J8GjxmsrcxZYS', 'admin', NULL, '1', NULL, '2026-05-04 11:18:02.047', '2026-05-04 11:18:02.047'),
('4', 'Manager Operasional', 'manager@whoosh.id', '$2y$12$jWZCpHlgYIOI4CgNdNfzf.8Ing/0U1FXiKuoosvqBw51KbQBUXNgG', 'manager', NULL, '1', NULL, '2026-05-04 11:18:02.050', '2026-05-04 11:18:02.050');

-- --------------------------------------------------------
-- Table structure for `stations`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `stations`;
CREATE TABLE `stations` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `code` VARCHAR(10) NOT NULL,
  `location` VARCHAR(200) NULL,
  `facilities` VARCHAR(500) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `stations`
INSERT INTO `stations` (`id`, `name`, `code`, `location`, `facilities`) VALUES
('1', 'Tegalluar', 'TGL', NULL, NULL),
('2', 'Padalarang', 'PDL', NULL, NULL),
('3', 'Karawang', 'KRW', NULL, NULL),
('4', 'Halim', 'HLM', NULL, NULL);

-- --------------------------------------------------------
-- Table structure for `station_durations`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `station_durations`;
CREATE TABLE `station_durations` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `from_station_id` INT NOT NULL,
  `to_station_id` INT NOT NULL,
  `duration_minutes` INT NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_station_durations_from_station_id` FOREIGN KEY (`from_station_id`) REFERENCES `stations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_station_durations_to_station_id` FOREIGN KEY (`to_station_id`) REFERENCES `stations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `station_durations`
INSERT INTO `station_durations` (`id`, `from_station_id`, `to_station_id`, `duration_minutes`) VALUES
('1', '1', '1', '0'),
('2', '1', '2', '17'),
('3', '1', '3', '35'),
('4', '1', '4', '52'),
('5', '2', '1', '17'),
('6', '2', '2', '0'),
('7', '2', '3', '18'),
('8', '2', '4', '35'),
('9', '3', '1', '35'),
('10', '3', '2', '18'),
('11', '3', '3', '0'),
('12', '3', '4', '11'),
('13', '4', '1', '52'),
('14', '4', '2', '30'),
('15', '4', '3', '11'),
('16', '4', '4', '0');

-- --------------------------------------------------------
-- Table structure for `pricing_rules`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `pricing_rules`;
CREATE TABLE `pricing_rules` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `origin_station` VARCHAR(100) NOT NULL,
  `destination_station` VARCHAR(100) NOT NULL,
  `coach_class` VARCHAR(20) NOT NULL,
  `base_price` INT NOT NULL DEFAULT 0,
  `peak_price` INT NOT NULL DEFAULT 0,
  `off_peak_price` INT NOT NULL DEFAULT 0,
  `effective_from` VARCHAR(50) NULL,
  `effective_until` VARCHAR(50) NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `pricing_rules`
INSERT INTO `pricing_rules` (`id`, `origin_station`, `destination_station`, `coach_class`, `base_price`, `peak_price`, `off_peak_price`, `effective_from`, `effective_until`, `is_active`) VALUES
('1', 'Tegalluar', 'Halim', 'Ekonomi', '150000', '200000', '100000', '2026-01-01', '2026-12-31', '1'),
('2', 'Tegalluar', 'Halim', 'Bisnis', '300000', '350000', '250000', '2026-01-01', '2026-12-31', '1'),
('3', 'Tegalluar', 'Halim', 'First Class', '600000', '750000', '500000', '2026-01-01', '2026-12-31', '1'),
('4', 'Halim', 'Tegalluar', 'Ekonomi', '150000', '200000', '100000', '2026-01-01', '2026-12-31', '1'),
('5', 'Halim', 'Tegalluar', 'Bisnis', '300000', '350000', '250000', '2026-01-01', '2026-12-31', '1'),
('6', 'Halim', 'Tegalluar', 'First Class', '600000', '750000', '500000', '2026-01-01', '2026-12-31', '1'),
('7', 'Tegalluar', 'Padalarang', 'Ekonomi', '150000', '200000', '100000', '2026-01-01', '2026-12-31', '1'),
('8', 'Tegalluar', 'Padalarang', 'Bisnis', '300000', '350000', '250000', '2026-01-01', '2026-12-31', '1'),
('9', 'Tegalluar', 'Padalarang', 'First Class', '600000', '750000', '500000', '2026-01-01', '2026-12-31', '1'),
('10', 'Padalarang', 'Tegalluar', 'Ekonomi', '150000', '200000', '100000', '2026-01-01', '2026-12-31', '1'),
('11', 'Padalarang', 'Tegalluar', 'Bisnis', '300000', '350000', '250000', '2026-01-01', '2026-12-31', '1'),
('12', 'Padalarang', 'Tegalluar', 'First Class', '600000', '750000', '500000', '2026-01-01', '2026-12-31', '1'),
('13', 'Tegalluar', 'Karawang', 'Ekonomi', '150000', '200000', '100000', '2026-01-01', '2026-12-31', '1'),
('14', 'Tegalluar', 'Karawang', 'Bisnis', '300000', '350000', '250000', '2026-01-01', '2026-12-31', '1'),
('15', 'Tegalluar', 'Karawang', 'First Class', '600000', '750000', '500000', '2026-01-01', '2026-12-31', '1'),
('16', 'Karawang', 'Tegalluar', 'Ekonomi', '150000', '200000', '100000', '2026-01-01', '2026-12-31', '1'),
('17', 'Karawang', 'Tegalluar', 'Bisnis', '300000', '350000', '250000', '2026-01-01', '2026-12-31', '1'),
('18', 'Karawang', 'Tegalluar', 'First Class', '600000', '750000', '500000', '2026-01-01', '2026-12-31', '1'),
('19', 'Padalarang', 'Halim', 'Ekonomi', '150000', '200000', '100000', '2026-01-01', '2026-12-31', '1'),
('20', 'Padalarang', 'Halim', 'Bisnis', '300000', '350000', '250000', '2026-01-01', '2026-12-31', '1'),
('21', 'Padalarang', 'Halim', 'First Class', '600000', '750000', '500000', '2026-01-01', '2026-12-31', '1'),
('22', 'Halim', 'Padalarang', 'Ekonomi', '150000', '200000', '100000', '2026-01-01', '2026-12-31', '1'),
('23', 'Halim', 'Padalarang', 'Bisnis', '300000', '350000', '250000', '2026-01-01', '2026-12-31', '1'),
('24', 'Halim', 'Padalarang', 'First Class', '600000', '750000', '500000', '2026-01-01', '2026-12-31', '1'),
('25', 'Padalarang', 'Karawang', 'Ekonomi', '150000', '200000', '100000', '2026-01-01', '2026-12-31', '1'),
('26', 'Padalarang', 'Karawang', 'Bisnis', '300000', '350000', '250000', '2026-01-01', '2026-12-31', '1'),
('27', 'Padalarang', 'Karawang', 'First Class', '600000', '750000', '500000', '2026-01-01', '2026-12-31', '1'),
('28', 'Karawang', 'Padalarang', 'Ekonomi', '150000', '200000', '100000', '2026-01-01', '2026-12-31', '1'),
('29', 'Karawang', 'Padalarang', 'Bisnis', '300000', '350000', '250000', '2026-01-01', '2026-12-31', '1'),
('30', 'Karawang', 'Padalarang', 'First Class', '600000', '750000', '500000', '2026-01-01', '2026-12-31', '1'),
('31', 'Karawang', 'Halim', 'Ekonomi', '150000', '200000', '100000', '2026-01-01', '2026-12-31', '1'),
('32', 'Karawang', 'Halim', 'Bisnis', '300000', '350000', '250000', '2026-01-01', '2026-12-31', '1'),
('33', 'Karawang', 'Halim', 'First Class', '600000', '750000', '500000', '2026-01-01', '2026-12-31', '1'),
('34', 'Halim', 'Karawang', 'Ekonomi', '150000', '200000', '100000', '2026-01-01', '2026-12-31', '1'),
('35', 'Halim', 'Karawang', 'Bisnis', '300000', '350000', '250000', '2026-01-01', '2026-12-31', '1'),
('36', 'Halim', 'Karawang', 'First Class', '600000', '750000', '500000', '2026-01-01', '2026-12-31', '1');

-- --------------------------------------------------------
-- Table structure for `trains`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `trains`;
CREATE TABLE `trains` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `train_code` VARCHAR(20) NOT NULL,
  `capacity` INT NOT NULL DEFAULT 200,
  `class_type` VARCHAR(30) NOT NULL DEFAULT 'Economy',
  `status` VARCHAR(20) NOT NULL DEFAULT 'active',
  `description` VARCHAR(500) NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `trains`
INSERT INTO `trains` (`id`, `name`, `train_code`, `capacity`, `class_type`, `status`, `description`) VALUES
('1', 'Whoosh Set 1', 'G1101', '601', 'Mixed', 'active', 'EMU KCIC Set 1 - Operational'),
('2', 'Whoosh Set 2', 'G1201', '601', 'Mixed', 'active', 'EMU KCIC Set 2 - Operational'),
('3', 'Whoosh Set 3', 'G1301', '601', 'Mixed', 'active', 'EMU KCIC Set 3 - Operational'),
('4', 'Whoosh Set 4', 'G1401', '601', 'Mixed', 'active', 'EMU KCIC Set 4 - Operational'),
('5', 'Whoosh Set 5', 'G1501', '601', 'Mixed', 'maintenance', 'EMU KCIC Set 5 - Under Maintenance');

-- --------------------------------------------------------
-- Table structure for `schedules`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `schedules`;
CREATE TABLE `schedules` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `train_id` INT NULL,
  `train_code` VARCHAR(20) NOT NULL,
  `origin_station_id` INT NOT NULL,
  `destination_station_id` INT NOT NULL,
  `departure_time` VARCHAR(10) NOT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_schedules_destination_station_id` FOREIGN KEY (`destination_station_id`) REFERENCES `stations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_schedules_origin_station_id` FOREIGN KEY (`origin_station_id`) REFERENCES `stations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_schedules_train_id` FOREIGN KEY (`train_id`) REFERENCES `trains` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `schedules`
INSERT INTO `schedules` (`id`, `train_id`, `train_code`, `origin_station_id`, `destination_station_id`, `departure_time`, `is_active`) VALUES
('1', NULL, 'G1003', '4', '3', '06:25', '1'),
('2', NULL, 'G1003', '4', '2', '06:25', '1'),
('3', NULL, 'G1003', '4', '1', '06:25', '1'),
('4', NULL, 'G1003', '3', '2', '06:42', '1'),
('5', NULL, 'G1003', '3', '1', '06:42', '1'),
('6', NULL, 'G1003', '2', '1', '07:05', '1'),
('7', NULL, 'G1005', '4', '2', '07:00', '1'),
('8', NULL, 'G1005', '4', '1', '07:00', '1'),
('9', NULL, 'G1005', '2', '1', '07:33', '1'),
('10', NULL, 'G1007', '4', '3', '07:25', '1'),
('11', NULL, 'G1007', '4', '2', '07:25', '1'),
('12', NULL, 'G1007', '4', '1', '07:25', '1'),
('13', NULL, 'G1007', '3', '2', '07:42', '1'),
('14', NULL, 'G1007', '3', '1', '07:42', '1'),
('15', NULL, 'G1007', '2', '1', '08:05', '1'),
('16', NULL, 'G1009', '4', '2', '08:00', '1'),
('17', NULL, 'G1009', '4', '1', '08:00', '1'),
('18', NULL, 'G1009', '2', '1', '08:33', '1'),
('19', NULL, 'G1011', '4', '3', '08:25', '1'),
('20', NULL, 'G1011', '4', '2', '08:25', '1'),
('21', NULL, 'G1011', '4', '1', '08:25', '1'),
('22', NULL, 'G1011', '3', '2', '08:42', '1'),
('23', NULL, 'G1011', '3', '1', '08:42', '1'),
('24', NULL, 'G1011', '2', '1', '09:05', '1'),
('25', NULL, 'G1013', '4', '2', '09:00', '1'),
('26', NULL, 'G1013', '4', '1', '09:00', '1'),
('27', NULL, 'G1013', '2', '1', '09:33', '1'),
('28', NULL, 'G1015', '4', '3', '09:25', '1'),
('29', NULL, 'G1015', '4', '2', '09:25', '1'),
('30', NULL, 'G1015', '4', '1', '09:25', '1'),
('31', NULL, 'G1015', '3', '2', '09:42', '1'),
('32', NULL, 'G1015', '3', '1', '09:42', '1'),
('33', NULL, 'G1015', '2', '1', '10:05', '1'),
('34', NULL, 'G1017', '4', '2', '10:00', '1'),
('35', NULL, 'G1017', '4', '1', '10:00', '1'),
('36', NULL, 'G1017', '2', '1', '10:33', '1'),
('37', NULL, 'G1019', '4', '3', '10:25', '1'),
('38', NULL, 'G1019', '4', '2', '10:25', '1'),
('39', NULL, 'G1019', '4', '1', '10:25', '1'),
('40', NULL, 'G1019', '3', '2', '10:42', '1'),
('41', NULL, 'G1019', '3', '1', '10:42', '1'),
('42', NULL, 'G1019', '2', '1', '11:05', '1'),
('43', NULL, 'G1021', '4', '2', '11:00', '1'),
('44', NULL, 'G1021', '4', '1', '11:00', '1'),
('45', NULL, 'G1021', '2', '1', '11:33', '1'),
('46', NULL, 'G1023', '4', '3', '11:25', '1'),
('47', NULL, 'G1023', '4', '2', '11:25', '1'),
('48', NULL, 'G1023', '4', '1', '11:25', '1'),
('49', NULL, 'G1023', '3', '2', '11:42', '1'),
('50', NULL, 'G1023', '3', '1', '11:42', '1');
INSERT INTO `schedules` (`id`, `train_id`, `train_code`, `origin_station_id`, `destination_station_id`, `departure_time`, `is_active`) VALUES
('51', NULL, 'G1023', '2', '1', '12:05', '1'),
('52', NULL, 'G1025', '4', '2', '12:00', '1'),
('53', NULL, 'G1025', '4', '1', '12:00', '1'),
('54', NULL, 'G1025', '2', '1', '12:33', '1'),
('55', NULL, 'G1027', '4', '3', '12:25', '1'),
('56', NULL, 'G1027', '4', '2', '12:25', '1'),
('57', NULL, 'G1027', '4', '1', '12:25', '1'),
('58', NULL, 'G1027', '3', '2', '12:42', '1'),
('59', NULL, 'G1027', '3', '1', '12:42', '1'),
('60', NULL, 'G1027', '2', '1', '13:05', '1'),
('61', NULL, 'G1029', '4', '2', '13:00', '1'),
('62', NULL, 'G1029', '4', '1', '13:00', '1'),
('63', NULL, 'G1029', '2', '1', '13:33', '1'),
('64', NULL, 'G1031', '4', '3', '13:25', '1'),
('65', NULL, 'G1031', '4', '2', '13:25', '1'),
('66', NULL, 'G1031', '4', '1', '13:25', '1'),
('67', NULL, 'G1031', '3', '2', '13:42', '1'),
('68', NULL, 'G1031', '3', '1', '13:42', '1'),
('69', NULL, 'G1031', '2', '1', '14:05', '1'),
('70', NULL, 'G1033', '4', '2', '14:00', '1'),
('71', NULL, 'G1033', '4', '1', '14:00', '1'),
('72', NULL, 'G1033', '2', '1', '14:33', '1'),
('73', NULL, 'G1035', '4', '3', '14:25', '1'),
('74', NULL, 'G1035', '4', '2', '14:25', '1'),
('75', NULL, 'G1035', '4', '1', '14:25', '1'),
('76', NULL, 'G1035', '3', '2', '14:42', '1'),
('77', NULL, 'G1035', '3', '1', '14:42', '1'),
('78', NULL, 'G1035', '2', '1', '15:05', '1'),
('79', NULL, 'G1037', '4', '2', '15:00', '1'),
('80', NULL, 'G1037', '4', '1', '15:00', '1'),
('81', NULL, 'G1037', '2', '1', '15:33', '1'),
('82', NULL, 'G1039', '4', '3', '15:25', '1'),
('83', NULL, 'G1039', '4', '2', '15:25', '1'),
('84', NULL, 'G1039', '4', '1', '15:25', '1'),
('85', NULL, 'G1039', '3', '2', '15:42', '1'),
('86', NULL, 'G1039', '3', '1', '15:42', '1'),
('87', NULL, 'G1039', '2', '1', '16:05', '1'),
('88', NULL, 'G1041', '4', '2', '16:00', '1'),
('89', NULL, 'G1041', '4', '1', '16:00', '1'),
('90', NULL, 'G1041', '2', '1', '16:33', '1'),
('91', NULL, 'G1043', '4', '3', '16:25', '1'),
('92', NULL, 'G1043', '4', '2', '16:25', '1'),
('93', NULL, 'G1043', '4', '1', '16:25', '1'),
('94', NULL, 'G1043', '3', '2', '16:42', '1'),
('95', NULL, 'G1043', '3', '1', '16:42', '1'),
('96', NULL, 'G1043', '2', '1', '17:05', '1'),
('97', NULL, 'G1045', '4', '2', '17:00', '1'),
('98', NULL, 'G1045', '4', '1', '17:00', '1'),
('99', NULL, 'G1045', '2', '1', '17:33', '1'),
('100', NULL, 'G1047', '4', '3', '17:25', '1');
INSERT INTO `schedules` (`id`, `train_id`, `train_code`, `origin_station_id`, `destination_station_id`, `departure_time`, `is_active`) VALUES
('101', NULL, 'G1047', '4', '2', '17:25', '1'),
('102', NULL, 'G1047', '4', '1', '17:25', '1'),
('103', NULL, 'G1047', '3', '2', '17:42', '1'),
('104', NULL, 'G1047', '3', '1', '17:42', '1'),
('105', NULL, 'G1047', '2', '1', '18:05', '1'),
('106', NULL, 'G1049', '4', '2', '18:00', '1'),
('107', NULL, 'G1049', '4', '1', '18:00', '1'),
('108', NULL, 'G1049', '2', '1', '18:33', '1'),
('109', NULL, 'G1051', '4', '3', '18:25', '1'),
('110', NULL, 'G1051', '4', '2', '18:25', '1'),
('111', NULL, 'G1051', '4', '1', '18:25', '1'),
('112', NULL, 'G1051', '3', '2', '18:42', '1'),
('113', NULL, 'G1051', '3', '1', '18:42', '1'),
('114', NULL, 'G1051', '2', '1', '19:05', '1'),
('115', NULL, 'G1053', '4', '2', '19:00', '1'),
('116', NULL, 'G1053', '4', '1', '19:00', '1'),
('117', NULL, 'G1053', '2', '1', '19:33', '1'),
('118', NULL, 'G1055', '4', '3', '19:25', '1'),
('119', NULL, 'G1055', '4', '2', '19:25', '1'),
('120', NULL, 'G1055', '4', '1', '19:25', '1'),
('121', NULL, 'G1055', '3', '2', '19:42', '1'),
('122', NULL, 'G1055', '3', '1', '19:42', '1'),
('123', NULL, 'G1055', '2', '1', '20:05', '1'),
('124', NULL, 'G1057', '4', '2', '20:00', '1'),
('125', NULL, 'G1057', '4', '1', '20:00', '1'),
('126', NULL, 'G1057', '2', '1', '20:33', '1'),
('127', NULL, 'G1059', '4', '3', '20:25', '1'),
('128', NULL, 'G1059', '4', '2', '20:25', '1'),
('129', NULL, 'G1059', '4', '1', '20:25', '1'),
('130', NULL, 'G1059', '3', '2', '20:42', '1'),
('131', NULL, 'G1059', '3', '1', '20:42', '1'),
('132', NULL, 'G1059', '2', '1', '21:05', '1'),
('133', NULL, 'G1061', '4', '2', '21:00', '1'),
('134', NULL, 'G1061', '4', '1', '21:00', '1'),
('135', NULL, 'G1061', '2', '1', '21:33', '1'),
('136', NULL, 'G1063', '4', '3', '21:25', '1'),
('137', NULL, 'G1063', '4', '2', '21:25', '1'),
('138', NULL, 'G1063', '4', '1', '21:25', '1'),
('139', NULL, 'G1063', '3', '2', '21:42', '1'),
('140', NULL, 'G1063', '3', '1', '21:42', '1'),
('141', NULL, 'G1063', '2', '1', '22:05', '1'),
('142', NULL, 'G1004', '1', '2', '06:05', '1'),
('143', NULL, 'G1004', '1', '4', '06:05', '1'),
('144', NULL, 'G1004', '2', '4', '06:23', '1'),
('145', NULL, 'G1006', '1', '2', '06:35', '1'),
('146', NULL, 'G1006', '1', '3', '06:35', '1'),
('147', NULL, 'G1006', '1', '4', '06:35', '1'),
('148', NULL, 'G1006', '2', '3', '06:53', '1'),
('149', NULL, 'G1006', '2', '4', '06:53', '1'),
('150', NULL, 'G1006', '3', '4', '07:14', '1');
INSERT INTO `schedules` (`id`, `train_id`, `train_code`, `origin_station_id`, `destination_station_id`, `departure_time`, `is_active`) VALUES
('151', NULL, 'G1008', '1', '2', '07:05', '1'),
('152', NULL, 'G1008', '1', '4', '07:05', '1'),
('153', NULL, 'G1008', '2', '4', '07:23', '1'),
('154', NULL, 'G1010', '1', '2', '07:35', '1'),
('155', NULL, 'G1010', '1', '3', '07:35', '1'),
('156', NULL, 'G1010', '1', '4', '07:35', '1'),
('157', NULL, 'G1010', '2', '3', '07:53', '1'),
('158', NULL, 'G1010', '2', '4', '07:53', '1'),
('159', NULL, 'G1010', '3', '4', '08:14', '1'),
('160', NULL, 'G1012', '1', '2', '08:05', '1'),
('161', NULL, 'G1012', '1', '4', '08:05', '1'),
('162', NULL, 'G1012', '2', '4', '08:23', '1'),
('163', NULL, 'G1014', '1', '2', '08:35', '1'),
('164', NULL, 'G1014', '1', '3', '08:35', '1'),
('165', NULL, 'G1014', '1', '4', '08:35', '1'),
('166', NULL, 'G1014', '2', '3', '08:53', '1'),
('167', NULL, 'G1014', '2', '4', '08:53', '1'),
('168', NULL, 'G1014', '3', '4', '09:14', '1'),
('169', NULL, 'G1016', '1', '2', '09:05', '1'),
('170', NULL, 'G1016', '1', '4', '09:05', '1'),
('171', NULL, 'G1016', '2', '4', '09:23', '1'),
('172', NULL, 'G1018', '1', '2', '09:35', '1'),
('173', NULL, 'G1018', '1', '3', '09:35', '1'),
('174', NULL, 'G1018', '1', '4', '09:35', '1'),
('175', NULL, 'G1018', '2', '3', '09:53', '1'),
('176', NULL, 'G1018', '2', '4', '09:53', '1'),
('177', NULL, 'G1018', '3', '4', '10:14', '1'),
('178', NULL, 'G1020', '1', '2', '10:05', '1'),
('179', NULL, 'G1020', '1', '4', '10:05', '1'),
('180', NULL, 'G1020', '2', '4', '10:23', '1'),
('181', NULL, 'G1022', '1', '2', '10:35', '1'),
('182', NULL, 'G1022', '1', '3', '10:35', '1'),
('183', NULL, 'G1022', '1', '4', '10:35', '1'),
('184', NULL, 'G1022', '2', '3', '10:53', '1'),
('185', NULL, 'G1022', '2', '4', '10:53', '1'),
('186', NULL, 'G1022', '3', '4', '11:14', '1'),
('187', NULL, 'G1024', '1', '2', '11:05', '1'),
('188', NULL, 'G1024', '1', '4', '11:05', '1'),
('189', NULL, 'G1024', '2', '4', '11:23', '1'),
('190', NULL, 'G1026', '1', '2', '11:35', '1'),
('191', NULL, 'G1026', '1', '3', '11:35', '1'),
('192', NULL, 'G1026', '1', '4', '11:35', '1'),
('193', NULL, 'G1026', '2', '3', '11:53', '1'),
('194', NULL, 'G1026', '2', '4', '11:53', '1'),
('195', NULL, 'G1026', '3', '4', '12:14', '1'),
('196', NULL, 'G1028', '1', '2', '12:05', '1'),
('197', NULL, 'G1028', '1', '4', '12:05', '1'),
('198', NULL, 'G1028', '2', '4', '12:23', '1'),
('199', NULL, 'G1030', '1', '2', '12:35', '1'),
('200', NULL, 'G1030', '1', '3', '12:35', '1');
INSERT INTO `schedules` (`id`, `train_id`, `train_code`, `origin_station_id`, `destination_station_id`, `departure_time`, `is_active`) VALUES
('201', NULL, 'G1030', '1', '4', '12:35', '1'),
('202', NULL, 'G1030', '2', '3', '12:53', '1'),
('203', NULL, 'G1030', '2', '4', '12:53', '1'),
('204', NULL, 'G1030', '3', '4', '13:14', '1'),
('205', NULL, 'G1032', '1', '2', '13:05', '1'),
('206', NULL, 'G1032', '1', '4', '13:05', '1'),
('207', NULL, 'G1032', '2', '4', '13:23', '1'),
('208', NULL, 'G1034', '1', '2', '13:35', '1'),
('209', NULL, 'G1034', '1', '3', '13:35', '1'),
('210', NULL, 'G1034', '1', '4', '13:35', '1'),
('211', NULL, 'G1034', '2', '3', '13:53', '1'),
('212', NULL, 'G1034', '2', '4', '13:53', '1'),
('213', NULL, 'G1034', '3', '4', '14:14', '1'),
('214', NULL, 'G1036', '1', '2', '14:05', '1'),
('215', NULL, 'G1036', '1', '4', '14:05', '1'),
('216', NULL, 'G1036', '2', '4', '14:23', '1'),
('217', NULL, 'G1038', '1', '2', '14:35', '1'),
('218', NULL, 'G1038', '1', '3', '14:35', '1'),
('219', NULL, 'G1038', '1', '4', '14:35', '1'),
('220', NULL, 'G1038', '2', '3', '14:53', '1'),
('221', NULL, 'G1038', '2', '4', '14:53', '1'),
('222', NULL, 'G1038', '3', '4', '15:14', '1'),
('223', NULL, 'G1040', '1', '2', '15:05', '1'),
('224', NULL, 'G1040', '1', '4', '15:05', '1'),
('225', NULL, 'G1040', '2', '4', '15:23', '1'),
('226', NULL, 'G1042', '1', '2', '15:35', '1'),
('227', NULL, 'G1042', '1', '3', '15:35', '1'),
('228', NULL, 'G1042', '1', '4', '15:35', '1'),
('229', NULL, 'G1042', '2', '3', '15:53', '1'),
('230', NULL, 'G1042', '2', '4', '15:53', '1'),
('231', NULL, 'G1042', '3', '4', '16:14', '1'),
('232', NULL, 'G1044', '1', '2', '16:05', '1'),
('233', NULL, 'G1044', '1', '4', '16:05', '1'),
('234', NULL, 'G1044', '2', '4', '16:23', '1'),
('235', NULL, 'G1046', '1', '2', '16:35', '1'),
('236', NULL, 'G1046', '1', '3', '16:35', '1'),
('237', NULL, 'G1046', '1', '4', '16:35', '1'),
('238', NULL, 'G1046', '2', '3', '16:53', '1'),
('239', NULL, 'G1046', '2', '4', '16:53', '1'),
('240', NULL, 'G1046', '3', '4', '17:14', '1'),
('241', NULL, 'G1048', '1', '2', '17:05', '1'),
('242', NULL, 'G1048', '1', '4', '17:05', '1'),
('243', NULL, 'G1048', '2', '4', '17:23', '1'),
('244', NULL, 'G1050', '1', '2', '17:35', '1'),
('245', NULL, 'G1050', '1', '3', '17:35', '1'),
('246', NULL, 'G1050', '1', '4', '17:35', '1'),
('247', NULL, 'G1050', '2', '3', '17:53', '1'),
('248', NULL, 'G1050', '2', '4', '17:53', '1'),
('249', NULL, 'G1050', '3', '4', '18:14', '1'),
('250', NULL, 'G1052', '1', '2', '18:05', '1');
INSERT INTO `schedules` (`id`, `train_id`, `train_code`, `origin_station_id`, `destination_station_id`, `departure_time`, `is_active`) VALUES
('251', NULL, 'G1052', '1', '4', '18:05', '1'),
('252', NULL, 'G1052', '2', '4', '18:23', '1'),
('253', NULL, 'G1054', '1', '2', '18:35', '1'),
('254', NULL, 'G1054', '1', '3', '18:35', '1'),
('255', NULL, 'G1054', '1', '4', '18:35', '1'),
('256', NULL, 'G1054', '2', '3', '18:53', '1'),
('257', NULL, 'G1054', '2', '4', '18:53', '1'),
('258', NULL, 'G1054', '3', '4', '19:14', '1'),
('259', NULL, 'G1056', '1', '2', '19:05', '1'),
('260', NULL, 'G1056', '1', '4', '19:05', '1'),
('261', NULL, 'G1056', '2', '4', '19:23', '1'),
('262', NULL, 'G1058', '1', '2', '19:35', '1'),
('263', NULL, 'G1058', '1', '3', '19:35', '1'),
('264', NULL, 'G1058', '1', '4', '19:35', '1'),
('265', NULL, 'G1058', '2', '3', '19:53', '1'),
('266', NULL, 'G1058', '2', '4', '19:53', '1'),
('267', NULL, 'G1058', '3', '4', '20:14', '1'),
('268', NULL, 'G1060', '1', '2', '20:05', '1'),
('269', NULL, 'G1060', '1', '4', '20:05', '1'),
('270', NULL, 'G1060', '2', '4', '20:23', '1'),
('271', NULL, 'G1062', '1', '2', '20:35', '1'),
('272', NULL, 'G1062', '1', '3', '20:35', '1'),
('273', NULL, 'G1062', '1', '4', '20:35', '1'),
('274', NULL, 'G1062', '2', '3', '20:53', '1'),
('275', NULL, 'G1062', '2', '4', '20:53', '1'),
('276', NULL, 'G1062', '3', '4', '21:14', '1'),
('277', NULL, 'G1064', '1', '2', '21:05', '1'),
('278', NULL, 'G1064', '1', '4', '21:05', '1'),
('279', NULL, 'G1064', '2', '4', '21:23', '1');

-- --------------------------------------------------------
-- Table structure for `countries`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `countries`;
CREATE TABLE `countries` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `flag` VARCHAR(10) NOT NULL,
  `code` VARCHAR(5) NOT NULL,
  `is_priority` TINYINT(1) NULL DEFAULT 0,
  `is_active` TINYINT(1) NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `countries`
INSERT INTO `countries` (`id`, `name`, `flag`, `code`, `is_priority`, `is_active`) VALUES
('1', 'Brunei Darussalam', 'ðŸ‡§ðŸ‡³', 'BN', '1', '1'),
('2', 'Cambodia', 'ðŸ‡°ðŸ‡­', 'KH', '1', '1'),
('3', 'China', 'ðŸ‡¨ðŸ‡³', 'CN', '1', '1'),
('4', 'Indonesia', 'ðŸ‡®ðŸ‡©', 'ID', '1', '1'),
('5', 'Laos', 'ðŸ‡±ðŸ‡¦', 'LA', '1', '1'),
('6', 'Malaysia', 'ðŸ‡²ðŸ‡¾', 'MY', '1', '1'),
('7', 'Myanmar', 'ðŸ‡²ðŸ‡²', 'MM', '1', '1'),
('8', 'Philippines', 'ðŸ‡µðŸ‡­', 'PH', '1', '1'),
('9', 'Singapore', 'ðŸ‡¸ðŸ‡¬', 'SG', '1', '1'),
('10', 'Thailand', 'ðŸ‡¹ðŸ‡­', 'TH', '1', '1'),
('11', 'Timor-Leste', 'ðŸ‡¹ðŸ‡±', 'TL', '1', '1'),
('12', 'Vietnam', 'ðŸ‡»ðŸ‡³', 'VN', '1', '1'),
('13', 'Afghanistan', 'ðŸ‡¦ðŸ‡«', 'AF', '0', '1'),
('14', 'Albania', 'ðŸ‡¦ðŸ‡±', 'AL', '0', '1'),
('15', 'Algeria', 'ðŸ‡©ðŸ‡¿', 'DZ', '0', '1'),
('16', 'Andorra', 'ðŸ‡¦ðŸ‡©', 'AD', '0', '1'),
('17', 'Angola', 'ðŸ‡¦ðŸ‡´', 'AO', '0', '1'),
('18', 'Antigua and Barbuda', 'ðŸ‡¦ðŸ‡¬', 'AG', '0', '1'),
('19', 'Argentina', 'ðŸ‡¦ðŸ‡·', 'AR', '0', '1'),
('20', 'Armenia', 'ðŸ‡¦ðŸ‡²', 'AM', '0', '1'),
('21', 'Australia', 'ðŸ‡¦ðŸ‡º', 'AU', '0', '1'),
('22', 'Austria', 'ðŸ‡¦ðŸ‡¹', 'AT', '0', '1'),
('23', 'Azerbaijan', 'ðŸ‡¦ðŸ‡¿', 'AZ', '0', '1'),
('24', 'Bahamas', 'ðŸ‡§ðŸ‡¸', 'BS', '0', '1'),
('25', 'Bahrain', 'ðŸ‡§ðŸ‡­', 'BH', '0', '1'),
('26', 'Bangladesh', 'ðŸ‡§ðŸ‡©', 'BD', '0', '1'),
('27', 'Barbados', 'ðŸ‡§ðŸ‡§', 'BB', '0', '1'),
('28', 'Belarus', 'ðŸ‡§ðŸ‡¾', 'BY', '0', '1'),
('29', 'Belgium', 'ðŸ‡§ðŸ‡ª', 'BE', '0', '1'),
('30', 'Belize', 'ðŸ‡§ðŸ‡¿', 'BZ', '0', '1'),
('31', 'Benin', 'ðŸ‡§ðŸ‡¯', 'BJ', '0', '1'),
('32', 'Bhutan', 'ðŸ‡§ðŸ‡¹', 'BT', '0', '1'),
('33', 'Bolivia', 'ðŸ‡§ðŸ‡´', 'BO', '0', '1'),
('34', 'Bosnia and Herzegovina', 'ðŸ‡§ðŸ‡¦', 'BA', '0', '1'),
('35', 'Botswana', 'ðŸ‡§ðŸ‡¼', 'BW', '0', '1'),
('36', 'Brazil', 'ðŸ‡§ðŸ‡·', 'BR', '0', '1'),
('37', 'Brunei Darussalam', 'ðŸ‡§ðŸ‡³', 'BN', '0', '1'),
('38', 'Bulgaria', 'ðŸ‡§ðŸ‡¬', 'BG', '0', '1'),
('39', 'Burkina Faso', 'ðŸ‡§ðŸ‡«', 'BF', '0', '1'),
('40', 'Burundi', 'ðŸ‡§ðŸ‡®', 'BI', '0', '1'),
('41', 'Cabo Verde', 'ðŸ‡¨ðŸ‡»', 'CV', '0', '1'),
('42', 'Cambodia', 'ðŸ‡°ðŸ‡­', 'KH', '0', '1'),
('43', 'Cameroon', 'ðŸ‡¨ðŸ‡²', 'CM', '0', '1'),
('44', 'Canada', 'ðŸ‡¨ðŸ‡¦', 'CA', '0', '1'),
('45', 'Central African Republic', 'ðŸ‡¨ðŸ‡«', 'CF', '0', '1'),
('46', 'Chad', 'ðŸ‡¹ðŸ‡©', 'TD', '0', '1'),
('47', 'Chile', 'ðŸ‡¨ðŸ‡±', 'CL', '0', '1'),
('48', 'China', 'ðŸ‡¨ðŸ‡³', 'CN', '0', '1'),
('49', 'Colombia', 'ðŸ‡¨ðŸ‡´', 'CO', '0', '1'),
('50', 'Comoros', 'ðŸ‡°ðŸ‡²', 'KM', '0', '1');
INSERT INTO `countries` (`id`, `name`, `flag`, `code`, `is_priority`, `is_active`) VALUES
('51', 'Congo', 'ðŸ‡¨ðŸ‡¬', 'CG', '0', '1'),
('52', 'Costa Rica', 'ðŸ‡¨ðŸ‡·', 'CR', '0', '1'),
('53', 'Croatia', 'ðŸ‡­ðŸ‡·', 'HR', '0', '1'),
('54', 'Cuba', 'ðŸ‡¨ðŸ‡º', 'CU', '0', '1'),
('55', 'Cyprus', 'ðŸ‡¨ðŸ‡¾', 'CY', '0', '1'),
('56', 'Czech Republic', 'ðŸ‡¨ðŸ‡¿', 'CZ', '0', '1'),
('57', 'Denmark', 'ðŸ‡©ðŸ‡°', 'DK', '0', '1'),
('58', 'Djibouti', 'ðŸ‡©ðŸ‡¯', 'DJ', '0', '1'),
('59', 'Dominica', 'ðŸ‡©ðŸ‡²', 'DM', '0', '1'),
('60', 'Dominican Republic', 'ðŸ‡©ðŸ‡´', 'DO', '0', '1'),
('61', 'Ecuador', 'ðŸ‡ªðŸ‡¨', 'EC', '0', '1'),
('62', 'Egypt', 'ðŸ‡ªðŸ‡¬', 'EG', '0', '1'),
('63', 'El Salvador', 'ðŸ‡¸ðŸ‡»', 'SV', '0', '1'),
('64', 'Equatorial Guinea', 'ðŸ‡¬ðŸ‡¶', 'GQ', '0', '1'),
('65', 'Eritrea', 'ðŸ‡ªðŸ‡·', 'ER', '0', '1'),
('66', 'Estonia', 'ðŸ‡ªðŸ‡ª', 'EE', '0', '1'),
('67', 'Eswatini', 'ðŸ‡¸ðŸ‡¿', 'SZ', '0', '1'),
('68', 'Ethiopia', 'ðŸ‡ªðŸ‡¹', 'ET', '0', '1'),
('69', 'Fiji', 'ðŸ‡«ðŸ‡¯', 'FJ', '0', '1'),
('70', 'Finland', 'ðŸ‡«ðŸ‡®', 'FI', '0', '1'),
('71', 'France', 'ðŸ‡«ðŸ‡·', 'FR', '0', '1'),
('72', 'Gabon', 'ðŸ‡¬ðŸ‡¦', 'GA', '0', '1'),
('73', 'Gambia', 'ðŸ‡¬ðŸ‡²', 'GM', '0', '1'),
('74', 'Georgia', 'ðŸ‡¬ðŸ‡ª', 'GE', '0', '1'),
('75', 'Germany', 'ðŸ‡©ðŸ‡ª', 'DE', '0', '1'),
('76', 'Ghana', 'ðŸ‡¬ðŸ‡­', 'GH', '0', '1'),
('77', 'Greece', 'ðŸ‡¬ðŸ‡·', 'GR', '0', '1'),
('78', 'Grenada', 'ðŸ‡¬ðŸ‡©', 'GD', '0', '1'),
('79', 'Guatemala', 'ðŸ‡¬ðŸ‡¹', 'GT', '0', '1'),
('80', 'Guinea', 'ðŸ‡¬ðŸ‡³', 'GN', '0', '1'),
('81', 'Guinea-Bissau', 'ðŸ‡¬ðŸ‡¼', 'GW', '0', '1'),
('82', 'Guyana', 'ðŸ‡¬ðŸ‡¾', 'GY', '0', '1'),
('83', 'Haiti', 'ðŸ‡­ðŸ‡¹', 'HT', '0', '1'),
('84', 'Honduras', 'ðŸ‡­ðŸ‡³', 'HN', '0', '1'),
('85', 'Hungary', 'ðŸ‡­ðŸ‡º', 'HU', '0', '1'),
('86', 'Iceland', 'ðŸ‡®ðŸ‡¸', 'IS', '0', '1'),
('87', 'India', 'ðŸ‡®ðŸ‡³', 'IN', '0', '1'),
('88', 'Indonesia', 'ðŸ‡®ðŸ‡©', 'ID', '0', '1'),
('89', 'Iran', 'ðŸ‡®ðŸ‡·', 'IR', '0', '1'),
('90', 'Iraq', 'ðŸ‡®ðŸ‡¶', 'IQ', '0', '1'),
('91', 'Ireland', 'ðŸ‡®ðŸ‡ª', 'IE', '0', '1'),
('92', 'Israel', 'ðŸ‡®ðŸ‡±', 'IL', '0', '1'),
('93', 'Italy', 'ðŸ‡®ðŸ‡¹', 'IT', '0', '1'),
('94', 'Jamaica', 'ðŸ‡¯ðŸ‡²', 'JM', '0', '1'),
('95', 'Japan', 'ðŸ‡¯ðŸ‡µ', 'JP', '0', '1'),
('96', 'Jordan', 'ðŸ‡¯ðŸ‡´', 'JO', '0', '1'),
('97', 'Kazakhstan', 'ðŸ‡°ðŸ‡¿', 'KZ', '0', '1'),
('98', 'Kenya', 'ðŸ‡°ðŸ‡ª', 'KE', '0', '1'),
('99', 'Kiribati', 'ðŸ‡°ðŸ‡®', 'KI', '0', '1'),
('100', 'Kuwait', 'ðŸ‡°ðŸ‡¼', 'KW', '0', '1');
INSERT INTO `countries` (`id`, `name`, `flag`, `code`, `is_priority`, `is_active`) VALUES
('101', 'Kyrgyzstan', 'ðŸ‡°ðŸ‡¬', 'KG', '0', '1'),
('102', 'Laos', 'ðŸ‡±ðŸ‡¦', 'LA', '0', '1'),
('103', 'Latvia', 'ðŸ‡±ðŸ‡»', 'LV', '0', '1'),
('104', 'Lebanon', 'ðŸ‡±ðŸ‡§', 'LB', '0', '1'),
('105', 'Lesotho', 'ðŸ‡±ðŸ‡¸', 'LS', '0', '1'),
('106', 'Liberia', 'ðŸ‡±ðŸ‡·', 'LR', '0', '1'),
('107', 'Libya', 'ðŸ‡±ðŸ‡¾', 'LY', '0', '1'),
('108', 'Liechtenstein', 'ðŸ‡±ðŸ‡®', 'LI', '0', '1'),
('109', 'Lithuania', 'ðŸ‡±ðŸ‡¹', 'LT', '0', '1'),
('110', 'Luxembourg', 'ðŸ‡±ðŸ‡º', 'LU', '0', '1'),
('111', 'Madagascar', 'ðŸ‡²ðŸ‡¬', 'MG', '0', '1'),
('112', 'Malawi', 'ðŸ‡²ðŸ‡¼', 'MW', '0', '1'),
('113', 'Malaysia', 'ðŸ‡²ðŸ‡¾', 'MY', '0', '1'),
('114', 'Maldives', 'ðŸ‡²ðŸ‡»', 'MV', '0', '1'),
('115', 'Mali', 'ðŸ‡²ðŸ‡±', 'ML', '0', '1'),
('116', 'Malta', 'ðŸ‡²ðŸ‡¹', 'MT', '0', '1'),
('117', 'Marshall Islands', 'ðŸ‡²ðŸ‡­', 'MH', '0', '1'),
('118', 'Mauritania', 'ðŸ‡²ðŸ‡·', 'MR', '0', '1'),
('119', 'Mauritius', 'ðŸ‡²ðŸ‡º', 'MU', '0', '1'),
('120', 'Mexico', 'ðŸ‡²ðŸ‡½', 'MX', '0', '1'),
('121', 'Micronesia', 'ðŸ‡«ðŸ‡²', 'FM', '0', '1'),
('122', 'Moldova', 'ðŸ‡²ðŸ‡©', 'MD', '0', '1'),
('123', 'Monaco', 'ðŸ‡²ðŸ‡¨', 'MC', '0', '1'),
('124', 'Mongolia', 'ðŸ‡²ðŸ‡³', 'MN', '0', '1'),
('125', 'Montenegro', 'ðŸ‡²ðŸ‡ª', 'ME', '0', '1'),
('126', 'Morocco', 'ðŸ‡²ðŸ‡¦', 'MA', '0', '1'),
('127', 'Mozambique', 'ðŸ‡²ðŸ‡¿', 'MZ', '0', '1'),
('128', 'Myanmar', 'ðŸ‡²ðŸ‡²', 'MM', '0', '1'),
('129', 'Namibia', 'ðŸ‡³ðŸ‡¦', 'NA', '0', '1'),
('130', 'Nauru', 'ðŸ‡³ðŸ‡·', 'NR', '0', '1'),
('131', 'Nepal', 'ðŸ‡³ðŸ‡µ', 'NP', '0', '1'),
('132', 'Netherlands', 'ðŸ‡³ðŸ‡±', 'NL', '0', '1'),
('133', 'New Zealand', 'ðŸ‡³ðŸ‡¿', 'NZ', '0', '1'),
('134', 'Nicaragua', 'ðŸ‡³ðŸ‡®', 'NI', '0', '1'),
('135', 'Niger', 'ðŸ‡³ðŸ‡ª', 'NE', '0', '1'),
('136', 'Nigeria', 'ðŸ‡³ðŸ‡¬', 'NG', '0', '1'),
('137', 'North Korea', 'ðŸ‡°ðŸ‡µ', 'KP', '0', '1'),
('138', 'North Macedonia', 'ðŸ‡²ðŸ‡°', 'MK', '0', '1'),
('139', 'Norway', 'ðŸ‡³ðŸ‡´', 'NO', '0', '1'),
('140', 'Oman', 'ðŸ‡´ðŸ‡²', 'OM', '0', '1'),
('141', 'Pakistan', 'ðŸ‡µðŸ‡°', 'PK', '0', '1'),
('142', 'Palau', 'ðŸ‡µðŸ‡¼', 'PW', '0', '1'),
('143', 'Palestine', 'ðŸ‡µðŸ‡¸', 'PS', '0', '1'),
('144', 'Panama', 'ðŸ‡µðŸ‡¦', 'PA', '0', '1'),
('145', 'Papua New Guinea', 'ðŸ‡µðŸ‡¬', 'PG', '0', '1'),
('146', 'Paraguay', 'ðŸ‡µðŸ‡¾', 'PY', '0', '1'),
('147', 'Peru', 'ðŸ‡µðŸ‡ª', 'PE', '0', '1'),
('148', 'Philippines', 'ðŸ‡µðŸ‡­', 'PH', '0', '1'),
('149', 'Poland', 'ðŸ‡µðŸ‡±', 'PL', '0', '1'),
('150', 'Portugal', 'ðŸ‡µðŸ‡¹', 'PT', '0', '1');
INSERT INTO `countries` (`id`, `name`, `flag`, `code`, `is_priority`, `is_active`) VALUES
('151', 'Qatar', 'ðŸ‡¶ðŸ‡¦', 'QA', '0', '1'),
('152', 'Romania', 'ðŸ‡·ðŸ‡´', 'RO', '0', '1'),
('153', 'Russia', 'ðŸ‡·ðŸ‡º', 'RU', '0', '1'),
('154', 'Rwanda', 'ðŸ‡·ðŸ‡¼', 'RW', '0', '1'),
('155', 'Saint Kitts and Nevis', 'ðŸ‡°ðŸ‡³', 'KN', '0', '1'),
('156', 'Saint Lucia', 'ðŸ‡±ðŸ‡¨', 'LC', '0', '1'),
('157', 'Saint Vincent', 'ðŸ‡»ðŸ‡¨', 'VC', '0', '1'),
('158', 'Samoa', 'ðŸ‡¼ðŸ‡¸', 'WS', '0', '1'),
('159', 'San Marino', 'ðŸ‡¸ðŸ‡²', 'SM', '0', '1'),
('160', 'Sao Tome and Principe', 'ðŸ‡¸ðŸ‡¹', 'ST', '0', '1'),
('161', 'Saudi Arabia', 'ðŸ‡¸ðŸ‡¦', 'SA', '0', '1'),
('162', 'Senegal', 'ðŸ‡¸ðŸ‡³', 'SN', '0', '1'),
('163', 'Serbia', 'ðŸ‡·ðŸ‡¸', 'RS', '0', '1'),
('164', 'Seychelles', 'ðŸ‡¸ðŸ‡¨', 'SC', '0', '1'),
('165', 'Sierra Leone', 'ðŸ‡¸ðŸ‡±', 'SL', '0', '1'),
('166', 'Singapore', 'ðŸ‡¸ðŸ‡¬', 'SG', '0', '1'),
('167', 'Slovakia', 'ðŸ‡¸ðŸ‡°', 'SK', '0', '1'),
('168', 'Slovenia', 'ðŸ‡¸ðŸ‡®', 'SI', '0', '1'),
('169', 'Solomon Islands', 'ðŸ‡¸ðŸ‡§', 'SB', '0', '1'),
('170', 'Somalia', 'ðŸ‡¸ðŸ‡´', 'SO', '0', '1'),
('171', 'South Africa', 'ðŸ‡¿ðŸ‡¦', 'ZA', '0', '1'),
('172', 'South Korea', 'ðŸ‡°ðŸ‡·', 'KR', '0', '1'),
('173', 'South Sudan', 'ðŸ‡¸ðŸ‡¸', 'SS', '0', '1'),
('174', 'Spain', 'ðŸ‡ªðŸ‡¸', 'ES', '0', '1'),
('175', 'Sri Lanka', 'ðŸ‡±ðŸ‡°', 'LK', '0', '1'),
('176', 'Sudan', 'ðŸ‡¸ðŸ‡©', 'SD', '0', '1'),
('177', 'Suriname', 'ðŸ‡¸ðŸ‡·', 'SR', '0', '1'),
('178', 'Sweden', 'ðŸ‡¸ðŸ‡ª', 'SE', '0', '1'),
('179', 'Switzerland', 'ðŸ‡¨ðŸ‡­', 'CH', '0', '1'),
('180', 'Syria', 'ðŸ‡¸ðŸ‡¾', 'SY', '0', '1'),
('181', 'Taiwan', 'ðŸ‡¹ðŸ‡¼', 'TW', '0', '1'),
('182', 'Tajikistan', 'ðŸ‡¹ðŸ‡¯', 'TJ', '0', '1'),
('183', 'Tanzania', 'ðŸ‡¹ðŸ‡¿', 'TZ', '0', '1'),
('184', 'Thailand', 'ðŸ‡¹ðŸ‡­', 'TH', '0', '1'),
('185', 'Timor-Leste', 'ðŸ‡¹ðŸ‡±', 'TL', '0', '1'),
('186', 'Togo', 'ðŸ‡¹ðŸ‡¬', 'TG', '0', '1'),
('187', 'Tonga', 'ðŸ‡¹ðŸ‡´', 'TO', '0', '1'),
('188', 'Trinidad and Tobago', 'ðŸ‡¹ðŸ‡¹', 'TT', '0', '1'),
('189', 'Tunisia', 'ðŸ‡¹ðŸ‡³', 'TN', '0', '1'),
('190', 'Turkey', 'ðŸ‡¹ðŸ‡·', 'TR', '0', '1'),
('191', 'Turkmenistan', 'ðŸ‡¹ðŸ‡²', 'TM', '0', '1'),
('192', 'Tuvalu', 'ðŸ‡¹ðŸ‡»', 'TV', '0', '1'),
('193', 'Uganda', 'ðŸ‡ºðŸ‡¬', 'UG', '0', '1'),
('194', 'Ukraine', 'ðŸ‡ºðŸ‡¦', 'UA', '0', '1'),
('195', 'United Arab Emirates', 'ðŸ‡¦ðŸ‡ª', 'AE', '0', '1'),
('196', 'United Kingdom', 'ðŸ‡¬ðŸ‡§', 'GB', '0', '1'),
('197', 'United States', 'ðŸ‡ºðŸ‡¸', 'US', '0', '1'),
('198', 'Uruguay', 'ðŸ‡ºðŸ‡¾', 'UY', '0', '1'),
('199', 'Uzbekistan', 'ðŸ‡ºðŸ‡¿', 'UZ', '0', '1'),
('200', 'Vanuatu', 'ðŸ‡»ðŸ‡º', 'VU', '0', '1');
INSERT INTO `countries` (`id`, `name`, `flag`, `code`, `is_priority`, `is_active`) VALUES
('201', 'Vatican City', 'ðŸ‡»ðŸ‡¦', 'VA', '0', '1'),
('202', 'Venezuela', 'ðŸ‡»ðŸ‡ª', 'VE', '0', '1'),
('203', 'Vietnam', 'ðŸ‡»ðŸ‡³', 'VN', '0', '1'),
('204', 'Yemen', 'ðŸ‡¾ðŸ‡ª', 'YE', '0', '1'),
('205', 'Zambia', 'ðŸ‡¿ðŸ‡²', 'ZM', '0', '1'),
('206', 'Zimbabwe', 'ðŸ‡¿ðŸ‡¼', 'ZW', '0', '1');

-- --------------------------------------------------------
-- Table structure for `promos`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `promos`;
CREATE TABLE `promos` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(200) NOT NULL,
  `description` VARCHAR(500) NOT NULL,
  `discount` VARCHAR(50) NOT NULL,
  `valid_until` VARCHAR(50) NOT NULL,
  `code` VARCHAR(30) NOT NULL,
  `min_purchase` VARCHAR(50) NULL DEFAULT '',
  `is_active` TINYINT(1) NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `promos`
INSERT INTO `promos` (`id`, `title`, `description`, `discount`, `valid_until`, `code`, `min_purchase`, `is_active`) VALUES
('1', 'Diskon Awal Tahun', 'Nikmati diskon spesial untuk perjalanan awal tahun 2026', '15%', '28 Feb 2026', 'NEWYEAR15', 'Rp 500.000', '1'),
('2', 'Promo Weekend', 'Diskon khusus untuk perjalanan akhir pekan', '10%', '31 Des 2026', 'WEEKEND10', 'Rp 300.000', '1'),
('3', 'Flash Sale', 'Harga spesial untuk 100 pembeli pertama setiap hari', '25%', '30 Jun 2026', 'FLASH25', 'Rp 200.000', '1'),
('4', 'Member Baru', 'Diskon untuk pengguna baru Whoosh', '20%', '31 Des 2026', 'NEWUSER20', '', '1'),
('5', 'Promo Lebaran', 'Diskon mudik lebaran bersama Whoosh', '12%', '15 Apr 2026', 'LEBARAN12', 'Rp 400.000', '1');

-- --------------------------------------------------------
-- Table structure for `passengers`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `passengers`;
CREATE TABLE `passengers` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `name` VARCHAR(100) NOT NULL,
  `identity_no` VARCHAR(50) NOT NULL,
  `gender` VARCHAR(10) NOT NULL,
  `date_of_birth` VARCHAR(50) NOT NULL,
  `passenger_type` VARCHAR(20) NOT NULL,
  `discount_type` VARCHAR(20) NULL DEFAULT 'none',
  `country` VARCHAR(50) NULL DEFAULT 'Indonesia',
  `document_type` VARCHAR(30) NULL DEFAULT 'ID Card',
  `expiry_date` VARCHAR(50) NULL DEFAULT '',
  `whatsapp` VARCHAR(20) NOT NULL,
  `email` VARCHAR(150) NOT NULL,
  `is_saved` TINYINT(1) NULL DEFAULT 1,
  `created_at` DATETIME NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_passengers_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `passengers`
INSERT INTO `passengers` (`id`, `user_id`, `name`, `identity_no`, `gender`, `date_of_birth`, `passenger_type`, `discount_type`, `country`, `document_type`, `expiry_date`, `whatsapp`, `email`, `is_saved`, `created_at`) VALUES
('1', '2', 'Rasya', '0064373275164', 'Male', '20 Apr 2004', 'Adult', 'none', 'Indonesia', 'No. identitas', '29 May 2076', '83691524578', 'akunbackupzenn@gmail.com', '1', '2026-05-03 21:41:51.360');

-- --------------------------------------------------------
-- Table structure for `bookings`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `bookings`;
CREATE TABLE `bookings` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `booking_code` VARCHAR(20) NOT NULL,
  `origin_station` VARCHAR(100) NOT NULL,
  `destination_station` VARCHAR(100) NOT NULL,
  `departure_date` VARCHAR(50) NOT NULL,
  `departure_time` VARCHAR(10) NOT NULL,
  `arrival_time` VARCHAR(10) NOT NULL,
  `duration` INT NOT NULL,
  `coach_class` VARCHAR(20) NOT NULL,
  `ticket_count` INT NOT NULL DEFAULT 1,
  `price_per_ticket` INT NOT NULL,
  `total_price` INT NOT NULL,
  `selected_carriage` INT NOT NULL DEFAULT 1,
  `selected_seats` VARCHAR(200) NOT NULL DEFAULT '',
  `is_used` TINYINT(1) NOT NULL DEFAULT 0,
  `is_paid` TINYINT(1) NOT NULL DEFAULT 0,
  `booking_timestamp` BIGINT NOT NULL,
  `created_at` DATETIME NULL DEFAULT CURRENT_TIMESTAMP,
  `is_cancelled` TINYINT(1) NOT NULL DEFAULT 0,
  `refund_amount` INT NULL DEFAULT 0,
  `bank_name` VARCHAR(100) NULL,
  `account_no` VARCHAR(50) NULL,
  `account_holder` VARCHAR(100) NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_bookings_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `bookings`
INSERT INTO `bookings` (`id`, `user_id`, `booking_code`, `origin_station`, `destination_station`, `departure_date`, `departure_time`, `arrival_time`, `duration`, `coach_class`, `ticket_count`, `price_per_ticket`, `total_price`, `selected_carriage`, `selected_seats`, `is_used`, `is_paid`, `booking_timestamp`, `created_at`, `is_cancelled`, `refund_amount`, `bank_name`, `account_no`, `account_holder`) VALUES
('1', '2', 'WSH-34181G6C', 'Tegalluar', 'Padalarang', 'Senin, 04 Mei 2026', '06:05', '06:23', '18', 'EKONOMI', '1', '75000', '75000', '3', '1A', '0', '0', '1777819233419', '2026-05-03 21:40:34.810', '1', NULL, NULL, NULL, NULL),
('2', '2', 'WSH-8788RKQE', 'Padalarang', 'Halim', 'Senin, 04 Mei 2026', '06:23', '06:52', '29', 'VIP', '1', '600000', '600000', '1', '1A', '0', '0', '1777819468789', '2026-05-03 21:44:30.140', '1', NULL, NULL, NULL, NULL),
('3', '2', 'WSH-7872CA0N', 'Tegalluar', 'Halim', 'Senin, 04 Mei 2026', '06:05', '06:52', '47', 'VIP', '1', '600000', '600000', '1', '1A', '0', '1', '1777821547873', '2026-05-03 22:19:09.333', '0', '0', NULL, NULL, NULL),
('4', '2', 'WSH-3604A3TF', 'Halim', 'Karawang', 'Senin, 04 Mei 2026', '08:25', '08:42', '17', 'EKONOMI', '1', '100000', '100000', '3', '1F', '1', '1', '1777855663604', '2026-05-04 07:47:45.143', '0', '0', NULL, NULL, NULL),
('5', '2', 'WSH-28223HHA', 'Karawang', 'Halim', 'Senin, 04 Mei 2026', '10:14', '10:29', '15', 'EKONOMI', '1', '100000', '100000', '3', '1F', '1', '1', '1777855692822', '2026-05-04 07:48:14.343', '0', '0', NULL, NULL, NULL),
('6', '2', 'WSH-6452UZH6', 'Padalarang', 'Halim', 'Senin, 04 Mei 2026', '09:23', '09:52', '29', 'VIP', '1', '600000', '600000', '1', '1A', '0', '1', '1777858396452', '2026-05-04 08:33:18.120', '0', '0', NULL, NULL, NULL),
('7', '2', 'WSH-5413B6VM', 'Padalarang', 'Halim', 'Rabu, 06 Mei 2026', '06:53', '07:29', '29', 'VIP', '1', '600000', '600000', '1', '1A', '0', '1', '1777858485413', '2026-05-04 08:34:47.050', '1', '450000', 'BCA SOLITAIRE ', '08827363691633', 'Rasya Syahreza Maulana Zen '),
('8', '2', 'WSH-6389TG4K', 'Tegalluar', 'Halim', 'Senin, 04 Mei 2026', '14:05', '14:52', '47', 'VIP', '1', '600000', '600000', '1', '1A', '0', '1', '1777875486389', '2026-05-04 13:18:07.400', '0', '0', NULL, NULL, NULL),
('9', '2', 'WSH-7566LWQ2', 'Tegalluar', 'Halim', 'Selasa, 05 Mei 2026', '08:35', '09:29', '54', 'EKONOMI', '1', '325000', '325000', '3', '1F', '0', '0', '1777942557567', '2026-05-05 07:55:58.860', '1', '0', NULL, NULL, NULL),
('10', '2', 'WSH-03038Q3Q', 'Tegalluar', 'Halim', 'Selasa, 05 Mei 2026', '08:35', '09:29', '54', 'EKONOMI', '1', '325000', '325000', '3', '1F', '0', '1', '1777942630304', '2026-05-05 07:57:11.540', '0', '0', NULL, NULL, NULL),
('11', '2', 'WSH-174021KU', 'Tegalluar', 'Halim', 'Rabu, 06 Mei 2026', '06:05', '06:52', '47', 'VIP', '1', '600000', '600000', '1', '1A', '0', '1', '1777942731740', '2026-05-05 07:58:52.943', '1', '450000', 'BCA Solitare', '0887462562', 'Rasya Syahreza '),
('12', '3', 'WSH-8316NN8W', 'Tegalluar', 'Karawang', 'Senin, 10 Agu 2026', '09:35', '10:14', '39', 'EKONOMI', '1', '150000', '150000', '3', '1D', '1', '1', '1786324498316', '2026-08-10 08:14:59.230', '0', '0', NULL, NULL, NULL),
('13', '3', 'WSH-1288V2Y7', 'Tegalluar', 'Padalarang', 'Selasa, 11 Agu 2026', '06:05', '06:23', '18', 'EKONOMI', '1', '75000', '75000', '3', '2C', '0', '1', '1786330361289', '2026-08-10 09:52:42.333', '0', '0', NULL, NULL, NULL),
('14', '3', 'WSH-003491Y9', 'Tegalluar', 'Padalarang', 'Senin, 10 Agu 2026', '11:35', '11:53', '18', 'EKONOMI', '1', '75000', '75000', '3', '1F', '0', '1', '1786333830034', '2026-08-10 10:50:31.197', '0', '0', NULL, NULL, NULL);

-- --------------------------------------------------------
-- Table structure for `booking_passengers`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `booking_passengers`;
CREATE TABLE `booking_passengers` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `booking_id` INT NOT NULL,
  `passenger_id` INT NULL,
  `name` VARCHAR(100) NOT NULL,
  `identity_no` VARCHAR(50) NOT NULL,
  `passenger_type` VARCHAR(20) NOT NULL,
  `seat_number` VARCHAR(10) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_booking_passengers_booking_id` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_booking_passengers_passenger_id` FOREIGN KEY (`passenger_id`) REFERENCES `passengers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `booking_passengers`
INSERT INTO `booking_passengers` (`id`, `booking_id`, `passenger_id`, `name`, `identity_no`, `passenger_type`, `seat_number`) VALUES
('1', '1', NULL, 'Rasya', '', 'Adult', '1A'),
('2', '2', '1', 'Rasya', '0064373275164', 'Adult', '1A'),
('3', '3', '1', 'Rasya', '0064373275164', 'Adult', '1A'),
('4', '4', '1', 'Rasya', '0064373275164', 'Adult', '1F'),
('5', '5', '1', 'Rasya', '0064373275164', 'Adult', '1F'),
('6', '6', '1', 'Rasya', '0064373275164', 'Adult', '1A'),
('7', '7', '1', 'Rasya', '0064373275164', 'Adult', '1A'),
('8', '8', '1', 'Rasya', '0064373275164', 'Adult', '1A'),
('9', '9', '1', 'Rasya', '0064373275164', 'Adult', '1F'),
('10', '10', '1', 'Rasya', '0064373275164', 'Adult', '1F'),
('11', '11', '1', 'Rasya', '0064373275164', 'Adult', '1A'),
('12', '12', NULL, 'PPLG', '', 'Adult', '1D'),
('13', '13', NULL, 'PPLG', '', 'Adult', '2C'),
('14', '14', NULL, 'PPLG', '', 'Adult', '1F');

-- --------------------------------------------------------
-- Table structure for `activity_logs`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `activity_logs`;
CREATE TABLE `activity_logs` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `log_name` VARCHAR(255) NULL,
  `description` TEXT NOT NULL,
  `subject_type` VARCHAR(255) NULL,
  `subject_id` BIGINT NULL,
  `causer_type` VARCHAR(255) NULL,
  `causer_id` BIGINT NULL,
  `properties` TEXT NULL,
  `ip_address` VARCHAR(45) NULL,
  `user_agent` VARCHAR(255) NULL,
  `created_at` DATETIME NULL,
  `updated_at` DATETIME NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `activity_logs`
INSERT INTO `activity_logs` (`id`, `log_name`, `description`, `subject_type`, `subject_id`, `causer_type`, `causer_id`, `properties`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES
('1', 'auth', 'User logged in successfully', 'App\\Models\\AdminUser', '3', 'App\\Models\\AdminUser', '3', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-05-19 07:01:53.277', '2026-05-19 07:01:53.277'),
('2', 'auth', 'User logged in successfully', 'App\\Models\\AdminUser', '3', 'App\\Models\\AdminUser', '3', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-05-19 07:01:53.847', '2026-05-19 07:01:53.847'),
('3', 'auth', 'User logged in successfully', 'App\\Models\\AdminUser', '3', 'App\\Models\\AdminUser', '3', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-04 15:12:01.813', '2026-09-04 15:12:01.813'),
('4', 'auth', 'User logged out', NULL, NULL, 'App\\Models\\AdminUser', '3', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/152.0.0.0 Safari/537.36', '2026-09-04 15:12:17.893', '2026-09-04 15:12:17.893');

-- --------------------------------------------------------
-- Table structure for `migrations`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `migration` VARCHAR(255) NOT NULL,
  `batch` INT NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for `migrations`
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
('1', '2026_05_03_000001_create_whoossh_dashboard_tables', '1'),
('2', '2026_05_19_013502_create_activity_logs_table', '2');

SET FOREIGN_KEY_CHECKS = 1;
-- ========================================================
-- End of Dump
-- ========================================================
