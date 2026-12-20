/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.18-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: 127.0.0.1    Database: YOUTUBE
-- ------------------------------------------------------
-- Server version	10.11.18-MariaDB-0+deb12u1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `activity_logs`
--

DROP TABLE IF EXISTS `activity_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `activity_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `detail` text DEFAULT NULL,
  `subject_type` varchar(255) DEFAULT NULL,
  `subject_id` bigint(20) unsigned DEFAULT NULL,
  `metadata` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`metadata`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `activity_logs_user_id_foreign` (`user_id`),
  KEY `activity_logs_subject_type_subject_id_index` (`subject_type`,`subject_id`),
  CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_logs`
--

LOCK TABLES `activity_logs` WRITE;
/*!40000 ALTER TABLE `activity_logs` DISABLE KEYS */;
INSERT INTO `activity_logs` VALUES
(1,NULL,'Catálogo limpiado','93 videos eliminados para preparar un canal de prueba.',NULL,NULL,NULL,'2026-12-16 22:55:20','2026-12-16 22:55:20'),
(2,1,'YouTube conectado','Canal identificado: Darío Muñoz',NULL,NULL,NULL,'2026-12-16 23:28:44','2026-12-16 23:28:44'),
(3,1,'Conexión YouTube probada','Canal verificado: Darío Muñoz',NULL,NULL,NULL,'2026-12-16 23:30:49','2026-12-16 23:30:49'),
(4,1,'Ingesta por enlaces','1 incorporados · 0 duplicados','App\\Models\\VideoImport',2,NULL,'2026-12-16 23:41:25','2026-12-16 23:41:25'),
(5,1,'Ficha actualizada','[aNLySyXJowA] · Aerografia','App\\Models\\Video',94,NULL,'2026-12-16 23:46:31','2026-12-16 23:46:31'),
(6,1,'Decisión LIVE','[aNLySyXJowA] · demo','App\\Models\\VideoReview',188,NULL,'2026-12-16 23:47:09','2026-12-16 23:47:09'),
(7,NULL,'Catálogo limpiado','1 videos eliminados para preparar un canal de prueba.',NULL,NULL,NULL,'2026-12-17 10:26:01','2026-12-17 10:26:01'),
(8,1,'Ingesta por enlaces','1 incorporados · 0 duplicados · 1 con metadatos','App\\Models\\VideoImport',3,NULL,'2026-12-17 10:26:17','2026-12-17 10:26:17'),
(9,1,'Fuente sincronizada','[aNLySyXJowA] · aerografias.mp4','App\\Models\\Video',95,NULL,'2026-12-17 10:30:45','2026-12-17 10:30:45'),
(10,1,'Fuente sincronizada','[aNLySyXJowA] · aerografias.mp4','App\\Models\\Video',95,NULL,'2026-12-17 10:30:48','2026-12-17 10:30:48'),
(11,1,'Decisión WEB','[aNLySyXJowA] · demo','App\\Models\\VideoReview',189,NULL,'2026-12-17 10:31:39','2026-12-17 10:31:39'),
(12,1,'Decisión LIVE','[aNLySyXJowA] · pending','App\\Models\\VideoReview',190,NULL,'2026-12-17 10:31:47','2026-12-17 10:31:47'),
(13,1,'Decisión LIVE','[aNLySyXJowA] · demo','App\\Models\\VideoReview',190,NULL,'2026-12-17 10:32:04','2026-12-17 10:32:04'),
(14,1,'Video programado en DEMO','aerografias',NULL,NULL,NULL,'2026-12-17 10:37:13','2026-12-17 10:37:13'),
(15,1,'Live preparado','1 videos listos para prueba privada.',NULL,NULL,NULL,'2026-12-17 10:38:59','2026-12-17 10:38:59'),
(16,1,'Prueba privada solicitada','1 videos preparados.',NULL,NULL,NULL,'2026-12-17 10:40:15','2026-12-17 10:40:15'),
(17,1,'Live preparado','1 videos listos para prueba privada.',NULL,NULL,NULL,'2026-12-17 10:44:23','2026-12-17 10:44:23'),
(18,1,'Live preparado','1 videos listos para prueba privada.',NULL,NULL,NULL,'2026-12-17 10:46:08','2026-12-17 10:46:08'),
(19,1,'YouTube desconectado','Se eliminaron las credenciales almacenadas de esta cuenta.',NULL,NULL,NULL,'2026-12-17 10:55:46','2026-12-17 10:55:46'),
(20,1,'YouTube conectado','Canal identificado: Videografía GEC',NULL,NULL,NULL,'2026-12-17 11:07:57','2026-12-17 11:07:57'),
(21,1,'Conexión YouTube probada','Canal verificado: Videografía GEC',NULL,NULL,NULL,'2026-12-17 11:08:10','2026-12-17 11:08:10'),
(22,1,'Live preparado','1 videos listos para prueba privada.',NULL,NULL,NULL,'2026-12-17 11:09:15','2026-12-17 11:09:15'),
(23,1,'Prueba privada iniciada','1 videos enviados a YouTube Live.','App\\Models\\LiveRun',4,NULL,'2026-12-17 11:09:21','2026-12-17 11:09:21'),
(24,1,'Live diagnosticado','Diagnóstico: FFmpeg detenido · stream ready · salud noData · emisión ready. YouTube aún no cumple las condiciones para pasar a live.','App\\Models\\LiveRun',4,NULL,'2026-12-17 11:24:43','2026-12-17 11:24:43'),
(25,1,'Live diagnosticado','Diagnóstico: FFmpeg detenido · stream ready · salud noData · emisión ready. YouTube aún no cumple las condiciones para pasar a live.','App\\Models\\LiveRun',4,NULL,'2026-12-17 11:38:39','2026-12-17 11:38:39'),
(26,1,'Prueba privada iniciada','1 videos enviados a YouTube Live.','App\\Models\\LiveRun',4,NULL,'2026-12-17 11:41:32','2026-12-17 11:41:32'),
(27,1,'Live diagnosticado','Diagnóstico: FFmpeg activo · stream active · salud good · emisión live. Revisa el detalle técnico en Control.','App\\Models\\LiveRun',4,NULL,'2026-12-17 11:44:14','2026-12-17 11:44:14'),
(28,1,'Conexión YouTube probada','Canal verificado: Videografía GEC',NULL,NULL,NULL,'2026-12-17 13:07:18','2026-12-17 13:07:18'),
(29,1,'Live pausado','Emisión Live','App\\Models\\LiveRun',4,NULL,'2026-12-17 13:37:33','2026-12-17 13:37:33'),
(30,1,'Prueba privada iniciada','1 videos enviados a YouTube Live.','App\\Models\\LiveRun',4,NULL,'2026-12-17 13:38:09','2026-12-17 13:38:09'),
(31,1,'Ficha actualizada','[aNLySyXJowA] · aerografias','App\\Models\\Video',95,NULL,'2026-12-17 13:47:39','2026-12-17 13:47:39'),
(32,1,'Ingesta por enlaces','1 incorporados · 0 duplicados · 1 con metadatos','App\\Models\\VideoImport',4,NULL,'2026-12-17 13:53:53','2026-12-17 13:53:53'),
(33,1,'Fuente sincronizada','[k7glMyI6goQ] · Prueba Final - ECMAN.mp4','App\\Models\\Video',96,NULL,'2026-12-17 13:56:00','2026-12-17 13:56:00'),
(34,1,'Decisión LIVE','[k7glMyI6goQ] · demo','App\\Models\\VideoReview',192,NULL,'2026-12-17 13:56:28','2026-12-17 13:56:28'),
(35,1,'Ficha actualizada','[k7glMyI6goQ] · Prueba Final - ECMAN','App\\Models\\Video',96,NULL,'2026-12-17 13:57:03','2026-12-17 13:57:03'),
(36,1,'Parrilla Live creada','ecman · 1 videos','App\\Models\\LiveRun',5,NULL,'2026-12-17 13:57:48','2026-12-17 13:57:48'),
(37,NULL,'Live finalizado desde consola','Ejecución 4','App\\Models\\LiveRun',4,NULL,'2026-12-17 14:05:55','2026-12-17 14:05:55'),
(38,1,'Parrilla Live creada','ECMAN · 1 videos','App\\Models\\LiveRun',6,NULL,'2026-12-17 14:10:55','2026-12-17 14:10:55'),
(39,1,'Parrilla Live creada','otra prueba · 2 videos','App\\Models\\LiveRun',7,NULL,'2026-12-17 14:12:55','2026-12-17 14:12:55'),
(40,NULL,'Live iniciado automáticamente','ECMAN','App\\Models\\LiveRun',6,NULL,'2026-12-17 14:19:35','2026-12-17 14:19:35'),
(41,1,'Live diagnosticado','Diagnóstico: FFmpeg detenido · stream ready · salud noData · emisión ready. YouTube aún no cumple las condiciones para pasar a live.','App\\Models\\LiveRun',7,NULL,'2026-12-17 14:20:40','2026-12-17 14:20:40'),
(42,1,'Prueba privada iniciada','2 videos enviados a YouTube Live.','App\\Models\\LiveRun',7,NULL,'2026-12-17 14:21:09','2026-12-17 14:21:09'),
(43,1,'Conexión YouTube probada','Canal verificado: Videografía GEC',NULL,NULL,NULL,'2026-12-17 15:07:26','2026-12-17 15:07:26'),
(44,1,'Live diagnosticado','Diagnóstico: FFmpeg activo · stream active · salud good · emisión live. Revisa el detalle técnico en Control.','App\\Models\\LiveRun',7,NULL,'2026-12-17 15:07:32','2026-12-17 15:07:32'),
(45,1,'Ingesta por enlaces','1 incorporados · 0 duplicados · 1 con metadatos','App\\Models\\VideoImport',5,NULL,'2026-12-17 15:09:08','2026-12-17 15:09:08'),
(46,1,'Ficha actualizada','[A6xVAqO9clk] · 0331 123','App\\Models\\Video',97,NULL,'2026-12-17 15:10:16','2026-12-17 15:10:16'),
(47,1,'Decisión LIVE','[A6xVAqO9clk] · demo','App\\Models\\VideoReview',194,NULL,'2026-12-17 15:11:36','2026-12-17 15:11:36'),
(48,1,'Fuente sincronizada','[A6xVAqO9clk] · 0331 123.mp4','App\\Models\\Video',97,NULL,'2026-12-17 15:16:59','2026-12-17 15:16:59'),
(49,1,'Parrilla Live creada','Prueba 17 dic michipiti play · 2 videos','App\\Models\\LiveRun',8,NULL,'2026-12-17 15:21:02','2026-12-17 15:21:02'),
(50,NULL,'Live finalizado automáticamente','otra prueba reemplazado por Prueba 17 dic michipiti play','App\\Models\\LiveRun',7,NULL,'2026-12-17 15:25:02','2026-12-17 15:25:02'),
(51,1,'Live diagnosticado','Diagnóstico: FFmpeg detenido · stream ready · salud noData · emisión ready. YouTube aún no cumple las condiciones para pasar a live.','App\\Models\\LiveRun',8,NULL,'2026-12-17 15:28:47','2026-12-17 15:28:47'),
(52,1,'Live diagnosticado','Diagnóstico: FFmpeg detenido · stream ready · salud noData · emisión ready. YouTube aún no cumple las condiciones para pasar a live.','App\\Models\\LiveRun',8,NULL,'2026-12-17 15:29:31','2026-12-17 15:29:31'),
(53,1,'Prueba privada iniciada','2 videos enviados a YouTube Live.','App\\Models\\LiveRun',8,NULL,'2026-12-17 15:29:33','2026-12-17 15:29:33'),
(54,1,'Live diagnosticado','Diagnóstico: FFmpeg activo · stream active · salud good · emisión liveStarting. YouTube aún no cumple las condiciones para pasar a live. Revisa el detalle técnico en Control.','App\\Models\\LiveRun',8,NULL,'2026-12-17 15:29:41','2026-12-17 15:29:41'),
(55,1,'Live diagnosticado','Diagnóstico: FFmpeg detenido · stream inactive · salud noData · emisión complete. YouTube aún no cumple las condiciones para pasar a live. Revisa el detalle técnico en Control.','App\\Models\\LiveRun',8,NULL,'2026-12-18 14:50:33','2026-12-18 14:50:33'),
(56,NULL,'Catálogo limpiado','3 videos eliminados para preparar un canal de prueba.',NULL,NULL,NULL,'2026-12-18 14:51:34','2026-12-18 14:51:34'),
(57,NULL,'Catálogo aprobado para Live','100 videos aprobados para producción.',NULL,NULL,NULL,'2026-12-18 14:58:23','2026-12-18 14:58:23'),
(58,NULL,'Catálogo aprobado para Live','100 videos aprobados para producción.',NULL,NULL,NULL,'2026-12-18 15:00:14','2026-12-18 15:00:14'),
(59,1,'Cortinilla creada','CIERRE_ANIO_NUEVO_30S','App\\Models\\Cortinilla',1,NULL,'2026-12-19 23:13:38','2026-12-19 23:13:38'),
(60,1,'Cortinilla creada','CIERRE_NAVIDAD_30S','App\\Models\\Cortinilla',2,NULL,'2026-12-19 23:14:02','2026-12-19 23:14:02'),
(61,1,'Cortinilla creada','CIERRE_FIN_DEL_PILOTO_30S','App\\Models\\Cortinilla',3,NULL,'2026-12-19 23:14:22','2026-12-19 23:14:22'),
(62,1,'Cortinilla creada','CIERRE_30S','App\\Models\\Cortinilla',4,NULL,'2026-12-19 23:14:47','2026-12-19 23:14:47'),
(63,1,'Cortinilla creada','EXTRA_FELIZ_2027_08S (1)','App\\Models\\Cortinilla',5,NULL,'2026-12-19 23:15:05','2026-12-19 23:15:05'),
(64,1,'Cortinilla creada','EXTRA_FELICES_FIESTAS_07S (1)','App\\Models\\Cortinilla',6,NULL,'2026-12-19 23:15:34','2026-12-19 23:15:34'),
(65,1,'Cortinilla creada','MANANA_EN_LA_SENAL_12S','App\\Models\\Cortinilla',7,NULL,'2026-12-19 23:15:56','2026-12-19 23:15:56'),
(66,1,'Cortinilla creada','VUELVE_A_VER_12S','App\\Models\\Cortinilla',8,NULL,'2026-12-19 23:16:23','2026-12-19 23:16:23'),
(67,1,'Cortinilla creada','EXTRA_FELIZ_2027_08S','App\\Models\\Cortinilla',9,NULL,'2026-12-19 23:16:39','2026-12-19 23:16:39'),
(68,1,'Cortinilla creada','EXTRA_WEB_06S','App\\Models\\Cortinilla',10,NULL,'2026-12-19 23:17:02','2026-12-19 23:17:02'),
(69,1,'Cortinilla creada','APERTURA_08S','App\\Models\\Cortinilla',11,NULL,'2026-12-19 23:18:10','2026-12-19 23:18:10'),
(70,1,'Cortinilla creada','EXTRA_FELICES_FIESTAS_07S','App\\Models\\Cortinilla',12,NULL,'2026-12-19 23:18:55','2026-12-19 23:18:55'),
(71,1,'Cortinilla creada','A_CONTINUACION_05S','App\\Models\\Cortinilla',13,NULL,'2026-12-19 23:19:28','2026-12-19 23:19:28'),
(72,1,'Parrilla diaria con cortinillas importada','Quito, sus barrios y sus voces · 2026-12-21 · 19 elementos','App\\Models\\LiveRun',9,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(73,1,'Parrilla diaria con cortinillas importada','Montaña, velocidad y oficio · 2026-12-22 · 18 elementos','App\\Models\\LiveRun',10,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(74,1,'Parrilla diaria con cortinillas importada','Sabores y memorias de Quito · 2026-12-23 · 17 elementos','App\\Models\\LiveRun',11,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(75,1,'Parrilla diaria con cortinillas importada','Nochebuena en familia · 2026-12-24 · 16 elementos','App\\Models\\LiveRun',12,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(76,1,'Parrilla diaria con cortinillas importada','Navidad de historias y humor · 2026-12-25 · 18 elementos','App\\Models\\LiveRun',13,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(77,1,'Parrilla diaria con cortinillas importada','Las historias detrás de la camiseta · 2026-12-26 · 17 elementos','App\\Models\\LiveRun',14,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(78,1,'Parrilla diaria con cortinillas importada','La Pizarra y el mundo que cambia · 2026-12-28 · 18 elementos','App\\Models\\LiveRun',15,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(79,1,'Parrilla diaria con cortinillas importada','Paisajes, oficios y ciudad · 2026-12-29 · 20 elementos','App\\Models\\LiveRun',16,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(80,1,'Parrilla diaria con cortinillas importada','Pantallas, escenario y conversación · 2026-12-30 · 16 elementos','App\\Models\\LiveRun',17,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(81,1,'Parrilla diaria con cortinillas importada','Fin de año entre barrios y encuentros · 2026-12-31 · 17 elementos','App\\Models\\LiveRun',18,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(82,1,'Parrilla diaria con cortinillas importada','Año Nuevo con historias de superación · 2027-01-01 · 18 elementos','App\\Models\\LiveRun',19,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(83,1,'Parrilla diaria con cortinillas importada','Una mesa de ida y vuelta · 2027-01-02 · 17 elementos','App\\Models\\LiveRun',20,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(84,1,'Parrilla diaria con cortinillas importada','Memoria del deporte ecuatoriano · 2027-01-03 · 18 elementos','App\\Models\\LiveRun',21,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10');
/*!40000 ALTER TABLE `activity_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cortinillas`
--

DROP TABLE IF EXISTS `cortinillas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cortinillas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `family` varchar(255) DEFAULT NULL,
  `path` varchar(255) NOT NULL,
  `duration_seconds` int(10) unsigned NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `approved_live` tinyint(1) NOT NULL DEFAULT 1,
  `uploaded_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cortinillas_uploaded_by_foreign` (`uploaded_by`),
  CONSTRAINT `cortinillas_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cortinillas`
--

LOCK TABLES `cortinillas` WRITE;
/*!40000 ALTER TABLE `cortinillas` DISABLE KEYS */;
INSERT INTO `cortinillas` VALUES
(1,'CIERRE_ANIO_NUEVO_30S',NULL,NULL,'cortinillas/g5R5AoIlKnpXM4KWIvAvm6D1wCX9d9IaoFdiR44W.mp4',30,1,1,1,'2026-12-19 23:13:38','2026-12-19 23:13:38'),
(2,'CIERRE_NAVIDAD_30S',NULL,NULL,'cortinillas/xL13CF9DDGNjf5muZBup7gBO9KUf9O38VIVn9rsp.mp4',30,1,1,1,'2026-12-19 23:14:02','2026-12-19 23:14:02'),
(3,'CIERRE_FIN_DEL_PILOTO_30S',NULL,NULL,'cortinillas/Nz3cW6UzHI1wWui25QP0FDNbXHMmWSCdEnC66lmE.mp4',30,1,1,1,'2026-12-19 23:14:22','2026-12-19 23:14:22'),
(4,'CIERRE_30S',NULL,NULL,'cortinillas/DPKSqK8IbQWwJd1BUUVCdi9TSNzMcYlEQ4grPOvs.mp4',30,1,1,1,'2026-12-19 23:14:47','2026-12-19 23:14:47'),
(5,'EXTRA_FELIZ_2027_08S (1)',NULL,NULL,'cortinillas/9eyW4aQatlrTe8FvuFcZEvDeaGF5hURn5Q0F7wWy.mp4',8,1,1,1,'2026-12-19 23:15:05','2026-12-19 23:15:05'),
(6,'EXTRA_FELICES_FIESTAS_07S (1)',NULL,NULL,'cortinillas/Vh8J26iIdxVYFYZYBlB1cPaHIO9yOlWzEkmECj0X.mp4',7,1,1,1,'2026-12-19 23:15:34','2026-12-19 23:15:34'),
(7,'MANANA_EN_LA_SENAL_12S',NULL,NULL,'cortinillas/kedviVcLyozPHi0AWTxefKOdFOfOLOPL7CD87vOJ.mp4',12,1,1,1,'2026-12-19 23:15:56','2026-12-19 23:15:56'),
(8,'VUELVE_A_VER_12S',NULL,NULL,'cortinillas/cJUQndAhK8q5kK0CnL5sDB9IC9laFUaEeiolcg6Q.mp4',12,1,1,1,'2026-12-19 23:16:23','2026-12-19 23:16:23'),
(9,'EXTRA_FELIZ_2027_08S',NULL,NULL,'cortinillas/fGOeYfo0gcMr1YpAeVRrUZ4syE9FevuBUE0O67nN.mp4',8,1,1,1,'2026-12-19 23:16:39','2026-12-19 23:16:39'),
(10,'EXTRA_WEB_06S',NULL,NULL,'cortinillas/n6MGZ8htqb5uMia4ZOIWIRDbjwVF42qz0JUILsZv.mp4',6,1,1,1,'2026-12-19 23:17:02','2026-12-19 23:17:02'),
(11,'APERTURA_08S',NULL,NULL,'cortinillas/zUVCvTbaSHuioAw5kCbYAAVnYYRYJ4IZLSayoP2m.mp4',8,1,1,1,'2026-12-19 23:18:10','2026-12-19 23:18:10'),
(12,'EXTRA_FELICES_FIESTAS_07S',NULL,NULL,'cortinillas/phvGF0NnQBb8ma8vD1K9FsbovrIQdUJllox28Rhz.mp4',7,1,1,1,'2026-12-19 23:18:55','2026-12-19 23:18:55'),
(13,'A_CONTINUACION_05S',NULL,NULL,'cortinillas/6us5y75qm4OexkZOeHSOEJLP4eYKALNCsUcZiOCD.mp4',5,1,1,1,'2026-12-19 23:19:28','2026-12-19 23:19:28');
/*!40000 ALTER TABLE `cortinillas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `editorial_families`
--

DROP TABLE IF EXISTS `editorial_families`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `editorial_families` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `editorial_families_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `editorial_families`
--

LOCK TABLES `editorial_families` WRITE;
/*!40000 ALTER TABLE `editorial_families` DISABLE KEYS */;
INSERT INTO `editorial_families` VALUES
(1,'Arte / entretenimiento',0,1,'2026-12-17 12:33:53','2026-12-17 12:33:53'),
(2,'Conocimiento / bienestar',1,1,'2026-12-17 12:33:53','2026-12-17 12:33:53'),
(3,'Deportes / perfiles',2,1,'2026-12-17 12:33:53','2026-12-17 12:33:53'),
(4,'Diálogos sin Sombrero / cultura',3,1,'2026-12-17 12:33:53','2026-12-17 12:33:53'),
(5,'En el Sillón / entrevistas personales',4,1,'2026-12-17 12:33:53','2026-12-17 12:33:53'),
(6,'Gastando Suela / ciudad',5,1,'2026-12-17 12:33:53','2026-12-17 12:33:53'),
(7,'Gastronomía',6,1,'2026-12-17 12:33:53','2026-12-17 12:33:53'),
(8,'Sociedad / territorio',7,1,'2026-12-17 12:33:53','2026-12-17 12:33:53');
/*!40000 ALTER TABLE `editorial_families` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `live_run_cortinilla`
--

DROP TABLE IF EXISTS `live_run_cortinilla`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `live_run_cortinilla` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `live_run_id` bigint(20) unsigned NOT NULL,
  `cortinilla_id` bigint(20) unsigned NOT NULL,
  `position` int(10) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `live_run_cortinilla_live_run_id_cortinilla_id_unique` (`live_run_id`,`cortinilla_id`),
  KEY `live_run_cortinilla_cortinilla_id_foreign` (`cortinilla_id`),
  KEY `live_run_cortinilla_live_run_id_position_index` (`live_run_id`,`position`),
  CONSTRAINT `live_run_cortinilla_cortinilla_id_foreign` FOREIGN KEY (`cortinilla_id`) REFERENCES `cortinillas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `live_run_cortinilla_live_run_id_foreign` FOREIGN KEY (`live_run_id`) REFERENCES `live_runs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `live_run_cortinilla`
--

LOCK TABLES `live_run_cortinilla` WRITE;
/*!40000 ALTER TABLE `live_run_cortinilla` DISABLE KEYS */;
/*!40000 ALTER TABLE `live_run_cortinilla` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `live_run_items`
--

DROP TABLE IF EXISTS `live_run_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `live_run_items` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `live_run_id` bigint(20) unsigned NOT NULL,
  `video_id` bigint(20) unsigned DEFAULT NULL,
  `cortinilla_id` bigint(20) unsigned DEFAULT NULL,
  `item_type` varchar(20) NOT NULL,
  `position` int(10) unsigned NOT NULL,
  `seconds` int(10) unsigned NOT NULL,
  `cue` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `live_run_items_video_id_foreign` (`video_id`),
  KEY `live_run_items_cortinilla_id_foreign` (`cortinilla_id`),
  KEY `live_run_items_live_run_id_position_index` (`live_run_id`,`position`),
  CONSTRAINT `live_run_items_cortinilla_id_foreign` FOREIGN KEY (`cortinilla_id`) REFERENCES `cortinillas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `live_run_items_live_run_id_foreign` FOREIGN KEY (`live_run_id`) REFERENCES `live_runs` (`id`) ON DELETE CASCADE,
  CONSTRAINT `live_run_items_video_id_foreign` FOREIGN KEY (`video_id`) REFERENCES `videos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=230 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `live_run_items`
--

LOCK TABLES `live_run_items` WRITE;
/*!40000 ALTER TABLE `live_run_items` DISABLE KEYS */;
INSERT INTO `live_run_items` VALUES
(1,9,NULL,11,'cortinilla',1,8,'APERTURA','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(2,9,98,NULL,'video',2,746,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(3,9,99,NULL,'video',3,714,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(4,9,NULL,13,'cortinilla',4,5,'SIGUE_01','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(5,9,100,NULL,'video',5,1210,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(6,9,101,NULL,'video',6,917,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(7,9,102,NULL,'video',7,1943,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(8,9,103,NULL,'video',8,1080,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(9,9,NULL,13,'cortinilla',9,5,'SIGUE_02','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(10,9,104,NULL,'video',10,2299,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(11,9,105,NULL,'video',11,1039,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(12,9,NULL,7,'cortinilla',12,12,'PROMO_PROGRAMACION','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(13,9,106,NULL,'video',13,422,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(14,9,NULL,13,'cortinilla',14,5,'SIGUE_03','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(15,9,107,NULL,'video',15,2718,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(16,9,108,NULL,'video',16,102,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(17,9,109,NULL,'video',17,168,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(18,9,110,NULL,'video',18,1042,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(19,9,NULL,4,'cortinilla',19,22,'CIERRE','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(20,10,NULL,11,'cortinilla',1,8,'APERTURA','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(21,10,111,NULL,'video',2,647,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(22,10,112,NULL,'video',3,1650,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(23,10,NULL,13,'cortinilla',4,5,'SIGUE_01','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(24,10,113,NULL,'video',5,1704,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(25,10,114,NULL,'video',6,1585,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(26,10,115,NULL,'video',7,595,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(27,10,116,NULL,'video',8,684,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(28,10,NULL,13,'cortinilla',9,5,'SIGUE_02','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(29,10,117,NULL,'video',10,3074,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(30,10,NULL,7,'cortinilla',11,12,'PROMO_PROGRAMACION','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(31,10,118,NULL,'video',12,836,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(32,10,119,NULL,'video',13,271,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(33,10,120,NULL,'video',14,973,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(34,10,NULL,13,'cortinilla',15,5,'SIGUE_03','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(35,10,121,NULL,'video',16,1049,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(36,10,122,NULL,'video',17,1332,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(37,10,NULL,4,'cortinilla',18,10,'CIERRE','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(38,11,NULL,11,'cortinilla',1,8,'APERTURA','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(39,11,123,NULL,'video',2,1299,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(40,11,124,NULL,'video',3,825,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(41,11,NULL,13,'cortinilla',4,5,'SIGUE_01','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(42,11,125,NULL,'video',5,2323,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(43,11,126,NULL,'video',6,2989,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(44,11,NULL,13,'cortinilla',7,5,'SIGUE_02','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(45,11,127,NULL,'video',8,512,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(46,11,128,NULL,'video',9,482,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(47,11,129,NULL,'video',10,329,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(48,11,NULL,7,'cortinilla',11,12,'PROMO_PROGRAMACION','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(49,11,130,NULL,'video',12,2433,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(50,11,131,NULL,'video',13,667,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(51,11,NULL,13,'cortinilla',14,5,'SIGUE_03','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(52,11,132,NULL,'video',15,1737,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(53,11,133,NULL,'video',16,804,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(54,11,NULL,4,'cortinilla',17,13,'CIERRE','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(55,12,NULL,11,'cortinilla',1,8,'APERTURA','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(56,12,134,NULL,'video',2,378,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(57,12,NULL,13,'cortinilla',3,5,'SIGUE_01','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(58,12,135,NULL,'video',4,2259,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(59,12,136,NULL,'video',5,3393,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(60,12,NULL,13,'cortinilla',6,5,'SIGUE_02','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(61,12,137,NULL,'video',7,2144,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(62,12,138,NULL,'video',8,587,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(63,12,NULL,7,'cortinilla',9,12,'PROMO_PROGRAMACION','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(64,12,139,NULL,'video',10,3020,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(65,12,NULL,13,'cortinilla',11,5,'SIGUE_03','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(66,12,140,NULL,'video',12,613,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(67,12,141,NULL,'video',13,408,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(68,12,142,NULL,'video',14,1064,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(69,12,143,NULL,'video',15,534,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(70,12,NULL,2,'cortinilla',16,9,'CIERRE','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(71,13,NULL,11,'cortinilla',1,8,'APERTURA','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(72,13,144,NULL,'video',2,662,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(73,13,145,NULL,'video',3,611,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(74,13,NULL,13,'cortinilla',4,5,'SIGUE_01','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(75,13,146,NULL,'video',5,1893,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(76,13,147,NULL,'video',6,2381,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(77,13,148,NULL,'video',7,623,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(78,13,149,NULL,'video',8,568,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(79,13,NULL,13,'cortinilla',9,5,'SIGUE_02','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(80,13,150,NULL,'video',10,1503,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(81,13,151,NULL,'video',11,1325,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(82,13,NULL,7,'cortinilla',12,12,'PROMO_PROGRAMACION','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(83,13,152,NULL,'video',13,689,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(84,13,153,NULL,'video',14,1232,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(85,13,154,NULL,'video',15,283,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(86,13,NULL,13,'cortinilla',16,5,'SIGUE_03','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(87,13,155,NULL,'video',17,2630,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(88,13,NULL,2,'cortinilla',18,29,'CIERRE','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(89,14,NULL,11,'cortinilla',1,8,'APERTURA','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(90,14,156,NULL,'video',2,356,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(91,14,NULL,13,'cortinilla',3,5,'SIGUE_01','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(92,14,157,NULL,'video',4,3232,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(93,14,158,NULL,'video',5,1829,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(94,14,159,NULL,'video',6,618,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(95,14,160,NULL,'video',7,344,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(96,14,161,NULL,'video',8,564,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(97,14,NULL,13,'cortinilla',9,5,'SIGUE_02','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(98,14,162,NULL,'video',10,557,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(99,14,163,NULL,'video',11,1314,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(100,14,164,NULL,'video',12,839,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(101,14,NULL,7,'cortinilla',13,12,'PROMO_PROGRAMACION','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(102,14,165,NULL,'video',14,1355,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(103,14,NULL,13,'cortinilla',15,5,'SIGUE_03','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(104,14,166,NULL,'video',16,3392,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(105,14,NULL,4,'cortinilla',17,28,'CIERRE','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(106,15,NULL,11,'cortinilla',1,8,'APERTURA','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(107,15,142,NULL,'video',2,1064,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(108,15,177,NULL,'video',3,1379,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(109,15,NULL,13,'cortinilla',4,5,'SIGUE_01','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(110,15,178,NULL,'video',5,1572,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(111,15,179,NULL,'video',6,2428,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(112,15,NULL,13,'cortinilla',7,5,'SIGUE_02','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(113,15,180,NULL,'video',8,882,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(114,15,181,NULL,'video',9,1461,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(115,15,NULL,7,'cortinilla',10,12,'PROMO_PROGRAMACION','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(116,15,182,NULL,'video',11,2426,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(117,15,183,NULL,'video',12,706,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(118,15,NULL,13,'cortinilla',13,5,'SIGUE_03','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(119,15,98,NULL,'video',14,746,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(120,15,138,NULL,'video',15,587,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(121,15,131,NULL,'video',16,667,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(122,15,128,NULL,'video',17,482,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(123,15,NULL,4,'cortinilla',18,13,'CIERRE','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(124,16,NULL,11,'cortinilla',1,8,'APERTURA','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(125,16,152,NULL,'video',2,689,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(126,16,184,NULL,'video',3,709,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(127,16,185,NULL,'video',4,413,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(128,16,NULL,13,'cortinilla',5,5,'SIGUE_01','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(129,16,104,NULL,'video',6,2299,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(130,16,150,NULL,'video',7,1503,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(131,16,154,NULL,'video',8,283,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(132,16,119,NULL,'video',9,271,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(133,16,99,NULL,'video',10,714,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(134,16,NULL,13,'cortinilla',11,5,'SIGUE_02','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(135,16,109,NULL,'video',12,168,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(136,16,134,NULL,'video',13,378,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(137,16,112,NULL,'video',14,1650,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(138,16,NULL,7,'cortinilla',15,12,'PROMO_PROGRAMACION','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(139,16,137,NULL,'video',16,2144,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(140,16,145,NULL,'video',17,611,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(141,16,NULL,13,'cortinilla',18,5,'SIGUE_03','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(142,16,186,NULL,'video',19,2568,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(143,16,NULL,4,'cortinilla',20,30,'CIERRE','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(144,17,NULL,11,'cortinilla',1,8,'APERTURA','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(145,17,153,NULL,'video',2,1232,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(146,17,110,NULL,'video',3,1042,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(147,17,NULL,13,'cortinilla',4,5,'SIGUE_01','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(148,17,151,NULL,'video',5,1325,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(149,17,157,NULL,'video',6,3232,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(150,17,NULL,13,'cortinilla',7,5,'SIGUE_02','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(151,17,163,NULL,'video',8,1314,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(152,17,NULL,7,'cortinilla',9,12,'PROMO_PROGRAMACION','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(153,17,139,NULL,'video',10,3020,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(154,17,148,NULL,'video',11,623,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(155,17,NULL,13,'cortinilla',12,5,'SIGUE_03','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(156,17,144,NULL,'video',13,662,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(157,17,122,NULL,'video',14,1332,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(158,17,159,NULL,'video',15,618,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(159,17,NULL,4,'cortinilla',16,22,'CIERRE','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(160,18,NULL,11,'cortinilla',1,8,'APERTURA','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(161,18,101,NULL,'video',2,917,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(162,18,103,NULL,'video',3,1080,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(163,18,NULL,13,'cortinilla',4,5,'SIGUE_01','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(164,18,100,NULL,'video',5,1210,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(165,18,136,NULL,'video',6,3393,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(166,18,106,NULL,'video',7,422,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(167,18,NULL,13,'cortinilla',8,5,'SIGUE_02','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(168,18,135,NULL,'video',9,2259,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(169,18,NULL,7,'cortinilla',10,12,'PROMO_PROGRAMACION','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(170,18,167,NULL,'video',11,1418,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(171,18,132,NULL,'video',12,1737,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(172,18,NULL,13,'cortinilla',13,5,'SIGUE_03','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(173,18,120,NULL,'video',14,973,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(174,18,160,NULL,'video',15,344,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(175,18,111,NULL,'video',16,647,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(176,18,NULL,1,'cortinilla',17,30,'CIERRE','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(177,19,NULL,11,'cortinilla',1,8,'APERTURA','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(178,19,129,NULL,'video',2,329,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(179,19,114,NULL,'video',3,1585,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(180,19,NULL,13,'cortinilla',4,5,'SIGUE_01','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(181,19,147,NULL,'video',5,2381,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(182,19,105,NULL,'video',6,1039,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(183,19,174,NULL,'video',7,587,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(184,19,164,NULL,'video',8,839,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(185,19,NULL,13,'cortinilla',9,5,'SIGUE_02','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(186,19,168,NULL,'video',10,1830,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(187,19,115,NULL,'video',11,595,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(188,19,NULL,7,'cortinilla',12,12,'PROMO_PROGRAMACION','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(189,19,169,NULL,'video',13,2402,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(190,19,116,NULL,'video',14,684,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(191,19,NULL,13,'cortinilla',15,5,'SIGUE_03','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(192,19,178,NULL,'video',16,1572,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(193,19,162,NULL,'video',17,557,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(194,19,NULL,1,'cortinilla',18,26,'CIERRE','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(195,20,NULL,11,'cortinilla',1,8,'APERTURA','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(196,20,127,NULL,'video',2,512,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(197,20,123,NULL,'video',3,1299,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(198,20,NULL,13,'cortinilla',4,5,'SIGUE_01','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(199,20,124,NULL,'video',5,825,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(200,20,172,NULL,'video',6,1656,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(201,20,125,NULL,'video',7,2323,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(202,20,NULL,13,'cortinilla',8,5,'SIGUE_02','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(203,20,140,NULL,'video',9,613,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(204,20,182,NULL,'video',10,2426,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(205,20,NULL,7,'cortinilla',11,12,'PROMO_PROGRAMACION','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(206,20,171,NULL,'video',12,500,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(207,20,186,NULL,'video',13,2568,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(208,20,NULL,13,'cortinilla',14,5,'SIGUE_03','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(209,20,149,NULL,'video',15,568,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(210,20,176,NULL,'video',16,1110,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(211,20,NULL,4,'cortinilla',17,21,'CIERRE','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(212,21,NULL,11,'cortinilla',1,8,'APERTURA','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(213,21,161,NULL,'video',2,564,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(214,21,158,NULL,'video',3,1829,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(215,21,NULL,13,'cortinilla',4,5,'SIGUE_01','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(216,21,187,NULL,'video',5,1647,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(217,21,113,NULL,'video',6,1704,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(218,21,133,NULL,'video',7,804,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(219,21,143,NULL,'video',8,534,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(220,21,NULL,13,'cortinilla',9,5,'SIGUE_02','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(221,21,126,NULL,'video',10,2989,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(222,21,NULL,7,'cortinilla',11,12,'PROMO_PROGRAMACION','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(223,21,118,NULL,'video',12,836,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(224,21,184,NULL,'video',13,709,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(225,21,156,NULL,'video',14,356,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(226,21,NULL,13,'cortinilla',15,5,'SIGUE_03','2026-12-19 23:56:10','2026-12-19 23:56:10'),
(227,21,177,NULL,'video',16,1379,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(228,21,121,NULL,'video',17,1049,NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(229,21,NULL,4,'cortinilla',18,19,'CIERRE','2026-12-19 23:56:10','2026-12-19 23:56:10');
/*!40000 ALTER TABLE `live_run_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `live_runs`
--

DROP TABLE IF EXISTS `live_runs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `live_runs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `status` varchar(30) NOT NULL DEFAULT 'draft',
  `youtube_lifecycle` varchar(255) DEFAULT NULL,
  `stream_status` varchar(255) DEFAULT NULL,
  `health_status` varchar(255) DEFAULT NULL,
  `items_count` int(10) unsigned NOT NULL DEFAULT 0,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `scheduled_start_at` datetime DEFAULT NULL,
  `duration_minutes` int(10) unsigned DEFAULT NULL,
  `duration_seconds` int(10) unsigned DEFAULT NULL,
  `broadcast_id` varchar(255) DEFAULT NULL,
  `stream_id` varchar(255) DEFAULT NULL,
  `ingestion_address` varchar(255) DEFAULT NULL,
  `stream_name` text DEFAULT NULL,
  `ffmpeg_pid` bigint(20) unsigned DEFAULT NULL,
  `ffmpeg_log_path` varchar(255) DEFAULT NULL,
  `error` text DEFAULT NULL,
  `youtube_error` text DEFAULT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `prepared_at` timestamp NULL DEFAULT NULL,
  `started_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `live_runs_created_by_foreign` (`created_by`),
  CONSTRAINT `live_runs_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `live_runs`
--

LOCK TABLES `live_runs` WRITE;
/*!40000 ALTER TABLE `live_runs` DISABLE KEYS */;
INSERT INTO `live_runs` VALUES
(9,'prepared',NULL,NULL,NULL,19,'Quito, sus barrios y sus voces','Quito, sus barrios y sus voces','2026-12-21 18:00:00',241,14457,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-12-19 23:56:10',NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(10,'prepared',NULL,NULL,NULL,18,'Montaña, velocidad y oficio','Montaña, velocidad y oficio','2026-12-22 18:00:00',241,14445,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-12-19 23:56:10',NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(11,'prepared',NULL,NULL,NULL,17,'Sabores y memorias de Quito','Sabores y memorias de Quito','2026-12-23 18:00:00',241,14448,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-12-19 23:56:10',NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(12,'prepared',NULL,NULL,NULL,16,'Nochebuena en familia','Nochebuena en familia','2026-12-24 18:00:00',241,14444,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-12-19 23:56:10',NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(13,'prepared',NULL,NULL,NULL,18,'Navidad de historias y humor','Navidad de historias y humor','2026-12-25 18:00:00',242,14464,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-12-19 23:56:10',NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(14,'prepared',NULL,NULL,NULL,17,'Las historias detrás de la camiseta','Las historias detrás de la camiseta','2026-12-26 18:00:00',242,14463,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-12-19 23:56:10',NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(15,'prepared',NULL,NULL,NULL,18,'La Pizarra y el mundo que cambia','La Pizarra y el mundo que cambia','2026-12-28 18:00:00',241,14448,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-12-19 23:56:10',NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(16,'prepared',NULL,NULL,NULL,20,'Paisajes, oficios y ciudad','Paisajes, oficios y ciudad','2026-12-29 18:00:00',242,14465,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-12-19 23:56:10',NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(17,'prepared',NULL,NULL,NULL,16,'Pantallas, escenario y conversación','Pantallas, escenario y conversación','2026-12-30 18:00:00',241,14457,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-12-19 23:56:10',NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(18,'prepared',NULL,NULL,NULL,17,'Fin de año entre barrios y encuentros','Fin de año entre barrios y encuentros','2026-12-31 18:00:00',242,14465,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-12-19 23:56:10',NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(19,'prepared',NULL,NULL,NULL,18,'Año Nuevo con historias de superación','Año Nuevo con historias de superación','2027-01-01 18:00:00',242,14461,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-12-19 23:56:10',NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(20,'prepared',NULL,NULL,NULL,17,'Una mesa de ida y vuelta','Una mesa de ida y vuelta','2027-01-02 18:00:00',241,14456,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-12-19 23:56:10',NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(21,'prepared',NULL,NULL,NULL,18,'Memoria del deporte ecuatoriano','Memoria del deporte ecuatoriano','2027-01-03 18:00:00',241,14454,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-12-19 23:56:10',NULL,'2026-12-19 23:56:10','2026-12-19 23:56:10');
/*!40000 ALTER TABLE `live_runs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES
(1,'0001_01_01_000000_create_users_table',1),
(2,'0001_01_01_000001_create_cache_table',1),
(3,'0001_01_01_000002_create_jobs_table',1),
(4,'2026_12_17_000003_create_roles_and_permissions_tables',2),
(5,'2026_12_17_000004_create_play_tables',2),
(6,'2026_12_17_000005_create_youtube_connections_table',3),
(7,'2026_12_17_000006_add_media_fields_to_videos_table',4),
(8,'2026_12_17_000007_create_live_runs_table',5),
(9,'2026_12_17_000008_add_youtube_fields_to_live_runs',6),
(10,'2026_12_17_000009_add_diagnostic_fields_to_live_runs',7),
(11,'2026_12_17_000010_create_editorial_families_table',8),
(12,'2026_12_17_000011_add_live_playlist_fields',9),
(13,'2026_12_18_000001_create_cortinillas_tables',10),
(14,'2026_12_20_000001_create_live_run_items_table',11),
(15,'2026_12_20_000002_add_duration_seconds_to_live_runs',11);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permission_role`
--

DROP TABLE IF EXISTS `permission_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `permission_role` (
  `permission_id` bigint(20) unsigned NOT NULL,
  `role_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `permission_role_role_id_foreign` (`role_id`),
  CONSTRAINT `permission_role_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `permission_role_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permission_role`
--

LOCK TABLES `permission_role` WRITE;
/*!40000 ALTER TABLE `permission_role` DISABLE KEYS */;
INSERT INTO `permission_role` VALUES
(1,1),
(2,1),
(3,1),
(4,1),
(5,1);
/*!40000 ALTER TABLE `permission_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES
(1,'play.access','Acceso a Michipiti Play','2026-12-16 22:42:14','2026-12-16 22:42:14'),
(2,'play.manage','Gestionar catálogo audiovisual','2026-12-16 22:42:14','2026-12-16 22:42:14'),
(3,'play.review','Revisar fichas Web y Live','2026-12-16 22:42:14','2026-12-16 22:42:14'),
(4,'play.schedule','Gestionar parrilla DEMO','2026-12-16 22:42:14','2026-12-16 22:42:14'),
(5,'play.control','Consultar control y auditoría','2026-12-16 22:42:14','2026-12-16 22:42:14');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promos`
--

DROP TABLE IF EXISTS `promos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `promos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `url` text NOT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `promos_created_by_foreign` (`created_by`),
  CONSTRAINT `promos_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promos`
--

LOCK TABLES `promos` WRITE;
/*!40000 ALTER TABLE `promos` DISABLE KEYS */;
/*!40000 ALTER TABLE `promos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_user`
--

DROP TABLE IF EXISTS `role_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_user` (
  `role_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`user_id`),
  KEY `role_user_user_id_foreign` (`user_id`),
  CONSTRAINT `role_user_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_user`
--

LOCK TABLES `role_user` WRITE;
/*!40000 ALTER TABLE `role_user` DISABLE KEYS */;
INSERT INTO `role_user` VALUES
(1,1);
/*!40000 ALTER TABLE `role_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES
(1,'administrator','Administrador','2026-12-16 22:42:14','2026-12-16 22:42:14');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `schedule_slots`
--

DROP TABLE IF EXISTS `schedule_slots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `schedule_slots` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `slot_key` char(36) NOT NULL,
  `video_id` bigint(20) unsigned NOT NULL,
  `live_run_id` bigint(20) unsigned DEFAULT NULL,
  `mode` varchar(10) NOT NULL,
  `starts_at` datetime NOT NULL,
  `seconds` int(10) unsigned NOT NULL,
  `estimated` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `schedule_slots_slot_key_unique` (`slot_key`),
  KEY `schedule_slots_video_id_foreign` (`video_id`),
  KEY `schedule_slots_created_by_foreign` (`created_by`),
  KEY `schedule_slots_mode_starts_at_index` (`mode`,`starts_at`),
  KEY `schedule_slots_live_run_id_starts_at_index` (`live_run_id`,`starts_at`),
  CONSTRAINT `schedule_slots_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `schedule_slots_live_run_id_foreign` FOREIGN KEY (`live_run_id`) REFERENCES `live_runs` (`id`) ON DELETE SET NULL,
  CONSTRAINT `schedule_slots_video_id_foreign` FOREIGN KEY (`video_id`) REFERENCES `videos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=159 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `schedule_slots`
--

LOCK TABLES `schedule_slots` WRITE;
/*!40000 ALTER TABLE `schedule_slots` DISABLE KEYS */;
INSERT INTO `schedule_slots` VALUES
(8,'d9fc94db-5c85-4496-b21c-da45bb5416da',98,9,'live','2026-12-21 18:00:08',746,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(9,'6a3b46a4-8a36-417a-ac64-7e0187837231',99,9,'live','2026-12-21 18:12:34',714,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(10,'4fca7482-a317-4c14-84e8-0ae8f5f12d90',100,9,'live','2026-12-21 18:24:33',1210,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(11,'24e9a8d6-a227-4b03-9c2d-b2ab5114e4df',101,9,'live','2026-12-21 18:44:43',917,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(12,'eb7068eb-b29b-482b-8f10-273337d424f5',102,9,'live','2026-12-21 19:00:00',1943,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(13,'1c3a142b-0cb1-4ee5-a0df-4369067a8e26',103,9,'live','2026-12-21 19:32:23',1080,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(14,'4ca4a3cc-cc47-46e6-983d-77f98cc42182',104,9,'live','2026-12-21 19:50:28',2299,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(15,'fbbc964a-0726-4ffb-995c-176a63bc5141',105,9,'live','2026-12-21 20:28:47',1039,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(16,'b90f5b38-eb59-414d-8b94-bd827f224516',106,9,'live','2026-12-21 20:46:18',422,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(17,'ae8fcfc7-b1c6-4050-81f1-0e37958c3479',107,9,'live','2026-12-21 20:53:25',2718,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(18,'d2e9ab95-25d3-40a3-bbc8-65ecf33c3d58',108,9,'live','2026-12-21 21:38:43',102,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(19,'14254219-663b-4a3a-add5-dd4d6e7859ea',109,9,'live','2026-12-21 21:40:25',168,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(20,'2dd05d5a-96ab-40e5-8f29-821f821833db',110,9,'live','2026-12-21 21:43:13',1042,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(21,'3883fac2-3041-43f1-9a61-927be946adc9',111,10,'live','2026-12-22 18:00:08',647,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(22,'2eaa5c53-3065-413e-970e-f3b36dbe6bfa',112,10,'live','2026-12-22 18:10:55',1650,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(23,'7b717508-db61-46ca-be99-ac8f1ced1a12',113,10,'live','2026-12-22 18:38:30',1704,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(24,'889b4af1-8827-4709-83be-60f025fe9da1',114,10,'live','2026-12-22 19:06:54',1585,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(25,'e0dc88d0-eafc-4e45-9f91-1cecab1038f1',115,10,'live','2026-12-22 19:33:19',595,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(26,'aec9e7b0-b34e-4983-80d2-ebabe3b8bbb5',116,10,'live','2026-12-22 19:43:14',684,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(27,'5d5df755-04e1-4f7d-9819-acb802a3f343',117,10,'live','2026-12-22 19:54:43',3074,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(28,'7b6775c5-ff95-4248-8efd-635f6470fcf6',118,10,'live','2026-12-22 20:46:09',836,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(29,'5341afef-52ad-4527-860f-e91a735a94f1',119,10,'live','2026-12-22 21:00:05',271,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(30,'ab2d5642-fd4e-44db-9cdc-e973925bc3a4',120,10,'live','2026-12-22 21:04:36',973,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(31,'d3deea63-f94e-4dbd-b56c-7db0916af9b0',121,10,'live','2026-12-22 21:20:54',1049,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(32,'64448e92-5574-4d94-85dd-296429c01d4d',122,10,'live','2026-12-22 21:38:23',1332,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(33,'b01b4f3f-d031-46a5-8e84-2a52819cfec8',123,11,'live','2026-12-23 18:00:08',1299,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(34,'a0517803-0ffd-4c96-b14b-fb5e3c2da504',124,11,'live','2026-12-23 18:21:47',825,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(35,'326b44b5-e8c9-407d-848b-3df7bb4480db',125,11,'live','2026-12-23 18:35:37',2323,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(36,'c15459c1-8e19-48fa-b162-112be0fb4d21',126,11,'live','2026-12-23 19:14:20',2989,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(37,'00813c7b-bd00-4153-8074-2ce050c806b3',127,11,'live','2026-12-23 20:04:14',512,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(38,'9aa0634a-359b-489b-806c-2702b7cb6e9b',128,11,'live','2026-12-23 20:12:46',482,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(39,'b444ac47-ce49-4762-b4ca-ab5a6ea9d119',129,11,'live','2026-12-23 20:20:48',329,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(40,'fcc797b2-a9d6-4726-b7d4-241179aeae08',130,11,'live','2026-12-23 20:26:29',2433,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(41,'18648668-297f-4aad-b1ef-9191c4ab0c48',131,11,'live','2026-12-23 21:07:02',667,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(42,'c2be1cdb-7000-44ca-8041-76fe41369b2c',132,11,'live','2026-12-23 21:18:14',1737,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(43,'071b4ef2-6c38-4bbc-b5a4-218ec4bf1a70',133,11,'live','2026-12-23 21:47:11',804,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(44,'d55cb498-41b5-4a87-a964-c83a0101c59f',134,12,'live','2026-12-24 18:00:08',378,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(45,'4d29cfef-0071-469b-a332-9cc74050951e',135,12,'live','2026-12-24 18:06:31',2259,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(46,'a7cb6227-caf5-4eb6-bc29-484f8a0769f4',136,12,'live','2026-12-24 18:44:10',3393,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(47,'ae20ff0a-33ee-4e7b-8ea0-e343b5935dca',137,12,'live','2026-12-24 19:40:48',2144,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(48,'41786bb4-d117-4f9f-a151-46e9ac232f9f',138,12,'live','2026-12-24 20:16:32',587,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(49,'bf491ef7-af18-47de-9870-35c6290f292d',139,12,'live','2026-12-24 20:26:31',3020,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(50,'264f1d75-8137-4b0a-b43a-86c085a59214',140,12,'live','2026-12-24 21:16:56',613,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(51,'e06a7be6-9761-4c11-9190-1c03b3fbc45a',141,12,'live','2026-12-24 21:27:09',408,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(52,'94fb9d16-01e6-4ebb-ae85-e9ec660d12d2',142,12,'live','2026-12-24 21:33:57',1064,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(53,'15c5773c-d43f-4e2f-a7e7-931b71e538b1',143,12,'live','2026-12-24 21:51:41',534,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(54,'cf61e456-45df-40d5-9de2-3a4d09564135',144,13,'live','2026-12-25 18:00:08',662,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(55,'cf73b764-d2e6-4f73-9829-7a8367047942',145,13,'live','2026-12-25 18:11:10',611,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(56,'62218b06-fad5-4402-8523-91c631c7077f',146,13,'live','2026-12-25 18:21:26',1893,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(57,'9833dfbe-23d2-41a4-97f9-159481758770',147,13,'live','2026-12-25 18:52:59',2381,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(58,'2d5ed13d-4c04-4c00-bf8d-ea5646053af0',148,13,'live','2026-12-25 19:32:40',623,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(59,'61d3233b-7b15-4524-a15d-e3d6dc92d83f',149,13,'live','2026-12-25 19:43:03',568,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(60,'b42bb27f-2b91-42e5-ad42-e46d78570f48',150,13,'live','2026-12-25 19:52:36',1503,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(61,'088b4f8a-a62f-46c6-a0c4-334c1aa2e0b5',151,13,'live','2026-12-25 20:17:39',1325,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(62,'a491c442-c42d-439e-af88-cd52a3f9ba18',152,13,'live','2026-12-25 20:39:56',689,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(63,'40a87e4a-f2a8-4d55-aa0e-57c02da56899',153,13,'live','2026-12-25 20:51:25',1232,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(64,'69a74ab7-3760-4459-bd4f-47e15556b650',154,13,'live','2026-12-25 21:11:57',283,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(65,'6fdd3fec-6758-449f-8dca-a408c86f720b',155,13,'live','2026-12-25 21:16:45',2630,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(66,'80e6c56b-0292-4288-829d-92d6e8017973',156,14,'live','2026-12-26 18:00:08',356,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(67,'446262d1-0fd9-4baf-a0ac-90d88b098e48',157,14,'live','2026-12-26 18:06:09',3232,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(68,'6b5eaa4d-8597-4b20-9bfe-1ad8712f506f',158,14,'live','2026-12-26 19:00:01',1829,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(69,'0803446d-f875-4ceb-8274-8a79b054f712',159,14,'live','2026-12-26 19:30:30',618,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(70,'01d6572d-383e-4cfd-ba0f-bae0c4248634',160,14,'live','2026-12-26 19:40:48',344,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(71,'4fb74db0-c278-49c4-bfb4-4276a7beabb4',161,14,'live','2026-12-26 19:46:32',564,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(72,'2bd7cc50-ab61-4ced-9258-a193b6ed656a',162,14,'live','2026-12-26 19:56:01',557,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(73,'0944abaa-71af-4ca2-a128-85a6db775f5d',163,14,'live','2026-12-26 20:05:18',1314,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(74,'c3c123fb-61c7-4173-b2a3-79b7755a98cd',164,14,'live','2026-12-26 20:27:12',839,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(75,'313235c2-0ae7-4311-973b-1bddf14ee831',165,14,'live','2026-12-26 20:41:23',1355,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(76,'6b046d15-3c63-49c7-a7a1-75995a05f344',166,14,'live','2026-12-26 21:04:03',3392,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(77,'654d4bd6-345f-4948-a280-431176c1be00',142,15,'live','2026-12-28 18:00:08',1064,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(78,'879ffd8e-b65d-491b-ae84-6c838fb1a51a',177,15,'live','2026-12-28 18:17:52',1379,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(79,'26dbdac2-debb-4596-9d45-2d3939d55857',178,15,'live','2026-12-28 18:40:56',1572,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(80,'97f81715-227e-4d87-a997-fda133fea9c0',179,15,'live','2026-12-28 19:07:08',2428,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(81,'0a172c87-5486-470c-baae-6415d36aea65',180,15,'live','2026-12-28 19:47:41',882,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(82,'a71f4af7-1c30-42f0-aa28-11c0d4473a76',181,15,'live','2026-12-28 20:02:23',1461,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(83,'0f5f1837-1f58-4261-998a-6c4cd977813d',182,15,'live','2026-12-28 20:26:56',2426,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(84,'ccfeeb83-e0dc-4be9-88a8-9af23ada1579',183,15,'live','2026-12-28 21:07:22',706,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(85,'7502c972-ae9d-4a54-8ffb-4f01df0aedf2',98,15,'live','2026-12-28 21:19:13',746,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(86,'60b82bc0-9288-4726-ab44-12c2cb24a342',138,15,'live','2026-12-28 21:31:39',587,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(87,'26658724-fb8d-4683-a408-c187c2ffa2d5',131,15,'live','2026-12-28 21:41:26',667,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(88,'032ed079-4dfc-429e-9a0c-db330ea9a244',128,15,'live','2026-12-28 21:52:33',482,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(89,'53106146-54da-431f-8719-f82117ce7042',152,16,'live','2026-12-29 18:00:08',689,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(90,'c825bfa8-536e-4790-b19f-1ab14e8b70f8',184,16,'live','2026-12-29 18:11:37',709,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(91,'8a493db4-33c6-4f3e-a035-cbe84320f91e',185,16,'live','2026-12-29 18:23:26',413,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(92,'8c092ac2-6dc7-4382-9fb1-1215880c43cc',104,16,'live','2026-12-29 18:30:24',2299,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(93,'9fb5e4de-11fb-42fb-a1a7-5e66c61e5b62',150,16,'live','2026-12-29 19:08:43',1503,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(94,'f9be5e30-8132-4b28-841e-1196530aa969',154,16,'live','2026-12-29 19:33:46',283,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(95,'4b44e816-643d-49f3-83fc-80a3abc43a0f',119,16,'live','2026-12-29 19:38:29',271,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(96,'ccab0da4-7d0d-496f-8b62-2a055c6bdf32',99,16,'live','2026-12-29 19:43:00',714,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(97,'b02d1ebe-7bb1-4a74-9b43-a685e9a187ea',109,16,'live','2026-12-29 19:54:59',168,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(98,'153bc79a-875a-4095-abfc-a70962af231a',134,16,'live','2026-12-29 19:57:47',378,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(99,'7f227706-48e5-48ea-8be1-67ce7ec2f95d',112,16,'live','2026-12-29 20:04:05',1650,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(100,'aecba13b-4dbc-4096-aecc-679c507d53ae',137,16,'live','2026-12-29 20:31:47',2144,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(101,'3e69434f-b6cf-4574-a7a3-b11743391203',145,16,'live','2026-12-29 21:07:31',611,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(102,'fedf5110-7697-4d0c-bff3-beb02fc3d747',186,16,'live','2026-12-29 21:17:47',2568,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(103,'7775a9cf-3fba-422a-826b-b0af7cd93ffa',153,17,'live','2026-12-30 18:00:08',1232,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(104,'d547f481-e258-40dd-8397-ce42e421d7b3',110,17,'live','2026-12-30 18:20:40',1042,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(105,'3b507c71-1584-4303-8c98-235e4fb09d38',151,17,'live','2026-12-30 18:38:07',1325,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(106,'270afb7c-94f1-4369-a90e-fafc4c85ca83',157,17,'live','2026-12-30 19:00:12',3232,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(107,'ad8cfab7-6ee0-4ae5-96ba-dc71005b1084',163,17,'live','2026-12-30 19:54:09',1314,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(108,'47790e29-8034-4ee5-8832-a34ba7d75434',139,17,'live','2026-12-30 20:16:15',3020,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(109,'c0979823-8248-44d9-8f92-469e65366fc7',148,17,'live','2026-12-30 21:06:35',623,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(110,'a74f6e7f-16cb-4379-ae10-7af11ac4246a',144,17,'live','2026-12-30 21:17:03',662,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(111,'55e0f280-60d9-44c8-951c-4032c916a64e',122,17,'live','2026-12-30 21:28:05',1332,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(112,'d58d8a86-fc0c-4791-ad8c-857662ab801f',159,17,'live','2026-12-30 21:50:17',618,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(113,'055c8170-1f5b-4db3-8493-b5af18df0a72',101,18,'live','2026-12-31 18:00:08',917,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(114,'29f41ba4-21cc-4de1-abb9-ab4241a4af60',103,18,'live','2026-12-31 18:15:25',1080,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(115,'4be3751d-1afc-4cbc-9169-116ff8bd9ab1',100,18,'live','2026-12-31 18:33:30',1210,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(116,'416c3f98-9863-46dc-adcf-d4ae00f82682',136,18,'live','2026-12-31 18:53:40',3393,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(117,'1d352668-14fb-4fe9-8429-2b98417a0e3e',106,18,'live','2026-12-31 19:50:13',422,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(118,'96647178-b07b-4da6-9519-a2e5d5a71c61',135,18,'live','2026-12-31 19:57:20',2259,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(119,'8484d23d-89ed-4b3c-866d-d77036d02699',167,18,'live','2026-12-31 20:35:11',1418,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(120,'c5a8150b-5e38-4627-aa2c-c81359aec6cc',132,18,'live','2026-12-31 20:58:49',1737,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(121,'cbbd29d9-f6e5-4bcd-b0d1-8b9a4e23cc2b',120,18,'live','2026-12-31 21:27:51',973,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(122,'713ed68d-a2ef-4ef0-8338-ac37cb59358e',160,18,'live','2026-12-31 21:44:04',344,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(123,'8b48e08c-f4d1-4d43-ace9-e4c0e265c284',111,18,'live','2026-12-31 21:49:48',647,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(124,'1368884d-2530-4f31-a34f-25cb5168f5e9',129,19,'live','2027-01-01 18:00:08',329,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(125,'cb094c17-f9fa-4c99-9b37-7c1a082bb2e2',114,19,'live','2027-01-01 18:05:37',1585,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(126,'0b30a257-2f3c-4d05-b994-bada5223d7f1',147,19,'live','2027-01-01 18:32:07',2381,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(127,'bd047b0a-7a7e-4d62-8928-19b63f4b217d',105,19,'live','2027-01-01 19:11:48',1039,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(128,'7676722f-6e2c-41af-93f2-fab50c4201a8',174,19,'live','2027-01-01 19:29:07',587,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(129,'58bdb879-ab1d-437c-b4d8-cfb211d3384b',164,19,'live','2027-01-01 19:38:54',839,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(130,'50c1d438-4368-438b-8914-6c71a242ac16',168,19,'live','2027-01-01 19:52:58',1830,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(131,'5e821744-786c-4dc2-aaae-a86c0c20408f',115,19,'live','2027-01-01 20:23:28',595,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(132,'3ad919db-6557-4777-ae19-a2344a207968',169,19,'live','2027-01-01 20:33:35',2402,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(133,'bfb01ba1-fd31-4972-ada0-9e4b04cce7db',116,19,'live','2027-01-01 21:13:37',684,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(134,'26795219-8b88-45f6-b756-507afec0096b',178,19,'live','2027-01-01 21:25:06',1572,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(135,'f072ec57-9202-4565-bd06-be21457259e1',162,19,'live','2027-01-01 21:51:18',557,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(136,'740d47a2-72bf-4fb2-8307-a8b9b44efc5e',127,20,'live','2027-01-02 18:00:08',512,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(137,'f1844329-00f1-4b15-bd3d-da43ba14f4dc',123,20,'live','2027-01-02 18:08:40',1299,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(138,'335dbbe7-9b02-41a1-94e2-7a2e9367bc81',124,20,'live','2027-01-02 18:30:24',825,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(139,'848effa5-2d5a-4208-98cf-ff13f8be40eb',172,20,'live','2027-01-02 18:44:09',1656,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(140,'44bf259c-9b6f-4e4d-b27e-1183c8d753a9',125,20,'live','2027-01-02 19:11:45',2323,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(141,'e836fbbe-d248-4abb-a43e-75a356221e24',140,20,'live','2027-01-02 19:50:33',613,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(142,'d806752d-9b65-4aad-8883-213c21168fb7',182,20,'live','2027-01-02 20:00:46',2426,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(143,'d783a5f7-9607-4880-9535-0d0c3f3cbb2e',171,20,'live','2027-01-02 20:41:24',500,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(144,'94e9f7e0-c158-49e4-b12d-d1774d9c31bd',186,20,'live','2027-01-02 20:49:44',2568,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(145,'856d7d9e-6938-4792-9aad-ce2219406d72',149,20,'live','2027-01-02 21:32:37',568,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(146,'f035a074-3772-4638-8178-ce3cf6c82c92',176,20,'live','2027-01-02 21:42:05',1110,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(147,'9d00d873-5bf2-45e3-bd47-64358aae9d90',161,21,'live','2027-01-03 18:00:08',564,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(148,'065d58f8-fd2a-4779-85eb-69e8f6e6080a',158,21,'live','2027-01-03 18:09:32',1829,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(149,'d8787d7d-7a1c-4e97-9bc6-1c0e2b00489a',187,21,'live','2027-01-03 18:40:06',1647,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(150,'c2f78ce3-7b27-43a4-a305-92c9c670c92e',113,21,'live','2027-01-03 19:07:33',1704,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(151,'7c87f7eb-498f-404e-898a-df6af60c295c',133,21,'live','2027-01-03 19:35:57',804,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(152,'0db8c19c-4b28-49e4-8cff-c6826d1f56d4',143,21,'live','2027-01-03 19:49:21',534,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(153,'ef07ac89-5e57-4ed5-8c47-7672cddb1086',126,21,'live','2027-01-03 19:58:20',2989,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(154,'9b694b6a-853e-4cb2-9d82-dfa2741d970a',118,21,'live','2027-01-03 20:48:21',836,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(155,'8b8764b3-042c-4921-8750-8118a04dcca8',184,21,'live','2027-01-03 21:02:17',709,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(156,'ec5d0d4f-adfa-40eb-9c34-a098421e7bf1',156,21,'live','2027-01-03 21:14:06',356,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(157,'04366b5c-70d1-40cc-8c13-ce4d683bd805',177,21,'live','2027-01-03 21:20:07',1379,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10'),
(158,'8fc7a194-bac8-4178-a94f-b1212a1591da',121,21,'live','2027-01-03 21:43:06',1049,0,1,'2026-12-19 23:56:10','2026-12-19 23:56:10');
/*!40000 ALTER TABLE `schedule_slots` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES
('0BitfVC5O2g515kkYRmB0KbyfpzNFfjtPQ0lv9Oc',NULL,'170.106.72.178','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTo0OntzOjY6Il90b2tlbiI7czo0MDoieWtnbEw0SVY5TWU1QU5aYkZiMUxPazJOV0FDMW1PaXBFRmNaa0FIMSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797695789),
('0OmwxzDSyAuwp103N5CT47V9vQwuNYTpiBsp8g2w',NULL,'172.236.228.218','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiN2F3R2hOQTR0eWRXb25EOUJrQmlnUUxXTW1Hek5QejYxeGZybnlwdSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797715232),
('0TT3csJ2ldlEk3Vd5sTqTLwNvcL7HtlpmbR6ia9j',NULL,'45.138.12.41','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoicXZtMU13cTJEMmFmalA0OXl3UFJlMHNCSzdCa0QzY0lWWnBlcjV5bCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vaG95LWVjLmNvbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797701347),
('1fRBRTHWYVLkQjQV7UYxbRYMwVUKboZBK1McTJcc',NULL,'93.95.230.154','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMUJndWtleTdiQ1dhOEY4TjdQWnNIQXVKejZnV1kyR21ISnRLOHZEMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797740999),
('2EW8obJHAQkZZAcFIT1nQ1lB1RWF5bE1Xv8XB1XC',NULL,'82.24.142.25','Mozilla/5.0 (compatible; DomainTitles/1.0)','YTo0OntzOjY6Il90b2tlbiI7czo0MDoicFJLamJxaFpvVmh5RGZYNklwR29mclY2bDVlSUp2WEhMbVFsRkhUdiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vaG95LWVjLmNvbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797695173),
('2ZNL2WjFjoWEo92sIwKyQqPF0M0MotXBRImZrwxZ',NULL,'172.239.71.245','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiNTZJTGRmbENMOTBrWGJwNFlScWhoQVJCMWltRVFQNWU5Q0ZwMDQyeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797727513),
('3jfKPPgno7O3fK2ChSwHITOH1r3Q33OFyiCEB5ii',NULL,'169.40.142.144','Mozilla/5.0','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiS2ZxdHZRY2dSZENiVDBaOEVjVGRvMUFabWU4RnVPQngxbTA0WVhQTSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797729969),
('3XRI7brlDCfCrOzuH4ltiHN8NtCtJiKotddfp7vJ',NULL,'66.228.53.78','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTDB6Tjh5ZzhVWk1jdnpwZE1lUE15UUVwdmFnU050bUpzN0lTMFNjbyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797743851),
('47TQpSp41iu135Ca06qcnISTg08eXGXNgLmSXDOg',NULL,'173.255.225.25','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3lVbFhqcEIyNldTdE5NckhVeHhNSHdvT2taSm8yRTVVcTJPTmhkNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797709483),
('4BhZke08VlWX2gZzybJeoua3IuXKNcznfaIEAvfZ',NULL,'138.197.13.185','Mozilla/4.0 (compatible; MSIE 9.0; Windows NT 10.0; .NET4.0C; .NET4.0E; .NET CLR 2.0.50727; .NET CLR 3.0.30729; .NET CLR 3.5.30729)','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiRGpydFNFQlhkQ1QxeWN2OG5zSVFndTE1QUdYcXppSzFIcDV4YjB0byI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797700140),
('4DVJq4t18ABYJWe0giFrB2eUrtxtZzY6uQG4nFSP',NULL,'172.236.228.222','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ0NQVVVCa2szQmo1ODhIWDFOaG9rNUEzRzVsdThDQnhrbUZGSkFHUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797719801),
('4SgD7hHgOhOb6M2RlZYmDNYu92MFiQJtCIuaCEJP',NULL,'66.132.224.241','','YTo0OntzOjY6Il90b2tlbiI7czo0MDoicWdkWHBZcDU3UHZzRXJWRUtEV21vN1ZYa01kOXJ4bFhzSVNyQUFLSyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMzoiaHR0cDovLzg5LjEyNy4yMzUuMzA6ODIiO31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMzoiaHR0cDovLzg5LjEyNy4yMzUuMzA6ODIiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797722242),
('4W9KlGJbEPWB9cZjxcHDKFCeaWXEqGzgOfmWnpqH',NULL,'45.74.28.158','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUnZhOUttaXZnTjFEdm1yRmNsdjVjWGVVVDM1QjhKcURFUHlWTmtwMCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797699726),
('5UlBIxH0BCiRueMjyeDewtbowCr5mfkj0PddAXoA',NULL,'50.116.52.87','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/83.0.4103.61 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoid1JaelZUbjZEYjQzZ3oxTzB3Y2Z0RmJPQUFaaVM2bFpmT2M1WTQ2ZCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797719029),
('6qpPK0ALE5fpxWkCnTtWcN5u3umDk0nf8odZABQm',NULL,'172.105.128.13','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoieTFaaXpCQldRWE5YSWx6Z0NUNEhLN0VsNXU3ZDhFTUF1Nnd0cmRYMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797715596),
('6WzEXBk3S94XWT0FQkE4tzX6URC6hics29zkn7dC',NULL,'45.77.247.237','','YToyOntzOjY6Il90b2tlbiI7czo0MDoiQVQzZVVYamFrbGNmOWoxSXE2N2tVM1hWRzFaSXJkTDNBaE02aU9oaCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797704601),
('6xUYbErEwkjAd4QXq8wPERKU1A23qN7SBhZzg3nt',1,'179.49.50.70','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','YTo2OntzOjY6Il90b2tlbiI7czo0MDoidGVRcG50OXNNQUlBVE5nSmVKMDR6NldrVVVkRm10alhCdWx4RHhUSiI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjI3OiJodHRwczovL2hveS1lYy5jb20vcGFycmlsbGEiO3M6NToicm91dGUiO3M6ODoicGFycmlsbGEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjY0OiIzMWE5NTAwMzViYWNkM2U5MjQwMTcxZThjMzMzYjYzZWI2YjY1YjE1OTE3NDNlYjQ2NjU0MWU0MjUxODlhNzc2Ijt9',1797743016),
('7qzBaHp1AicvN7o9RLdpOqZ0ty27V97HOuRFQjRd',NULL,'148.113.157.68','vadum-scanner/1 (+https://vadum.net/)','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiOTR6aDVaMndZbVUxY2k5SWYxRlEwdVB1NUVkWU04cWdBSnhCRnFqNiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vaG95LWVjLmNvbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797734154),
('8jRKEjTrXfJU5gbgbIqCGWu5trozcGxJCYcZirb9',NULL,'66.132.224.241','Mozilla/5.0 (compatible; CensysInspect/1.1; +https://about.censys.io/)','YTo0OntzOjY6Il90b2tlbiI7czo0MDoidkFhTXJNaG1PQm9zaWdja0ZGQUlXMWJxR2RNZEM3Y3NRbHhyMlFZciI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMzoiaHR0cDovLzg5LjEyNy4yMzUuMzA6ODIiO31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMzoiaHR0cDovLzg5LjEyNy4yMzUuMzA6ODIiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797722246),
('8jtYiouzD6dfscaEbY1pWmTp8xW7de1byHOs7fQy',NULL,'172.239.71.245','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoibzliQU05VTJEZm9ScU5HeU4zNG9MdGxGaTl5amZNUXgweVlZblNjVSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797727512),
('8lLbdRFHuORPNSJry4XscFSBrQxHGHgYoKBRUH9d',NULL,'154.51.242.243','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_6) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/15.1 Safari/605.1.15','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiWFdaOGVaNG43MkM4ajNOMWhmdnRwOHlRQVBidkxqWFNMeFpoZThMbyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797713758),
('a1wgxsxjfNQqtWCkUKkiGDCQWFAReEM1S6n3Bz3A',NULL,'66.132.224.241','Mozilla/5.0 (compatible; CensysInspect/1.1; +https://about.censys.io/)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiaThHc0V4dUlSWEdWOEkxbzFFaUFCYmxkeExKa0pweFZLaW95eWNBNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly84OS4xMjcuMjM1LjMwOjgyL2xvZ2luIjtzOjU6InJvdXRlIjtzOjU6ImxvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797722246),
('agqaiCatPM3M40dvGdwGv3KsM05ffnuwQjLh1gTe',NULL,'130.12.181.225','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:133.0) Gecko/20100101 Firefox/133.0','YTo0OntzOjY6Il90b2tlbiI7czo0MDoianlrQmhDaEh2MzdwaVhSQWJlR1NzazVQSmlHWDNqMGloa0NrT3U1biI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czo0OToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwLz8lM0NwbGF5JTNFd2l0aG1lJTNDJTJGJTNFPSI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjI3OiJodHRwczovLzg5LjEyNy4yMzUuMzAvbG9naW4iO3M6NToicm91dGUiO3M6NToibG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1797698032),
('AjMd3xCTP2X6FDpOicXCC3BNwgQS4TqjVktSXH3L',NULL,'172.236.228.224','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlJIYmxMOG04OGllMENSS1d4ejVSekF1Y1piMk5HTG53Q3AyRHd6QSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797705269),
('AQVobFGZSsypVOo3aHRRjrcTlMHzZcnxENmVZgFY',NULL,'142.93.224.21','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiT0txRndMSGpoZHdNbFpyNHdrcHNxelZwOE54WFo2bHN6bERpbkNmNiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797735615),
('ATqfKVAWbi0Znu4AwBKFh825jmeYmxeze3RGTwom',NULL,'138.197.13.185','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiVWNhUkZBV09WYk9vdktHbzdXSWhYeWlva3Y2clFKOWRpYWU1Z2g4cCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797700139),
('bQAKXxVDW1eU3QpP4D667OdM5ecVO8MJx0LW7QIH',NULL,'66.132.195.196','Mozilla/5.0 (compatible; CensysInspect/1.1; +https://about.censys.io/)','YTozOntzOjY6Il90b2tlbiI7czo0MDoicHhYbW9sN3gwUmEyaGVOa3ltV3ZkQnJQMk9TR3VBdm8xT2tldHRURyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797722366),
('BX4UWC5ETRhx8VMqpeS2O3qC2Hm6Kgk4QG2r2TXE',NULL,'132.232.242.146','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiYzR5NzFoV0xYYjFlNnBqSnFqYTZJTFVMcHk4a05nSHUyb1ZibW5IWiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vaG95LWVjLmNvbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797714262),
('cEJKNWfnYsykv6fDsk4bCawHXNWzZNcl9vRM7u9A',NULL,'66.228.53.78','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoidzZwSEZWd0VYZ3Z1MUFINlhZcWhRcXdWMzM5dkNMazlDdHBYYlVldSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797743851),
('CRxEtboB98tzy80Au4LLoUDa88VxHyZADyz0RljN',NULL,'94.231.206.38','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:134.0) Gecko/20100101 Firefox/134.0','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiYWRDMEh3clhodDdHcWxNYncxNnNJbXE5QUtSVW4xTnJGY2FjdG5sTSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797728969),
('D95fBYgd0faPP9ao3o7wbRdF6Cjjukxfe0WfD1U7',NULL,'172.104.11.51','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZjFmb3BBNm5UcDBEcVA4REhIalJUOG1zOWlETlExQzJOZWt0MWVpdiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797700227),
('dB3F2Yv2rEoVg5bONDIBNtdmYrGZT0oRjrR4xENJ',NULL,'66.228.40.100','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoidFlEQ3hqZXVNWVI1WTd2SGlmVkliS0VwZFdlRnF4MlhYT0VMTmVjeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797695887),
('dko1IWWO6H7kB7iX4zY8K5LtEHnAAQFkKzURilq5',NULL,'66.228.53.4','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTkZzUmRrM1o2VXdmWWJoN0JmdTFTZmhZOEI0ZTZEM0lrdzhjUUpsWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797732203),
('dUQNZnTOibHElR3AIwDfHSorrMGlAHhaE9eq9gSz',NULL,'154.51.242.243','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_6) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/15.1 Safari/605.1.15','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWV4cVZRemNMdzdxQk9rdVRWakYxczRuSTI4SFRkZWV6NG1NS3hXRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797713760),
('DVsUELPRc2YV1bxG5lCgUhgllBFmp5RZ4rSi7lNl',NULL,'185.242.226.107','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/88.0.4324.190 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiaHlRYm9mYXVDYWxNbXhjYUFXdExhV1dtdDNCY3dsYUNsQ2JRdVk1NCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797732387),
('eZrEAxdNVK8v9WnxGnsdY9tXnO0KF9yvY2t9uKxn',NULL,'170.106.65.93','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUU8xQzZyaVpFYkV1VHdFYkxIS0tWNG9paU5zRVl5VTlvdGZ5a0htNyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797740759),
('f66DDFTczW8sLHZqd0zhWdbzz902PpJ3SluYmHcO',NULL,'192.248.150.180','Mozilla/5.0 (compatible; CyberConvoyScout/1.0; +https://scout.cyberconvoy.co)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVhISzlnQTh0Q3d4N2ZmazJVZ2lWTVVUZ1pLb1JXQ2lsUkN6U0tDaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797730824),
('FEic2NchS2N5ISNwnFriRyvD9yI1MW3mI0hzWE9n',NULL,'64.205.72.21','Mozilla/5.0 (compatible; Infrawatch/1.0; +https://infrawat.ch/)','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiNlJKTUl0b1lyb2hkcU55Q21JWkVDY0RUbk5hWjdTWjVaWVRZclVuUSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMzoiaHR0cDovLzg5LjEyNy4yMzUuMzA6ODIiO31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMzoiaHR0cDovLzg5LjEyNy4yMzUuMzA6ODIiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797740483),
('gGNKqmKPF38RNJGmNIgkNRrhAn3tFG2lO3fi7eHo',NULL,'94.231.206.12','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:134.0) Gecko/20100101 Firefox/134.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoidnBjc3FwZjRDRDQyVHA2dFVSaGxvTFY4Qnk2MERkeGNhWXdVRUNqSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797729135),
('GOMdAB9EFTdUdYMDKgl5PQlJqAmT8gyJurZgUJbX',NULL,'9.142.17.66','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/129.0.0.0 Safari/537.3','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiR0Z1N1pyMW45ZFA2QnVFeWZ6dVZwUjgyZVlneDJYa1gyc2JET3BITSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vaG95LWVjLmNvbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797724654),
('gu4mb04LB8Uv4nFP2nFFWN460i2C4cKC1jBigD0Y',NULL,'172.236.228.218','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiZVY5SEZ0Z0ZsQ1hCQVZjalhQUEpESmFkUHU4d2kxNjg4dmJGVThKayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797715232),
('h3uxxoSMKpaNOZsQavXBTMQQU7q55fy9EIBJnhYn',NULL,'66.132.195.196','Mozilla/5.0 (compatible; CensysInspect/1.1; +https://about.censys.io/)','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiaUd6cWFGYllGWTJmeFFTbkk1aldEREVlNUN6RUFHSmRIZXp2VWVvaSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797722364),
('HAsrNDNp4n8wVeZ64JVOho7BCr8iCSrzmqy2QYDa',NULL,'43.130.141.193','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTmpnek1MVG9lOE9HT2dzUHhzOUdIQUlTYThrTHdsbk5kY1JadmljMSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797715478),
('hCeUT1lyOhRh5As5EA60kQXJu2BM8eN9iQVQ8Tx4',NULL,'35.205.8.35','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZkJlM21rekpZTzVuUUlhOTRQTzNkeEw0bEY4TUZpU255RDNpNFN4SiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMzoiaHR0cHM6Ly9zbXRwLmhveS1lYy5jb20iO31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMzoiaHR0cHM6Ly9zbXRwLmhveS1lYy5jb20iO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797732931),
('hyIk2CuRIaOV7rUGQDfxYV7WqfNO9cEqFflHZZsT',NULL,'35.187.112.47','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkN3WldRWlpydG43Wlg2cGVRdkd5MU54NlV4RVBsc2I4RmJIRmJ3VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHBzOi8vd2FwLmhveS1lYy5jb20vbG9naW4iO3M6NToicm91dGUiO3M6NToibG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1797695911),
('HZKfV1eTWhKEGGnFBvDetmVJOLOj4qjP2UegiCMV',NULL,'66.249.79.231','Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiT1UzSWV4U1Zjbllha1ZuajdRdVpNQTBJMExsZHI4Z1J5Q280MU92RCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797736926),
('idcOPEUpUbtC4jZk7jUnnORZGtcVBv1ix0iAAMeD',NULL,'66.249.79.233','Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)','YTo0OntzOjY6Il90b2tlbiI7czo0MDoieEZsTFE2Y01ZSWNsam1tUlNxM1FiekVScndwUUx5UHFIUE4zMzBxMCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797708036),
('ij3d5AzU27LS1MAzGoblgGVXoL59mqurQbbF9iRV',NULL,'64.205.72.21','Mozilla/5.0 (compatible; Infrawatch/1.0; +https://infrawat.ch/)','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZkhsZEEwdnAxa2RLVnJIdVREaUtXSHhzQkFEZThnS01aU3ZsN1VFNCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxNjoiaHR0cDovLzE5Mi4wLjIuMSI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjE2OiJodHRwOi8vMTkyLjAuMi4xIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1797740299),
('iNcoG4zYIJKYL1QPRvB9ADS8yKivLhxK58InVN2p',NULL,'66.228.40.100','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiVkZiV2V5YXR5S2JEcHlhZHh4eno3UUZRRjRTUThjQm50dGZOdGNXQiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797695887),
('iqz8OpoQzWngouW88YyVbuiomAx3h9rLSodOwAU2',NULL,'104.164.99.19','Mozilla/5.0 (X11; Linux aarch64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiR3NqbGU2Y1BFVXFUUHdRdHFoVmVUV3RldW1ORGhyS20zUmF3ZWZxaSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797706484),
('j7Aygd1zZY71YecJuJBaOgzPqcE6K2tDEiYGHpKm',NULL,'82.24.142.25','Mozilla/5.0 (compatible; DomainTitles/1.0)','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiN0R1UGRhSDdqWTJpblNnSGM4dVdCaEVEdkF0WDlDb3BxV0hmNmtDeSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vaG95LWVjLmNvbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797695171),
('jK6JITwc7MsjlpJ5bL4MGKD70n9HuJeWKPb7LC3V',NULL,'85.217.140.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 ModatScanner/1.2 (+https://modat.io/)','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiRHJWa09JN2pndTM1VkhhSDFVQ2EwOUREaXEyN2lHRzN2MVZTempuTCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797726690),
('KbusGpmu4FRavxNy50yS2PDG01AzUi9E0jBU8eA3',NULL,'34.14.75.75','python-requests/2.34.2','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiOHdsTFpwaGFpTmxrMjJlMEFQc1ZURjRjSjNnZEtyanpudW9TMHJkNiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797710767),
('kjdu8FvhRKu0kNS8wmp1a9C6ampZX2T6Z0CzuvkG',NULL,'138.197.13.185','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiRlpjQzVGWlNZMjBlcnBobGlhbVJvZFZSekdCVTMxcWhzbHo3MDN2RSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797700139),
('Kw9pMcJ8XfjOtMrLbmGN5Ao7Nq0XVCPOND09j9NF',NULL,'45.77.247.237','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiWEZweDB2RUlkM1RTRkxKeHdKWUNpV2dkMkFWN0MyTndvNWhhU3hiOCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797704611),
('l1JS9kiiihoVKGzZywahQgxlbIiSYSt6jMdT3NNO',NULL,'52.167.144.220','Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoic3FSWUtXYzB3ZEU4bmFKR1dGNm9TeE1zWGFITVBRNXFkcE1yR2ZLeSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyNjoiaHR0cHM6Ly9ob3ktZWMuY29tLz9zPTIwMjciO31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyNDoiaHR0cHM6Ly9ob3ktZWMuY29tL2xvZ2luIjtzOjU6InJvdXRlIjtzOjU6ImxvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797738347),
('LK3Mv8eauEaeKOE2xpuDrtHGmvjMdSOo8HmQc2ce',NULL,'66.228.53.4','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiV3NLT3UxY2ZUb244NEU3cVRxUGhzb2x3c0Z3dno0UEhiT1paeElKNCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797732203),
('lRZnRvZmKu4XpZpTkfgvYKO3ntOgx3NJAPYwiQSr',NULL,'35.205.8.35','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVgxOWYxWHhlV0xjbEc4VGxZdjZNeThPY0Y4YU1DSzl4bEVzcjBSVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vc210cC5ob3ktZWMuY29tL2xvZ2luIjtzOjU6InJvdXRlIjtzOjU6ImxvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797732931),
('Mj3oXtneJ3tkpOvIuF5g6DjbUX8fsdbd76upz68J',NULL,'172.235.41.110','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoibUt6SVVQdTQwUVRBbEM4WTdkMUt6WVhIV01WclpIMW5jMVRhR3ZOYiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797743227),
('mJerF88XhCCNJZadWavU2GyYU5omYm6KgXpRGQ7o',NULL,'172.235.41.110','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiVHlQMVoxM0xvbUxBbGdJcUs1Q3dlSWZMTVVFT1RicUtYUmRoRVpHWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797743227),
('mORFQYkCWwkzH5CAGzXvmKuVT46LqBx7S5tafjd8',NULL,'64.205.72.21','Mozilla/5.0 (compatible; Infrawatch/1.0; +https://infrawat.ch/)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVVXSWpoWnV5MHV2NTlha0dOMXdNcnBIRGFSUUZGWHQ5UWdRaFB1NiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly84OS4xMjcuMjM1LjMwOjgyL2xvZ2luIjtzOjU6InJvdXRlIjtzOjU6ImxvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797740483),
('mSTgR46shDVZvvBB8bUWYiEA1G1AeDyDtA0FZThB',NULL,'153.56.134.170','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/536.5 (KHTML, like Gecko) Chrome/19.0.1084.9 Safari/536.5','YTozOntzOjY6Il90b2tlbiI7czo0MDoiTzJxaFRuZnM3TkZYNUx3TnFheXZ1UDNiQzhLV2xTbmZaNzZBb2l4bSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797734772),
('MzHw7IVhaDEVrA7Q08WvKPeouBmUMXj0NfviIsb8',NULL,'148.113.157.68','vadum-scanner/1 (+https://vadum.net/)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMURxbmlCeXlDMEFwTFU0RXZTVFo5Vkw3Z0N1c1BYRUtBRXdDUWNTdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797734154),
('NBfegiI4mJG3NBKCP631BcJ8jntTyCKXL6FimIOR',NULL,'139.59.167.13','Mozilla/5.0 (compatible; OrionScan/1.0)','YTozOntzOjY6Il90b2tlbiI7czo0MDoibEVGZU45SG13WnY0Yzh1Z2RzUzhXVVUzRTlDR05IaUZwWUp3VnUxTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797736326),
('o6C5tkQDTf6X9n6HAFtsbUPq7kIirJCZyHILoCOj',NULL,'66.228.53.162','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzZuVkV3Zk5yMDh6Z3pPQzZqeTkzSHlZN0hCeFg4YTh6MWdzTDdMRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797720278),
('ObUL9IlpZNV32u3aQ356O8liMzc2HyjoedXmY8TI',NULL,'45.77.247.237','','YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3M3MWdMSjB6dG1KdVRwVDQxdkZqa0hCRlo5M0duSGkzVThKS1RsUyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797704601),
('oDZzNOyHbNO3DHzZ9thXXUTtYGJG02K2Dhmc5QgQ',NULL,'66.228.53.162','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiSEtkazN0aXBWMGliVnRteXJmVlJvS0J1UlVjZnY0a0F2ejVlRmhxeCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797720278),
('oop3x24TaGJQDHcdkPbisfggV53bqlrwgahCGDTw',NULL,'93.95.230.154','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','YTozOntzOjY6Il90b2tlbiI7czo0MDoialBEV0hhaDNNTmRjd2pURFJsdXU3RVBiMGcxaXNEejVUQ0p4Sk1HQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797740999),
('PanSDPLh5QxMWxBNEEG3GkFjTrhoUUBBjIQTp0x6',NULL,'100.43.168.91','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZFU2alQ1UUhoUTVOUVFOQ1VZQUNoYnRVa0pNVW5yeEN5NE96dXY0RyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797705812),
('PkpHNcoucHmVHuWNrg1LUbXOU01Q3NAgUo8u7LHl',NULL,'185.12.59.118','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:132.0) Gecko/20100101 Firefox/132.0','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQmFPVFpXQ2ZWOUlKUUVLVXJUQ0NpRVlyMlA0OWJ6UnJSU3g1bFJsVSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797712249),
('PorBex5BeO2l9T3Hfyg2oKQxXXPwpddsBJX0eIfQ',NULL,'82.24.142.25','Mozilla/5.0 (compatible; DomainTitles/1.0)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiVkdMalpOb3hVME5PZUJoYlV5SnVOWDNrZlB4UFVUbnZIUnBNeXE1ZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797695173),
('qX0uE9OjNsKrezIAhSJIMWer1jxlvlOx3jlfOuiM',NULL,'198.235.24.166','Hello from Palo Alto Networks, find out more about our scans in https://docs-cortex.paloaltonetworks.com/r/1/Cortex-Xpanse/Scanning-activity','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiRW5rTU9vSDJCOXlkM0tJaHFNT0tEWUhwajdud3ZqeERVeXV2OFlnNiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMzoiaHR0cDovLzg5LjEyNy4yMzUuMzA6ODIiO31zOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMzoiaHR0cDovLzg5LjEyNy4yMzUuMzA6ODIiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797740597),
('rZPTbyX0fsU5TU4FGZghUdRcwLyiFacmF8hpyuFU',NULL,'172.105.128.13','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiOHRSVjVkQUFTV3NzakIydGs4emhqYlgzZkJEMTJCaG1VN25RRU14USI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797715596),
('S7MyH6dfXJqw344ntHqo4U7gxyP4FVcHCi1clAiJ',NULL,'134.209.11.213','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiY1FZcklmWHFtbXN1ejM3eG1BWm0zT2xtQ3FibmFia2d0UzJiUnNwZiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797711634),
('s9LniyWlLbqsRjexRSVQ3BHwKWDx7Njs10nrR9Vi',NULL,'85.217.140.1','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 ModatScanner/1.2 (+https://modat.io/)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiMDBsQmMyR0FneWZZblExcUs1TkVlUTM3TEJRUmdwREdPczhzVXVTMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797726690),
('SioUEloeSMHet1INqf2rsZ37clscMhpBvRXiCZw4',NULL,'66.23.235.118','Mozilla/5.0 (Windows NT 10.0; Win64; x64)','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiblRQaUw1UGNYckZKak9VZkZTZ0lPUFBxS1Y4MnM2MldBeVgwajRxTCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797702073),
('t3jQXZ8OMRAr1R7gKMCSabdH3npCxs1J770NnqFS',NULL,'139.59.167.13','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiRnVKV280NWxQaEFYaXpwdko3ZjhRQTFzSXNONUgxV0tFd000Uzl3YSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797736322),
('t9yjyWbez03HaoIkl5r13WFZ3ombwk2u1vEuPfSq',NULL,'20.169.49.246','Mozilla/5.0 zgrab/0.x','YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0ZlbHRweTN0MHI3UExhelNVaklxeTVNcmphUWk5M2Q0bHZuQkNiTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797705976),
('Tbz946kWKJA9wi7Wre13puDsfHm3dy7qipCLCU82',NULL,'185.170.76.216','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiTzQyUjlYc1l5d25oa1pmNTM0Mjhna1BYSnpKOHVnYlZqRGI5R0dSbiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797741174),
('toQ4OaA9RI6SUZjPkwLYDXWrJchP13MfAwKYchXc',NULL,'9.142.17.66','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/129.0.0.0 Safari/537.3','YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVNvakYzNzRmM3JiaFBDNVVaajUxaW5yZkpkalNOOERtdW9iY2dKSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797724655),
('UDRlGgjWdVlBpCUCO9DiWvqEBdbnA87DHPFf8BIR',NULL,'35.187.112.47','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiRlAyV1N5YUVkQ2o4ZDE5cUFsZHU2clAzb1dmc21aMzRXZXM1WGVwVyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMjoiaHR0cHM6Ly93YXAuaG95LWVjLmNvbSI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjIyOiJodHRwczovL3dhcC5ob3ktZWMuY29tIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1797695911),
('UKlWuckQx1z8YpclEzC9n6APaMI2jsdw8ZegqACa',NULL,'198.235.24.166','Hello from Palo Alto Networks, find out more about our scans in https://docs-cortex.paloaltonetworks.com/r/1/Cortex-Xpanse/Scanning-activity','YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0tiSzdVcFF1aHFWWDFSa1B4YXNQY1pTOVlPdWltTThPU1VQSGY4NSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly84OS4xMjcuMjM1LjMwOjgyL2xvZ2luIjtzOjU6InJvdXRlIjtzOjU6ImxvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797740598),
('umeF8oIsvzGACgAxlZAfGQX31LdwAXPRaZoJcnYY',NULL,'54.205.55.240','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoieVluZlh3SkpaTWtjZEdlQmtPY1VnTVRpaFhnYkRkR0xwVENoWUhrOCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797698502),
('UnBdJYK18ZVdM7tfRRiu9t38aEPv8RUNwQTPL5Re',NULL,'23.83.89.184','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQTFvbGgwd2FyQ2tCRnRzTjB2RHptc1F3WDdRdHpybFBvc1N4dDFjcyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797715723),
('UrjlgZKvB9zL5mz7ShBZdrTEr42F1rFX6cxZY7s6',NULL,'185.242.226.107','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/88.0.4324.190 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoicE5KUkFUbHI0cURoR0t1cVFmNWVxZ2g0NEt6UHQ5SE1ITGJQeUt4QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797732389),
('vi1rANIpMjeqRizzESRvpqAgYVluhjrCKx2ZSkDn',NULL,'175.27.171.245','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiN0xIb0l3Q3R6YmxEUElIQ3VyMFo0U3N1Wmc0Z1Y5UFpZbVhWU3J1bSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797743182),
('VkdCHazu4mFw0jXhMU7vRo865RPzGefKwW1F6hij',NULL,'43.131.23.154','Mozilla/5.0 (iPhone; CPU iPhone OS 13_2_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0.3 Mobile/15E148 Safari/604.1','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUnRRVTdDaHJWY3I2VDU2OWk0bmx1enZLM3dYaW93eFZYbTNsTG9TYiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797720476),
('vps9HcqxUei4WSkC1Zj9d62Q8WAPXciisClyKmDS',NULL,'167.99.3.64','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiWGlvaDkzSnNnengzT0lvMWJnQk1qMlhVS2dLTFhTQ3B0RVlFUVFIeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHBzOi8vaG95LWVjLmNvbS9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797711664),
('VUBXZUQeVQe6emtQEOEC8kd1jJleNmjvSUQPZo1k',NULL,'192.248.150.180','Mozilla/5.0 (compatible; CyberConvoyScout/1.0; +https://scout.cyberconvoy.co)','YTo0OntzOjY6Il90b2tlbiI7czo0MDoicVBQMEZQTWhBZll1Y3poc2dxUHJ3Qkt4MEMxRVF5ME9OVk5HSnE4RyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797730824),
('wRvNPuLPDCexOQbsLfxfuJhH4tpX2vFqpuBq5wMj',NULL,'64.205.72.21','Mozilla/5.0 (compatible; Infrawatch/1.0; +https://infrawat.ch/)','YTozOntzOjY6Il90b2tlbiI7czo0MDoiSnRIU0djYlhjWE5BcHU0RVg3TTZZMHZzcHRqTTBqeEJ2QmtoVW1LMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly84OS4xMjcuMjM1LjMwOjgyL2xvZ2luIjtzOjU6InJvdXRlIjtzOjU6ImxvZ2luIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797740484),
('Wwp1NpQDoZIVFwzZyvjHqSOYYcPvMJ7C9NC1ANH7',NULL,'173.255.225.25','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUG5qbUE3R3NQazNwSFJydFRwMEt5Q1gwSWhUVHRqTlNzRmx4WE5DVSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797709483),
('WwYkIE3WTyKkiZhU5s0rnTMJqZPQyPqoaLEn5MKl',NULL,'45.74.28.2','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiVjNUSVM5RGZZdHh4dURyUEkzczlIV0pYTG9IUDNrV1V2SU43c2daQyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797729814),
('WxGZPjKWATYHHQnMmqmdh6MFWWtIaPCqogjJjZQV',NULL,'198.235.24.74','Hello from Palo Alto Networks, find out more about our scans in https://docs-cortex.paloaltonetworks.com/r/1/Cortex-Xpanse/Scanning-activity','YTozOntzOjY6Il90b2tlbiI7czo0MDoiRGY0Z3haSzF3Q05YdGhZUXhhVDZacWVPd0tqcjBvUDlRSjQ2eGY2RCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797702220),
('Wz6HKQr28FyOIzLjMci2LEHCO63p6RrqTmICSA0h',NULL,'153.56.134.170','Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/536.5 (KHTML, like Gecko) Chrome/19.0.1084.9 Safari/536.5','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiOGx1ZG5PSjNEWTBDdjRFQzVTTVg0bE5NQTBiNkNia29CVWdkY2xicSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vaG95LWVjLmNvbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797734772),
('XMR8iXXWTITLjk2ncqB5MVY2Tpup6LSSS8F9KaAV',NULL,'172.236.228.222','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZDFhazJiZXJrcldiRzhsZnpQNmtXb0Q4bG5ZNjFGU01HcUw2UDVqdiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797719801),
('YAcKZGXlGiOWoGXophWkDbbsiGKVAlkjMYCWRVEl',NULL,'93.95.230.154','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoicndzRXlHR1dHTGJPUnkwaHA4eVVBMVZxaG9WN1FTNHpGTHVqNVd5SSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxODoiaHR0cHM6Ly9ob3ktZWMuY29tIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MTg6Imh0dHBzOi8vaG95LWVjLmNvbSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797740999),
('YARSdqh2UO62Cm9jUbQPr16S5rEPOqAWBGQj1DzU',NULL,'172.236.228.224','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiSzF3bmJYQWt4S1RuS1U2eHlUVTY1U1JDeVRGa1htZ0ZKaUJnRmxaTSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797705268),
('yRVoD4tQf7HHFCyCZ4HgrPZZUBtMS4bWCqZdolhw',NULL,'198.235.24.74','Hello from Palo Alto Networks, find out more about our scans in https://docs-cortex.paloaltonetworks.com/r/1/Cortex-Xpanse/Scanning-activity','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiZFQ3dE1kRUJkRENyMGxhc01OZE9WaE5UTmVJZk9BN3JuZ05CN2E2MCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cHM6Ly84OS4xMjcuMjM1LjMwIjt9czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHBzOi8vODkuMTI3LjIzNS4zMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1797702220),
('Z1VId7HrO12benXM7ii2YZNLXAi8xm3ktBJNvfv5',NULL,'193.32.209.247','Mozilla/5.0 (compatible; Infrawatch/1.0; +https://infrawat.ch/)','YTo0OntzOjY6Il90b2tlbiI7czo0MDoiMEwycEF0S3ltaXdmNjJrOTJ1bFN4elhSOEpIbGkxd09HQWJxd0t6NCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoxNjoiaHR0cDovLzE5Mi4wLjIuMSI7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjE2OiJodHRwOi8vMTkyLjAuMi4xIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19',1797739903),
('ZEVKSNrtFb4ihv7Y8Nor1ujNvAJ50gOthSDQqud8',NULL,'172.104.11.51','Mozilla/5.0 (Macintosh; Intel Mac OS X 13_1) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/108.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoidERHVGlwUXBRSmppdko0UU45MW1EQk96dXFIb3FMR1dPYVE2M1ZkWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHBzOi8vODkuMTI3LjIzNS4zMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=',1797700227);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(1,'Administrador','admin@admin',NULL,'$2y$12$kNjM4OSkyYxdqnWkJCxgVu5W7LvR93ELly.vs4sU/.C9nV6A5aR66',NULL,'2026-12-16 22:42:14','2026-12-17 12:33:54');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `video_imports`
--

DROP TABLE IF EXISTS `video_imports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `video_imports` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `kind` varchar(20) NOT NULL,
  `original_filename` varchar(255) DEFAULT NULL,
  `path` varchar(255) DEFAULT NULL,
  `rows_count` int(10) unsigned NOT NULL DEFAULT 0,
  `mapping` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`mapping`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `video_imports_user_id_foreign` (`user_id`),
  CONSTRAINT `video_imports_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `video_imports`
--

LOCK TABLES `video_imports` WRITE;
/*!40000 ALTER TABLE `video_imports` DISABLE KEYS */;
INSERT INTO `video_imports` VALUES
(6,NULL,'youtube_catalog','catalog-definitivo.csv',NULL,100,NULL,'2026-12-18 14:55:17','2026-12-18 14:55:36');
/*!40000 ALTER TABLE `video_imports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `video_reviews`
--

DROP TABLE IF EXISTS `video_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `video_reviews` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `video_id` bigint(20) unsigned NOT NULL,
  `mode` varchar(10) NOT NULL,
  `decision` varchar(255) NOT NULL DEFAULT 'pending',
  `reviewer` varchar(255) DEFAULT NULL,
  `reason` text DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `video_reviews_video_id_mode_unique` (`video_id`,`mode`),
  CONSTRAINT `video_reviews_video_id_foreign` FOREIGN KEY (`video_id`) REFERENCES `videos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=395 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `video_reviews`
--

LOCK TABLES `video_reviews` WRITE;
/*!40000 ALTER TABLE `video_reviews` DISABLE KEYS */;
INSERT INTO `video_reviews` VALUES
(195,98,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:18','2026-12-18 14:55:18'),
(196,98,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:18','2026-12-18 15:00:14'),
(197,99,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:18','2026-12-18 14:55:18'),
(198,99,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:18','2026-12-18 15:00:14'),
(199,100,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:18','2026-12-18 14:55:18'),
(200,100,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:18','2026-12-18 15:00:14'),
(201,101,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:19','2026-12-18 14:55:19'),
(202,101,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:19','2026-12-18 15:00:14'),
(203,102,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:19','2026-12-18 14:55:19'),
(204,102,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:19','2026-12-18 15:00:14'),
(205,103,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:19','2026-12-18 14:55:19'),
(206,103,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:19','2026-12-18 15:00:14'),
(207,104,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:19','2026-12-18 14:55:19'),
(208,104,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:19','2026-12-18 15:00:14'),
(209,105,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:19','2026-12-18 14:55:19'),
(210,105,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:19','2026-12-18 15:00:14'),
(211,106,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:20','2026-12-18 14:55:20'),
(212,106,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:20','2026-12-18 15:00:14'),
(213,107,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:20','2026-12-18 14:55:20'),
(214,107,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:20','2026-12-18 15:00:14'),
(215,108,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:20','2026-12-18 14:55:20'),
(216,108,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:20','2026-12-18 15:00:14'),
(217,109,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:20','2026-12-18 14:55:20'),
(218,109,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:20','2026-12-18 15:00:14'),
(219,110,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:20','2026-12-18 14:55:20'),
(220,110,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:20','2026-12-18 15:00:14'),
(221,111,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:21','2026-12-18 14:55:21'),
(222,111,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:21','2026-12-18 15:00:14'),
(223,112,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:21','2026-12-18 14:55:21'),
(224,112,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:21','2026-12-18 15:00:14'),
(225,113,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:21','2026-12-18 14:55:21'),
(226,113,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:21','2026-12-18 15:00:14'),
(227,114,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:21','2026-12-18 14:55:21'),
(228,114,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:21','2026-12-18 15:00:14'),
(229,115,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:21','2026-12-18 14:55:21'),
(230,115,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:21','2026-12-18 15:00:14'),
(231,116,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:22','2026-12-18 14:55:22'),
(232,116,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:22','2026-12-18 15:00:14'),
(233,117,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:22','2026-12-18 14:55:22'),
(234,117,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:22','2026-12-18 15:00:14'),
(235,118,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:22','2026-12-18 14:55:22'),
(236,118,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:22','2026-12-18 15:00:14'),
(237,119,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:22','2026-12-18 14:55:22'),
(238,119,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:22','2026-12-18 15:00:14'),
(239,120,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:22','2026-12-18 14:55:22'),
(240,120,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:22','2026-12-18 15:00:14'),
(241,121,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:22','2026-12-18 14:55:22'),
(242,121,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:22','2026-12-18 15:00:14'),
(243,122,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:23','2026-12-18 14:55:23'),
(244,122,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:23','2026-12-18 15:00:14'),
(245,123,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:23','2026-12-18 14:55:23'),
(246,123,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:23','2026-12-18 15:00:14'),
(247,124,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:23','2026-12-18 14:55:23'),
(248,124,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:23','2026-12-18 15:00:14'),
(249,125,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:23','2026-12-18 14:55:23'),
(250,125,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:23','2026-12-18 15:00:14'),
(251,126,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:23','2026-12-18 14:55:23'),
(252,126,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:23','2026-12-18 15:00:14'),
(253,127,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:23','2026-12-18 14:55:23'),
(254,127,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:23','2026-12-18 15:00:14'),
(255,128,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:24','2026-12-18 14:55:24'),
(256,128,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:24','2026-12-18 15:00:14'),
(257,129,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:24','2026-12-18 14:55:24'),
(258,129,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:24','2026-12-18 15:00:14'),
(259,130,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:24','2026-12-18 14:55:24'),
(260,130,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:24','2026-12-18 15:00:14'),
(261,131,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:24','2026-12-18 14:55:24'),
(262,131,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:24','2026-12-18 15:00:14'),
(263,132,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:24','2026-12-18 14:55:24'),
(264,132,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:24','2026-12-18 15:00:14'),
(265,133,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:25','2026-12-18 14:55:25'),
(266,133,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:25','2026-12-18 15:00:14'),
(267,134,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:25','2026-12-18 14:55:25'),
(268,134,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:25','2026-12-18 15:00:14'),
(269,135,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:25','2026-12-18 14:55:25'),
(270,135,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:25','2026-12-18 15:00:14'),
(271,136,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:25','2026-12-18 14:55:25'),
(272,136,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:25','2026-12-18 15:00:14'),
(273,137,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:25','2026-12-18 14:55:25'),
(274,137,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:25','2026-12-18 15:00:14'),
(275,138,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:25','2026-12-18 14:55:25'),
(276,138,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:25','2026-12-18 15:00:14'),
(277,139,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:26','2026-12-18 14:55:26'),
(278,139,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:26','2026-12-18 15:00:14'),
(279,140,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:26','2026-12-18 14:55:26'),
(280,140,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:26','2026-12-18 15:00:14'),
(281,141,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:26','2026-12-18 14:55:26'),
(282,141,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:26','2026-12-18 15:00:14'),
(283,142,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:26','2026-12-18 14:55:26'),
(284,142,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:26','2026-12-18 15:00:14'),
(285,143,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:26','2026-12-18 14:55:26'),
(286,143,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:26','2026-12-18 15:00:14'),
(287,144,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:26','2026-12-18 14:55:26'),
(288,144,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:26','2026-12-18 15:00:14'),
(289,145,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:27','2026-12-18 14:55:27'),
(290,145,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:27','2026-12-18 15:00:14'),
(291,146,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:27','2026-12-18 14:55:27'),
(292,146,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:27','2026-12-18 15:00:14'),
(293,147,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:27','2026-12-18 14:55:27'),
(294,147,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:27','2026-12-18 15:00:14'),
(295,148,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:27','2026-12-18 14:55:27'),
(296,148,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:27','2026-12-18 15:00:14'),
(297,149,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:27','2026-12-18 14:55:27'),
(298,149,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:27','2026-12-18 15:00:14'),
(299,150,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:28','2026-12-18 14:55:28'),
(300,150,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:28','2026-12-18 15:00:14'),
(301,151,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:28','2026-12-18 14:55:28'),
(302,151,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:28','2026-12-18 15:00:14'),
(303,152,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:28','2026-12-18 14:55:28'),
(304,152,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:28','2026-12-18 15:00:14'),
(305,153,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:28','2026-12-18 14:55:28'),
(306,153,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:28','2026-12-18 15:00:14'),
(307,154,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:28','2026-12-18 14:55:28'),
(308,154,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:28','2026-12-18 15:00:14'),
(309,155,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:29','2026-12-18 14:55:29'),
(310,155,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:29','2026-12-18 15:00:14'),
(311,156,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:29','2026-12-18 14:55:29'),
(312,156,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:29','2026-12-18 15:00:14'),
(313,157,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:29','2026-12-18 14:55:29'),
(314,157,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:29','2026-12-18 15:00:14'),
(315,158,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:29','2026-12-18 14:55:29'),
(316,158,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:29','2026-12-18 15:00:14'),
(317,159,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:29','2026-12-18 14:55:29'),
(318,159,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:29','2026-12-18 15:00:14'),
(319,160,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:29','2026-12-18 14:55:29'),
(320,160,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:29','2026-12-18 15:00:14'),
(321,161,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:30','2026-12-18 14:55:30'),
(322,161,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:30','2026-12-18 15:00:14'),
(323,162,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:30','2026-12-18 14:55:30'),
(324,162,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:30','2026-12-18 15:00:14'),
(325,163,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:30','2026-12-18 14:55:30'),
(326,163,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:30','2026-12-18 15:00:14'),
(327,164,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:30','2026-12-18 14:55:30'),
(328,164,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:30','2026-12-18 15:00:14'),
(329,165,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:30','2026-12-18 14:55:30'),
(330,165,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:30','2026-12-18 15:00:14'),
(331,166,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:31','2026-12-18 14:55:31'),
(332,166,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:31','2026-12-18 15:00:14'),
(333,167,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:31','2026-12-18 14:55:31'),
(334,167,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:31','2026-12-18 15:00:14'),
(335,168,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:31','2026-12-18 14:55:31'),
(336,168,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:31','2026-12-18 15:00:14'),
(337,169,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:31','2026-12-18 14:55:31'),
(338,169,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:31','2026-12-18 15:00:14'),
(339,170,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:32','2026-12-18 14:55:32'),
(340,170,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:32','2026-12-18 15:00:14'),
(341,171,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:32','2026-12-18 14:55:32'),
(342,171,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:32','2026-12-18 15:00:14'),
(343,172,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:32','2026-12-18 14:55:32'),
(344,172,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:32','2026-12-18 15:00:14'),
(345,173,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:32','2026-12-18 14:55:32'),
(346,173,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:32','2026-12-18 15:00:14'),
(347,174,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:32','2026-12-18 14:55:32'),
(348,174,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:32','2026-12-18 15:00:14'),
(349,175,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:32','2026-12-18 14:55:32'),
(350,175,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:32','2026-12-18 15:00:14'),
(351,176,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:33','2026-12-18 14:55:33'),
(352,176,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:33','2026-12-18 15:00:14'),
(353,177,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:33','2026-12-18 14:55:33'),
(354,177,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:33','2026-12-18 15:00:14'),
(355,178,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:33','2026-12-18 14:55:33'),
(356,178,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:33','2026-12-18 15:00:14'),
(357,179,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:33','2026-12-18 14:55:33'),
(358,179,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:33','2026-12-18 15:00:14'),
(359,180,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:33','2026-12-18 14:55:33'),
(360,180,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:33','2026-12-18 15:00:14'),
(361,181,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:33','2026-12-18 14:55:33'),
(362,181,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:33','2026-12-18 15:00:14'),
(363,182,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:34','2026-12-18 14:55:34'),
(364,182,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:34','2026-12-18 15:00:14'),
(365,183,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:34','2026-12-18 14:55:34'),
(366,183,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:34','2026-12-18 15:00:14'),
(367,184,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:34','2026-12-18 14:55:34'),
(368,184,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:34','2026-12-18 15:00:14'),
(369,185,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:34','2026-12-18 14:55:34'),
(370,185,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:34','2026-12-18 15:00:14'),
(371,186,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:34','2026-12-18 14:55:34'),
(372,186,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:34','2026-12-18 15:00:14'),
(373,187,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:35','2026-12-18 14:55:35'),
(374,187,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:35','2026-12-18 15:00:14'),
(375,188,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:35','2026-12-18 14:55:35'),
(376,188,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:35','2026-12-18 15:00:14'),
(377,189,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:35','2026-12-18 14:55:35'),
(378,189,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:35','2026-12-18 15:00:14'),
(379,190,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:35','2026-12-18 14:55:35'),
(380,190,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:35','2026-12-18 15:00:14'),
(381,191,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:35','2026-12-18 14:55:35'),
(382,191,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:35','2026-12-18 15:00:14'),
(383,192,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:35','2026-12-18 14:55:35'),
(384,192,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:35','2026-12-18 15:00:14'),
(385,193,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:36','2026-12-18 14:55:36'),
(386,193,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:36','2026-12-18 15:00:14'),
(387,194,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:36','2026-12-18 14:55:36'),
(388,194,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:36','2026-12-18 15:00:14'),
(389,195,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:36','2026-12-18 14:55:36'),
(390,195,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:36','2026-12-18 15:00:14'),
(391,196,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:36','2026-12-18 14:55:36'),
(392,196,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:36','2026-12-18 15:00:14'),
(393,197,'web','pending',NULL,NULL,NULL,'2026-12-18 14:55:36','2026-12-18 14:55:36'),
(394,197,'live','demo','Administrador','Aprobación masiva del catálogo para producción Live.','2026-12-18 15:00:14','2026-12-18 14:55:36','2026-12-18 15:00:14');
/*!40000 ALTER TABLE `video_reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `videos`
--

DROP TABLE IF EXISTS `videos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `videos` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `youtube_id` varchar(11) NOT NULL,
  `original_group` varchar(255) DEFAULT NULL,
  `original_title` text DEFAULT NULL,
  `original_url` text NOT NULL,
  `original_date` varchar(255) DEFAULT NULL,
  `duration_minutes` decimal(10,2) DEFAULT NULL,
  `views` bigint(20) unsigned DEFAULT NULL,
  `watch_hours` decimal(14,4) DEFAULT NULL,
  `original_status` text DEFAULT NULL,
  `editorial_title` varchar(255) DEFAULT NULL,
  `family` varchar(255) DEFAULT NULL,
  `synopsis` text DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `confirmed_duration` int(10) unsigned DEFAULT NULL,
  `freshness` varchar(255) NOT NULL DEFAULT 'Pendiente',
  `quality` varchar(255) NOT NULL DEFAULT 'Pendiente',
  `rights` varchar(255) NOT NULL DEFAULT 'Pendiente',
  `commercial` varchar(255) NOT NULL DEFAULT 'Pendiente',
  `restrictions` text DEFAULT NULL,
  `asset` text DEFAULT NULL,
  `media_status` varchar(20) NOT NULL DEFAULT 'unavailable',
  `media_path` varchar(255) DEFAULT NULL,
  `media_synced_at` timestamp NULL DEFAULT NULL,
  `media_error` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `editorial_status` varchar(255) NOT NULL DEFAULT 'pending',
  `video_import_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `videos_youtube_id_unique` (`youtube_id`),
  KEY `videos_video_import_id_foreign` (`video_import_id`),
  CONSTRAINT `videos_video_import_id_foreign` FOREIGN KEY (`video_import_id`) REFERENCES `video_imports` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=198 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `videos`
--

LOCK TABLES `videos` WRITE;
/*!40000 ALTER TABLE `videos` DISABLE KEYS */;
INSERT INTO `videos` VALUES
(98,'8k-0eFSFlp4','24','Avenida 10 de Agosto: del orgullo quiteño al abandono moderno | Gastando Suela','https://www.youtube.com/watch?v=8k-0eFSFlp4','2025-08-10',12.43,15925,NULL,'none',NULL,'Gastando Suela / ciudad',NULL,NULL,746,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'error',NULL,NULL,'yt-dlp terminó sin generar el archivo esperado.',NULL,'pending',6,'2026-12-18 14:55:18','2026-12-20 00:21:49'),
(99,'AL2BsCVZ7QQ','25','La Mariscal: del esplendor de Quito a la urgencia de recuperarla | Gastando Suela','https://www.youtube.com/watch?v=AL2BsCVZ7QQ','2025-09-18',11.90,3785,NULL,'none',NULL,'Gastando Suela / ciudad',NULL,NULL,714,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:18','2026-12-18 14:55:18'),
(100,'thR1gnAiv2s','25','📌 Gastando suela en La Tola: box, gallos, rebeldía y memoria viva de Quito','https://www.youtube.com/watch?v=thR1gnAiv2s','2025-07-30',20.17,2773,NULL,'none',NULL,'Gastando Suela / ciudad',NULL,NULL,1210,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:18','2026-12-18 14:55:18'),
(101,'QIZuNeUjgyQ','24','Gastando Suela en San Juan, el balcón de Quito','https://www.youtube.com/watch?v=QIZuNeUjgyQ','2025-02-28',15.28,5040,NULL,'none',NULL,'Gastando Suela / ciudad',NULL,NULL,917,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:19','2026-12-18 14:55:19'),
(102,'Xuy-T1x2gro','24','Los más íntimos secretos de Paulia Tamayo los descubrimos en El Sillón.','https://www.youtube.com/watch?v=Xuy-T1x2gro','2024-05-29',32.38,73192,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,1943,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:19','2026-12-18 14:55:19'),
(103,'MtEO3s0fDrY','19','Montuvia: el goce del sabor manabita en Quito','https://www.youtube.com/watch?v=MtEO3s0fDrY','2024-12-28',18.00,3706,NULL,'none',NULL,'Gastronomía',NULL,NULL,1080,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:19','2026-12-18 14:55:19'),
(104,'rCN09a3RBTw','17','Juana Guarderas y el arte del humor para conectarse con los demás | Diálogos sin Sombrero','https://www.youtube.com/watch?v=rCN09a3RBTw','2025-08-12',38.32,303,NULL,'none',NULL,'Diálogos sin Sombrero / cultura',NULL,NULL,2299,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:19','2026-12-18 14:55:19'),
(105,'q-rOSExTUhk','24','Jefferson Pérez confiesa sus pecados olímpicos','https://www.youtube.com/watch?v=q-rOSExTUhk','2025-02-27',17.32,2437,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,1039,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:19','2026-12-18 14:55:19'),
(106,'Pm8IgrrCO5w','22','Centro Histórico: memoria, tradición y conflictos - Gastando Suela','https://www.youtube.com/watch?v=Pm8IgrrCO5w','2024-10-26',7.03,1393,NULL,'none',NULL,'Gastando Suela / ciudad',NULL,NULL,422,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:20','2026-12-18 14:55:20'),
(107,'3oOyrwQJlgI','24','Mafer Suasnavas: Revelaciones íntimas y lecciones que inspiran desde el corazón','https://www.youtube.com/watch?v=3oOyrwQJlgI','2024-10-23',45.30,515,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,2718,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:20','2026-12-18 14:55:20'),
(108,'axQrvR75Gvo','25','¿Qué sucede después de las 6 pm en el Centro Histórico de Quito?','https://www.youtube.com/watch?v=axQrvR75Gvo','2024-04-28',1.70,2188,NULL,'none',NULL,'Gastando Suela / ciudad',NULL,NULL,102,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:20','2026-12-18 14:55:20'),
(109,'Fxm7BjIn94s','25','Recoger la basura de Quito tiene varios riesgos','https://www.youtube.com/watch?v=Fxm7BjIn94s','2024-07-18',2.80,3081,NULL,'none',NULL,'Sociedad / territorio',NULL,NULL,168,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:20','2026-12-18 14:55:20'),
(110,'RYvvvwvNzR0','25','Farmear aura: ser “cool” es un juego | La Pizarra EC | Alejandro Bustos','https://www.youtube.com/watch?v=RYvvvwvNzR0','2026-09-04',17.37,1294,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,1042,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:20','2026-12-18 14:55:20'),
(111,'ir6Ht59XRkA','24','Carla Pérez se confiesa sobre sus tropiezos y hazañas en el Everest','https://www.youtube.com/watch?v=ir6Ht59XRkA','2024-08-08',10.78,1533,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,647,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:21','2026-12-18 14:55:21'),
(112,'E-Fe_EpyPrQ','24','Mateo Restrepo: motocross, free riding y cómo vivir del riesgo en Ecuador I Diálogos sin Sombrero','https://www.youtube.com/watch?v=E-Fe_EpyPrQ','2025-06-20',27.50,406,NULL,'none',NULL,'Diálogos sin Sombrero / cultura',NULL,NULL,1650,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:21','2026-12-18 14:55:21'),
(113,'XomQrBzK2V0','24','Jean-Pierre Michelet y la Fórmula 1 en Ecuador, de Senna a Sinfonía de Motores','https://www.youtube.com/watch?v=XomQrBzK2V0','2025-06-01',28.40,9341,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,1704,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:21','2026-12-18 14:55:21'),
(114,'gKEFRNFBI5E','24','Iván Vallejo se confiesa sobre su legendaria carrera en la montaña','https://www.youtube.com/watch?v=gKEFRNFBI5E','2024-08-22',26.42,8246,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,1585,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:21','2026-12-18 14:55:21'),
(115,'ZIq_ZsOcYQw','17','Jefferson Cepeda confiesa sus pecados en el ciclismo','https://www.youtube.com/watch?v=ZIq_ZsOcYQw','2025-05-16',9.92,3436,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,595,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:21','2026-12-18 14:55:21'),
(116,'0cxO-0o_csQ','24','Sara Palacios confiesa sus pecados en la natación extrema','https://www.youtube.com/watch?v=0cxO-0o_csQ','2025-04-16',11.40,818,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,684,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:22','2026-12-18 14:55:22'),
(117,'-EHeGQzf1ps','24','El Jose habla de lo que le cuesta relacionarse','https://www.youtube.com/watch?v=-EHeGQzf1ps','2026-09-30',51.23,742,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,3074,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:22','2026-12-18 14:55:22'),
(118,'Ty42t7iovJQ','17','Luis Alfonso Chango: entre Mushuc Runa y un millonario sueño llamado Copa Sudamericana','https://www.youtube.com/watch?v=Ty42t7iovJQ','2025-06-03',13.93,23089,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,836,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:22','2026-12-18 14:55:22'),
(119,'lfOkpwiG3OY','27','El pescador de porcelana','https://www.youtube.com/watch?v=lfOkpwiG3OY','2023-07-08',4.52,1033,NULL,'none',NULL,'Sociedad / territorio',NULL,NULL,271,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:22','2026-12-18 14:55:22'),
(120,'ElpglS4htYQ','17','Luis Alfonso Chango confiesa quién es dentro y fuera del fútbol','https://www.youtube.com/watch?v=ElpglS4htYQ','2026-01-20',16.22,5981,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,973,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:22','2026-12-18 14:55:22'),
(121,'i181OIaW9tI','25','¿Cómo se convirtió la economía en un arma de guerra? |Geoeconomía |La Pizarra EC | Daniel Crespo','https://www.youtube.com/watch?v=i181OIaW9tI','2026-10-13',17.48,1334,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,1049,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:22','2026-12-18 14:55:22'),
(122,'14OgB6eoVAY','24','Kevin Johansen y Liniers hacen de su vida un viaje artístico','https://www.youtube.com/watch?v=14OgB6eoVAY','2024-06-20',22.20,443,NULL,'none',NULL,'Arte / entretenimiento',NULL,NULL,1332,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:23','2026-12-18 14:55:23'),
(123,'AvrsKJJBISA','17','Guayllabamba: sabores, historias y gente buena a 30 minutos de Quito','https://www.youtube.com/watch?v=AvrsKJJBISA','2025-06-22',21.65,6724,NULL,'none',NULL,'Gastando Suela / ciudad',NULL,NULL,1299,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:23','2026-12-18 14:55:23'),
(124,'S2Ctg9oM0yY','17','Trattoria Sole e Luna, tradición italiana en  manos ecuatorianas','https://www.youtube.com/watch?v=S2Ctg9oM0yY','2025-02-15',13.75,645,NULL,'none',NULL,'Gastronomía',NULL,NULL,825,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:23','2026-12-18 14:55:23'),
(125,'fYOKiJvpz7U','24','Dina Dubnitsky: baile, comida y crear contenido en Ecuador I Diálogos sin Sombrero','https://www.youtube.com/watch?v=fYOKiJvpz7U','2025-07-08',38.72,1840,NULL,'none',NULL,'Diálogos sin Sombrero / cultura',NULL,NULL,2323,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:23','2026-12-18 14:55:23'),
(126,'26RP5G66J8c','25','Hermanas Sarmiento: Una charla íntima llena de sonrisas y confesiones','https://www.youtube.com/watch?v=26RP5G66J8c','2024-07-17',49.82,561,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,2989,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:23','2026-12-18 14:55:23'),
(127,'tb6Xw46h0F0','25','Venezuela sabe a Quito 🇻🇪🇪🇨 La gastronomía venezolana conquista la capital','https://www.youtube.com/watch?v=tb6Xw46h0F0','2024-07-02',8.53,1699,NULL,'none',NULL,'Gastronomía',NULL,NULL,512,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:23','2026-12-18 14:55:23'),
(128,'D8DLxAuKf-Q','24','CATS, un clásico del buen comer en Quito','https://www.youtube.com/watch?v=D8DLxAuKf-Q','2024-11-09',8.03,808,NULL,'none',NULL,'Gastronomía',NULL,NULL,482,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:24','2026-12-18 14:55:24'),
(129,'RDBBWxYij4g','25','El Metro de Quito marcó un cambio en la movilidad de los usuarios','https://www.youtube.com/watch?v=RDBBWxYij4g','2024-04-14',5.48,1658,NULL,'none',NULL,'Gastando Suela / ciudad',NULL,NULL,329,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:24','2026-12-18 14:55:24'),
(130,'xYN28KVv_Qs','24','Freddy Paredes se sincera En el Sillón','https://www.youtube.com/watch?v=xYN28KVv_Qs','2024-12-22',40.55,449,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,2433,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:24','2026-12-18 14:55:24'),
(131,'NauSwI0lZMw','25','David Bisbal habla en exclusiva con EL COMERCIO','https://www.youtube.com/watch?v=NauSwI0lZMw','2024-05-09',11.12,744,NULL,'none',NULL,'Arte / entretenimiento',NULL,NULL,667,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:24','2026-12-18 14:55:24'),
(132,'w7SPTtTCxfk','25','¿Y cómo es ella? Así es Dayanara Peralta','https://www.youtube.com/watch?v=w7SPTtTCxfk','2026-03-24',28.95,419,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,1737,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:24','2026-12-18 14:55:24'),
(133,'7G8J0sBlcnY','17','Byron Moreno confiesa sus pecados en el arbitraje','https://www.youtube.com/watch?v=7G8J0sBlcnY','2025-03-27',13.40,3576,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,804,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:25','2026-12-18 14:55:25'),
(134,'_ym7M_RIvHM','25','LOS SECRETOS DEL METRO DE QUITO EN LA NOCHE QUE POCOS HAN VISTO','https://www.youtube.com/watch?v=_ym7M_RIvHM','2025-04-24',6.30,3419,NULL,'none',NULL,'Gastando Suela / ciudad',NULL,NULL,378,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:25','2026-12-18 14:55:25'),
(135,'wI4ESPITRI8','25','Máximo Escaleras y sus hijos: confesiones y música en familia','https://www.youtube.com/watch?v=wI4ESPITRI8','2025-06-22',37.65,10608,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,2259,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:25','2026-12-18 14:55:25'),
(136,'r_rTFcFVwzY','24','Carlos y Marcos nos hablan con ‘la misma sangre’ de siempre','https://www.youtube.com/watch?v=r_rTFcFVwzY','2024-05-15',56.55,446,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,3393,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:25','2026-12-18 14:55:25'),
(137,'2vFZuuN7-pE','24','Gerardo Morán y su hija Kerly lo cuentan todo sobre su familia y la música en En el sillón','https://www.youtube.com/watch?v=2vFZuuN7-pE','2025-02-16',35.73,63026,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,2144,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:25','2026-12-18 14:55:25'),
(138,'Nv5fDtuY02E','25','Venezolanos encuentran el amor en Quito','https://www.youtube.com/watch?v=Nv5fDtuY02E','2024-07-25',9.78,1368,NULL,'none',NULL,'Sociedad / territorio',NULL,NULL,587,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:25','2026-12-18 14:55:25'),
(139,'NBw3a7tVJWE','24','Tierra Canela revela los momentos más difíciles que ha vivido sobre el escenario','https://www.youtube.com/watch?v=NBw3a7tVJWE','2024-08-15',50.33,15987,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,3020,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:26','2026-12-18 14:55:26'),
(140,'-vA2k8GUaAE','25','El sabor y la bohemia se juntan en un lugar llamado La Carnicería.','https://www.youtube.com/watch?v=-vA2k8GUaAE','2024-11-23',10.22,627,NULL,'none',NULL,'Gastronomía',NULL,NULL,613,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:26','2026-12-18 14:55:26'),
(141,'phdYxiNuBgc','27','Los Cosmos, donde se encontraban los primeros gamers - Gastando Suela','https://www.youtube.com/watch?v=phdYxiNuBgc','2024-12-15',6.80,431,NULL,'none',NULL,'Gastando Suela / ciudad',NULL,NULL,408,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:26','2026-12-18 14:55:26'),
(142,'1peisRuyBw8','25','IA y educación, el presente más brillante | Manuel Herrera | La PIzarra EC','https://www.youtube.com/watch?v=1peisRuyBw8','2026-04-27',17.73,1807,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,1064,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:26','2026-12-18 14:55:26'),
(143,'WjkdwHeSIeU','17','Un ecuatoriano rumbo a la UFC: la lucha de Adrián Luna','https://www.youtube.com/watch?v=WjkdwHeSIeU','2025-08-22',8.90,1182,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,534,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:26','2026-12-18 14:55:26'),
(144,'k1eWsOsTGws','25','Gastando suela en la Naciones Unidas','https://www.youtube.com/watch?v=k1eWsOsTGws','2024-11-24',11.03,884,NULL,'none',NULL,'Gastando Suela / ciudad',NULL,NULL,662,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:26','2026-12-18 14:55:26'),
(145,'bxvaxyFpJRk','24','Carmen Villalobos revela cómo es realmente su vida detrás de Top Chef','https://www.youtube.com/watch?v=bxvaxyFpJRk','2024-08-12',10.18,14675,NULL,'none',NULL,'Arte / entretenimiento',NULL,NULL,611,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:27','2026-12-18 14:55:27'),
(146,'TJJ72ftqiLY','25','Esteban Verdesoto deja sus emociones, en El Sillón','https://www.youtube.com/watch?v=TJJ72ftqiLY','2024-04-16',31.55,1340,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,1893,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:27','2026-12-18 14:55:27'),
(147,'Q1L9xh5Mceg','24','Roberto Manrique comparte sus emociones y reflexiones','https://www.youtube.com/watch?v=Q1L9xh5Mceg','2024-09-30',39.68,881,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,2381,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:27','2026-12-18 14:55:27'),
(148,'1Ww6keyRMUM','24','Paola Montes de Oca: la Chilindrina de Sin querer queriendo y el capítulo que la hizo llorar','https://www.youtube.com/watch?v=1Ww6keyRMUM','2025-07-24',10.38,4675,NULL,'none',NULL,'Arte / entretenimiento',NULL,NULL,623,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:27','2026-12-18 14:55:27'),
(149,'AzconokDAqY','25','Jorge Palacios: de la música a la comedia y el miedo que tuvo que vencer','https://www.youtube.com/watch?v=AzconokDAqY','2025-12-13',9.47,684,NULL,'none',NULL,'Arte / entretenimiento',NULL,NULL,568,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:27','2026-12-18 14:55:27'),
(150,'5iN62Ws9GZw','24','Ivette Montalvo y los viajes que te transforman — del miedo a la libertad | Diálogos sin Sombrero','https://www.youtube.com/watch?v=5iN62Ws9GZw','2025-06-29',25.05,337,NULL,'none',NULL,'Diálogos sin Sombrero / cultura',NULL,NULL,1503,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:28','2026-12-18 14:55:28'),
(151,'EToC2A8OKM0','24','Santiago Garzozi: el actor ecuatoriano que brilla en Europa y cumple su sueño','https://www.youtube.com/watch?v=EToC2A8OKM0','2025-02-02',22.08,425,NULL,'none',NULL,'Arte / entretenimiento',NULL,NULL,1325,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:28','2026-12-18 14:55:28'),
(152,'Ov0PsTFfvbw','25','Santiago Estrella visitó el barrio Promoción Familiar en el Sur de Quito.','https://www.youtube.com/watch?v=Ov0PsTFfvbw','2025-05-02',11.48,1295,NULL,'none',NULL,'Gastando Suela / ciudad',NULL,NULL,689,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:28','2026-12-18 14:55:28'),
(153,'xz71ZhxtDsA','24','Teff Palacios revela cómo enfrenta las críticas y comentarios en redes sociales','https://www.youtube.com/watch?v=xz71ZhxtDsA','2026-02-06',20.53,566,NULL,'none',NULL,'Arte / entretenimiento',NULL,NULL,1232,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:28','2026-12-18 14:55:28'),
(154,'P-9TgaU-5hw','25','Dos empresas textiles apuestan por la energía solar en Imbabura','https://www.youtube.com/watch?v=P-9TgaU-5hw','2024-11-16',4.72,909,NULL,'none',NULL,'Sociedad / territorio',NULL,NULL,283,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:28','2026-12-18 14:55:28'),
(155,'ioHBkOllC_U','22','Andrés Sacoto pasa por #LaPeinilla','https://www.youtube.com/watch?v=ioHBkOllC_U','2023-04-11',43.83,306,NULL,'none',NULL,'Arte / entretenimiento',NULL,NULL,2630,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:29','2026-12-18 14:55:29'),
(156,'cy3FhmMgG0I','24','Antonio Valencia se confiesa sobre la Tri, el Piso 17, Liga y El Nacional  I Confesionario','https://www.youtube.com/watch?v=cy3FhmMgG0I','2024-06-05',5.93,4431,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,356,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:29','2026-12-18 14:55:29'),
(157,'dfVHJJ1VzTA','24','Los Bustabrothers: Los TikTokers Ecuatorianos que Conquistan Corazones a Nivel Internacional','https://www.youtube.com/watch?v=dfVHJJ1VzTA','2024-09-12',53.87,676,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,3232,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:29','2026-12-18 14:55:29'),
(158,'sYn2STtClCU','24','Polo Carrera, la leyenda del fútbol ecuatoriano que enfrentó a Brasil y es ídolo de Liga de Quito','https://www.youtube.com/watch?v=sYn2STtClCU','2025-06-05',30.48,1444,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,1829,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:29','2026-12-18 14:55:29'),
(159,'9owNkmjVqao','17','Luis Fernando Saritama confiesa sus pecados futboleros','https://www.youtube.com/watch?v=9owNkmjVqao','2025-04-24',10.30,2341,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,618,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:29','2026-12-18 14:55:29'),
(160,'bwVIVVLZtQo','24','Matías Oyola se confiesa sobre Barcelona Sporting Club y la Selección de Ecuador I Confesionario','https://www.youtube.com/watch?v=bwVIVVLZtQo','2024-07-10',5.73,3218,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,344,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:29','2026-12-18 14:55:29'),
(161,'HZifHrI8otk','17','Edgardo Bauza: un legado y una lucha que buscan perdurar','https://www.youtube.com/watch?v=HZifHrI8otk','2025-12-03',9.40,1282,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,564,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:30','2026-12-18 14:55:30'),
(162,'E6PBQv0TcsU','24','Gustavo \'Potro\' Figueroa se confiesa sobre Aucas, sus anécdotas futboleras y secretos íntimos','https://www.youtube.com/watch?v=E6PBQv0TcsU','2024-06-28',9.28,427,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,557,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:30','2026-12-18 14:55:30'),
(163,'f0dvORD3Zy0','25','Gregorio Pernía, ‘el Titi’, revela su viaje en el mundo de la actuación','https://www.youtube.com/watch?v=f0dvORD3Zy0','2024-10-13',21.90,559,NULL,'none',NULL,'Arte / entretenimiento',NULL,NULL,1314,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:30','2026-12-18 14:55:30'),
(164,'B1re7xLkSEc','17','Gaby Vargas confiesa sus pecados en el patinaje','https://www.youtube.com/watch?v=B1re7xLkSEc','2025-03-13',13.98,1813,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,839,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:30','2026-12-18 14:55:30'),
(165,'RqWLZGwWrx0','25','La salud mental detrás del micrófono y el diván','https://www.youtube.com/watch?v=RqWLZGwWrx0','2024-05-09',22.58,964,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,1355,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:30','2026-12-18 14:55:30'),
(166,'yPFyaE-vYxQ','27','Mamás solteras: criar solas sin desaparecer en el intento','https://www.youtube.com/watch?v=yPFyaE-vYxQ','2026-04-07',56.53,135,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,3392,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:31','2026-12-18 14:55:31'),
(167,'Ma8sjrnOw1s','25','Álvaro Bermeo (Guardarraya) en Diálogos de Metro: ¿Se puede vivir de la música en Ecuador?','https://www.youtube.com/watch?v=Ma8sjrnOw1s','2026-04-25',23.63,3326,NULL,'none',NULL,'Diálogos sin Sombrero / cultura',NULL,NULL,1418,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:31','2026-12-18 14:55:31'),
(168,'fduyR7mGuTc','24','Raquel Bustamante revela cómo empezó a cantar antes de llegar a Free Cover','https://www.youtube.com/watch?v=fduyR7mGuTc','2025-04-06',30.50,6888,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,1830,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:31','2026-12-18 14:55:31'),
(169,'up6UaEb3XN8','24','Alex Alvear: de Promesas Temporales a Wañukta Tonic | Diálogo sin Sombrero','https://www.youtube.com/watch?v=up6UaEb3XN8','2025-07-29',40.03,442,NULL,'none',NULL,'Diálogos sin Sombrero / cultura',NULL,NULL,2402,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:31','2026-12-18 14:55:31'),
(170,'QrknY78cRlA','24','Katty Egas comparte su historia, música y éxito','https://www.youtube.com/watch?v=QrknY78cRlA','2024-11-17',37.52,3239,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,2251,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:32','2026-12-18 14:55:32'),
(171,'2ajS65C2ZBE','24','#Juanes deja su zona de confort para abrir su ‘Vida cotidiana’','https://www.youtube.com/watch?v=2ajS65C2ZBE','2023-05-19',8.33,2709,NULL,'none',NULL,'Arte / entretenimiento',NULL,NULL,500,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:32','2026-12-18 14:55:32'),
(172,'3Myk4hbjBFE','24','Lucas Ortiz y la historia de Flix Pussy Cola | Diálogos sin Sombrero','https://www.youtube.com/watch?v=3Myk4hbjBFE','2025-07-14',27.60,1517,NULL,'none',NULL,'Diálogos sin Sombrero / cultura',NULL,NULL,1656,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:32','2026-12-18 14:55:32'),
(173,'KnS-XJqX10U','25','La batalla de Esteban Ávila contra la depresión','https://www.youtube.com/watch?v=KnS-XJqX10U','2024-05-07',10.33,30727,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,620,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:32','2026-12-18 14:55:32'),
(174,'12lOCNwUDGM','17','Marta Fierro confiesa la realidad del ajedrez ecuatoriano','https://www.youtube.com/watch?v=12lOCNwUDGM','2025-12-12',9.78,4532,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,587,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:32','2026-12-18 14:55:32'),
(175,'JgLK_leroow','22','La mentira de la \"mamá relajada\": Sueño y crianza real','https://www.youtube.com/watch?v=JgLK_leroow','2026-12-11',33.72,216,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,2023,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:32','2026-12-18 14:55:32'),
(176,'8rN8P278Ak4','24','Gabriel Pereyra, DT de Aucas \'luchador\' a tiempo completo.','https://www.youtube.com/watch?v=8rN8P278Ak4','2025-02-24',18.50,917,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,1110,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:33','2026-12-18 14:55:33'),
(177,'Jd7mVeNKbnA','25','Talento con propósito I Diego Alejandro Jaramillo I La Pizarra EC','https://www.youtube.com/watch?v=Jd7mVeNKbnA','2025-09-24',22.98,1465,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,1379,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:33','2026-12-18 14:55:33'),
(178,'Y2T9B3TFr60','17','La educación online | Jorge Baeza | La Pizarra EC | El Comercio Ecuador','https://www.youtube.com/watch?v=Y2T9B3TFr60','2025-10-14',26.20,528,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,1572,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:33','2026-12-18 14:55:33'),
(179,'seS1a6nFUWk','24','Beto Valencia: del collage digital a la portada del New York Times | Diálogos sin Sombrero','https://www.youtube.com/watch?v=seS1a6nFUWk','2025-08-05',40.47,233,NULL,'none',NULL,'Diálogos sin Sombrero / cultura',NULL,NULL,2428,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:33','2026-12-18 14:55:33'),
(180,'2h4P6SLZUpw','17','¿Qué pasa si la IA nos supera? | Singularidad | Marco Benalcázar | La Pizarra EC','https://www.youtube.com/watch?v=2h4P6SLZUpw','2026-09-18',14.70,1443,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,882,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:33','2026-12-18 14:55:33'),
(181,'9SJx4urzeHs','27','Innovar es la clave para emprender | Andrés Zurita (AEI) | La Pizarra EC','https://www.youtube.com/watch?v=9SJx4urzeHs','2025-04-30',24.35,224,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,1461,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:33','2026-12-18 14:55:33'),
(182,'--A9MEh2fow','24','Verónica Noboa: de actriz y modelo a DJ y activista | Diálogo sin Sombrero','https://www.youtube.com/watch?v=--A9MEh2fow','2025-07-22',40.43,764,NULL,'none',NULL,'Diálogos sin Sombrero / cultura',NULL,NULL,2426,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:34','2026-12-18 14:55:34'),
(183,'9_VJy7c4gJg','25','Explora la salud mental en Quito, entre voces y desafíos','https://www.youtube.com/watch?v=9_VJy7c4gJg','2024-05-06',11.77,1158,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,706,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:34','2026-12-18 14:55:34'),
(184,'C8Ud-H2vd0o','22','La ciencia es una aliada en la defensa #antiminera en Íntag','https://www.youtube.com/watch?v=C8Ud-H2vd0o','2023-04-26',11.82,1195,NULL,'none',NULL,'Sociedad / territorio',NULL,NULL,709,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:34','2026-12-18 14:55:34'),
(185,'U9CCk5wO37o','25','Contaminación del río Napo por la minería ilegal en Ecuador','https://www.youtube.com/watch?v=U9CCk5wO37o','2024-06-17',6.88,3882,NULL,'none',NULL,'Sociedad / territorio',NULL,NULL,413,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:34','2026-12-18 14:55:34'),
(186,'bCnAbh5HLxk','17','Desde los 45 el cuerpo cambia… ¿es la edad o tus hormonas las que están hablando?','https://www.youtube.com/watch?v=bCnAbh5HLxk','2025-12-17',42.80,419,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,2568,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:34','2026-12-18 14:55:34'),
(187,'WTL47dCw6fg','24','Esteban Paz cuenta por qué aceptó el reto de construir una nueva historia en Leones del Norte','https://www.youtube.com/watch?v=WTL47dCw6fg','2026-02-21',27.45,899,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,1647,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:35','2026-12-18 14:55:35'),
(188,'zw6MZ7d9vg0','24','Kerly Morán y el dolor de cantar de luto más la verdad tras la acusación de infidelidad','https://www.youtube.com/watch?v=zw6MZ7d9vg0','2026-08-18',30.60,3334,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,1836,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:35','2026-12-18 14:55:35'),
(189,'srZHjrUf218','27','Divorcio después de tener hijos: la realidad que nadie cuenta','https://www.youtube.com/watch?v=srZHjrUf218','2026-02-23',47.15,335,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,2829,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:35','2026-12-18 14:55:35'),
(190,'mQ_ydWhKAgI','22','Amar y soltar: el duelo por mamá e hijos desde la tanatología','https://www.youtube.com/watch?v=mQ_ydWhKAgI','2026-04-27',68.28,234,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,4097,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:35','2026-12-18 14:55:35'),
(191,'IB_qMBiyWak','24','En el Sillón Exprés con Fernanda de Pandora: secretos del +INESPERADO TOUR en Ecuador','https://www.youtube.com/watch?v=IB_qMBiyWak','2025-06-05',12.28,423,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,737,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:35','2026-12-18 14:55:35'),
(192,'ihEysvBSIdU','24','Valeria Mena revela su miedo a morir tras una cirugía a corazón abierto','https://www.youtube.com/watch?v=ihEysvBSIdU','2026-09-28',20.48,401,NULL,'none',NULL,'En el Sillón / entrevistas personales',NULL,NULL,1229,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:35','2026-12-18 14:55:35'),
(193,'gVHiX_rZ_gk','24','David Hurtado se confiesa antes de los Juegos Olímpicos','https://www.youtube.com/watch?v=gVHiX_rZ_gk','2024-07-24',4.83,1236,NULL,'none',NULL,'Deportes / perfiles',NULL,NULL,290,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:36','2026-12-18 14:55:36'),
(194,'bFSWDQSk5aI','17','Sebastián Moncayo revela si habrá segunda temporada de ‘Chespirito: sin querer queriendo’','https://www.youtube.com/watch?v=bFSWDQSk5aI','2025-07-09',9.15,765,NULL,'none',NULL,'Arte / entretenimiento',NULL,NULL,549,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:36','2026-12-18 14:55:36'),
(195,'8E-KE-Huees','24','Baltazar Ushca, el último hielero del Chimborazo, falleció','https://www.youtube.com/watch?v=8E-KE-Huees','2024-10-11',3.22,23128,NULL,'none',NULL,'Sociedad / territorio',NULL,NULL,193,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:36','2026-12-18 14:55:36'),
(196,'XCCkJGbouUo','24','Estos son los rostros de Jesús en el cine','https://www.youtube.com/watch?v=XCCkJGbouUo','2025-04-18',2.07,4327,NULL,'none',NULL,'Arte / entretenimiento',NULL,NULL,124,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:36','2026-12-18 14:55:36'),
(197,'t4PML5xOhlM','27','🗳️ Consulta popular o referendo: ¿sabes cuál es la diferencia? 🤔','https://www.youtube.com/watch?v=t4PML5xOhlM','2025-11-06',23.93,372,NULL,'none',NULL,'Conocimiento / bienestar',NULL,NULL,1436,'Pendiente','Pendiente','Pendiente','Pendiente',NULL,NULL,'unavailable',NULL,NULL,NULL,NULL,'pending',6,'2026-12-18 14:55:36','2026-12-18 14:55:36');
/*!40000 ALTER TABLE `videos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `youtube_connections`
--

DROP TABLE IF EXISTS `youtube_connections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `youtube_connections` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `channel_id` varchar(255) DEFAULT NULL,
  `channel_title` varchar(255) DEFAULT NULL,
  `access_token` text NOT NULL,
  `refresh_token` text DEFAULT NULL,
  `token_expires_at` timestamp NULL DEFAULT NULL,
  `scopes` text DEFAULT NULL,
  `last_checked_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `youtube_connections_user_id_unique` (`user_id`),
  CONSTRAINT `youtube_connections_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `youtube_connections`
--

LOCK TABLES `youtube_connections` WRITE;
/*!40000 ALTER TABLE `youtube_connections` DISABLE KEYS */;
INSERT INTO `youtube_connections` VALUES
(2,1,'UCCsXGrsNegXhFKmYoS2k34w','Videografía GEC','eyJpdiI6Imc1MEJpdkxxdVJjemczNnNKeFlMbXc9PSIsInZhbHVlIjoiWVJkRWRtdTAralI1NWtPWi96UWIydUN3cktFTWIrbFNNd21IR0ZDUEZXdzg1ZTh0WTRRdFo2WU1zVXpSaW1HejE3QUU2Q0NmUDFybVIwNEpnVDRxTVg1dEVZR0xlVDF4TWN0MGVlemNWMjBNeTh2MEpKb2hvanFUamlxd0FuMWtvSk9qbDBZSDM0c3pjRklqL0g0aVNXNDlvaFduRzh5VzZwREU5d2U3bXY4bkMzU05VU01xQ3BoaG5HN05OU3ArdUZYT1hKWHU1bzNrSzdyN2U5aWVwWlFlY0tJbkpOWW9lK2gwT0dsaWJWQ1NDREVya1pJdVR3LzBpNUlFbGNMYzFJMGZIaHRQZFhveWh6YWhoN0sxYVl5NnJ4d0I2SXJJUk02ZTN3L3lldkVCWDVtNzZGMFFHem50bHJjQkY2MVFRQWZGelh3R0wwRjA5RkxydHBSMXZnPT0iLCJtYWMiOiI2ZWQ3ZGM5OGM1MmVlZDViM2M5YTUxN2Q4MThkYTc2ZmY2YmVjOGMxMjM5YjEzN2VlYjM0MDA1MjNmMWE0NDJlIiwidGFnIjoiIn0=','eyJpdiI6Imx0NUw1bnpvVTYraG1WdjkwT2YzblE9PSIsInZhbHVlIjoieEtSaDgwN2wvbVN3SWk4Q3gzbHRxY3lKS3hEd0c1eUhwOU5nM0JLNEpKRmhJUzNnZGdLYXZNTUUvblU3N2t3aVdhQ2pkang2VGNDNUw4TGc5R2RNTDVuaGVPU2tMekVEbDdjTktWYTJ6Smp4clBiL0c5cERoVyttNEtJWXg2SXZwQTdsSjkvUFhvWGNZQWQ1dEF1TkM3S0xVNzlBbEdVK1V0SHMxaTV6STNNPSIsIm1hYyI6ImI4Mjk0M2ZiZmI5YzgzOTkzYzJmMTUwN2M3ZTlmODA3NTU5NTIzODgwNWYyYjY3Y2M3ZWMwMDVlN2I5ODA4YWMiLCJ0YWciOiIifQ==','2026-12-18 15:55:17','https://www.googleapis.com/auth/youtube.force-ssl','2026-12-17 15:07:26','2026-12-17 11:07:57','2026-12-18 14:55:18');
/*!40000 ALTER TABLE `youtube_connections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'YOUTUBE'
--

--
-- Dumping routines for database 'YOUTUBE'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-20  5:24:49
