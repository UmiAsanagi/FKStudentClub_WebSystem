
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
DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `admin` (
  `admin_id` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES ('A005'),('A004'),('A006'),('A001'),('A002'),('A008'),('A003'),('A007');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `attendance` (
  `attendanceID` varchar(10) NOT NULL,
  `eventID` varchar(10) NOT NULL,
  `stud_id` varchar(10) NOT NULL,
  `CheckInDateTime` datetime NOT NULL,
  `AttendanceStatus` varchar(20) NOT NULL,
  `PiointsAwarded` varchar(20) NOT NULL,
  PRIMARY KEY (`attendanceID`),
  KEY `eventID` (`eventID`),
  KEY `stud_id` (`stud_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `attendance` WRITE;
/*!40000 ALTER TABLE `attendance` DISABLE KEYS */;
INSERT INTO `attendance` VALUES ('ATT01','3','S004','2025-12-05 09:50:00','Present','10'),('ATT02','4','S004','2026-01-12 16:55:00','Present','10'),('ATT03','5','S004','2026-01-25 07:50:00','Present','10'),('ATT04','6','S004','2026-02-14 19:45:00','Present','10'),('ATT05','7','S004','2026-02-28 09:55:00','Present','10'),('ATT06','8','S004','2026-03-10 07:50:00','Present','10'),('ATT07','9','S004','2026-03-22 13:55:00','Present','10'),('ATT08','10','S004','2026-04-05 08:50:00','Present','10'),('ATT09','3','S006','2025-12-05 09:55:00','Present','10'),('ATT10','4','S006','2026-01-12 16:50:00','Present','10'),('ATT1069','EVT001','S008','2026-05-14 22:52:20','Absent','0'),('ATT11','5','S006','2026-01-25 07:55:00','Present','10'),('ATT12','6','S006','2026-02-14 19:50:00','Present','10'),('ATT13','7','S006','2026-02-28 09:50:00','Present','10'),('ATT14','3','S009','2025-12-05 09:58:00','Present','10'),('ATT1426','EVT75839','S001','2026-06-17 15:02:46','Present','10'),('ATT15','5','S009','2026-01-25 07:58:00','Present','10'),('ATT16','7','S009','2026-02-28 09:58:00','Present','10'),('ATT1620','EVT75830','S001','2026-05-17 23:11:52','Present','10'),('ATT17','9','S009','2026-03-22 14:15:00','Absent','0'),('ATT1793','EVT75840','S012','2026-06-17 11:31:54','Present','10'),('ATT18','4','S011','2026-01-12 16:58:00','Present','10'),('ATT19','8','S011','2026-03-10 08:20:00','Late','5'),('ATT1958','','S001','2026-06-15 23:04:28','Present','10'),('ATT20','6','S003','2026-02-14 20:30:00','Late','5'),('ATT3455','EVT75858','S012','2026-06-24 23:00:39','Present','10'),('ATT3475','EVT75851','S012','2026-06-17 20:54:56','Present','10'),('ATT3838','EVT001','S008','2026-05-14 22:59:11','Absent','0'),('ATT3931','EVT75831','S001','2026-05-17 23:22:21','Late','5'),('ATT5461','EVT001','S008','2026-05-14 22:52:57','Absent','0'),('ATT6232','EVT75855','S012','2026-06-24 22:28:39','Present','10'),('ATT6256','EVT75832','S001','2026-05-17 23:23:42','Absent','0'),('ATT6455','EVT75835','S001','2026-06-14 20:50:29','Absent','-10'),('ATT7344','EVT75847','S012','2026-06-17 19:53:32','Absent','-10'),('ATT7532','EVT75826','S001','2026-05-17 15:56:18','Present','10'),('ATT8205','EVT75849','S012','2026-06-17 20:50:21','Present','10'),('ATT8969','EVT75853','S012','2026-06-17 21:02:23','Present','10'),('ATT9636','EVT75845','S001','2026-06-17 16:56:33','Present','10'),('ATT9908','EVT001','S008','2026-05-14 22:59:08','Absent','0');
/*!40000 ALTER TABLE `attendance` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `attendance_slot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `attendance_slot` (
  `slot_id` varchar(20) NOT NULL,
  `eventID` varchar(10) NOT NULL,
  `qr_token` varchar(50) NOT NULL,
  `start_time` datetime NOT NULL,
  `end_time` datetime NOT NULL,
  `qr_path` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`slot_id`),
  KEY `eventID` (`eventID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `attendance_slot` WRITE;
/*!40000 ALTER TABLE `attendance_slot` DISABLE KEYS */;
INSERT INTO `attendance_slot` VALUES ('SLOT_16003','EVT75831','ATT_b470d1dc0c','2026-05-17 22:42:00','2026-05-17 23:19:00','QR_Codes/QR_SLOT_16003.png'),('SLOT_18028','EVT75852','ATT_23452248d5','2026-06-17 11:57:00','2026-06-17 16:57:00','QR_Codes/QR_SLOT_18028.png'),('SLOT_18613','EVT75856','ATT_d15ebee82b','2026-06-25 13:42:00','2026-06-25 13:46:00','QR_Codes/QR_SLOT_18613.png'),('SLOT_18641','EVT_L','ATT_c05a41710d','2026-05-15 23:55:00','2026-05-16 23:55:00',NULL),('SLOT_18726','EVT75845','ATT_789b5814bd','2026-06-15 16:55:00','2026-06-18 16:55:00','QR_Codes/QR_SLOT_18726.png'),('SLOT_18984','EVT37040','ATT_81a7bf3379','2026-05-17 17:26:00','2026-05-17 17:46:00','QR_Codes/QR_SLOT_18984.png'),('SLOT_22121','EVT75839','ATT_da992ed738','2026-06-16 15:01:00','2026-06-18 15:01:00','QR_Codes/QR_SLOT_22121.png'),('SLOT_24047','EVT75835','ATT_945bf3683b','2026-06-14 20:50:00','2026-06-14 21:50:00','QR_Codes/QR_SLOT_24047.png'),('SLOT_24301','EVT75859','ATT_015b07c671','2026-06-25 14:01:00','2026-06-25 14:02:00','QR_Codes/QR_SLOT_24301.png'),('SLOT_24693','EVT_A','ATT_ed23c90815','2026-05-14 23:55:00','2026-05-15 23:55:00',NULL),('SLOT_25775','EVT75854','ATT_482d8af9ed','2026-06-18 11:03:00','2026-06-18 12:00:00','QR_Codes/QR_SLOT_25775.png'),('SLOT_30556','EVT75831','ATT_a1982b6c2c','2026-05-17 23:19:00','2026-05-17 23:24:00','QR_Codes/QR_SLOT_30556.png'),('SLOT_31681','EVT_P','ATT_6444f49af3','2026-05-14 23:54:00','2026-05-15 23:54:00',NULL),('SLOT_32649','EVT75831','ATT_22dea00b01','2026-05-17 23:21:00','2026-05-17 23:26:00','QR_Codes/QR_SLOT_32649.png'),('SLOT_35656','EVT75849','ATT_a215e42a7f','2026-06-18 13:48:00','2026-06-20 11:48:00','QR_Codes/QR_SLOT_35656.png'),('SLOT_37086','EVT75855','ATT_99efc3e3a0','2026-06-25 13:27:00','2026-06-25 13:27:00','QR_Codes/QR_SLOT_37086.png'),('SLOT_41967','EVT75826','ATT_b02529f838','2026-05-17 15:55:00','2026-05-17 17:55:00',NULL),('SLOT_48766','EVT75851','ATT_061d09a268','2026-06-18 10:31:00','2026-06-18 13:53:00','QR_Codes/QR_SLOT_48766.png'),('SLOT_50136','EVT75845','ATT_62a21454a5','2026-06-15 16:55:00','2026-06-18 16:55:00','QR_Codes/QR_SLOT_50136.png'),('SLOT_50447','EVT75847','ATT_f3c79168b0','2026-06-16 10:52:00','2026-06-23 10:52:00','QR_Codes/QR_SLOT_50447.png'),('SLOT_52691','EVT75834','ATT_29bd64d16f','2026-05-18 10:59:00','2026-05-18 23:59:00','QR_Codes/QR_SLOT_52691.png'),('SLOT_58462','EVT001','ATT_c50d0a6c08','2026-05-14 23:38:00','2026-05-15 01:38:00',NULL),('SLOT_66619','EVT66674','ATT_efb6eb5cc3','2026-05-17 17:30:00','2026-05-17 17:46:00',NULL),('SLOT_68187','EVT75834','ATT_c506894731','2026-05-18 10:59:00','2026-05-18 12:59:00','QR_Codes/QR_SLOT_68187.png'),('SLOT_74753','EVT75855','ATT_ce3f8ac1af','2026-06-18 15:38:00','2026-06-18 13:40:00','QR_Codes/QR_SLOT_74753.png'),('SLOT_76852','EVT75832','ATT_1b4724deb5','2026-05-16 23:23:00','2026-05-18 23:23:00','QR_Codes/QR_SLOT_76852.png'),('SLOT_80290','EVT75858','ATT_e6889607f8','2026-06-25 14:00:00','2026-06-25 14:01:00','QR_Codes/QR_SLOT_80290.png'),('SLOT_81558','EVT75830','ATT_b27f54ad56','2026-05-17 23:10:00','2026-05-17 23:14:00','QR_Codes/QR_SLOT_81558.png'),('SLOT_81766','7','ATT_be133b1dd7','2026-05-17 17:24:00','2026-05-17 17:32:00',NULL),('SLOT_84193','EVT75853','ATT_9b806d05bd','2026-06-18 11:01:00','2026-06-18 13:01:00','QR_Codes/QR_SLOT_84193.png'),('SLOT_88710','','ATT_975431a8d9','2026-06-14 23:03:00','2026-06-16 23:03:00','QR_Codes/QR_SLOT_88710.png'),('SLOT_90639','EVT75844','ATT_96ad769395','2026-06-17 10:51:00','2026-06-19 10:51:00','QR_Codes/QR_SLOT_90639.png'),('SLOT_93480','EVT75857','ATT_472d452b76','2026-05-25 13:52:00','2026-06-25 13:53:00','QR_Codes/QR_SLOT_93480.png'),('SLOT_95280','EVT75840','ATT_10f047bb47','2026-06-18 02:30:00','2026-06-18 04:30:00','QR_Codes/QR_SLOT_95280.png'),('SLOT_A','EVT_A','TOKEN_ABSENT','2026-05-14 20:54:16','2026-05-15 01:54:16',NULL),('SLOT_L','EVT_L','TOKEN_LATE','2026-05-14 21:54:16','2026-05-15 03:54:16',NULL),('SLOT_P','EVT_P','TOKEN_PRESENT','2026-05-14 22:54:16','2026-05-15 04:54:16',NULL);
/*!40000 ALTER TABLE `attendance_slot` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `club`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `club` (
  `club_id` int(11) NOT NULL AUTO_INCREMENT,
  `member_id` varchar(10) NOT NULL,
  `club_name` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `advisor_name` varchar(50) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Active',
  `committee_members` varchar(50) NOT NULL,
  `eventSchedule` varchar(50) NOT NULL,
  PRIMARY KEY (`club_id`),
  KEY `member_id` (`member_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `club` WRITE;
/*!40000 ALTER TABLE `club` DISABLE KEYS */;
INSERT INTO `club` VALUES (1,'','kereta','','Club Advisor','Active','',''),(2,'S009','trex','','Club Advisor','Active','None',''),(3,'C002','gundam','','Club Advisor','Active','None',''),(4,'','hasifu','hasif','Club Advisor','Active','',''),(5,'','permata','terengganu','Club Advisor','Active','',''),(6,'','Sehimsak','Kelab Kelantan','Club Advisor','Active','',''),(7,'','Bola Jaring','UMPSA netball club','Club Advisor','Active','','');
/*!40000 ALTER TABLE `club` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `committe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `committe` (
  `commitee_id` varchar(10) NOT NULL,
  `club_id` varchar(10) NOT NULL,
  `user_id` varchar(10) NOT NULL,
  `committee_role` varchar(20) NOT NULL,
  PRIMARY KEY (`commitee_id`),
  KEY `club_id` (`club_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `committe` WRITE;
/*!40000 ALTER TABLE `committe` DISABLE KEYS */;
INSERT INTO `committe` VALUES ('','0','0','Member'),('CMT002','1','A004','President'),('CMT005','4','S012','president'),('CMT006','1','A004','President'),('CMT007','2','C005','Treasurer'),('CMT009','5','C002','Vice President'),('CMT011','5','S007','Vice president');
/*!40000 ALTER TABLE `committe` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `event` (
  `eventID` varchar(10) NOT NULL,
  `club_id` varchar(10) NOT NULL,
  `eventTitle` varchar(50) NOT NULL,
  `eventDateTime` datetime NOT NULL,
  `qr_token` varchar(50) DEFAULT NULL,
  `venue` varchar(255) DEFAULT NULL,
  `capacity` int(11) DEFAULT NULL,
  PRIMARY KEY (`eventID`),
  KEY `club_id` (`club_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `event` WRITE;
/*!40000 ALTER TABLE `event` DISABLE KEYS */;
INSERT INTO `event` VALUES ('','1','bengkel','2026-06-15 23:05:00',NULL,'rumah',1),('3','3','Ansar Weekly Meet 1','2025-12-05 10:00:00',NULL,'Bilik Seminar',50),('4','4','Futsal Training','2026-01-12 17:00:00',NULL,'Gelanggang Futsal',40),('5','5','Netball Friendly Match','2026-01-25 08:00:00',NULL,'Kompleks Sukan',60),('6','6','Teater Senandika','2026-02-14 20:00:00',NULL,'Dewan Astaka',200),('7','3','Ansar Weekly Meet 2','2026-02-28 10:00:00',NULL,'Bilik Seminar',50),('8','4','Futsal Tournament','2026-03-10 08:00:00',NULL,'Gelanggang Futsal',100),('EVT001','2','test qr code','2026-05-17 15:40:00',NULL,'pekan',2),('EVT37040','5','Netball Clinic','2026-03-22 14:00:00',NULL,'Kompleks Sukan',80),('EVT66674','6','Bengkel Lakonan','2026-04-05 09:00:00',NULL,'Dewan Astaka',100),('EVT75826','','waw','2026-05-18 16:09:00',NULL,'pekan',0),('EVT75828','','asdf','2026-05-18 20:55:00',NULL,'pekan',0),('EVT75829','','test lagi','2026-05-18 21:02:00',NULL,'pekan',1),('EVT75833','3','gundam build fighter','2026-05-18 10:19:00',NULL,'jalan tegak',2),('EVT75834','2','we ben','2026-05-18 10:58:00',NULL,'lab',30),('EVT75835','3','late lagi','2026-06-13 20:47:00',NULL,'pekan',2),('EVT75836','3','late lagi 1','2026-06-14 20:50:00',NULL,'pekan',1),('EVT75837','','waws','2026-06-17 15:41:00',NULL,'pekan',2),('EVT75838','','saadfsadf','2026-06-17 15:50:00',NULL,'pekan',2),('EVT75839','1','wawss','2026-06-17 14:59:00',NULL,'lab',3),('EVT75840','4','test qrssss','2026-06-24 15:05:00',NULL,'dhuam',522),('EVT75841','3','test qrasdfasdfasdf','2026-06-17 15:55:00',NULL,'pekan',2),('EVT75842','2','test qrasdfasdfsadfasdf','2026-06-17 16:08:00',NULL,'pekan',2),('EVT75843','1','test qr','2026-06-17 16:14:00',NULL,'asdf',3),('EVT75844','2','stuu','2026-06-19 16:31:00',NULL,'ref',2),('EVT75846','2','hh','2026-06-18 04:33:00',NULL,'kelas',3),('EVT75847','6','test qr','2026-06-16 10:52:00',NULL,'gambang pp',18),('EVT75848','1','capacity','2026-06-18 10:57:00',NULL,'gaza',1),('EVT75849','5','web engineer','2026-06-20 11:41:00',NULL,'fkom',20),('EVT75850','2','expired','2026-06-20 02:42:00',NULL,'bilik',0),('EVT75851','2','late attendance','2026-06-18 10:53:00',NULL,'pap',2),('EVT75852','1','absent','2026-06-17 11:56:00',NULL,'gambang pp',1),('EVT75853','2','late lagi','2026-06-18 23:01:00',NULL,'pap',0),('EVT75854','1','late lagi 2','2026-06-18 11:03:00',NULL,'pap',2),('EVT75855','7','COMBATS','2026-06-25 13:26:00',NULL,'Pekan',2),('EVT75856','4','yyy','2026-06-24 13:42:00',NULL,'hhh',2),('EVT75857','7','aiskrim','2026-06-25 13:53:00',NULL,'',2),('EVT75858','7','kk','2026-06-25 14:00:00',NULL,'Pekan',5),('EVT75859','7','ll','2026-06-25 14:00:00',NULL,'mm',5),('EVT75860','2','testerer','2026-06-27 14:52:00',NULL,'pekan',3),('EVT75861','4','KEMASUKAN','2026-06-29 14:53:00',NULL,'peakn',3);
/*!40000 ALTER TABLE `event` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `event_registration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `event_registration` (
  `registrationID` varchar(10) NOT NULL,
  `eventID` varchar(10) NOT NULL,
  `stud_id` varchar(10) NOT NULL,
  `RegistrationDate` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`registrationID`),
  KEY `eventID` (`eventID`),
  KEY `stud_id` (`stud_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `event_registration` WRITE;
/*!40000 ALTER TABLE `event_registration` DISABLE KEYS */;
INSERT INTO `event_registration` VALUES ('REG01','3','S004','2026-12-05 10:32:43'),('REG02','3','S006','2026-12-05 10:32:43'),('REG03','3','S009','2026-12-05 10:32:43'),('REG04','4','S004','2026-12-05 10:32:43'),('REG05','4','S006','2026-12-05 10:32:43'),('REG06','4','S011','2026-12-05 10:32:43'),('REG07','5','S004','2026-12-05 10:32:43'),('REG08','5','S006','2026-12-05 10:32:43'),('REG09','5','S009','2026-12-05 10:32:43'),('REG10','6','S004','2026-12-05 10:32:43'),('REG11','6','S006','2026-12-05 10:32:43'),('REG12','6','S003','2026-12-05 10:32:43'),('REG12477','EVT75845','S001','2026-12-05 10:32:43'),('REG13','7','S004','2026-12-05 10:32:43'),('REG14','7','S006','2026-12-05 10:32:43'),('REG15','7','S009','2026-12-05 10:32:43'),('REG16','8','S004','2026-12-05 10:32:43'),('REG17','8','S006','2026-12-05 10:32:43'),('REG18','8','S011','2026-12-05 10:32:43'),('REG19','9','S004','2026-12-05 10:32:43'),('REG20','9','S006','2026-12-05 10:32:43'),('REG21','9','S009','2026-12-05 10:32:43'),('REG22','10','S004','2026-12-05 10:32:43'),('REG23','10','S003','2026-12-05 10:32:43'),('REG47736','EVT75861','S012','2026-12-05 10:32:43'),('REG53858','EVT75844','S001','2026-12-05 10:32:43'),('REG55522','EVT75840','S012','2026-12-05 10:32:43'),('REG68136','EVT75830','S001','2026-12-05 10:32:43'),('REG82760','EVT75846','S012','2026-12-05 10:32:43'),('REG84204','EVT75833','S001','2026-12-05 10:32:43'),('REG87066','EVT75837','S001','2026-12-05 10:32:43');
/*!40000 ALTER TABLE `event_registration` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `membership`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `membership` (
  `member_id` varchar(10) NOT NULL,
  `stud_id` varchar(10) NOT NULL,
  `member_status` varchar(30) NOT NULL,
  `member_approval` varchar(30) NOT NULL,
  `committee_role` varchar(20) NOT NULL,
  `club_id` varchar(10) NOT NULL,
  PRIMARY KEY (`member_id`),
  KEY `stud_id` (`stud_id`),
  KEY `club_id` (`club_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `membership` WRITE;
/*!40000 ALTER TABLE `membership` DISABLE KEYS */;
INSERT INTO `membership` VALUES ('','S001','Active','Pending','Member','4'),('MB392577','S007','Active','Pending','Member','5'),('MB400983','S005','Active','Pending','Member','3'),('MB555552','S002','Active','Pending','Member','6'),('MB640654','S012','Active','Pending','Member','6');
/*!40000 ALTER TABLE `membership` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `report` (
  `reportID` varchar(10) NOT NULL,
  `admin_id` varchar(10) NOT NULL,
  `eventID` varchar(10) NOT NULL,
  `club_id` varchar(10) NOT NULL,
  `attendanceID` varchar(10) NOT NULL,
  `Type` varchar(50) NOT NULL,
  `DateGenerated` datetime NOT NULL,
  PRIMARY KEY (`reportID`),
  KEY `admin_id` (`admin_id`),
  KEY `EventID` (`eventID`),
  KEY `club_id` (`club_id`),
  KEY `attendanceID` (`attendanceID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `report` WRITE;
/*!40000 ALTER TABLE `report` DISABLE KEYS */;
/*!40000 ALTER TABLE `report` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `student` (
  `stud_id` varchar(10) NOT NULL,
  `program` varchar(50) NOT NULL,
  PRIMARY KEY (`stud_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES ('A006','BCM'),('C003','BCM'),('S001',''),('S002','BCS'),('S005','BCN'),('S007','BCM'),('S010','BCM'),('S012',''),('S013','BCN');
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user` (
  `user_id` varchar(10) NOT NULL,
  `user_name` varchar(100) NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `user_phone` varchar(30) NOT NULL,
  `user_password` varchar(250) NOT NULL,
  `user_role` varchar(30) NOT NULL,
  `user_program` varchar(30) NOT NULL,
  `profile_photo` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES ('A001','Demo Administrator A001','a001@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Administrator','','','2026-06-17 17:43:43'),('A002','Demo Administrator A002','a002@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Administrator','','','2026-06-17 17:22:07'),('A003','Demo Administrator A003','a003@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Administrator','','','2026-06-17 18:04:28'),('A004','Demo Administrator A004','a004@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Administrator','','','2026-06-10 22:57:46'),('A006','Demo Administrator A006','a006@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Administrator','','','2026-06-10 22:57:46'),('A007','Demo Administrator A007','a007@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Administrator','','','2026-06-17 20:01:12'),('A008','Demo Administrator A008','a008@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Administrator','','','2026-06-17 18:03:08'),('C001','Hasif','c001@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Committee','','','2026-06-17 17:44:41'),('C002','Hasif','c002@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Committee','','','2026-06-10 22:57:46'),('C003','Demo Committee C003','c003@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Committee','BCS','','2026-06-17 11:19:01'),('C004','Demo Committee C004','c004@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Committee','','','2026-06-10 22:57:46'),('C005','Demo Committee C005','c005@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Committee','','','2026-06-10 22:57:46'),('C006','Demo Committee C006','c006@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Committee','','','2026-06-17 18:03:48'),('C007','Demo Committee C007','c007@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Committee','','','2026-06-17 17:42:14'),('C008','Demo Committee C008','c008@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Committee','','',NULL),('C009','Demo Committee C009','c009@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Committee','','','2026-06-10 22:57:46'),('S001','Hasif','s001@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Student','BCM','','2026-06-10 22:57:46'),('S002','Demo Student S002','s002@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Student','BCS','','2026-06-17 17:54:55'),('S005','Demo Student S005','s005@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Student','BCM','','2026-06-17 17:10:07'),('S007','Demo Student S007','s007@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Student','BCN','','2026-06-17 20:29:06'),('S012','Demo Student S012','s012@example.com','0120000000','$2y$10$HaWAGY06yvtw8v00cTabVugzbPQZixYSz.vyv4spkC4vuAdr9KgD.','Student','BCY','','2026-06-17 17:45:40');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

