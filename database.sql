CREATE DATABASE  IF NOT EXISTS `sg_airport_database` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `sg_airport_database`;
-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: localhost    Database: sg_airport_database
-- ------------------------------------------------------
-- Server version	8.0.34

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `adminusers`
--

DROP TABLE IF EXISTS `adminusers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adminusers` (
  `Username` varchar(45) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `LastLogin` datetime DEFAULT NULL,
  `Role` enum('admin','superadmin','frontdesk') NOT NULL DEFAULT 'admin',
  `AdminCreatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `AdminUpdatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`Username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adminusers`
--

LOCK TABLES `adminusers` WRITE;
/*!40000 ALTER TABLE `adminusers` DISABLE KEYS */;
INSERT INTO `adminusers` VALUES ('admin123','240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9','2025-08-16 13:39:02','superadmin','2025-07-04 23:04:36','2025-08-16 13:39:02'),('admin321','921443c5e72aac9f10321d52f095edd5ed04ab8deeca8cd0eb425ad46c135c14','2025-08-05 13:30:24','admin','2025-08-03 23:12:46','2025-08-05 13:30:24'),('alice_admin','ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f',NULL,'admin','2025-07-04 23:04:36','2025-07-04 23:04:36'),('bob_admin','fbb4a8a163ffa958b4f02bf9cabb30cfefb40de803f2c4c346a9d39b3be1b544',NULL,'admin','2025-07-04 23:04:36','2025-07-04 23:04:36'),('cayden_admin','240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9','2025-07-06 12:59:50','admin','2025-07-06 12:59:05','2025-07-06 12:59:50'),('charlie_admin','1c8bfe8f801d79745c4631d09fff36c82aa37fc4cce4fc946683d7b336b63032',NULL,'admin','2025-07-04 23:04:36','2025-07-04 23:04:36'),('diana_admin','713bfda78870bf9d1b261f565286f85e97ee614efe5f0faf7c34e7ca4f65baca',NULL,'admin','2025-07-04 23:04:36','2025-07-04 23:04:36'),('eric_admin','daaad6e5604e8e17bd9f108d91e26afe6281dac8fda0091040a7a6d7bd9b43b5',NULL,'admin','2025-07-04 23:04:36','2025-07-04 23:04:36'),('frontdesk','dummyhash',NULL,'frontdesk','2025-07-04 23:04:36','2025-07-04 23:04:36'),('sophia_super','f75778f7425be4db0369d09af37a6c2b9a83dea0e53e7bd57412e4b060e607f7',NULL,'superadmin','2025-07-04 23:04:36','2025-07-04 23:04:36'),('wee','eef039444ec32273e238400ce6c270e1c5539d17889ca065cfbd0191d62006f8','2025-07-09 09:35:19','admin','2025-07-06 15:56:21','2025-07-09 09:35:19');
/*!40000 ALTER TABLE `adminusers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `airports`
--

DROP TABLE IF EXISTS `airports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `airports` (
  `AirportCode` char(3) NOT NULL,
  `AirportName` varchar(100) DEFAULT NULL,
  `City` varchar(50) DEFAULT NULL,
  `Country` varchar(50) DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`AirportCode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `airports`
--

LOCK TABLES `airports` WRITE;
/*!40000 ALTER TABLE `airports` DISABLE KEYS */;
INSERT INTO `airports` VALUES ('BKK','Suvarnabhumi Airport','Bangkok','Thailand','2025-07-04 23:04:36','2025-07-04 23:04:36'),('CDG','Charles de Gaulle Airport','Paris','France','2025-07-04 23:04:36','2025-07-04 23:04:36'),('CGK','Soekarno-Hatta International Airport','Jakarta','Indonesia','2025-07-04 23:04:36','2025-07-04 23:04:36'),('DEL','Indira Gandhi International Airport','Delhi','India','2025-07-04 23:04:36','2025-07-04 23:04:36'),('DXB','Dubai International Airport','Dubai','United Arab Emirates','2025-07-04 23:04:36','2025-07-04 23:04:36'),('HKG','Hong Kong International Airport','Hong Kong','Hong Kong','2025-07-04 23:04:36','2025-07-04 23:04:36'),('ICN','Incheon International Airport','Seoul','South Korea','2025-07-04 23:04:36','2025-07-04 23:04:36'),('KUL','Kuala Lumpur International Airport','Kuala Lumpur','Malaysia','2025-07-04 23:04:36','2025-07-04 23:04:36'),('LFA','Fontaine La Furina Airport','Fontaine','Teyvat','2025-07-09 08:37:12','2025-07-09 08:37:12'),('LHR','Heathrow Airport','London','United Kingdom','2025-07-04 23:04:36','2025-07-04 23:04:36'),('MEL','Melbourne Tullamarine Airport','Melbourne','Australia','2025-07-04 23:04:36','2025-07-04 23:04:36'),('MNL','Ninoy Aquino International Airport','Manila','Philippines','2025-07-04 23:04:36','2025-07-04 23:04:36'),('NRT','Narita International Airport','Tokyo','Japan','2025-07-04 23:04:36','2025-07-04 23:04:36'),('PER','Perth Airport','Perth','Australia','2025-07-04 23:04:36','2025-07-04 23:04:36'),('SIN','Singapore Changi Airport','Singapore','Singapore','2025-07-04 23:04:36','2025-07-04 23:04:36'),('SYD','Kingsford Smith Airport','Sydney','Australia','2025-07-04 23:04:36','2025-07-04 23:04:36');
/*!40000 ALTER TABLE `airports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `arrivals`
--

DROP TABLE IF EXISTS `arrivals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `arrivals` (
  `ArrivalID` int NOT NULL AUTO_INCREMENT,
  `FlightID` int NOT NULL,
  `ArrivalTime` datetime DEFAULT NULL,
  `FromLocation` char(3) DEFAULT NULL,
  `BeltNumber` varchar(5) DEFAULT NULL,
  `Remarks` varchar(100) DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`ArrivalID`),
  KEY `FlightID_idx` (`FlightID`),
  KEY `FromLocation_idx` (`FromLocation`),
  CONSTRAINT `fk_Arrivals_FlightID` FOREIGN KEY (`FlightID`) REFERENCES `flights` (`FlightID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Arrivals_FromLocation` FOREIGN KEY (`FromLocation`) REFERENCES `airports` (`AirportCode`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `arrivals`
--

LOCK TABLES `arrivals` WRITE;
/*!40000 ALTER TABLE `arrivals` DISABLE KEYS */;
INSERT INTO `arrivals` VALUES (1,2,'2025-07-02 20:15:00','SYD','16','On Time','2025-07-04 23:04:36','2025-07-04 23:04:36'),(2,4,'2025-07-02 18:45:00','LHR','15','Early','2025-07-04 23:04:36','2025-07-04 23:04:36'),(3,6,'2025-07-02 06:30:00','NRT','12','On Time','2025-07-04 23:04:36','2025-07-04 23:04:36'),(4,8,'2025-07-01 21:10:00','BKK','11','Arrived','2025-07-04 23:04:36','2025-07-04 23:04:36'),(5,10,'2025-07-02 05:55:00','ICN','18','Gate Updated','2025-07-04 23:04:36','2025-07-04 23:04:36'),(6,12,'2025-07-02 14:20:00','MNL','19','On Time','2025-07-04 23:04:36','2025-07-04 23:04:36'),(7,13,'2025-07-01 09:00:00','KUL','07','Codeshare MH 6102','2025-07-04 23:04:36','2025-07-04 23:04:36'),(8,15,'2025-07-01 12:25:00','HKG','20','Delayed Weather','2025-07-04 23:04:36','2025-07-04 23:04:36'),(9,17,'2025-07-01 14:05:00','DXB','22','Arrived','2025-07-04 23:04:36','2025-07-04 23:04:36'),(10,19,'2025-07-01 10:35:00','CGK','08','On Time','2025-07-04 23:04:36','2025-07-04 23:04:36'),(11,22,'2025-07-02 22:05:00','SYD','21','On Time','2025-07-04 23:04:36','2025-07-04 23:04:36');
/*!40000 ALTER TABLE `arrivals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auditlog`
--

DROP TABLE IF EXISTS `auditlog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auditlog` (
  `LogID` int NOT NULL AUTO_INCREMENT,
  `Username` varchar(45) DEFAULT NULL,
  `TableName` varchar(45) NOT NULL,
  `ActionType` enum('CREATE','READ','UPDATE','DELETE') NOT NULL,
  `Details` text,
  `Timestamp` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`LogID`),
  KEY `fk_AuditLog_Username_idx` (`Username`),
  CONSTRAINT `fk_AuditLog_Username` FOREIGN KEY (`Username`) REFERENCES `adminusers` (`Username`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=137 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditlog`
--

LOCK TABLES `auditlog` WRITE;
/*!40000 ALTER TABLE `auditlog` DISABLE KEYS */;
INSERT INTO `auditlog` VALUES (1,'alice_admin','Airports','CREATE','Added airport: YVR - Vancouver International Airport','2025-07-04 23:04:36'),(2,'bob_admin','Flights','UPDATE','Changed status of Flight SQ232 to \"Delayed\"','2025-07-04 23:04:36'),(3,'charlie_admin','Passengers','DELETE','Removed Passenger ID 15','2025-07-04 23:04:36'),(4,'diana_admin','Planes','UPDATE','Updated status of TailNumber 9V-SKA to \"Maintenance\"','2025-07-04 23:04:36'),(5,'sophia_super','AdminUsers','CREATE','Created new admin user: frank_admin','2025-07-04 23:04:36'),(6,'frontdesk','Flights','READ','Viewed records in Flights','2025-07-04 23:05:24'),(7,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-05 13:42:39'),(8,'admin123','Flightcrew','CREATE','Added record FlightID=1; EmployeeID=2','2025-07-05 13:43:08'),(9,'admin123','Airports','READ','Viewed records in Airports','2025-07-05 13:47:33'),(10,'admin123','Planes','READ','Viewed records in Planes','2025-07-05 13:47:41'),(11,'admin123','Flights','READ','Viewed records in Flights','2025-07-05 13:51:48'),(12,'admin123','Flightcrew','CREATE','Added record FlightID=2; EmployeeID=3','2025-07-05 14:03:22'),(13,'admin123','Flightcrew','UPDATE','Modified record FlightID=2; EmployeeID=3','2025-07-05 16:04:02'),(14,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-06 12:58:40'),(15,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-06 12:59:33'),(16,'admin123','AdminUsers','CREATE','Added record Username=wee','2025-07-06 15:56:21'),(17,'frontdesk','Flights','READ','Viewed records in Flights','2025-07-06 15:59:39'),(18,'frontdesk','Arrivals','READ','Viewed records in Arrivals','2025-07-06 15:59:41'),(19,NULL,'Passengers','UPDATE','Modified record PassengerID=1','2025-07-06 16:06:05'),(20,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-06 16:29:11'),(21,'admin123','AdminUsers','DELETE','Deleted record Username=wee','2025-07-06 16:29:20'),(22,'admin123','Airports','CREATE','Added record AirportCode=FNT','2025-07-06 18:58:39'),(23,'frontdesk','Flights','READ','Viewed records in Flights','2025-07-07 15:46:58'),(24,'admin123','Airports','READ','Viewed records in Airports','2025-07-07 17:03:33'),(25,'admin123','Flightcrew','READ','Viewed records in Flightcrew','2025-07-07 17:04:19'),(26,'admin123','Planes','READ','Viewed records in Planes','2025-07-07 17:05:17'),(27,'admin123','Airports','READ','Viewed records in Airports','2025-07-07 17:09:23'),(28,'admin123','Planes','READ','Viewed records in Planes','2025-07-07 17:09:28'),(29,'admin123','Planes','READ','Viewed records in Planes','2025-07-07 17:09:37'),(30,'admin123','Passengers','CREATE','Added record PassengerID=31','2025-07-07 17:11:55'),(31,'admin123','Passengers','READ','Viewed records in Passengers','2025-07-07 17:11:58'),(32,'admin123','Passengers','READ','Viewed records in Passengers','2025-07-07 17:12:25'),(33,'admin123','Bookings','CREATE','Added record BookingID=41','2025-07-07 17:13:20'),(34,'admin123','Bookings','READ','Viewed records in Bookings','2025-07-07 17:13:22'),(35,'admin123','Bookings','UPDATE','Modified record BookingID=41','2025-07-07 17:15:41'),(36,'admin123','Bookings','READ','Viewed records in Bookings','2025-07-07 17:15:50'),(37,'admin123','Planes','READ','Viewed records in Planes','2025-07-07 17:19:19'),(38,'admin123','Airports','READ','Viewed records in Airports','2025-07-07 22:42:30'),(39,'admin123','Airports','READ','Viewed records in Airports','2025-07-07 22:42:33'),(40,'admin123','Airports','READ','Viewed records in Airports','2025-07-07 22:45:05'),(41,'admin123','Airports','READ','Viewed records in Airports','2025-07-07 22:45:27'),(42,'admin123','Airports','READ','Viewed records in Airports','2025-07-07 22:45:33'),(43,'admin123','Airports','READ','Viewed records in Airports','2025-07-07 22:45:54'),(44,'admin123','Airports','UPDATE','Modified record AirportCode=FNT','2025-07-08 00:00:34'),(45,'admin123','Airports','UPDATE','Modified record AirportCode=FNT','2025-07-08 00:01:24'),(46,'admin123','Airports','DELETE','Deleted record AirportCode=BKK','2025-07-08 12:32:28'),(47,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-08 14:58:13'),(48,'admin123','Planes','READ','Viewed records in Planes','2025-07-08 16:00:22'),(49,'admin123','Airports','READ','Viewed records in Airports','2025-07-08 16:01:04'),(50,'frontdesk','Flights','READ','Viewed records in Flights','2025-07-08 16:40:11'),(51,'frontdesk','Arrivals','READ','Viewed records in Arrivals','2025-07-08 16:40:15'),(52,'frontdesk','Arrivals','READ','Viewed records in Arrivals','2025-07-08 16:40:22'),(53,'frontdesk','Arrivals','READ','Viewed records in Arrivals','2025-07-08 16:40:26'),(54,'admin123','Planes','READ','Viewed records in Planes','2025-07-08 16:41:53'),(55,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-08 16:57:48'),(56,'frontdesk','Arrivals','READ','Viewed records in Arrivals','2025-07-08 17:01:55'),(57,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-08 17:02:12'),(58,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-08 17:12:17'),(59,'frontdesk','Arrivals','READ','Viewed records in Arrivals','2025-07-08 22:02:15'),(60,'wee','Airports','READ','Viewed records in Airports','2025-07-09 08:29:03'),(61,'wee','Airports','CREATE','Added record AirportCode=FNT','2025-07-09 08:29:44'),(62,'wee','Airports','DELETE','Deleted record AirportCode=BKK','2025-07-09 08:34:15'),(63,'wee','Airports','CREATE','Added record AirportCode=LFA','2025-07-09 08:37:12'),(64,'admin123','Airports','READ','Viewed records in Airports','2025-07-09 08:42:25'),(65,'admin123','Passengers','CREATE','Added record PassengerID=32','2025-07-09 09:12:44'),(66,'admin123','Passengers','READ','Viewed records in Passengers','2025-07-09 09:12:56'),(67,'admin123','Passengers','DELETE','Deleted record PassengerID=31','2025-07-09 09:13:53'),(68,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-09 09:24:50'),(69,'admin123','AdminUsers','CREATE','Added record Username=lmao','2025-07-09 09:25:55'),(70,NULL,'Flights','READ','Viewed records in Flights','2025-07-09 09:26:04'),(71,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-09 09:26:22'),(72,'admin123','AdminUsers','DELETE','Deleted record Username=lmao','2025-07-09 09:26:34'),(73,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-09 09:31:16'),(74,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-09 09:39:46'),(75,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-09 09:40:25'),(76,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-09 09:40:40'),(77,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-09 09:40:50'),(78,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-07-09 09:40:57'),(79,'admin123','Passengers','READ','Viewed records in Passengers','2025-07-10 21:33:59'),(80,'admin123','Passengers','CREATE','Added record PassengerID=33','2025-07-10 21:34:17'),(81,'admin123','Passengers','READ','Viewed records in Passengers','2025-07-10 21:34:28'),(82,'admin123','Passengers','UPDATE','Modified record PassengerID=33','2025-07-10 21:34:51'),(83,'admin123','Passengers','UPDATE','Modified record PassengerID=33','2025-07-10 21:35:49'),(84,'admin123','Passengers','UPDATE','Modified record PassengerID=2','2025-07-10 21:44:44'),(85,'admin123','Airports','READ','Viewed records in Airports','2025-07-11 10:42:23'),(86,'frontdesk','Arrivals','READ','Viewed records in Arrivals','2025-07-11 11:08:48'),(87,'admin123','Airports','READ','Viewed records in Airports','2025-07-15 15:17:57'),(88,'admin123','Planes','READ','Viewed records in Planes','2025-07-15 15:38:14'),(89,'admin123','Flights','READ','Viewed records in Flights','2025-07-15 15:54:51'),(90,'admin123','Passengers','READ','Viewed records in Passengers','2025-07-15 15:55:13'),(91,'frontdesk','Flights','READ','Viewed records in Flights','2025-07-24 14:22:29'),(92,'frontdesk','Airports','READ','Viewed records in Airports','2025-07-24 14:22:45'),(93,'frontdesk','Bookings','READ','Viewed records in Bookings','2025-07-24 14:23:04'),(94,'admin123','Passengers','READ','Viewed records in Passengers','2025-07-25 08:07:08'),(95,'admin123','Planes','READ','Viewed records in Planes','2025-07-25 08:09:46'),(96,'admin123','Planes','READ','Viewed records in Planes','2025-07-25 08:09:52'),(97,'admin123','Passengers','READ','Viewed records in Passengers','2025-07-25 08:10:19'),(98,'admin123','Passengers','CREATE','Added record PassengerID=34','2025-07-25 08:10:36'),(99,'admin123','Passengers','UPDATE','Modified record PassengerID=34','2025-07-25 08:10:52'),(100,'frontdesk','Flights','READ','Viewed records in Flights','2025-07-30 14:10:13'),(101,'admin123','Planes','READ','Viewed records in Planes','2025-07-30 14:15:45'),(102,'admin123','Planes','UPDATE','Modified record AircraftID=1','2025-08-01 10:47:30'),(103,'admin123','Planes','READ','Viewed records in Planes','2025-08-01 10:49:21'),(104,'admin123','Airports','READ','Viewed records in Airports','2025-08-01 10:51:48'),(105,'admin123','Airports','READ','Viewed records in Airports','2025-08-01 12:02:26'),(106,'admin123','Airports','READ','Viewed records in Airports','2025-08-02 23:25:57'),(107,'admin123','Airports','READ','Viewed records in Airports','2025-08-03 23:08:22'),(108,'admin123','Airports','READ','Viewed records in Airports','2025-08-03 23:08:26'),(109,'admin123','Passengers','READ','Viewed records in Passengers','2025-08-03 23:08:40'),(110,'admin123','Airports','READ','Viewed records in Airports','2025-08-03 23:11:51'),(111,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-08-03 23:12:15'),(112,'admin123','AdminUsers','CREATE','Added record Username=admin321','2025-08-03 23:12:47'),(113,'frontdesk','Arrivals','READ','Viewed records in Arrivals','2025-08-05 13:29:49'),(114,'frontdesk','Passengers','READ','Viewed records in Passengers','2025-08-05 13:29:55'),(115,'admin321','Passengers','CREATE','Added record PassengerID=31','2025-08-05 13:31:25'),(116,'admin321','Passengers','READ','Viewed records in Passengers','2025-08-05 13:31:42'),(117,'admin321','Passengers','UPDATE','Modified record PassengerID=31','2025-08-05 13:32:31'),(118,'admin123','AdminUsers','READ','Viewed records in AdminUsers','2025-08-05 13:33:09'),(119,'admin123','Bookings','READ','Viewed records in Bookings','2025-08-05 13:35:32'),(120,'admin123','Bookings','READ','Viewed records in Bookings','2025-08-05 13:39:44'),(121,'admin123','Passengers','READ','Viewed records in Passengers','2025-08-05 13:40:36'),(122,'admin123','Passengers','UPDATE','Modified record PassengerID=31','2025-08-05 13:41:07'),(123,'admin123','Passengers','READ','Viewed records in Passengers','2025-08-05 13:41:29'),(124,'admin123','Passengers','READ','Viewed records in Passengers','2025-08-05 13:41:40'),(125,'admin123','Passengers','READ','Viewed records in Passengers','2025-08-05 13:42:15'),(126,'admin123','Passengers','UPDATE','Modified record PassengerID=31','2025-08-05 13:43:08'),(127,'admin123','Passengers','UPDATE','Modified record PassengerID=1','2025-08-05 13:44:07'),(128,'admin123','Bookings','CREATE','Added record BookingID=41','2025-08-05 13:45:49'),(129,'admin123','Airports','CREATE','Added record AirportCode=AAA','2025-08-05 14:56:38'),(130,'admin123','Airports','UPDATE','Modified record AirportCode=AAA','2025-08-05 14:57:02'),(131,'admin123','Airports','DELETE','Deleted record AirportCode=AAA','2025-08-05 14:57:19'),(132,'admin123','Passengers','CREATE','Added record PassengerID=32','2025-08-05 14:59:06'),(133,'admin123','Bookings','CREATE','Added record BookingID=42','2025-08-05 15:01:05'),(134,'admin123','Passengers','UPDATE','Modified record PassengerID=32','2025-08-05 15:01:43'),(135,'admin123','Passengers','DELETE','Deleted record PassengerID=32','2025-08-05 15:02:16'),(136,'admin123','Planes','READ','Viewed records in Planes','2025-08-15 11:16:58');
/*!40000 ALTER TABLE `auditlog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings` (
  `BookingID` int NOT NULL AUTO_INCREMENT,
  `PassengerID` int NOT NULL,
  `FlightID` int NOT NULL,
  `SeatNumber` varchar(5) NOT NULL,
  `Class` varchar(20) NOT NULL,
  `BookingDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `PassportNumber` varchar(40) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`BookingID`),
  KEY `PassengerID_idx` (`PassengerID`),
  KEY `FlightID_idx` (`FlightID`),
  KEY `fk_Bookings_Email_idx` (`Email`),
  KEY `fk_Bookings_PassportNumber_idx` (`PassportNumber`),
  CONSTRAINT `fk_Bookings_Email` FOREIGN KEY (`Email`) REFERENCES `passengers` (`Email`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Bookings_FlightID` FOREIGN KEY (`FlightID`) REFERENCES `flights` (`FlightID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Bookings_PassengerID` FOREIGN KEY (`PassengerID`) REFERENCES `passengers` (`PassengerID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Bookings_PassportNumber` FOREIGN KEY (`PassportNumber`) REFERENCES `passengers` (`PassportNumber`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
INSERT INTO `bookings` VALUES (1,1,1,'12A','Economy','2025-07-04 23:04:36','PAX00001','alex.tan@gmail.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(2,2,1,'12B','Economy','2025-07-04 23:04:36','PAX00002','grace.lim@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(3,3,2,'14C','Economy','2025-07-04 23:04:36','PAX00003','david.lee@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(4,4,2,'14D','Economy','2025-07-04 23:04:36','PAX00004','sarah.ng@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(5,5,3,'2A','Business','2025-07-04 23:04:36','PAX00005','michael.chan@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(6,6,3,'2B','Business','2025-07-04 23:04:36','PAX00006','wei.ling@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(7,7,4,'22C','Economy','2025-07-04 23:04:36','PAX00007','jon.cheong@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(8,8,4,'22D','Economy','2025-07-04 23:04:36','PAX00008','emma.lau@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(9,9,5,'10A','Economy','2025-07-04 23:04:36','PAX00009','nurul.aisha@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(10,10,5,'10B','Economy','2025-07-04 23:04:36','PAX00010','ken.wong@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(11,11,6,'15C','Economy','2025-07-04 23:04:36','PAX00011','rachel.goh@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(12,12,6,'15D','Economy','2025-07-04 23:04:36','PAX00012','marcus.teo@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(13,13,7,'6A','ScootPlus','2025-07-04 23:04:36','PAX00013','li.wei@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(14,14,7,'6B','ScootPlus','2025-07-04 23:04:36','PAX00014','susan.lau@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(15,15,8,'28A','Economy','2025-07-04 23:04:36','PAX00015','daniel.ng@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(16,16,8,'28B','Economy','2025-07-04 23:04:36','PAX00016','priya.menon@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(17,17,9,'4A','ScootPlus','2025-07-04 23:04:36','PAX00017','abdul.rahman@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(18,18,9,'4B','ScootPlus','2025-07-04 23:04:36','PAX00018','mei.xiang@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(19,19,10,'31C','Economy','2025-07-04 23:04:36','PAX00019','hiroshi.sato@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(20,20,10,'31D','Economy','2025-07-04 23:04:36','PAX00020','emily.smith@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(21,21,11,'3A','Business','2025-07-04 23:04:36','PAX00021','oliver.brown@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(22,22,11,'3B','Business','2025-07-04 23:04:36','PAX00022','fatimah.abd@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(23,23,12,'18C','Economy','2025-07-04 23:04:36','PAX00023','henry.tan@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(24,24,12,'18D','Economy','2025-07-04 23:04:36','PAX00024','olivia.ong@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(25,25,14,'8A','Business','2025-07-04 23:04:36','PAX00025','andrew.lim@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(26,26,14,'8B','Business','2025-07-04 23:04:36','PAX00026','sophia.tan@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(27,27,16,'21C','Economy','2025-07-04 23:04:36','PAX00027','lucas.smith@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(28,28,16,'21D','Economy','2025-07-04 23:04:36','PAX00028','chloe.lee@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(29,29,18,'45G','Economy','2025-07-04 23:04:36','PAX00029','ethan.wong@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(30,30,18,'45H','Economy','2025-07-04 23:04:36','PAX00030','ava.chen@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(31,1,20,'11A','Business','2025-07-04 23:04:36','PAX00001','alex.tan@gmail.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(32,2,20,'11B','Business','2025-07-04 23:04:36','PAX00002','grace.lim@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(33,3,21,'34K','Economy','2025-07-04 23:04:36','PAX00003','david.lee@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(34,4,21,'34J','Economy','2025-07-04 23:04:36','PAX00004','sarah.ng@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(35,5,22,'6A','Business','2025-07-04 23:04:36','PAX00005','michael.chan@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(36,6,22,'6B','Business','2025-07-04 23:04:36','PAX00006','wei.ling@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(37,7,13,'17A','Economy','2025-07-04 23:04:36','PAX00007','jon.cheong@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(38,8,13,'17B','Economy','2025-07-04 23:04:36','PAX00008','emma.lau@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(39,9,15,'19C','Economy','2025-07-04 23:04:36','PAX00009','nurul.aisha@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(40,10,15,'19D','Economy','2025-07-04 23:04:36','PAX00010','ken.wong@example.com','2025-07-04 23:04:36','2025-07-04 23:04:36'),(41,31,1,'C89','Business','2025-08-05 13:45:49','P1231231','EMILY.SMITH@EXAMPLE.COM','2025-08-05 13:45:49','2025-08-05 13:45:49');
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departures`
--

DROP TABLE IF EXISTS `departures`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departures` (
  `DepartureID` int NOT NULL AUTO_INCREMENT,
  `FlightID` int NOT NULL,
  `DepartureTime` datetime DEFAULT NULL,
  `ToLocation` char(3) DEFAULT NULL,
  `RowNumber` varchar(5) DEFAULT NULL,
  `Remarks` varchar(100) DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`DepartureID`),
  KEY `FlightID_idx` (`FlightID`),
  KEY `ToLocation_idx` (`ToLocation`),
  CONSTRAINT `fk_Departures_FlightID` FOREIGN KEY (`FlightID`) REFERENCES `flights` (`FlightID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Departures_ToLocation` FOREIGN KEY (`ToLocation`) REFERENCES `airports` (`AirportCode`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departures`
--

LOCK TABLES `departures` WRITE;
/*!40000 ALTER TABLE `departures` DISABLE KEYS */;
INSERT INTO `departures` VALUES (1,1,'2025-07-01 09:05:00','SYD','C25','Gate Closed','2025-07-04 23:04:36','2025-07-04 23:04:36'),(2,3,'2025-07-01 23:25:00','LHR','D42','Boarding Begun','2025-07-04 23:04:36','2025-07-04 23:04:36'),(3,5,'2025-07-01 00:55:00','NRT','E13','On Schedule','2025-07-04 23:04:36','2025-07-04 23:04:36'),(4,7,'2025-07-01 07:10:00','BKK','F33','Final Call','2025-07-04 23:04:36','2025-07-04 23:04:36'),(5,9,'2025-07-01 01:15:00','ICN','E11','On Schedule','2025-07-04 23:04:36','2025-07-04 23:04:36'),(6,11,'2025-07-01 08:45:00','MNL','G16','On Schedule','2025-07-04 23:04:36','2025-07-04 23:04:36'),(7,14,'2025-07-02 10:10:00','KUL','F07','On Schedule','2025-07-04 23:04:36','2025-07-04 23:04:36'),(8,16,'2025-07-02 13:20:00','HKG','E21','Delayed 30 min','2025-07-04 23:04:36','2025-07-04 23:04:36'),(9,18,'2025-07-02 15:25:00','DXB','D46','On Schedule','2025-07-04 23:04:36','2025-07-04 23:04:36'),(10,20,'2025-07-02 17:05:00','CGK','F14','On Schedule','2025-07-04 23:04:36','2025-07-04 23:04:36'),(11,21,'2025-07-01 19:40:00','SYD','C27','On Schedule','2025-07-04 23:04:36','2025-07-04 23:04:36');
/*!40000 ALTER TABLE `departures` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `EmployeeID` int NOT NULL AUTO_INCREMENT,
  `EmployeeName` varchar(45) NOT NULL,
  `Position` varchar(45) NOT NULL,
  `Company` varchar(45) NOT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`EmployeeID`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,'Jonathan Lim','Captain','Singapore Airlines','2025-07-04 23:04:36','2025-07-04 23:04:36'),(2,'Raymond Lee','Captain','Singapore Airlines','2025-07-04 23:04:36','2025-07-04 23:04:36'),(3,'David Tan','Captain','Scoot','2025-07-04 23:04:36','2025-07-04 23:04:36'),(4,'Amelia Cheong','Captain','Scoot','2025-07-04 23:04:36','2025-07-04 23:04:36'),(5,'Hassan Ali','Captain','Malaysia Airlines','2025-07-04 23:04:36','2025-07-04 23:04:36'),(6,'Rachel Wong','Captain','Cathay Pacific','2025-07-04 23:04:36','2025-07-04 23:04:36'),(7,'Kevin Koh','First Officer','Singapore Airlines','2025-07-04 23:04:36','2025-07-04 23:04:36'),(8,'Natalie Ong','First Officer','Emirates','2025-07-04 23:04:36','2025-07-04 23:04:36'),(9,'Thomas Teo','First Officer','Singapore Airlines','2025-07-04 23:04:36','2025-07-04 23:04:36'),(10,'Selina Ng','Cabin Crew','Jetstar Asia','2025-07-04 23:04:36','2025-07-04 23:04:36'),(11,'Michael Chia','Cabin Crew','Qantas','2025-07-04 23:04:36','2025-07-04 23:04:36'),(12,'Catherine Loh','Cabin Crew','Garuda Indonesia','2025-07-04 23:04:36','2025-07-04 23:04:36'),(13,'Aaron Goh','Cabin Crew','Singapore Airlines','2025-07-04 23:04:36','2025-07-04 23:04:36'),(14,'Brenda Lau','Cabin Crew','Scoot','2025-07-04 23:04:36','2025-07-04 23:04:36'),(15,'Cedric Ho','Cabin Crew','Malaysia Airlines','2025-07-04 23:04:36','2025-07-04 23:04:36'),(16,'Daphne Sim','Cabin Crew','Cathay Pacific','2025-07-04 23:04:36','2025-07-04 23:04:36'),(17,'Ethan Yeo','Cabin Crew','Emirates','2025-07-04 23:04:36','2025-07-04 23:04:36'),(18,'Fiona Chen','Cabin Crew','Garuda Indonesia','2025-07-04 23:04:36','2025-07-04 23:04:36'),(19,'Gavin Low','Cabin Crew','Singapore Airlines','2025-07-04 23:04:36','2025-07-04 23:04:36'),(20,'Hannah Yap','Cabin Crew','Qantas','2025-07-04 23:04:36','2025-07-04 23:04:36');
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flightcrew`
--

DROP TABLE IF EXISTS `flightcrew`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flightcrew` (
  `FlightID` int NOT NULL,
  `EmployeeID` int NOT NULL,
  `Role` varchar(30) DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`FlightID`,`EmployeeID`),
  KEY `EmployeeID_idx` (`EmployeeID`),
  CONSTRAINT `fk_FlightCrew_EmployeeID` FOREIGN KEY (`EmployeeID`) REFERENCES `employees` (`EmployeeID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_FlightCrew_FlightID` FOREIGN KEY (`FlightID`) REFERENCES `flights` (`FlightID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flightcrew`
--

LOCK TABLES `flightcrew` WRITE;
/*!40000 ALTER TABLE `flightcrew` DISABLE KEYS */;
INSERT INTO `flightcrew` VALUES (1,1,'Senior Captain','2025-07-04 23:04:36','2025-07-05 16:04:02'),(1,2,'Captain','2025-07-05 13:43:07','2025-07-05 13:43:07'),(1,3,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(1,5,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(1,6,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(2,2,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(2,3,'Cabin Crew','2025-07-05 14:03:22','2025-07-05 14:03:22'),(2,4,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(2,7,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(2,8,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(3,1,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(3,9,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(3,10,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(3,14,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(4,4,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(4,11,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(4,12,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(4,15,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(5,1,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(5,3,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(5,5,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(5,6,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(6,2,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(6,7,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(6,8,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(6,14,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(7,3,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(7,9,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(7,10,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(7,15,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(8,2,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(8,4,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(8,11,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(8,12,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(9,1,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(9,5,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(9,6,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(9,14,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(10,2,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(10,4,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(10,7,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(10,8,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(11,3,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(11,9,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(11,10,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(11,15,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(12,2,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(12,11,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(12,12,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(12,14,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(13,1,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(13,3,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(13,5,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(13,6,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(14,2,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(14,4,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(14,7,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(14,8,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(15,9,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(15,10,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(15,14,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(15,15,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(16,2,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(16,4,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(16,11,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(16,12,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(17,1,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(17,5,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(17,6,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(17,14,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(18,3,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(18,7,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(18,8,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(18,15,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(19,2,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(19,9,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(19,10,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(19,14,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(20,4,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(20,11,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(20,12,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(20,15,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(21,1,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36'),(21,3,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(21,5,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(21,6,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(22,7,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(22,8,'Cabin Crew','2025-07-04 23:04:36','2025-07-04 23:04:36'),(22,14,'First Officer','2025-07-04 23:04:36','2025-07-04 23:04:36'),(22,15,'Captain','2025-07-04 23:04:36','2025-07-04 23:04:36');
/*!40000 ALTER TABLE `flightcrew` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flights`
--

DROP TABLE IF EXISTS `flights`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flights` (
  `FlightID` int NOT NULL AUTO_INCREMENT,
  `FlightNumber` varchar(10) NOT NULL,
  `AircraftID` int NOT NULL,
  `ScheduledDate` date NOT NULL,
  `FlightStatus` varchar(20) NOT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`FlightID`),
  KEY `AircraftID_idx` (`AircraftID`),
  CONSTRAINT `fk_Flights_AircraftID` FOREIGN KEY (`AircraftID`) REFERENCES `planes` (`AircraftID`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flights`
--

LOCK TABLES `flights` WRITE;
/*!40000 ALTER TABLE `flights` DISABLE KEYS */;
INSERT INTO `flights` VALUES (1,'SQ221',1,'2025-07-01','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(2,'SQ232',1,'2025-07-02','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(3,'SQ322',2,'2025-07-01','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(4,'SQ317',2,'2025-07-02','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(5,'SQ638',3,'2025-07-01','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(6,'SQ631',3,'2025-07-02','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(7,'TR105',4,'2025-07-01','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(8,'TR106',4,'2025-07-01','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(9,'TR808',5,'2025-07-01','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(10,'TR809',5,'2025-07-02','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(11,'3K207',6,'2025-07-01','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(12,'3K208',6,'2025-07-02','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(13,'MH602',7,'2025-07-01','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(14,'MH603',7,'2025-07-02','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(15,'CX714',8,'2025-07-01','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(16,'CX715',8,'2025-07-02','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(17,'EK355',9,'2025-07-01','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(18,'EK356',9,'2025-07-02','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(19,'GA835',10,'2025-07-01','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(20,'GA836',10,'2025-07-02','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(21,'QF82',11,'2025-07-01','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36'),(22,'QF81',11,'2025-07-02','Scheduled','2025-07-04 23:04:36','2025-07-04 23:04:36');
/*!40000 ALTER TABLE `flights` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `passengers`
--

DROP TABLE IF EXISTS `passengers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `passengers` (
  `PassengerID` int NOT NULL AUTO_INCREMENT,
  `PassengerName` varchar(45) NOT NULL,
  `PassportNumber` varchar(40) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Dietary` varchar(30) DEFAULT NULL,
  `MedicalIssues` varchar(45) DEFAULT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`PassengerID`),
  UNIQUE KEY `ContactEmail_UNIQUE` (`Email`),
  UNIQUE KEY `PassportNumber_UNIQUE` (`PassportNumber`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `passengers`
--

LOCK TABLES `passengers` WRITE;
/*!40000 ALTER TABLE `passengers` DISABLE KEYS */;
INSERT INTO `passengers` VALUES (1,'Alex Lee','PAX00001','alex.tan@gmail.com','Vegan','Dead','2025-07-04 23:04:36','2025-08-05 13:44:07'),(2,'Grace Lee','PAX00002','grace.lim@example.com','Vegan',NULL,'2025-07-04 23:04:36','2025-07-10 21:44:44'),(3,'David Lee','PAX00003','david.lee@example.com','None','Peanut Allergy','2025-07-04 23:04:36','2025-07-04 23:04:36'),(4,'Sarah Ng','PAX00004','sarah.ng@example.com','Vegetarian','Asthma','2025-07-04 23:04:36','2025-07-04 23:04:36'),(5,'Michael Chan','PAX00005','michael.chan@example.com','None','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(6,'Wei Ling','PAX00006','wei.ling@example.com','Halal','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(7,'Jonathan Cheong','PAX00007','jon.cheong@example.com','None','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(8,'Emma Lau','PAX00008','emma.lau@example.com','Gluten-Free','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(9,'Nurul Aisha','PAX00009','nurul.aisha@example.com','Halal','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(10,'Kenneth Wong','PAX00010','ken.wong@example.com','None','Hypertension','2025-07-04 23:04:36','2025-07-04 23:04:36'),(11,'Rachel Goh','PAX00011','rachel.goh@example.com','Vegetarian','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(12,'Marcus Teo','PAX00012','marcus.teo@example.com','None','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(13,'Li Wei','PAX00013','li.wei@example.com','None','Diabetes','2025-07-04 23:04:36','2025-07-04 23:04:36'),(14,'Susan Lau','PAX00014','susan.lau@example.com','None','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(15,'Daniel Ng','PAX00015','daniel.ng@example.com','Kosher','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(16,'Priya Menon','PAX00016','priya.menon@example.com','Vegetarian','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(17,'Abdul Rahman','PAX00017','abdul.rahman@example.com','Halal','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(18,'Mei Xiang','PAX00018','mei.xiang@example.com','None','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(19,'Hiroshi Sato','PAX00019','hiroshi.sato@example.com','None','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(20,'Emily Smith','PAX00020','emily.smith@example.com','None','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(21,'Oliver Brown','PAX00021','oliver.brown@example.com','None','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(22,'Fatimah Abdullah','PAX00022','fatimah.abd@example.com','Halal','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(23,'Henry Tan','PAX00023','henry.tan@example.com','None','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(24,'Olivia Ong','PAX00024','olivia.ong@example.com','Vegetarian','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(25,'Andrew Lim','PAX00025','andrew.lim@example.com','None','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(26,'Sophia Tan','PAX00026','sophia.tan@example.com','None','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(27,'Lucas Smith','PAX00027','lucas.smith@example.com','None','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(28,'Chloe Lee','PAX00028','chloe.lee@example.com','None','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(29,'Ethan Wong','PAX00029','ethan.wong@example.com','None','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(30,'Ava Chen','PAX00030','ava.chen@example.com','None','None','2025-07-04 23:04:36','2025-07-04 23:04:36'),(31,'Steven Lim','P1231231','steven_lim@gmail.com',NULL,NULL,'2025-08-05 13:31:25','2025-08-05 13:43:08');
/*!40000 ALTER TABLE `passengers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `planes`
--

DROP TABLE IF EXISTS `planes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `planes` (
  `AircraftID` int NOT NULL AUTO_INCREMENT,
  `TailNumber` varchar(10) NOT NULL,
  `AirlineName` varchar(45) NOT NULL,
  `CallSign` varchar(10) NOT NULL,
  `AircraftType` varchar(45) NOT NULL,
  `IATA_Code` char(3) NOT NULL,
  `ICAO_Code` char(4) NOT NULL,
  `SeatCapacity` int NOT NULL,
  `Range_km` int DEFAULT NULL,
  `PlaneStatus` varchar(20) NOT NULL,
  `BaseAirportCode` char(3) NOT NULL,
  `CreatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`AircraftID`),
  KEY `BaseAirportCode_idx` (`BaseAirportCode`),
  CONSTRAINT `fk_Planes_BaseAirportCode` FOREIGN KEY (`BaseAirportCode`) REFERENCES `airports` (`AirportCode`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `planes`
--

LOCK TABLES `planes` WRITE;
/*!40000 ALTER TABLE `planes` DISABLE KEYS */;
INSERT INTO `planes` VALUES (1,'dsf','asd','asd','asd','asd','asdd',123,123,'123','KUL','2025-07-04 23:04:36','2025-08-01 10:52:29'),(2,'9V-SWV','Singapore Airlines','SIA','Boeing 777-300ER','77W','B77W',264,13650,'Active','SIN','2025-07-04 23:04:36','2025-07-04 23:04:36'),(3,'9V-SHH','Singapore Airlines','SIA','Airbus A350-941','359','A359',253,15000,'Active','SIN','2025-07-04 23:04:36','2025-07-04 23:04:36'),(4,'9V-TRU','Scoot','TGW','Airbus A320-232','320','A320',180,5700,'Active','SIN','2025-07-04 23:04:36','2025-07-04 23:04:36'),(5,'9V-OJE','Scoot','TGW','Boeing 787-9','789','B789',375,14140,'Active','SIN','2025-07-04 23:04:36','2025-07-04 23:04:36'),(6,'9V-JSE','Jetstar Asia','JSA','Airbus A320-232','320','A320',180,5700,'Active','SIN','2025-07-04 23:04:36','2025-07-04 23:04:36'),(7,'9M-MTB','Malaysia Airlines','MAS','Airbus A330-323','333','A333',290,11760,'Active','KUL','2025-07-04 23:04:36','2025-07-04 23:04:36'),(8,'B-HNL','Cathay Pacific','CPA','Boeing 777-300','773','B773',368,11135,'Active','HKG','2025-07-04 23:04:36','2025-07-04 23:04:36'),(9,'A6-EDY','Emirates','UAE','Airbus A380-861','388','A388',517,15200,'Active','DXB','2025-07-04 23:04:36','2025-07-04 23:04:36'),(10,'PK-GPU','Garuda Indonesia','GIA','Airbus A330-343','333','A333',287,11760,'Active','CGK','2025-07-04 23:04:36','2025-07-04 23:04:36'),(11,'VH-QPJ','Qantas','QFA','Airbus A330-303','333','A333',297,11760,'Active','SYD','2025-07-04 23:04:36','2025-07-04 23:04:36');
/*!40000 ALTER TABLE `planes` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-16 13:43:25
