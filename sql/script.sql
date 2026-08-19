-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: 192.168.88.10    Database: samp-balkannation-lsrp
-- ------------------------------------------------------
-- Server version	8.0.22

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
-- Table structure for table `bizz`
--

DROP TABLE IF EXISTS `bizz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bizz` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `bBought` int NOT NULL,
  `bName` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `bOwner` varchar(24) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `bPosX` double NOT NULL,
  `bPosY` double NOT NULL,
  `bPosZ` double NOT NULL,
  `biPosX` double NOT NULL,
  `biPosY` double NOT NULL,
  `biPosZ` double NOT NULL,
  `bInt` int NOT NULL,
  `bPrice` int NOT NULL,
  `bLocked` int NOT NULL,
  `bPosta` int NOT NULL,
  `bSmece` int NOT NULL,
  `bPice` int NOT NULL,
  `bNovine` int NOT NULL,
  `bMaxPosta` int NOT NULL,
  `bMaxSmece` int NOT NULL,
  `bMaxPice` int NOT NULL,
  `bMaxNovine` int NOT NULL,
  `bLevel` int NOT NULL,
  `bText` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `bJob` varchar(24) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `bCash` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=112 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bizz`
--

LOCK TABLES `bizz` WRITE;
/*!40000 ALTER TABLE `bizz` DISABLE KEYS */;
INSERT INTO `bizz` VALUES (1,0,'Posta','Na_Prodaju',1091.9257,-1123.937,24.0314,2315.95288,-1.618173,26.742187,0,360000,0,0,50,5,3,0,50,5,3,8,'Firma koja se bavi slanjem poste','Postar',0),(2,0,'Posta','Na_Prodaju',1779.5573,-1258.7539,14.9103,2315.95288,-1.618173,26.742187,0,320000,0,0,50,5,3,0,50,5,3,8,'Firma koja se bavi slanjem poste','Postar',0),(3,0,'Posta','Na_Prodaju',1789.6279,-1720.8402,13.5401,2315.95288,-1.618173,26.742187,0,420000,0,0,50,5,3,0,50,5,3,12,'Firma koja se bavi slanjem poste','Postar',0),(4,0,'Posta','Na_Prodaju',1081.213,-1696.7839,13.5469,2315.95288,-1.618173,26.742187,0,305000,0,0,50,5,3,0,50,5,3,9,'Firma koja se bavi slanjem poste','Postar',0),(5,0,'Autoskola','Na_Prodaju',598.06015,-1249.3691,18.3183,-2027.1781,-104.2639,1035.171875,3,280000,0,5,25,3,2,5,25,3,2,7,'Firma koja se bavi obrazovanjem','Nema',41375),(6,0,'Autoskola','Na_Prodaju',2101.24,-1359.5148,23.9844,-2027.1781,-104.2639,1035.171875,3,360000,0,5,25,3,2,5,25,3,2,8,'Firma koja se bavi obrazovanjem','Nema',41375),(7,0,'Autoskola','Na_Prodaju',2045.0377,-1907.9623,13.5469,-2027.1781,-104.2639,1035.171875,3,345000,0,5,25,3,2,5,25,3,2,9,'Firma koja se bavi obrazovanjem','Nema',41375),(8,0,'Autoskola','Na_Prodaju',1113.7194,-1837.3074,16.6,-2027.1781,-104.2639,1035.171875,3,320000,0,5,25,3,2,5,25,3,2,8,'Firma koja se bavi obrazovanjem','Nema',41375),(9,0,'Benziska postaja','Na_Prodaju',1928.5811,-1776.2809,13.5469,-25.884498,-185.868988,1003.546875,17,640000,0,5,30,10,5,5,30,10,5,12,'Firma koja se bavi prodajom goriva','Nema',0),(10,0,'Benziska postaja','Na_Prodaju',1000.5962,-919.93605,42.3281,-25.884498,-185.868988,1003.546875,17,700000,0,5,30,10,5,5,30,10,5,13,'Firma koja se bavi prodajom goriva','Nema',0),(11,0,'Bolnica','Na_Prodaju',754.8716,-1358.1554,15.2588,2214.8508,-1150.4489,1025.7969,15,900000,0,10,100,5,5,10,100,5,5,15,'Firma koja se bavi zdravstvom','Doktor',1),(12,0,'Banka','Na_Prodaju',1390.9473,-1021.7709,27.3367,1407.7006,-999.797,47.0217,0,1600000,0,10,100,5,5,10,100,5,5,17,'Firma koja se bavi prometom novca','Nema',0),(13,0,'Banka','Na_Prodaju',1883.2167,-1272.5483,13.5469,2315.95288,-1.618173,26.742187,0,1520000,0,10,100,5,5,10,100,5,5,16,'Firma koja se bavi prometom novca','Nema',0),(14,0,'Banka','Na_Prodaju',1778.2349,-1661.6553,14.4365,2315.95288,-1.618173,26.742187,0,1500000,0,10,100,5,5,10,100,5,5,18,'Firma koja se bavi prometom novca','Nema',0),(15,0,'Banka','Na_Prodaju',1211.6517,-1750.1825,13.5942,2315.95288,-1.618173,26.742187,0,1580000,0,10,100,5,5,10,100,5,5,18,'Firma koja se bavi prometom novca','Nema',0),(16,0,'Spedicija','Na_Prodaju',1074.6755,-1204.1207,18.1335,2542.592773,-1303.89001,1025.070312,2,580000,0,5,50,3,2,5,50,3,2,10,'Firma koja se bavi spedicijom','Vozac Kamiona',1),(17,0,'Spedicija','Na_Prodaju',2351.9365,-1170.6639,28.0746,2542.592773,-1303.89001,1025.070312,2,620000,0,5,50,3,2,5,50,3,2,11,'Firma koja se bavi spedicijom','Vozac Kamiona',1),(18,0,'Spedicija','Na_Prodaju',2457.9258,-1759.3711,13.5909,2542.592773,-1303.89001,1025.070312,2,540000,0,5,50,3,2,5,50,3,2,10,'Firma koja se bavi spedicijom','Vozac Kamiona',1),(19,0,'Spedicija','Na_Prodaju',1610.8766,-1893.8768,13.5469,2542.592773,-1303.89001,1025.070312,2,500000,0,5,50,3,2,5,50,3,2,11,'Firma koja se bavi spedicijom','Vozac Kamiona',1),(20,0,'Kladionica','Na_Prodaju',1231.038,-952.25701,42.823,834.052429,7.3569,1004.187011,3,520000,0,5,20,3,2,5,20,3,2,12,'Firma koja se bavi kladenjem','Nema',0),(21,0,'Kladionica','Na_Prodaju',1830.3376,-1172.0475,24.2656,834.052429,7.3569,1004.187011,3,480000,0,5,20,3,2,5,20,3,2,10,'Firma koja se bavi kladenjem','Nema',0),(22,0,'Kladionica','Na_Prodaju',1739.3177,-1582.0221,14.1523,834.052429,7.3569,1004.187011,3,505000,0,5,20,3,2,5,20,3,2,11,'Firma koja se bavi kladenjem','Nema',0),(23,0,'Kladionica','Na_Prodaju',1330.1359,-1558.9763,13.5469,834.052429,7.3569,1004.187011,3,445000,0,5,20,3,2,5,20,3,2,11,'Firma koja se bavi kladenjem','Nema',0),(24,0,'Klub','Na_Prodaju',2151.2905,-1014.139,62.7362,493.312713,-24.038,1000.679687,17,300000,0,5,20,50,3,5,20,50,3,9,'Firma koja se bavi ugostiteljstvom','Nema',0),(25,0,'Caffe','Na_Prodaju',1567.9496,-1898.0125,13.5609,-228.879196,1401.214721,27.7656,18,180000,0,5,20,50,3,5,20,50,3,6,'Firma koja se bavi ugostiteljstvom','Nema',0),(26,0,'Klub','Na_Prodaju',1290.7637,-1161.2546,23.961,493.312713,-24.038,1000.679687,17,280000,0,5,20,50,3,5,20,50,3,10,'Firma koja se bavi ugostiteljstvom','Nema',0),(27,0,'Caffe','Na_Prodaju',388.04002,-1897.2273,7.83509,-228.879196,1401.214721,27.7656,18,200000,0,5,20,50,3,5,20,50,3,7,'Firma koja se bavi ugostiteljstvom','Nema',0),(28,0,'Caffe','Na_Prodaju',561.94707,-1506.6671,14.5489,-228.879196,1401.214721,27.7656,18,185000,0,5,20,50,3,5,20,50,3,6,'Firma koja se bavi ugostiteljstvom','Nema',0),(29,0,'Klub','Na_Prodaju',1417.5789,-1131.066,22.0195,493.312713,-24.038,1000.679687,17,260000,0,5,20,50,3,5,20,50,3,10,'Firma koja se bavi ugostiteljstvom','Nema',0),(30,0,'Caffe','Na_Prodaju',1122.927,-1127.5647,23.8047,-228.879196,1401.214721,27.7656,18,185000,0,5,20,50,3,5,20,50,3,6,'Firma koja se bavi ugostiteljstvom','Nema',0),(31,0,'Klub','Na_Prodaju',2421.5088,-1219.2424,25.5618,493.312713,-24.038,1000.679687,17,305000,0,5,20,50,3,5,20,50,3,11,'Firma koja se bavi ugostiteljstvom','Nema',0),(32,0,'Caffe','Na_Prodaju',1046.3405,-942.47507,42.8555,-228.879196,1401.214721,27.7656,18,165000,0,5,20,50,3,5,20,50,3,7,'Firma koja se bavi ugostiteljstvom','Nema',0),(33,0,'Farma','Na_Prodaju',-382.882,-1438.8451,26.3302,292.6069,309.8469,999.1484,3,680000,0,10,100,5,5,10,100,5,5,10,'Firma koja se bavi poljoprivredom','Farmer',0),(34,0,'Farma','Na_Prodaju',-1061.195,-1205.5006,129.756,292.6069,309.8469,999.1484,3,900000,0,10,100,5,5,10,100,5,5,15,'Firma koja se bavi poljoprivredom','Farmer',0),(35,0,'Tvornica pica','Na_Prodaju',2281.1196,-2365.0708,13.5469,1308.6289,-55.7301,1002.4958,18,680000,0,10,50,5,5,10,50,5,5,17,'Firma koja se bavi napitcima','Dostavljac pica',0),(36,0,'Skladište pica','Na_Prodaju',2175.7087,-2258.5947,14.7734,1308.6289,-55.7301,1002.4958,18,320000,0,5,50,5,5,5,50,5,5,13,'Firma koja se bavi napitcima','Dostavljac pica',0),(37,0,'Skladište pica','Na_Prodaju',1629.4459,-1848.5851,13.5378,1308.6289,-55.7301,1002.4958,18,345000,0,5,50,5,5,5,50,5,5,12,'Firma koja se bavi napitcima','Dostavljac pica',0),(38,0,'Skladište pica','Na_Prodaju',979.62207,-1253.5214,16.9422,1308.6289,-55.7301,1002.4958,18,320000,0,5,50,5,5,5,50,5,5,14,'Firma koja se bavi napitcima','Dostavljac pica',0),(39,0,'Skladište pica','Na_Prodaju',2420.3877,-1456.4822,23.9989,1308.6289,-55.7301,1002.4958,18,340000,0,5,50,5,5,5,50,5,5,12,'Firma koja se bavi napitcima','Dostavljac pica',0),(40,0,'Gradska Cistoca','Na_Prodaju',368.29705,-1348.7583,14.5048,1308.6289,-55.7301,1002.4958,18,340000,0,5,0,2,2,5,0,2,2,12,'Firma koja se bavi otpadom','Smetlar',0),(41,0,'Gradska Cistoca','Na_Prodaju',2440.6775,-1536.55,24,1308.6289,-55.7301,1002.4958,18,360000,0,5,0,2,2,5,0,2,2,13,'Firma koja se bavi otpadom','Smetlar',0),(42,0,'Gradska Cistoca','Na_Prodaju',2144.3521,-1904.0546,13.5531,1308.6289,-55.7301,1002.4958,18,355000,0,5,0,2,2,5,0,2,2,14,'Firma koja se bavi otpadom','Smetlar',0),(43,0,'Gradska Cistoca','Na_Prodaju',417.02093,-1729.3282,9.3721,1308.6289,-55.7301,1002.4958,18,345000,0,5,0,2,2,5,0,2,2,12,'Firma koja se bavi otpadom','Smetlar',0),(44,0,'Pizzerija','Na_Prodaju',1199.201,-918.14801,43.1235,372.3473,-133.3908,1001.4922,5,200000,0,5,50,10,5,5,50,10,5,10,'Firma koja se bavi prodajom pizza','Dostavljac pizze',0),(45,0,'Pizzerije','Na_Prodaju',2105.488,-1806.4988,13.5547,372.3473,-133.3908,1001.4922,5,245000,0,5,50,10,5,5,50,10,5,11,'Firma koja se bavi prodajom pizza','Dostavljac pizze',0),(46,0,'Pizzerija','Na_Prodaju',2139.4189,-1192.0107,23.9922,372.3473,-133.3908,1001.4922,5,230000,0,5,50,10,5,5,50,10,5,12,'Firma koja se bavi prodajom pizza','Dostavljac pizze',0),(47,0,'Pizzerija','Na_Prodaju',810.48506,-1616.166,13.5469,372.3473,-133.3908,1001.4922,5,210000,0,5,50,10,5,5,50,10,5,11,'Firma koja se bavi prodajom pizza','Dostavljac pizze',0),(48,0,'FastFood','Na_Prodaju',1186.6084,-1444.0695,13.5115,363.2838,-74.8807,1001.5078,10,360000,0,5,60,15,5,5,60,15,5,15,'Firma koja se bavi ugostiteljstvom','Dostavljac brze hrane',0),(49,0,'FastFood','Na_Prodaju',873.85071,-1565.4851,13.5333,363.2838,-74.8807,1001.5078,10,350000,0,5,60,15,5,5,60,15,5,15,'Firma koja se bavi ugostiteljstvom','Dostavljac brze hrane',0),(50,0,'FastFood','Na_Prodaju',1836.8267,-1417.4664,13.6016,363.2838,-74.8807,1001.5078,10,345000,0,5,60,15,5,5,60,15,5,14,'Firma koja se bavi ugostiteljstvom','Dostavljac brze hrane',0),(51,0,'FastFood','Na_Prodaju',1565.8301,-1171.4232,24.0953,363.2838,-74.8807,1001.5078,10,355000,0,5,60,15,5,5,60,15,5,14,'Firma koja se bavi ugostiteljstvom','Dostavljac brze hrane',0),(52,0,'HotDog','Na_Prodaju',1186.5762,-1454.4106,13.5469,377.0182,-192.9704,1000.6401,17,190000,0,5,50,5,2,5,50,5,2,9,'Firma koja se bavi HodDog-om','Prodavac HotDog-a',0),(53,0,'HotDog','Na_Prodaju',864.65035,-1573.1993,13.5538,377.0182,-192.9704,1000.6401,17,210000,0,5,50,5,2,5,50,5,2,9,'Firma koja se bavi HodDog-om','Prodavac HotDog-a',0),(54,0,'Slasticarnica','Na_Prodaju',1186.6467,-1432.4952,13.4536,377.0182,-192.9704,1000.6401,17,180000,0,5,50,2,2,5,50,2,2,10,'Firma koja se bavi sladoledima','Prodavac sladoleda',0),(55,0,'Slasticarnica','Na_Prodaju',850.71081,-1587.1754,13.5469,377.0182,-192.9704,1000.6401,17,200000,0,5,50,2,2,5,50,2,2,10,'Firma koja se bavi sladoledima','Prodavac sladoleda',0),(56,0,'Crkva','Na_Prodaju',822.42069,-1102.9697,25.8043,821.2485,-1102.8456,25.797,0,690000,0,20,30,0,5,20,30,0,5,20,'Bavi se sahranom osoba','Mrtvozornik',0),(57,0,'Novinarstvo','Na_Prodaju',1569.0505,-1334.7097,16.4844,-2158.5369,642.9866,1052.375,1,750000,0,25,100,10,0,25,100,10,0,25,'Bavi se novinarstvom','Novinar',0),(58,0,'Novinarstvo','Na_Prodaju',929.36805,-1420.3583,13.5469,-2158.5369,642.9866,1052.375,1,790000,0,25,100,10,0,25,100,10,0,23,'Bavi se novinarstvom','Novinar',0),(59,0,'Tiskara','Na_Prodaju',2357.8162,-1990.5071,13.5469,2169.461181,1618.798339,999.976562,1,470000,0,15,100,5,0,15,100,5,0,18,'Bavi se tiskom','Tiskar',0),(60,0,'Tiskara','Na_Prodaju',2506.718,-1746.2286,13.5203,2169.461181,1618.798339,999.976562,1,420000,0,15,100,5,0,15,100,5,0,17,'Bavi se tiskom','Tiskar',0),(61,0,'Autoprijevoz','Na_Prodaju',1380.0472,-1641.4755,13.5469,1308.6289,-55.7301,1002.4958,18,640000,0,5,100,5,5,5,100,5,5,17,'Bavi se transportom putnika','Vozac',0),(62,0,'Autoprijevoz','Na_Prodaju',987.618,-1356.8237,13.5844,1308.6289,-55.7301,1002.4958,18,615000,0,5,100,5,5,5,100,5,5,18,'Bavi se transportom putnika','Vozac',0),(63,0,'Policija-LS','Na_Prodaju',1543.3641,-1663.7976,13.4399,246.4181,107.4642,1003.2188,10,615000,0,5,100,5,5,5,100,5,5,25,'Firma koja se bavi zlocinom','Nema',0),(64,0,'Osiguranje','Na_Prodaju',1015.2757,-1558.9274,14.8657,834.052429,7.3569,1004.187011,3,815000,0,5,100,5,5,5,100,5,5,15,'Firma koja se bavi osiguranjem','Nema',0),(65,0,'Osiguranje','Na_Prodaju',511.75704,-1510.9346,14.5669,834.052429,7.3569,1004.187011,3,825000,0,5,100,5,5,5,100,5,5,15,'Firma koja se bavi osiguranjem','Nema',0),(66,0,'Oldtimeri','Na_Prodaju',2770.6294,-1628.7228,12.1775,226.293991,-7.431529,1002.210937,5,670000,0,5,50,3,3,5,50,3,3,15,'Firma koja se bavi prodajom auta','Nema',0),(67,0,'Motori','Na_Prodaju',2131.7295,-1151.3229,24.0592,226.293991,-7.431529,1002.210937,5,700000,0,5,50,3,3,5,50,3,3,15,'Firma koja se bavi prodajom auta','Nema',0),(68,0,'Sportski auti','Na_Prodaju',1852.3068,-1092.7682,23.8281,226.293991,-7.431529,1002.210937,5,800000,0,5,50,3,3,5,50,3,3,16,'Firma koja se bavi prodajom auta','Nema',0),(69,0,'Sportski motori','Na_Prodaju',1852.3076,-1145.1433,23.8336,226.293991,-7.431529,1002.210937,5,900000,0,5,50,3,3,5,50,3,3,17,'Firma koja se bavi prodajom auta','Nema',0),(70,0,'4x4 Dzipovi','Na_Prodaju',1118.0951,-922.48009,43.3906,226.293991,-7.431529,1002.210937,5,850000,0,5,50,3,3,5,50,3,3,16,'Firma koja se bavi prodajom auta','Nema',0),(71,0,'Polovna vozila','Na_Prodaju',351.57031,-1351.0731,14.5078,226.293991,-7.431529,1002.210937,5,810000,0,5,50,3,3,5,50,3,3,15,'Firma koja se bavi prodajom auta','Nema',0),(72,0,'Quad&Choppers','Na_Prodaju',387.17082,-1818.0227,7.841,226.293991,-7.431529,1002.210937,5,820000,0,5,50,3,3,5,50,3,3,16,'Firma koja se bavi prodajom auta','Nema',0),(73,0,'Auto-Moto Burza','Na_Prodaju',1727.0503,-1637.0219,20.2174,-2158.5369,642.9866,1052.375,1,1000000,0,25,100,5,0,25,100,5,0,23,'Bavi se posrednistvom','Nema',0),(74,0,'Zenska odjeca','Na_Prodaju',2139.217,-1742.7756,13.5524,161.4014,-96.4758,1001.8047,18,550000,0,5,25,5,2,5,25,5,2,15,'Prodaja odjevnih predmeta','Nema',0),(75,0,'Gang odjeca','Na_Prodaju',2292.3767,-1722.6871,13.5469,161.4014,-96.4758,1001.8047,18,570000,0,5,25,5,2,5,25,5,2,16,'Prodaja odjevnih predmeta','Nema',0),(76,0,'Luksuzna odjeca','Na_Prodaju',478.786,-1538.8036,19.3867,161.4014,-96.4758,1001.8047,18,560000,0,5,25,5,2,5,25,5,2,17,'Prodaja odjevnih predmeta','Nema',0),(77,0,'Obicna odjeca','Na_Prodaju',805.58062,-1067.2711,24.7381,161.4014,-96.4758,1001.8047,18,530000,0,5,25,5,2,5,25,5,2,15,'Prodaja odjevnih predmeta','Nema',0),(78,0,'Zabavna odjeca','Na_Prodaju',776.43036,-1036.179,24.2758,161.4014,-96.4758,1001.8047,18,570000,0,5,25,5,2,5,25,5,2,16,'Prodaja odjevnih predmeta','Nema',0),(79,0,'Oruzarnica','Na_Prodaju',1368.9985,-1279.7161,13.5469,316.3338,-169.7982,999.601,6,900000,0,5,25,5,2,5,25,5,2,19,'Firma koja prodaje oruzja','Nema',0),(80,0,'Oruzarnica','Na_Prodaju',1793.0702,-1163.4518,23.8281,316.3338,-169.7982,999.601,6,870000,0,5,25,5,2,5,25,5,2,21,'Firma koja prodaje oruzja','Nema',0),(81,0,'GunShop','Na_Prodaju',2424.2358,-1742.7896,13.5458,316.3338,-169.7982,999.601,6,920000,0,5,25,5,2,5,25,5,2,20,'Firma koja prodaje oruzja','Nema',0),(82,0,'GunShop','Na_Prodaju',2002.7612,-1761.96,13.5391,316.3338,-169.7982,999.601,6,890000,0,5,25,5,2,5,25,5,2,19,'Firma koja prodaje oruzja','Nema',0),(83,0,'Trgovina','Na_Prodaju',1315.4714,-897.68109,39.5781,-26.0832,-140.9527,1003.5469,16,600000,0,10,50,15,5,10,50,15,5,19,'Firma koja se bavi trgovinom','Nema',0),(84,0,'Trgovina','Na_Prodaju',1352.3604,-1759.2533,13.5078,-26.0832,-140.9527,1003.5469,16,630000,0,10,50,15,5,10,50,15,5,19,'Firma koja se bavi trgovinom','Nema',0),(85,0,'Trgovina','Na_Prodaju',1833.7765,-1842.5593,13.5781,-26.0832,-140.9527,1003.5469,16,620000,0,10,50,15,5,10,50,15,5,19,'Firma koja se bavi trgovinom','Nema',0),(86,0,'Trgovina','Na_Prodaju',2095.7876,-1359.5157,23.9844,-26.0832,-140.9527,1003.5469,16,590000,0,10,50,15,5,10,50,15,5,19,'Firma koja se bavi trgovinom','Nema',0),(87,0,'Streljana','Na_Prodaju',2352.0134,-1412.1017,23.9924,304.0669,-141.855,1004.0625,7,620000,0,5,20,5,5,5,20,5,5,13,'Firma koja se bavi oruzjem','Nema',0),(88,0,'Streljana','Na_Prodaju',1154.7316,-1440.2813,15.7969,304.0669,-141.855,1004.0625,7,600000,0,5,20,5,5,5,20,5,5,13,'Firma koja se bavi oruzjem','Nema',0),(89,0,'Elektronika','Na_Prodaju',2313.5129,-1347.5931,24.0226,-2240.4685,137.06044,1035.414062,6,720000,0,10,25,2,2,10,25,2,2,13,'Firma se bavi elektronikom','Nema',0),(90,0,'Elektronika','Na_Prodaju',1673.6406,-1171.2117,23.9657,-2240.4685,137.06044,1035.414062,6,710000,0,10,25,2,2,10,25,2,2,13,'Firma se bavi elektronikom','Nema',0),(91,0,'Seville Families','Mafija',1980.3757,-1718.978,17.0304,2807.6348,-1174.3596,1025.5703,8,0,0,0,0,0,0,0,0,0,0,0,'Zatvorena firma','Nema',0),(92,0,'Los Aztecas','Mafija',2495.3086,-1424.5778,29.0162,2807.6348,-1174.3596,1025.5703,8,0,0,0,0,0,0,0,0,0,0,0,'Zatvorena firma','Nema',0),(93,0,'Vagos','Mafija',2259.4802,-1019.0441,59.2976,2807.6348,-1174.3596,1025.5703,8,0,0,0,0,0,0,0,0,0,0,0,'Zatvorena firma','Nema',0),(94,0,'Rifa','Mafija',2808.0247,-1175.9143,25.3817,2807.6348,-1174.3596,1025.5703,8,0,0,0,0,0,0,0,0,0,0,0,'Zatvorena firma','Nema',0),(95,0,'PayNSpray','Na_Prodaju',2440.5427,-1472.5122,24,2542.592773,-1303.89001,1025.070312,2,700000,0,5,50,3,2,5,50,3,2,11,'Firma se bavi lakiranjem','Nema',0),(96,0,'Autolimar','Na_Prodaju',2114.9487,-1742.4474,13.5547,2542.592773,-1303.89001,1025.070312,2,720000,0,5,50,3,2,5,50,3,2,11,'Firma se bavi autolimarijom','Nema',0),(97,0,'Mehanicar','Na_Prodaju',2494.0391,-1464.7142,24.0254,2542.592773,-1303.89001,1025.070312,2,820000,0,5,50,3,2,5,50,3,2,11,'Firma koja se mehanikom','Mehanicar',0),(98,0,'Tune Shop','Na_Prodaju',1299.5182,-1234.2566,14.2891,1308.6289,-55.7301,1002.4958,18,620000,0,5,50,5,5,5,50,5,5,18,'Nadogradnja vozila','Nema',0),(99,0,'Oglasnik','Na_Prodaju',1317.1621,-1184.1138,23.5934,-2158.5369,642.9866,1052.375,1,700000,0,25,100,5,0,25,100,5,0,13,'Bavi se oglasavanjem','Nema',0),(100,0,'Oglasnik','Na_Prodaju',1207.5044,-1439.1293,13.3828,-2158.5369,642.9866,1052.375,1,800000,0,25,100,5,0,25,100,5,0,14,'Bavi se oglasavanjem','Nema',0),(101,0,'Oglasnik','Na_Prodaju',1151.7148,-1772.6787,16.5992,-2158.5369,642.9866,1052.375,1,820000,0,25,100,5,0,25,100,5,0,15,'Bavi se oglasavanjem','Nema',0),(102,0,'Oglasnik','Na_Prodaju',1675.4139,-1640.283,14.2266,-2158.5369,642.9866,1052.375,1,740000,0,25,100,5,0,25,100,5,0,16,'Bavi se oglasavanjem','Nema',0),(103,0,'Burza','Na_Prodaju',1207.504,-1459.8661,13.3828,2315.95288,-1.618173,26.742187,0,1400000,0,10,100,5,5,10,100,5,5,17,'Firma se bavi prometom robe','Nema',0),(104,0,'Burza','Na_Prodaju',1156.3132,-1772.6787,16.5992,2315.95288,-1.618173,26.742187,0,1300000,0,10,100,5,5,10,100,5,5,17,'Firma se bavi prometom robe','Nema',0),(105,0,'Burza','Na_Prodaju',1675.4136,-1636.7946,14.2266,2315.95288,-1.618173,26.742187,0,1200000,0,10,100,5,5,10,100,5,5,17,'Firma se bavi prometom robe','Nema',0),(106,0,'Burza','Na_Prodaju',1684.4451,-1340.6917,17.4403,2315.95288,-1.618173,26.742187,0,1100000,0,10,100,5,5,10,100,5,5,17,'Firma se bavi prometom robe','Nema',0),(107,0,'BIRO','Na_Prodaju',1186.5118,-1474.4482,13.5469,322.197998,302.497985,999.148437,5,900000,0,50,100,5,5,50,100,5,5,12,'Firma za zaposljavanje','Nema',0),(108,0,'BIRO','Na_Prodaju',1154.0093,-1772.6787,16.5992,322.197998,302.497985,999.148437,5,900000,0,50,100,5,5,50,100,5,5,12,'Firma za zaposljavanje','Nema',0),(109,0,'BIRO','Na_Prodaju',1675.4132,-1633.2725,14.2266,322.197998,302.497985,999.148437,5,900000,0,50,100,5,5,50,100,5,5,12,'Firma za zaposljavanje','Nema',0),(110,0,'BIRO','Na_Prodaju',1684.4441,-1345.744,17.4341,322.197998,302.497985,999.148437,5,900000,0,50,100,5,5,50,100,5,5,12,'Firma za zaposljavanje','Nema',0),(111,0,'Smetliste','Na_Prodaju',2799.7415,-2387.947,13.6307,322.197998,302.497985,999.148437,5,700000,0,50,100,5,5,50,100,5,5,9,'Firma za smece','Nema',0);
/*!40000 ALTER TABLE `bizz` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dovedenigrac`
--

DROP TABLE IF EXISTS `dovedenigrac`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dovedenigrac` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `doveo` varchar(24) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `doveden` varchar(24) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dovedenigrac`
--

LOCK TABLES `dovedenigrac` WRITE;
/*!40000 ALTER TABLE `dovedenigrac` DISABLE KEYS */;
/*!40000 ALTER TABLE `dovedenigrac` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `house`
--

DROP TABLE IF EXISTS `house`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `house` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `hBought` int NOT NULL,
  `hOwner` varchar(24) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `hInt` int NOT NULL,
  `hPosX` double NOT NULL,
  `hPosY` double NOT NULL,
  `hPosZ` double NOT NULL,
  `hPrice` int NOT NULL,
  `hLevel` int NOT NULL,
  `hPosta` int NOT NULL,
  `hSmece` int NOT NULL,
  `hNovine` int NOT NULL,
  `hPice` int NOT NULL,
  `hLocked` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `house`
--

LOCK TABLES `house` WRITE;
/*!40000 ALTER TABLE `house` DISABLE KEYS */;
INSERT INTO `house` VALUES (1,0,'Na_Prodaju',2,2018.0481,-1629.8951,14.0426,250000,3,8,30,7,10,0),(2,0,'Na_Prodaju',2,2016.5424,-1641.6805,14.1129,250000,3,8,30,7,10,0),(3,0,'Na_Prodaju',2,2013.5782,-1656.4794,14.1363,250000,3,8,30,7,10,0),(4,0,'Na_Prodaju',2,2018.2427,-1703.2299,14.2344,250000,3,8,30,7,10,0),(5,0,'Na_Prodaju',2,2016.2008,-1717.0278,14.125,250000,3,8,30,7,10,0),(6,0,'Na_Prodaju',2,2015.3521,-1732.5614,14.2344,250000,3,8,30,7,10,0),(7,0,'Na_Prodaju',2,2067.0498,-1731.6143,14.2066,250000,3,8,30,7,10,0),(8,0,'Na_Prodaju',2,2066.2415,-1717.1313,14.1363,250000,3,8,30,7,10,0),(9,0,'Na_Prodaju',3,2065.1001,-1703.5552,14.1484,650000,3,10,40,8,12,0),(10,0,'Na_Prodaju',2,2066.7361,-1656.5082,14.1328,250000,3,8,30,7,10,0),(11,0,'Na_Prodaju',2,2067.5647,-1643.7267,14.1363,250000,3,8,30,7,10,0),(12,0,'Na_Prodaju',2,2067.6987,-1628.8665,14.2066,250000,3,8,30,7,10,0),(13,0,'Na_Prodaju',2,2244.5278,-1637.6381,16.2379,250000,3,8,30,7,10,0),(14,0,'Na_Prodaju',2,2257.1133,-1643.9412,15.8082,250000,3,8,30,7,10,0),(15,0,'Na_Prodaju',2,2282.3601,-1641.214,15.8898,250000,3,8,30,7,10,0),(16,0,'Na_Prodaju',2,2362.9006,-1643.1423,14.3516,250000,3,8,30,7,10,0),(17,0,'Na_Prodaju',2,2393.1914,-1646.0332,13.9051,250000,3,8,30,7,10,0),(18,0,'Na_Prodaju',2,2413.905,-1646.7876,14.0119,250000,3,8,30,7,10,0),(19,0,'Na_Prodaju',2,2451.9004,-1641.4104,14.0662,250000,3,8,30,7,10,0),(20,0,'Na_Prodaju',2,2469.5054,-1646.3468,13.7801,250000,3,8,30,7,10,0),(21,0,'Na_Prodaju',4,2486.4338,-1644.5326,14.0772,900000,3,15,50,10,15,0),(22,0,'Na_Prodaju',2,2498.4648,-1642.2527,14.1131,250000,3,8,30,7,10,0),(23,0,'Na_Prodaju',2,2513.7556,-1650.2848,14.3557,250000,3,8,30,7,10,0),(24,0,'Na_Prodaju',2,2524.7073,-1658.6403,15.824,250000,3,8,30,7,10,0),(25,0,'Na_Prodaju',2,2523.2725,-1679.3666,15.497,250000,3,8,30,7,10,0),(26,0,'Na_Prodaju',2,2514.314,-1691.6233,14.046,250000,3,8,30,7,10,0),(27,0,'Na_Prodaju',4,2495.3696,-1691.1403,14.7656,900000,3,15,50,10,15,0),(28,0,'Na_Prodaju',3,2459.4165,-1691.6638,13.5464,650000,3,10,40,8,12,0),(29,0,'Na_Prodaju',2,2408.9666,-1674.9362,14.375,250000,3,8,30,7,10,0),(30,0,'Na_Prodaju',2,2384.6201,-1675.8363,15.2457,250000,3,8,30,7,10,0),(31,0,'Na_Prodaju',2,2368.2429,-1675.3462,14.1682,250000,3,8,30,7,10,0),(32,0,'Na_Prodaju',2,2326.8826,-1681.9647,14.9297,250000,3,8,30,7,10,0),(33,0,'Na_Prodaju',2,2306.9717,-1679.2003,14.3316,250000,3,8,30,7,10,0),(34,0,'Na_Prodaju',2,2308.9114,-1714.3303,14.9801,250000,3,8,30,7,10,0),(35,0,'Na_Prodaju',2,2326.8027,-1716.702,14.2379,250000,3,8,30,7,10,0),(36,0,'Na_Prodaju',2,2385.3975,-1711.6553,14.2422,250000,3,8,30,7,10,0),(37,0,'Na_Prodaju',2,2402.55,-1714.9348,14.1328,250000,3,8,30,7,10,0),(38,0,'Na_Prodaju',2,2465.0962,-1995.7511,14.0193,250000,3,8,30,7,10,0),(39,0,'Na_Prodaju',2,2483.4221,-1995.3444,13.8343,250000,3,8,30,7,10,0),(40,0,'Na_Prodaju',2,2508.2813,-1998.3647,13.9025,250000,3,8,30,7,10,0),(41,0,'Na_Prodaju',2,2524.3972,-1998.3556,14.1131,250000,3,8,30,7,10,0),(42,0,'Na_Prodaju',2,2522.7,-2019.0519,14.0744,250000,3,8,30,7,10,0),(43,0,'Na_Prodaju',2,2507.8362,-2021.0505,14.2101,250000,3,8,30,7,10,0),(44,0,'Na_Prodaju',2,2486.437,-2021.5516,13.9988,250000,3,8,30,7,10,0),(45,0,'Na_Prodaju',2,2465.3398,-2020.7937,14.1242,250000,3,8,30,7,10,0),(46,0,'Na_Prodaju',2,2437.8967,-2020.8444,13.9025,250000,3,8,30,7,10,0),(47,0,'Na_Prodaju',3,1895.4086,-2068.9177,15.6689,650000,3,10,40,8,12,0),(48,0,'Na_Prodaju',3,1873.5385,-2070.7571,15.4971,650000,3,10,40,8,12,0),(49,0,'Na_Prodaju',3,1851.7916,-2070.4563,15.4812,650000,3,10,40,8,12,0),(50,0,'Na_Prodaju',2,1801.9502,-2098.936,14.021,250000,3,8,30,7,10,0),(51,0,'Na_Prodaju',2,1781.4386,-2101.2661,14.0566,250000,3,8,30,7,10,0),(52,0,'Na_Prodaju',2,1762.4012,-2101.9834,13.857,250000,3,8,30,7,10,0),(53,0,'Na_Prodaju',2,1734.1266,-2097.9753,14.0366,250000,3,8,30,7,10,0),(54,0,'Na_Prodaju',2,1711.5714,-2101.2341,14.021,250000,3,8,30,7,10,0),(55,0,'Na_Prodaju',3,1684.8035,-2098.1555,13.8343,650000,3,10,40,8,12,0),(56,0,'Na_Prodaju',2,1667.4777,-2106.9392,14.0723,250000,3,8,30,7,10,0),(57,0,'Na_Prodaju',2,1673.6331,-2122.4202,14.146,250000,3,8,30,7,10,0),(58,0,'Na_Prodaju',2,1695.4951,-2125.8367,13.8101,250000,3,8,30,7,10,0),(59,0,'Na_Prodaju',2,1715.1328,-2125.4517,14.0566,250000,3,8,30,7,10,0),(60,0,'Na_Prodaju',2,1734.7201,-2130.3604,14.021,250000,3,8,30,7,10,0),(61,0,'Na_Prodaju',2,1761.1746,-2125.4517,14.0566,250000,3,8,30,7,10,0),(62,0,'Na_Prodaju',3,1782.0979,-2126.509,14.0679,650000,3,10,40,8,12,0),(63,0,'Na_Prodaju',2,1804.1707,-2124.9033,13.9424,250000,3,8,30,7,10,0),(64,0,'Na_Prodaju',2,1851.8989,-2134.8359,15.3882,250000,3,8,30,7,10,0),(65,0,'Na_Prodaju',2,1872.5779,-2132.9001,15.482,250000,3,8,30,7,10,0),(66,0,'Na_Prodaju',2,1894.2727,-2133.2048,15.4663,250000,3,8,30,7,10,0),(67,0,'Na_Prodaju',2,1938.5403,-1911.3741,15.2568,250000,3,8,30,7,10,0),(68,0,'Na_Prodaju',2,1928.6158,-1915.9033,15.2568,250000,3,8,30,7,10,0),(69,0,'Na_Prodaju',2,1913.4976,-1911.9025,15.2568,250000,3,8,30,7,10,0),(70,0,'Na_Prodaju',2,1891.9215,-1914.3947,15.2568,250000,3,8,30,7,10,0),(71,0,'Na_Prodaju',2,1872.2655,-1911.7859,15.2568,250000,3,8,30,7,10,0),(72,0,'Na_Prodaju',2,1854.059,-1914.2632,15.2568,250000,3,8,30,7,10,0),(73,0,'Na_Prodaju',4,2148.9363,-1484.8708,26.6241,900000,3,15,50,10,15,0),(74,0,'Na_Prodaju',2,2146.7976,-1470.4773,26.0426,250000,3,8,30,7,10,0),(75,0,'Na_Prodaju',2,2152.2156,-1446.3712,26.1051,250000,3,8,30,7,10,0),(76,0,'Na_Prodaju',2,2149.8577,-1433.7375,26.0703,250000,3,8,30,7,10,0),(77,0,'Na_Prodaju',2,2150.9231,-1419.0929,25.9219,250000,3,8,30,7,10,0),(78,0,'Na_Prodaju',2,2151.1846,-1400.6694,26.1285,250000,3,8,30,7,10,0),(79,0,'Na_Prodaju',3,2129.6482,-1361.6864,26.1363,650000,3,10,40,8,12,0),(80,0,'Na_Prodaju',3,2147.7158,-1366.1205,25.9723,650000,3,10,40,8,12,0),(81,0,'Na_Prodaju',3,2185.1714,-1363.7067,26.1598,650000,3,10,40,8,12,0),(82,0,'Na_Prodaju',3,2202.7878,-1363.6708,26.191,650000,3,10,40,8,12,0),(83,0,'Na_Prodaju',3,2196.2146,-1404.0354,25.9488,650000,3,10,40,8,12,0),(84,0,'Na_Prodaju',3,2188.5457,-1419.2543,26.1563,650000,3,10,40,8,12,0),(85,0,'Na_Prodaju',3,2194.3506,-1442.9359,26.0738,650000,3,10,40,8,12,0),(86,0,'Na_Prodaju',3,2191.1042,-1455.8591,26,650000,3,10,40,8,12,0),(87,0,'Na_Prodaju',3,2190.4441,-1470.3518,25.9141,650000,3,10,40,8,12,0),(88,0,'Na_Prodaju',3,2190.3159,-1487.6107,26.1051,650000,3,10,40,8,12,0),(89,0,'Na_Prodaju',2,2232.5435,-1469.3357,24.5816,250000,3,8,30,7,10,0),(90,0,'Na_Prodaju',2,2247.7583,-1469.335,24.4801,250000,3,8,30,7,10,0),(91,0,'Na_Prodaju',2,2263.9585,-1469.3359,24.3707,250000,3,8,30,7,10,0),(92,0,'Na_Prodaju',2,2256.4612,-1397.2415,24.5738,250000,3,8,30,7,10,0),(93,0,'Na_Prodaju',2,2243.552,-1397.2433,24.5738,250000,3,8,30,7,10,0),(94,0,'Na_Prodaju',2,2230.4385,-1397.2428,24.5738,250000,3,8,30,7,10,0),(95,0,'Na_Prodaju',3,2250.2573,-1280.0452,25.4766,650000,3,10,40,8,12,0),(96,0,'Na_Prodaju',3,2230.1401,-1280.0648,25.6285,650000,3,10,40,8,12,0),(97,0,'Na_Prodaju',3,2207.9543,-1280.8199,25.1207,650000,3,10,40,8,12,0),(98,0,'Na_Prodaju',3,2191.5085,-1275.6008,25.1563,650000,3,10,40,8,12,0),(99,0,'Na_Prodaju',2,2150.2561,-1285.0427,24.5269,250000,3,8,30,7,10,0),(100,0,'Na_Prodaju',3,2132.29,-1280.0454,25.8906,650000,3,10,40,8,12,0),(101,0,'Na_Prodaju',3,2111.3076,-1278.9785,25.8359,650000,3,10,40,8,12,0),(102,0,'Na_Prodaju',3,2090.9653,-1277.8356,26.1797,650000,3,10,40,8,12,0),(103,0,'Na_Prodaju',3,2100.8369,-1321.8923,25.9531,650000,3,10,40,8,12,0),(104,0,'Na_Prodaju',4,2126.7009,-1320.8674,26.6241,900000,3,15,50,10,15,0),(105,0,'Na_Prodaju',3,2148.519,-1320.0837,26.0738,650000,3,10,40,8,12,0),(106,0,'Na_Prodaju',3,2090.7407,-1235.1771,26.0191,650000,3,10,40,8,12,0),(107,0,'Na_Prodaju',3,2110.8982,-1244.3997,25.8516,650000,3,10,40,8,12,0),(108,0,'Na_Prodaju',2,2133.343,-1232.9994,24.4219,250000,3,8,30,7,10,0),(109,0,'Na_Prodaju',3,2153.7847,-1243.8059,25.3672,650000,3,10,40,8,12,0),(110,0,'Na_Prodaju',2,2191.7888,-1239.2355,24.4879,250000,3,8,30,7,10,0),(111,0,'Na_Prodaju',3,2209.7053,-1240.2474,24.4801,650000,3,10,40,8,12,0),(112,0,'Na_Prodaju',3,2229.5994,-1241.6107,25.6563,650000,3,10,40,8,12,0),(113,0,'Na_Prodaju',3,2249.8699,-1238.9153,25.8984,650000,3,10,40,8,12,0),(114,0,'Na_Prodaju',3,1421.8228,-886.2308,50.6863,650000,3,10,40,8,12,0),(115,0,'Na_Prodaju',3,1468.5747,-906.1844,54.8359,650000,3,10,40,8,12,0),(116,0,'Na_Prodaju',3,1535.7018,-885.2335,57.6575,650000,3,10,40,8,12,0),(117,0,'Na_Prodaju',3,1540.4713,-851.4037,64.3361,650000,3,10,40,8,12,0),(118,0,'Na_Prodaju',3,1535.0352,-800.1815,72.8495,650000,3,10,40,8,12,0),(119,0,'Na_Prodaju',3,1527.8381,-772.603,80.5781,650000,3,10,40,8,12,0),(120,0,'Na_Prodaju',5,1497.0254,-687.892,95.5633,1200000,3,0,0,0,0,0),(121,0,'Na_Prodaju',5,1442.6515,-628.8315,95.7186,1200000,3,0,0,0,0,0),(122,0,'Na_Prodaju',5,1332.1075,-633.5076,109.1349,1200000,3,0,0,0,0,0),(123,0,'Na_Prodaju',5,1094.9271,-647.9142,113.6484,1200000,3,0,0,0,0,0),(124,0,'Na_Prodaju',5,1045.1055,-642.9492,120.1172,1200000,3,0,0,0,0,0),(125,0,'Na_Prodaju',5,980.425,-677.301,121.9763,1200000,3,0,0,0,0,0),(126,0,'Na_Prodaju',4,946.2943,-710.7085,122.6199,900000,3,15,50,10,15,0),(127,0,'Na_Prodaju',4,897.9218,-677.1144,116.8904,900000,3,15,50,10,15,0),(128,0,'Na_Prodaju',4,867.5215,-717.5938,105.6797,900000,3,15,50,10,15,0),(129,0,'Na_Prodaju',4,847.9601,-745.474,94.9693,900000,3,15,50,10,15,0),(130,0,'Na_Prodaju',4,808.238,-759.2994,76.5314,900000,3,15,50,10,15,0),(131,0,'Na_Prodaju',3,785.9301,-828.5884,70.2896,650000,3,10,40,8,12,0),(132,0,'Na_Prodaju',4,891.1844,-783.1602,101.3138,900000,3,15,50,10,15,0),(133,0,'Na_Prodaju',4,977.3964,-771.7177,112.2026,900000,3,15,50,10,15,0),(134,1,'Luka_Matkic',4,1112.6425,-742.1184,100.1329,900000,3,15,50,10,15,1),(135,0,'Na_Prodaju',3,1034.8291,-813.1779,101.8516,650000,3,10,40,8,12,0),(136,0,'Na_Prodaju',3,989.7539,-828.6821,95.4686,650000,3,10,40,8,12,0),(137,0,'Na_Prodaju',3,937.8214,-848.736,93.5772,650000,3,10,40,8,12,0),(138,0,'Na_Prodaju',3,923.9282,-853.4599,93.4565,650000,3,10,40,8,12,0),(139,0,'Na_Prodaju',3,827.7906,-857.9911,70.3308,650000,3,10,40,8,12,0),(140,0,'Na_Prodaju',4,835.969,-894.8676,68.7689,900000,3,15,50,10,15,0),(141,0,'Na_Prodaju',3,724.7998,-999.436,52.7344,650000,3,10,40,8,12,0),(142,0,'Na_Prodaju',3,700.2651,-1060.3241,49.4217,650000,3,10,40,8,12,0),(143,0,'Na_Prodaju',5,300.2755,-1154.4824,81.3911,1200000,3,0,0,0,0,0),(144,0,'Na_Prodaju',5,251.4837,-1220.1768,76.1024,1200000,3,0,0,0,0,0),(145,0,'Na_Prodaju',5,253.1635,-1270.0308,74.4306,1200000,3,0,0,0,0,0),(146,0,'Na_Prodaju',5,219.2365,-1249.8037,78.3364,1200000,3,0,0,0,0,0),(147,0,'Na_Prodaju',5,189.638,-1308.1396,70.2494,1200000,3,0,0,0,0,0),(148,0,'Na_Prodaju',5,254.3881,-1367.1394,53.1094,1200000,3,0,0,0,0,0),(149,0,'Na_Prodaju',5,298.8327,-1338.5151,53.4415,1200000,3,0,0,0,0,0),(150,0,'Na_Prodaju',4,416.7525,-1154.1084,76.6876,900000,3,15,50,10,15,0);
/*!40000 ALTER TABLE `house` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rentcar`
--

DROP TABLE IF EXISTS `rentcar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rentcar` (
  `cSQLID` bigint unsigned NOT NULL AUTO_INCREMENT,
  `cModel` int NOT NULL,
  `cOwner` varchar(24) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `cPosX` double NOT NULL,
  `cPosY` double NOT NULL,
  `cPosZ` double NOT NULL,
  `cPosA` double NOT NULL,
  `cColor1` int NOT NULL,
  `cColor2` int NOT NULL,
  `cDestroyed` int NOT NULL,
  `cPrice` int NOT NULL,
  `cDoors` int NOT NULL,
  `cPanels` int NOT NULL,
  `cTires` int NOT NULL,
  `cLights` int NOT NULL,
  `cLocked` int NOT NULL,
  `cFuel` double NOT NULL,
  `cHealth` double NOT NULL,
  `cMod0` int NOT NULL,
  `cMod1` int NOT NULL,
  `cMod2` int NOT NULL,
  `cMod3` int NOT NULL,
  `cMod4` int NOT NULL,
  `cMod5` int NOT NULL,
  `cMod6` int NOT NULL,
  `cMod7` int NOT NULL,
  `cMod8` int NOT NULL,
  `cMod9` int NOT NULL,
  `cMod10` int NOT NULL,
  `cMod11` int NOT NULL,
  `cMod12` int NOT NULL,
  `cMod13` int NOT NULL,
  PRIMARY KEY (`cSQLID`),
  UNIQUE KEY `cSQLID` (`cSQLID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rentcar`
--

LOCK TABLES `rentcar` WRITE;
/*!40000 ALTER TABLE `rentcar` DISABLE KEYS */;
INSERT INTO `rentcar` VALUES (2,415,'Goldie',1864.49414,-1095.062622,23.4076,180,1,1,0,670000,768,17825808,0,4,0,4.9,947.841552,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1),(3,402,'Paul_Jonson',1864.494018,-1095.062622,23.4076,180,86,86,0,450250,0,0,0,0,0,4.6,803.017333,1010,1087,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1),(4,535,'Luka_Matkic',1109.158203,-732.12799,100.128601,90.791145,1,1,0,560250,0,0,0,0,1,2.000002,1000,1114,1078,1081,1117,1110,1087,1010,1086,1119,1121,-1,-1,-1,-1);
/*!40000 ALTER TABLE `rentcar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `server`
--

DROP TABLE IF EXISTS `server`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `server` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `MostOnline` int NOT NULL,
  `AllHours` int NOT NULL,
  `OnlineTime` int NOT NULL,
  `Bans` int NOT NULL,
  `Kicks` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `server`
--

LOCK TABLES `server` WRITE;
/*!40000 ALTER TABLE `server` DISABLE KEYS */;
INSERT INTO `server` VALUES (1,4,32,597,0,4);
/*!40000 ALTER TABLE `server` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(24) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `cash` int NOT NULL DEFAULT '10000',
  `password` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `kills` int NOT NULL DEFAULT '0',
  `deaths` int NOT NULL DEFAULT '0',
  `skin` int NOT NULL,
  `level` int NOT NULL DEFAULT '1',
  `gender` int NOT NULL,
  `state` int NOT NULL,
  `godine` int NOT NULL,
  `posao` int NOT NULL DEFAULT '0',
  `posaolevel` int NOT NULL DEFAULT '1',
  `vozackamotori` int NOT NULL DEFAULT '0',
  `vozackaauti` int NOT NULL DEFAULT '0',
  `vozackamalikamioni` int NOT NULL DEFAULT '0',
  `vozackavelikikamioni` int NOT NULL DEFAULT '0',
  `vozackaavioni` int NOT NULL DEFAULT '0',
  `vozackahelihopteri` int NOT NULL DEFAULT '0',
  `vozackabarke` int NOT NULL DEFAULT '0',
  `vozackaspecvozila` int NOT NULL DEFAULT '0',
  `vozackabus` int NOT NULL DEFAULT '0',
  `posx` int NOT NULL,
  `posy` int NOT NULL,
  `posz` int NOT NULL,
  `posa` int NOT NULL,
  `interior` int NOT NULL,
  `vw` int NOT NULL,
  `jobquest1` int NOT NULL DEFAULT '0',
  `jobquest2` int NOT NULL DEFAULT '0',
  `jobquest3` int NOT NULL DEFAULT '0',
  `jobquest4` int NOT NULL DEFAULT '0',
  `jobquest5` int NOT NULL DEFAULT '0',
  `lottodobitak` int NOT NULL DEFAULT '0',
  `drunk` int NOT NULL DEFAULT '0',
  `glad` int NOT NULL DEFAULT '100',
  `admin_level` int NOT NULL DEFAULT '0',
  `osiguranje` int NOT NULL DEFAULT '0',
  `mafija_id` int NOT NULL DEFAULT '0',
  `mafija_level` int NOT NULL DEFAULT '1',
  `mafija_leader` int NOT NULL DEFAULT '0',
  `isgamemaster` int NOT NULL DEFAULT '0',
  `ispromoter` int NOT NULL DEFAULT '0',
  `bankanovac` int NOT NULL DEFAULT '-1',
  `dozvolapistolj` int NOT NULL DEFAULT '0',
  `dozvolaautomat` int NOT NULL DEFAULT '0',
  `dozvolajurisna` int NOT NULL DEFAULT '0',
  `dozvolapuska` int NOT NULL DEFAULT '0',
  `dozvolashotgun` int NOT NULL DEFAULT '0',
  `vokitoki` int NOT NULL DEFAULT '0',
  `vokitokif1` int NOT NULL DEFAULT '0',
  `vokitokif2` int NOT NULL DEFAULT '0',
  `cigarete` int NOT NULL DEFAULT '0',
  `upaljac` int NOT NULL DEFAULT '0',
  `mobitel` int NOT NULL DEFAULT '-1',
  `mobitelcash` int NOT NULL DEFAULT '0',
  `imenik` int NOT NULL DEFAULT '0',
  `mobitelstate` int NOT NULL DEFAULT '0',
  `organizacija` int NOT NULL DEFAULT '0',
  `organizacijalevel` int NOT NULL DEFAULT '1',
  `organizacijaleader` int NOT NULL DEFAULT '0',
  `wanted` int NOT NULL DEFAULT '0',
  `zatvor` int NOT NULL DEFAULT '-1',
  `lastcrime` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT 'Nema_zlocina',
  `lastcrimereport` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT 'Nema_imena',
  `mafijapd` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT 'Nema_mafije',
  `mafijapdreport` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT 'Nema_imena',
  `orgquest1` int NOT NULL DEFAULT '0',
  `orgquest2` int NOT NULL DEFAULT '0',
  `orgquest3` int NOT NULL DEFAULT '0',
  `orgquest4` int NOT NULL DEFAULT '0',
  `orgquest5` int NOT NULL DEFAULT '0',
  `mafquest1` int NOT NULL DEFAULT '0',
  `mafquest2` int NOT NULL DEFAULT '0',
  `mafquest3` int NOT NULL DEFAULT '0',
  `mafquest4` int NOT NULL DEFAULT '0',
  `mafquest5` int NOT NULL DEFAULT '0',
  `jobplaca` int NOT NULL DEFAULT '0',
  `orgplaca` int NOT NULL DEFAULT '0',
  `onlinelevel` int NOT NULL DEFAULT '0',
  `onlinehrs` int NOT NULL DEFAULT '0',
  `onlinepayday` int NOT NULL DEFAULT '0',
  `onlinemins` int NOT NULL DEFAULT '0',
  `exp` int NOT NULL DEFAULT '0',
  `premium` int NOT NULL DEFAULT '0',
  `premiumyear` int NOT NULL DEFAULT '0',
  `premiummonth` int NOT NULL DEFAULT '0',
  `premiumday` int NOT NULL DEFAULT '0',
  `premiumcash` int NOT NULL DEFAULT '0',
  `ilegal` int NOT NULL DEFAULT '0',
  `ilegallevel` int NOT NULL DEFAULT '0',
  `ilegalquest1` int NOT NULL DEFAULT '0',
  `ilegalquest2` int NOT NULL DEFAULT '0',
  `hit` int NOT NULL DEFAULT '0',
  `pljackabanke` int NOT NULL DEFAULT '0',
  `pljackakioska` int NOT NULL DEFAULT '0',
  `pljackakuce` int NOT NULL DEFAULT '0',
  `pljackafirme` int NOT NULL DEFAULT '0',
  `armor` int NOT NULL DEFAULT '0',
  `health` int NOT NULL DEFAULT '100',
  `droga` int NOT NULL DEFAULT '0',
  `materijali` int NOT NULL DEFAULT '0',
  `nadrogiran` int NOT NULL DEFAULT '0',
  `zlato` int NOT NULL DEFAULT '0',
  `roba1` int NOT NULL DEFAULT '0',
  `roba2` int NOT NULL DEFAULT '0',
  `roba3` int NOT NULL DEFAULT '0',
  `roba4` int NOT NULL DEFAULT '0',
  `roba5` int NOT NULL DEFAULT '0',
  `roba6` int NOT NULL DEFAULT '0',
  `DrogaTimeout` int NOT NULL DEFAULT '0',
  `DjeloviTimeout` int NOT NULL DEFAULT '0',
  `PitanjeTimeout` int NOT NULL DEFAULT '0',
  `GameMasterOdgovori` int NOT NULL DEFAULT '0',
  `Muted` int NOT NULL DEFAULT '0',
  `Freezed` int NOT NULL DEFAULT '0',
  `AsiTutorial` int NOT NULL DEFAULT '0',
  `weapon0` int NOT NULL DEFAULT '0',
  `weapon1` int NOT NULL DEFAULT '0',
  `weapon2` int NOT NULL DEFAULT '0',
  `weapon3` int NOT NULL DEFAULT '0',
  `weapon4` int NOT NULL DEFAULT '0',
  `weapon5` int NOT NULL DEFAULT '0',
  `weapon6` int NOT NULL DEFAULT '0',
  `weapon7` int NOT NULL DEFAULT '0',
  `weapon8` int NOT NULL DEFAULT '0',
  `weapon9` int NOT NULL DEFAULT '0',
  `weapon10` int NOT NULL DEFAULT '0',
  `weapon11` int NOT NULL DEFAULT '0',
  `ammo0` int DEFAULT '0',
  `ammo1` int DEFAULT '0',
  `ammo2` int DEFAULT '0',
  `ammo3` int DEFAULT '0',
  `ammo4` int DEFAULT '0',
  `ammo5` int DEFAULT '0',
  `ammo6` int DEFAULT '0',
  `ammo7` int DEFAULT '0',
  `ammo8` int DEFAULT '0',
  `ammo9` int DEFAULT '0',
  `ammo10` int DEFAULT '0',
  `ammo11` int DEFAULT '0',
  `email` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT 'email',
  `city` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT 'grad',
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (3,'Luka_Matkic',113216,'lozinka',0,0,1,3,2,2,25,8,2,1,1,0,0,0,0,0,0,0,1084,-1134,24,21,0,0,2,0,1,0,2,0,0,75,6,1,1,1,1,0,0,93670,1,0,0,0,0,250,109,83,1,7,273107,100,0,1,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,7,100,0,0,0,0,0,854,14,57,14,84,5,2020,1,1,0,3,5,0,0,0,0,0,0,0,100,100,77,0,0,0,0,0,0,110,0,0,0,0,0,0,0,0,12,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'email','grad'),(4,'Ruderalis_White',1014028,'123456789',0,0,294,1,1,1,21,0,1,0,0,0,0,0,0,0,0,0,1301,-1239,13,75,0,10,0,0,0,0,0,0,0,75,6,0,0,1,0,0,0,-1,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,0,0,0,0,0,0,0,294,4,11,54,24,0,0,0,0,0,3,10,1,1,0,0,0,0,0,0,100,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'email','grad'),(5,'Andrija_Stojanovic',1557498,'loza',0,0,0,2,2,2,25,4,2,1,1,0,0,0,0,0,0,0,297,-213,1,158,0,0,0,0,0,0,0,0,0,75,6,1,0,1,0,0,0,54904,1,0,0,0,0,250,109,83,1,8,273107,100,0,1,1,1,1,1,-1,'Sudjelovanje u ulicnim utrkama !','Anonimno','Nema_mafije','Nema_imena',60,0,3,0,100,0,0,0,0,0,0,834,446,7,35,26,44,5,2020,1,1,0,2,5,2,1341566,0,0,0,0,0,76,100,77,0,0,0,0,0,0,110,0,0,0,0,0,0,0,0,12,0,3,22,25,0,0,0,0,0,41,0,0,0,2,0,50,70,0,0,0,0,0,863,0,'email','grad'),(6,'Tommy_Diaz',1557498,'abeceda',0,0,0,2,2,2,25,4,2,1,1,0,0,0,0,0,0,0,297,-213,1,158,0,0,0,0,0,0,0,0,0,75,6,1,0,1,0,0,0,54904,1,0,0,0,0,250,109,83,1,8,273107,100,0,1,1,1,1,1,-1,'Sudjelovanje u ulicnim utrkama !','Anonimno','Nema_mafije','Nema_imena',60,0,3,0,100,0,0,0,0,0,0,834,446,7,35,26,44,5,2020,1,1,0,2,5,2,1341566,0,0,0,0,0,76,100,77,0,0,0,0,0,0,110,0,0,0,0,0,0,0,0,12,0,3,22,25,0,0,0,0,0,41,0,0,0,2,0,50,70,0,0,0,0,0,863,0,'email','grad'),(7,'Danijel_Saco',1557498,'brat',0,0,0,2,2,2,25,4,2,1,1,0,0,0,0,0,0,0,297,-213,1,158,0,0,0,0,0,0,0,0,0,75,6,1,0,1,0,0,0,54904,1,0,0,0,0,250,109,83,1,8,273107,100,0,1,1,1,1,1,-1,'Sudjelovanje u ulicnim utrkama !','Anonimno','Nema_mafije','Nema_imena',60,0,3,0,100,0,0,0,0,0,0,834,446,7,35,26,44,5,2020,1,1,0,2,5,2,1341566,0,0,0,0,0,76,100,77,0,0,0,0,0,0,110,0,0,0,0,0,0,0,0,12,0,3,22,25,0,0,0,0,0,41,0,0,0,2,0,50,70,0,0,0,0,0,863,0,'email','grad'),(8,'ALEN_GALIC',1557498,'nekotreci',0,0,0,2,2,2,25,4,2,1,1,0,0,0,0,0,0,0,297,-213,1,158,0,0,0,0,0,0,0,0,0,75,6,1,0,1,0,0,0,54904,1,0,0,0,0,250,109,83,1,8,273107,100,0,1,1,1,1,1,-1,'Sudjelovanje u ulicnim utrkama !','Anonimno','Nema_mafije','Nema_imena',60,0,3,0,100,0,0,0,0,0,0,834,446,7,35,26,44,5,2020,1,1,0,2,5,2,1341566,0,0,0,0,0,76,100,77,0,0,0,0,0,0,110,0,0,0,0,0,0,0,0,12,0,3,22,25,0,0,0,0,0,41,0,0,0,2,0,50,70,0,0,0,0,0,863,0,'email','grad'),(9,'Amer_Begovic',1557498,'amerbrate',0,0,0,2,2,2,25,4,2,1,1,0,0,0,0,0,0,0,297,-213,1,158,0,0,0,0,0,0,0,0,0,75,6,1,0,1,0,0,0,54904,1,0,0,0,0,250,109,83,1,8,273107,100,0,1,1,1,1,1,-1,'Sudjelovanje u ulicnim utrkama !','Anonimno','Nema_mafije','Nema_imena',60,0,3,0,100,0,0,0,0,0,0,834,446,7,35,26,44,5,2020,1,1,0,2,5,2,1341566,0,0,0,0,0,76,100,77,0,0,0,0,0,0,110,0,0,0,0,0,0,0,0,12,0,3,22,25,0,0,0,0,0,41,0,0,0,2,0,50,70,0,0,0,0,0,863,0,'email','grad'),(10,'Goldie',9048324,'1312test',0,0,2,1,1,1,17,0,1,1,1,0,1,1,0,0,0,0,1019,-1563,14,89,0,0,0,0,0,0,0,0,0,75,6,0,1,1,1,1,0,3000,0,0,0,0,0,0,0,0,1,6,-1,0,0,0,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,10,100,0,2,0,0,435,598,9,19,58,65,5,2021,1,1,0,3,10,1,1,0,0,0,0,0,100,98,9,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'email','grad'),(11,'Paul_Jonson',541500,'lukacar',0,0,0,3,1,1,20,0,1,0,0,0,0,0,0,0,0,0,628,-1615,16,16,0,0,0,0,0,0,0,0,0,100,0,0,1,1,0,0,0,2000,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,0,100,0,0,0,0,0,22,0,22,22,0,0,0,0,0,0,3,0,0,0,0,0,0,0,0,0,100,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'email','grad'),(12,'Pajo_Johnson',10500,'1312acab',0,0,292,1,1,1,19,0,1,0,0,0,0,0,0,0,0,0,1378,-1663,14,317,0,0,0,0,0,0,0,0,0,100,5,0,0,1,0,0,0,-1,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,0,0,0,0,0,0,0,35,0,15,35,4,5,2020,11,15,0,0,0,0,0,0,0,0,0,0,0,76,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'email','grad'),(13,'Don_Camora',8000,'sterijina132',0,0,0,1,1,1,14,8,1,0,1,0,0,0,0,0,0,0,1876,-1596,14,80,0,0,9,3,0,0,0,0,0,100,0,0,0,1,0,0,0,3500,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,0,0,0,0,0,163,0,32,0,32,32,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,90,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'email','grad'),(14,'Antonio_Montini',10500,'123456',0,0,0,1,1,1,19,0,1,0,0,0,0,0,0,0,0,0,1406,-998,47,232,0,11,0,0,0,0,0,0,0,100,0,0,0,1,0,0,0,2000,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,0,0,0,0,0,0,0,3,0,3,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,100,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'email','grad'),(15,'Novak_Stojadinovic',3000,'123456',0,0,22,1,1,2,22,10,1,0,1,0,0,0,0,0,0,0,2352,-1992,15,330,0,0,0,0,0,0,0,0,0,100,0,0,0,1,0,0,0,8500,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,0,0,0,0,0,0,0,26,0,26,26,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,100,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'email','grad'),(16,'Nikola_Lazovic',10000,'jmgt9g988',0,0,7,1,1,2,22,0,1,0,0,0,0,0,0,0,0,0,1184,-947,42,300,0,0,0,0,0,0,0,0,0,100,0,0,0,1,0,0,0,-1,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,0,0,0,0,0,0,0,8,0,8,8,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,100,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'email','grad'),(17,'Srecko_Castello',10000,'jelic123',0,0,21,1,1,2,20,0,1,0,0,0,0,0,0,0,0,0,1213,-1380,16,71,0,0,0,0,0,0,0,0,0,100,0,0,0,1,0,0,0,-1,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,0,0,0,0,0,0,0,1,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,100,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'email','grad'),(18,'Marjan_Mitovski',8000,'makica1312',0,0,30,1,1,2,17,8,1,0,1,0,0,0,0,0,0,0,291,-1487,32,326,0,0,2,0,0,0,0,0,0,100,0,0,0,1,0,0,0,-1,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,0,0,0,0,0,0,0,15,0,15,15,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,100,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'email','grad'),(19,'Milos_Legacy',6000,'milos123',0,0,30,1,1,2,19,8,1,1,1,0,0,0,0,0,0,0,478,-1181,63,270,0,0,3,0,0,0,0,0,0,75,0,0,0,1,0,0,0,3000,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,0,0,0,0,0,0,0,8,0,8,8,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,100,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'email','grad'),(20,'Srdjan_Brooks',10500,'1312test',0,0,2,1,1,2,18,0,1,0,0,0,0,0,0,0,0,0,1411,-1026,24,78,0,11,0,0,0,0,0,0,0,100,0,0,0,1,0,0,0,-1,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,0,0,0,0,0,0,0,1,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,100,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'email','grad'),(21,'Lazar_Jevtic',339040,'123123',0,0,7,1,1,2,22,9,2,1,1,1,1,0,0,0,0,0,1454,-1025,24,57,0,0,2,1,0,0,0,0,0,75,6,0,0,1,0,0,0,7420,0,0,0,0,0,0,0,0,2,0,-1,0,0,0,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,0,0,0,0,0,0,0,54,0,37,54,250,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,100,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4,0,0,24,0,0,0,0,0,0,0,0,0,0,0,0,28,0,0,0,0,0,0,0,0,'email','grad'),(22,'Coke_Zdorovetsky',500,'1312test',0,0,23,1,1,2,18,0,1,0,0,0,0,0,0,0,0,0,-2029,-108,1035,359,3,4,0,0,0,0,0,0,0,100,6,0,2,1,2,0,0,2000,0,0,0,0,1,0,0,0,0,0,-1,0,0,0,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,3,100,0,0,0,0,0,52,0,33,52,5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,98,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,2,0,0,24,0,0,0,0,0,0,0,0,0,0,0,0,43,0,0,0,0,0,0,0,0,'email','grad'),(23,'Alexis_Bjack',13173,'obrenovic',0,0,30,10,1,2,21,0,1,0,1,0,0,0,0,0,0,0,1190,-1397,13,344,0,0,0,0,0,0,0,0,0,100,0,0,2,1,2,0,0,3000,0,0,0,0,0,0,0,0,0,0,-1,0,0,0,0,1,0,0,-1,'Nema_zlocina','Nema_imena','Nema_mafije','Nema_imena',0,0,0,0,0,0,65,0,0,0,0,0,21,0,21,21,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,95,0,0,0,10,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'email','grad');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-19 17:46:44
