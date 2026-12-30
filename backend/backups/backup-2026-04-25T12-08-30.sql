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
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('tarea','reunion','llamada','email','recordatorio') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'tarea',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `scheduled_at` datetime DEFAULT NULL,
  `due_at` datetime DEFAULT NULL,
  `status` enum('pendiente','completada','cancelada') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'pendiente',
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
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activities`
--

LOCK TABLES `activities` WRITE;
/*!40000 ALTER TABLE `activities` DISABLE KEYS */;
INSERT INTO `activities` VALUES (21,1,'Llamada de presentación','llamada',NULL,'2026-04-26 10:00:00',NULL,'pendiente',31,22,1,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(22,1,'Reunión demostración','reunion',NULL,'2026-04-27 15:30:00',NULL,'pendiente',32,23,2,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(23,1,'Enviar propuesta final','tarea',NULL,'2026-04-25 18:00:00',NULL,'pendiente',33,24,3,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(24,1,'Seguimiento licencias','email',NULL,'2026-04-28 09:00:00',NULL,'pendiente',34,25,1,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(25,1,'Cierre de proyecto','reunion',NULL,'2026-04-10 11:00:00',NULL,'completada',35,26,2,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(26,1,'Analizar motivos pérdida','tarea',NULL,'2026-04-13 14:00:00',NULL,'completada',36,27,3,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(27,1,'Visita técnica','reunion',NULL,'2026-05-02 10:00:00',NULL,'pendiente',37,28,1,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(28,1,'Cotizar seguridad','tarea',NULL,'2026-04-29 16:00:00',NULL,'pendiente',38,29,2,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(29,1,'Onboarding de cliente','reunion',NULL,'2026-03-26 09:00:00',NULL,'completada',39,30,1,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(30,1,'Negociar descuentos','llamada',NULL,'2026-04-26 14:30:00',NULL,'pendiente',40,31,3,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(31,1,'Actividad 1','llamada',NULL,'2026-01-28 10:00:00',NULL,'pendiente',41,32,1,NULL,'2026-01-28 15:00:00','2026-04-25 12:07:08'),(32,1,'Actividad 2','reunion',NULL,'2026-02-05 10:00:00',NULL,'pendiente',42,33,1,NULL,'2026-02-05 15:00:00','2026-04-25 12:07:08'),(33,1,'Actividad 3','email',NULL,'2026-03-15 10:00:00',NULL,'pendiente',43,34,1,NULL,'2026-03-15 15:00:00','2026-04-25 12:07:08'),(34,1,'Actividad 4','tarea',NULL,'2026-04-30 10:00:00',NULL,'pendiente',44,35,1,NULL,'2026-04-30 15:00:00','2026-04-25 12:07:08'),(35,1,'Actividad 5','llamada',NULL,'2026-01-01 10:00:00',NULL,'pendiente',45,36,1,NULL,'2026-01-01 15:00:00','2026-04-25 12:07:08'),(36,1,'Actividad 6','reunion',NULL,'2026-02-24 10:00:00',NULL,'pendiente',46,37,1,NULL,'2026-02-24 15:00:00','2026-04-25 12:07:08'),(37,1,'Actividad 7','email',NULL,'2026-03-25 10:00:00',NULL,'pendiente',47,38,1,NULL,'2026-03-25 15:00:00','2026-04-25 12:07:08'),(38,1,'Actividad 8','tarea',NULL,'2026-04-18 10:00:00',NULL,'pendiente',48,39,1,NULL,'2026-04-18 15:00:00','2026-04-25 12:07:08'),(39,1,'Actividad 9','llamada',NULL,'2026-01-01 10:00:00',NULL,'pendiente',49,40,1,NULL,'2026-01-01 15:00:00','2026-04-25 12:07:08'),(40,1,'Actividad 10','reunion',NULL,'2026-02-05 10:00:00',NULL,'pendiente',50,41,1,NULL,'2026-02-05 15:00:00','2026-04-25 12:07:08');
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
  `action` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `table_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `record_id` int DEFAULT NULL,
  `details` json DEFAULT NULL,
  `ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `audit_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
INSERT INTO `audit_logs` VALUES (14,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 11:56:40'),(15,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 12:01:31'),(16,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 12:04:47'),(17,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 12:05:13'),(18,1,1,'login',NULL,NULL,'{\"email\": \"admin@crm.com\"}',NULL,'2026-04-25 12:08:23');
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
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `trigger_type` enum('opportunity_created','opportunity_stage_changed','contact_created','activity_due','quote_approved') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `trigger_config` json DEFAULT NULL,
  `action_type` enum('create_activity','send_email','assign_user','change_stage') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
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
  `room` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'general',
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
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
  `direction` enum('inbound','outbound') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'outbound',
  `duration` int DEFAULT NULL COMMENT 'minutos',
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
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
  `subject` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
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
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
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
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `tags` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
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
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contacts`
--

LOCK TABLES `contacts` WRITE;
/*!40000 ALTER TABLE `contacts` DISABLE KEYS */;
INSERT INTO `contacts` VALUES (31,1,'Juan Pérez','juan@alpha.com','555-0001','Empresa Alpha','CEO',NULL,NULL,NULL,NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(32,1,'María Silva','maria@tech.com','555-0002','Tech Solutions','CTO',NULL,NULL,NULL,NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(33,1,'Carlos Ruiz','carlos@global.com','555-0003','Global Import','Director',NULL,NULL,NULL,NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(34,1,'Ana Torres','ana@express.com','555-0004','Servicios Express','Gerente',NULL,NULL,NULL,NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(35,1,'Pedro Díaz','pedro@sur.com','555-0005','Inversiones Sur','CFO',NULL,NULL,NULL,NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(36,1,'Lucía Vega','lucia@base.com','555-0006','Constructora Base','Arquitecta',NULL,NULL,NULL,NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(37,1,'Diego López','diego@creativa.com','555-0007','Agencia Creativa','Diseñador',NULL,NULL,NULL,NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(38,1,'Sofía Castro','sofia@consultores.com','555-0008','Consultores X','Analista',NULL,NULL,NULL,NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(39,1,'Andrés Ríos','andres@logistica.com','555-0009','Logística Rápida','Operaciones',NULL,NULL,NULL,NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(40,1,'Elena Ortiz','elena@salud.com','555-0010','Farmacias Salud','Compras',NULL,NULL,NULL,NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(41,1,'Cliente Mensual 1','cliente0@empresa.com','999888770','Empresa 1',NULL,NULL,NULL,NULL,NULL,NULL,'2026-01-23 15:00:00','2026-04-25 12:07:08'),(42,1,'Cliente Mensual 2','cliente1@empresa.com','999888771','Empresa 2',NULL,NULL,NULL,NULL,NULL,NULL,'2026-02-04 15:00:00','2026-04-25 12:07:08'),(43,1,'Cliente Mensual 3','cliente2@empresa.com','999888772','Empresa 3',NULL,NULL,NULL,NULL,NULL,NULL,'2026-03-12 15:00:00','2026-04-25 12:07:08'),(44,1,'Cliente Mensual 4','cliente3@empresa.com','999888773','Empresa 4',NULL,NULL,NULL,NULL,NULL,NULL,'2026-04-12 15:00:00','2026-04-25 12:07:08'),(45,1,'Cliente Mensual 5','cliente4@empresa.com','999888774','Empresa 5',NULL,NULL,NULL,NULL,NULL,NULL,'2026-01-25 15:00:00','2026-04-25 12:07:08'),(46,1,'Cliente Mensual 6','cliente5@empresa.com','999888775','Empresa 6',NULL,NULL,NULL,NULL,NULL,NULL,'2026-02-14 15:00:00','2026-04-25 12:07:08'),(47,1,'Cliente Mensual 7','cliente6@empresa.com','999888776','Empresa 7',NULL,NULL,NULL,NULL,NULL,NULL,'2026-03-14 15:00:00','2026-04-25 12:07:08'),(48,1,'Cliente Mensual 8','cliente7@empresa.com','999888777','Empresa 8',NULL,NULL,NULL,NULL,NULL,NULL,'2026-04-22 15:00:00','2026-04-25 12:07:08'),(49,1,'Cliente Mensual 9','cliente8@empresa.com','999888778','Empresa 9',NULL,NULL,NULL,NULL,NULL,NULL,'2026-01-20 15:00:00','2026-04-25 12:07:08'),(50,1,'Cliente Mensual 10','cliente9@empresa.com','999888779','Empresa 10',NULL,NULL,NULL,NULL,NULL,NULL,'2026-02-15 15:00:00','2026-04-25 12:07:08');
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
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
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
  `number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtotal` decimal(15,2) DEFAULT '0.00',
  `tax` decimal(15,2) DEFAULT '0.00',
  `total` decimal(15,2) DEFAULT '0.00',
  `status` enum('borrador','emitida','pagada','cancelada') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'borrador',
  `issue_date` date DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoices`
--

LOCK TABLES `invoices` WRITE;
/*!40000 ALTER TABLE `invoices` DISABLE KEYS */;
INSERT INTO `invoices` VALUES (11,1,31,41,'FAC-200',1271.19,228.81,1500.00,'emitida','2026-01-21','2026-01-21',NULL,1,'2026-01-21 15:00:00','2026-04-25 12:07:08'),(12,1,32,42,'FAC-201',2542.37,457.63,3000.00,'emitida','2026-02-09','2026-02-09',NULL,1,'2026-02-09 15:00:00','2026-04-25 12:07:08'),(13,1,33,43,'FAC-202',3813.56,686.44,4500.00,'emitida','2026-03-10','2026-03-10',NULL,1,'2026-03-10 15:00:00','2026-04-25 12:07:08'),(14,1,34,44,'FAC-203',5084.75,915.25,6000.00,'emitida','2026-04-11','2026-04-11',NULL,1,'2026-04-11 15:00:00','2026-04-25 12:07:08'),(15,1,35,45,'FAC-204',6355.93,1144.07,7500.00,'emitida','2026-01-15','2026-01-15',NULL,1,'2026-01-15 15:00:00','2026-04-25 12:07:08'),(16,1,36,46,'FAC-205',7627.12,1372.88,9000.00,'emitida','2026-02-16','2026-02-16',NULL,1,'2026-02-16 15:00:00','2026-04-25 12:07:08'),(17,1,37,47,'FAC-206',8898.31,1601.69,10500.00,'emitida','2026-03-23','2026-03-23',NULL,1,'2026-03-23 15:00:00','2026-04-25 12:07:08'),(18,1,38,48,'FAC-207',10169.49,1830.51,12000.00,'emitida','2026-04-24','2026-04-24',NULL,1,'2026-04-24 15:00:00','2026-04-25 12:07:08'),(19,1,39,49,'FAC-208',11440.68,2059.32,13500.00,'emitida','2026-01-23','2026-01-23',NULL,1,'2026-01-23 15:00:00','2026-04-25 12:07:08'),(20,1,40,50,'FAC-209',12711.86,2288.14,15000.00,'emitida','2026-02-25','2026-02-25',NULL,1,'2026-02-25 15:00:00','2026-04-25 12:07:08');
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
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_id` int DEFAULT NULL,
  `stage_id` int DEFAULT NULL,
  `amount` decimal(15,2) DEFAULT '0.00',
  `probability` int DEFAULT '0',
  `close_date` date DEFAULT NULL,
  `assigned_to` int DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` enum('open','won','lost') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'open',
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
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opportunities`
--

LOCK TABLES `opportunities` WRITE;
/*!40000 ALTER TABLE `opportunities` DISABLE KEYS */;
INSERT INTO `opportunities` VALUES (22,1,'Implementación ERP',31,7,15000.00,10,'2026-05-15',1,NULL,'open',NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(23,1,'Migración a Cloud',32,8,8500.00,30,'2026-05-20',2,NULL,'open',NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(24,1,'Auditoría Anual',33,9,4000.00,60,'2026-04-30',3,NULL,'open',NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(25,1,'Renovación Licencias',34,10,12000.00,90,'2026-04-28',1,NULL,'open',NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(26,1,'Desarrollo App Móvil',35,11,25000.00,100,'2026-04-10',2,NULL,'won',NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(27,1,'Consultoría Estratégica',36,12,6000.00,0,'2026-04-12',3,NULL,'lost',NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(28,1,'Mantenimiento Servidores',37,7,3500.00,15,'2026-06-01',1,NULL,'open',NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(29,1,'Paquete de Seguridad',38,8,9200.00,40,'2026-05-10',2,NULL,'open',NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(30,1,'Soporte Corporativo',39,11,18000.00,100,'2026-03-25',1,NULL,'won',NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(31,1,'Capacitación Equipo',40,10,7500.00,80,'2026-05-05',3,NULL,'open',NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(32,1,'Proyecto 1',41,12,1500.00,0,NULL,1,NULL,'won',NULL,'2026-01-15 15:00:00','2026-04-25 12:07:08'),(33,1,'Proyecto 2',42,11,3000.00,0,NULL,1,NULL,'won',NULL,'2026-02-04 15:00:00','2026-04-25 12:07:08'),(34,1,'Proyecto 3',43,8,4500.00,0,NULL,1,NULL,'open',NULL,'2026-03-28 15:00:00','2026-04-25 12:07:08'),(35,1,'Proyecto 4',44,9,6000.00,0,NULL,1,NULL,'open',NULL,'2026-04-01 15:00:00','2026-04-25 12:07:08'),(36,1,'Proyecto 5',45,11,7500.00,0,NULL,1,NULL,'won',NULL,'2026-01-01 15:00:00','2026-04-25 12:07:08'),(37,1,'Proyecto 6',46,7,9000.00,0,NULL,1,NULL,'won',NULL,'2026-02-15 15:00:00','2026-04-25 12:07:08'),(38,1,'Proyecto 7',47,8,10500.00,0,NULL,1,NULL,'open',NULL,'2026-03-22 15:00:00','2026-04-25 12:07:08'),(39,1,'Proyecto 8',48,9,12000.00,0,NULL,1,NULL,'open',NULL,'2026-04-02 15:00:00','2026-04-25 12:07:08'),(40,1,'Proyecto 9',49,7,13500.00,0,NULL,1,NULL,'won',NULL,'2026-01-03 15:00:00','2026-04-25 12:07:08'),(41,1,'Proyecto 10',50,10,15000.00,0,NULL,1,NULL,'won',NULL,'2026-02-03 15:00:00','2026-04-25 12:07:08');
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
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '#3B82F6',
  `order_index` int DEFAULT '0',
  `is_default` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `tenant_id` (`tenant_id`),
  CONSTRAINT `pipeline_stages_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pipeline_stages`
--

LOCK TABLES `pipeline_stages` WRITE;
/*!40000 ALTER TABLE `pipeline_stages` DISABLE KEYS */;
INSERT INTO `pipeline_stages` VALUES (7,1,'Prospecto','#6B7280',1,0),(8,1,'Calificado','#3B82F6',2,0),(9,1,'Propuesta','#F59E0B',3,0),(10,1,'Negociación','#8B5CF6',4,0),(11,1,'Ganado','#10B981',5,1),(12,1,'Perdido','#EF4444',6,0);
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
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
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
  `sku` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `category` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(15,2) DEFAULT '0.00',
  `cost` decimal(15,2) DEFAULT '0.00',
  `stock` int DEFAULT '0',
  `unit` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'unidad',
  `active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `tenant_id` (`tenant_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (26,1,'SKU-001','Licencia Software Pro','Licencia anual para software','Software',500.00,200.00,100,'unidad',1,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(27,1,'SKU-002','Consultoría Básica','Paquete de 10 horas','Servicios',1000.00,500.00,0,'unidad',1,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(28,1,'SKU-003','Servidor Cloud M','Servidor virtual mediano','Infraestructura',150.00,100.00,50,'unidad',1,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(29,1,'SKU-004','Servidor Cloud L','Servidor virtual grande','Infraestructura',300.00,200.00,50,'unidad',1,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(30,1,'SKU-005','Auditoría de Seguridad','Revisión completa de sistemas','Servicios',2500.00,1000.00,0,'unidad',1,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(31,1,'SKU-006','Soporte Premium 24/7','Soporte técnico mensual','Servicios',800.00,300.00,0,'unidad',1,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(32,1,'SKU-007','Desarrollo Web E-commerce','Desarrollo de tienda online','Desarrollo',4500.00,2000.00,0,'unidad',1,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(33,1,'SKU-008','Mantenimiento Mensual','Mantenimiento preventivo','Servicios',250.00,100.00,0,'unidad',1,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(34,1,'SKU-009','Migración de Datos','Migración a la nube','Servicios',1200.00,600.00,0,'unidad',1,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(35,1,'SKU-010','Capacitación Personal','Curso de 40 horas','Educación',1800.00,800.00,0,'unidad',1,'2026-04-25 12:06:59','2026-04-25 12:06:59');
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
  `endpoint` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `p256dh` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `auth` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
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
  `description` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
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
  `number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_id` int DEFAULT NULL,
  `opportunity_id` int DEFAULT NULL,
  `status` enum('borrador','enviada','aprobada','rechazada','convertida') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'borrador',
  `subtotal` decimal(15,2) DEFAULT '0.00',
  `discount` decimal(15,2) DEFAULT '0.00',
  `tax` decimal(15,2) DEFAULT '0.00',
  `total` decimal(15,2) DEFAULT '0.00',
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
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
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quotes`
--

LOCK TABLES `quotes` WRITE;
/*!40000 ALTER TABLE `quotes` DISABLE KEYS */;
INSERT INTO `quotes` VALUES (21,1,'COT-2026-001',31,22,'borrador',8987.76,0.00,1438.04,10425.80,NULL,'2026-05-30',NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(22,1,'COT-2026-002',32,23,'enviada',3949.38,0.00,631.90,4581.28,NULL,'2026-05-30',NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(23,1,'COT-2026-003',33,24,'aprobada',9428.60,0.00,1508.58,10937.18,NULL,'2026-05-30',NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(24,1,'COT-2026-004',34,25,'rechazada',7821.11,0.00,1251.38,9072.49,NULL,'2026-05-30',NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(25,1,'COT-2026-005',35,26,'convertida',8742.36,0.00,1398.78,10141.13,NULL,'2026-05-30',NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(26,1,'COT-2026-006',36,27,'borrador',10258.67,0.00,1641.39,11900.05,NULL,'2026-05-30',NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(27,1,'COT-2026-007',37,28,'enviada',9147.31,0.00,1463.57,10610.88,NULL,'2026-05-30',NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(28,1,'COT-2026-008',38,29,'aprobada',10588.16,0.00,1694.11,12282.27,NULL,'2026-05-30',NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(29,1,'COT-2026-009',39,30,'rechazada',2548.44,0.00,407.75,2956.19,NULL,'2026-05-30',NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(30,1,'COT-2026-010',40,31,'convertida',5616.82,0.00,898.69,6515.51,NULL,'2026-05-30',NULL,NULL,'2026-04-25 12:06:59','2026-04-25 12:06:59'),(31,1,'COT-200',41,32,'aprobada',1271.19,0.00,228.81,1500.00,NULL,NULL,NULL,NULL,'2026-01-21 15:00:00','2026-04-25 12:07:08'),(32,1,'COT-201',42,33,'aprobada',2542.37,0.00,457.63,3000.00,NULL,NULL,NULL,NULL,'2026-02-09 15:00:00','2026-04-25 12:07:08'),(33,1,'COT-202',43,34,'aprobada',3813.56,0.00,686.44,4500.00,NULL,NULL,NULL,NULL,'2026-03-10 15:00:00','2026-04-25 12:07:08'),(34,1,'COT-203',44,35,'aprobada',5084.75,0.00,915.25,6000.00,NULL,NULL,NULL,NULL,'2026-04-11 15:00:00','2026-04-25 12:07:08'),(35,1,'COT-204',45,36,'aprobada',6355.93,0.00,1144.07,7500.00,NULL,NULL,NULL,NULL,'2026-01-15 15:00:00','2026-04-25 12:07:08'),(36,1,'COT-205',46,37,'aprobada',7627.12,0.00,1372.88,9000.00,NULL,NULL,NULL,NULL,'2026-02-16 15:00:00','2026-04-25 12:07:08'),(37,1,'COT-206',47,38,'aprobada',8898.31,0.00,1601.69,10500.00,NULL,NULL,NULL,NULL,'2026-03-23 15:00:00','2026-04-25 12:07:08'),(38,1,'COT-207',48,39,'aprobada',10169.49,0.00,1830.51,12000.00,NULL,NULL,NULL,NULL,'2026-04-24 15:00:00','2026-04-25 12:07:08'),(39,1,'COT-208',49,40,'aprobada',11440.68,0.00,2059.32,13500.00,NULL,NULL,NULL,NULL,'2026-01-23 15:00:00','2026-04-25 12:07:08'),(40,1,'COT-209',50,41,'aprobada',12711.86,0.00,2288.14,15000.00,NULL,NULL,NULL,NULL,'2026-02-25 15:00:00','2026-04-25 12:07:08');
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
  `company_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_email` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_phone` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `company_website` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_ruc` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_industry` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo_url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `currency` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'PEN',
  `currency_symbol` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'S/',
  `currency_position` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'before',
  `tax_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'IGV',
  `tax_rate` decimal(5,2) DEFAULT '18.00',
  `tax_enabled` tinyint(1) DEFAULT '1',
  `decimal_separator` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '.',
  `thousands_separator` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT ',',
  `date_format` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'DD/MM/YYYY',
  `smtp_host` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smtp_port` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '587',
  `smtp_secure` tinyint(1) DEFAULT '0',
  `smtp_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smtp_pass` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smtp_from` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quote_footer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `quote_notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `quote_validity_days` int DEFAULT '30',
  `invoice_prefix` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'FAC-',
  `quote_prefix` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'COT-',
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
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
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
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','gerente','vendedor') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'vendedor',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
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
  `record_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `record_id` int DEFAULT NULL,
  `current_node_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state_data` json DEFAULT NULL,
  `execute_after` datetime DEFAULT NULL,
  `status` enum('pending','sleeping','completed','failed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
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
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `trigger_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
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

-- Dump completed on 2026-04-25  7:08:30
