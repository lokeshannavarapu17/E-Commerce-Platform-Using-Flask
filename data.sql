-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: ecom20
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` binary(16) NOT NULL,
  `adminname` varchar(50) NOT NULL,
  `adminemail` varchar(100) NOT NULL,
  `address` text,
  `admin_phno` bigint DEFAULT NULL,
  `password` varbinary(255) NOT NULL,
  `agree` enum('on','off') DEFAULT NULL,
  `admin_profileimg` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `adminemail` (`adminemail`),
  CONSTRAINT `admindata_chk_1` CHECK ((length(`admin_phno`) = 10))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (_binary '\Ä,K¾ƒ\ñ¡…\ä¨\ßû\Ü\n','Lokesh','lokeshannavarapu44@gmail.com','Mangalagiri',1234567890,_binary '$2b$12$pkg2UWBhrK/xdJ1sNPbgWu/L/Fz..5K.qyYxA5SyVhhJB03iyx7wm','on','M0gV3e.jpg');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `item_name` longtext NOT NULL,
  `item_description` longtext,
  `item_about` longtext,
  `price` decimal(10,2) NOT NULL,
  `quantity` bigint DEFAULT NULL,
  `item_category` enum('home_appliences','grocery','electronics','fashion','toys','sports') DEFAULT NULL,
  `item_imgname` varchar(20) NOT NULL,
  `added_by` binary(16) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`itemid`),
  UNIQUE KEY `item_imgname` (`item_imgname`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary 'µX\ß\Ä\ñµ\Î\ä¨\ßû\Ü\n','Bacca Bucci Men Lace Up Shoes','Material typePolyurethane\r\nClosure typeLace-Up\r\nHeel typeNo Heel\r\nWater resistance levelNot Water Resistant\r\nSole materialRubber\r\nStyleHigh-top\r\nCountry of OriginIndia','About this item\r\nRetro Reimagined: The Bacca Bucci Cappuccino Skystompers blend classic high-top design with fresh, modern lines, capturing a timeless style that transcends trends.\r\nPalette Perfection: Adorned with a cappuccino-inspired colorway, these sneakers offer a chic, neutral tone that complements any urban wardrobe.\r\nComfort Crafted: Engineered with Bacca Bucci\'s proprietary Comfort Tech, the Skystompers provide a cushioned footbed and ankle support for all-day wearability.',2499.00,45,'home_appliences','W2lE2w.jpg',_binary '\Ä,K¾ƒ\ñ¡…\ä¨\ßû\Ü\n','2026-03-04 17:46:46'),(_binary '\Ý$:\Å\ñµ\Î\ä¨\ßû\Ü\n','Maserati Sport Men\'s Luxury Watch, Stainless Steel Case, Quartz Movement, Silicone Strap, 100M Water Resistant Timepiece, Blue Dial, 2 Years Warranty - R8871640004','ase diameter44\r\nBand colourBlue\r\nBand material typeSilicone\r\nWarranty typeManufacturer\r\nWatch movement typeQuartz\r\nItem weight0.1 Kilograms\r\nCountry of OriginChina\r\n','About this item\r\nGold-Tone Steel Case: The Maserati Sfida R8871640004 features a 44 mm stainless steel case with a polished yellow-gold finish that gives this menâ€™s watch a confident, sporty presence.\r\nBlue Sunray Dial: The rich blue analogue dial is styled with gold-tone markers, three chronograph sub-dials, a date window, and a tachymeter bezel that adds functional depth for men who enjoy precise timekeeping.\r\nReliable Quartz Movement: Powered by a dependable quartz calibre, this chronograph watch for men offers accurate timing for everyday use.\r\nEveryday Durability: A mineral crystal protects the dial from scratches, while 100 metres of water resistance makes it suitable for swimming and active wear.\r\nComfortable Silicone Strap: The blue silicone strap provides a secure fit and easy wearability, ideal for anyone looking for premium watches for men with a sporty edge.',19342.00,270,'home_appliences','I8eK7v.jpg',_binary '\Ä,K¾ƒ\ñ¡…\ä¨\ßû\Ü\n','2026-03-04 17:54:10'),(_binary 'I*¢\ñ³¥\ä¨\ßû\Ü\n','Samsung Galaxy S26 Ultra 5G (Cobalt Violet, 12GB RAM, 256GB Storage) with Built-in Privacy Display, AI Phone, Photo Assist, Creative Studio, 200MP Camera, 5000mAh Battery and Snapdragon 8 Elite Gen 5','mobile','samsung',2000.00,30,'electronics','T2oC4s.jpg',_binary '\Ä,K¾ƒ\ñ¡…\ä¨\ßû\Ü\n','2026-03-13 11:32:58'),(_binary 'è¸“\ô£\ñ³¥\ä¨\ßû\Ü\n','Moto Morini X-Cape 650XSpoke Wheel Red Motorcycles/Bike Booking for Ex-Showroom Price','bike','moto morini',300000.00,60,'home_appliences','J7cZ9i.jpg',_binary '\Ä,K¾ƒ\ñ¡…\ä¨\ßû\Ü\n','2026-03-13 11:44:35'),(_binary '\é\ç=\Ø\ñ¡…\ä¨\ßû\Ü\n','Amazon Basics Creative Resin Golden Reindeer Sculptures | Beautiful Home Decor Handicraft Resin | Elevates Energy of Your Room (Pack of 2, Blue)','Theme	Animal\r\nBrand	amazon basics\r\nColour	Blue\r\nStyle	Reindeer\r\nMaterial	Resin\r\nOccasion	Christmas\r\nProduct Dimensions	32L x 19W x 32H Centimeters\r\nNumber of Pieces	1\r\nFinish Type	Glossy\r\nItem Weight	150 Grams\r\n','About this item\r\nResin Material: Made from durable, best quality resin, this reindeer is built to last. Its sturdy construction ensures it can be enjoyed for many holiday seasons to com\r\nExquisite Craftsmanship: Featuring lifelike details, this reindeer figurine showcases a majestic pose with finely detailed antlers, a graceful stance, and a beautiful finish that captures the essence of the holiday spirit.\r\nVersatile Decor: Whether placed on a mantel, coffee table, dining table, or entryway, this reindeer figurine adds a sophisticated touch to any setting. Itâ€™s perfect for both modern and traditional home dÃ©cor styles.\r\nPerfect Size: Designed to fit seamlessly into your holiday dÃ©cor, this reindeer is the ideal size for versatile display without overpowering your existing decorations.\r\nIdeal Gift: Makes a thoughtful gift for family, friends, or loved ones who appreciate elegant holiday decorations. Perfect for Christmas, winter birthdays, or as a housewarming gift.\r\nEasy to Clean: Simply dust with a soft cloth or wipe gently with a damp cloth to maintain its beautiful appearance year after year.',843.00,200,'home_appliences','P8dV2j.jpg',_binary '\Ä,K¾ƒ\ñ¡…\ä¨\ßû\Ü\n','2026-02-26 11:33:45');
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_detailsid` int unsigned NOT NULL AUTO_INCREMENT,
  `orderid` int unsigned NOT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `item_name` longtext,
  `item_price` decimal(10,2) DEFAULT NULL,
  `item_qyt` int DEFAULT NULL,
  `item_category` enum('home_appliences','grocery','fashion','toys','sports') DEFAULT NULL,
  `sub_total` decimal(10,2) DEFAULT NULL,
  `item_imgname` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`order_detailsid`),
  KEY `orderid` (`orderid`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`orderid`) REFERENCES `orders` (`orderid`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,_binary '\é\ç=\Ø\ñ¡…\ä¨\ßû\Ü\n','Amazon Basics Creative Resin Golden Reindeer Sculptures | Beautiful Home Decor Handicraft Resin | Elevates Energy of Your Room (Pack of 2, Blue)',843.00,1,'home_appliences',843.00,'P8dV2j.jpg'),(2,1,_binary '\Ý$:\Å\ñµ\Î\ä¨\ßû\Ü\n','Maserati Sport Men\'s Luxury Watch, Stainless Steel Case, Quartz Movement, Silicone Strap, 100M Water Resistant Timepiece, Blue Dial, 2 Years Warranty - R8871640004',19342.00,1,'home_appliences',19342.00,'I8eK7v.jpg'),(3,2,_binary 'µX\ß\Ä\ñµ\Î\ä¨\ßû\Ü\n','Bacca Bucci Men Lace Up Shoes',2499.00,3,'home_appliences',7497.00,'W2lE2w.jpg'),(4,3,_binary '\é\ç=\Ø\ñ¡…\ä¨\ßû\Ü\n','Amazon Basics Creative Resin Golden Reindeer Sculptures | Beautiful Home Decor Handicraft Resin | Elevates Energy of Your Room (Pack of 2, Blue)',843.00,3,'home_appliences',2529.00,'P8dV2j.jpg'),(5,4,_binary '\é\ç=\Ø\ñ¡…\ä¨\ßû\Ü\n','Amazon Basics Creative Resin Golden Reindeer Sculptures | Beautiful Home Decor Handicraft Resin | Elevates Energy of Your Room (Pack of 2, Blue)',843.00,1,'home_appliences',843.00,'P8dV2j.jpg'),(6,5,_binary 'µX\ß\Ä\ñµ\Î\ä¨\ßû\Ü\n','Bacca Bucci Men Lace Up Shoes',2499.00,1,'home_appliences',2499.00,'W2lE2w.jpg'),(7,5,_binary '\é\ç=\Ø\ñ¡…\ä¨\ßû\Ü\n','Amazon Basics Creative Resin Golden Reindeer Sculptures | Beautiful Home Decor Handicraft Resin | Elevates Energy of Your Room (Pack of 2, Blue)',843.00,1,'home_appliences',843.00,'P8dV2j.jpg'),(8,6,_binary '\Ý$:\Å\ñµ\Î\ä¨\ßû\Ü\n','Maserati Sport Men\'s Luxury Watch, Stainless Steel Case, Quartz Movement, Silicone Strap, 100M Water Resistant Timepiece, Blue Dial, 2 Years Warranty - R8871640004',19342.00,1,'home_appliences',19342.00,'I8eK7v.jpg');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` int unsigned NOT NULL AUTO_INCREMENT,
  `razorpay_ordid` varchar(100) NOT NULL,
  `razorpay_paymentid` varchar(100) NOT NULL,
  `user_id` binary(16) DEFAULT NULL,
  `grand_total` decimal(10,2) DEFAULT NULL,
  `tax` int DEFAULT NULL,
  `delivery` int DEFAULT NULL,
  `sub_total` decimal(10,2) DEFAULT NULL,
  `status` enum('paid','unpaid') DEFAULT 'paid',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`orderid`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'order_SPP6aGc0Kp7r4d','pay_SPP78tQo62394m',_binary '6:\ñµ\Î\ä¨\ßû\Ü\n',21234.25,1009,40,20185.00,'paid','2026-03-10 10:46:25'),(2,'order_SPoGjGja8yYCyn','pay_SPoH6aflp2R2sQ',_binary '6:\ñµ\Î\ä¨\ßû\Ü\n',7911.85,375,40,7497.00,'paid','2026-03-11 11:23:11'),(3,'order_SPoQGJfa3QUXMv','pay_SPoQZD1dnglUCo',_binary '6:\ñµ\Î\ä¨\ßû\Ü\n',2695.45,126,40,2529.00,'paid','2026-03-11 11:32:09'),(4,'order_SQDBw52igiMuUo','pay_SQDDaemybDemvH',_binary '6:\ñµ\Î\ä¨\ßû\Ü\n',925.15,42,40,843.00,'paid','2026-03-12 11:47:15'),(5,'order_SQDENsFQvmKbSh','pay_SQDEnFtFtm02WW',_binary '6:\ñµ\Î\ä¨\ßû\Ü\n',3549.10,167,40,3342.00,'paid','2026-03-12 11:48:22'),(6,'order_SRqn61jJdfVtAO','pay_SRqnUl8Cx1ETpg',_binary '6:\ñµ\Î\ä¨\ßû\Ü\n',20349.10,967,40,19342.00,'paid','2026-03-16 15:09:17');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `reviewid` int unsigned NOT NULL AUTO_INCREMENT,
  `reviewtext` longtext,
  `rating` enum('1','2','3','4','5') DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `userid` binary(16) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`reviewid`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`),
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,'Excellent','5',_binary 'µX\ß\Ä\ñµ\Î\ä¨\ßû\Ü\n',_binary '6:\ñµ\Î\ä¨\ßû\Ü\n','2026-03-12 23:05:32');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` binary(16) NOT NULL,
  `username` varchar(50) NOT NULL,
  `useremail` varchar(50) NOT NULL,
  `user_phno` varchar(20) DEFAULT NULL,
  `user_address` tinytext,
  `user_password` varbinary(255) NOT NULL,
  `user_gender` enum('male','female','others') DEFAULT NULL,
  `user_agree` enum('on','off') DEFAULT 'on',
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (_binary '6:\ñµ\Î\ä¨\ßû\Ü\n','Lokesh Annavarapu','lokeshannavarapu44@gmail.com','1234567890','5-459E, Salivahana Nagar, Weavers Colony',_binary '$2b$12$ARtVqabMSB9fQ28/qN6Iwu/9yvrMpr0R6h/M7U2Q.lSJUCSPex8ui','male','on');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-15  9:57:47
