-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: localhost    Database: ventas_crm
-- ------------------------------------------------------
-- Server version	8.4.3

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
-- Table structure for table `activities`
--

DROP TABLE IF EXISTS `activities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activities` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL DEFAULT '1',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('tarea','reunion','llamada','email','recordatorio') COLLATE utf8mb4_unicode_ci DEFAULT 'tarea',
  `description` text COLLATE utf8mb4_unicode_ci,
  `scheduled_at` datetime DEFAULT NULL,
  `due_at` datetime DEFAULT NULL,
  `status` enum('pendiente','completada','cancelada') COLLATE utf8mb4_unicode_ci DEFAULT 'pendiente',
  `contact_id` int DEFAULT NULL,
  `opportunity_id` int DEFAULT NULL,
  `assigned_to` int DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `tenant_id` (`tenant_id`),
  KEY `contact_id` (`contact_id`),
  KEY `opportunity_id` (`opportunity_id`),
  KEY `assigned_to` (`assigned_to`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `activities_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`),
  CONSTRAINT `activities_ibfk_2` FOREIGN KEY (`contact_id`) REFERENCES `contacts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `activities_ibfk_3` FOREIGN KEY (`opportunity_id`) REFERENCES `opportunities` (`id`) ON DELETE SET NULL,
  CONSTRAINT `activities_ibfk_4` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `activities_ibfk_5` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activities`
--

LOCK TABLES `activities` WRITE;
/*!40000 ALTER TABLE `activities` DISABLE KEYS */;
INSERT INTO `activities` VALUES (1,1,'Llamada de presentación','llamada',NULL,'2026-04-26 10:00:00',NULL,'pendiente',1,1,1,NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(2,1,'Reunión demostración','reunion',NULL,'2026-04-27 15:30:00',NULL,'pendiente',2,2,2,NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(3,1,'Enviar propuesta final','tarea',NULL,'2026-04-25 18:00:00',NULL,'pendiente',3,3,3,NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(4,1,'Seguimiento licencias','email',NULL,'2026-04-28 09:00:00',NULL,'pendiente',4,4,1,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(5,1,'Cierre de proyecto','reunion',NULL,'2026-04-10 11:00:00',NULL,'completada',5,5,2,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(6,1,'Analizar motivos pérdida','tarea',NULL,'2026-04-13 14:00:00',NULL,'completada',6,6,3,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(7,1,'Visita técnica','reunion',NULL,'2026-05-02 10:00:00',NULL,'pendiente',7,7,1,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(8,1,'Cotizar seguridad','tarea',NULL,'2026-04-29 16:00:00',NULL,'pendiente',8,8,2,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(9,1,'Onboarding de cliente','reunion',NULL,'2026-03-26 09:00:00',NULL,'completada',9,9,1,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(10,1,'Negociar descuentos','llamada',NULL,'2026-04-26 14:30:00',NULL,'pendiente',10,10,3,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(11,1,'Actividad 1','llamada',NULL,'2026-01-14 10:00:00',NULL,'pendiente',11,11,1,NULL,'2026-01-14 15:00:00','2026-04-25 07:07:37'),(12,1,'Actividad 2','reunion',NULL,'2026-02-14 10:00:00',NULL,'pendiente',12,12,1,NULL,'2026-02-14 15:00:00','2026-04-25 07:07:37'),(13,1,'Actividad 3','email',NULL,'2026-03-29 10:00:00',NULL,'pendiente',13,13,1,NULL,'2026-03-29 15:00:00','2026-04-25 07:07:37'),(14,1,'Actividad 4','tarea',NULL,'2026-04-28 10:00:00',NULL,'pendiente',14,14,1,NULL,'2026-04-28 15:00:00','2026-04-25 07:07:37'),(15,1,'Actividad 5','llamada',NULL,'2026-01-23 10:00:00',NULL,'pendiente',15,15,1,NULL,'2026-01-23 15:00:00','2026-04-25 07:07:37'),(16,1,'Actividad 6','reunion',NULL,'2026-02-12 10:00:00',NULL,'pendiente',16,16,1,NULL,'2026-02-12 15:00:00','2026-04-25 07:07:37'),(17,1,'Actividad 7','email',NULL,'2026-03-20 10:00:00',NULL,'pendiente',17,17,1,NULL,'2026-03-20 15:00:00','2026-04-25 07:07:37'),(18,1,'Actividad 8','tarea',NULL,'2026-04-09 10:00:00',NULL,'pendiente',18,18,1,NULL,'2026-04-09 15:00:00','2026-04-25 07:07:37'),(19,1,'Actividad 9','llamada',NULL,'2026-01-18 10:00:00',NULL,'pendiente',19,19,1,NULL,'2026-01-18 15:00:00','2026-04-25 07:07:37'),(20,1,'Actividad 10','reunion',NULL,'2026-02-12 10:00:00',NULL,'pendiente',20,20,1,NULL,'2026-02-12 15:00:00','2026-04-25 07:07:37');
/*!40000 ALTER TABLE `activities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int DEFAULT '1',
  `user_id` int DEFAULT NULL,
  `action` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `table_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `record_id` int DEFAULT NULL,
  `details` json DEFAULT NULL,
  `ip` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `audit_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
INSERT INTO `audit_logs` VALUES (1,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 06:39:40'),(2,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 06:40:47'),(3,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 06:44:30'),(4,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 06:47:16'),(5,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 06:58:02'),(6,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 07:00:53'),(7,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 07:02:42'),(8,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 07:06:25'),(9,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 07:07:57'),(10,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 11:29:12'),(11,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 11:42:24'),(12,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 11:46:10'),(13,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 11:52:40');
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `automations`
--

DROP TABLE IF EXISTS `automations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `automations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL DEFAULT '1',
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `trigger_type` enum('opportunity_created','opportunity_stage_changed','contact_created','activity_due','quote_approved') COLLATE utf8mb4_unicode_ci NOT NULL,
  `trigger_config` json DEFAULT NULL,
  `action_type` enum('create_activity','send_email','assign_user','change_stage') COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_config` json DEFAULT NULL,
  `active` tinyint(1) DEFAULT '1',
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `tenant_id` (`tenant_id`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `automations_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`),
  CONSTRAINT `automations_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `automations`
--

LOCK TABLES `automations` WRITE;
/*!40000 ALTER TABLE `automations` DISABLE KEYS */;
/*!40000 ALTER TABLE `automations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat_messages`
--

DROP TABLE IF EXISTS `chat_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL DEFAULT '1',
  `user_id` int NOT NULL,
  `room` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT 'general',
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `tenant_id` (`tenant_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `chat_messages_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`),
  CONSTRAINT `chat_messages_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_messages`
--

LOCK TABLES `chat_messages` WRITE;
/*!40000 ALTER TABLE `chat_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `chat_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comm_calls`
--

DROP TABLE IF EXISTS `comm_calls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comm_calls` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL DEFAULT '1',
  `contact_id` int DEFAULT NULL,
  `direction` enum('inbound','outbound') COLLATE utf8mb4_unicode_ci DEFAULT 'outbound',
  `duration` int DEFAULT NULL COMMENT 'minutos',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `called_at` datetime DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `tenant_id` (`tenant_id`),
  KEY `contact_id` (`contact_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `comm_calls_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`),
  CONSTRAINT `comm_calls_ibfk_2` FOREIGN KEY (`contact_id`) REFERENCES `contacts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `comm_calls_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comm_calls`
--

LOCK TABLES `comm_calls` WRITE;
/*!40000 ALTER TABLE `comm_calls` DISABLE KEYS */;
/*!40000 ALTER TABLE `comm_calls` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comm_emails`
--

DROP TABLE IF EXISTS `comm_emails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comm_emails` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL DEFAULT '1',
  `contact_id` int DEFAULT NULL,
  `subject` varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` text COLLATE utf8mb4_unicode_ci,
  `user_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `tenant_id` (`tenant_id`),
  KEY `contact_id` (`contact_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `comm_emails_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`),
  CONSTRAINT `comm_emails_ibfk_2` FOREIGN KEY (`contact_id`) REFERENCES `contacts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `comm_emails_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comm_emails`
--

LOCK TABLES `comm_emails` WRITE;
/*!40000 ALTER TABLE `comm_emails` DISABLE KEYS */;
/*!40000 ALTER TABLE `comm_emails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comm_templates`
--

DROP TABLE IF EXISTS `comm_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comm_templates` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL DEFAULT '1',
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body` text COLLATE utf8mb4_unicode_ci,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `tenant_id` (`tenant_id`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `comm_templates_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`),
  CONSTRAINT `comm_templates_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comm_templates`
--

LOCK TABLES `comm_templates` WRITE;
/*!40000 ALTER TABLE `comm_templates` DISABLE KEYS */;
INSERT INTO `comm_templates` VALUES (1,1,'Bienvenida cliente','Bienvenido a nuestros servicios','Estimado {{nombre}},\n\nGracias por confiar en nosotros. Estamos listos para apoyarte.\n\nSaludos,\nEl equipo de ventas',1,'2026-04-25 06:24:59'),(2,1,'Seguimiento propuesta','Seguimiento de nuestra propuesta','Estimado {{nombre}},\n\nQuer├¡a hacer seguimiento a la propuesta que enviamos para {{empresa}}.\n\n┬┐Tiene alguna consulta?\n\nQuedamos a su disposici├│n.',1,'2026-04-25 06:24:59'),(3,1,'Cotizaci├│n enviada','Cotizaci├│n {{numero}} adjunta','Estimado {{nombre}},\n\nAdjunto encontrar├í la cotizaci├│n solicitada. El documento es v├ílido por 30 d├¡as.\n\nPara aprobarla o realizar consultas, no dude en contactarnos.',1,'2026-04-25 06:24:59');
/*!40000 ALTER TABLE `comm_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contacts`
--

DROP TABLE IF EXISTS `contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contacts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL DEFAULT '1',
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `tags` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `assigned_to` int DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `tenant_id` (`tenant_id`),
  KEY `assigned_to` (`assigned_to`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `contacts_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`),
  CONSTRAINT `contacts_ibfk_2` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `contacts_ibfk_3` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contacts`
--

LOCK TABLES `contacts` WRITE;
/*!40000 ALTER TABLE `contacts` DISABLE KEYS */;
INSERT INTO `contacts` VALUES (1,1,'Juan Pérez','juan@alpha.com','555-0001','Empresa Alpha','CEO',NULL,NULL,NULL,NULL,NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(2,1,'María Silva','maria@tech.com','555-0002','Tech Solutions','CTO',NULL,NULL,NULL,NULL,NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(3,1,'Carlos Ruiz','carlos@global.com','555-0003','Global Import','Director',NULL,NULL,NULL,NULL,NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(4,1,'Ana Torres','ana@express.com','555-0004','Servicios Express','Gerente',NULL,NULL,NULL,NULL,NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(5,1,'Pedro Díaz','pedro@sur.com','555-0005','Inversiones Sur','CFO',NULL,NULL,NULL,NULL,NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(6,1,'Lucía Vega','lucia@base.com','555-0006','Constructora Base','Arquitecta',NULL,NULL,NULL,NULL,NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(7,1,'Diego López','diego@creativa.com','555-0007','Agencia Creativa','Diseñador',NULL,NULL,NULL,NULL,NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(8,1,'Sofía Castro','sofia@consultores.com','555-0008','Consultores X','Analista',NULL,NULL,NULL,NULL,NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(9,1,'Andrés Ríos','andres@logistica.com','555-0009','Logística Rápida','Operaciones',NULL,NULL,NULL,NULL,NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(10,1,'Elena Ortiz','elena@salud.com','555-0010','Farmacias Salud','Compras',NULL,NULL,NULL,NULL,NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(11,1,'Cliente Mensual 1','cliente0@empresa.com','999888770','Empresa 1',NULL,NULL,NULL,NULL,NULL,NULL,'2026-01-17 15:00:00','2026-04-25 07:07:37'),(12,1,'Cliente Mensual 2','cliente1@empresa.com','999888771','Empresa 2',NULL,NULL,NULL,NULL,NULL,NULL,'2026-02-17 15:00:00','2026-04-25 07:07:37'),(13,1,'Cliente Mensual 3','cliente2@empresa.com','999888772','Empresa 3',NULL,NULL,NULL,NULL,NULL,NULL,'2026-03-14 15:00:00','2026-04-25 07:07:37'),(14,1,'Cliente Mensual 4','cliente3@empresa.com','999888773','Empresa 4',NULL,NULL,NULL,NULL,NULL,NULL,'2026-04-19 15:00:00','2026-04-25 07:07:37'),(15,1,'Cliente Mensual 5','cliente4@empresa.com','999888774','Empresa 5',NULL,NULL,NULL,NULL,NULL,NULL,'2026-01-25 15:00:00','2026-04-25 07:07:37'),(16,1,'Cliente Mensual 6','cliente5@empresa.com','999888775','Empresa 6',NULL,NULL,NULL,NULL,NULL,NULL,'2026-02-17 15:00:00','2026-04-25 07:07:37'),(17,1,'Cliente Mensual 7','cliente6@empresa.com','999888776','Empresa 7',NULL,NULL,NULL,NULL,NULL,NULL,'2026-03-06 15:00:00','2026-04-25 07:07:37'),(18,1,'Cliente Mensual 8','cliente7@empresa.com','999888777','Empresa 8',NULL,NULL,NULL,NULL,NULL,NULL,'2026-04-02 15:00:00','2026-04-25 07:07:37'),(19,1,'Cliente Mensual 9','cliente8@empresa.com','999888778','Empresa 9',NULL,NULL,NULL,NULL,NULL,NULL,'2026-01-01 15:00:00','2026-04-25 07:07:37'),(20,1,'Cliente Mensual 10','cliente9@empresa.com','999888779','Empresa 10',NULL,NULL,NULL,NULL,NULL,NULL,'2026-02-28 15:00:00','2026-04-25 07:07:37');
/*!40000 ALTER TABLE `contacts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoice_items`
--

DROP TABLE IF EXISTS `invoice_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `invoice_id` int NOT NULL,
  `product_id` int DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` int DEFAULT '1',
  `unit_price` decimal(15,2) DEFAULT '0.00',
  `total` decimal(15,2) DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice_items`
--

LOCK TABLES `invoice_items` WRITE;
/*!40000 ALTER TABLE `invoice_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `invoice_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoices`
--

DROP TABLE IF EXISTS `invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoices` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL,
  `quote_id` int DEFAULT NULL,
  `contact_id` int NOT NULL,
  `number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtotal` decimal(15,2) DEFAULT '0.00',
  `tax` decimal(15,2) DEFAULT '0.00',
  `total` decimal(15,2) DEFAULT '0.00',
  `status` enum('borrador','emitida','pagada','cancelada') COLLATE utf8mb4_unicode_ci DEFAULT 'borrador',
  `issue_date` date DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoices`
--

LOCK TABLES `invoices` WRITE;
/*!40000 ALTER TABLE `invoices` DISABLE KEYS */;
INSERT INTO `invoices` VALUES (1,1,11,11,'FAC-200',1271.19,228.81,1500.00,'emitida','2026-01-12','2026-01-12',NULL,1,'2026-01-12 15:00:00','2026-04-25 07:07:37'),(2,1,12,12,'FAC-201',2542.37,457.63,3000.00,'emitida','2026-02-16','2026-02-16',NULL,1,'2026-02-16 15:00:00','2026-04-25 07:07:37'),(3,1,13,13,'FAC-202',3813.56,686.44,4500.00,'emitida','2026-03-29','2026-03-29',NULL,1,'2026-03-29 15:00:00','2026-04-25 07:07:37'),(4,1,14,14,'FAC-203',5084.75,915.25,6000.00,'emitida','2026-04-09','2026-04-09',NULL,1,'2026-04-09 15:00:00','2026-04-25 07:07:37'),(5,1,15,15,'FAC-204',6355.93,1144.07,7500.00,'emitida','2026-01-17','2026-01-17',NULL,1,'2026-01-17 15:00:00','2026-04-25 07:07:37'),(6,1,16,16,'FAC-205',7627.12,1372.88,9000.00,'emitida','2026-02-26','2026-02-26',NULL,1,'2026-02-26 15:00:00','2026-04-25 07:07:37'),(7,1,17,17,'FAC-206',8898.31,1601.69,10500.00,'emitida','2026-03-02','2026-03-02',NULL,1,'2026-03-02 15:00:00','2026-04-25 07:07:37'),(8,1,18,18,'FAC-207',10169.49,1830.51,12000.00,'emitida','2026-04-01','2026-04-01',NULL,1,'2026-04-01 15:00:00','2026-04-25 07:07:37'),(9,1,19,19,'FAC-208',11440.68,2059.32,13500.00,'emitida','2026-01-16','2026-01-16',NULL,1,'2026-01-16 15:00:00','2026-04-25 07:07:37'),(10,1,20,20,'FAC-209',12711.86,2288.14,15000.00,'emitida','2026-02-09','2026-02-09',NULL,1,'2026-02-09 15:00:00','2026-04-25 07:07:37');
/*!40000 ALTER TABLE `invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opportunities`
--

DROP TABLE IF EXISTS `opportunities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `opportunities` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL DEFAULT '1',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_id` int DEFAULT NULL,
  `stage_id` int DEFAULT NULL,
  `amount` decimal(15,2) DEFAULT '0.00',
  `probability` int DEFAULT '0',
  `close_date` date DEFAULT NULL,
  `assigned_to` int DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` enum('open','won','lost') COLLATE utf8mb4_unicode_ci DEFAULT 'open',
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `tenant_id` (`tenant_id`),
  KEY `contact_id` (`contact_id`),
  KEY `stage_id` (`stage_id`),
  KEY `assigned_to` (`assigned_to`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `opportunities_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`),
  CONSTRAINT `opportunities_ibfk_2` FOREIGN KEY (`contact_id`) REFERENCES `contacts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `opportunities_ibfk_3` FOREIGN KEY (`stage_id`) REFERENCES `pipeline_stages` (`id`) ON DELETE SET NULL,
  CONSTRAINT `opportunities_ibfk_4` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `opportunities_ibfk_5` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opportunities`
--

LOCK TABLES `opportunities` WRITE;
/*!40000 ALTER TABLE `opportunities` DISABLE KEYS */;
INSERT INTO `opportunities` VALUES (1,1,'Implementación ERP',1,1,15000.00,10,'2026-05-15',1,NULL,'open',NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(2,1,'Migración a Cloud',2,2,8500.00,30,'2026-05-20',2,NULL,'open',NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(3,1,'Auditoría Anual',3,3,4000.00,60,'2026-04-30',3,NULL,'open',NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(4,1,'Renovación Licencias',4,4,12000.00,90,'2026-04-28',1,NULL,'open',NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(5,1,'Desarrollo App Móvil',5,5,25000.00,100,'2026-04-10',2,NULL,'won',NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(6,1,'Consultoría Estratégica',6,6,6000.00,0,'2026-04-12',3,NULL,'lost',NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(7,1,'Mantenimiento Servidores',7,1,3500.00,15,'2026-06-01',1,NULL,'open',NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(8,1,'Paquete de Seguridad',8,2,9200.00,40,'2026-05-10',2,NULL,'open',NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(9,1,'Soporte Corporativo',9,5,18000.00,100,'2026-03-25',1,NULL,'won',NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(10,1,'Capacitación Equipo',10,4,7500.00,80,'2026-05-05',3,NULL,'open',NULL,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(11,1,'Proyecto 1',11,6,1500.00,0,NULL,1,NULL,'won',NULL,'2026-01-07 15:00:00','2026-04-25 07:07:37'),(12,1,'Proyecto 2',12,3,3000.00,0,NULL,1,NULL,'won',NULL,'2026-02-07 15:00:00','2026-04-25 07:07:37'),(13,1,'Proyecto 3',13,4,4500.00,0,NULL,1,NULL,'open',NULL,'2026-03-13 15:00:00','2026-04-25 07:07:37'),(14,1,'Proyecto 4',14,6,6000.00,0,NULL,1,NULL,'open',NULL,'2026-04-16 15:00:00','2026-04-25 07:07:37'),(15,1,'Proyecto 5',15,3,7500.00,0,NULL,1,NULL,'won',NULL,'2026-01-16 15:00:00','2026-04-25 07:07:37'),(16,1,'Proyecto 6',16,4,9000.00,0,NULL,1,NULL,'won',NULL,'2026-02-24 15:00:00','2026-04-25 07:07:37'),(17,1,'Proyecto 7',17,4,10500.00,0,NULL,1,NULL,'open',NULL,'2026-03-18 15:00:00','2026-04-25 07:07:37'),(18,1,'Proyecto 8',18,3,12000.00,0,NULL,1,NULL,'open',NULL,'2026-04-27 15:00:00','2026-04-25 07:07:37'),(19,1,'Proyecto 9',19,6,13500.00,0,NULL,1,NULL,'won',NULL,'2026-01-21 15:00:00','2026-04-25 07:07:37'),(20,1,'Proyecto 10',20,3,15000.00,0,NULL,1,NULL,'open',NULL,'2026-02-22 15:00:00','2026-04-25 07:07:37');
/*!40000 ALTER TABLE `opportunities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pipeline_stages`
--

DROP TABLE IF EXISTS `pipeline_stages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pipeline_stages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL DEFAULT '1',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT '#3B82F6',
  `order_index` int DEFAULT '0',
  `is_default` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `tenant_id` (`tenant_id`),
  CONSTRAINT `pipeline_stages_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pipeline_stages`
--

LOCK TABLES `pipeline_stages` WRITE;
/*!40000 ALTER TABLE `pipeline_stages` DISABLE KEYS */;
INSERT INTO `pipeline_stages` VALUES (1,1,'Prospecto','#6B7280',1,1),(2,1,'Calificado','#3B82F6',2,0),(3,1,'Propuesta','#F59E0B',3,0),(4,1,'Negociaci├│n','#8B5CF6',4,0),(5,1,'Cerrado Ganado','#10B981',5,0),(6,1,'Cerrado Perdido','#EF4444',6,0);
/*!40000 ALTER TABLE `pipeline_stages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `price_list_items`
--

DROP TABLE IF EXISTS `price_list_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `price_list_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `price_list_id` int NOT NULL,
  `product_id` int NOT NULL,
  `price` decimal(15,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `price_list_id` (`price_list_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `price_list_items_ibfk_1` FOREIGN KEY (`price_list_id`) REFERENCES `price_lists` (`id`) ON DELETE CASCADE,
  CONSTRAINT `price_list_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `price_list_items`
--

LOCK TABLES `price_list_items` WRITE;
/*!40000 ALTER TABLE `price_list_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `price_list_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `price_lists`
--

DROP TABLE IF EXISTS `price_lists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `price_lists` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL DEFAULT '1',
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_pct` decimal(5,2) DEFAULT '0.00',
  `active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `tenant_id` (`tenant_id`),
  CONSTRAINT `price_lists_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `price_lists`
--

LOCK TABLES `price_lists` WRITE;
/*!40000 ALTER TABLE `price_lists` DISABLE KEYS */;
INSERT INTO `price_lists` VALUES (1,1,'Lista General',0.00,1,'2026-04-25 06:25:00'),(2,1,'Distribuidores',15.00,1,'2026-04-25 06:25:00'),(3,1,'Clientes VIP',25.00,1,'2026-04-25 06:25:00');
/*!40000 ALTER TABLE `price_lists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL DEFAULT '1',
  `sku` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `category` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(15,2) DEFAULT '0.00',
  `cost` decimal(15,2) DEFAULT '0.00',
  `stock` int DEFAULT '0',
  `unit` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'unidad',
  `active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `tenant_id` (`tenant_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (6,1,'SKU-001','Licencia Software Pro','Licencia anual para software','Software',500.00,200.00,100,'unidad',1,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(7,1,'SKU-002','Consultoría Básica','Paquete de 10 horas','Servicios',1000.00,500.00,0,'unidad',1,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(8,1,'SKU-003','Servidor Cloud M','Servidor virtual mediano','Infraestructura',150.00,100.00,50,'unidad',1,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(9,1,'SKU-004','Servidor Cloud L','Servidor virtual grande','Infraestructura',300.00,200.00,50,'unidad',1,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(10,1,'SKU-005','Auditoría de Seguridad','Revisión completa de sistemas','Servicios',2500.00,1000.00,0,'unidad',1,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(11,1,'SKU-006','Soporte Premium 24/7','Soporte técnico mensual','Servicios',800.00,300.00,0,'unidad',1,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(12,1,'SKU-007','Desarrollo Web E-commerce','Desarrollo de tienda online','Desarrollo',4500.00,2000.00,0,'unidad',1,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(13,1,'SKU-008','Mantenimiento Mensual','Mantenimiento preventivo','Servicios',250.00,100.00,0,'unidad',1,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(14,1,'SKU-009','Migración de Datos','Migración a la nube','Servicios',1200.00,600.00,0,'unidad',1,'2026-04-25 06:43:57','2026-04-25 06:43:57'),(15,1,'SKU-010','Capacitación Personal','Curso de 40 horas','Educación',1800.00,800.00,0,'unidad',1,'2026-04-25 06:43:57','2026-04-25 06:43:57');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `push_subscriptions`
--

DROP TABLE IF EXISTS `push_subscriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `push_subscriptions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `endpoint` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `p256dh` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `auth` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `push_subscriptions`
--

LOCK TABLES `push_subscriptions` WRITE;
/*!40000 ALTER TABLE `push_subscriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `push_subscriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quote_items`
--

DROP TABLE IF EXISTS `quote_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quote_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `quote_id` int NOT NULL,
  `product_id` int DEFAULT NULL,
  `description` varchar(300) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` decimal(10,2) DEFAULT '1.00',
  `unit_price` decimal(15,2) DEFAULT '0.00',
  `discount_pct` decimal(5,2) DEFAULT '0.00',
  `subtotal` decimal(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  KEY `quote_id` (`quote_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `quote_items_ibfk_1` FOREIGN KEY (`quote_id`) REFERENCES `quotes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `quote_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quote_items`
--

LOCK TABLES `quote_items` WRITE;
/*!40000 ALTER TABLE `quote_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `quote_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quotes`
--

DROP TABLE IF EXISTS `quotes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quotes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL DEFAULT '1',
  `number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_id` int DEFAULT NULL,
  `opportunity_id` int DEFAULT NULL,
  `status` enum('borrador','enviada','aprobada','rechazada','convertida') COLLATE utf8mb4_unicode_ci DEFAULT 'borrador',
  `subtotal` decimal(15,2) DEFAULT '0.00',
  `discount` decimal(15,2) DEFAULT '0.00',
  `tax` decimal(15,2) DEFAULT '0.00',
  `total` decimal(15,2) DEFAULT '0.00',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `valid_until` date DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `approved_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `tenant_id` (`tenant_id`),
  KEY `contact_id` (`contact_id`),
  KEY `opportunity_id` (`opportunity_id`),
  KEY `created_by` (`created_by`),
  KEY `approved_by` (`approved_by`),
  CONSTRAINT `quotes_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`),
  CONSTRAINT `quotes_ibfk_2` FOREIGN KEY (`contact_id`) REFERENCES `contacts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `quotes_ibfk_3` FOREIGN KEY (`opportunity_id`) REFERENCES `opportunities` (`id`) ON DELETE SET NULL,
  CONSTRAINT `quotes_ibfk_4` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `quotes_ibfk_5` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quotes`
--

LOCK TABLES `quotes` WRITE;
/*!40000 ALTER TABLE `quotes` DISABLE KEYS */;
INSERT INTO `quotes` VALUES (1,1,'COT-2026-001',1,1,'borrador',9542.90,0.00,1526.86,11069.77,NULL,'2026-05-30',NULL,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(2,1,'COT-2026-002',2,2,'enviada',4256.47,0.00,681.04,4937.51,NULL,'2026-05-30',NULL,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(3,1,'COT-2026-003',3,3,'aprobada',6491.03,0.00,1038.57,7529.60,NULL,'2026-05-30',NULL,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(4,1,'COT-2026-004',4,4,'rechazada',1718.32,0.00,274.93,1993.25,NULL,'2026-05-30',NULL,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(5,1,'COT-2026-005',5,5,'convertida',7583.39,0.00,1213.34,8796.73,NULL,'2026-05-30',NULL,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(6,1,'COT-2026-006',6,6,'borrador',2793.18,0.00,446.91,3240.09,NULL,'2026-05-30',NULL,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(7,1,'COT-2026-007',7,7,'enviada',5359.47,0.00,857.52,6216.99,NULL,'2026-05-30',NULL,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(8,1,'COT-2026-008',8,8,'aprobada',2014.58,0.00,322.33,2336.91,NULL,'2026-05-30',NULL,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(9,1,'COT-2026-009',9,9,'rechazada',8062.42,0.00,1289.99,9352.40,NULL,'2026-05-30',NULL,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(10,1,'COT-2026-010',10,10,'convertida',5402.08,0.00,864.33,6266.41,NULL,'2026-05-30',NULL,NULL,'2026-04-25 06:43:58','2026-04-25 06:43:58'),(11,1,'COT-200',11,11,'aprobada',1271.19,0.00,228.81,1500.00,NULL,NULL,NULL,NULL,'2026-01-12 15:00:00','2026-04-25 07:07:37'),(12,1,'COT-201',12,12,'aprobada',2542.37,0.00,457.63,3000.00,NULL,NULL,NULL,NULL,'2026-02-16 15:00:00','2026-04-25 07:07:37'),(13,1,'COT-202',13,13,'aprobada',3813.56,0.00,686.44,4500.00,NULL,NULL,NULL,NULL,'2026-03-29 15:00:00','2026-04-25 07:07:37'),(14,1,'COT-203',14,14,'aprobada',5084.75,0.00,915.25,6000.00,NULL,NULL,NULL,NULL,'2026-04-09 15:00:00','2026-04-25 07:07:37'),(15,1,'COT-204',15,15,'aprobada',6355.93,0.00,1144.07,7500.00,NULL,NULL,NULL,NULL,'2026-01-17 15:00:00','2026-04-25 07:07:37'),(16,1,'COT-205',16,16,'aprobada',7627.12,0.00,1372.88,9000.00,NULL,NULL,NULL,NULL,'2026-02-26 15:00:00','2026-04-25 07:07:37'),(17,1,'COT-206',17,17,'aprobada',8898.31,0.00,1601.69,10500.00,NULL,NULL,NULL,NULL,'2026-03-02 15:00:00','2026-04-25 07:07:37'),(18,1,'COT-207',18,18,'aprobada',10169.49,0.00,1830.51,12000.00,NULL,NULL,NULL,NULL,'2026-04-01 15:00:00','2026-04-25 07:07:37'),(19,1,'COT-208',19,19,'aprobada',11440.68,0.00,2059.32,13500.00,NULL,NULL,NULL,NULL,'2026-01-16 15:00:00','2026-04-25 07:07:37'),(20,1,'COT-209',20,20,'aprobada',12711.86,0.00,2288.14,15000.00,NULL,NULL,NULL,NULL,'2026-02-09 15:00:00','2026-04-25 07:07:37');
/*!40000 ALTER TABLE `quotes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tenant_settings`
--

DROP TABLE IF EXISTS `tenant_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tenant_settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL,
  `company_name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_email` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_phone` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_address` text COLLATE utf8mb4_unicode_ci,
  `company_website` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_ruc` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_industry` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_country` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo_url` text COLLATE utf8mb4_unicode_ci,
  `currency` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT 'PEN',
  `currency_symbol` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT 'S/',
  `currency_position` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT 'before',
  `tax_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'IGV',
  `tax_rate` decimal(5,2) DEFAULT '18.00',
  `tax_enabled` tinyint(1) DEFAULT '1',
  `decimal_separator` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT '.',
  `thousands_separator` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT ',',
  `date_format` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT 'DD/MM/YYYY',
  `smtp_host` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smtp_port` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT '587',
  `smtp_secure` tinyint(1) DEFAULT '0',
  `smtp_user` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smtp_pass` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smtp_from` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quote_footer` text COLLATE utf8mb4_unicode_ci,
  `quote_notes` text COLLATE utf8mb4_unicode_ci,
  `quote_validity_days` int DEFAULT '30',
  `invoice_prefix` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'FAC-',
  `quote_prefix` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'COT-',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tenant_id` (`tenant_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tenant_settings`
--

LOCK TABLES `tenant_settings` WRITE;
/*!40000 ALTER TABLE `tenant_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `tenant_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tenants`
--

DROP TABLE IF EXISTS `tenants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tenants` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tenants`
--

LOCK TABLES `tenants` WRITE;
/*!40000 ALTER TABLE `tenants` DISABLE KEYS */;
INSERT INTO `tenants` VALUES (1,'Mi Empresa CRM','2026-04-25 06:24:50');
/*!40000 ALTER TABLE `tenants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL DEFAULT '1',
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','gerente','vendedor') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'vendedor',
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `tenant_id` (`tenant_id`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,1,'Administrador','admin@crm.com','$2a$10$g12569FdYFfgsrK2wap1MuKFMPH3OEZjZCsAQIWVavwuomKy7fSkC','admin',NULL,1,'2026-04-25 06:24:50'),(2,1,'Carlos Mendoza','carlos@crm.com','$2a$10$RUas8dn8yxmpeAVgpglm0.BrvkGe6AkSTPp8Zpj57BDn1y2C.EE4i','vendedor',NULL,1,'2026-04-25 06:43:57'),(3,1,'Laura Gómez','laura@crm.com','$2a$10$RUas8dn8yxmpeAVgpglm0.BrvkGe6AkSTPp8Zpj57BDn1y2C.EE4i','vendedor',NULL,1,'2026-04-25 06:43:57');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workflow_jobs`
--

DROP TABLE IF EXISTS `workflow_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workflow_jobs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL,
  `workflow_id` int NOT NULL,
  `record_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `record_id` int DEFAULT NULL,
  `current_node_id` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state_data` json DEFAULT NULL,
  `execute_after` datetime DEFAULT NULL,
  `status` enum('pending','sleeping','completed','failed') COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workflow_jobs`
--

LOCK TABLES `workflow_jobs` WRITE;
/*!40000 ALTER TABLE `workflow_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `workflow_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workflows`
--

DROP TABLE IF EXISTS `workflows`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workflows` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `trigger_type` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nodes_json` json DEFAULT NULL,
  `edges_json` json DEFAULT NULL,
  `active` tinyint(1) DEFAULT '1',
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workflows`
--

LOCK TABLES `workflows` WRITE;
/*!40000 ALTER TABLE `workflows` DISABLE KEYS */;
/*!40000 ALTER TABLE `workflows` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'ventas_crm'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-25  6:56:19
