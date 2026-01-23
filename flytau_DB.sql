CREATE DATABASE  IF NOT EXISTS `flytau` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `flytau`;
-- MySQL dump 10.13  Distrib 8.0.44, for macos15 (arm64)
--
-- Host: localhost    Database: flytau
-- ------------------------------------------------------
-- Server version	9.5.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ 'c5dea392-ebb0-11f0-a29c-9ffb0d4e60f8:1-437';

--
-- Table structure for table `airports`
--

DROP TABLE IF EXISTS `airports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `airports` (
  `airport_code` char(3) NOT NULL,
  `airport_name` varchar(45) NOT NULL,
  `city` varchar(45) NOT NULL,
  `country` varchar(45) NOT NULL,
  PRIMARY KEY (`airport_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `airports`
--

LOCK TABLES `airports` WRITE;
/*!40000 ALTER TABLE `airports` DISABLE KEYS */;
INSERT INTO `airports` VALUES ('AMS','Schiphol','Amsterdam','Netherlands'),('ATH','Eleftherios Venizelos','Athens','Greece'),('BER','Brandenburg','Berlin','Germany'),('CAI','Cairo Intl','Cairo','Egypt'),('CDG','Charles de Gaulle','Paris','France'),('FCO','Fiumicino','Rome','Italy'),('JFK','John F. Kennedy','New York','USA'),('LHR','Heathrow','London','UK'),('NRT','Narita','Tokyo','Japan'),('TLV','Ben Gurion','Tel Aviv','Israel');
/*!40000 ALTER TABLE `airports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings` (
  `id_booking` int NOT NULL,
  `booking_date` date NOT NULL,
  `status` enum('Confirmed','Completed','Cancelled_Client','Cancelled_System') NOT NULL,
  `customers_email` varchar(45) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `registered_email` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id_booking`),
  KEY `fk_bookings_customers1_idx` (`customers_email`),
  KEY `fk_bookings_registered_customers1_idx` (`registered_email`),
  CONSTRAINT `fk_bookings_customers1` FOREIGN KEY (`customers_email`) REFERENCES `customers` (`email`),
  CONSTRAINT `fk_bookings_registered_customers1` FOREIGN KEY (`registered_email`) REFERENCES `registered_customers` (`customers_email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
INSERT INTO `bookings` VALUES (1001,'2026-01-22','Confirmed','elikop@gmail.com',1150.00,NULL),(1002,'2026-01-22','Confirmed','elikop@gmail.com',1150.00,NULL),(1003,'2026-01-22','Confirmed','noa12@gmail.com',5200.00,'noa12@gmail.com'),(1004,'2026-01-22','Confirmed','noa12@gmail.com',1000.00,'noa12@gmail.com'),(1005,'2026-01-22','Confirmed','beriza34@gmail.com',1610.00,NULL),(1006,'2026-01-22','Cancelled_Client','noa12@gmail.com',92.00,'noa12@gmail.com'),(1007,'2026-01-22','Confirmed','bobsfog@gmail.com',2400.00,'bobsfog@gmail.com'),(1008,'2026-01-22','Confirmed','bobsfog@gmail.com',2400.00,'bobsfog@gmail.com'),(1009,'2026-01-22','Confirmed','elikop@gmail.com',6150.00,NULL),(1010,'2026-01-22','Cancelled_System','bobsfog@gmail.com',1890.00,'bobsfog@gmail.com'),(2001,'2025-10-01','Completed','amit.cohen@gmail.com',2500.00,'amit.cohen@gmail.com'),(2002,'2025-10-05','Completed','yossi.mizrahi@gmail.com',2200.00,'yossi.mizrahi@gmail.com'),(2003,'2025-10-02','Cancelled_Client','shira.levy@gmail.com',0.00,'shira.levy@gmail.com'),(2004,'2025-10-06','Cancelled_Client','amit.cohen@gmail.com',0.00,'amit.cohen@gmail.com'),(2013,'2026-01-02','Completed','noa.alon@gmail.com',400.00,'noa.alon@gmail.com'),(2014,'2026-01-02','Completed','noa.alon@gmail.com',400.00,'noa.alon@gmail.com'),(2015,'2026-01-12','Completed','david.katz@gmail.com',310.00,'david.katz@gmail.com'),(2016,'2026-01-13','Completed','yossi.mizrahi@gmail.com',320.00,'yossi.mizrahi@gmail.com'),(2017,'2026-01-03','Completed','amit.cohen@gmail.com',2600.00,'amit.cohen@gmail.com'),(2018,'2026-01-22','Confirmed','yael35@gmail.com',575.00,NULL),(2019,'2026-01-22','Confirmed','yael35@gmail.com',575.00,NULL),(2020,'2026-01-22','Cancelled_Client','nivi.davidyan@gmail.com',80.00,NULL),(2021,'2026-01-22','Cancelled_Client','nivi.davidyan@gmail.com',80.00,NULL);
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `classes`
--

DROP TABLE IF EXISTS `classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `classes` (
  `class_type` enum('Economy','Business') NOT NULL,
  `num_rows` int NOT NULL,
  `num_cols` int NOT NULL,
  `id_plane` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`class_type`,`id_plane`),
  KEY `fk_classes_planes1_idx` (`id_plane`),
  CONSTRAINT `fk_classes_planes1` FOREIGN KEY (`id_plane`) REFERENCES `planes` (`id_plane`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `classes`
--

LOCK TABLES `classes` WRITE;
/*!40000 ALTER TABLE `classes` DISABLE KEYS */;
INSERT INTO `classes` VALUES ('Economy',35,6,'P-A-223'),('Economy',45,9,'P-A-556'),('Economy',30,6,'P-B-636'),('Economy',40,9,'P-B-898'),('Economy',30,6,'P-D-427'),('Economy',45,10,'P-D-705'),('Business',9,6,'P-A-556'),('Business',12,6,'P-B-898'),('Business',10,6,'P-D-705');
/*!40000 ALTER TABLE `classes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `email` varchar(45) NOT NULL,
  `first_name_eng` varchar(45) NOT NULL,
  `last_name_eng` varchar(45) NOT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES ('amit.cohen@gmail.com','Amit','Cohen'),('beriza34@gmail.com','Beri','Zakala'),('bobsfog@gmail.com','bob','sfog'),('david.katz@gmail.com','David','Katz'),('elikop@gmail.com','Eli','Kopter'),('maya.bar@gmail.com','Maya','Bar'),('nivi.davidyan@gmail.com','Nivi','Davidyan'),('noa.alon@gmail.com','Noa','Alon'),('noa12@gmail.com','noa','cohen'),('ronen.tal@gmail.com','Ronen','Tal'),('shira.levy@gmail.com','Shira','Levy'),('yael35@gmail.com','yael','tolker'),('yossi.mizrahi@gmail.com','Yossi','Mizrahi');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flight_attendants`
--

DROP TABLE IF EXISTS `flight_attendants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flight_attendants` (
  `id_worker` int NOT NULL,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `start_date` date NOT NULL,
  `city` varchar(45) DEFAULT NULL,
  `street` varchar(45) DEFAULT NULL,
  `house_number` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `long_flights` tinyint NOT NULL,
  `phone_number` varchar(45) NOT NULL,
  PRIMARY KEY (`id_worker`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flight_attendants`
--

LOCK TABLES `flight_attendants` WRITE;
/*!40000 ALTER TABLE `flight_attendants` DISABLE KEYS */;
INSERT INTO `flight_attendants` VALUES (301,'גלית','גוטמן','2020-01-01','תל אביב','דיזנגוף','50',1,'0541000001'),(302,'בר','רפאלי','2020-01-02','פתח תקווה','זבוטינסקי','30',1,'0541000002'),(303,'רותם','סלע','2020-01-03','רעננה','אחוזה','101',1,'0541000003'),(304,'אסי','עזר','2020-01-04','כפר סבא','ויצמן','20',0,'0541000004'),(305,'אילנית','לוי','2020-01-05','רחובות','הרצל','150',0,'0541000005'),(306,'מירי','בונה','2020-01-06','אשדוד','העצמאות','12',1,'0541000006'),(307,'דנה','אינטר','2020-01-07','באר שבע','רגר','88',1,'0541000007'),(308,'שירי','מימון','2020-01-08','חדרה','הנשיא','4',0,'0541000008'),(309,'רן','דנקר','2020-01-09','בת ים','בלפור','19',1,'0541000009'),(310,'הראל','סקעת','2020-01-10','חולון','אילת','6',0,'0541000010'),(311,'נינט','טייב','2021-01-01','תל אביב','אבן גבירול','70',1,'0541000011'),(312,'עדן','בן זקן','2021-01-02','רמת השרון','אוסישקין','5',1,'0541000012'),(313,'אנה','זק','2021-01-03','הוד השרון','מגדיאל','33',0,'0541000013'),(314,'אלה','לי','2021-01-04','רמת גן','אבא הלל','14',0,'0541000014'),(315,'מרגי','יהונתן','2021-01-05','גבעתיים','כצנלסון','90',1,'0541000015'),(316,'סטפן','לגר','2021-01-06','מודיעין','עמק החולה','2',1,'0541000016'),(317,'ואלרי','חמאתי','2021-01-07','ראש העין','שבזי','11',0,'0541000017'),(318,'תמיר','גרינברג','2021-01-08','לוד','החלוץ','5',0,'0541000018'),(319,'רביד','פלוטניק','2021-01-09','עכו','בן עמי','22',1,'0541000019'),(320,'טונה','איתי','2021-01-10','נהריה','הגעתון','8',1,'0541000020'),(321,'גל','גדות','2018-01-01','ראש העין','שבזי','10',1,'0551231234'),(322,'יהודה','לוי','2019-05-05','תל אביב','שינקין','22',1,'0532342345'),(323,'ניב','סולטן','2020-03-12','ירושלים','הרצל','5',0,'0503453456'),(324,'אסי','כהן','2017-07-20','גבעתיים','רמבם','8',0,'0584564567'),(325,'עלמה','זק','2016-11-11','רמת השרון','סוקולוב','90',1,'0545675678'),(326,'שחר','חסון','2021-04-01','חולון','אילת','4',1,'0536786789'),(327,'מגי','אזרזר','2020-09-15','נתניה','העצמאות','12',0,'0507897890'),(328,'עמוס','תמם','2019-02-28','רמלה','הרצל','30',1,'0558908901'),(329,'נועה','קולר','2021-08-08','פתח תקווה','רוטשילד','6',0,'0549019012'),(330,'ציון','ברוך','2018-12-12','תל אביב','פלורנטין','1',0,'0530120123'),(331,'שלום','מיכאלשווילי','2019-06-30','רמת גן','ביאליק','77',1,'0581234567'),(332,'אלי','פיניש','2020-01-20','נתניה','פולג','50',1,'0502345678'),(333,'מריאנו','אידלמן','2017-03-03','כפר סבא','ויצמן','19',1,'0553456789'),(334,'עדי','אשכנזי','2021-10-10','הוד השרון','הבנים','2',0,'0544567890'),(335,'ליאור','שליין','2019-11-25','תל אביב','אבן גבירול','101',0,'0535678901');
/*!40000 ALTER TABLE `flight_attendants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flight_attendants_in_flights`
--

DROP TABLE IF EXISTS `flight_attendants_in_flights`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flight_attendants_in_flights` (
  `id_worker` int NOT NULL,
  `id_flight` int NOT NULL,
  PRIMARY KEY (`id_worker`,`id_flight`),
  KEY `fk_flight_attendants_has_flights_flights1_idx` (`id_flight`),
  KEY `fk_flight_attendants_has_flights_flight_attendants1_idx` (`id_worker`),
  CONSTRAINT `fk_flight_attendants_has_flights_flight_attendants1` FOREIGN KEY (`id_worker`) REFERENCES `flight_attendants` (`id_worker`),
  CONSTRAINT `fk_flight_attendants_has_flights_flights1` FOREIGN KEY (`id_flight`) REFERENCES `flights` (`id_flight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flight_attendants_in_flights`
--

LOCK TABLES `flight_attendants_in_flights` WRITE;
/*!40000 ALTER TABLE `flight_attendants_in_flights` DISABLE KEYS */;
INSERT INTO `flight_attendants_in_flights` VALUES (304,129),(305,129),(308,129),(304,130),(305,130),(308,130),(301,131),(302,131),(303,131),(306,131),(307,131),(309,131),(301,132),(302,132),(303,132),(306,132),(307,132),(309,132),(330,133),(334,133),(335,133),(330,134),(334,134),(335,134),(304,135),(305,135),(306,135),(308,135),(309,135),(310,135),(329,136),(330,136),(331,136),(319,137),(320,137),(321,137),(301,201),(301,202),(302,203),(302,204),(327,205),(327,206),(301,207),(301,208),(301,209),(301,210),(302,211),(302,212),(301,213),(301,214),(302,215),(302,216),(310,217),(313,217),(314,217);
/*!40000 ALTER TABLE `flight_attendants_in_flights` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flight_pricing`
--

DROP TABLE IF EXISTS `flight_pricing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flight_pricing` (
  `price` decimal(10,2) NOT NULL,
  `id_flight` int NOT NULL,
  `class_type` enum('Economy','Business') NOT NULL,
  PRIMARY KEY (`id_flight`,`class_type`),
  CONSTRAINT `fk_flight_pricing_flights1` FOREIGN KEY (`id_flight`) REFERENCES `flights` (`id_flight`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flight_pricing`
--

LOCK TABLES `flight_pricing` WRITE;
/*!40000 ALTER TABLE `flight_pricing` DISABLE KEYS */;
INSERT INTO `flight_pricing` VALUES (350.00,129,'Economy'),(450.00,130,'Economy'),(800.00,131,'Economy'),(1200.00,131,'Business'),(600.00,132,'Economy'),(850.00,132,'Business'),(200.00,133,'Economy'),(375.00,134,'Economy'),(200.00,135,'Economy'),(450.00,135,'Business'),(230.00,136,'Economy'),(210.00,137,'Economy'),(800.00,201,'Economy'),(2500.00,201,'Business'),(600.00,203,'Economy'),(2200.00,203,'Business'),(150.00,205,'Economy'),(800.00,207,'Economy'),(2000.00,207,'Business'),(400.00,209,'Economy'),(1500.00,209,'Business'),(300.00,211,'Economy'),(1200.00,211,'Business'),(400.00,213,'Economy'),(2600.00,213,'Business'),(310.00,215,'Economy'),(1200.00,215,'Business'),(270.00,217,'Economy');
/*!40000 ALTER TABLE `flight_pricing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flights`
--

DROP TABLE IF EXISTS `flights`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flights` (
  `id_flight` int NOT NULL AUTO_INCREMENT,
  `departure_time` datetime NOT NULL,
  `flight_status` enum('Scheduled','Completed','Cancelled') NOT NULL,
  `id_route` int NOT NULL,
  `id_plane` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `managers_id_worker` int NOT NULL,
  PRIMARY KEY (`id_flight`),
  KEY `fk_flights_routes_idx` (`id_route`),
  KEY `fk_flights_planes1_idx` (`id_plane`),
  KEY `fk_flights_managers1_idx` (`managers_id_worker`),
  CONSTRAINT `fk_flights_managers1` FOREIGN KEY (`managers_id_worker`) REFERENCES `managers` (`id_worker`),
  CONSTRAINT `fk_flights_planes1` FOREIGN KEY (`id_plane`) REFERENCES `planes` (`id_plane`),
  CONSTRAINT `fk_flights_routes` FOREIGN KEY (`id_route`) REFERENCES `routes` (`id_route`)
) ENGINE=InnoDB AUTO_INCREMENT=218 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flights`
--

LOCK TABLES `flights` WRITE;
/*!40000 ALTER TABLE `flights` DISABLE KEYS */;
INSERT INTO `flights` VALUES (129,'2026-04-19 07:35:00','Scheduled',52,'P-D-427',101),(130,'2026-04-26 19:00:00','Scheduled',69,'P-D-427',101),(131,'2026-07-15 04:00:00','Scheduled',56,'P-B-898',101),(132,'2026-07-18 21:00:00','Scheduled',110,'P-B-898',101),(133,'2026-04-19 14:00:00','Scheduled',52,'P-B-636',102),(134,'2026-04-26 16:00:00','Scheduled',69,'P-B-636',102),(135,'2026-03-17 11:00:00','Cancelled',54,'P-A-556',102),(136,'2026-02-10 16:00:00','Scheduled',51,'P-D-427',102),(137,'2026-02-18 17:00:00','Cancelled',53,'P-B-636',101),(201,'2025-10-15 08:00:00','Completed',56,'P-B-898',101),(202,'2025-10-18 10:00:00','Completed',105,'P-B-898',101),(203,'2025-10-20 10:00:00','Completed',58,'P-A-556',101),(204,'2025-10-22 14:00:00','Completed',123,'P-A-556',101),(205,'2025-11-10 09:00:00','Completed',54,'P-D-427',102),(206,'2025-11-12 12:00:00','Completed',87,'P-D-427',102),(207,'2025-11-15 14:00:00','Completed',57,'P-B-898',101),(208,'2025-11-18 16:00:00','Completed',114,'P-B-898',101),(209,'2025-12-12 08:00:00','Completed',56,'P-B-898',101),(210,'2025-12-15 20:00:00','Completed',105,'P-B-898',101),(211,'2025-12-20 16:00:00','Completed',51,'P-A-556',102),(212,'2025-12-23 10:00:00','Completed',60,'P-A-556',102),(213,'2026-01-05 23:00:00','Completed',55,'P-B-898',101),(214,'2026-01-12 12:00:00','Completed',96,'P-B-898',101),(215,'2026-01-15 10:00:00','Completed',51,'P-A-556',102),(216,'2026-01-18 15:00:00','Completed',60,'P-A-556',102),(217,'2026-01-23 12:00:00','Scheduled',57,'P-A-223',101);
/*!40000 ALTER TABLE `flights` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guest_customers`
--

DROP TABLE IF EXISTS `guest_customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `guest_customers` (
  `customers_email` varchar(45) NOT NULL,
  PRIMARY KEY (`customers_email`),
  CONSTRAINT `fk_guest_customers_customers1` FOREIGN KEY (`customers_email`) REFERENCES `customers` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guest_customers`
--

LOCK TABLES `guest_customers` WRITE;
/*!40000 ALTER TABLE `guest_customers` DISABLE KEYS */;
INSERT INTO `guest_customers` VALUES ('beriza34@gmail.com'),('elikop@gmail.com'),('nivi.davidyan@gmail.com'),('ronen.tal@gmail.com'),('yael35@gmail.com');
/*!40000 ALTER TABLE `guest_customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `managers`
--

DROP TABLE IF EXISTS `managers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `managers` (
  `id_worker` int NOT NULL,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `start_date` date NOT NULL,
  `city` varchar(45) DEFAULT NULL,
  `street` varchar(45) DEFAULT NULL,
  `house_number` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `password` varchar(45) NOT NULL,
  `phone_number` varchar(45) NOT NULL,
  PRIMARY KEY (`id_worker`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `managers`
--

LOCK TABLES `managers` WRITE;
/*!40000 ALTER TABLE `managers` DISABLE KEYS */;
INSERT INTO `managers` VALUES (101,'דוד','כהן','2010-01-01','תל אביב','רוטשילד','10','admin1','050-1111111'),(102,'שרה','לוי','2012-05-05','רמת גן','ביאליק','5','admin2','050-2222222'),(103,'משה','ישראלי','2015-08-20','גבעתיים','ויצמן','12','admin3','050-3333333'),(104,'רחלי','אדרי','2018-02-15','חולון','סוקולוב','8','admin4','050-4444444');
/*!40000 ALTER TABLE `managers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `phone_numbers`
--

DROP TABLE IF EXISTS `phone_numbers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `phone_numbers` (
  `phone_number` varchar(45) NOT NULL,
  `customers_email` varchar(45) NOT NULL,
  PRIMARY KEY (`phone_number`,`customers_email`),
  KEY `fk_phone_numbers_customers1_idx` (`customers_email`),
  CONSTRAINT `fk_phone_numbers_customers1` FOREIGN KEY (`customers_email`) REFERENCES `customers` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phone_numbers`
--

LOCK TABLES `phone_numbers` WRITE;
/*!40000 ALTER TABLE `phone_numbers` DISABLE KEYS */;
INSERT INTO `phone_numbers` VALUES ('050-1234567','amit.cohen@gmail.com'),('05434343434','beriza34@gmail.com'),('0545645645','bobsfog@gmail.com'),('0555546464','bobsfog@gmail.com'),('0565465465','bobsfog@gmail.com'),('055-5678901','david.katz@gmail.com'),('05566776677','elikop@gmail.com'),('05566778899','elikop@gmail.com'),('053-4567890','maya.bar@gmail.com'),('987654876543876','nivi.davidyan@gmail.com'),('058-6789012','noa.alon@gmail.com'),('05211221122','noa12@gmail.com'),('05222112211','noa12@gmail.com'),('050-9999999','ronen.tal@gmail.com'),('052-2345678','shira.levy@gmail.com'),('05435353535','yael35@gmail.com'),('054-3456789','yossi.mizrahi@gmail.com');
/*!40000 ALTER TABLE `phone_numbers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pilots`
--

DROP TABLE IF EXISTS `pilots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pilots` (
  `id_worker` int NOT NULL,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `start_date` date NOT NULL,
  `city` varchar(45) DEFAULT NULL,
  `street` varchar(45) DEFAULT NULL,
  `house_number` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `long_flights` tinyint NOT NULL,
  `phone_number` varchar(45) NOT NULL,
  PRIMARY KEY (`id_worker`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pilots`
--

LOCK TABLES `pilots` WRITE;
/*!40000 ALTER TABLE `pilots` DISABLE KEYS */;
INSERT INTO `pilots` VALUES (201,'ירון','זהבי','2015-01-01','תל אביב','רוטשילד','10',1,'0521000001'),(202,'נועה','קירל','2016-02-01','רמת גן','ביאליק','5',1,'0521000002'),(203,'עידן','רייכל','2017-03-01','גבעתיים','ויצמן','12',0,'0522000003'),(204,'אביב','גפן','2018-04-01','חולון','סוקולוב','8',0,'0521000004'),(205,'אייל','גולן','2019-05-01','ראשון לציון','הרצל','22',1,'0521000005'),(206,'עומר','אדם','2020-06-01','חיפה','הנשיא','100',1,'0521000006'),(207,'קרן','פלס','2021-07-01','ירושלים','יפו','45',1,'0521000007'),(208,'סטטיק','פינצי לב','2022-08-01','אילת','התמרים','3',0,'0521000008'),(209,'נטע','ברזילי','2019-09-01','נתניה','הרצל','14',1,'0521000009'),(210,'רביב','כנר','2020-10-01','הרצליה','הבנים','7',0,'0521000010'),(211,'ניבי','דוידיאן','2018-05-01','תל אביב','ריינס','41',1,'0501112233'),(212,'לירון','לב ארי','2019-03-15','גבעתיים','ויצמן','12',1,'0542223344'),(213,'אופיר','צור','2020-08-20','תל אביב','חיסין','4',1,'0533334455'),(214,'עידן','עמדי','2021-01-10','ירושלים','יפו','88',0,'0554445566'),(215,'יובל','דיין','2021-02-14','אשדוד','הים','2',0,'0585556677'),(216,'חנן','בן ארי','2021-06-01','פרדס חנה','הזית','40',1,'0506667788'),(217,'מירי','מסיקה','2017-11-30','פתח תקווה','ההגנה','15',1,'0547778899'),(218,'עברי','לידר','2016-04-22','תל אביב','רוטשילד','55',1,'0538889900'),(219,'משה','פרץ','2019-09-09','טבריה','הירדן','3',0,'0559990011'),(220,'עדן','חסון','2022-01-01','חדרה','הנשיא','7',1,'0500001122');
/*!40000 ALTER TABLE `pilots` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pilots_in_flights`
--

DROP TABLE IF EXISTS `pilots_in_flights`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pilots_in_flights` (
  `id_worker` int NOT NULL,
  `id_flight` int NOT NULL,
  PRIMARY KEY (`id_worker`,`id_flight`),
  KEY `fk_pilots_has_flights_flights1_idx` (`id_flight`),
  KEY `fk_pilots_has_flights_pilots1_idx` (`id_worker`),
  CONSTRAINT `fk_pilots_has_flights_flights1` FOREIGN KEY (`id_flight`) REFERENCES `flights` (`id_flight`),
  CONSTRAINT `fk_pilots_has_flights_pilots1` FOREIGN KEY (`id_worker`) REFERENCES `pilots` (`id_worker`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pilots_in_flights`
--

LOCK TABLES `pilots_in_flights` WRITE;
/*!40000 ALTER TABLE `pilots_in_flights` DISABLE KEYS */;
INSERT INTO `pilots_in_flights` VALUES (203,129),(207,129),(203,130),(207,130),(201,131),(202,131),(205,131),(201,132),(202,132),(205,132),(215,133),(219,133),(215,134),(219,134),(203,135),(204,135),(207,135),(203,136),(204,136),(205,137),(206,137),(201,201),(201,202),(205,203),(205,204),(211,205),(211,206),(201,207),(201,208),(201,209),(201,210),(205,211),(205,212),(201,213),(201,214),(205,215),(205,216),(210,217),(214,217);
/*!40000 ALTER TABLE `pilots_in_flights` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `planes`
--

DROP TABLE IF EXISTS `planes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `planes` (
  `id_plane` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `manufacturer` enum('Boeing','Airbus','Dassault') NOT NULL,
  `size` enum('Small','Large') NOT NULL,
  `purchase_date` date DEFAULT NULL,
  PRIMARY KEY (`id_plane`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `planes`
--

LOCK TABLES `planes` WRITE;
/*!40000 ALTER TABLE `planes` DISABLE KEYS */;
INSERT INTO `planes` VALUES ('P-A-223','Airbus','Small','2017-01-05'),('P-A-556','Airbus','Large','2024-01-17'),('P-B-636','Boeing','Small','2019-01-30'),('P-B-898','Boeing','Large','2023-01-04'),('P-D-427','Dassault','Small','2017-01-24'),('P-D-705','Dassault','Large','2016-01-05');
/*!40000 ALTER TABLE `planes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `registered_customers`
--

DROP TABLE IF EXISTS `registered_customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `registered_customers` (
  `password` varchar(45) NOT NULL,
  `birth_date` date NOT NULL,
  `passport` varchar(45) NOT NULL,
  `registration_date` date NOT NULL,
  `customers_email` varchar(45) NOT NULL,
  PRIMARY KEY (`customers_email`),
  CONSTRAINT `fk_registerd_customers_customers1` FOREIGN KEY (`customers_email`) REFERENCES `customers` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registered_customers`
--

LOCK TABLES `registered_customers` WRITE;
/*!40000 ALTER TABLE `registered_customers` DISABLE KEYS */;
INSERT INTO `registered_customers` VALUES ('pass1','1990-01-01','300123123','2025-09-10','amit.cohen@gmail.com'),('456456','1995-07-01','456456BS','2026-01-22','bobsfog@gmail.com'),('pass5','1980-11-30','200333444','2025-12-01','david.katz@gmail.com'),('pass4','1998-02-14','200111222','2025-11-05','maya.bar@gmail.com'),('pass6','1995-07-07','200555666','2026-01-10','noa.alon@gmail.com'),('123123','2007-01-10','11221122','2026-01-22','noa12@gmail.com'),('pass2','1992-05-05','300456456','2025-09-15','shira.levy@gmail.com'),('pass3','1985-08-20','300789789','2025-10-12','yossi.mizrahi@gmail.com');
/*!40000 ALTER TABLE `registered_customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `routes`
--

DROP TABLE IF EXISTS `routes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `routes` (
  `id_route` int NOT NULL AUTO_INCREMENT,
  `duration` time NOT NULL,
  `origin_code` char(3) NOT NULL,
  `destination_code` char(3) NOT NULL,
  PRIMARY KEY (`id_route`),
  KEY `fk_routes_airports1_idx` (`origin_code`),
  KEY `fk_routes_airports2_idx` (`destination_code`),
  CONSTRAINT `fk_routes_airports1` FOREIGN KEY (`origin_code`) REFERENCES `airports` (`airport_code`),
  CONSTRAINT `fk_routes_airports2` FOREIGN KEY (`destination_code`) REFERENCES `airports` (`airport_code`)
) ENGINE=InnoDB AUTO_INCREMENT=141 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `routes`
--

LOCK TABLES `routes` WRITE;
/*!40000 ALTER TABLE `routes` DISABLE KEYS */;
INSERT INTO `routes` VALUES (51,'04:30:00','TLV','AMS'),(52,'04:30:00','TLV','BER'),(53,'01:30:00','TLV','CAI'),(54,'02:10:00','TLV','ATH'),(55,'11:30:00','TLV','NRT'),(56,'11:00:00','TLV','JFK'),(57,'05:00:00','TLV','LHR'),(58,'04:30:00','TLV','CDG'),(59,'03:45:00','TLV','FCO'),(60,'04:30:00','AMS','TLV'),(61,'01:15:00','AMS','BER'),(62,'04:30:00','AMS','CAI'),(63,'03:30:00','AMS','ATH'),(64,'11:30:00','AMS','NRT'),(65,'08:00:00','AMS','JFK'),(66,'01:10:00','AMS','LHR'),(67,'01:15:00','AMS','CDG'),(68,'02:10:00','AMS','FCO'),(69,'04:00:00','BER','TLV'),(70,'01:15:00','BER','AMS'),(71,'04:00:00','BER','CAI'),(72,'02:45:00','BER','ATH'),(73,'11:00:00','BER','NRT'),(74,'08:30:00','BER','JFK'),(75,'01:50:00','BER','LHR'),(76,'01:45:00','BER','CDG'),(77,'02:00:00','BER','FCO'),(78,'01:30:00','CAI','TLV'),(79,'04:30:00','CAI','AMS'),(80,'04:00:00','CAI','BER'),(81,'02:00:00','CAI','ATH'),(82,'12:00:00','CAI','NRT'),(83,'11:30:00','CAI','JFK'),(84,'05:10:00','CAI','LHR'),(85,'04:30:00','CAI','CDG'),(86,'03:15:00','CAI','FCO'),(87,'02:00:00','ATH','TLV'),(88,'03:30:00','ATH','AMS'),(89,'02:45:00','ATH','BER'),(90,'02:00:00','ATH','CAI'),(91,'11:30:00','ATH','NRT'),(92,'10:00:00','ATH','JFK'),(93,'03:45:00','ATH','LHR'),(94,'03:15:00','ATH','CDG'),(95,'02:00:00','ATH','FCO'),(96,'11:30:00','NRT','TLV'),(97,'11:30:00','NRT','AMS'),(98,'11:00:00','NRT','BER'),(99,'12:00:00','NRT','CAI'),(100,'11:30:00','NRT','ATH'),(101,'13:00:00','NRT','JFK'),(102,'13:50:00','NRT','LHR'),(103,'12:30:00','NRT','CDG'),(104,'12:45:00','NRT','FCO'),(105,'10:45:00','JFK','TLV'),(106,'07:30:00','JFK','AMS'),(107,'08:00:00','JFK','BER'),(108,'10:30:00','JFK','CAI'),(109,'09:30:00','JFK','ATH'),(110,'14:00:00','JFK','NRT'),(111,'07:00:00','JFK','LHR'),(112,'07:30:00','JFK','CDG'),(113,'08:30:00','JFK','FCO'),(114,'05:00:00','LHR','TLV'),(115,'01:15:00','LHR','AMS'),(116,'01:50:00','LHR','BER'),(117,'05:00:00','LHR','CAI'),(118,'03:40:00','LHR','ATH'),(119,'13:30:00','LHR','NRT'),(120,'07:30:00','LHR','JFK'),(121,'01:15:00','LHR','CDG'),(122,'02:30:00','LHR','FCO'),(123,'04:30:00','CDG','TLV'),(124,'01:15:00','CDG','AMS'),(125,'01:45:00','CDG','BER'),(126,'04:30:00','CDG','CAI'),(127,'03:10:00','CDG','ATH'),(128,'12:30:00','CDG','NRT'),(129,'08:00:00','CDG','JFK'),(130,'01:15:00','CDG','LHR'),(131,'02:05:00','CDG','FCO'),(132,'03:45:00','FCO','TLV'),(133,'02:15:00','FCO','AMS'),(134,'02:00:00','FCO','BER'),(135,'03:15:00','FCO','CAI'),(136,'01:55:00','FCO','ATH'),(137,'12:45:00','FCO','NRT'),(138,'09:00:00','FCO','JFK'),(139,'02:40:00','FCO','LHR'),(140,'02:05:00','FCO','CDG');
/*!40000 ALTER TABLE `routes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seats`
--

DROP TABLE IF EXISTS `seats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seats` (
  `row_number` int NOT NULL,
  `seat_letter` char(1) NOT NULL,
  `class_type` enum('Economy','Business') NOT NULL,
  `id_plane` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  PRIMARY KEY (`row_number`,`class_type`,`id_plane`,`seat_letter`),
  KEY `fk_seats_classes1_idx` (`class_type`,`id_plane`),
  CONSTRAINT `fk_seats_classes1` FOREIGN KEY (`class_type`, `id_plane`) REFERENCES `classes` (`class_type`, `id_plane`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seats`
--

LOCK TABLES `seats` WRITE;
/*!40000 ALTER TABLE `seats` DISABLE KEYS */;
INSERT INTO `seats` VALUES (1,'A','Economy','P-A-223'),(1,'B','Economy','P-A-223'),(1,'C','Economy','P-A-223'),(1,'D','Economy','P-A-223'),(1,'E','Economy','P-A-223'),(1,'F','Economy','P-A-223'),(2,'A','Economy','P-A-223'),(2,'B','Economy','P-A-223'),(2,'C','Economy','P-A-223'),(2,'D','Economy','P-A-223'),(2,'E','Economy','P-A-223'),(2,'F','Economy','P-A-223'),(3,'A','Economy','P-A-223'),(3,'B','Economy','P-A-223'),(3,'C','Economy','P-A-223'),(3,'D','Economy','P-A-223'),(3,'E','Economy','P-A-223'),(3,'F','Economy','P-A-223'),(4,'A','Economy','P-A-223'),(4,'B','Economy','P-A-223'),(4,'C','Economy','P-A-223'),(4,'D','Economy','P-A-223'),(4,'E','Economy','P-A-223'),(4,'F','Economy','P-A-223'),(5,'A','Economy','P-A-223'),(5,'B','Economy','P-A-223'),(5,'C','Economy','P-A-223'),(5,'D','Economy','P-A-223'),(5,'E','Economy','P-A-223'),(5,'F','Economy','P-A-223'),(6,'A','Economy','P-A-223'),(6,'B','Economy','P-A-223'),(6,'C','Economy','P-A-223'),(6,'D','Economy','P-A-223'),(6,'E','Economy','P-A-223'),(6,'F','Economy','P-A-223'),(7,'A','Economy','P-A-223'),(7,'B','Economy','P-A-223'),(7,'C','Economy','P-A-223'),(7,'D','Economy','P-A-223'),(7,'E','Economy','P-A-223'),(7,'F','Economy','P-A-223'),(8,'A','Economy','P-A-223'),(8,'B','Economy','P-A-223'),(8,'C','Economy','P-A-223'),(8,'D','Economy','P-A-223'),(8,'E','Economy','P-A-223'),(8,'F','Economy','P-A-223'),(9,'A','Economy','P-A-223'),(9,'B','Economy','P-A-223'),(9,'C','Economy','P-A-223'),(9,'D','Economy','P-A-223'),(9,'E','Economy','P-A-223'),(9,'F','Economy','P-A-223'),(10,'A','Economy','P-A-223'),(10,'B','Economy','P-A-223'),(10,'C','Economy','P-A-223'),(10,'D','Economy','P-A-223'),(10,'E','Economy','P-A-223'),(10,'F','Economy','P-A-223'),(11,'A','Economy','P-A-223'),(11,'B','Economy','P-A-223'),(11,'C','Economy','P-A-223'),(11,'D','Economy','P-A-223'),(11,'E','Economy','P-A-223'),(11,'F','Economy','P-A-223'),(12,'A','Economy','P-A-223'),(12,'B','Economy','P-A-223'),(12,'C','Economy','P-A-223'),(12,'D','Economy','P-A-223'),(12,'E','Economy','P-A-223'),(12,'F','Economy','P-A-223'),(13,'A','Economy','P-A-223'),(13,'B','Economy','P-A-223'),(13,'C','Economy','P-A-223'),(13,'D','Economy','P-A-223'),(13,'E','Economy','P-A-223'),(13,'F','Economy','P-A-223'),(14,'A','Economy','P-A-223'),(14,'B','Economy','P-A-223'),(14,'C','Economy','P-A-223'),(14,'D','Economy','P-A-223'),(14,'E','Economy','P-A-223'),(14,'F','Economy','P-A-223'),(15,'A','Economy','P-A-223'),(15,'B','Economy','P-A-223'),(15,'C','Economy','P-A-223'),(15,'D','Economy','P-A-223'),(15,'E','Economy','P-A-223'),(15,'F','Economy','P-A-223'),(16,'A','Economy','P-A-223'),(16,'B','Economy','P-A-223'),(16,'C','Economy','P-A-223'),(16,'D','Economy','P-A-223'),(16,'E','Economy','P-A-223'),(16,'F','Economy','P-A-223'),(17,'A','Economy','P-A-223'),(17,'B','Economy','P-A-223'),(17,'C','Economy','P-A-223'),(17,'D','Economy','P-A-223'),(17,'E','Economy','P-A-223'),(17,'F','Economy','P-A-223'),(18,'A','Economy','P-A-223'),(18,'B','Economy','P-A-223'),(18,'C','Economy','P-A-223'),(18,'D','Economy','P-A-223'),(18,'E','Economy','P-A-223'),(18,'F','Economy','P-A-223'),(19,'A','Economy','P-A-223'),(19,'B','Economy','P-A-223'),(19,'C','Economy','P-A-223'),(19,'D','Economy','P-A-223'),(19,'E','Economy','P-A-223'),(19,'F','Economy','P-A-223'),(20,'A','Economy','P-A-223'),(20,'B','Economy','P-A-223'),(20,'C','Economy','P-A-223'),(20,'D','Economy','P-A-223'),(20,'E','Economy','P-A-223'),(20,'F','Economy','P-A-223'),(21,'A','Economy','P-A-223'),(21,'B','Economy','P-A-223'),(21,'C','Economy','P-A-223'),(21,'D','Economy','P-A-223'),(21,'E','Economy','P-A-223'),(21,'F','Economy','P-A-223'),(22,'A','Economy','P-A-223'),(22,'B','Economy','P-A-223'),(22,'C','Economy','P-A-223'),(22,'D','Economy','P-A-223'),(22,'E','Economy','P-A-223'),(22,'F','Economy','P-A-223'),(23,'A','Economy','P-A-223'),(23,'B','Economy','P-A-223'),(23,'C','Economy','P-A-223'),(23,'D','Economy','P-A-223'),(23,'E','Economy','P-A-223'),(23,'F','Economy','P-A-223'),(24,'A','Economy','P-A-223'),(24,'B','Economy','P-A-223'),(24,'C','Economy','P-A-223'),(24,'D','Economy','P-A-223'),(24,'E','Economy','P-A-223'),(24,'F','Economy','P-A-223'),(25,'A','Economy','P-A-223'),(25,'B','Economy','P-A-223'),(25,'C','Economy','P-A-223'),(25,'D','Economy','P-A-223'),(25,'E','Economy','P-A-223'),(25,'F','Economy','P-A-223'),(26,'A','Economy','P-A-223'),(26,'B','Economy','P-A-223'),(26,'C','Economy','P-A-223'),(26,'D','Economy','P-A-223'),(26,'E','Economy','P-A-223'),(26,'F','Economy','P-A-223'),(27,'A','Economy','P-A-223'),(27,'B','Economy','P-A-223'),(27,'C','Economy','P-A-223'),(27,'D','Economy','P-A-223'),(27,'E','Economy','P-A-223'),(27,'F','Economy','P-A-223'),(28,'A','Economy','P-A-223'),(28,'B','Economy','P-A-223'),(28,'C','Economy','P-A-223'),(28,'D','Economy','P-A-223'),(28,'E','Economy','P-A-223'),(28,'F','Economy','P-A-223'),(29,'A','Economy','P-A-223'),(29,'B','Economy','P-A-223'),(29,'C','Economy','P-A-223'),(29,'D','Economy','P-A-223'),(29,'E','Economy','P-A-223'),(29,'F','Economy','P-A-223'),(30,'A','Economy','P-A-223'),(30,'B','Economy','P-A-223'),(30,'C','Economy','P-A-223'),(30,'D','Economy','P-A-223'),(30,'E','Economy','P-A-223'),(30,'F','Economy','P-A-223'),(31,'A','Economy','P-A-223'),(31,'B','Economy','P-A-223'),(31,'C','Economy','P-A-223'),(31,'D','Economy','P-A-223'),(31,'E','Economy','P-A-223'),(31,'F','Economy','P-A-223'),(32,'A','Economy','P-A-223'),(32,'B','Economy','P-A-223'),(32,'C','Economy','P-A-223'),(32,'D','Economy','P-A-223'),(32,'E','Economy','P-A-223'),(32,'F','Economy','P-A-223'),(33,'A','Economy','P-A-223'),(33,'B','Economy','P-A-223'),(33,'C','Economy','P-A-223'),(33,'D','Economy','P-A-223'),(33,'E','Economy','P-A-223'),(33,'F','Economy','P-A-223'),(34,'A','Economy','P-A-223'),(34,'B','Economy','P-A-223'),(34,'C','Economy','P-A-223'),(34,'D','Economy','P-A-223'),(34,'E','Economy','P-A-223'),(34,'F','Economy','P-A-223'),(35,'A','Economy','P-A-223'),(35,'B','Economy','P-A-223'),(35,'C','Economy','P-A-223'),(35,'D','Economy','P-A-223'),(35,'E','Economy','P-A-223'),(35,'F','Economy','P-A-223'),(1,'A','Economy','P-A-556'),(1,'B','Economy','P-A-556'),(1,'C','Economy','P-A-556'),(1,'D','Economy','P-A-556'),(1,'E','Economy','P-A-556'),(1,'F','Economy','P-A-556'),(1,'G','Economy','P-A-556'),(1,'H','Economy','P-A-556'),(1,'I','Economy','P-A-556'),(2,'A','Economy','P-A-556'),(2,'B','Economy','P-A-556'),(2,'C','Economy','P-A-556'),(2,'D','Economy','P-A-556'),(2,'E','Economy','P-A-556'),(2,'F','Economy','P-A-556'),(2,'G','Economy','P-A-556'),(2,'H','Economy','P-A-556'),(2,'I','Economy','P-A-556'),(3,'A','Economy','P-A-556'),(3,'B','Economy','P-A-556'),(3,'C','Economy','P-A-556'),(3,'D','Economy','P-A-556'),(3,'E','Economy','P-A-556'),(3,'F','Economy','P-A-556'),(3,'G','Economy','P-A-556'),(3,'H','Economy','P-A-556'),(3,'I','Economy','P-A-556'),(4,'A','Economy','P-A-556'),(4,'B','Economy','P-A-556'),(4,'C','Economy','P-A-556'),(4,'D','Economy','P-A-556'),(4,'E','Economy','P-A-556'),(4,'F','Economy','P-A-556'),(4,'G','Economy','P-A-556'),(4,'H','Economy','P-A-556'),(4,'I','Economy','P-A-556'),(5,'A','Economy','P-A-556'),(5,'B','Economy','P-A-556'),(5,'C','Economy','P-A-556'),(5,'D','Economy','P-A-556'),(5,'E','Economy','P-A-556'),(5,'F','Economy','P-A-556'),(5,'G','Economy','P-A-556'),(5,'H','Economy','P-A-556'),(5,'I','Economy','P-A-556'),(6,'A','Economy','P-A-556'),(6,'B','Economy','P-A-556'),(6,'C','Economy','P-A-556'),(6,'D','Economy','P-A-556'),(6,'E','Economy','P-A-556'),(6,'F','Economy','P-A-556'),(6,'G','Economy','P-A-556'),(6,'H','Economy','P-A-556'),(6,'I','Economy','P-A-556'),(7,'A','Economy','P-A-556'),(7,'B','Economy','P-A-556'),(7,'C','Economy','P-A-556'),(7,'D','Economy','P-A-556'),(7,'E','Economy','P-A-556'),(7,'F','Economy','P-A-556'),(7,'G','Economy','P-A-556'),(7,'H','Economy','P-A-556'),(7,'I','Economy','P-A-556'),(8,'A','Economy','P-A-556'),(8,'B','Economy','P-A-556'),(8,'C','Economy','P-A-556'),(8,'D','Economy','P-A-556'),(8,'E','Economy','P-A-556'),(8,'F','Economy','P-A-556'),(8,'G','Economy','P-A-556'),(8,'H','Economy','P-A-556'),(8,'I','Economy','P-A-556'),(9,'A','Economy','P-A-556'),(9,'B','Economy','P-A-556'),(9,'C','Economy','P-A-556'),(9,'D','Economy','P-A-556'),(9,'E','Economy','P-A-556'),(9,'F','Economy','P-A-556'),(9,'G','Economy','P-A-556'),(9,'H','Economy','P-A-556'),(9,'I','Economy','P-A-556'),(10,'A','Economy','P-A-556'),(10,'B','Economy','P-A-556'),(10,'C','Economy','P-A-556'),(10,'D','Economy','P-A-556'),(10,'E','Economy','P-A-556'),(10,'F','Economy','P-A-556'),(10,'G','Economy','P-A-556'),(10,'H','Economy','P-A-556'),(10,'I','Economy','P-A-556'),(11,'A','Economy','P-A-556'),(11,'B','Economy','P-A-556'),(11,'C','Economy','P-A-556'),(11,'D','Economy','P-A-556'),(11,'E','Economy','P-A-556'),(11,'F','Economy','P-A-556'),(11,'G','Economy','P-A-556'),(11,'H','Economy','P-A-556'),(11,'I','Economy','P-A-556'),(12,'A','Economy','P-A-556'),(12,'B','Economy','P-A-556'),(12,'C','Economy','P-A-556'),(12,'D','Economy','P-A-556'),(12,'E','Economy','P-A-556'),(12,'F','Economy','P-A-556'),(12,'G','Economy','P-A-556'),(12,'H','Economy','P-A-556'),(12,'I','Economy','P-A-556'),(13,'A','Economy','P-A-556'),(13,'B','Economy','P-A-556'),(13,'C','Economy','P-A-556'),(13,'D','Economy','P-A-556'),(13,'E','Economy','P-A-556'),(13,'F','Economy','P-A-556'),(13,'G','Economy','P-A-556'),(13,'H','Economy','P-A-556'),(13,'I','Economy','P-A-556'),(14,'A','Economy','P-A-556'),(14,'B','Economy','P-A-556'),(14,'C','Economy','P-A-556'),(14,'D','Economy','P-A-556'),(14,'E','Economy','P-A-556'),(14,'F','Economy','P-A-556'),(14,'G','Economy','P-A-556'),(14,'H','Economy','P-A-556'),(14,'I','Economy','P-A-556'),(15,'A','Economy','P-A-556'),(15,'B','Economy','P-A-556'),(15,'C','Economy','P-A-556'),(15,'D','Economy','P-A-556'),(15,'E','Economy','P-A-556'),(15,'F','Economy','P-A-556'),(15,'G','Economy','P-A-556'),(15,'H','Economy','P-A-556'),(15,'I','Economy','P-A-556'),(16,'A','Economy','P-A-556'),(16,'B','Economy','P-A-556'),(16,'C','Economy','P-A-556'),(16,'D','Economy','P-A-556'),(16,'E','Economy','P-A-556'),(16,'F','Economy','P-A-556'),(16,'G','Economy','P-A-556'),(16,'H','Economy','P-A-556'),(16,'I','Economy','P-A-556'),(17,'A','Economy','P-A-556'),(17,'B','Economy','P-A-556'),(17,'C','Economy','P-A-556'),(17,'D','Economy','P-A-556'),(17,'E','Economy','P-A-556'),(17,'F','Economy','P-A-556'),(17,'G','Economy','P-A-556'),(17,'H','Economy','P-A-556'),(17,'I','Economy','P-A-556'),(18,'A','Economy','P-A-556'),(18,'B','Economy','P-A-556'),(18,'C','Economy','P-A-556'),(18,'D','Economy','P-A-556'),(18,'E','Economy','P-A-556'),(18,'F','Economy','P-A-556'),(18,'G','Economy','P-A-556'),(18,'H','Economy','P-A-556'),(18,'I','Economy','P-A-556'),(19,'A','Economy','P-A-556'),(19,'B','Economy','P-A-556'),(19,'C','Economy','P-A-556'),(19,'D','Economy','P-A-556'),(19,'E','Economy','P-A-556'),(19,'F','Economy','P-A-556'),(19,'G','Economy','P-A-556'),(19,'H','Economy','P-A-556'),(19,'I','Economy','P-A-556'),(20,'A','Economy','P-A-556'),(20,'B','Economy','P-A-556'),(20,'C','Economy','P-A-556'),(20,'D','Economy','P-A-556'),(20,'E','Economy','P-A-556'),(20,'F','Economy','P-A-556'),(20,'G','Economy','P-A-556'),(20,'H','Economy','P-A-556'),(20,'I','Economy','P-A-556'),(21,'A','Economy','P-A-556'),(21,'B','Economy','P-A-556'),(21,'C','Economy','P-A-556'),(21,'D','Economy','P-A-556'),(21,'E','Economy','P-A-556'),(21,'F','Economy','P-A-556'),(21,'G','Economy','P-A-556'),(21,'H','Economy','P-A-556'),(21,'I','Economy','P-A-556'),(22,'A','Economy','P-A-556'),(22,'B','Economy','P-A-556'),(22,'C','Economy','P-A-556'),(22,'D','Economy','P-A-556'),(22,'E','Economy','P-A-556'),(22,'F','Economy','P-A-556'),(22,'G','Economy','P-A-556'),(22,'H','Economy','P-A-556'),(22,'I','Economy','P-A-556'),(23,'A','Economy','P-A-556'),(23,'B','Economy','P-A-556'),(23,'C','Economy','P-A-556'),(23,'D','Economy','P-A-556'),(23,'E','Economy','P-A-556'),(23,'F','Economy','P-A-556'),(23,'G','Economy','P-A-556'),(23,'H','Economy','P-A-556'),(23,'I','Economy','P-A-556'),(24,'A','Economy','P-A-556'),(24,'B','Economy','P-A-556'),(24,'C','Economy','P-A-556'),(24,'D','Economy','P-A-556'),(24,'E','Economy','P-A-556'),(24,'F','Economy','P-A-556'),(24,'G','Economy','P-A-556'),(24,'H','Economy','P-A-556'),(24,'I','Economy','P-A-556'),(25,'A','Economy','P-A-556'),(25,'B','Economy','P-A-556'),(25,'C','Economy','P-A-556'),(25,'D','Economy','P-A-556'),(25,'E','Economy','P-A-556'),(25,'F','Economy','P-A-556'),(25,'G','Economy','P-A-556'),(25,'H','Economy','P-A-556'),(25,'I','Economy','P-A-556'),(26,'A','Economy','P-A-556'),(26,'B','Economy','P-A-556'),(26,'C','Economy','P-A-556'),(26,'D','Economy','P-A-556'),(26,'E','Economy','P-A-556'),(26,'F','Economy','P-A-556'),(26,'G','Economy','P-A-556'),(26,'H','Economy','P-A-556'),(26,'I','Economy','P-A-556'),(27,'A','Economy','P-A-556'),(27,'B','Economy','P-A-556'),(27,'C','Economy','P-A-556'),(27,'D','Economy','P-A-556'),(27,'E','Economy','P-A-556'),(27,'F','Economy','P-A-556'),(27,'G','Economy','P-A-556'),(27,'H','Economy','P-A-556'),(27,'I','Economy','P-A-556'),(28,'A','Economy','P-A-556'),(28,'B','Economy','P-A-556'),(28,'C','Economy','P-A-556'),(28,'D','Economy','P-A-556'),(28,'E','Economy','P-A-556'),(28,'F','Economy','P-A-556'),(28,'G','Economy','P-A-556'),(28,'H','Economy','P-A-556'),(28,'I','Economy','P-A-556'),(29,'A','Economy','P-A-556'),(29,'B','Economy','P-A-556'),(29,'C','Economy','P-A-556'),(29,'D','Economy','P-A-556'),(29,'E','Economy','P-A-556'),(29,'F','Economy','P-A-556'),(29,'G','Economy','P-A-556'),(29,'H','Economy','P-A-556'),(29,'I','Economy','P-A-556'),(30,'A','Economy','P-A-556'),(30,'B','Economy','P-A-556'),(30,'C','Economy','P-A-556'),(30,'D','Economy','P-A-556'),(30,'E','Economy','P-A-556'),(30,'F','Economy','P-A-556'),(30,'G','Economy','P-A-556'),(30,'H','Economy','P-A-556'),(30,'I','Economy','P-A-556'),(31,'A','Economy','P-A-556'),(31,'B','Economy','P-A-556'),(31,'C','Economy','P-A-556'),(31,'D','Economy','P-A-556'),(31,'E','Economy','P-A-556'),(31,'F','Economy','P-A-556'),(31,'G','Economy','P-A-556'),(31,'H','Economy','P-A-556'),(31,'I','Economy','P-A-556'),(32,'A','Economy','P-A-556'),(32,'B','Economy','P-A-556'),(32,'C','Economy','P-A-556'),(32,'D','Economy','P-A-556'),(32,'E','Economy','P-A-556'),(32,'F','Economy','P-A-556'),(32,'G','Economy','P-A-556'),(32,'H','Economy','P-A-556'),(32,'I','Economy','P-A-556'),(33,'A','Economy','P-A-556'),(33,'B','Economy','P-A-556'),(33,'C','Economy','P-A-556'),(33,'D','Economy','P-A-556'),(33,'E','Economy','P-A-556'),(33,'F','Economy','P-A-556'),(33,'G','Economy','P-A-556'),(33,'H','Economy','P-A-556'),(33,'I','Economy','P-A-556'),(34,'A','Economy','P-A-556'),(34,'B','Economy','P-A-556'),(34,'C','Economy','P-A-556'),(34,'D','Economy','P-A-556'),(34,'E','Economy','P-A-556'),(34,'F','Economy','P-A-556'),(34,'G','Economy','P-A-556'),(34,'H','Economy','P-A-556'),(34,'I','Economy','P-A-556'),(35,'A','Economy','P-A-556'),(35,'B','Economy','P-A-556'),(35,'C','Economy','P-A-556'),(35,'D','Economy','P-A-556'),(35,'E','Economy','P-A-556'),(35,'F','Economy','P-A-556'),(35,'G','Economy','P-A-556'),(35,'H','Economy','P-A-556'),(35,'I','Economy','P-A-556'),(36,'A','Economy','P-A-556'),(36,'B','Economy','P-A-556'),(36,'C','Economy','P-A-556'),(36,'D','Economy','P-A-556'),(36,'E','Economy','P-A-556'),(36,'F','Economy','P-A-556'),(36,'G','Economy','P-A-556'),(36,'H','Economy','P-A-556'),(36,'I','Economy','P-A-556'),(37,'A','Economy','P-A-556'),(37,'B','Economy','P-A-556'),(37,'C','Economy','P-A-556'),(37,'D','Economy','P-A-556'),(37,'E','Economy','P-A-556'),(37,'F','Economy','P-A-556'),(37,'G','Economy','P-A-556'),(37,'H','Economy','P-A-556'),(37,'I','Economy','P-A-556'),(38,'A','Economy','P-A-556'),(38,'B','Economy','P-A-556'),(38,'C','Economy','P-A-556'),(38,'D','Economy','P-A-556'),(38,'E','Economy','P-A-556'),(38,'F','Economy','P-A-556'),(38,'G','Economy','P-A-556'),(38,'H','Economy','P-A-556'),(38,'I','Economy','P-A-556'),(39,'A','Economy','P-A-556'),(39,'B','Economy','P-A-556'),(39,'C','Economy','P-A-556'),(39,'D','Economy','P-A-556'),(39,'E','Economy','P-A-556'),(39,'F','Economy','P-A-556'),(39,'G','Economy','P-A-556'),(39,'H','Economy','P-A-556'),(39,'I','Economy','P-A-556'),(40,'A','Economy','P-A-556'),(40,'B','Economy','P-A-556'),(40,'C','Economy','P-A-556'),(40,'D','Economy','P-A-556'),(40,'E','Economy','P-A-556'),(40,'F','Economy','P-A-556'),(40,'G','Economy','P-A-556'),(40,'H','Economy','P-A-556'),(40,'I','Economy','P-A-556'),(41,'A','Economy','P-A-556'),(41,'B','Economy','P-A-556'),(41,'C','Economy','P-A-556'),(41,'D','Economy','P-A-556'),(41,'E','Economy','P-A-556'),(41,'F','Economy','P-A-556'),(41,'G','Economy','P-A-556'),(41,'H','Economy','P-A-556'),(41,'I','Economy','P-A-556'),(42,'A','Economy','P-A-556'),(42,'B','Economy','P-A-556'),(42,'C','Economy','P-A-556'),(42,'D','Economy','P-A-556'),(42,'E','Economy','P-A-556'),(42,'F','Economy','P-A-556'),(42,'G','Economy','P-A-556'),(42,'H','Economy','P-A-556'),(42,'I','Economy','P-A-556'),(43,'A','Economy','P-A-556'),(43,'B','Economy','P-A-556'),(43,'C','Economy','P-A-556'),(43,'D','Economy','P-A-556'),(43,'E','Economy','P-A-556'),(43,'F','Economy','P-A-556'),(43,'G','Economy','P-A-556'),(43,'H','Economy','P-A-556'),(43,'I','Economy','P-A-556'),(44,'A','Economy','P-A-556'),(44,'B','Economy','P-A-556'),(44,'C','Economy','P-A-556'),(44,'D','Economy','P-A-556'),(44,'E','Economy','P-A-556'),(44,'F','Economy','P-A-556'),(44,'G','Economy','P-A-556'),(44,'H','Economy','P-A-556'),(44,'I','Economy','P-A-556'),(45,'A','Economy','P-A-556'),(45,'B','Economy','P-A-556'),(45,'C','Economy','P-A-556'),(45,'D','Economy','P-A-556'),(45,'E','Economy','P-A-556'),(45,'F','Economy','P-A-556'),(45,'G','Economy','P-A-556'),(45,'H','Economy','P-A-556'),(45,'I','Economy','P-A-556'),(1,'A','Economy','P-B-636'),(1,'B','Economy','P-B-636'),(1,'C','Economy','P-B-636'),(1,'D','Economy','P-B-636'),(1,'E','Economy','P-B-636'),(1,'F','Economy','P-B-636'),(2,'A','Economy','P-B-636'),(2,'B','Economy','P-B-636'),(2,'C','Economy','P-B-636'),(2,'D','Economy','P-B-636'),(2,'E','Economy','P-B-636'),(2,'F','Economy','P-B-636'),(3,'A','Economy','P-B-636'),(3,'B','Economy','P-B-636'),(3,'C','Economy','P-B-636'),(3,'D','Economy','P-B-636'),(3,'E','Economy','P-B-636'),(3,'F','Economy','P-B-636'),(4,'A','Economy','P-B-636'),(4,'B','Economy','P-B-636'),(4,'C','Economy','P-B-636'),(4,'D','Economy','P-B-636'),(4,'E','Economy','P-B-636'),(4,'F','Economy','P-B-636'),(5,'A','Economy','P-B-636'),(5,'B','Economy','P-B-636'),(5,'C','Economy','P-B-636'),(5,'D','Economy','P-B-636'),(5,'E','Economy','P-B-636'),(5,'F','Economy','P-B-636'),(6,'A','Economy','P-B-636'),(6,'B','Economy','P-B-636'),(6,'C','Economy','P-B-636'),(6,'D','Economy','P-B-636'),(6,'E','Economy','P-B-636'),(6,'F','Economy','P-B-636'),(7,'A','Economy','P-B-636'),(7,'B','Economy','P-B-636'),(7,'C','Economy','P-B-636'),(7,'D','Economy','P-B-636'),(7,'E','Economy','P-B-636'),(7,'F','Economy','P-B-636'),(8,'A','Economy','P-B-636'),(8,'B','Economy','P-B-636'),(8,'C','Economy','P-B-636'),(8,'D','Economy','P-B-636'),(8,'E','Economy','P-B-636'),(8,'F','Economy','P-B-636'),(9,'A','Economy','P-B-636'),(9,'B','Economy','P-B-636'),(9,'C','Economy','P-B-636'),(9,'D','Economy','P-B-636'),(9,'E','Economy','P-B-636'),(9,'F','Economy','P-B-636'),(10,'A','Economy','P-B-636'),(10,'B','Economy','P-B-636'),(10,'C','Economy','P-B-636'),(10,'D','Economy','P-B-636'),(10,'E','Economy','P-B-636'),(10,'F','Economy','P-B-636'),(11,'A','Economy','P-B-636'),(11,'B','Economy','P-B-636'),(11,'C','Economy','P-B-636'),(11,'D','Economy','P-B-636'),(11,'E','Economy','P-B-636'),(11,'F','Economy','P-B-636'),(12,'A','Economy','P-B-636'),(12,'B','Economy','P-B-636'),(12,'C','Economy','P-B-636'),(12,'D','Economy','P-B-636'),(12,'E','Economy','P-B-636'),(12,'F','Economy','P-B-636'),(13,'A','Economy','P-B-636'),(13,'B','Economy','P-B-636'),(13,'C','Economy','P-B-636'),(13,'D','Economy','P-B-636'),(13,'E','Economy','P-B-636'),(13,'F','Economy','P-B-636'),(14,'A','Economy','P-B-636'),(14,'B','Economy','P-B-636'),(14,'C','Economy','P-B-636'),(14,'D','Economy','P-B-636'),(14,'E','Economy','P-B-636'),(14,'F','Economy','P-B-636'),(15,'A','Economy','P-B-636'),(15,'B','Economy','P-B-636'),(15,'C','Economy','P-B-636'),(15,'D','Economy','P-B-636'),(15,'E','Economy','P-B-636'),(15,'F','Economy','P-B-636'),(16,'A','Economy','P-B-636'),(16,'B','Economy','P-B-636'),(16,'C','Economy','P-B-636'),(16,'D','Economy','P-B-636'),(16,'E','Economy','P-B-636'),(16,'F','Economy','P-B-636'),(17,'A','Economy','P-B-636'),(17,'B','Economy','P-B-636'),(17,'C','Economy','P-B-636'),(17,'D','Economy','P-B-636'),(17,'E','Economy','P-B-636'),(17,'F','Economy','P-B-636'),(18,'A','Economy','P-B-636'),(18,'B','Economy','P-B-636'),(18,'C','Economy','P-B-636'),(18,'D','Economy','P-B-636'),(18,'E','Economy','P-B-636'),(18,'F','Economy','P-B-636'),(19,'A','Economy','P-B-636'),(19,'B','Economy','P-B-636'),(19,'C','Economy','P-B-636'),(19,'D','Economy','P-B-636'),(19,'E','Economy','P-B-636'),(19,'F','Economy','P-B-636'),(20,'A','Economy','P-B-636'),(20,'B','Economy','P-B-636'),(20,'C','Economy','P-B-636'),(20,'D','Economy','P-B-636'),(20,'E','Economy','P-B-636'),(20,'F','Economy','P-B-636'),(21,'A','Economy','P-B-636'),(21,'B','Economy','P-B-636'),(21,'C','Economy','P-B-636'),(21,'D','Economy','P-B-636'),(21,'E','Economy','P-B-636'),(21,'F','Economy','P-B-636'),(22,'A','Economy','P-B-636'),(22,'B','Economy','P-B-636'),(22,'C','Economy','P-B-636'),(22,'D','Economy','P-B-636'),(22,'E','Economy','P-B-636'),(22,'F','Economy','P-B-636'),(23,'A','Economy','P-B-636'),(23,'B','Economy','P-B-636'),(23,'C','Economy','P-B-636'),(23,'D','Economy','P-B-636'),(23,'E','Economy','P-B-636'),(23,'F','Economy','P-B-636'),(24,'A','Economy','P-B-636'),(24,'B','Economy','P-B-636'),(24,'C','Economy','P-B-636'),(24,'D','Economy','P-B-636'),(24,'E','Economy','P-B-636'),(24,'F','Economy','P-B-636'),(25,'A','Economy','P-B-636'),(25,'B','Economy','P-B-636'),(25,'C','Economy','P-B-636'),(25,'D','Economy','P-B-636'),(25,'E','Economy','P-B-636'),(25,'F','Economy','P-B-636'),(26,'A','Economy','P-B-636'),(26,'B','Economy','P-B-636'),(26,'C','Economy','P-B-636'),(26,'D','Economy','P-B-636'),(26,'E','Economy','P-B-636'),(26,'F','Economy','P-B-636'),(27,'A','Economy','P-B-636'),(27,'B','Economy','P-B-636'),(27,'C','Economy','P-B-636'),(27,'D','Economy','P-B-636'),(27,'E','Economy','P-B-636'),(27,'F','Economy','P-B-636'),(28,'A','Economy','P-B-636'),(28,'B','Economy','P-B-636'),(28,'C','Economy','P-B-636'),(28,'D','Economy','P-B-636'),(28,'E','Economy','P-B-636'),(28,'F','Economy','P-B-636'),(29,'A','Economy','P-B-636'),(29,'B','Economy','P-B-636'),(29,'C','Economy','P-B-636'),(29,'D','Economy','P-B-636'),(29,'E','Economy','P-B-636'),(29,'F','Economy','P-B-636'),(30,'A','Economy','P-B-636'),(30,'B','Economy','P-B-636'),(30,'C','Economy','P-B-636'),(30,'D','Economy','P-B-636'),(30,'E','Economy','P-B-636'),(30,'F','Economy','P-B-636'),(1,'A','Economy','P-B-898'),(1,'B','Economy','P-B-898'),(1,'C','Economy','P-B-898'),(1,'D','Economy','P-B-898'),(1,'E','Economy','P-B-898'),(1,'F','Economy','P-B-898'),(1,'G','Economy','P-B-898'),(1,'H','Economy','P-B-898'),(1,'I','Economy','P-B-898'),(2,'A','Economy','P-B-898'),(2,'B','Economy','P-B-898'),(2,'C','Economy','P-B-898'),(2,'D','Economy','P-B-898'),(2,'E','Economy','P-B-898'),(2,'F','Economy','P-B-898'),(2,'G','Economy','P-B-898'),(2,'H','Economy','P-B-898'),(2,'I','Economy','P-B-898'),(3,'A','Economy','P-B-898'),(3,'B','Economy','P-B-898'),(3,'C','Economy','P-B-898'),(3,'D','Economy','P-B-898'),(3,'E','Economy','P-B-898'),(3,'F','Economy','P-B-898'),(3,'G','Economy','P-B-898'),(3,'H','Economy','P-B-898'),(3,'I','Economy','P-B-898'),(4,'A','Economy','P-B-898'),(4,'B','Economy','P-B-898'),(4,'C','Economy','P-B-898'),(4,'D','Economy','P-B-898'),(4,'E','Economy','P-B-898'),(4,'F','Economy','P-B-898'),(4,'G','Economy','P-B-898'),(4,'H','Economy','P-B-898'),(4,'I','Economy','P-B-898'),(5,'A','Economy','P-B-898'),(5,'B','Economy','P-B-898'),(5,'C','Economy','P-B-898'),(5,'D','Economy','P-B-898'),(5,'E','Economy','P-B-898'),(5,'F','Economy','P-B-898'),(5,'G','Economy','P-B-898'),(5,'H','Economy','P-B-898'),(5,'I','Economy','P-B-898'),(6,'A','Economy','P-B-898'),(6,'B','Economy','P-B-898'),(6,'C','Economy','P-B-898'),(6,'D','Economy','P-B-898'),(6,'E','Economy','P-B-898'),(6,'F','Economy','P-B-898'),(6,'G','Economy','P-B-898'),(6,'H','Economy','P-B-898'),(6,'I','Economy','P-B-898'),(7,'A','Economy','P-B-898'),(7,'B','Economy','P-B-898'),(7,'C','Economy','P-B-898'),(7,'D','Economy','P-B-898'),(7,'E','Economy','P-B-898'),(7,'F','Economy','P-B-898'),(7,'G','Economy','P-B-898'),(7,'H','Economy','P-B-898'),(7,'I','Economy','P-B-898'),(8,'A','Economy','P-B-898'),(8,'B','Economy','P-B-898'),(8,'C','Economy','P-B-898'),(8,'D','Economy','P-B-898'),(8,'E','Economy','P-B-898'),(8,'F','Economy','P-B-898'),(8,'G','Economy','P-B-898'),(8,'H','Economy','P-B-898'),(8,'I','Economy','P-B-898'),(9,'A','Economy','P-B-898'),(9,'B','Economy','P-B-898'),(9,'C','Economy','P-B-898'),(9,'D','Economy','P-B-898'),(9,'E','Economy','P-B-898'),(9,'F','Economy','P-B-898'),(9,'G','Economy','P-B-898'),(9,'H','Economy','P-B-898'),(9,'I','Economy','P-B-898'),(10,'A','Economy','P-B-898'),(10,'B','Economy','P-B-898'),(10,'C','Economy','P-B-898'),(10,'D','Economy','P-B-898'),(10,'E','Economy','P-B-898'),(10,'F','Economy','P-B-898'),(10,'G','Economy','P-B-898'),(10,'H','Economy','P-B-898'),(10,'I','Economy','P-B-898'),(11,'A','Economy','P-B-898'),(11,'B','Economy','P-B-898'),(11,'C','Economy','P-B-898'),(11,'D','Economy','P-B-898'),(11,'E','Economy','P-B-898'),(11,'F','Economy','P-B-898'),(11,'G','Economy','P-B-898'),(11,'H','Economy','P-B-898'),(11,'I','Economy','P-B-898'),(12,'A','Economy','P-B-898'),(12,'B','Economy','P-B-898'),(12,'C','Economy','P-B-898'),(12,'D','Economy','P-B-898'),(12,'E','Economy','P-B-898'),(12,'F','Economy','P-B-898'),(12,'G','Economy','P-B-898'),(12,'H','Economy','P-B-898'),(12,'I','Economy','P-B-898'),(13,'A','Economy','P-B-898'),(13,'B','Economy','P-B-898'),(13,'C','Economy','P-B-898'),(13,'D','Economy','P-B-898'),(13,'E','Economy','P-B-898'),(13,'F','Economy','P-B-898'),(13,'G','Economy','P-B-898'),(13,'H','Economy','P-B-898'),(13,'I','Economy','P-B-898'),(14,'A','Economy','P-B-898'),(14,'B','Economy','P-B-898'),(14,'C','Economy','P-B-898'),(14,'D','Economy','P-B-898'),(14,'E','Economy','P-B-898'),(14,'F','Economy','P-B-898'),(14,'G','Economy','P-B-898'),(14,'H','Economy','P-B-898'),(14,'I','Economy','P-B-898'),(15,'A','Economy','P-B-898'),(15,'B','Economy','P-B-898'),(15,'C','Economy','P-B-898'),(15,'D','Economy','P-B-898'),(15,'E','Economy','P-B-898'),(15,'F','Economy','P-B-898'),(15,'G','Economy','P-B-898'),(15,'H','Economy','P-B-898'),(15,'I','Economy','P-B-898'),(16,'A','Economy','P-B-898'),(16,'B','Economy','P-B-898'),(16,'C','Economy','P-B-898'),(16,'D','Economy','P-B-898'),(16,'E','Economy','P-B-898'),(16,'F','Economy','P-B-898'),(16,'G','Economy','P-B-898'),(16,'H','Economy','P-B-898'),(16,'I','Economy','P-B-898'),(17,'A','Economy','P-B-898'),(17,'B','Economy','P-B-898'),(17,'C','Economy','P-B-898'),(17,'D','Economy','P-B-898'),(17,'E','Economy','P-B-898'),(17,'F','Economy','P-B-898'),(17,'G','Economy','P-B-898'),(17,'H','Economy','P-B-898'),(17,'I','Economy','P-B-898'),(18,'A','Economy','P-B-898'),(18,'B','Economy','P-B-898'),(18,'C','Economy','P-B-898'),(18,'D','Economy','P-B-898'),(18,'E','Economy','P-B-898'),(18,'F','Economy','P-B-898'),(18,'G','Economy','P-B-898'),(18,'H','Economy','P-B-898'),(18,'I','Economy','P-B-898'),(19,'A','Economy','P-B-898'),(19,'B','Economy','P-B-898'),(19,'C','Economy','P-B-898'),(19,'D','Economy','P-B-898'),(19,'E','Economy','P-B-898'),(19,'F','Economy','P-B-898'),(19,'G','Economy','P-B-898'),(19,'H','Economy','P-B-898'),(19,'I','Economy','P-B-898'),(20,'A','Economy','P-B-898'),(20,'B','Economy','P-B-898'),(20,'C','Economy','P-B-898'),(20,'D','Economy','P-B-898'),(20,'E','Economy','P-B-898'),(20,'F','Economy','P-B-898'),(20,'G','Economy','P-B-898'),(20,'H','Economy','P-B-898'),(20,'I','Economy','P-B-898'),(21,'A','Economy','P-B-898'),(21,'B','Economy','P-B-898'),(21,'C','Economy','P-B-898'),(21,'D','Economy','P-B-898'),(21,'E','Economy','P-B-898'),(21,'F','Economy','P-B-898'),(21,'G','Economy','P-B-898'),(21,'H','Economy','P-B-898'),(21,'I','Economy','P-B-898'),(22,'A','Economy','P-B-898'),(22,'B','Economy','P-B-898'),(22,'C','Economy','P-B-898'),(22,'D','Economy','P-B-898'),(22,'E','Economy','P-B-898'),(22,'F','Economy','P-B-898'),(22,'G','Economy','P-B-898'),(22,'H','Economy','P-B-898'),(22,'I','Economy','P-B-898'),(23,'A','Economy','P-B-898'),(23,'B','Economy','P-B-898'),(23,'C','Economy','P-B-898'),(23,'D','Economy','P-B-898'),(23,'E','Economy','P-B-898'),(23,'F','Economy','P-B-898'),(23,'G','Economy','P-B-898'),(23,'H','Economy','P-B-898'),(23,'I','Economy','P-B-898'),(24,'A','Economy','P-B-898'),(24,'B','Economy','P-B-898'),(24,'C','Economy','P-B-898'),(24,'D','Economy','P-B-898'),(24,'E','Economy','P-B-898'),(24,'F','Economy','P-B-898'),(24,'G','Economy','P-B-898'),(24,'H','Economy','P-B-898'),(24,'I','Economy','P-B-898'),(25,'A','Economy','P-B-898'),(25,'B','Economy','P-B-898'),(25,'C','Economy','P-B-898'),(25,'D','Economy','P-B-898'),(25,'E','Economy','P-B-898'),(25,'F','Economy','P-B-898'),(25,'G','Economy','P-B-898'),(25,'H','Economy','P-B-898'),(25,'I','Economy','P-B-898'),(26,'A','Economy','P-B-898'),(26,'B','Economy','P-B-898'),(26,'C','Economy','P-B-898'),(26,'D','Economy','P-B-898'),(26,'E','Economy','P-B-898'),(26,'F','Economy','P-B-898'),(26,'G','Economy','P-B-898'),(26,'H','Economy','P-B-898'),(26,'I','Economy','P-B-898'),(27,'A','Economy','P-B-898'),(27,'B','Economy','P-B-898'),(27,'C','Economy','P-B-898'),(27,'D','Economy','P-B-898'),(27,'E','Economy','P-B-898'),(27,'F','Economy','P-B-898'),(27,'G','Economy','P-B-898'),(27,'H','Economy','P-B-898'),(27,'I','Economy','P-B-898'),(28,'A','Economy','P-B-898'),(28,'B','Economy','P-B-898'),(28,'C','Economy','P-B-898'),(28,'D','Economy','P-B-898'),(28,'E','Economy','P-B-898'),(28,'F','Economy','P-B-898'),(28,'G','Economy','P-B-898'),(28,'H','Economy','P-B-898'),(28,'I','Economy','P-B-898'),(29,'A','Economy','P-B-898'),(29,'B','Economy','P-B-898'),(29,'C','Economy','P-B-898'),(29,'D','Economy','P-B-898'),(29,'E','Economy','P-B-898'),(29,'F','Economy','P-B-898'),(29,'G','Economy','P-B-898'),(29,'H','Economy','P-B-898'),(29,'I','Economy','P-B-898'),(30,'A','Economy','P-B-898'),(30,'B','Economy','P-B-898'),(30,'C','Economy','P-B-898'),(30,'D','Economy','P-B-898'),(30,'E','Economy','P-B-898'),(30,'F','Economy','P-B-898'),(30,'G','Economy','P-B-898'),(30,'H','Economy','P-B-898'),(30,'I','Economy','P-B-898'),(31,'A','Economy','P-B-898'),(31,'B','Economy','P-B-898'),(31,'C','Economy','P-B-898'),(31,'D','Economy','P-B-898'),(31,'E','Economy','P-B-898'),(31,'F','Economy','P-B-898'),(31,'G','Economy','P-B-898'),(31,'H','Economy','P-B-898'),(31,'I','Economy','P-B-898'),(32,'A','Economy','P-B-898'),(32,'B','Economy','P-B-898'),(32,'C','Economy','P-B-898'),(32,'D','Economy','P-B-898'),(32,'E','Economy','P-B-898'),(32,'F','Economy','P-B-898'),(32,'G','Economy','P-B-898'),(32,'H','Economy','P-B-898'),(32,'I','Economy','P-B-898'),(33,'A','Economy','P-B-898'),(33,'B','Economy','P-B-898'),(33,'C','Economy','P-B-898'),(33,'D','Economy','P-B-898'),(33,'E','Economy','P-B-898'),(33,'F','Economy','P-B-898'),(33,'G','Economy','P-B-898'),(33,'H','Economy','P-B-898'),(33,'I','Economy','P-B-898'),(34,'A','Economy','P-B-898'),(34,'B','Economy','P-B-898'),(34,'C','Economy','P-B-898'),(34,'D','Economy','P-B-898'),(34,'E','Economy','P-B-898'),(34,'F','Economy','P-B-898'),(34,'G','Economy','P-B-898'),(34,'H','Economy','P-B-898'),(34,'I','Economy','P-B-898'),(35,'A','Economy','P-B-898'),(35,'B','Economy','P-B-898'),(35,'C','Economy','P-B-898'),(35,'D','Economy','P-B-898'),(35,'E','Economy','P-B-898'),(35,'F','Economy','P-B-898'),(35,'G','Economy','P-B-898'),(35,'H','Economy','P-B-898'),(35,'I','Economy','P-B-898'),(36,'A','Economy','P-B-898'),(36,'B','Economy','P-B-898'),(36,'C','Economy','P-B-898'),(36,'D','Economy','P-B-898'),(36,'E','Economy','P-B-898'),(36,'F','Economy','P-B-898'),(36,'G','Economy','P-B-898'),(36,'H','Economy','P-B-898'),(36,'I','Economy','P-B-898'),(37,'A','Economy','P-B-898'),(37,'B','Economy','P-B-898'),(37,'C','Economy','P-B-898'),(37,'D','Economy','P-B-898'),(37,'E','Economy','P-B-898'),(37,'F','Economy','P-B-898'),(37,'G','Economy','P-B-898'),(37,'H','Economy','P-B-898'),(37,'I','Economy','P-B-898'),(38,'A','Economy','P-B-898'),(38,'B','Economy','P-B-898'),(38,'C','Economy','P-B-898'),(38,'D','Economy','P-B-898'),(38,'E','Economy','P-B-898'),(38,'F','Economy','P-B-898'),(38,'G','Economy','P-B-898'),(38,'H','Economy','P-B-898'),(38,'I','Economy','P-B-898'),(39,'A','Economy','P-B-898'),(39,'B','Economy','P-B-898'),(39,'C','Economy','P-B-898'),(39,'D','Economy','P-B-898'),(39,'E','Economy','P-B-898'),(39,'F','Economy','P-B-898'),(39,'G','Economy','P-B-898'),(39,'H','Economy','P-B-898'),(39,'I','Economy','P-B-898'),(40,'A','Economy','P-B-898'),(40,'B','Economy','P-B-898'),(40,'C','Economy','P-B-898'),(40,'D','Economy','P-B-898'),(40,'E','Economy','P-B-898'),(40,'F','Economy','P-B-898'),(40,'G','Economy','P-B-898'),(40,'H','Economy','P-B-898'),(40,'I','Economy','P-B-898'),(1,'A','Economy','P-D-427'),(1,'B','Economy','P-D-427'),(1,'C','Economy','P-D-427'),(1,'D','Economy','P-D-427'),(1,'E','Economy','P-D-427'),(1,'F','Economy','P-D-427'),(2,'A','Economy','P-D-427'),(2,'B','Economy','P-D-427'),(2,'C','Economy','P-D-427'),(2,'D','Economy','P-D-427'),(2,'E','Economy','P-D-427'),(2,'F','Economy','P-D-427'),(3,'A','Economy','P-D-427'),(3,'B','Economy','P-D-427'),(3,'C','Economy','P-D-427'),(3,'D','Economy','P-D-427'),(3,'E','Economy','P-D-427'),(3,'F','Economy','P-D-427'),(4,'A','Economy','P-D-427'),(4,'B','Economy','P-D-427'),(4,'C','Economy','P-D-427'),(4,'D','Economy','P-D-427'),(4,'E','Economy','P-D-427'),(4,'F','Economy','P-D-427'),(5,'A','Economy','P-D-427'),(5,'B','Economy','P-D-427'),(5,'C','Economy','P-D-427'),(5,'D','Economy','P-D-427'),(5,'E','Economy','P-D-427'),(5,'F','Economy','P-D-427'),(6,'A','Economy','P-D-427'),(6,'B','Economy','P-D-427'),(6,'C','Economy','P-D-427'),(6,'D','Economy','P-D-427'),(6,'E','Economy','P-D-427'),(6,'F','Economy','P-D-427'),(7,'A','Economy','P-D-427'),(7,'B','Economy','P-D-427'),(7,'C','Economy','P-D-427'),(7,'D','Economy','P-D-427'),(7,'E','Economy','P-D-427'),(7,'F','Economy','P-D-427'),(8,'A','Economy','P-D-427'),(8,'B','Economy','P-D-427'),(8,'C','Economy','P-D-427'),(8,'D','Economy','P-D-427'),(8,'E','Economy','P-D-427'),(8,'F','Economy','P-D-427'),(9,'A','Economy','P-D-427'),(9,'B','Economy','P-D-427'),(9,'C','Economy','P-D-427'),(9,'D','Economy','P-D-427'),(9,'E','Economy','P-D-427'),(9,'F','Economy','P-D-427'),(10,'A','Economy','P-D-427'),(10,'B','Economy','P-D-427'),(10,'C','Economy','P-D-427'),(10,'D','Economy','P-D-427'),(10,'E','Economy','P-D-427'),(10,'F','Economy','P-D-427'),(11,'A','Economy','P-D-427'),(11,'B','Economy','P-D-427'),(11,'C','Economy','P-D-427'),(11,'D','Economy','P-D-427'),(11,'E','Economy','P-D-427'),(11,'F','Economy','P-D-427'),(12,'A','Economy','P-D-427'),(12,'B','Economy','P-D-427'),(12,'C','Economy','P-D-427'),(12,'D','Economy','P-D-427'),(12,'E','Economy','P-D-427'),(12,'F','Economy','P-D-427'),(13,'A','Economy','P-D-427'),(13,'B','Economy','P-D-427'),(13,'C','Economy','P-D-427'),(13,'D','Economy','P-D-427'),(13,'E','Economy','P-D-427'),(13,'F','Economy','P-D-427'),(14,'A','Economy','P-D-427'),(14,'B','Economy','P-D-427'),(14,'C','Economy','P-D-427'),(14,'D','Economy','P-D-427'),(14,'E','Economy','P-D-427'),(14,'F','Economy','P-D-427'),(15,'A','Economy','P-D-427'),(15,'B','Economy','P-D-427'),(15,'C','Economy','P-D-427'),(15,'D','Economy','P-D-427'),(15,'E','Economy','P-D-427'),(15,'F','Economy','P-D-427'),(16,'A','Economy','P-D-427'),(16,'B','Economy','P-D-427'),(16,'C','Economy','P-D-427'),(16,'D','Economy','P-D-427'),(16,'E','Economy','P-D-427'),(16,'F','Economy','P-D-427'),(17,'A','Economy','P-D-427'),(17,'B','Economy','P-D-427'),(17,'C','Economy','P-D-427'),(17,'D','Economy','P-D-427'),(17,'E','Economy','P-D-427'),(17,'F','Economy','P-D-427'),(18,'A','Economy','P-D-427'),(18,'B','Economy','P-D-427'),(18,'C','Economy','P-D-427'),(18,'D','Economy','P-D-427'),(18,'E','Economy','P-D-427'),(18,'F','Economy','P-D-427'),(19,'A','Economy','P-D-427'),(19,'B','Economy','P-D-427'),(19,'C','Economy','P-D-427'),(19,'D','Economy','P-D-427'),(19,'E','Economy','P-D-427'),(19,'F','Economy','P-D-427'),(20,'A','Economy','P-D-427'),(20,'B','Economy','P-D-427'),(20,'C','Economy','P-D-427'),(20,'D','Economy','P-D-427'),(20,'E','Economy','P-D-427'),(20,'F','Economy','P-D-427'),(21,'A','Economy','P-D-427'),(21,'B','Economy','P-D-427'),(21,'C','Economy','P-D-427'),(21,'D','Economy','P-D-427'),(21,'E','Economy','P-D-427'),(21,'F','Economy','P-D-427'),(22,'A','Economy','P-D-427'),(22,'B','Economy','P-D-427'),(22,'C','Economy','P-D-427'),(22,'D','Economy','P-D-427'),(22,'E','Economy','P-D-427'),(22,'F','Economy','P-D-427'),(23,'A','Economy','P-D-427'),(23,'B','Economy','P-D-427'),(23,'C','Economy','P-D-427'),(23,'D','Economy','P-D-427'),(23,'E','Economy','P-D-427'),(23,'F','Economy','P-D-427'),(24,'A','Economy','P-D-427'),(24,'B','Economy','P-D-427'),(24,'C','Economy','P-D-427'),(24,'D','Economy','P-D-427'),(24,'E','Economy','P-D-427'),(24,'F','Economy','P-D-427'),(25,'A','Economy','P-D-427'),(25,'B','Economy','P-D-427'),(25,'C','Economy','P-D-427'),(25,'D','Economy','P-D-427'),(25,'E','Economy','P-D-427'),(25,'F','Economy','P-D-427'),(26,'A','Economy','P-D-427'),(26,'B','Economy','P-D-427'),(26,'C','Economy','P-D-427'),(26,'D','Economy','P-D-427'),(26,'E','Economy','P-D-427'),(26,'F','Economy','P-D-427'),(27,'A','Economy','P-D-427'),(27,'B','Economy','P-D-427'),(27,'C','Economy','P-D-427'),(27,'D','Economy','P-D-427'),(27,'E','Economy','P-D-427'),(27,'F','Economy','P-D-427'),(28,'A','Economy','P-D-427'),(28,'B','Economy','P-D-427'),(28,'C','Economy','P-D-427'),(28,'D','Economy','P-D-427'),(28,'E','Economy','P-D-427'),(28,'F','Economy','P-D-427'),(29,'A','Economy','P-D-427'),(29,'B','Economy','P-D-427'),(29,'C','Economy','P-D-427'),(29,'D','Economy','P-D-427'),(29,'E','Economy','P-D-427'),(29,'F','Economy','P-D-427'),(30,'A','Economy','P-D-427'),(30,'B','Economy','P-D-427'),(30,'C','Economy','P-D-427'),(30,'D','Economy','P-D-427'),(30,'E','Economy','P-D-427'),(30,'F','Economy','P-D-427'),(1,'A','Economy','P-D-705'),(1,'B','Economy','P-D-705'),(1,'C','Economy','P-D-705'),(1,'D','Economy','P-D-705'),(1,'E','Economy','P-D-705'),(1,'F','Economy','P-D-705'),(1,'G','Economy','P-D-705'),(1,'H','Economy','P-D-705'),(1,'I','Economy','P-D-705'),(1,'J','Economy','P-D-705'),(2,'A','Economy','P-D-705'),(2,'B','Economy','P-D-705'),(2,'C','Economy','P-D-705'),(2,'D','Economy','P-D-705'),(2,'E','Economy','P-D-705'),(2,'F','Economy','P-D-705'),(2,'G','Economy','P-D-705'),(2,'H','Economy','P-D-705'),(2,'I','Economy','P-D-705'),(2,'J','Economy','P-D-705'),(3,'A','Economy','P-D-705'),(3,'B','Economy','P-D-705'),(3,'C','Economy','P-D-705'),(3,'D','Economy','P-D-705'),(3,'E','Economy','P-D-705'),(3,'F','Economy','P-D-705'),(3,'G','Economy','P-D-705'),(3,'H','Economy','P-D-705'),(3,'I','Economy','P-D-705'),(3,'J','Economy','P-D-705'),(4,'A','Economy','P-D-705'),(4,'B','Economy','P-D-705'),(4,'C','Economy','P-D-705'),(4,'D','Economy','P-D-705'),(4,'E','Economy','P-D-705'),(4,'F','Economy','P-D-705'),(4,'G','Economy','P-D-705'),(4,'H','Economy','P-D-705'),(4,'I','Economy','P-D-705'),(4,'J','Economy','P-D-705'),(5,'A','Economy','P-D-705'),(5,'B','Economy','P-D-705'),(5,'C','Economy','P-D-705'),(5,'D','Economy','P-D-705'),(5,'E','Economy','P-D-705'),(5,'F','Economy','P-D-705'),(5,'G','Economy','P-D-705'),(5,'H','Economy','P-D-705'),(5,'I','Economy','P-D-705'),(5,'J','Economy','P-D-705'),(6,'A','Economy','P-D-705'),(6,'B','Economy','P-D-705'),(6,'C','Economy','P-D-705'),(6,'D','Economy','P-D-705'),(6,'E','Economy','P-D-705'),(6,'F','Economy','P-D-705'),(6,'G','Economy','P-D-705'),(6,'H','Economy','P-D-705'),(6,'I','Economy','P-D-705'),(6,'J','Economy','P-D-705'),(7,'A','Economy','P-D-705'),(7,'B','Economy','P-D-705'),(7,'C','Economy','P-D-705'),(7,'D','Economy','P-D-705'),(7,'E','Economy','P-D-705'),(7,'F','Economy','P-D-705'),(7,'G','Economy','P-D-705'),(7,'H','Economy','P-D-705'),(7,'I','Economy','P-D-705'),(7,'J','Economy','P-D-705'),(8,'A','Economy','P-D-705'),(8,'B','Economy','P-D-705'),(8,'C','Economy','P-D-705'),(8,'D','Economy','P-D-705'),(8,'E','Economy','P-D-705'),(8,'F','Economy','P-D-705'),(8,'G','Economy','P-D-705'),(8,'H','Economy','P-D-705'),(8,'I','Economy','P-D-705'),(8,'J','Economy','P-D-705'),(9,'A','Economy','P-D-705'),(9,'B','Economy','P-D-705'),(9,'C','Economy','P-D-705'),(9,'D','Economy','P-D-705'),(9,'E','Economy','P-D-705'),(9,'F','Economy','P-D-705'),(9,'G','Economy','P-D-705'),(9,'H','Economy','P-D-705'),(9,'I','Economy','P-D-705'),(9,'J','Economy','P-D-705'),(10,'A','Economy','P-D-705'),(10,'B','Economy','P-D-705'),(10,'C','Economy','P-D-705'),(10,'D','Economy','P-D-705'),(10,'E','Economy','P-D-705'),(10,'F','Economy','P-D-705'),(10,'G','Economy','P-D-705'),(10,'H','Economy','P-D-705'),(10,'I','Economy','P-D-705'),(10,'J','Economy','P-D-705'),(11,'A','Economy','P-D-705'),(11,'B','Economy','P-D-705'),(11,'C','Economy','P-D-705'),(11,'D','Economy','P-D-705'),(11,'E','Economy','P-D-705'),(11,'F','Economy','P-D-705'),(11,'G','Economy','P-D-705'),(11,'H','Economy','P-D-705'),(11,'I','Economy','P-D-705'),(11,'J','Economy','P-D-705'),(12,'A','Economy','P-D-705'),(12,'B','Economy','P-D-705'),(12,'C','Economy','P-D-705'),(12,'D','Economy','P-D-705'),(12,'E','Economy','P-D-705'),(12,'F','Economy','P-D-705'),(12,'G','Economy','P-D-705'),(12,'H','Economy','P-D-705'),(12,'I','Economy','P-D-705'),(12,'J','Economy','P-D-705'),(13,'A','Economy','P-D-705'),(13,'B','Economy','P-D-705'),(13,'C','Economy','P-D-705'),(13,'D','Economy','P-D-705'),(13,'E','Economy','P-D-705'),(13,'F','Economy','P-D-705'),(13,'G','Economy','P-D-705'),(13,'H','Economy','P-D-705'),(13,'I','Economy','P-D-705'),(13,'J','Economy','P-D-705'),(14,'A','Economy','P-D-705'),(14,'B','Economy','P-D-705'),(14,'C','Economy','P-D-705'),(14,'D','Economy','P-D-705'),(14,'E','Economy','P-D-705'),(14,'F','Economy','P-D-705'),(14,'G','Economy','P-D-705'),(14,'H','Economy','P-D-705'),(14,'I','Economy','P-D-705'),(14,'J','Economy','P-D-705'),(15,'A','Economy','P-D-705'),(15,'B','Economy','P-D-705'),(15,'C','Economy','P-D-705'),(15,'D','Economy','P-D-705'),(15,'E','Economy','P-D-705'),(15,'F','Economy','P-D-705'),(15,'G','Economy','P-D-705'),(15,'H','Economy','P-D-705'),(15,'I','Economy','P-D-705'),(15,'J','Economy','P-D-705'),(16,'A','Economy','P-D-705'),(16,'B','Economy','P-D-705'),(16,'C','Economy','P-D-705'),(16,'D','Economy','P-D-705'),(16,'E','Economy','P-D-705'),(16,'F','Economy','P-D-705'),(16,'G','Economy','P-D-705'),(16,'H','Economy','P-D-705'),(16,'I','Economy','P-D-705'),(16,'J','Economy','P-D-705'),(17,'A','Economy','P-D-705'),(17,'B','Economy','P-D-705'),(17,'C','Economy','P-D-705'),(17,'D','Economy','P-D-705'),(17,'E','Economy','P-D-705'),(17,'F','Economy','P-D-705'),(17,'G','Economy','P-D-705'),(17,'H','Economy','P-D-705'),(17,'I','Economy','P-D-705'),(17,'J','Economy','P-D-705'),(18,'A','Economy','P-D-705'),(18,'B','Economy','P-D-705'),(18,'C','Economy','P-D-705'),(18,'D','Economy','P-D-705'),(18,'E','Economy','P-D-705'),(18,'F','Economy','P-D-705'),(18,'G','Economy','P-D-705'),(18,'H','Economy','P-D-705'),(18,'I','Economy','P-D-705'),(18,'J','Economy','P-D-705'),(19,'A','Economy','P-D-705'),(19,'B','Economy','P-D-705'),(19,'C','Economy','P-D-705'),(19,'D','Economy','P-D-705'),(19,'E','Economy','P-D-705'),(19,'F','Economy','P-D-705'),(19,'G','Economy','P-D-705'),(19,'H','Economy','P-D-705'),(19,'I','Economy','P-D-705'),(19,'J','Economy','P-D-705'),(20,'A','Economy','P-D-705'),(20,'B','Economy','P-D-705'),(20,'C','Economy','P-D-705'),(20,'D','Economy','P-D-705'),(20,'E','Economy','P-D-705'),(20,'F','Economy','P-D-705'),(20,'G','Economy','P-D-705'),(20,'H','Economy','P-D-705'),(20,'I','Economy','P-D-705'),(20,'J','Economy','P-D-705'),(21,'A','Economy','P-D-705'),(21,'B','Economy','P-D-705'),(21,'C','Economy','P-D-705'),(21,'D','Economy','P-D-705'),(21,'E','Economy','P-D-705'),(21,'F','Economy','P-D-705'),(21,'G','Economy','P-D-705'),(21,'H','Economy','P-D-705'),(21,'I','Economy','P-D-705'),(21,'J','Economy','P-D-705'),(22,'A','Economy','P-D-705'),(22,'B','Economy','P-D-705'),(22,'C','Economy','P-D-705'),(22,'D','Economy','P-D-705'),(22,'E','Economy','P-D-705'),(22,'F','Economy','P-D-705'),(22,'G','Economy','P-D-705'),(22,'H','Economy','P-D-705'),(22,'I','Economy','P-D-705'),(22,'J','Economy','P-D-705'),(23,'A','Economy','P-D-705'),(23,'B','Economy','P-D-705'),(23,'C','Economy','P-D-705'),(23,'D','Economy','P-D-705'),(23,'E','Economy','P-D-705'),(23,'F','Economy','P-D-705'),(23,'G','Economy','P-D-705'),(23,'H','Economy','P-D-705'),(23,'I','Economy','P-D-705'),(23,'J','Economy','P-D-705'),(24,'A','Economy','P-D-705'),(24,'B','Economy','P-D-705'),(24,'C','Economy','P-D-705'),(24,'D','Economy','P-D-705'),(24,'E','Economy','P-D-705'),(24,'F','Economy','P-D-705'),(24,'G','Economy','P-D-705'),(24,'H','Economy','P-D-705'),(24,'I','Economy','P-D-705'),(24,'J','Economy','P-D-705'),(25,'A','Economy','P-D-705'),(25,'B','Economy','P-D-705'),(25,'C','Economy','P-D-705'),(25,'D','Economy','P-D-705'),(25,'E','Economy','P-D-705'),(25,'F','Economy','P-D-705'),(25,'G','Economy','P-D-705'),(25,'H','Economy','P-D-705'),(25,'I','Economy','P-D-705'),(25,'J','Economy','P-D-705'),(26,'A','Economy','P-D-705'),(26,'B','Economy','P-D-705'),(26,'C','Economy','P-D-705'),(26,'D','Economy','P-D-705'),(26,'E','Economy','P-D-705'),(26,'F','Economy','P-D-705'),(26,'G','Economy','P-D-705'),(26,'H','Economy','P-D-705'),(26,'I','Economy','P-D-705'),(26,'J','Economy','P-D-705'),(27,'A','Economy','P-D-705'),(27,'B','Economy','P-D-705'),(27,'C','Economy','P-D-705'),(27,'D','Economy','P-D-705'),(27,'E','Economy','P-D-705'),(27,'F','Economy','P-D-705'),(27,'G','Economy','P-D-705'),(27,'H','Economy','P-D-705'),(27,'I','Economy','P-D-705'),(27,'J','Economy','P-D-705'),(28,'A','Economy','P-D-705'),(28,'B','Economy','P-D-705'),(28,'C','Economy','P-D-705'),(28,'D','Economy','P-D-705'),(28,'E','Economy','P-D-705'),(28,'F','Economy','P-D-705'),(28,'G','Economy','P-D-705'),(28,'H','Economy','P-D-705'),(28,'I','Economy','P-D-705'),(28,'J','Economy','P-D-705'),(29,'A','Economy','P-D-705'),(29,'B','Economy','P-D-705'),(29,'C','Economy','P-D-705'),(29,'D','Economy','P-D-705'),(29,'E','Economy','P-D-705'),(29,'F','Economy','P-D-705'),(29,'G','Economy','P-D-705'),(29,'H','Economy','P-D-705'),(29,'I','Economy','P-D-705'),(29,'J','Economy','P-D-705'),(30,'A','Economy','P-D-705'),(30,'B','Economy','P-D-705'),(30,'C','Economy','P-D-705'),(30,'D','Economy','P-D-705'),(30,'E','Economy','P-D-705'),(30,'F','Economy','P-D-705'),(30,'G','Economy','P-D-705'),(30,'H','Economy','P-D-705'),(30,'I','Economy','P-D-705'),(30,'J','Economy','P-D-705'),(31,'A','Economy','P-D-705'),(31,'B','Economy','P-D-705'),(31,'C','Economy','P-D-705'),(31,'D','Economy','P-D-705'),(31,'E','Economy','P-D-705'),(31,'F','Economy','P-D-705'),(31,'G','Economy','P-D-705'),(31,'H','Economy','P-D-705'),(31,'I','Economy','P-D-705'),(31,'J','Economy','P-D-705'),(32,'A','Economy','P-D-705'),(32,'B','Economy','P-D-705'),(32,'C','Economy','P-D-705'),(32,'D','Economy','P-D-705'),(32,'E','Economy','P-D-705'),(32,'F','Economy','P-D-705'),(32,'G','Economy','P-D-705'),(32,'H','Economy','P-D-705'),(32,'I','Economy','P-D-705'),(32,'J','Economy','P-D-705'),(33,'A','Economy','P-D-705'),(33,'B','Economy','P-D-705'),(33,'C','Economy','P-D-705'),(33,'D','Economy','P-D-705'),(33,'E','Economy','P-D-705'),(33,'F','Economy','P-D-705'),(33,'G','Economy','P-D-705'),(33,'H','Economy','P-D-705'),(33,'I','Economy','P-D-705'),(33,'J','Economy','P-D-705'),(34,'A','Economy','P-D-705'),(34,'B','Economy','P-D-705'),(34,'C','Economy','P-D-705'),(34,'D','Economy','P-D-705'),(34,'E','Economy','P-D-705'),(34,'F','Economy','P-D-705'),(34,'G','Economy','P-D-705'),(34,'H','Economy','P-D-705'),(34,'I','Economy','P-D-705'),(34,'J','Economy','P-D-705'),(35,'A','Economy','P-D-705'),(35,'B','Economy','P-D-705'),(35,'C','Economy','P-D-705'),(35,'D','Economy','P-D-705'),(35,'E','Economy','P-D-705'),(35,'F','Economy','P-D-705'),(35,'G','Economy','P-D-705'),(35,'H','Economy','P-D-705'),(35,'I','Economy','P-D-705'),(35,'J','Economy','P-D-705'),(36,'A','Economy','P-D-705'),(36,'B','Economy','P-D-705'),(36,'C','Economy','P-D-705'),(36,'D','Economy','P-D-705'),(36,'E','Economy','P-D-705'),(36,'F','Economy','P-D-705'),(36,'G','Economy','P-D-705'),(36,'H','Economy','P-D-705'),(36,'I','Economy','P-D-705'),(36,'J','Economy','P-D-705'),(37,'A','Economy','P-D-705'),(37,'B','Economy','P-D-705'),(37,'C','Economy','P-D-705'),(37,'D','Economy','P-D-705'),(37,'E','Economy','P-D-705'),(37,'F','Economy','P-D-705'),(37,'G','Economy','P-D-705'),(37,'H','Economy','P-D-705'),(37,'I','Economy','P-D-705'),(37,'J','Economy','P-D-705'),(38,'A','Economy','P-D-705'),(38,'B','Economy','P-D-705'),(38,'C','Economy','P-D-705'),(38,'D','Economy','P-D-705'),(38,'E','Economy','P-D-705'),(38,'F','Economy','P-D-705'),(38,'G','Economy','P-D-705'),(38,'H','Economy','P-D-705'),(38,'I','Economy','P-D-705'),(38,'J','Economy','P-D-705'),(39,'A','Economy','P-D-705'),(39,'B','Economy','P-D-705'),(39,'C','Economy','P-D-705'),(39,'D','Economy','P-D-705'),(39,'E','Economy','P-D-705'),(39,'F','Economy','P-D-705'),(39,'G','Economy','P-D-705'),(39,'H','Economy','P-D-705'),(39,'I','Economy','P-D-705'),(39,'J','Economy','P-D-705'),(40,'A','Economy','P-D-705'),(40,'B','Economy','P-D-705'),(40,'C','Economy','P-D-705'),(40,'D','Economy','P-D-705'),(40,'E','Economy','P-D-705'),(40,'F','Economy','P-D-705'),(40,'G','Economy','P-D-705'),(40,'H','Economy','P-D-705'),(40,'I','Economy','P-D-705'),(40,'J','Economy','P-D-705'),(41,'A','Economy','P-D-705'),(41,'B','Economy','P-D-705'),(41,'C','Economy','P-D-705'),(41,'D','Economy','P-D-705'),(41,'E','Economy','P-D-705'),(41,'F','Economy','P-D-705'),(41,'G','Economy','P-D-705'),(41,'H','Economy','P-D-705'),(41,'I','Economy','P-D-705'),(41,'J','Economy','P-D-705'),(42,'A','Economy','P-D-705'),(42,'B','Economy','P-D-705'),(42,'C','Economy','P-D-705'),(42,'D','Economy','P-D-705'),(42,'E','Economy','P-D-705'),(42,'F','Economy','P-D-705'),(42,'G','Economy','P-D-705'),(42,'H','Economy','P-D-705'),(42,'I','Economy','P-D-705'),(42,'J','Economy','P-D-705'),(43,'A','Economy','P-D-705'),(43,'B','Economy','P-D-705'),(43,'C','Economy','P-D-705'),(43,'D','Economy','P-D-705'),(43,'E','Economy','P-D-705'),(43,'F','Economy','P-D-705'),(43,'G','Economy','P-D-705'),(43,'H','Economy','P-D-705'),(43,'I','Economy','P-D-705'),(43,'J','Economy','P-D-705'),(44,'A','Economy','P-D-705'),(44,'B','Economy','P-D-705'),(44,'C','Economy','P-D-705'),(44,'D','Economy','P-D-705'),(44,'E','Economy','P-D-705'),(44,'F','Economy','P-D-705'),(44,'G','Economy','P-D-705'),(44,'H','Economy','P-D-705'),(44,'I','Economy','P-D-705'),(44,'J','Economy','P-D-705'),(45,'A','Economy','P-D-705'),(45,'B','Economy','P-D-705'),(45,'C','Economy','P-D-705'),(45,'D','Economy','P-D-705'),(45,'E','Economy','P-D-705'),(45,'F','Economy','P-D-705'),(45,'G','Economy','P-D-705'),(45,'H','Economy','P-D-705'),(45,'I','Economy','P-D-705'),(45,'J','Economy','P-D-705'),(1,'A','Business','P-A-556'),(1,'B','Business','P-A-556'),(1,'C','Business','P-A-556'),(1,'D','Business','P-A-556'),(1,'E','Business','P-A-556'),(1,'F','Business','P-A-556'),(2,'A','Business','P-A-556'),(2,'B','Business','P-A-556'),(2,'C','Business','P-A-556'),(2,'D','Business','P-A-556'),(2,'E','Business','P-A-556'),(2,'F','Business','P-A-556'),(3,'A','Business','P-A-556'),(3,'B','Business','P-A-556'),(3,'C','Business','P-A-556'),(3,'D','Business','P-A-556'),(3,'E','Business','P-A-556'),(3,'F','Business','P-A-556'),(4,'A','Business','P-A-556'),(4,'B','Business','P-A-556'),(4,'C','Business','P-A-556'),(4,'D','Business','P-A-556'),(4,'E','Business','P-A-556'),(4,'F','Business','P-A-556'),(5,'A','Business','P-A-556'),(5,'B','Business','P-A-556'),(5,'C','Business','P-A-556'),(5,'D','Business','P-A-556'),(5,'E','Business','P-A-556'),(5,'F','Business','P-A-556'),(6,'A','Business','P-A-556'),(6,'B','Business','P-A-556'),(6,'C','Business','P-A-556'),(6,'D','Business','P-A-556'),(6,'E','Business','P-A-556'),(6,'F','Business','P-A-556'),(7,'A','Business','P-A-556'),(7,'B','Business','P-A-556'),(7,'C','Business','P-A-556'),(7,'D','Business','P-A-556'),(7,'E','Business','P-A-556'),(7,'F','Business','P-A-556'),(8,'A','Business','P-A-556'),(8,'B','Business','P-A-556'),(8,'C','Business','P-A-556'),(8,'D','Business','P-A-556'),(8,'E','Business','P-A-556'),(8,'F','Business','P-A-556'),(9,'A','Business','P-A-556'),(9,'B','Business','P-A-556'),(9,'C','Business','P-A-556'),(9,'D','Business','P-A-556'),(9,'E','Business','P-A-556'),(9,'F','Business','P-A-556'),(1,'A','Business','P-B-898'),(1,'B','Business','P-B-898'),(1,'C','Business','P-B-898'),(1,'D','Business','P-B-898'),(1,'E','Business','P-B-898'),(1,'F','Business','P-B-898'),(2,'A','Business','P-B-898'),(2,'B','Business','P-B-898'),(2,'C','Business','P-B-898'),(2,'D','Business','P-B-898'),(2,'E','Business','P-B-898'),(2,'F','Business','P-B-898'),(3,'A','Business','P-B-898'),(3,'B','Business','P-B-898'),(3,'C','Business','P-B-898'),(3,'D','Business','P-B-898'),(3,'E','Business','P-B-898'),(3,'F','Business','P-B-898'),(4,'A','Business','P-B-898'),(4,'B','Business','P-B-898'),(4,'C','Business','P-B-898'),(4,'D','Business','P-B-898'),(4,'E','Business','P-B-898'),(4,'F','Business','P-B-898'),(5,'A','Business','P-B-898'),(5,'B','Business','P-B-898'),(5,'C','Business','P-B-898'),(5,'D','Business','P-B-898'),(5,'E','Business','P-B-898'),(5,'F','Business','P-B-898'),(6,'A','Business','P-B-898'),(6,'B','Business','P-B-898'),(6,'C','Business','P-B-898'),(6,'D','Business','P-B-898'),(6,'E','Business','P-B-898'),(6,'F','Business','P-B-898'),(7,'A','Business','P-B-898'),(7,'B','Business','P-B-898'),(7,'C','Business','P-B-898'),(7,'D','Business','P-B-898'),(7,'E','Business','P-B-898'),(7,'F','Business','P-B-898'),(8,'A','Business','P-B-898'),(8,'B','Business','P-B-898'),(8,'C','Business','P-B-898'),(8,'D','Business','P-B-898'),(8,'E','Business','P-B-898'),(8,'F','Business','P-B-898'),(9,'A','Business','P-B-898'),(9,'B','Business','P-B-898'),(9,'C','Business','P-B-898'),(9,'D','Business','P-B-898'),(9,'E','Business','P-B-898'),(9,'F','Business','P-B-898'),(10,'A','Business','P-B-898'),(10,'B','Business','P-B-898'),(10,'C','Business','P-B-898'),(10,'D','Business','P-B-898'),(10,'E','Business','P-B-898'),(10,'F','Business','P-B-898'),(11,'A','Business','P-B-898'),(11,'B','Business','P-B-898'),(11,'C','Business','P-B-898'),(11,'D','Business','P-B-898'),(11,'E','Business','P-B-898'),(11,'F','Business','P-B-898'),(12,'A','Business','P-B-898'),(12,'B','Business','P-B-898'),(12,'C','Business','P-B-898'),(12,'D','Business','P-B-898'),(12,'E','Business','P-B-898'),(12,'F','Business','P-B-898'),(1,'A','Business','P-D-705'),(1,'B','Business','P-D-705'),(1,'C','Business','P-D-705'),(1,'D','Business','P-D-705'),(1,'E','Business','P-D-705'),(1,'F','Business','P-D-705'),(2,'A','Business','P-D-705'),(2,'B','Business','P-D-705'),(2,'C','Business','P-D-705'),(2,'D','Business','P-D-705'),(2,'E','Business','P-D-705'),(2,'F','Business','P-D-705'),(3,'A','Business','P-D-705'),(3,'B','Business','P-D-705'),(3,'C','Business','P-D-705'),(3,'D','Business','P-D-705'),(3,'E','Business','P-D-705'),(3,'F','Business','P-D-705'),(4,'A','Business','P-D-705'),(4,'B','Business','P-D-705'),(4,'C','Business','P-D-705'),(4,'D','Business','P-D-705'),(4,'E','Business','P-D-705'),(4,'F','Business','P-D-705'),(5,'A','Business','P-D-705'),(5,'B','Business','P-D-705'),(5,'C','Business','P-D-705'),(5,'D','Business','P-D-705'),(5,'E','Business','P-D-705'),(5,'F','Business','P-D-705'),(6,'A','Business','P-D-705'),(6,'B','Business','P-D-705'),(6,'C','Business','P-D-705'),(6,'D','Business','P-D-705'),(6,'E','Business','P-D-705'),(6,'F','Business','P-D-705'),(7,'A','Business','P-D-705'),(7,'B','Business','P-D-705'),(7,'C','Business','P-D-705'),(7,'D','Business','P-D-705'),(7,'E','Business','P-D-705'),(7,'F','Business','P-D-705'),(8,'A','Business','P-D-705'),(8,'B','Business','P-D-705'),(8,'C','Business','P-D-705'),(8,'D','Business','P-D-705'),(8,'E','Business','P-D-705'),(8,'F','Business','P-D-705'),(9,'A','Business','P-D-705'),(9,'B','Business','P-D-705'),(9,'C','Business','P-D-705'),(9,'D','Business','P-D-705'),(9,'E','Business','P-D-705'),(9,'F','Business','P-D-705'),(10,'A','Business','P-D-705'),(10,'B','Business','P-D-705'),(10,'C','Business','P-D-705'),(10,'D','Business','P-D-705'),(10,'E','Business','P-D-705'),(10,'F','Business','P-D-705');
/*!40000 ALTER TABLE `seats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tickets`
--

DROP TABLE IF EXISTS `tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tickets` (
  `passenger_passport` varchar(45) NOT NULL,
  `passenger_name` varchar(45) NOT NULL,
  `id_booking` int NOT NULL,
  `id_flight` int NOT NULL,
  `row_number` int NOT NULL,
  `class_type` enum('Economy','Business') NOT NULL,
  `id_plane` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `seat_letter` char(1) NOT NULL,
  PRIMARY KEY (`passenger_passport`,`id_booking`),
  KEY `fk_tickets_bookings1_idx` (`id_booking`),
  KEY `fk_tickets_flights1_idx` (`id_flight`),
  KEY `fk_tickets_seats1_idx` (`row_number`,`class_type`,`id_plane`,`seat_letter`),
  CONSTRAINT `fk_tickets_bookings1` FOREIGN KEY (`id_booking`) REFERENCES `bookings` (`id_booking`),
  CONSTRAINT `fk_tickets_flights1` FOREIGN KEY (`id_flight`) REFERENCES `flights` (`id_flight`),
  CONSTRAINT `fk_tickets_seats1` FOREIGN KEY (`row_number`, `class_type`, `id_plane`, `seat_letter`) REFERENCES `seats` (`row_number`, `class_type`, `id_plane`, `seat_letter`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tickets`
--

LOCK TABLES `tickets` WRITE;
/*!40000 ALTER TABLE `tickets` DISABLE KEYS */;
INSERT INTO `tickets` VALUES ('11221122','noa cohen',1003,132,1,'Business','P-B-898','A'),('11221122','noa cohen',1004,133,3,'Economy','P-B-636','D'),('11221122','noa cohen',1006,136,7,'Economy','P-D-427','A'),('11221122_G3','noa* cohen*',1003,132,1,'Business','P-B-898','C'),('11221122_G3','noa* cohen*',1004,133,3,'Economy','P-B-636','F'),('11221122_G3','noa* cohen*',1006,136,9,'Economy','P-D-427','A'),('11221122_G4','noa* cohen*',1003,132,1,'Business','P-B-898','D'),('11221122_G4','noa* cohen*',1004,133,10,'Economy','P-B-636','A'),('11221122_G4','noa* cohen*',1006,136,10,'Economy','P-D-427','C'),('11221122_G5','noa* cohen*',1003,132,15,'Economy','P-B-898','D'),('11221122_G5','noa* cohen*',1004,133,10,'Economy','P-B-636','B'),('11221122_G5','noa* cohen*',1006,136,11,'Economy','P-D-427','A'),('11221122_G6','noa* cohen*',1003,132,15,'Economy','P-B-898','E'),('11221122_G6','noa* cohen*',1006,136,12,'Economy','P-D-427','C'),('11221122_G7','noa* cohen*',1003,132,15,'Economy','P-B-898','F'),('11221122_G7','noa* cohen*',1006,136,13,'Economy','P-D-427','A'),('11221122_G8','noa* cohen*',1006,136,14,'Economy','P-D-427','C'),('11223344D','Eli Kopter',1001,133,1,'Economy','P-B-636','A'),('11223344D','Eli Kopter',1002,134,3,'Economy','P-B-636','A'),('11223344D','eli kop',1009,132,2,'Business','P-B-898','C'),('11223344D_G3','Eli* Kopter*',1001,133,6,'Economy','P-B-636','B'),('11223344D_G3','Eli* Kopter*',1002,134,3,'Economy','P-B-636','D'),('11223344D_G3','eli* kop*',1009,132,4,'Business','P-B-898','F'),('11223344D_G4','Eli* Kopter*',1001,133,8,'Economy','P-B-636','E'),('11223344D_G4','Eli* Kopter*',1002,134,3,'Economy','P-B-636','F'),('11223344D_G4','eli* kop*',1009,132,16,'Economy','P-B-898','I'),('11223344D_G5','eli* kop*',1009,132,17,'Economy','P-B-898','H'),('11223344D_G6','eli* kop*',1009,132,18,'Economy','P-B-898','C'),('11223344D_G7','eli* kop*',1009,132,18,'Economy','P-B-898','G'),('11223344D_G8','eli* kop*',1009,132,19,'Economy','P-B-898','D'),('11223344D_G9','eli* kop*',1009,132,20,'Economy','P-B-898','E'),('12121212A','noy Cohen',1004,133,3,'Economy','P-B-636','E'),('123123123','Avi Ron',1001,133,5,'Economy','P-B-636','E'),('123123123','Avi Ron',1002,134,3,'Economy','P-B-636','C'),('123123123','avi ron',1009,132,2,'Business','P-B-898','F'),('1234512','Nivi Davidyan',2020,129,4,'Economy','P-D-427','B'),('1234512','Nivi Davidyan',2021,130,7,'Economy','P-D-427','B'),('124553234','Nivi Davidyan',2020,129,4,'Economy','P-D-427','A'),('124553234','Nivi Davidyan',2021,130,7,'Economy','P-D-427','A'),('124553234_G3','Nivi* Davidyan*',2020,129,4,'Economy','P-D-427','C'),('124553234_G3','Nivi* Davidyan*',2021,130,8,'Economy','P-D-427','A'),('124553234_G4','Nivi* Davidyan*',2020,129,4,'Economy','P-D-427','D'),('124553234_G4','Nivi* Davidyan*',2021,130,8,'Economy','P-D-427','B'),('200333444','David Katz',2015,215,12,'Economy','P-A-556','A'),('200555666','Noa Alon',2013,213,20,'Economy','P-B-898','A'),('200555666','Noa Alon',2014,213,20,'Economy','P-B-898','B'),('22112211','noam Cohen',1003,132,1,'Business','P-B-898','B'),('300123123','Amit Cohen',2017,213,2,'Business','P-B-898','A'),('300789789','Yossi Mizrahi',2016,215,12,'Economy','P-A-556','B'),('321321321','linoy Cohen',1006,136,8,'Economy','P-D-427','C'),('34343434','Beri Zakala',1005,136,1,'Economy','P-D-427','A'),('34343434_G3','Beri* Zakala*',1005,136,3,'Economy','P-D-427','A'),('34343434_G4','Beri* Zakala*',1005,136,4,'Economy','P-D-427','A'),('34343434_G5','Beri* Zakala*',1005,136,4,'Economy','P-D-427','B'),('34343434_G6','Beri* Zakala*',1005,136,5,'Economy','P-D-427','A'),('34343434_G7','Beri* Zakala*',1005,136,6,'Economy','P-D-427','A'),('35353535','yael tolker',2018,133,8,'Economy','P-B-636','B'),('35353535','yael tolker',2019,134,7,'Economy','P-B-636','B'),('43434343','tiki poor',1005,136,2,'Economy','P-D-427','A'),('44556655','patrick star',1007,129,3,'Economy','P-D-427','B'),('44556655','patrick star',1008,130,2,'Economy','P-D-427','C'),('456456BS','bob sfog',1007,129,1,'Economy','P-D-427','D'),('456456BS','bob sfog',1008,130,1,'Economy','P-D-427','D'),('456456BS','bob sfog',1010,137,1,'Economy','P-B-636','C'),('456456BS_G3','bob* sfog*',1007,129,3,'Economy','P-D-427','C'),('456456BS_G3','bob* sfog*',1008,130,3,'Economy','P-D-427','B'),('456456BS_G3','bob* sfog*',1010,137,3,'Economy','P-B-636','C'),('456456BS_G4','bob* sfog*',1007,129,5,'Economy','P-D-427','B'),('456456BS_G4','bob* sfog*',1008,130,4,'Economy','P-D-427','A'),('456456BS_G4','bob* sfog*',1010,137,4,'Economy','P-B-636','A'),('456456BS_G5','bob* sfog*',1007,129,6,'Economy','P-D-427','A'),('456456BS_G5','bob* sfog*',1008,130,5,'Economy','P-D-427','B'),('456456BS_G5','bob* sfog*',1010,137,5,'Economy','P-B-636','A'),('456456BS_G6','bob* sfog*',1007,129,7,'Economy','P-D-427','B'),('456456BS_G6','bob* sfog*',1008,130,6,'Economy','P-D-427','C'),('456456BS_G6','bob* sfog*',1010,137,6,'Economy','P-B-636','A'),('456456BS_G7','bob* sfog*',1010,137,7,'Economy','P-B-636','D'),('456456BS_G8','bob* sfog*',1010,137,7,'Economy','P-B-636','E'),('456456BS_G9','bob* sfog*',1010,137,7,'Economy','P-B-636','F'),('53535353','adi tolker',2018,133,9,'Economy','P-B-636','D'),('53535353','adi tolker',2019,134,7,'Economy','P-B-636','C'),('88998877','yujin crab',1010,137,2,'Economy','P-B-636','C');
/*!40000 ALTER TABLE `tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'flytau'
--

--
-- Dumping routines for database 'flytau'
--
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-22 23:11:31
