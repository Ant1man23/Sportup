-- MySQL dump 10.13  Distrib 8.4.7, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: sportup_db
-- ------------------------------------------------------
-- Server version	8.4.7

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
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
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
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
-- Table structure for table `conversations`
--

DROP TABLE IF EXISTS `conversations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conversations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_id` bigint unsigned DEFAULT NULL,
  `team_id` bigint unsigned DEFAULT NULL,
  `user_a_id` bigint unsigned DEFAULT NULL,
  `user_b_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_direct_conversation` (`user_a_id`,`user_b_id`),
  KEY `conversations_session_id_foreign` (`session_id`),
  KEY `conversations_team_id_foreign` (`team_id`),
  KEY `conversations_user_b_id_foreign` (`user_b_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conversations`
--

LOCK TABLES `conversations` WRITE;
/*!40000 ALTER TABLE `conversations` DISABLE KEYS */;
INSERT INTO `conversations` VALUES (1,'session',NULL,NULL,NULL,NULL,'2026-10-16 11:35:24','2026-10-16 11:35:24'),(2,'team',NULL,1,NULL,NULL,'2026-10-16 15:10:58','2026-10-16 15:10:58'),(3,'session',4,NULL,NULL,NULL,'2026-10-20 19:05:29','2026-10-20 19:05:29'),(4,'session',14,NULL,NULL,NULL,'2026-10-20 19:07:49','2026-10-20 19:07:49'),(5,'session',15,NULL,NULL,NULL,'2026-10-20 19:12:08','2026-10-20 19:12:08'),(6,'session',18,NULL,NULL,NULL,'2026-10-21 12:42:17','2026-10-21 12:42:17'),(7,'session',7,NULL,NULL,NULL,'2026-10-21 12:52:48','2026-10-21 12:52:48'),(8,'session',19,NULL,NULL,NULL,'2026-10-21 12:54:04','2026-10-21 12:54:04'),(10,'session',21,NULL,NULL,NULL,'2026-10-23 10:27:48','2026-10-23 10:27:48'),(11,'session',22,NULL,NULL,NULL,'2026-10-23 10:29:42','2026-10-23 10:29:42'),(12,'session',6,NULL,NULL,NULL,'2026-10-25 13:06:04','2026-10-25 13:06:04'),(13,'session',23,NULL,NULL,NULL,'2026-11-03 07:23:01','2026-11-03 07:23:01');
/*!40000 ALTER TABLE `conversations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `devices`
--

DROP TABLE IF EXISTS `devices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `devices` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `fcm_token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `platform` enum('ios','android') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'android',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `devices_fcm_token_unique` (`fcm_token`),
  KEY `devices_user_id_index` (`user_id`),
  CONSTRAINT `fk_devices_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `devices`
--

LOCK TABLES `devices` WRITE;
/*!40000 ALTER TABLE `devices` DISABLE KEYS */;
INSERT INTO `devices` VALUES (11,7,'diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8','android','2026-11-03 07:18:34','2026-11-03 07:18:34');
/*!40000 ALTER TABLE `devices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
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
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
INSERT INTO `jobs` VALUES (2,'default','{\"uuid\":\"b67a15e8-fda7-4be0-852d-3e8e195d3fd0\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 1 - 0\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"1\\\";s:12:\\\"score_team_b\\\";s:1:\\\"0\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"23\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747856,1792747856),(3,'default','{\"uuid\":\"708ec0c7-b086-42a7-82ec-debfb0dae293\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe B\\\";s:4:\\\"body\\\";s:48:\\\"Point pour Équipe B (Un joueur) ! Score : 1 - 1\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_b\\\";s:12:\\\"score_team_a\\\";s:1:\\\"1\\\";s:12:\\\"score_team_b\\\";s:1:\\\"1\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"24\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747858,1792747858),(4,'default','{\"uuid\":\"904a0762-ddff-4101-966f-2bd4c8421992\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 2 - 1\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"2\\\";s:12:\\\"score_team_b\\\";s:1:\\\"1\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"25\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747862,1792747862),(5,'default','{\"uuid\":\"b0fa4f5a-80a7-486b-81e7-4457f22fc719\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe B\\\";s:4:\\\"body\\\";s:48:\\\"Point pour Équipe B (Un joueur) ! Score : 2 - 2\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_b\\\";s:12:\\\"score_team_a\\\";s:1:\\\"2\\\";s:12:\\\"score_team_b\\\";s:1:\\\"2\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"26\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747864,1792747864),(6,'default','{\"uuid\":\"9177bbc5-cdf2-4e2c-8fbf-6c1ad7521703\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 3 - 2\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:3:\\\"ace\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"3\\\";s:12:\\\"score_team_b\\\";s:1:\\\"2\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"27\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747866,1792747866),(7,'default','{\"uuid\":\"13a3cb36-6ea1-4dab-8e99-159a0bba31a9\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe B\\\";s:4:\\\"body\\\";s:48:\\\"Point pour Équipe B (Un joueur) ! Score : 3 - 3\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_b\\\";s:12:\\\"score_team_a\\\";s:1:\\\"3\\\";s:12:\\\"score_team_b\\\";s:1:\\\"3\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"28\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747871,1792747871),(8,'default','{\"uuid\":\"5d3b11e6-8e46-4a3a-b4f5-86268df3b688\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 4 - 3\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"4\\\";s:12:\\\"score_team_b\\\";s:1:\\\"3\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"29\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747882,1792747882),(9,'default','{\"uuid\":\"959fdfa5-20a1-4a06-adcd-302a9003c1af\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 5 - 3\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"5\\\";s:12:\\\"score_team_b\\\";s:1:\\\"3\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"30\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747886,1792747886),(10,'default','{\"uuid\":\"3c262af6-8bce-445e-a6aa-b10be7e29e7d\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe B\\\";s:4:\\\"body\\\";s:48:\\\"Point pour Équipe B (Un joueur) ! Score : 5 - 4\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_b\\\";s:12:\\\"score_team_a\\\";s:1:\\\"5\\\";s:12:\\\"score_team_b\\\";s:1:\\\"4\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"31\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747890,1792747890),(11,'default','{\"uuid\":\"f3c84e5b-9a8d-4af6-8373-8fd8da87a83c\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 6 - 4\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"6\\\";s:12:\\\"score_team_b\\\";s:1:\\\"4\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"32\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747903,1792747903),(12,'default','{\"uuid\":\"f895aeb5-2444-4d27-9f9a-34083e5488b8\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe B\\\";s:4:\\\"body\\\";s:48:\\\"Point pour Équipe B (Un joueur) ! Score : 6 - 5\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_b\\\";s:12:\\\"score_team_a\\\";s:1:\\\"6\\\";s:12:\\\"score_team_b\\\";s:1:\\\"5\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"33\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747905,1792747905),(13,'default','{\"uuid\":\"d045b86a-f8a2-4a46-b9ae-555b5e52bf49\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 7 - 5\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"7\\\";s:12:\\\"score_team_b\\\";s:1:\\\"5\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"34\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747907,1792747907),(14,'default','{\"uuid\":\"a707b7f3-a108-4c32-9ba5-5367dd75a937\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 8 - 5\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"8\\\";s:12:\\\"score_team_b\\\";s:1:\\\"5\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"35\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747909,1792747909),(15,'default','{\"uuid\":\"ddd1886b-0de7-4230-8a29-12036952e0da\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 9 - 5\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"9\\\";s:12:\\\"score_team_b\\\";s:1:\\\"5\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"36\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747910,1792747910),(16,'default','{\"uuid\":\"bb8daa0f-8846-409f-a51a-72e19ef941a4\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:49:\\\"Point pour Équipe A (Un joueur) ! Score : 10 - 5\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:2:\\\"10\\\";s:12:\\\"score_team_b\\\";s:1:\\\"5\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"37\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747913,1792747913),(17,'default','{\"uuid\":\"cc86c3c4-4340-4e17-9fd9-4d90119e8aaa\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 1 - 0\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"1\\\";s:12:\\\"score_team_b\\\";s:1:\\\"0\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"38\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747933,1792747933),(18,'default','{\"uuid\":\"3a5bf9b8-089d-41c4-82c6-a1bd68a065d2\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 2 - 0\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"2\\\";s:12:\\\"score_team_b\\\";s:1:\\\"0\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"39\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747935,1792747935),(19,'default','{\"uuid\":\"3028a368-6254-42f6-b62c-00d7d3d9fbe6\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe B\\\";s:4:\\\"body\\\";s:48:\\\"Point pour Équipe B (Un joueur) ! Score : 2 - 1\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_b\\\";s:12:\\\"score_team_a\\\";s:1:\\\"2\\\";s:12:\\\"score_team_b\\\";s:1:\\\"1\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"40\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747940,1792747940),(20,'default','{\"uuid\":\"92a388f5-6077-42e6-b413-ec3f9edea17d\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 3 - 1\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"3\\\";s:12:\\\"score_team_b\\\";s:1:\\\"1\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"41\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747968,1792747968),(21,'default','{\"uuid\":\"eb01ec89-d80a-4e8a-9550-093ac54ceeec\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:48:\\\"Point pour Équipe A (Un joueur) ! Score : 4 - 1\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"4\\\";s:12:\\\"score_team_b\\\";s:1:\\\"1\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"42\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747970,1792747970),(22,'default','{\"uuid\":\"f0fce5a4-d490-485a-afe1-3cdbebac6724\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 1 - 0\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"1\\\";s:12:\\\"score_team_b\\\";s:1:\\\"0\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"43\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747980,1792747980),(23,'default','{\"uuid\":\"63a9b1f7-7c3f-47d6-ba02-4eca95c50aa9\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 2 - 0\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"2\\\";s:12:\\\"score_team_b\\\";s:1:\\\"0\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"44\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747983,1792747983),(24,'default','{\"uuid\":\"a2012a1d-c4a0-412c-bc85-a78959c02e4b\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe B\\\";s:4:\\\"body\\\";s:48:\\\"Point pour Équipe B (Un joueur) ! Score : 2 - 1\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_b\\\";s:12:\\\"score_team_a\\\";s:1:\\\"2\\\";s:12:\\\"score_team_b\\\";s:1:\\\"1\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"45\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747984,1792747984),(25,'default','{\"uuid\":\"3c7cce10-8c5a-43dd-b322-9da1997c28a7\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 3 - 1\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"3\\\";s:12:\\\"score_team_b\\\";s:1:\\\"1\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"46\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747987,1792747987),(26,'default','{\"uuid\":\"a44d549c-cf01-46f7-94aa-2dffa224e237\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe B\\\";s:4:\\\"body\\\";s:48:\\\"Point pour Équipe B (Un joueur) ! Score : 3 - 2\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_b\\\";s:12:\\\"score_team_a\\\";s:1:\\\"3\\\";s:12:\\\"score_team_b\\\";s:1:\\\"2\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"47\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747989,1792747989),(27,'default','{\"uuid\":\"414a2be2-7d34-4438-8bcd-748a0fe9c28a\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 4 - 2\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"4\\\";s:12:\\\"score_team_b\\\";s:1:\\\"2\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"48\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792747991,1792747991),(28,'default','{\"uuid\":\"8b5d4e3c-8749-4c8d-bdaa-ccef5e3a19c8\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 5 - 2\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"5\\\";s:12:\\\"score_team_b\\\";s:1:\\\"2\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"49\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792748001,1792748001),(29,'default','{\"uuid\":\"d5829faf-ca93-4380-b1c9-cd1667aee660\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe B\\\";s:4:\\\"body\\\";s:48:\\\"Point pour Équipe B (Un joueur) ! Score : 5 - 3\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_b\\\";s:12:\\\"score_team_a\\\";s:1:\\\"5\\\";s:12:\\\"score_team_b\\\";s:1:\\\"3\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"50\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792748003,1792748003),(30,'default','{\"uuid\":\"a702a2c0-4a75-4145-afdb-5cb2fb808bc9\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:22:\\\"🏐 POINT ! Équipe A\\\";s:4:\\\"body\\\";s:46:\\\"Point pour Équipe A (antman1) ! Score : 6 - 3\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:10:\\\"event_type\\\";s:5:\\\"point\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"6\\\";s:12:\\\"score_team_b\\\";s:1:\\\"3\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"51\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792748006,1792748006),(31,'default','{\"uuid\":\"f769013b-2fff-4f7f-8328-55e633a34d8a\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:45:\\\"🏁 Fin de match ! Équipe A 0 - 0 Équipe B\\\";s:4:\\\"body\\\";s:100:\\\"Coup de sifflet final ! Retrouvez le résumé du match et les statistiques détaillées sur SportUp.\\\";s:4:\\\"data\\\";a:8:{s:8:\\\"match_id\\\";s:2:\\\"15\\\";s:10:\\\"session_id\\\";s:2:\\\"22\\\";s:12:\\\"score_team_a\\\";s:1:\\\"0\\\";s:12:\\\"score_team_b\\\";s:1:\\\"0\\\";s:4:\\\"type\\\";s:14:\\\"match_finished\\\";s:15:\\\"notification_id\\\";s:2:\\\"52\\\";s:18:\\\"related_session_id\\\";s:2:\\\"22\\\";s:16:\\\"related_match_id\\\";s:2:\\\"15\\\";}}\"}}',0,NULL,1792748018,1792748018),(32,'default','{\"uuid\":\"fbd700a0-7721-463e-adc7-2b7ee274fd39\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:30:\\\"🏀 PANIER ! +2 pts Équipe A\\\";s:4:\\\"body\\\";s:45:\\\"antman1 marque pour Équipe A ! Score : 2 - 0\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"17\\\";s:10:\\\"session_id\\\";s:2:\\\"23\\\";s:10:\\\"event_type\\\";s:6:\\\"basket\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"2\\\";s:12:\\\"score_team_b\\\";s:1:\\\"0\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"54\\\";s:18:\\\"related_session_id\\\";s:2:\\\"23\\\";s:16:\\\"related_match_id\\\";s:2:\\\"17\\\";}}\"}}',0,NULL,1793683420,1793683420),(33,'default','{\"uuid\":\"6d0ddc52-ddc2-4d15-92a5-b4e22eabbaac\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:30:\\\"🏀 PANIER ! +3 pts Équipe A\\\";s:4:\\\"body\\\";s:45:\\\"antman1 marque pour Équipe A ! Score : 5 - 0\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"17\\\";s:10:\\\"session_id\\\";s:2:\\\"23\\\";s:10:\\\"event_type\\\";s:6:\\\"basket\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"5\\\";s:12:\\\"score_team_b\\\";s:1:\\\"0\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"55\\\";s:18:\\\"related_session_id\\\";s:2:\\\"23\\\";s:16:\\\"related_match_id\\\";s:2:\\\"17\\\";}}\"}}',0,NULL,1793683424,1793683424),(34,'default','{\"uuid\":\"76aa503f-cac7-4653-ad49-edd5641b2c22\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:30:\\\"🏀 PANIER ! +2 pts Équipe B\\\";s:4:\\\"body\\\";s:47:\\\"Un joueur marque pour Équipe B ! Score : 5 - 2\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"17\\\";s:10:\\\"session_id\\\";s:2:\\\"23\\\";s:10:\\\"event_type\\\";s:6:\\\"basket\\\";s:9:\\\"team_side\\\";s:6:\\\"team_b\\\";s:12:\\\"score_team_a\\\";s:1:\\\"5\\\";s:12:\\\"score_team_b\\\";s:1:\\\"2\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"56\\\";s:18:\\\"related_session_id\\\";s:2:\\\"23\\\";s:16:\\\"related_match_id\\\";s:2:\\\"17\\\";}}\"}}',0,NULL,1793683427,1793683427),(35,'default','{\"uuid\":\"bdf1f5e3-6d06-4356-9745-97f2314b625e\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:30:\\\"🏀 PANIER ! +3 pts Équipe A\\\";s:4:\\\"body\\\";s:45:\\\"antman1 marque pour Équipe A ! Score : 8 - 2\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"17\\\";s:10:\\\"session_id\\\";s:2:\\\"23\\\";s:10:\\\"event_type\\\";s:6:\\\"basket\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"8\\\";s:12:\\\"score_team_b\\\";s:1:\\\"2\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"57\\\";s:18:\\\"related_session_id\\\";s:2:\\\"23\\\";s:16:\\\"related_match_id\\\";s:2:\\\"17\\\";}}\"}}',0,NULL,1793683442,1793683442),(36,'default','{\"uuid\":\"73b8a5bb-8fb8-455d-8616-cfaab1c53729\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:30:\\\"🏀 PANIER ! +2 pts Équipe B\\\";s:4:\\\"body\\\";s:47:\\\"Un joueur marque pour Équipe B ! Score : 8 - 4\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"17\\\";s:10:\\\"session_id\\\";s:2:\\\"23\\\";s:10:\\\"event_type\\\";s:6:\\\"basket\\\";s:9:\\\"team_side\\\";s:6:\\\"team_b\\\";s:12:\\\"score_team_a\\\";s:1:\\\"8\\\";s:12:\\\"score_team_b\\\";s:1:\\\"4\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"58\\\";s:18:\\\"related_session_id\\\";s:2:\\\"23\\\";s:16:\\\"related_match_id\\\";s:2:\\\"17\\\";}}\"}}',0,NULL,1793683444,1793683444),(37,'default','{\"uuid\":\"9eb7b2a6-39d2-4f14-bdab-a240c2e4052e\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:30:\\\"🏀 PANIER ! +1 pts Équipe A\\\";s:4:\\\"body\\\";s:45:\\\"antman1 marque pour Équipe A ! Score : 9 - 4\\\";s:4:\\\"data\\\";a:10:{s:8:\\\"match_id\\\";s:2:\\\"17\\\";s:10:\\\"session_id\\\";s:2:\\\"23\\\";s:10:\\\"event_type\\\";s:6:\\\"basket\\\";s:9:\\\"team_side\\\";s:6:\\\"team_a\\\";s:12:\\\"score_team_a\\\";s:1:\\\"9\\\";s:12:\\\"score_team_b\\\";s:1:\\\"4\\\";s:4:\\\"type\\\";s:18:\\\"match_score_update\\\";s:15:\\\"notification_id\\\";s:2:\\\"59\\\";s:18:\\\"related_session_id\\\";s:2:\\\"23\\\";s:16:\\\"related_match_id\\\";s:2:\\\"17\\\";}}\"}}',0,NULL,1793683447,1793683447),(38,'default','{\"uuid\":\"15906490-9fff-4e9e-b028-52c0ebfff390\",\"displayName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":30,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendPushNotificationJob\",\"command\":\"O:32:\\\"App\\\\Jobs\\\\SendPushNotificationJob\\\":4:{s:6:\\\"tokens\\\";a:1:{i:0;s:142:\\\"diZWabKhTqiTOT4HCaO8kA:APA91bFJysdcb8qhMBgqTKuCESNHt7xzK8K8jAdJ7Yzr2BdCFGrx_RRvr6lK5C_x0xIZqB1pqIsxIIp_QA7XWk2-EVq-ljEUpzypC9M--a10h17TK1zZVG8\\\";}s:5:\\\"title\\\";s:45:\\\"🏁 Fin de match ! Équipe A 9 - 4 Équipe B\\\";s:4:\\\"body\\\";s:100:\\\"Coup de sifflet final ! Retrouvez le résumé du match et les statistiques détaillées sur SportUp.\\\";s:4:\\\"data\\\";a:8:{s:8:\\\"match_id\\\";s:2:\\\"17\\\";s:10:\\\"session_id\\\";s:2:\\\"23\\\";s:12:\\\"score_team_a\\\";s:1:\\\"9\\\";s:12:\\\"score_team_b\\\";s:1:\\\"4\\\";s:4:\\\"type\\\";s:14:\\\"match_finished\\\";s:15:\\\"notification_id\\\";s:2:\\\"60\\\";s:18:\\\"related_session_id\\\";s:2:\\\"23\\\";s:16:\\\"related_match_id\\\";s:2:\\\"17\\\";}}\"}}',0,NULL,1793683463,1793683463);
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `match_events`
--

DROP TABLE IF EXISTS `match_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `match_events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `match_id` bigint unsigned NOT NULL,
  `type` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `team_side` enum('team_a','team_b') COLLATE utf8mb4_unicode_ci NOT NULL,
  `player_id` bigint unsigned DEFAULT NULL,
  `sub_in_player_id` bigint unsigned DEFAULT NULL,
  `sub_out_player_id` bigint unsigned DEFAULT NULL,
  `related_player_id` bigint unsigned DEFAULT NULL,
  `points` tinyint unsigned DEFAULT NULL,
  `shot_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shot_result` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rebound_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foul_type` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `minute` smallint unsigned NOT NULL,
  `period` tinyint unsigned NOT NULL DEFAULT '1',
  `set_number` tinyint unsigned DEFAULT NULL,
  `match_time_seconds` smallint unsigned NOT NULL DEFAULT '0',
  `recorded_by` bigint unsigned DEFAULT NULL,
  `is_cancelled` tinyint(1) NOT NULL DEFAULT '0',
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `idempotency_key` varchar(64) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `metadata` json DEFAULT NULL,
  `action_detail` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `match_events_player_id_foreign` (`player_id`),
  KEY `match_events_match_id_index` (`match_id`),
  KEY `match_events_sub_in_player_id_foreign` (`sub_in_player_id`),
  KEY `match_events_sub_out_player_id_foreign` (`sub_out_player_id`),
  KEY `match_events_related_player_id_foreign` (`related_player_id`),
  KEY `match_events_recorded_by_foreign` (`recorded_by`),
  KEY `match_events_match_id_idempotency_key_index` (`match_id`,`idempotency_key`),
  CONSTRAINT `fk_me_match` FOREIGN KEY (`match_id`) REFERENCES `matches` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `match_events`
--

LOCK TABLES `match_events` WRITE;
/*!40000 ALTER TABLE `match_events` DISABLE KEYS */;
INSERT INTO `match_events` VALUES (1,1,'goal','team_a',1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,14,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-09-26 07:14:11'),(2,1,'goal','team_a',1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,32,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-09-26 07:14:11'),(3,1,'goal','team_b',2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,40,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-09-26 07:14:11'),(4,3,'foul','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-14 11:55:38'),(5,3,'goal','team_b',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-14 11:55:42'),(6,3,'goal','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-14 11:56:05'),(7,3,'foul','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-14 11:56:24'),(8,4,'goal','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-14 11:57:40'),(9,4,'goal','team_b',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-14 11:57:43'),(10,4,'card_red','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-14 11:57:47'),(11,4,'card_red','team_b',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-14 11:58:20'),(12,5,'goal','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-14 18:32:36'),(13,5,'goal','team_b',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-14 18:32:45'),(14,6,'goal','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-16 07:18:00'),(15,6,'goal','team_b',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-16 07:18:03'),(16,6,'foul','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-16 07:18:06'),(17,6,'foul','team_b',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-16 07:18:09'),(18,6,'card_yellow','team_b',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-16 07:18:12'),(19,6,'card_red','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,NULL,0,NULL,NULL,NULL,NULL,'2026-10-16 07:18:15'),(20,2,'basket','team_a',1,NULL,NULL,NULL,1,'free_throw','made',NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159629864_cmt8dk',NULL,NULL,'2026-10-16 15:07:11'),(21,2,'basket','team_a',1,NULL,NULL,NULL,3,'3pt','made',NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159633911_sbsf29',NULL,NULL,'2026-10-16 15:07:15'),(22,2,'foul','team_a',1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159636929_kc8hs0',NULL,NULL,'2026-10-16 15:07:18'),(23,2,'assist','team_a',1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159641663_jwr29h',NULL,NULL,'2026-10-16 15:07:23'),(24,2,'basket','team_b',NULL,NULL,NULL,NULL,3,'3pt','made',NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159644166_xsjsvt',NULL,NULL,'2026-10-16 15:07:25'),(25,2,'missed_shot','team_b',NULL,NULL,NULL,NULL,NULL,'2pt','missed',NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159690195_uxu4yp',NULL,NULL,'2026-10-16 15:08:11'),(26,2,'missed_shot','team_a',1,NULL,NULL,NULL,NULL,'2pt','missed',NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159695048_ifel6x',NULL,NULL,'2026-10-16 15:08:16'),(27,2,'block','team_a',1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159699512_64a7jo',NULL,NULL,'2026-10-16 15:08:20'),(28,2,'basket','team_a',1,NULL,NULL,NULL,2,'2pt','made',NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159703168_qxpapk',NULL,NULL,'2026-10-16 15:08:24'),(29,2,'basket','team_a',1,NULL,NULL,NULL,1,'free_throw','made',NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159707360_owefas',NULL,NULL,'2026-10-16 15:08:28'),(30,2,'basket','team_a',1,NULL,NULL,NULL,1,'free_throw','made',NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159709841_19nyxw',NULL,NULL,'2026-10-16 15:08:31'),(31,2,'basket','team_a',1,NULL,NULL,NULL,3,'3pt','made',NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159712961_4hsjs8',NULL,NULL,'2026-10-16 15:08:34'),(32,2,'basket','team_b',NULL,NULL,NULL,NULL,3,'3pt','made',NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159714834_2svtqx',NULL,NULL,'2026-10-16 15:08:36'),(33,2,'steal','team_b',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159740594_5hellt',NULL,NULL,'2026-10-16 15:09:02'),(34,2,'steal','team_a',1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159743729_oznmfp',NULL,NULL,'2026-10-16 15:09:05'),(35,2,'turnover','team_a',1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,1,0,NULL,'mob_2_1792159746074_cebb0l',NULL,NULL,'2026-10-16 15:09:07'),(36,2,'match_ended','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,1,0,NULL,NULL,NULL,NULL,'2026-10-16 15:09:13'),(37,7,'match_ended','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,7,0,NULL,NULL,NULL,NULL,'2026-10-20 19:08:33'),(40,6,'basket','team_a',7,NULL,NULL,NULL,1,'free_throw','made',NULL,NULL,1,1,NULL,0,7,0,NULL,'mob_6_1792583032286_lwkfhc',NULL,NULL,'2026-10-21 12:43:53'),(41,6,'basket','team_b',NULL,NULL,NULL,NULL,1,'free_throw','made',NULL,NULL,1,1,NULL,0,7,0,NULL,'mob_6_1792583033426_u08k8e',NULL,NULL,'2026-10-21 12:43:54'),(42,6,'basket','team_a',7,NULL,NULL,NULL,3,'3pt','made',NULL,NULL,1,1,NULL,0,7,0,NULL,'mob_6_1792583036308_z9uzbc',NULL,NULL,'2026-10-21 12:43:56'),(43,6,'basket','team_a',7,NULL,NULL,NULL,3,'3pt','made',NULL,NULL,1,1,NULL,0,7,0,NULL,'mob_6_1792583041612_6cd9ab',NULL,NULL,'2026-10-21 12:44:02'),(44,6,'rebound','team_a',7,NULL,NULL,NULL,NULL,NULL,NULL,'defensive',NULL,1,1,NULL,0,7,0,NULL,'mob_6_1792583047424_5lof0h',NULL,NULL,'2026-10-21 12:44:08'),(45,6,'substitution','team_a',NULL,7,7,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,7,0,NULL,'mob_6_1792583055686_ntcqu8',NULL,NULL,'2026-10-21 12:44:16'),(46,6,'basket','team_a',7,NULL,NULL,NULL,3,'3pt','made',NULL,NULL,1,1,NULL,0,7,0,NULL,'mob_6_1792583062170_7ae7i5',NULL,NULL,'2026-10-21 12:44:22'),(47,6,'basket','team_a',7,NULL,NULL,NULL,3,'3pt','made',NULL,NULL,1,1,NULL,0,7,0,NULL,'mob_6_1792583064924_lnh6s8',NULL,NULL,'2026-10-21 12:44:25'),(48,6,'basket','team_a',7,NULL,NULL,NULL,2,'2pt','made',NULL,NULL,1,1,NULL,0,7,0,NULL,'mob_6_1792583082089_key15d',NULL,NULL,'2026-10-21 12:44:42'),(49,6,'basket','team_b',NULL,NULL,NULL,NULL,2,'2pt','made',NULL,NULL,1,1,NULL,0,7,0,NULL,'mob_6_1792583084713_fmda7d',NULL,NULL,'2026-10-21 12:44:45'),(50,6,'basket','team_a',7,NULL,NULL,NULL,3,'3pt','made',NULL,NULL,1,1,NULL,0,7,0,NULL,'mob_6_1792583089312_t4phki',NULL,NULL,'2026-10-21 12:44:50'),(51,6,'match_ended','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,7,0,NULL,NULL,NULL,NULL,'2026-10-21 12:44:56'),(52,6,'match_ended','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,0,7,0,NULL,NULL,NULL,NULL,'2026-10-21 12:45:18'),(53,7,'basket','team_a',7,NULL,NULL,NULL,1,'free_throw','made',NULL,NULL,1,1,NULL,0,7,0,NULL,'mob_7_1792583676851_x4mz5r',NULL,NULL,'2026-10-21 12:54:37'),(54,7,'basket','team_b',NULL,NULL,NULL,NULL,1,'free_throw','made',NULL,NULL,1,1,NULL,0,7,0,NULL,'mob_7_1792583678250_lg3iy7',NULL,NULL,'2026-10-21 12:54:38'),(55,7,'basket','team_b',NULL,NULL,NULL,NULL,1,'free_throw','made',NULL,NULL,1,1,NULL,0,7,0,NULL,'mob_7_1792583681447_99e8z2',NULL,NULL,'2026-10-21 12:54:42'),(56,7,'basket','team_a',7,NULL,NULL,NULL,1,'free_throw','made',NULL,NULL,1,1,NULL,0,7,0,NULL,'mob_7_1792583684454_xegbhl',NULL,NULL,'2026-10-21 12:54:45'),(57,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,1,1,NULL,19,7,0,NULL,'mob_15_1792747855075_zepn8e',NULL,NULL,'2026-10-23 10:30:56'),(58,15,'point','team_b',NULL,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,1,1,NULL,22,7,0,NULL,'mob_15_1792747857464_zccgtr',NULL,NULL,'2026-10-23 10:30:58'),(59,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,1,1,NULL,27,7,0,NULL,'mob_15_1792747861300_gqcrnv',NULL,NULL,'2026-10-23 10:31:02'),(60,15,'point','team_b',NULL,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,1,1,NULL,29,7,0,NULL,'mob_15_1792747862945_m2mxbj',NULL,NULL,'2026-10-23 10:31:04'),(61,15,'ace','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,1,1,NULL,32,7,0,NULL,'mob_15_1792747865366_w3uz5q',NULL,NULL,'2026-10-23 10:31:06'),(62,15,'point','team_b',NULL,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,1,1,NULL,38,7,0,NULL,'mob_15_1792747870225_dy81zc',NULL,NULL,'2026-10-23 10:31:11'),(63,15,'substitution','team_a',NULL,7,7,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,46,7,0,NULL,'mob_15_1792747877110_kdobww',NULL,NULL,'2026-10-23 10:31:18'),(64,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,1,1,NULL,51,7,0,NULL,'mob_15_1792747881306_patzda',NULL,NULL,'2026-10-23 10:31:22'),(65,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,1,1,NULL,56,7,0,NULL,'mob_15_1792747885394_lcgkza',NULL,NULL,'2026-10-23 10:31:26'),(66,15,'point','team_b',NULL,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,2,1,NULL,61,7,0,NULL,'mob_15_1792747889104_vniakv',NULL,NULL,'2026-10-23 10:31:30'),(67,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,2,1,NULL,75,7,0,NULL,'mob_15_1792747902335_788rzu',NULL,NULL,'2026-10-23 10:31:43'),(68,15,'point','team_b',NULL,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,2,1,NULL,77,7,0,NULL,'mob_15_1792747903517_lm45m1',NULL,NULL,'2026-10-23 10:31:45'),(69,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,2,1,NULL,80,7,0,NULL,'mob_15_1792747906327_7hr4n2',NULL,NULL,'2026-10-23 10:31:47'),(70,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,2,1,NULL,82,7,0,NULL,'mob_15_1792747907932_weg99d',NULL,NULL,'2026-10-23 10:31:49'),(71,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,2,1,NULL,84,7,0,NULL,'mob_15_1792747909286_4qnxm9',NULL,NULL,'2026-10-23 10:31:50'),(72,15,'point','team_a',NULL,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,2,1,NULL,87,7,0,NULL,'mob_15_1792747911483_douj3b',NULL,NULL,'2026-10-23 10:31:52'),(73,15,'period_ended','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,2,1,NULL,600,7,0,NULL,NULL,NULL,NULL,'2026-10-23 10:32:05'),(74,15,'period_started','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,2,2,NULL,0,7,0,NULL,NULL,NULL,NULL,'2026-10-23 10:32:05'),(75,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,11,2,NULL,9,7,0,NULL,'mob_15_1792747932263_i3cekc',NULL,NULL,'2026-10-23 10:32:13'),(76,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,11,2,NULL,11,7,0,NULL,'mob_15_1792747934066_wfva52',NULL,NULL,'2026-10-23 10:32:15'),(77,15,'point','team_b',NULL,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,11,2,NULL,17,7,0,NULL,'mob_15_1792747939098_ub24vr',NULL,NULL,'2026-10-23 10:32:20'),(78,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,11,2,NULL,46,7,0,NULL,'mob_15_1792747967317_5p4jkq',NULL,NULL,'2026-10-23 10:32:48'),(79,15,'point','team_a',NULL,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,11,2,NULL,49,7,0,NULL,'mob_15_1792747969164_1ph3a9',NULL,NULL,'2026-10-23 10:32:50'),(80,15,'period_ended','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,3,2,NULL,600,7,0,NULL,NULL,NULL,NULL,'2026-10-23 10:32:56'),(81,15,'period_started','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,3,3,NULL,0,7,0,NULL,NULL,NULL,NULL,'2026-10-23 10:32:56'),(82,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,21,3,NULL,4,7,0,NULL,'mob_15_1792747978824_c7t10f',NULL,NULL,'2026-10-23 10:33:00'),(83,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,21,3,NULL,7,7,0,NULL,'mob_15_1792747981685_ii00xz',NULL,NULL,'2026-10-23 10:33:03'),(84,15,'point','team_b',NULL,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,21,3,NULL,9,7,0,NULL,'mob_15_1792747983171_7z8f87',NULL,NULL,'2026-10-23 10:33:04'),(85,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,21,3,NULL,12,7,0,NULL,'mob_15_1792747985971_dih4rt',NULL,NULL,'2026-10-23 10:33:07'),(86,15,'point','team_b',NULL,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,21,3,NULL,14,7,0,NULL,'mob_15_1792747987619_nsx5p9',NULL,NULL,'2026-10-23 10:33:09'),(87,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,21,3,NULL,17,7,0,NULL,'mob_15_1792747990035_h029a0',NULL,NULL,'2026-10-23 10:33:11'),(88,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,21,3,NULL,28,7,0,NULL,'mob_15_1792748000145_03e169',NULL,NULL,'2026-10-23 10:33:21'),(89,15,'point','team_b',NULL,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,21,3,NULL,30,7,0,NULL,'mob_15_1792748002062_5g54kd',NULL,NULL,'2026-10-23 10:33:23'),(90,15,'point','team_a',7,NULL,NULL,NULL,1,NULL,'made',NULL,NULL,21,3,NULL,34,7,0,NULL,'mob_15_1792748005436_uzw5ib',NULL,NULL,'2026-10-23 10:33:26'),(91,15,'period_ended','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,3,3,NULL,600,7,0,NULL,NULL,NULL,NULL,'2026-10-23 10:33:33'),(92,15,'period_started','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,3,4,NULL,0,7,0,NULL,NULL,NULL,NULL,'2026-10-23 10:33:33'),(93,15,'match_ended','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,3,4,NULL,6,7,0,NULL,NULL,NULL,NULL,'2026-10-23 10:33:38'),(94,17,'basket','team_a',7,NULL,NULL,NULL,2,'2pt','made',NULL,NULL,1,1,NULL,11,7,0,NULL,'mob_17_1793683418759_63y7wg',NULL,NULL,'2026-11-03 07:23:40'),(95,17,'basket','team_a',7,NULL,NULL,NULL,3,'3pt','made',NULL,NULL,1,1,NULL,15,7,0,NULL,'mob_17_1793683422151_sftcbr',NULL,NULL,'2026-11-03 07:23:44'),(96,17,'basket','team_b',NULL,NULL,NULL,NULL,2,'2pt','made',NULL,NULL,1,1,NULL,18,7,0,NULL,'mob_17_1793683425220_i5as6o',NULL,NULL,'2026-11-03 07:23:47'),(97,17,'basket','team_a',7,NULL,NULL,NULL,3,'3pt','made',NULL,NULL,1,1,NULL,34,7,0,NULL,'mob_17_1793683440528_aszk2p',NULL,NULL,'2026-11-03 07:24:02'),(98,17,'basket','team_b',NULL,NULL,NULL,NULL,2,'2pt','made',NULL,NULL,1,1,NULL,36,7,0,NULL,'mob_17_1793683442525_omtv4j',NULL,NULL,'2026-11-03 07:24:04'),(99,17,'basket','team_a',7,NULL,NULL,NULL,1,'free_throw','made',NULL,NULL,1,1,NULL,39,7,0,NULL,'mob_17_1793683445317_xgwo8q',NULL,NULL,'2026-11-03 07:24:07'),(100,17,'match_ended','team_a',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,1,NULL,55,7,0,NULL,NULL,NULL,NULL,'2026-11-03 07:24:23');
/*!40000 ALTER TABLE `match_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `match_players`
--

DROP TABLE IF EXISTS `match_players`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `match_players` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `match_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `team_side` enum('team_a','team_b') COLLATE utf8mb4_unicode_ci NOT NULL,
  `jersey_number` smallint unsigned DEFAULT NULL,
  `position` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rotation_position` tinyint unsigned DEFAULT NULL,
  `is_libero` tinyint(1) NOT NULL DEFAULT '0',
  `fouls_count` tinyint unsigned NOT NULL DEFAULT '0',
  `yellow_cards` tinyint unsigned NOT NULL DEFAULT '0',
  `red_cards` tinyint unsigned NOT NULL DEFAULT '0',
  `is_starter` tinyint(1) NOT NULL DEFAULT '1',
  `is_on_court` tinyint(1) NOT NULL DEFAULT '1',
  `seconds_played` int unsigned NOT NULL DEFAULT '0',
  `last_subbed_in_at` smallint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `match_players_match_id_user_id_unique` (`match_id`,`user_id`),
  KEY `match_players_match_id_team_side_index` (`match_id`,`team_side`),
  KEY `fk_mp_user` (`user_id`),
  CONSTRAINT `fk_mp_match` FOREIGN KEY (`match_id`) REFERENCES `matches` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_mp_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `match_players`
--

LOCK TABLES `match_players` WRITE;
/*!40000 ALTER TABLE `match_players` DISABLE KEYS */;
INSERT INTO `match_players` VALUES (1,2,1,'team_a',1,NULL,NULL,0,0,0,0,1,0,0,NULL,'2026-10-16 15:06:56','2026-10-16 15:09:13'),(2,1,1,'team_a',1,NULL,NULL,0,0,0,0,1,1,0,NULL,'2026-10-20 19:02:09','2026-10-20 19:02:09'),(3,1,2,'team_b',2,NULL,NULL,0,0,0,0,1,1,0,NULL,'2026-10-20 19:02:09','2026-10-20 19:02:09'),(4,1,4,'team_a',3,NULL,NULL,0,0,0,0,1,1,0,NULL,'2026-10-20 19:02:09','2026-10-20 19:02:09'),(6,1,8,'team_a',5,NULL,NULL,0,0,0,0,1,1,0,NULL,'2026-10-20 19:02:09','2026-10-20 19:02:09'),(7,7,7,'team_a',1,NULL,NULL,0,0,0,0,1,0,0,NULL,'2026-10-20 19:07:54','2026-10-20 19:08:33'),(8,13,7,'team_a',1,NULL,NULL,0,0,0,0,1,1,0,NULL,'2026-10-21 12:43:46','2026-10-21 12:43:46'),(9,6,7,'team_a',1,NULL,NULL,0,0,0,0,1,0,0,0,'2026-10-21 12:43:46','2026-10-21 12:44:56'),(10,14,7,'team_a',1,NULL,NULL,0,0,0,0,1,1,0,NULL,'2026-10-21 12:54:27','2026-10-21 12:54:27'),(11,15,7,'team_a',1,NULL,NULL,0,0,0,0,1,0,1806,0,'2026-10-23 10:30:39','2026-10-23 10:33:38'),(12,16,7,'team_a',1,NULL,NULL,0,0,0,0,1,1,0,NULL,'2026-10-25 13:06:53','2026-10-25 13:06:53'),(13,5,7,'team_a',1,NULL,NULL,0,0,0,0,1,1,0,NULL,'2026-10-25 13:08:23','2026-10-25 13:08:23'),(14,17,7,'team_a',1,NULL,NULL,0,0,0,0,1,0,55,NULL,'2026-11-03 07:23:31','2026-11-03 07:24:23');
/*!40000 ALTER TABLE `match_players` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `match_sets`
--

DROP TABLE IF EXISTS `match_sets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `match_sets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `match_id` bigint unsigned NOT NULL,
  `set_number` tinyint unsigned NOT NULL,
  `score_team_a` smallint unsigned NOT NULL DEFAULT '0',
  `score_team_b` smallint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `match_sets_match_id_set_number_unique` (`match_id`,`set_number`),
  CONSTRAINT `fk_msets_match` FOREIGN KEY (`match_id`) REFERENCES `matches` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `match_sets`
--

LOCK TABLES `match_sets` WRITE;
/*!40000 ALTER TABLE `match_sets` DISABLE KEYS */;
INSERT INTO `match_sets` VALUES (2,15,1,10,5,'2026-10-23 10:32:05','2026-10-23 10:32:05'),(3,15,2,4,1,'2026-10-23 10:32:56','2026-10-23 10:32:56'),(4,15,3,6,3,'2026-10-23 10:33:33','2026-10-23 10:33:33');
/*!40000 ALTER TABLE `match_sets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `matches`
--

DROP TABLE IF EXISTS `matches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `matches` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `session_id` bigint unsigned DEFAULT NULL,
  `status` enum('pending','in_progress','paused','finished') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `score_team_a` smallint unsigned NOT NULL DEFAULT '0',
  `score_team_b` smallint unsigned NOT NULL DEFAULT '0',
  `sets_won_a` tinyint unsigned NOT NULL DEFAULT '0',
  `sets_won_b` tinyint unsigned NOT NULL DEFAULT '0',
  `serving_side` enum('team_a','team_b') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `serving_player_id` bigint unsigned DEFAULT NULL,
  `shot_clock_seconds` tinyint unsigned DEFAULT NULL,
  `target_score` smallint unsigned DEFAULT NULL,
  `match_format` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rules_profile` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rules_state` json DEFAULT NULL,
  `team_a_fouls` tinyint unsigned NOT NULL DEFAULT '0',
  `team_b_fouls` tinyint unsigned NOT NULL DEFAULT '0',
  `team_a_timeouts` tinyint unsigned NOT NULL DEFAULT '0',
  `team_b_timeouts` tinyint unsigned NOT NULL DEFAULT '0',
  `team_a_color` varchar(7) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `team_b_color` varchar(7) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `team_a_logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `team_b_logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `current_period` tinyint unsigned NOT NULL DEFAULT '1',
  `total_periods` tinyint unsigned NOT NULL DEFAULT '2',
  `period_duration_seconds` int unsigned NOT NULL,
  `elapsed_seconds` int unsigned NOT NULL DEFAULT '0',
  `period_elapsed_seconds` int unsigned NOT NULL DEFAULT '0',
  `started_at` timestamp NULL DEFAULT NULL,
  `period_started_at` timestamp NULL DEFAULT NULL,
  `last_resumed_at` timestamp NULL DEFAULT NULL,
  `paused_at` timestamp NULL DEFAULT NULL,
  `finished_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `tournament_id` bigint unsigned DEFAULT NULL,
  `stage` enum('group','round_of_16','quarter','semi','final','third_place') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `round_number` smallint unsigned DEFAULT NULL,
  `team_a_id` bigint unsigned DEFAULT NULL,
  `team_b_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `matches_session_id_unique` (`session_id`),
  KEY `matches_tournament_id_foreign` (`tournament_id`),
  KEY `matches_team_a_id_foreign` (`team_a_id`),
  KEY `matches_team_b_id_foreign` (`team_b_id`),
  KEY `matches_serving_player_id_foreign` (`serving_player_id`),
  CONSTRAINT `fk_matches_session` FOREIGN KEY (`session_id`) REFERENCES `sport_sessions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `matches`
--

LOCK TABLES `matches` WRITE;
/*!40000 ALTER TABLE `matches` DISABLE KEYS */;
INSERT INTO `matches` VALUES (1,1,'finished',5,3,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,NULL,NULL,NULL,NULL,2,2,1500,3000,0,'2026-09-25 16:00:00',NULL,NULL,NULL,'2026-09-25 17:00:00','2026-09-26 08:14:11','2026-09-26 08:14:11',NULL,NULL,NULL,NULL,NULL),(2,2,'finished',11,6,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,0,0,NULL,NULL,NULL,NULL,1,2,1200,0,0,'2026-10-09 09:54:43',NULL,NULL,NULL,'2026-10-16 15:09:13','2026-10-09 09:54:43','2026-10-16 15:09:13',NULL,NULL,NULL,NULL,NULL),(3,10,'finished',1,1,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,NULL,NULL,NULL,NULL,1,2,1200,0,0,'2026-10-14 11:55:13',NULL,NULL,NULL,'2026-10-14 11:56:39','2026-10-14 11:55:13','2026-10-14 11:56:39',NULL,NULL,NULL,NULL,NULL),(4,11,'finished',1,1,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,NULL,NULL,NULL,NULL,1,2,1200,0,0,'2026-10-14 11:57:14',NULL,NULL,NULL,'2026-10-14 11:59:08','2026-10-14 11:57:14','2026-10-14 11:59:08',NULL,NULL,NULL,NULL,NULL),(5,12,'finished',1,1,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,NULL,NULL,NULL,NULL,1,2,1200,0,0,'2026-10-14 18:32:14',NULL,NULL,NULL,'2026-10-14 18:32:47','2026-10-14 18:32:14','2026-10-14 18:32:47',NULL,NULL,NULL,NULL,NULL),(6,13,'finished',19,4,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,NULL,NULL,NULL,NULL,1,2,1200,0,0,'2026-10-16 07:17:53',NULL,NULL,NULL,'2026-10-21 12:45:18','2026-10-16 07:17:53','2026-10-21 12:45:18',NULL,NULL,NULL,NULL,NULL),(7,14,'finished',2,2,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,NULL,NULL,NULL,NULL,1,2,1200,0,0,'2026-10-20 19:07:54',NULL,NULL,NULL,'2026-10-20 19:08:33','2026-10-20 19:07:54','2026-10-21 12:54:45',NULL,NULL,NULL,NULL,NULL),(9,NULL,'finished',4,2,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,NULL,NULL,NULL,NULL,2,2,1200,2400,0,'2026-10-19 11:35:04',NULL,NULL,NULL,'2026-10-19 12:35:04','2026-10-21 11:35:04','2026-10-21 11:35:04',2,'semi',1,4,5),(10,NULL,'finished',3,1,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,NULL,NULL,NULL,NULL,2,2,1200,2400,0,'2026-10-19 11:35:04',NULL,NULL,NULL,'2026-10-19 12:35:04','2026-10-21 11:35:04','2026-10-21 11:35:04',2,'semi',1,6,7),(11,NULL,'finished',3,2,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,NULL,NULL,NULL,NULL,2,2,1200,2400,0,'2026-10-20 11:35:04',NULL,NULL,NULL,'2026-10-20 12:35:04','2026-10-21 11:35:04','2026-10-21 11:35:04',2,'final',2,4,6),(12,16,'in_progress',0,0,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,NULL,NULL,NULL,NULL,1,4,600,0,0,'2026-10-21 12:40:38','2026-10-21 12:40:38','2026-10-21 12:40:38',NULL,NULL,'2026-10-21 12:40:38','2026-10-21 12:40:38',NULL,NULL,NULL,NULL,NULL),(13,18,'in_progress',0,0,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,NULL,NULL,NULL,NULL,1,2,1200,0,0,'2026-10-21 12:43:45',NULL,NULL,NULL,NULL,'2026-10-21 12:43:45','2026-10-21 12:43:45',NULL,NULL,NULL,NULL,NULL),(14,19,'in_progress',0,0,0,0,NULL,NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,NULL,NULL,NULL,NULL,1,2,1200,0,0,'2026-10-21 12:54:26',NULL,NULL,NULL,NULL,'2026-10-21 12:54:26','2026-10-21 12:54:26',NULL,NULL,NULL,NULL,NULL),(15,22,'finished',0,0,3,0,NULL,NULL,NULL,NULL,NULL,'fivb_sets',NULL,0,0,0,0,NULL,NULL,NULL,NULL,4,5,0,176,0,'2026-10-23 10:30:38','2026-10-23 10:33:33',NULL,NULL,'2026-10-23 10:33:38','2026-10-23 10:30:38','2026-10-23 10:33:38',NULL,NULL,NULL,NULL,NULL),(16,21,'in_progress',0,0,0,0,NULL,NULL,12,21,NULL,'fiba_3x3',NULL,0,0,0,0,NULL,NULL,NULL,NULL,1,1,600,0,0,'2026-10-25 13:06:52','2026-10-25 13:06:52','2026-10-25 13:06:52',NULL,NULL,'2026-10-25 13:06:52','2026-10-25 13:06:52',NULL,NULL,NULL,NULL,NULL),(17,23,'finished',9,4,0,0,NULL,NULL,24,NULL,NULL,'fiba_5x5',NULL,0,0,0,0,NULL,NULL,NULL,NULL,1,4,600,55,39,'2026-11-03 07:23:30','2026-11-03 07:23:30',NULL,NULL,'2026-11-03 07:24:23','2026-11-03 07:23:30','2026-11-03 07:24:23',NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `matches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `messages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `conversation_id` bigint unsigned NOT NULL,
  `sender_id` bigint unsigned NOT NULL,
  `body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_path` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `messages_sender_id_foreign` (`sender_id`),
  KEY `messages_conversation_id_created_at_index` (`conversation_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES (1,1,1,'Test message live discussion',NULL,'2026-10-16 11:35:24','2026-10-16 11:35:24'),(2,2,1,'Bonjour',NULL,'2026-10-16 15:11:04','2026-10-16 15:11:04'),(3,2,7,'Dia aona',NULL,'2026-10-16 15:13:45','2026-10-16 15:13:45'),(4,2,7,'Aona le match',NULL,'2026-10-20 18:58:32','2026-10-20 18:58:32'),(5,3,7,'Efa vita ve ty',NULL,'2026-10-20 19:05:34','2026-10-20 19:05:34'),(6,7,7,'Aona anh',NULL,'2026-10-21 12:52:53','2026-10-21 12:52:53'),(7,12,7,'Poins ve',NULL,'2026-10-25 13:06:10','2026-10-25 13:06:10');
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2026_01_01_000001_create_users_table',1),(2,'2026_01_01_000003_create_sports_table',1),(3,'2026_01_01_000005_create_sessions_table',1),(4,'2026_01_01_000007_create_matches_table',1),(5,'2026_01_01_000009_create_teams_table',1),(6,'2026_01_01_000011_rename_sessions_to_sport_sessions',1),(7,'2026_09_25_114904_create_cache_table',1),(8,'2026_09_25_121754_create_personal_access_tokens_table',1),(9,'2026_10_01_000001_create_notifications_table',2),(10,'2026_10_01_000002_create_tournaments_table',2),(11,'2026_10_02_000001_v2_tournaments_expansion',3),(12,'2026_10_02_000002_v2_sports_and_sets',3),(13,'2026_10_02_000003_v2_advanced_teams',3),(14,'2026_10_02_000004_v2_advanced_statistics',3),(15,'2026_10_02_000005_v2_chat_and_notifications',3),(16,'2026_10_02_000006_update_match_events_type_enum',4),(17,'2026_10_02_000007_create_devices_table',5),(18,'2026_10_02_000008_live_scoreboard_and_statistics',6),(19,'2026_10_02_000009_multisport_rules_and_official_engines',7),(20,'2026_10_16_000001_create_password_reset_tokens_table',8),(21,'2026_10_16_000002_enhance_roles_competitions_and_organizations',8),(22,'2026_10_20_192113_create_failed_jobs_table',9),(23,'2026_10_20_192113_create_jobs_table',9),(24,'2026_10_20_200001_add_geospatial_composite_indexes_to_sport_sessions',10),(25,'2026_10_21_120000_add_invite_code_to_teams',11),(26,'2026_10_21_130000_add_image_path_to_messages_table',11),(27,'2026_10_21_150000_create_venues_table',12),(28,'2026_10_23_000001_add_submitted_by_to_venues_table',13),(29,'2026_10_25_000001_add_direct_messages_to_conversations_table',14);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notification_preferences`
--

DROP TABLE IF EXISTS `notification_preferences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_preferences` (
  `user_id` bigint unsigned NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `push_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`,`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_preferences`
--

LOCK TABLES `notification_preferences` WRITE;
/*!40000 ALTER TABLE `notification_preferences` DISABLE KEYS */;
INSERT INTO `notification_preferences` VALUES (1,'match_finished',1,'2026-10-09 08:53:17','2026-10-09 08:53:17'),(1,'new_message',1,'2026-10-09 08:53:17','2026-10-09 08:53:17'),(1,'session_reminder',1,'2026-10-09 08:53:17','2026-10-09 08:53:17'),(1,'team_invitation',1,'2026-10-09 08:53:17','2026-10-09 08:53:17'),(1,'tournament_match_scheduled',1,'2026-10-09 08:53:17','2026-10-09 08:53:17');
/*!40000 ALTER TABLE `notification_preferences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` json DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_notifications_user` (`user_id`),
  CONSTRAINT `fk_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,3,'team_invitation','Invitation d\'équipe','Ez Abde vous a invité à rejoindre l\'équipe MMLV.','{\"team_id\": \"3\"}',0,'2026-10-09 08:58:36','2026-10-09 08:58:36'),(2,1,'session_participant_joined','Nouveau participant','antman1 a rejoint votre session sportive.','{\"session_id\": 6}',1,'2026-10-14 18:26:46','2026-10-16 15:05:25'),(3,1,'session_participant_left','Désistement','antman1 a quitté votre session.','{\"session_id\": 6}',1,'2026-10-14 18:27:04','2026-10-16 15:05:25'),(4,1,'session_participant_joined','Nouveau participant','antman1 a rejoint votre session sportive.','{\"session_id\": 6}',1,'2026-10-14 18:27:23','2026-10-16 15:05:25'),(5,1,'session_participant_joined','Nouveau participant','antman1 a rejoint votre session sportive.','{\"session_id\": 9}',1,'2026-10-16 07:16:51','2026-10-16 15:05:25'),(7,2,'new_message','Message de l\'équipe Antananarivo Falcons','Ez Abde: Bonjour','{\"team_id\": \"1\", \"conversation_id\": \"2\"}',0,'2026-10-16 15:11:04','2026-10-16 15:11:04'),(8,4,'new_message','Message de l\'équipe Antananarivo Falcons','Ez Abde: Bonjour','{\"team_id\": \"1\", \"conversation_id\": \"2\"}',0,'2026-10-16 15:11:04','2026-10-16 15:11:04'),(10,1,'new_message','Message de l\'équipe Antananarivo Falcons','antman1: Dia aona','{\"team_id\": \"1\", \"conversation_id\": \"2\"}',0,'2026-10-16 15:13:45','2026-10-16 15:13:45'),(11,2,'new_message','Message de l\'équipe Antananarivo Falcons','antman1: Dia aona','{\"team_id\": \"1\", \"conversation_id\": \"2\"}',0,'2026-10-16 15:13:45','2026-10-16 15:13:45'),(12,4,'new_message','Message de l\'équipe Antananarivo Falcons','antman1: Dia aona','{\"team_id\": \"1\", \"conversation_id\": \"2\"}',0,'2026-10-16 15:13:45','2026-10-16 15:13:45'),(14,1,'new_message','Message de l\'équipe Antananarivo Falcons','antman1: Aona le match','{\"team_id\": \"1\", \"conversation_id\": \"2\"}',0,'2026-10-20 18:58:32','2026-10-20 18:58:32'),(15,2,'new_message','Message de l\'équipe Antananarivo Falcons','antman1: Aona le match','{\"team_id\": \"1\", \"conversation_id\": \"2\"}',0,'2026-10-20 18:58:32','2026-10-20 18:58:32'),(16,4,'new_message','Message de l\'équipe Antananarivo Falcons','antman1: Aona le match','{\"team_id\": \"1\", \"conversation_id\": \"2\"}',0,'2026-10-20 18:58:32','2026-10-20 18:58:32'),(18,1,'session_participant_joined','Nouveau participant','antman1 a rejoint votre session sportive.','{\"session_id\": 4}',0,'2026-10-20 19:05:26','2026-10-20 19:05:26'),(19,1,'new_message','Nouveau message','antman1: Efa vita ve ty','{\"session_id\": 4, \"conversation_id\": \"3\"}',0,'2026-10-20 19:05:34','2026-10-20 19:05:34'),(20,1,'session_participant_joined','Nouveau participant','antman1 a rejoint votre session sportive.','{\"session_id\": 8}',0,'2026-10-21 12:49:34','2026-10-21 12:49:34'),(21,1,'session_participant_joined','Nouveau participant','antman1 a rejoint votre session sportive.','{\"session_id\": 7}',0,'2026-10-21 12:52:33','2026-10-21 12:52:33'),(22,1,'new_message','Nouveau message','antman1: Aona anh','{\"session_id\": 7, \"conversation_id\": \"7\"}',0,'2026-10-21 12:52:53','2026-10-21 12:52:53'),(23,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 1 - 0','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"1\", \"score_team_b\": \"0\"}',1,'2026-10-23 10:30:56','2026-10-23 10:37:05'),(24,7,'match_score_update','🏐 POINT ! Équipe B','Point pour Équipe B (Un joueur) ! Score : 1 - 1','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_b\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"1\", \"score_team_b\": \"1\"}',1,'2026-10-23 10:30:58','2026-10-23 10:37:05'),(25,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 2 - 1','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"2\", \"score_team_b\": \"1\"}',1,'2026-10-23 10:31:02','2026-10-23 10:37:05'),(26,7,'match_score_update','🏐 POINT ! Équipe B','Point pour Équipe B (Un joueur) ! Score : 2 - 2','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_b\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"2\", \"score_team_b\": \"2\"}',1,'2026-10-23 10:31:04','2026-10-23 10:37:05'),(27,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 3 - 2','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"ace\", \"session_id\": 22, \"score_team_a\": \"3\", \"score_team_b\": \"2\"}',1,'2026-10-23 10:31:06','2026-10-23 10:37:05'),(28,7,'match_score_update','🏐 POINT ! Équipe B','Point pour Équipe B (Un joueur) ! Score : 3 - 3','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_b\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"3\", \"score_team_b\": \"3\"}',1,'2026-10-23 10:31:11','2026-10-23 10:37:05'),(29,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 4 - 3','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"4\", \"score_team_b\": \"3\"}',1,'2026-10-23 10:31:22','2026-10-23 10:37:05'),(30,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 5 - 3','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"5\", \"score_team_b\": \"3\"}',1,'2026-10-23 10:31:26','2026-10-23 10:37:05'),(31,7,'match_score_update','🏐 POINT ! Équipe B','Point pour Équipe B (Un joueur) ! Score : 5 - 4','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_b\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"5\", \"score_team_b\": \"4\"}',1,'2026-10-23 10:31:30','2026-10-23 10:37:05'),(32,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 6 - 4','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"6\", \"score_team_b\": \"4\"}',1,'2026-10-23 10:31:43','2026-10-23 10:37:05'),(33,7,'match_score_update','🏐 POINT ! Équipe B','Point pour Équipe B (Un joueur) ! Score : 6 - 5','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_b\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"6\", \"score_team_b\": \"5\"}',1,'2026-10-23 10:31:45','2026-10-23 10:37:05'),(34,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 7 - 5','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"7\", \"score_team_b\": \"5\"}',1,'2026-10-23 10:31:47','2026-10-23 10:37:05'),(35,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 8 - 5','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"8\", \"score_team_b\": \"5\"}',1,'2026-10-23 10:31:49','2026-10-23 10:37:05'),(36,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 9 - 5','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"9\", \"score_team_b\": \"5\"}',1,'2026-10-23 10:31:50','2026-10-23 10:37:05'),(37,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (Un joueur) ! Score : 10 - 5','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"10\", \"score_team_b\": \"5\"}',1,'2026-10-23 10:31:53','2026-10-23 10:37:05'),(38,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 1 - 0','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"1\", \"score_team_b\": \"0\"}',1,'2026-10-23 10:32:13','2026-10-23 10:37:05'),(39,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 2 - 0','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"2\", \"score_team_b\": \"0\"}',1,'2026-10-23 10:32:15','2026-10-23 10:37:05'),(40,7,'match_score_update','🏐 POINT ! Équipe B','Point pour Équipe B (Un joueur) ! Score : 2 - 1','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_b\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"2\", \"score_team_b\": \"1\"}',1,'2026-10-23 10:32:20','2026-10-23 10:37:05'),(41,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 3 - 1','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"3\", \"score_team_b\": \"1\"}',1,'2026-10-23 10:32:48','2026-10-23 10:37:05'),(42,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (Un joueur) ! Score : 4 - 1','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"4\", \"score_team_b\": \"1\"}',1,'2026-10-23 10:32:50','2026-10-23 10:37:05'),(43,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 1 - 0','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"1\", \"score_team_b\": \"0\"}',1,'2026-10-23 10:33:00','2026-10-23 10:37:05'),(44,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 2 - 0','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"2\", \"score_team_b\": \"0\"}',1,'2026-10-23 10:33:03','2026-10-23 10:37:05'),(45,7,'match_score_update','🏐 POINT ! Équipe B','Point pour Équipe B (Un joueur) ! Score : 2 - 1','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_b\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"2\", \"score_team_b\": \"1\"}',1,'2026-10-23 10:33:04','2026-10-23 10:37:05'),(46,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 3 - 1','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"3\", \"score_team_b\": \"1\"}',1,'2026-10-23 10:33:07','2026-10-23 10:37:05'),(47,7,'match_score_update','🏐 POINT ! Équipe B','Point pour Équipe B (Un joueur) ! Score : 3 - 2','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_b\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"3\", \"score_team_b\": \"2\"}',1,'2026-10-23 10:33:09','2026-10-23 10:37:05'),(48,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 4 - 2','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"4\", \"score_team_b\": \"2\"}',1,'2026-10-23 10:33:11','2026-10-23 10:37:05'),(49,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 5 - 2','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"5\", \"score_team_b\": \"2\"}',1,'2026-10-23 10:33:21','2026-10-23 10:37:05'),(50,7,'match_score_update','🏐 POINT ! Équipe B','Point pour Équipe B (Un joueur) ! Score : 5 - 3','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_b\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"5\", \"score_team_b\": \"3\"}',1,'2026-10-23 10:33:23','2026-10-23 10:37:05'),(51,7,'match_score_update','🏐 POINT ! Équipe A','Point pour Équipe A (antman1) ! Score : 6 - 3','{\"type\": \"match_score_update\", \"match_id\": 15, \"team_side\": \"team_a\", \"event_type\": \"point\", \"session_id\": 22, \"score_team_a\": \"6\", \"score_team_b\": \"3\"}',1,'2026-10-23 10:33:26','2026-10-23 10:37:05'),(52,7,'match_finished','🏁 Fin de match ! Équipe A 0 - 0 Équipe B','Coup de sifflet final ! Retrouvez le résumé du match et les statistiques détaillées sur SportUp.','{\"type\": \"match_finished\", \"match_id\": 15, \"session_id\": 22, \"score_team_a\": \"0\", \"score_team_b\": \"0\"}',1,'2026-10-23 10:33:38','2026-10-23 10:37:05'),(53,1,'new_message','Nouveau message','antman1: Poins ve','{\"session_id\": 6, \"conversation_id\": \"12\"}',0,'2026-10-25 13:06:10','2026-10-25 13:06:10'),(54,7,'match_score_update','🏀 PANIER ! +2 pts Équipe A','antman1 marque pour Équipe A ! Score : 2 - 0','{\"type\": \"match_score_update\", \"match_id\": 17, \"team_side\": \"team_a\", \"event_type\": \"basket\", \"session_id\": 23, \"score_team_a\": \"2\", \"score_team_b\": \"0\"}',0,'2026-11-03 07:23:40','2026-11-03 07:23:40'),(55,7,'match_score_update','🏀 PANIER ! +3 pts Équipe A','antman1 marque pour Équipe A ! Score : 5 - 0','{\"type\": \"match_score_update\", \"match_id\": 17, \"team_side\": \"team_a\", \"event_type\": \"basket\", \"session_id\": 23, \"score_team_a\": \"5\", \"score_team_b\": \"0\"}',0,'2026-11-03 07:23:44','2026-11-03 07:23:44'),(56,7,'match_score_update','🏀 PANIER ! +2 pts Équipe B','Un joueur marque pour Équipe B ! Score : 5 - 2','{\"type\": \"match_score_update\", \"match_id\": 17, \"team_side\": \"team_b\", \"event_type\": \"basket\", \"session_id\": 23, \"score_team_a\": \"5\", \"score_team_b\": \"2\"}',0,'2026-11-03 07:23:47','2026-11-03 07:23:47'),(57,7,'match_score_update','🏀 PANIER ! +3 pts Équipe A','antman1 marque pour Équipe A ! Score : 8 - 2','{\"type\": \"match_score_update\", \"match_id\": 17, \"team_side\": \"team_a\", \"event_type\": \"basket\", \"session_id\": 23, \"score_team_a\": \"8\", \"score_team_b\": \"2\"}',0,'2026-11-03 07:24:02','2026-11-03 07:24:02'),(58,7,'match_score_update','🏀 PANIER ! +2 pts Équipe B','Un joueur marque pour Équipe B ! Score : 8 - 4','{\"type\": \"match_score_update\", \"match_id\": 17, \"team_side\": \"team_b\", \"event_type\": \"basket\", \"session_id\": 23, \"score_team_a\": \"8\", \"score_team_b\": \"4\"}',0,'2026-11-03 07:24:04','2026-11-03 07:24:04'),(59,7,'match_score_update','🏀 PANIER ! +1 pts Équipe A','antman1 marque pour Équipe A ! Score : 9 - 4','{\"type\": \"match_score_update\", \"match_id\": 17, \"team_side\": \"team_a\", \"event_type\": \"basket\", \"session_id\": 23, \"score_team_a\": \"9\", \"score_team_b\": \"4\"}',0,'2026-11-03 07:24:07','2026-11-03 07:24:07'),(60,7,'match_finished','🏁 Fin de match ! Équipe A 9 - 4 Équipe B','Coup de sifflet final ! Retrouvez le résumé du match et les statistiques détaillées sur SportUp.','{\"type\": \"match_finished\", \"match_id\": 17, \"session_id\": 23, \"score_team_a\": \"9\", \"score_team_b\": \"4\"}',0,'2026-11-03 07:24:23','2026-11-03 07:24:23');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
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
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
INSERT INTO `personal_access_tokens` VALUES (1,'App\\Models\\User',6,'auth_token','410d09edb60a8d8315d98169f45a6a6353263dbc9d332b445fa570b6d0f29ca4','[\"*\"]',NULL,NULL,'2026-09-26 08:15:35','2026-09-26 08:15:35'),(2,'App\\Models\\User',6,'auth_token','eea802f16cc6fa3fc9e9e1561056c00c2c15d30c76ce7be48aaebc1b647c6172','[\"*\"]',NULL,NULL,'2026-09-26 08:15:35','2026-09-26 08:15:35'),(3,'App\\Models\\User',1,'auth_token','2928b4dfa8a27c20b06607f3575d466e11309a42895188e9477e190ba8dc57ce','[\"*\"]','2026-09-27 09:09:54',NULL,'2026-09-27 09:00:11','2026-09-27 09:09:54'),(4,'App\\Models\\User',1,'auth_token','1944433157cf4bb26b7bc45f1ee1459bc3f6a143aafe14ada46ed5e518e5c7ea','[\"*\"]','2026-09-27 10:06:09',NULL,'2026-09-27 09:12:59','2026-09-27 10:06:09'),(5,'App\\Models\\User',1,'auth_token','fe7f913f22f7c43d31bacb5b62e6d797baabafd445586626fee363aedd8ac454','[\"*\"]','2026-09-27 10:07:35',NULL,'2026-09-27 10:07:05','2026-09-27 10:07:35'),(6,'App\\Models\\User',1,'auth_token','433e712e460aa8b3e8d7ae94f92424861f53e04ee2bd402185219b60092b0673','[\"*\"]','2026-09-30 07:53:16',NULL,'2026-09-30 07:51:24','2026-09-30 07:53:16'),(7,'App\\Models\\User',7,'auth_token','198869b4fa14ff73d4b9c4c113cdf47882e6e2449c2439c6673d3bdd5fdcf55a','[\"*\"]','2026-09-30 07:54:10',NULL,'2026-09-30 07:53:50','2026-09-30 07:54:10'),(8,'App\\Models\\User',7,'auth_token','46ecd28c98d22962c3b86e51bca60f88bffd5c738ba915657946d1141ee9d2a4','[\"*\"]','2026-09-30 08:37:41',NULL,'2026-09-30 07:54:26','2026-09-30 08:37:41'),(9,'App\\Models\\User',7,'auth_token','b86f5937a27795a1db3d24b8a953d35eebf59bccd0c47098e07fd3ff0b8e55fd','[\"*\"]','2026-09-30 09:29:31',NULL,'2026-09-30 08:38:01','2026-09-30 09:29:31'),(10,'App\\Models\\User',7,'auth_token','6345b3f600189e6e5f2ede0bb004d25cbf947ba0d84105513a7d43d548566c23','[\"*\"]','2026-09-30 09:33:43',NULL,'2026-09-30 09:33:42','2026-09-30 09:33:43'),(11,'App\\Models\\User',7,'auth_token','fdb8d8825c1f29e67e5619d8bf9327647f6c05582a22c343541c8c6855a542b2','[\"*\"]','2026-10-01 07:59:01',NULL,'2026-09-30 11:15:21','2026-10-01 07:59:01'),(12,'App\\Models\\User',1,'auth_token','1a8cfad842e1ba3269582a7f9367592b8222405c78a3f6d3d2ed8815cc2ce8bf','[\"*\"]',NULL,NULL,'2026-10-01 07:50:05','2026-10-01 07:50:05'),(13,'App\\Models\\User',7,'auth_token','3c07288b927eafc36027e4d678f87ecc1ca6c01c0a997c46054b0de725fa59c2','[\"*\"]','2026-10-01 09:01:10',NULL,'2026-10-01 07:59:13','2026-10-01 09:01:10'),(14,'App\\Models\\User',1,'auth_token','8c2a416c00a8284165179f9ea3bfbbddf0035f5ae54c9a928a61fffe281383d5','[\"*\"]','2026-10-01 10:21:07',NULL,'2026-10-01 09:02:00','2026-10-01 10:21:07'),(15,'App\\Models\\User',1,'auth_token','449a7dd8ab01eb458d162655f36e6f9a9f50a247787568c5c692b804f8c35a53','[\"*\"]','2026-10-01 10:06:06',NULL,'2026-10-01 10:06:05','2026-10-01 10:06:06'),(16,'App\\Models\\User',1,'auth_token','127b51153361ae0ec5adcfeca2bf841cb45e218ea14956c9ce0f4e0d28d652ad','[\"*\"]','2026-10-01 10:06:24',NULL,'2026-10-01 10:06:24','2026-10-01 10:06:24'),(17,'App\\Models\\User',1,'auth_token','075dd243adb4f7e8ec96cb49d90a7d7331d116bb2ae9418fa5f1615696136790','[\"*\"]','2026-10-01 10:06:56',NULL,'2026-10-01 10:06:56','2026-10-01 10:06:56'),(18,'App\\Models\\User',1,'auth_token','9a03b5bcbe60feb7eadf5885e5decbe6861fde1f35f984b7b34c649ef75eda1f','[\"*\"]','2026-10-01 10:08:10',NULL,'2026-10-01 10:08:10','2026-10-01 10:08:10'),(19,'App\\Models\\User',7,'auth_token','1ad6d514b7a55977fa450404b3d6d8780b5e1fc6ba9955cae1ffecb7e2f1b4c3','[\"*\"]','2026-10-02 07:35:42',NULL,'2026-10-02 06:41:45','2026-10-02 07:35:42'),(20,'App\\Models\\User',1,'auth_token','61324a6ecb3cbc3f926daa2d2a1b9b9d8c8d5f235541d150bf0a8df25a931472','[\"*\"]','2026-10-02 08:32:03',NULL,'2026-10-02 07:35:49','2026-10-02 08:32:03'),(21,'App\\Models\\User',1,'auth_token','6662c9a4e909c2b3119f2519866e708c9fd70e9398a39faae396998a68c2aab7','[\"*\"]','2026-10-02 09:03:29',NULL,'2026-10-02 08:32:10','2026-10-02 09:03:29'),(22,'App\\Models\\User',8,'auth_token','8bc1203472d9ff12fd62a87b537b3b645fea2660285d03ca2978668e5a226b48','[\"*\"]','2026-10-02 08:44:46',NULL,'2026-10-02 08:37:08','2026-10-02 08:44:46'),(23,'App\\Models\\User',1,'auth_token','e2c87364488a28474577362568b30d9ce1af0bc98b32123742b9430ea51d0fa2','[\"*\"]','2026-10-02 09:30:17',NULL,'2026-10-02 09:03:47','2026-10-02 09:30:17'),(24,'App\\Models\\User',1,'auth_token','c5381f1c4323bfdf812433440013d891acf50aefb5a3fea30b465fd536a38778','[\"*\"]','2026-10-02 10:01:05',NULL,'2026-10-02 09:30:46','2026-10-02 10:01:05'),(25,'App\\Models\\User',9,'auth_token','a705ce2a69bcd5a0cb2558e642d54372a9acc2015dec6a56d2bb1d0460348518','[\"*\"]','2026-10-02 09:36:17',NULL,'2026-10-02 09:33:43','2026-10-02 09:36:17'),(26,'App\\Models\\User',1,'auth_token','9c748765b291d1966cc5a843eddb679ed69e7826ff0ff300d7808ae6eebef73a','[\"*\"]','2026-10-02 10:01:46',NULL,'2026-10-02 10:01:28','2026-10-02 10:01:46'),(27,'App\\Models\\User',1,'auth_token','31ed2a41f81304a3b1862ee73eaf9898a92c3443ce4b084f5702424b709008d2','[\"*\"]','2026-10-02 10:02:22',NULL,'2026-10-02 10:02:21','2026-10-02 10:02:22'),(28,'App\\Models\\User',1,'auth_token','f7093d02278096ae89350b6d8a793982d11788583e03f6a21217e29b160ec574','[\"*\"]','2026-10-03 08:22:47',NULL,'2026-10-03 08:21:39','2026-10-03 08:22:47'),(29,'App\\Models\\User',1,'auth_token','65a4f573f0c33df985816a1fac42ecaeeb66d724a78a2239f1a56f82c301d976','[\"*\"]','2026-10-03 08:53:32',NULL,'2026-10-03 08:49:11','2026-10-03 08:53:32'),(30,'App\\Models\\User',1,'auth_token','2c358b6fbbaadb32d100183931bc099c316daa5619c36da427efdb344645ab25','[\"*\"]','2026-10-03 08:55:25',NULL,'2026-10-03 08:53:57','2026-10-03 08:55:25'),(31,'App\\Models\\User',1,'auth_token','8cd771ed1620f54eb119a8d8b31530e41c66ae65fb32885e0e85f086782337b8','[\"*\"]','2026-10-03 09:21:33',NULL,'2026-10-03 09:20:33','2026-10-03 09:21:33'),(32,'App\\Models\\User',1,'auth_token','616c70b0ab822b763719fa0c7ac736602d18a1f3f9e0cf7a31219f58fe385858','[\"*\"]','2026-10-03 09:40:06',NULL,'2026-10-03 09:21:49','2026-10-03 09:40:06'),(33,'App\\Models\\User',1,'auth_token','e79da4eb93bbed3d199686204bd2b4aaff7540b341c1f67a1052ae2a58a79502','[\"*\"]','2026-10-05 08:10:02',NULL,'2026-10-05 08:08:23','2026-10-05 08:10:02'),(34,'App\\Models\\User',7,'auth_token','19193c415b67f53e21276fcad085af363b94fbb0b5158bcb5cfdce251b0675a3','[\"*\"]','2026-10-05 11:35:21',NULL,'2026-10-05 08:10:37','2026-10-05 11:35:21'),(35,'App\\Models\\User',1,'auth_token','5dd543a1bcf7b335d94c008d6cbe22ae57361d45a6f89647b19766d73244f1ce','[\"*\"]','2026-10-08 08:07:52',NULL,'2026-10-05 11:36:25','2026-10-08 08:07:52'),(36,'App\\Models\\User',1,'auth_token','294de3267b8e18b604e97a9debd3060c5901e954701d0eb06249e5d38dc10596','[\"*\"]','2026-10-08 09:56:38',NULL,'2026-10-08 08:08:33','2026-10-08 09:56:38'),(37,'App\\Models\\User',7,'auth_token','5d8c66514ba9a8d8522d5fd9b47def017225adcbe474e4950806df4b633a4ffb','[\"*\"]','2026-10-09 08:51:22',NULL,'2026-10-09 08:44:25','2026-10-09 08:51:22'),(38,'App\\Models\\User',1,'auth_token','0f26317986c58c4fe64616c4a9c9105e43ac767569bec95950373dca44199ab1','[\"*\"]','2026-10-09 08:58:50',NULL,'2026-10-09 08:51:40','2026-10-09 08:58:50'),(39,'App\\Models\\User',1,'test','5ec03864da32ab186e41ecd2c42b82859a2b158c9371ae321d6e2e849782f1c6','[\"*\"]',NULL,NULL,'2026-10-09 09:52:38','2026-10-09 09:52:38'),(40,'App\\Models\\User',1,'test','dbc215e96e83cf9bce37741b7878f8d119db2e05711639b14793186029570c4e','[\"*\"]','2026-10-09 09:54:43',NULL,'2026-10-09 09:54:43','2026-10-09 09:54:43'),(41,'App\\Models\\User',7,'auth_token','121b57a573338adfd7e328d671e2fab8a4deeb2bc25e4ef80dd1d8ab6f8ba2fc','[\"*\"]','2026-10-14 11:50:30',NULL,'2026-10-14 10:55:18','2026-10-14 11:50:30'),(42,'App\\Models\\User',1,'auth_token','a9f6413877832d4865a20dc7970825dede8a5d5826944375b87ea2316a6f2fe7','[\"*\"]','2026-10-14 12:01:38',NULL,'2026-10-14 11:50:51','2026-10-14 12:01:38'),(43,'App\\Models\\User',7,'auth_token','4876a0826df1d59545a3ea7667a852c7f89a751f1f0f37fd3bd0b8717826a94f','[\"*\"]','2026-10-14 18:23:09',NULL,'2026-10-14 17:37:42','2026-10-14 18:23:09'),(44,'App\\Models\\User',7,'auth_token','c0794f1a0255e3c0d5020a3cc95ff02a7109bb4e676e9b0e26495b023b1561a8','[\"*\"]','2026-10-14 18:38:12',NULL,'2026-10-14 18:26:12','2026-10-14 18:38:12'),(45,'App\\Models\\User',1,'auth_token','3e20282ef15ec0ed2864b07e0eae5058e6372a9113f3b96262910193e5129dbd','[\"*\"]','2026-10-16 07:15:00',NULL,'2026-10-16 07:14:47','2026-10-16 07:15:00'),(46,'App\\Models\\User',7,'auth_token','afa1b709a9bc5b203e20664fdd4df9792e4ca8f36c7ce6624dcffaced4957580','[\"*\"]','2026-10-16 07:19:59',NULL,'2026-10-16 07:15:59','2026-10-16 07:19:59'),(47,'App\\Models\\User',1,'auth_token','20e7ce547aa1e878ea2ae6e61364d482e79a9413ac2f467c0bb93950dc044a78','[\"*\"]','2026-10-16 15:11:24',NULL,'2026-10-16 07:31:35','2026-10-16 15:11:24'),(48,'App\\Models\\User',7,'auth_token','e8b2ab594d9ba86aa5e3834d1c4626481066d7643d53876e2d7748830356b502','[\"*\"]','2026-10-20 19:04:21',NULL,'2026-10-16 15:12:58','2026-10-20 19:04:21'),(49,'App\\Models\\User',1,'auth_token','344f7db4c0477822cfdee25dcba515c24ff0ab131d1d43d44bf2c16df1bdb9d7','[\"*\"]',NULL,NULL,'2026-10-20 17:02:24','2026-10-20 17:02:24'),(50,'App\\Models\\User',1,'auth_token','e573799e6461959782c870511e161c7d2cf07a46a872b8f24056864a9fe32e2b','[\"*\"]',NULL,NULL,'2026-10-20 17:03:01','2026-10-20 17:03:01'),(51,'App\\Models\\User',1,'auth_token','366103a0671592193e5631cb24332718f834be6b30828745f74adabed8075f59','[\"*\"]',NULL,NULL,'2026-10-20 17:04:00','2026-10-20 17:04:00'),(52,'App\\Models\\User',1,'auth_token','29d6c94a61e1887f02ac9fd8af04b340e37207d6ce70d22090525a83cc1c0c2c','[\"*\"]','2026-10-20 17:06:04',NULL,'2026-10-20 17:06:00','2026-10-20 17:06:04'),(53,'App\\Models\\User',7,'auth_token','be892e6dcea05ca71534face8024779d1c56e511624649378f90cd8e6f8f3c23','[\"*\"]','2026-10-20 19:14:43',NULL,'2026-10-20 19:04:53','2026-10-20 19:14:43'),(54,'App\\Models\\User',7,'auth_token','4feb0ac3a2e5e686d25b8d28a5a0397b0dbf6e1ba24b668b671d3b586e400574','[\"*\"]','2026-10-21 12:55:07',NULL,'2026-10-20 20:04:21','2026-10-21 12:55:07'),(55,'App\\Models\\User',10,'auth_token','d23d2fc4fd64b882519a35dd0aa1402c7d861035b2750d5c481d8eb8f469f127','[\"*\"]','2026-10-23 08:38:34',NULL,'2026-10-21 12:57:21','2026-10-23 08:38:34'),(56,'App\\Models\\User',7,'auth_token','25722228356d1de4afa53d6c4cd713323254465fc34f555071eb844fcaea4251','[\"*\"]','2026-11-03 07:18:58',NULL,'2026-10-23 10:24:58','2026-11-03 07:18:58'),(57,'App\\Models\\User',7,'auth_token','8d698207f3982eedfcb5fd9b15e3a8978b43322b7fa3f3f2b438867d3c54c3cd','[\"*\"]','2026-11-03 07:26:16',NULL,'2026-11-03 07:19:26','2026-11-03 07:26:16');
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sport_session_participants`
--

DROP TABLE IF EXISTS `sport_session_participants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sport_session_participants` (
  `session_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `joined_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`session_id`,`user_id`),
  KEY `fk_ssp_user` (`user_id`),
  CONSTRAINT `fk_ssp_session` FOREIGN KEY (`session_id`) REFERENCES `sport_sessions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ssp_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sport_session_participants`
--

LOCK TABLES `sport_session_participants` WRITE;
/*!40000 ALTER TABLE `sport_session_participants` DISABLE KEYS */;
INSERT INTO `sport_session_participants` VALUES (1,1,'2026-09-27 09:09:07'),(1,2,'2026-09-26 07:14:11'),(1,4,'2026-09-26 07:14:11'),(1,8,'2026-10-02 08:44:25'),(2,1,'2026-09-26 07:14:11'),(3,3,'2026-09-26 07:14:11'),(4,1,'2026-09-27 09:01:59'),(4,7,'2026-10-20 19:05:26'),(5,1,'2026-10-02 07:37:07'),(5,7,'2026-10-02 07:34:36'),(6,1,'2026-10-02 09:13:26'),(6,7,'2026-10-14 18:27:23'),(7,1,'2026-10-03 08:50:07'),(7,7,'2026-10-21 12:52:33'),(8,1,'2026-10-08 08:12:17'),(8,7,'2026-10-21 12:49:34'),(9,1,'2026-10-09 08:52:35'),(9,7,'2026-10-16 07:16:51'),(10,1,'2026-10-14 11:55:07'),(11,1,'2026-10-14 11:57:11'),(12,7,'2026-10-14 18:32:12'),(13,7,'2026-10-16 07:17:47'),(14,7,'2026-10-20 19:07:49'),(15,7,'2026-10-20 19:12:08'),(18,7,'2026-10-21 12:42:17'),(19,7,'2026-10-21 12:54:04'),(21,7,'2026-10-23 10:27:48'),(22,7,'2026-10-23 10:29:42'),(23,7,'2026-11-03 07:23:01');
/*!40000 ALTER TABLE `sport_session_participants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sport_sessions`
--

DROP TABLE IF EXISTS `sport_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sport_sessions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `organizer_id` bigint unsigned NOT NULL,
  `referee_id` bigint unsigned DEFAULT NULL,
  `sport_id` bigint unsigned NOT NULL,
  `type` enum('find_players','find_opponent','free_match') COLLATE utf8mb4_unicode_ci NOT NULL,
  `competition_type` enum('friendly','corporate','tournament','championship','school_university','official','community') COLLATE utf8mb4_unicode_ci DEFAULT 'friendly',
  `participation_mode` enum('open','invitation','teams_assigned','approval_required') COLLATE utf8mb4_unicode_ci DEFAULT 'open',
  `spectator_access` enum('free','paid','private','online_only') COLLATE utf8mb4_unicode_ci DEFAULT 'free',
  `format` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_date` date NOT NULL,
  `registration_deadline` datetime DEFAULT NULL,
  `start_time` time NOT NULL,
  `latitude` decimal(10,7) NOT NULL,
  `longitude` decimal(10,7) NOT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location_details` text COLLATE utf8mb4_unicode_ci,
  `city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `region` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` char(2) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'MG',
  `level` enum('beginner','intermediate','advanced','all') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'all',
  `max_participants` smallint unsigned NOT NULL,
  `current_participants` smallint unsigned NOT NULL DEFAULT '1',
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` enum('open','full','cancelled','in_progress','finished') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `cancelled_reason` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `venue_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_status_session_date_index` (`status`,`session_date`),
  KEY `sessions_latitude_longitude_index` (`latitude`,`longitude`),
  KEY `idx_sessions_geo_composite` (`latitude`,`longitude`,`status`,`session_date`),
  KEY `idx_sessions_city_status_date` (`city`,`status`,`session_date`),
  KEY `sport_sessions_venue_id_foreign` (`venue_id`),
  KEY `fk_sessions_organizer` (`organizer_id`),
  KEY `fk_sessions_sport` (`sport_id`),
  CONSTRAINT `fk_sessions_organizer` FOREIGN KEY (`organizer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_sessions_sport` FOREIGN KEY (`sport_id`) REFERENCES `sports` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sport_sessions`
--

LOCK TABLES `sport_sessions` WRITE;
/*!40000 ALTER TABLE `sport_sessions` DISABLE KEYS */;
INSERT INTO `sport_sessions` VALUES (1,2,NULL,1,'free_match','friendly','open','free','5v5','2026-09-25',NULL,'18:00:00',-18.8792000,47.5079000,'Stade Municipal de Mahamasina',NULL,'Antananarivo','Analamanga','MG','intermediate',10,9,'Five à Mahamasina. Ambiance conviviale, niveau intermédiaire !','open',NULL,'2026-09-26 08:14:11','2026-10-02 09:34:21',NULL),(2,1,NULL,2,'find_players','friendly','open','free','3v3','2026-09-28',NULL,'10:30:00',-18.9100000,47.5250000,'Playground Ampefiloha',NULL,'Antananarivo','Analamanga','MG','advanced',6,5,'Run 3v3 Basket du dimanche matin. On cherche un 6e joueur !','finished',NULL,'2026-09-26 08:14:11','2026-10-16 15:09:13',NULL),(3,3,NULL,1,'find_opponent','friendly','open','free','11v11','2026-09-29',NULL,'15:30:00',-18.1492000,49.4023000,'Stade Municipal de Toamasina',NULL,'Toamasina','Atsinanana','MG','intermediate',22,18,'Recherche d\'équipe adversaire pour match 11v11 à Toamasina.','open',NULL,'2026-09-26 08:14:11','2026-09-26 08:14:11',NULL),(4,1,NULL,2,'free_match','friendly','open','free','5v5','2026-09-27',NULL,'15:00:00',-18.9610789,46.9051493,'Terrain Région Miarinarivo',NULL,'Miarinarivo','Itasy','MG','intermediate',15,2,'Tournoi mafoka be','open',NULL,'2026-09-27 09:01:59','2026-10-20 19:05:26',NULL),(5,7,NULL,6,'free_match','friendly','open','free','1v1','2026-10-02',NULL,'19:00:00',-18.9189000,47.5256000,'Stade Municipal de Mahamasina',NULL,'Antananarivo','Analamanga','MG','advanced',2,2,'Aaaaaaa','full',NULL,'2026-10-02 07:34:36','2026-10-02 07:37:07',NULL),(6,1,NULL,1,'free_match','friendly','open','free','5v5','2026-10-02',NULL,'14:00:00',-18.9189000,47.5256000,'Stade Municipal de Mahamasina',NULL,'Antananarivo','Analamanga','MG','intermediate',22,2,'Kotrana','open',NULL,'2026-10-02 09:13:26','2026-10-14 18:27:23',NULL),(7,1,NULL,3,'free_match','friendly','open','free','5v5','2026-10-03',NULL,'19:00:00',-18.9189000,47.5256000,'Stade Municipal de Mahamasina',NULL,'Antananarivo','Analamanga','MG','advanced',10,2,'N1A','open',NULL,'2026-10-03 08:50:07','2026-10-21 12:52:33',NULL),(8,1,NULL,3,'free_match','friendly','open','free','5v5','2026-10-08',NULL,'16:00:00',-18.9189000,47.5256000,'Stade Municipal de Mahamasina',NULL,'Antananarivo','Analamanga','MG','advanced',15,2,'Entraînement','open',NULL,'2026-10-08 08:12:17','2026-10-21 12:49:34',NULL),(9,1,NULL,1,'free_match','friendly','open','free','5v5','2026-10-09',NULL,'19:00:00',-18.9189000,47.5256000,'Stade Municipal de Mahamasina',NULL,'Antananarivo','Analamanga','MG','intermediate',10,2,NULL,'open',NULL,'2026-10-09 08:52:35','2026-10-16 07:16:51',NULL),(10,1,NULL,1,'free_match','friendly','open','free','5v5','2026-10-14',NULL,'19:00:00',-18.9189000,47.5256000,'Stade Municipal de Mahamasina',NULL,'Antananarivo','Analamanga','MG','intermediate',10,1,'Bbbbbbb','finished',NULL,'2026-10-14 11:55:07','2026-10-14 11:56:39',NULL),(11,1,NULL,1,'free_match','friendly','open','free','5v5','2026-10-14',NULL,'19:00:00',-18.9189000,47.5256000,'Stade Municipal de Mahamasina',NULL,'Antananarivo','Analamanga','MG','intermediate',10,1,NULL,'finished',NULL,'2026-10-14 11:57:11','2026-10-14 11:59:08',NULL),(12,7,NULL,3,'free_match','friendly','open','free','5v5','2026-10-14',NULL,'19:00:00',-18.9189000,47.5256000,'Stade Municipal de Mahamasina',NULL,'Antananarivo','Analamanga','MG','intermediate',10,1,'Amicale','finished',NULL,'2026-10-14 18:32:12','2026-10-14 18:32:47',NULL),(13,7,NULL,6,'free_match','friendly','open','free','1v1','2026-10-16',NULL,'19:00:00',-18.9189000,47.5256000,'Stade Municipal de Mahamasina',NULL,'Antananarivo','Analamanga','MG','intermediate',2,1,NULL,'finished',NULL,'2026-10-16 07:17:47','2026-10-16 07:18:22',NULL),(14,7,NULL,3,'free_match','championship','open','paid','5v5','2026-10-21',NULL,'14:00:00',-18.9189000,47.5256000,'Rue Rakotoarijaona, Mahamasina, Antananarivo 101','Près de Gerbord','Antananarivo','Analamanga','MG','all',10,1,'N1A autorisé','finished',NULL,'2026-10-20 19:07:49','2026-10-20 19:08:33',NULL),(15,7,NULL,3,'free_match','school_university','open','free','5v5','2026-10-21',NULL,'14:00:00',-21.4506025,47.0826491,'Gymnase d\'Ambatomena, Làlana Pasitera Eugène Groult, Ambalapaiso, Tanana Ambony, Fianarantsoa, Haute Matsiatra, Province de Fianarantsoa, 301, Madagascar','Près de Saint François Xavier Fianarantsoa','Fianarantsoa','Analamanga','MG','intermediate',10,1,'Tournoi mafy be','open',NULL,'2026-10-20 19:12:08','2026-10-20 19:12:08',NULL),(16,1,NULL,5,'find_players','friendly','open','free','pickup','2026-10-21',NULL,'14:00:30',-18.9100000,47.5300000,NULL,NULL,'Antananarivo','Analamanga','MG','all',12,1,NULL,'in_progress',NULL,'2026-10-21 11:00:30','2026-10-21 11:00:30',NULL),(18,7,NULL,3,'free_match','friendly','open','free','5v5','2026-10-21',NULL,'15:00:00',-18.9610789,46.9051493,'Terrain de basket du région, N 1, Lycée, Ampaisokely, Miarinarivo, Miarinarivo I, Miarinarivo, Itasy, Province d’Antananarivo, Madagascar','Près de la police Nationale','Miarinarivo I','Analamanga','MG','advanced',10,1,'Tournoi','in_progress',NULL,'2026-10-21 12:42:17','2026-10-21 12:43:45',NULL),(19,7,NULL,1,'free_match','school_university','open','paid','5v5','2026-10-21',NULL,'16:00:00',-23.3405626,43.6729302,'Kianja Maitre Kira, Impasse Christian Calmels, Betania, Toliara, Toliara I, Atsimo-Andrefana, Province de Tuléar, 569, Madagascar',NULL,'Toliara','Analamanga','MG','all',10,1,NULL,'in_progress',NULL,'2026-10-21 12:54:04','2026-10-21 12:54:26',NULL),(21,7,NULL,4,'free_match','tournament','open','free','3v3','2026-10-24',NULL,'08:00:00',-18.9221000,47.5244000,'Mahamasina Sud, Antananarivo',NULL,'Antananarivo','Analamanga','MG','intermediate',16,1,'Tournoi simple','in_progress',NULL,'2026-10-23 10:27:48','2026-10-25 13:06:52',NULL),(22,7,NULL,5,'free_match','championship','open','free','6v6','2026-10-24',NULL,'14:00:00',-21.4506000,47.0826000,'Terrain municipal, Fianarantsoa',NULL,'Fianarantsoa','Haute Matsiatra','MG','intermediate',12,1,'Championnat National','finished',NULL,'2026-10-23 10:29:42','2026-10-23 10:33:38',NULL),(23,7,NULL,3,'free_match','friendly','open','free','5v5','2026-11-03',NULL,'14:00:00',-18.9610789,46.9051493,'Terrain de basket du région, N 1, Lycée, Ampaisokely, Miarinarivo, Miarinarivo I, Miarinarivo, Itasy, Province d’Antananarivo, Madagascar',NULL,'Miarinarivo I','Analamanga','MG','intermediate',10,1,NULL,'finished',NULL,'2026-11-03 07:23:01','2026-11-03 07:24:23',NULL);
/*!40000 ALTER TABLE `sport_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sports`
--

DROP TABLE IF EXISTS `sports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sports` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color_hex` char(7) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sports_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sports`
--

LOCK TABLES `sports` WRITE;
/*!40000 ALTER TABLE `sports` DISABLE KEYS */;
INSERT INTO `sports` VALUES (1,'Football 11','football-11','football','#1FAA59',1,'2026-09-26 08:14:09','2026-10-01 08:07:33'),(2,'Football 5','football-5','football','#10B981',1,'2026-09-26 08:14:09','2026-10-01 08:07:33'),(3,'Basket 5×5','basketball-5x5','basketball','#FF7A29',1,'2026-09-26 08:14:09','2026-10-01 08:07:33'),(4,'Basket 3×3','basketball-3x3','basketball','#F59E0B',1,'2026-09-26 08:14:09','2026-10-01 08:07:33'),(5,'Volleyball','volleyball','volleyball','#3B82F6',1,'2026-10-01 08:07:33','2026-10-01 08:07:33'),(6,'Tennis de table','tennis-de-table','table-tennis','#A855F7',1,'2026-10-01 08:07:33','2026-10-01 08:07:33'),(7,'Tennis de table','table-tennis','table-tennis','#FF9800',1,'2026-10-08 06:56:48','2026-10-08 06:56:48');
/*!40000 ALTER TABLE `sports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `team_invitations`
--

DROP TABLE IF EXISTS `team_invitations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `team_invitations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `team_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `invited_by` bigint unsigned NOT NULL,
  `status` enum('pending','accepted','declined','expired') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `team_invitations_team_id_foreign` (`team_id`),
  KEY `team_invitations_user_id_foreign` (`user_id`),
  KEY `team_invitations_invited_by_foreign` (`invited_by`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `team_invitations`
--

LOCK TABLES `team_invitations` WRITE;
/*!40000 ALTER TABLE `team_invitations` DISABLE KEYS */;
INSERT INTO `team_invitations` VALUES (1,3,3,1,'pending','2026-10-09 08:58:36','2026-10-09 08:58:36'),(2,1,7,1,'declined','2026-10-16 15:10:52','2026-10-20 20:04:45');
/*!40000 ALTER TABLE `team_invitations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `team_members`
--

DROP TABLE IF EXISTS `team_members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `team_members` (
  `team_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `role` enum('captain','member') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'member',
  `joined_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`team_id`,`user_id`),
  KEY `fk_tm_user` (`user_id`),
  CONSTRAINT `fk_tm_team` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_tm_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `team_members`
--

LOCK TABLES `team_members` WRITE;
/*!40000 ALTER TABLE `team_members` DISABLE KEYS */;
INSERT INTO `team_members` VALUES (1,1,'captain','2026-09-26 07:14:11'),(1,2,'member','2026-09-26 07:14:11'),(1,4,'member','2026-09-26 07:14:11'),(1,7,'member','2026-10-16 14:13:20'),(2,1,'member','2026-09-26 07:14:11'),(2,2,'captain','2026-09-26 07:14:11'),(2,3,'member','2026-09-26 07:14:11'),(3,1,'captain','2026-10-08 07:11:08');
/*!40000 ALTER TABLE `team_members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teams`
--

DROP TABLE IF EXISTS `teams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teams` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `invite_code` varchar(32) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sport_id` bigint unsigned NOT NULL,
  `organization_type` enum('enterprise','club','association','school_university','administration','independent_group') COLLATE utf8mb4_unicode_ci DEFAULT 'independent_group',
  `organization_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `captain_id` bigint unsigned NOT NULL,
  `logo_path` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `max_members` smallint unsigned NOT NULL DEFAULT '15',
  `level` enum('beginner','intermediate','advanced') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_looking_for_opponent` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `teams_invite_code_unique` (`invite_code`),
  KEY `teams_sport_id_index` (`sport_id`),
  KEY `teams_captain_id_index` (`captain_id`),
  CONSTRAINT `fk_teams_captain` FOREIGN KEY (`captain_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_teams_sport` FOREIGN KEY (`sport_id`) REFERENCES `sports` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teams`
--

LOCK TABLES `teams` WRITE;
/*!40000 ALTER TABLE `teams` DISABLE KEYS */;
INSERT INTO `teams` VALUES (1,'Antananarivo Falcons',NULL,1,'independent_group',NULL,1,NULL,11,NULL,NULL,0,'2026-09-26 08:14:11','2026-09-26 08:14:11'),(2,'Tana Ballers',NULL,2,'independent_group',NULL,2,NULL,12,NULL,NULL,0,'2026-09-26 08:14:11','2026-09-26 08:14:11'),(3,'MMLV',NULL,1,'independent_group',NULL,1,NULL,15,'intermediate','Toliara',1,'2026-10-08 08:11:08','2026-10-09 08:58:28'),(4,'FC Tanà','SP-TANA',1,'independent_group',NULL,1,NULL,12,'advanced','Antananarivo',0,'2026-10-21 11:35:04','2026-10-21 11:35:04'),(5,'Ajesaia Juniors','SP-AJES',1,'independent_group',NULL,1,NULL,12,'intermediate','Antananarivo',0,'2026-10-21 11:35:04','2026-10-21 11:35:04'),(6,'Barea Academy','SP-BARE',1,'independent_group',NULL,1,NULL,12,'advanced','Antananarivo',0,'2026-10-21 11:35:04','2026-10-21 11:35:04'),(7,'Red Dragons MG','SP-RDRA',1,'independent_group',NULL,1,NULL,12,'intermediate','Antananarivo',0,'2026-10-21 11:35:04','2026-10-21 11:35:04');
/*!40000 ALTER TABLE `teams` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tournament_standings`
--

DROP TABLE IF EXISTS `tournament_standings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tournament_standings` (
  `tournament_id` bigint unsigned NOT NULL,
  `team_id` bigint unsigned NOT NULL,
  `played` smallint unsigned NOT NULL DEFAULT '0',
  `wins` smallint unsigned NOT NULL DEFAULT '0',
  `draws` smallint unsigned NOT NULL DEFAULT '0',
  `losses` smallint unsigned NOT NULL DEFAULT '0',
  `points_for` int unsigned NOT NULL DEFAULT '0',
  `points_against` int unsigned NOT NULL DEFAULT '0',
  `points` smallint unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`tournament_id`,`team_id`),
  KEY `tournament_standings_team_id_foreign` (`team_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tournament_standings`
--

LOCK TABLES `tournament_standings` WRITE;
/*!40000 ALTER TABLE `tournament_standings` DISABLE KEYS */;
INSERT INTO `tournament_standings` VALUES (1,1,0,0,0,0,0,0,0,'2026-10-16 15:05:42','2026-10-16 15:05:42'),(2,4,3,3,0,0,8,2,9,'2026-10-21 11:35:04','2026-10-21 11:35:04'),(2,5,3,1,0,2,6,3,3,'2026-10-21 11:35:04','2026-10-21 11:35:04'),(2,6,3,2,0,1,4,4,6,'2026-10-21 11:35:04','2026-10-21 11:35:04'),(2,7,3,1,0,2,2,5,3,'2026-10-21 11:35:04','2026-10-21 11:35:04');
/*!40000 ALTER TABLE `tournament_standings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tournament_teams`
--

DROP TABLE IF EXISTS `tournament_teams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tournament_teams` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tournament_id` bigint unsigned NOT NULL,
  `team_id` bigint unsigned NOT NULL,
  `group_label` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seed` smallint unsigned DEFAULT NULL,
  `status` enum('pending','accepted','eliminated','winner') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'accepted',
  `registered_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tournament_teams_tournament_id_team_id_unique` (`tournament_id`,`team_id`),
  KEY `tournament_teams_team_id_foreign` (`team_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tournament_teams`
--

LOCK TABLES `tournament_teams` WRITE;
/*!40000 ALTER TABLE `tournament_teams` DISABLE KEYS */;
INSERT INTO `tournament_teams` VALUES (1,1,1,NULL,NULL,'accepted','2026-10-16 14:05:42'),(2,2,4,'A',1,'accepted','2026-10-21 10:35:04'),(3,2,5,'A',2,'accepted','2026-10-21 10:35:04'),(4,2,6,'B',3,'accepted','2026-10-21 10:35:04'),(5,2,7,'B',4,'accepted','2026-10-21 10:35:04');
/*!40000 ALTER TABLE `tournament_teams` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tournaments`
--

DROP TABLE IF EXISTS `tournaments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tournaments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sport_id` bigint unsigned NOT NULL,
  `format` enum('groups','knockout','groups_then_knockout') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'knockout',
  `organizer_id` bigint unsigned NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `location` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `max_teams` smallint unsigned NOT NULL DEFAULT '16',
  `prize_pool` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('open','in_progress','finished') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `starts_on` date DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tournaments_sport_id_index` (`sport_id`),
  KEY `tournaments_status_index` (`status`),
  KEY `fk_tournaments_organizer` (`organizer_id`),
  CONSTRAINT `fk_tournaments_organizer` FOREIGN KEY (`organizer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_tournaments_sport` FOREIGN KEY (`sport_id`) REFERENCES `sports` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tournaments`
--

LOCK TABLES `tournaments` WRITE;
/*!40000 ALTER TABLE `tournaments` DISABLE KEYS */;
INSERT INTO `tournaments` VALUES (1,'Coupe SportUp Antananarivo',1,'knockout',1,'2026-10-20','2026-10-20','Stade Municipal de Mahamasina','Antananarivo',16,'1 500 000 Ar','open',NULL,1,'Le tournoi officiel SportUp. 16 équipes, format élimination directe. Inscriptions ouvertes jusqu\'au 18 octobre.','2026-10-03 08:10:18','2026-10-03 08:10:18'),(2,'Five League — Automne 2026',1,'knockout',1,'2026-09-28',NULL,NULL,'Antananarivo',8,NULL,'in_progress',NULL,0,'Ligue de Football 5 — Saison Automne 2026.','2026-10-03 08:10:18','2026-10-03 08:10:18'),(3,'Urban Hoops 3x3 Challenge',4,'knockout',1,'2026-10-27',NULL,'Terrain Ampefiloha','Antananarivo',12,'800 000 Ar','open',NULL,0,'Tournoi 3x3 streetball en plein air. Format rapide, ambiance garantie.','2026-10-03 08:10:18','2026-10-03 08:10:18'),(4,'Manalazy',1,'knockout',7,'2026-10-09',NULL,NULL,NULL,16,'Coupe Ondry','open','2026-10-09',0,NULL,'2026-10-09 08:50:19','2026-10-09 08:50:19');
/*!40000 ALTER TABLE `tournaments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_favorite_sports`
--

DROP TABLE IF EXISTS `user_favorite_sports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_favorite_sports` (
  `user_id` bigint unsigned NOT NULL,
  `sport_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`user_id`,`sport_id`),
  KEY `user_favorite_sports_sport_id_foreign` (`sport_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_favorite_sports`
--

LOCK TABLES `user_favorite_sports` WRITE;
/*!40000 ALTER TABLE `user_favorite_sports` DISABLE KEYS */;
INSERT INTO `user_favorite_sports` VALUES (1,1),(2,1),(3,1),(4,1),(1,2),(2,2),(4,2),(5,2);
/*!40000 ALTER TABLE `user_favorite_sports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_sport_statistics`
--

DROP TABLE IF EXISTS `user_sport_statistics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_sport_statistics` (
  `user_id` bigint unsigned NOT NULL,
  `sport_id` bigint unsigned NOT NULL,
  `matches_played` int unsigned NOT NULL DEFAULT '0',
  `wins` int unsigned NOT NULL DEFAULT '0',
  `losses` int unsigned NOT NULL DEFAULT '0',
  `draws` int unsigned NOT NULL DEFAULT '0',
  `goals_scored` int unsigned NOT NULL DEFAULT '0',
  `points_scored` int unsigned NOT NULL DEFAULT '0',
  `mvp_count` int unsigned NOT NULL DEFAULT '0',
  `updated_at` timestamp NULL DEFAULT NULL,
  `assists` int unsigned NOT NULL DEFAULT '0',
  `rebounds` int unsigned NOT NULL DEFAULT '0',
  `blocks` int unsigned NOT NULL DEFAULT '0',
  `steals` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`user_id`,`sport_id`),
  KEY `fk_uss_sport` (`sport_id`),
  CONSTRAINT `fk_uss_sport` FOREIGN KEY (`sport_id`) REFERENCES `sports` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_uss_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_sport_statistics`
--

LOCK TABLES `user_sport_statistics` WRITE;
/*!40000 ALTER TABLE `user_sport_statistics` DISABLE KEYS */;
INSERT INTO `user_sport_statistics` VALUES (1,1,26,18,4,4,15,0,5,'2026-10-14 11:59:08',0,0,0,0),(1,2,9,6,3,0,0,53,2,'2026-10-16 15:09:13',1,0,1,1),(2,1,14,8,4,2,7,0,2,NULL,0,0,0,0),(2,2,19,13,5,1,0,85,4,NULL,0,0,0,0),(7,3,3,1,0,2,0,9,0,'2026-11-03 07:24:23',0,0,0,0),(7,5,1,1,0,0,0,18,0,'2026-10-23 10:33:38',0,0,0,0),(7,6,3,2,0,1,0,36,0,'2026-10-21 12:45:18',0,2,0,0);
/*!40000 ALTER TABLE `user_sport_statistics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_statistics_history`
--

DROP TABLE IF EXISTS `user_statistics_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_statistics_history` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `sport_id` bigint unsigned NOT NULL,
  `match_id` bigint unsigned NOT NULL,
  `stats_json` json NOT NULL,
  `played_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_statistics_history_match_id_foreign` (`match_id`),
  KEY `user_statistics_history_user_id_sport_id_played_at_index` (`user_id`,`sport_id`,`played_at`),
  KEY `fk_ush_sport` (`sport_id`),
  CONSTRAINT `fk_ush_sport` FOREIGN KEY (`sport_id`) REFERENCES `sports` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ush_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_statistics_history`
--

LOCK TABLES `user_statistics_history` WRITE;
/*!40000 ALTER TABLE `user_statistics_history` DISABLE KEYS */;
INSERT INTO `user_statistics_history` VALUES (1,1,1,3,'{\"goals\": 0, \"blocks\": 0, \"points\": 0, \"result\": \"draw\", \"steals\": 0, \"assists\": 0, \"rebounds\": 0}','2026-10-14 11:56:39','2026-10-14 11:56:39','2026-10-14 11:56:39'),(2,1,1,4,'{\"goals\": 0, \"blocks\": 0, \"points\": 0, \"result\": \"draw\", \"steals\": 0, \"assists\": 0, \"rebounds\": 0}','2026-10-14 11:59:08','2026-10-14 11:59:08','2026-10-14 11:59:08'),(3,7,3,5,'{\"goals\": 0, \"blocks\": 0, \"points\": 0, \"result\": \"draw\", \"steals\": 0, \"assists\": 0, \"rebounds\": 0}','2026-10-14 18:32:47','2026-10-14 18:32:47','2026-10-14 18:32:47'),(4,7,6,6,'{\"goals\": 0, \"blocks\": 0, \"points\": 0, \"result\": \"draw\", \"steals\": 0, \"assists\": 0, \"rebounds\": 0}','2026-10-16 07:18:22','2026-10-16 07:18:22','2026-10-16 07:18:22'),(5,1,2,2,'{\"goals\": 0, \"blocks\": 1, \"points\": 11, \"result\": \"win\", \"steals\": 1, \"assists\": 1, \"rebounds\": 0}','2026-10-16 15:09:13','2026-10-16 15:09:13','2026-10-16 15:09:13'),(6,7,3,7,'{\"goals\": 0, \"blocks\": 0, \"points\": 0, \"result\": \"draw\", \"steals\": 0, \"assists\": 0, \"rebounds\": 0}','2026-10-20 19:08:33','2026-10-20 19:08:33','2026-10-20 19:08:33'),(7,7,6,6,'{\"goals\": 0, \"blocks\": 0, \"points\": 18, \"result\": \"win\", \"steals\": 0, \"assists\": 0, \"rebounds\": 1}','2026-10-21 12:44:56','2026-10-21 12:44:56','2026-10-21 12:44:56'),(8,7,6,6,'{\"goals\": 0, \"blocks\": 0, \"points\": 18, \"result\": \"win\", \"steals\": 0, \"assists\": 0, \"rebounds\": 1}','2026-10-21 12:45:18','2026-10-21 12:45:18','2026-10-21 12:45:18'),(9,7,5,15,'{\"goals\": 0, \"blocks\": 0, \"points\": 18, \"result\": \"draw\", \"steals\": 0, \"assists\": 0, \"rebounds\": 0}','2026-10-23 10:33:38','2026-10-23 10:33:38','2026-10-23 10:33:38'),(10,7,3,17,'{\"goals\": 0, \"blocks\": 0, \"points\": 9, \"result\": \"win\", \"steals\": 0, \"assists\": 0, \"rebounds\": 0}','2026-11-03 07:24:23','2026-11-03 07:24:23','2026-11-03 07:24:23');
/*!40000 ALTER TABLE `user_statistics_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reminder_minutes_before` smallint unsigned NOT NULL DEFAULT '60',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo_path` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `level` enum('beginner','intermediate','advanced') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('player','team_manager','organizer','referee','spectator','admin') COLLATE utf8mb4_unicode_ci DEFAULT 'player',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_username_unique` (`username`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_city_index` (`city`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Ez Abde','karim@sportup.app',60,NULL,'$2y$12$bkA.ql8pmoAaHiWfWvcFduQeY1S5PDED/Tj2nsORXqNq0Nt49JDmq','avatars/user_1_1791449798.jpg','Antananarivo','advanced','player',NULL,'2026-09-26 08:14:11','2026-10-16 11:15:44',NULL),(2,'mehdi_k','mehdi@sportup.app',60,NULL,'$2y$12$3IpuUs0BtFXPLvhAltU.X.Mrw3kgB2D8nsAHEwfPrSWcBjJ/acHhW',NULL,'Antananarivo','intermediate','player',NULL,'2026-09-26 08:14:11','2026-09-26 08:14:11',NULL),(3,'mialy_r','mialy@sportup.app',60,NULL,'$2y$12$CCmnCDogQ6ftnPRrz2gGqOoEDwyEsEdJYnn2/r6LuNWffznbUFGpi',NULL,'Toamasina','intermediate','player',NULL,'2026-09-26 08:14:11','2026-09-26 08:14:11',NULL),(4,'tojo_a','tojo@sportup.app',60,NULL,'$2y$12$0xFnzMxbGWCc4MeedpMAOO8vIcbYwlQmJjYkWdCXieMEK0rfvb.aq',NULL,'Antsirabe','advanced','player',NULL,'2026-09-26 08:14:11','2026-09-26 08:14:11',NULL),(6,'johndoe_650','test_1790406934@sportup.app',60,NULL,'$2y$12$uh17632OOKHFFxeLUxLQr.wXfceNrk5aTG7SO.J2CyoyjgF6qa88C',NULL,'Antananarivo','intermediate','player',NULL,'2026-09-26 08:15:35','2026-09-26 08:15:35',NULL),(7,'antman1','didieranthonyrabialahy23@gmail.com',60,NULL,'$2y$12$Iy3ArxluCQ1ssWXMj9REU.r/wVIDMTTTSRSRcadKlg94.db2vbMZ.','avatars/user_7_1792160109.jpg','Antananarivo','intermediate','player',NULL,'2026-09-30 07:53:50','2026-10-20 20:04:15',NULL),(8,'john smith','joh@smith.com',60,NULL,'$2y$12$zA2V0TzVAApydr451vpJruByx.7uQLCLcCyKFVVmw1Uo.6tAUpLN6',NULL,'Antananarivo','intermediate','player',NULL,'2026-10-02 08:37:08','2026-10-02 08:37:08',NULL),(9,'Lux','prisquin.it@gmail.com',60,NULL,'$2y$12$WyMy.mHQr7SY8JCtykH7wu1dMEZxN7yjrZwii/0QUzDoY0tY759Oi',NULL,'Antananarivo','intermediate','player',NULL,'2026-10-02 09:33:43','2026-10-02 09:33:43',NULL),(10,'antefana','antefana26@gmail.com',60,NULL,'$2y$12$ap3Gce0KiY.I9/OWYXevFe9dy/FPVGwoB6Ahlftdqa7Gf5ID6dZpG','avatars/user_10_1792583853.jpg','Miarinarivo','intermediate','player',NULL,'2026-10-21 12:57:21','2026-10-21 12:57:33',NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venues`
--

DROP TABLE IF EXISTS `venues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `venues` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `district` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Antananarivo',
  `address` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `sports` json DEFAULT NULL,
  `surface_type` enum('gazon_naturel','gazon_synthetique','beton','parquet','sable','ciment') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'gazon_synthetique',
  `capacity` int DEFAULT NULL,
  `has_lighting` tinyint(1) NOT NULL DEFAULT '0',
  `has_changing_rooms` tinyint(1) NOT NULL DEFAULT '0',
  `has_parking` tinyint(1) NOT NULL DEFAULT '0',
  `has_tribunes` tinyint(1) NOT NULL DEFAULT '0',
  `has_canteen` tinyint(1) NOT NULL DEFAULT '0',
  `is_indoor` tinyint(1) NOT NULL DEFAULT '0',
  `price_per_hour` int DEFAULT NULL,
  `price_currency` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'MGA',
  `phone_primary` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_secondary` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `whatsapp_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `facebook_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `booking_notes` text COLLATE utf8mb4_unicode_ci,
  `opening_time` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '07:00',
  `closing_time` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '22:00',
  `open_days` json DEFAULT NULL,
  `cover_image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gallery` json DEFAULT NULL,
  `rating` decimal(3,2) NOT NULL DEFAULT '0.00',
  `review_count` int NOT NULL DEFAULT '0',
  `booking_count` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `is_verified` tinyint(1) NOT NULL DEFAULT '0',
  `submitted_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `venues_slug_unique` (`slug`),
  KEY `venues_submitted_by_foreign` (`submitted_by`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venues`
--

LOCK TABLES `venues` WRITE;
/*!40000 ALTER TABLE `venues` DISABLE KEYS */;
INSERT INTO `venues` VALUES (1,'Urban Futsal Analakely','urban-futsal-analakely','Antananarivo Renivohitra','Antananarivo','Rue Rainandriamampandry, Analakely, Antananarivo 101',-18.9102000,47.5362000,'[\"football\", \"football5\"]','gazon_synthetique',10,1,1,0,0,1,0,60000,'MGA','034 12 345 67',NULL,'034 12 345 67',NULL,NULL,'Réservation possible via WhatsApp ou appel. Confirmer 24h à l\'avance.','08:00','22:00','[\"lun\", \"mar\", \"mer\", \"jeu\", \"ven\", \"sam\", \"dim\"]',NULL,'[]',4.60,87,312,1,1,NULL,'2026-10-21 12:01:15','2026-10-21 12:01:15'),(2,'Stade Municipal Mahamasina','stade-municipal-mahamasina','Antananarivo Renivohitra','Antananarivo','Avenue de l\'Indépendance, Mahamasina, Antananarivo 101',-18.9230000,47.5350000,'[\"football\", \"basketball\", \"volleyball\", \"athletics\"]','gazon_naturel',22,1,1,1,1,1,0,150000,'MGA','020 22 123 45',NULL,'033 11 000 01',NULL,NULL,'Réservation officielle par courrier ou appel au gestionnaire.','07:00','21:00','[\"lun\", \"mar\", \"mer\", \"jeu\", \"ven\", \"sam\"]',NULL,'[]',4.30,124,540,1,1,NULL,'2026-10-21 12:01:15','2026-10-21 12:01:15'),(3,'Complexe Sportif Alarobia FC','complexe-sportif-alarobia-fc','Antananarivo Avaradrano','Antananarivo','Alarobia-Ambanidia, Antananarivo',-18.8970000,47.5480000,'[\"football\", \"football5\"]','gazon_synthetique',14,1,1,1,0,0,0,70000,'MGA','034 56 789 01',NULL,'034 56 789 01',NULL,NULL,'Réservation via WhatsApp uniquement.','07:00','22:00','[\"lun\", \"mar\", \"mer\", \"jeu\", \"ven\", \"sam\", \"dim\"]',NULL,'[]',4.40,62,198,1,1,NULL,'2026-10-21 12:01:15','2026-10-21 12:01:15'),(4,'Terrain Five Soccer Andravoahangy','terrain-five-soccer-andravoahangy','Antananarivo Renivohitra','Antananarivo','Andravoahangy, Antananarivo',-18.9001000,47.5468000,'[\"football5\"]','gazon_synthetique',10,1,0,0,0,0,0,50000,'MGA','032 44 555 66',NULL,'032 44 555 66',NULL,NULL,'Appel ou WhatsApp pour réservation.','09:00','21:00','[\"lun\", \"mar\", \"mer\", \"jeu\", \"ven\", \"sam\", \"dim\"]',NULL,'[]',4.10,38,145,1,0,NULL,'2026-10-21 12:01:15','2026-10-21 12:01:15'),(5,'Stade Barea Mahamasina (Pelouse Annexe)','stade-barea-mahamasina-pelouse-annexe','Antananarivo Renivohitra','Antananarivo','Enceinte Stade Barea, Mahamasina, Antananarivo 101',-18.9245000,47.5340000,'[\"football\"]','gazon_naturel',22,1,1,1,1,1,0,200000,'MGA','020 22 000 01',NULL,'034 00 000 02',NULL,NULL,'Contacter la Fédération Malgache de Football pour la réservation officielle.','07:00','18:00','[\"lun\", \"mer\", \"ven\", \"sam\"]',NULL,'[]',4.80,210,820,1,1,NULL,'2026-10-21 12:01:15','2026-11-03 07:21:07'),(6,'Palais des Sports Mahamasina','palais-des-sports-mahamasina','Antananarivo Renivohitra','Antananarivo','Palais des Sports, Mahamasina, Antananarivo 101',-18.9220000,47.5355000,'[\"basketball\", \"basketball3x3\", \"volleyball\", \"table_tennis\"]','parquet',10,1,1,1,1,0,1,80000,'MGA','020 22 111 22',NULL,'033 11 222 33',NULL,NULL,'Terrain intérieur climatisé. Réservation par appel téléphonique.','08:00','21:00','[\"lun\", \"mar\", \"mer\", \"jeu\", \"ven\", \"sam\"]',NULL,'[]',4.70,156,430,1,1,NULL,'2026-10-21 12:01:15','2026-10-25 13:05:17'),(7,'Terrain Basketball Ambohijatovo','terrain-basketball-ambohijatovo','Antananarivo Renivohitra','Antananarivo','Ambohijatovo, Antananarivo 101',-18.9124000,47.5360000,'[\"basketball\", \"basketball3x3\"]','beton',10,0,0,0,0,0,0,20000,'MGA','034 77 888 99',NULL,'034 77 888 99',NULL,NULL,'Terrain extérieur, accès libre en journée.','07:00','18:00','[\"lun\", \"mar\", \"mer\", \"jeu\", \"ven\", \"sam\", \"dim\"]',NULL,'[]',3.90,44,120,1,0,NULL,'2026-10-21 12:01:15','2026-10-21 12:51:05'),(8,'Salle Omnisports COSFA Ampasanimalo','salle-omnisports-cosfa-ampasanimalo','Antananarivo Renivohitra','Antananarivo','COSFA Ampasanimalo, Antananarivo 101',-18.9180000,47.5310000,'[\"volleyball\", \"basketball\", \"table_tennis\"]','parquet',12,1,1,0,1,0,1,60000,'MGA','032 55 000 11',NULL,'032 55 000 11',NULL,NULL,'Réservation minimum 48h à l\'avance par WhatsApp.','08:00','22:00','[\"lun\", \"mar\", \"mer\", \"jeu\", \"ven\", \"sam\"]',NULL,'[]',4.50,78,267,1,1,NULL,'2026-10-21 12:01:15','2026-10-21 12:51:34'),(9,'Club Tennis de Table Isoraka','club-tennis-de-table-isoraka','Antananarivo Renivohitra','Antananarivo','Isoraka, Antananarivo 101',-18.9150000,47.5328000,'[\"table_tennis\"]','parquet',8,1,0,0,0,0,1,15000,'MGA','033 88 999 00',NULL,'033 88 999 00',NULL,NULL,'Tables disponibles à la location, raquettes fournies.','14:00','20:00','[\"mar\", \"mer\", \"jeu\", \"ven\", \"sam\"]',NULL,'[]',4.20,29,89,1,0,NULL,'2026-10-21 12:01:15','2026-10-21 12:01:15'),(10,'Complexe Multi-Sports Atsimondrano','complexe-multi-sports-atsimondrano','Antananarivo Atsimondrano','Antananarivo','Ivandry Route des Hydrocarbures, Atsimondrano',-18.9350000,47.5170000,'[\"football\", \"football5\", \"basketball\", \"volleyball\"]','gazon_synthetique',20,1,1,1,0,1,0,75000,'MGA','034 33 444 55',NULL,'034 33 444 55',NULL,NULL,'Tarif de nuit (+18h) : +20 000 Ar/heure. Réservation via WhatsApp.','07:00','22:00','[\"lun\", \"mar\", \"mer\", \"jeu\", \"ven\", \"sam\", \"dim\"]',NULL,'[]',4.40,93,355,1,1,NULL,'2026-10-21 12:01:15','2026-10-21 12:01:15');
/*!40000 ALTER TABLE `venues` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-11  8:11:21
