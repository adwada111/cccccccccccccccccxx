-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               10.4.32-MariaDB - mariadb.org binary distribution
-- Server OS:                    Win64
-- HeidiSQL Version:             12.6.0.6765
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for rc2filesv2.0
CREATE DATABASE IF NOT EXISTS `rc2files` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `rc2files`;

-- Dumping structure for table rc2filesv2.0.apartments
CREATE TABLE IF NOT EXISTS `apartments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `label` varchar(255) DEFAULT NULL,
  `citizenid` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `citizenid` (`citizenid`),
  KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.apartments: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.bank_accounts
CREATE TABLE IF NOT EXISTS `bank_accounts` (
  `record_id` bigint(255) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(250) DEFAULT NULL,
  `business` varchar(50) DEFAULT NULL,
  `businessid` int(11) DEFAULT NULL,
  `gangid` varchar(50) DEFAULT NULL,
  `amount` bigint(255) NOT NULL DEFAULT 0,
  `account_type` enum('Current','Savings','business','Gang') NOT NULL DEFAULT 'Current',
  PRIMARY KEY (`record_id`),
  UNIQUE KEY `citizenid` (`citizenid`),
  KEY `business` (`business`),
  KEY `businessid` (`businessid`),
  KEY `gangid` (`gangid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- Dumping data for table rc2filesv2.0.bank_accounts: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.bank_accounts_new
CREATE TABLE IF NOT EXISTS `bank_accounts_new` (
  `id` varchar(50) NOT NULL,
  `amount` int(11) DEFAULT 0,
  `transactions` longtext DEFAULT '[]',
  `auth` longtext DEFAULT '[]',
  `isFrozen` int(11) DEFAULT 0,
  `creator` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.bank_accounts_new: ~11 rows (approximately)
INSERT INTO `bank_accounts_new` (`id`, `amount`, `transactions`, `auth`, `isFrozen`, `creator`) VALUES
	('1', 421595, '[{"message":"1","time":1681987687,"title":"Personal Account / KWV14138","issuer":"saud alenezi","trans_id":"60b75802-19a6-46ba-add9-882ed93e2b72","receiver":"1","trans_type":"deposit","amount":20000},{"time":1681575107,"trans_type":"deposit","issuer":"Rakan ALSheikh","message":"1","trans_id":"ec6a9741-1a16-4e0a-808d-f86f06b0fc00","receiver":"1","title":"Personal Account / MQW95248","amount":1},{"message":"1","trans_type":"deposit","issuer":"FAZZA SNOW","time":1680233029,"trans_id":"0d1689ae-84b6-4819-a7a3-d72a31238708","receiver":"1","title":"Personal Account / DNR72615","amount":5812},{"message":"1","trans_type":"deposit","issuer":"AbuSaltaa OShea","title":"Personal Account / VUH34798","trans_id":"64c2cec7-6de9-43b7-836e-83cf4428281b","receiver":"1","time":1679423272,"amount":30000},{"message":"1","trans_type":"deposit","issuer":"rick morte","title":"Personal Account / AYH92036","trans_id":"a6e602dc-81b9-4bfc-8b5d-72f0aa4a093e","receiver":"1","time":1677579973,"amount":1000},{"message":"1","trans_type":"deposit","issuer":"rick morte","title":"Personal Account / AYH92036","trans_id":"455fd05f-e22d-4d57-a4fa-b8e7afd237b5","receiver":"1","time":1677550019,"amount":2000},{"message":"1","trans_type":"deposit","issuer":"rick morte","title":"Personal Account / AYH92036","trans_id":"af5707ef-cd64-4ab7-94a2-9e25dcab1f91","receiver":"1","time":1677549839,"amount":5000},{"message":"1","trans_type":"deposit","issuer":"Riizy cooper","title":"Personal Account / DUR68816","trans_id":"6a6b53ed-1dab-4d48-bb0f-6465b06b30dc","receiver":"1","time":1677423038,"amount":12000},{"message":"1","trans_type":"deposit","issuer":"Riizy cooper","title":"Personal Account / DUR68816","trans_id":"7592f481-18fa-4442-8dd3-d9ed899afab8","receiver":"1","time":1677423014,"amount":15000},{"message":"1","trans_type":"deposit","issuer":"bandr majd","title":"Personal Account / OTN51566","trans_id":"5cf5e634-a2f4-4524-b808-74941fb0d1e1","receiver":"1","time":1677338194,"amount":1},{"message":"E","trans_type":"deposit","issuer":"abdalghfoor khan","title":"Personal Account / BHS32908","trans_id":"9e317271-e97e-414a-851b-fdb2fcd5d205","receiver":"1","time":1677171500,"amount":10},{"message":"سداد 360000","trans_type":"deposit","issuer":"abdalghfoor khan","title":"Personal Account / BHS32908","trans_id":"e2c0ca1e-a128-4a74-8112-96dd5fa932f0","receiver":"1","time":1677169360,"amount":145000},{"message":"a","trans_type":"deposit","issuer":"Saif Abdullah","title":"Personal Account / MCU42128","trans_id":"5a72e60d-92c4-4dbe-ba96-475e70ec2dbd","receiver":"1","time":1676981327,"amount":50000},{"message":"1","trans_type":"deposit","issuer":"Brrak ALBRRAK","title":"Personal Account / SMQ83165","trans_id":"aba276d4-dfff-41fb-951f-c0f0692b2d26","receiver":"1","time":1676898447,"amount":1000},{"message":"xx","trans_type":"deposit","issuer":"Lil Wayne","title":"Personal Account / TSG94702","trans_id":"89819efc-1b54-441d-863a-b36a5e270149","receiver":"1","time":1676215224,"amount":1.0008000001},{"message":"1","trans_type":"deposit","issuer":"Anas Mohammed","title":"Personal Account / DOH37931","trans_id":"3b14293a-ca00-47c8-9c28-c8ee6be68f7c","receiver":"1","time":1675999700,"amount":1},{"message":"11","trans_type":"deposit","issuer":"Anas Mohammed","title":"Personal Account / DOH37931","trans_id":"f568c067-1e38-49ee-8c1e-5dfce5062a22","receiver":"1","time":1675999409,"amount":1},{"message":"1","trans_type":"deposit","issuer":"Anas Mohammed","title":"Personal Account / DOH37931","trans_id":"f42c5f28-4b96-4a83-9c8c-27ed6c9e4045","receiver":"1","time":1675999318,"amount":17000},{"message":"1","trans_type":"deposit","issuer":"Michael Owen","title":"Personal Account / KRV78719","trans_id":"be3fc820-35f7-48b1-8f6a-1322e76eaab2","receiver":"1","time":1675898604,"amount":535},{"message":"1","trans_type":"deposit","issuer":"ali almtery","title":"Personal Account / JOH92870","trans_id":"8524e949-b2c6-442a-83e4-d107d5d2dd9c","receiver":"1","time":1675519520,"amount":1000},{"message":"1","trans_type":"deposit","issuer":"Abdullah Umbrella","title":"Personal Account / LWE21279","trans_id":"72e84050-ce3f-41fc-b72c-632c88f5ca04","receiver":"1","time":1675446033,"amount":50000},{"message":"1","trans_type":"deposit","issuer":"abdullah alharbi","title":"Personal Account / NFH07398","trans_id":"58f47bc8-fd7c-4e0e-8acf-d3ef551410ec","receiver":"1","time":1675347744,"amount":5000},{"message":"1","trans_type":"deposit","issuer":"Talal S","title":"Personal Account / ZOI55172","trans_id":"476b3729-a113-4b94-89ee-d0ee6f5c7041","receiver":"1","time":1675060644,"amount":2500},{"message":"1","trans_type":"deposit","issuer":"Talal S","title":"Personal Account / ZOI55172","trans_id":"fe7c1f9c-fb2a-45fd-ae04-554096ce1fdc","receiver":"1","time":1675060637,"amount":2000},{"message":"1","trans_type":"deposit","issuer":"Talal S","title":"Personal Account / ZOI55172","trans_id":"365ec476-4562-4083-a86e-0cc0fe5a05ff","receiver":"1","time":1675060610,"amount":100},{"message":"1","trans_type":"deposit","issuer":"Nawaf alhodle","title":"Personal Account / UXZ52293","trans_id":"2e96b60a-d948-413a-9438-f83a1fda435c","receiver":"1","time":1674828140,"amount":3},{"message":"1","trans_type":"deposit","issuer":"Nawaf alhodle","title":"Personal Account / UXZ52293","trans_id":"72d406ba-ba87-47a2-9fc3-b9338930570b","receiver":"1","time":1674828115,"amount":3},{"message":"1","trans_type":"deposit","issuer":"Nawaf fahad","title":"Personal Account / TLU57840","trans_id":"e42aab71-ff1d-44e5-8e47-c92f2e138c1b","receiver":"1","time":1674818485,"amount":1000},{"message":"1","trans_type":"deposit","issuer":"Nawaf fahad","title":"Personal Account / TLU57840","trans_id":"d37358a4-201e-40e2-9a89-3dd4858dd318","receiver":"1","time":1674662131,"amount":1000},{"message":"1","trans_type":"deposit","issuer":"Nawaf fahad","title":"Personal Account / TLU57840","trans_id":"14ee9f57-f59c-45e9-9918-0aefae946ef7","receiver":"1","time":1674631134,"amount":1000},{"message":"1","trans_type":"deposit","issuer":"Rakan Joozef","title":"Personal Account / KLI66957","trans_id":"91f0df38-f249-48b3-908b-01e318cb74d5","receiver":"1","time":1674571497,"amount":1},{"message":"1","trans_type":"deposit","issuer":"Mohamad skar","title":"Personal Account / LOQ26953","trans_id":"a1f19e7d-0071-4df5-b228-e5decc38b8d7","receiver":"1","time":1674450698,"amount":5000},{"message":"1","trans_type":"deposit","issuer":"Bin Thiago","title":"Personal Account / XZV49133","trans_id":"787138a5-07f7-405d-8dd8-48c0c684c21d","receiver":"1","time":1674419751,"amount":1},{"message":"1","trans_type":"deposit","issuer":"Bin Thiago","title":"Personal Account / XZV49133","trans_id":"8ae2043f-63b7-4cb8-b822-c8a788bf9e6c","receiver":"1","time":1674419298,"amount":17000},{"message":"1","trans_type":"deposit","issuer":"Mohamad skar","title":"Personal Account / LOQ26953","trans_id":"e38ec7ef-4633-48c0-a5a3-928197dbaafc","receiver":"1","time":1674240907,"amount":500},{"message":"1","trans_type":"deposit","issuer":"Mohamad skar","title":"Personal Account / LOQ26953","trans_id":"7363e7a4-a6ad-456d-8cee-e169c6cb66e2","receiver":"1","time":1674238153,"amount":500},{"message":"1","trans_type":"deposit","issuer":"Mohamad skar","title":"Personal Account / LOQ26953","trans_id":"59e43d48-c52c-49fe-b963-e7e6a3f10ba5","receiver":"1","time":1674237359,"amount":200},{"message":"1","trans_type":"deposit","issuer":"Mohamad skar","title":"Personal Account / LOQ26953","trans_id":"d06ecaf2-ec40-4eac-8e06-5b4557c21658","receiver":"1","time":1674236641,"amount":200},{"message":"1","trans_type":"deposit","issuer":"mohammed altamimi","title":"Personal Account / PFB76559","trans_id":"fda8a14e-882b-43ce-b2a2-73a81982c294","receiver":"1","time":1674065094,"amount":7999},{"message":"1","trans_type":"deposit","issuer":"Khalid Alanzi","title":"Personal Account / DFZ74376","trans_id":"381699a3-c301-46d1-a8d1-dff2a06a7633","receiver":"1","time":1673973277,"amount":4500},{"message":"1","trans_type":"deposit","issuer":"Fahad Hassan","title":"Personal Account / HMZ08310","trans_id":"36bab2a0-280b-4ca2-80b0-d90fa9e2d350","receiver":"1","time":1673866359,"amount":1},{"message":"1","trans_type":"deposit","issuer":"Khalid Alanzi","title":"Personal Account / DFZ74376","trans_id":"8887a1c3-3aaa-4f32-9b1f-1c749a67b7b7","receiver":"1","time":1673845492,"amount":200},{"message":"1","trans_type":"deposit","issuer":"Mohamad skar","title":"Personal Account / LOQ26953","trans_id":"69027095-8e1d-40ed-afd6-c8fc7fb63636","receiver":"1","time":1673719877,"amount":500},{"message":"1","trans_type":"deposit","issuer":"Carlos Alberto","title":"Personal Account / OTU72140","trans_id":"00ce7db8-c159-4cbe-b174-61d44f04e154","receiver":"1","time":1673318134,"amount":100},{"message":"1","trans_type":"deposit","issuer":"Saeed Farhan","title":"Personal Account / TGU01186","trans_id":"88e71f6f-2987-406e-908b-60eb6d72a749","receiver":"1","time":1673182266,"amount":140},{"message":"1","trans_type":"deposit","issuer":"Abdullah Umbrella","title":"Personal Account / LWE21279","trans_id":"d5b2b4b4-7ad4-4933-97aa-5011a2bc51cd","receiver":"1","time":1672948500,"amount":9000},{"message":"DFGSD","trans_type":"deposit","issuer":"JarkL ALsfeena","title":"Personal Account / TQG94389","trans_id":"6c1d7d36-5d96-455f-9f7c-e6697e4697d8","receiver":"1","time":1672802726,"amount":2000},{"message":"1","trans_type":"deposit","issuer":"Mushabb Farhan","title":"Personal Account / SIU81159","trans_id":"487d6658-3748-461b-87ed-7b808b22dfd4","receiver":"1","time":1672706482,"amount":2000},{"message":"1","trans_type":"deposit","issuer":"Saeed Farhan","title":"Personal Account / TGU01186","trans_id":"2872240b-5cd8-45b0-a4c4-2ebaab538f84","receiver":"1","time":1672507047,"amount":230},{"message":"1","trans_type":"deposit","issuer":"Victor oj","title":"Personal Account / FGG65792","trans_id":"2e43fca8-ef1b-4fc9-82e6-e6e35c94aa00","receiver":"1","time":1672472783,"amount":3000},{"message":"1","trans_type":"deposit","issuer":"abo amrah","title":"Personal Account / ISF50743","trans_id":"0f794320-46a5-45ab-a9a3-baf473ff3bbd","receiver":"1","time":1672395611,"amount":555}]', '["PRR22972"]', 0, 'PRR22972'),
	('ambulance', 0, '[]', '[]', 0, NULL),
	('ballas', 0, '[]', '[]', 0, NULL),
	('cardealer', 0, '[]', '[]', 0, NULL),
	('cartel', 0, '[]', '[]', 0, NULL),
	('families', 0, '[]', '[]', 0, NULL),
	('mechanic', 0, '[]', '[]', 0, NULL),
	('police', 0, '[]', '[]', 0, NULL),
	('realestate', 0, '[]', '[]', 0, NULL),
	('triads', 0, '[]', '[]', 0, NULL),
	('vagos', 0, '[]', '[]', 0, NULL);

-- Dumping structure for table rc2filesv2.0.bank_cards
CREATE TABLE IF NOT EXISTS `bank_cards` (
  `record_id` bigint(255) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) NOT NULL,
  `cardNumber` varchar(50) DEFAULT NULL,
  `cardPin` varchar(50) DEFAULT NULL,
  `cardActive` tinyint(4) DEFAULT 1,
  `cardLocked` tinyint(4) DEFAULT 0,
  `cardType` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`citizenid`),
  KEY `record_id` (`record_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- Dumping data for table rc2filesv2.0.bank_cards: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.bank_statements
CREATE TABLE IF NOT EXISTS `bank_statements` (
  `record_id` bigint(255) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) DEFAULT NULL,
  `account` varchar(50) DEFAULT NULL,
  `business` varchar(50) DEFAULT NULL,
  `businessid` int(11) DEFAULT NULL,
  `gangid` varchar(50) DEFAULT NULL,
  `deposited` int(11) DEFAULT NULL,
  `withdraw` int(11) DEFAULT NULL,
  `balance` int(11) DEFAULT NULL,
  `date` varchar(50) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`record_id`),
  KEY `business` (`business`),
  KEY `businessid` (`businessid`),
  KEY `gangid` (`gangid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- Dumping data for table rc2filesv2.0.bank_statements: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.bans
CREATE TABLE IF NOT EXISTS `bans` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `banid` varchar(50) DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL,
  `license` varchar(50) DEFAULT NULL,
  `steam` varchar(50) DEFAULT NULL,
  `discord` varchar(50) DEFAULT NULL,
  `ip` varchar(50) DEFAULT NULL,
  `reason` text DEFAULT NULL,
  `bannedby` varchar(255) NOT NULL,
  `expire` int(11) DEFAULT NULL,
  `bannedon` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `license` (`license`),
  KEY `discord` (`discord`),
  KEY `ip` (`ip`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.bans: 0 rows
/*!40000 ALTER TABLE `bans` DISABLE KEYS */;
/*!40000 ALTER TABLE `bans` ENABLE KEYS */;

-- Dumping structure for table rc2filesv2.0.bikedealer
CREATE TABLE IF NOT EXISTS `bikedealer` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `seller` varchar(50) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `plate` varchar(50) DEFAULT NULL,
  `model` varchar(50) DEFAULT NULL,
  `mods` text DEFAULT NULL,
  `occasionid` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `occasionId` (`occasionid`)
) ENGINE=InnoDB AUTO_INCREMENT=325 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.bikedealer: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.cameras
CREATE TABLE IF NOT EXISTS `cameras` (
  `cid` varchar(50) DEFAULT NULL,
  `cameradata` longtext DEFAULT NULL,
  `camID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.cameras: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.cardealer_pd
CREATE TABLE IF NOT EXISTS `cardealer_pd` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `seller` varchar(50) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `plate` varchar(50) DEFAULT NULL,
  `model` varchar(50) DEFAULT NULL,
  `mods` text DEFAULT NULL,
  `occasionid` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `occasionId` (`occasionid`)
) ENGINE=InnoDB AUTO_INCREMENT=325 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.cardealer_pd: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.cd_dispatch
CREATE TABLE IF NOT EXISTS `cd_dispatch` (
  `identifier` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `callsign` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.cd_dispatch: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.classicdealer
CREATE TABLE IF NOT EXISTS `classicdealer` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `seller` varchar(50) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `plate` varchar(50) DEFAULT NULL,
  `model` varchar(50) DEFAULT NULL,
  `mods` text DEFAULT NULL,
  `occasionid` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `occasionId` (`occasionid`)
) ENGINE=InnoDB AUTO_INCREMENT=327 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.classicdealer: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.companies
CREATE TABLE IF NOT EXISTS `companies` (
  `company` varchar(50) NOT NULL,
  `owner` varchar(50) DEFAULT NULL,
  `isowned` int(11) DEFAULT NULL,
  `flag` int(11) DEFAULT NULL,
  PRIMARY KEY (`company`) USING BTREE,
  KEY `isowned` (`isowned`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.companies: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.containers
CREATE TABLE IF NOT EXISTS `containers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `owner` varchar(50) DEFAULT NULL,
  `keyholders` text DEFAULT NULL,
  `flag` int(11) DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  `size` int(11) DEFAULT NULL,
  `slots` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.containers: ~1 rows (approximately)

-- Dumping structure for table rc2filesv2.0.core_gangmembers
CREATE TABLE IF NOT EXISTS `core_gangmembers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(255) NOT NULL,
  `license` varchar(255) NOT NULL,
  `firstname` varchar(255) NOT NULL,
  `lastname` varchar(255) NOT NULL,
  `gangname` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table rc2filesv2.0.core_gangmembers: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.core_gangsystem
CREATE TABLE IF NOT EXISTS `core_gangsystem` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(255) NOT NULL,
  `license` varchar(255) NOT NULL,
  `firstname` varchar(255) NOT NULL,
  `lastname` varchar(255) NOT NULL,
  `gangname` varchar(255) NOT NULL,
  `label` varchar(255) NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT 1,
  `gangpoints` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table rc2filesv2.0.core_gangsystem: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.crastenburg
CREATE TABLE IF NOT EXISTS `crastenburg` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `owner` varchar(50) DEFAULT NULL,
  `keyholders` text DEFAULT NULL,
  `flag` int(11) DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  `roomnum` int(255) DEFAULT NULL,
  `floor` int(255) DEFAULT NULL,
  `size` int(255) DEFAULT NULL,
  `slot` int(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.crastenburg: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.crypto
CREATE TABLE IF NOT EXISTS `crypto` (
  `crypto` varchar(50) NOT NULL DEFAULT 'qbit',
  `worth` int(11) NOT NULL DEFAULT 0,
  `history` text DEFAULT NULL,
  PRIMARY KEY (`crypto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.crypto: ~1 rows (approximately)
INSERT INTO `crypto` (`crypto`, `worth`, `history`) VALUES
	('qbit', 1112, '[{"PreviousWorth":1126,"NewWorth":1118},{"PreviousWorth":1126,"NewWorth":1118},{"PreviousWorth":1126,"NewWorth":1118},{"PreviousWorth":1118,"NewWorth":1112}]');

-- Dumping structure for table rc2filesv2.0.crypto_transactions
CREATE TABLE IF NOT EXISTS `crypto_transactions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) DEFAULT NULL,
  `title` varchar(50) DEFAULT NULL,
  `message` varchar(50) DEFAULT NULL,
  `date` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `citizenid` (`citizenid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.crypto_transactions: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.dealers
CREATE TABLE IF NOT EXISTS `dealers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL DEFAULT '0',
  `coords` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `time` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `createdby` varchar(50) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.dealers: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.evidencebox
CREATE TABLE IF NOT EXISTS `evidencebox` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `stash` varchar(255) NOT NULL DEFAULT '[]',
  `items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`stash`) USING BTREE,
  KEY `id` (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.evidencebox: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.flokyappartment
CREATE TABLE IF NOT EXISTS `flokyappartment` (
  `id` int(11) NOT NULL,
  `isowned` int(11) DEFAULT NULL,
  `owner` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `ownername` mediumtext DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.flokyappartment: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.fuel_stations
CREATE TABLE IF NOT EXISTS `fuel_stations` (
  `location` int(11) NOT NULL,
  `owned` int(11) DEFAULT NULL,
  `owner` varchar(50) DEFAULT NULL,
  `fuel` int(11) DEFAULT NULL,
  `fuelprice` int(11) DEFAULT NULL,
  `balance` int(255) DEFAULT NULL,
  `label` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`location`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.fuel_stations: ~27 rows (approximately)
INSERT INTO `fuel_stations` (`location`, `owned`, `owner`, `fuel`, `fuelprice`, `balance`, `label`) VALUES
	(1, 0, '0', 1000, 9, 0, 'Davis Avenue Ron'),
	(2, 1, '0', 44813, 8, 1850, 'Grove Street LTD'),
	(3, 0, '0', 1000, 9, 0, 'Dutch London Xero'),
	(4, 0, '0', 1000, 9, 0, 'Little Seoul LTD'),
	(5, 1, '0', 92971, 7, 32623, 'Strawberry Ave Xero'),
	(6, 1, '0', 21351, 6, 38311, 'Khouri\'s Station'),
	(7, 0, '0', 1000, 9, 0, 'Capital Blvd Ron'),
	(8, 0, '0', 1000, 9, 0, 'Mirror Park LTD'),
	(9, 1, '0', 98639, 8, 19737, 'Zaaaa6'),
	(10, 0, '0', 1000, 9, 0, 'North Rockford Ron'),
	(11, 0, '0', 1000, 9, 0, 'Great Ocean Xero'),
	(12, 0, '0', 1000, 9, 0, 'Paleto Blvd Xero'),
	(13, 0, '0', 1000, 9, 0, 'Paleto Ron'),
	(14, 0, '0', 1000, 9, 0, 'Paleto Globe Oil'),
	(15, 0, '0', 1000, 9, 0, 'Grapeseed LTD'),
	(16, 0, '0', 1000, 9, 0, 'Sandy Shores Xero'),
	(17, 0, '0', 1000, 9, 0, 'Sandy Shores Globe Oil'),
	(18, 0, '0', 1000, 9, 0, 'Senora Freeway Xero'),
	(19, 0, '0', 1000, 9, 0, 'Harmony Globe Oil'),
	(20, 0, '0', 1000, 9, 0, 'Route 68 Globe Oil'),
	(21, 0, '0', 1000, 9, 0, 'Route 68 Workshop Globe O'),
	(22, 0, '0', 1000, 9, 0, 'Route 68 Xero'),
	(23, 0, '0', 1000, 9, 0, 'Route 68 Ron'),
	(24, 0, '0', 1000, 9, 0, 'Rex\'s Diner Globe Oil'),
	(25, 0, '0', 1000, 9, 0, 'Palmino Freeway Ron'),
	(26, 0, '0', 1000, 9, 0, 'North Rockford LTD'),
	(27, 1, '0', 15076, 7, 30402, 'Alta Street Globe Oil');

-- Dumping structure for table rc2filesv2.0.gloveboxitems
CREATE TABLE IF NOT EXISTS `gloveboxitems` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `plate` varchar(255) NOT NULL DEFAULT '[]',
  `items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`plate`),
  KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.gloveboxitems: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.houselocations
CREATE TABLE IF NOT EXISTS `houselocations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `label` varchar(255) DEFAULT NULL,
  `coords` text DEFAULT NULL,
  `owned` tinyint(1) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `tier` tinyint(4) DEFAULT NULL,
  `garage` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.houselocations: ~1 rows (approximately)
INSERT INTO `houselocations` (`id`, `name`, `label`, `coords`, `owned`, `price`, `tier`, `garage`) VALUES
	(1, 'sinner st1', 'Sinner St 1', '{"enter":{"h":85.19251251220703,"y":-1018.2257080078125,"z":29.41791725158691,"x":386.187255859375},"cam":{"h":85.19251251220703,"y":-1018.2257080078125,"yaw":-10.0,"z":29.41791725158691,"x":386.187255859375}}', 0, 1, 11, NULL);

-- Dumping structure for table rc2filesv2.0.house_plants
CREATE TABLE IF NOT EXISTS `house_plants` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `building` varchar(50) DEFAULT NULL,
  `stage` varchar(50) DEFAULT 'stage-a',
  `sort` varchar(50) DEFAULT NULL,
  `gender` varchar(50) DEFAULT NULL,
  `food` int(11) DEFAULT 100,
  `health` int(11) DEFAULT 100,
  `progress` int(11) DEFAULT 0,
  `coords` text DEFAULT NULL,
  `plantid` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `building` (`building`),
  KEY `plantid` (`plantid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.house_plants: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.jaberappartment
CREATE TABLE IF NOT EXISTS `jaberappartment` (
  `id` int(11) NOT NULL,
  `isowned` int(11) DEFAULT NULL,
  `owner` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `ownername` mediumtext DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.jaberappartment: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.keep_containers
CREATE TABLE IF NOT EXISTS `keep_containers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `random_id` varchar(50) NOT NULL,
  `container_type` varchar(50) NOT NULL,
  `owner_citizenid` varchar(50) DEFAULT NULL,
  `password` char(60) DEFAULT NULL,
  `position` text DEFAULT NULL,
  `zone` varchar(50) DEFAULT NULL,
  `deleted` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_by` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `random_id` (`random_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.keep_containers: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.keep_containers_access_log
CREATE TABLE IF NOT EXISTS `keep_containers_access_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `random_id` varchar(50) NOT NULL,
  `citizenid` varchar(50) DEFAULT NULL,
  `action` varchar(50) DEFAULT NULL,
  `metadata` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `random_id` (`random_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.keep_containers_access_log: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.lapraces
CREATE TABLE IF NOT EXISTS `lapraces` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `checkpoints` text DEFAULT NULL,
  `records` text DEFAULT NULL,
  `creator` varchar(50) DEFAULT NULL,
  `distance` int(11) DEFAULT NULL,
  `raceid` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `raceid` (`raceid`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.lapraces: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.leagonappartment
CREATE TABLE IF NOT EXISTS `leagonappartment` (
  `id` int(11) NOT NULL,
  `isowned` int(11) DEFAULT NULL,
  `owner` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `ownername` mediumtext DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.leagonappartment: ~1 rows (approximately)
INSERT INTO `leagonappartment` (`id`, `isowned`, `owner`, `password`, `ownername`) VALUES
	(2, 1, '141195', '1234', '{"lastname":"dev","firstname":"jaber"}');

-- Dumping structure for table rc2filesv2.0.logs
CREATE TABLE IF NOT EXISTS `logs` (
  `Type` text DEFAULT NULL,
  `Steam` varchar(255) DEFAULT NULL,
  `Date` timestamp NULL DEFAULT current_timestamp(),
  `Log` text DEFAULT NULL,
  `Cid` varchar(50) DEFAULT NULL,
  `Data` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.logs: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.luxury_vehicles
CREATE TABLE IF NOT EXISTS `luxury_vehicles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `model` varchar(50) DEFAULT NULL,
  `slot` int(11) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=763 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.luxury_vehicles: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.management_funds
CREATE TABLE IF NOT EXISTS `management_funds` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job_name` varchar(50) NOT NULL,
  `amount` int(100) NOT NULL,
  `type` enum('boss','gang') NOT NULL DEFAULT 'boss',
  PRIMARY KEY (`id`),
  UNIQUE KEY `job_name` (`job_name`),
  KEY `type` (`type`)
) ENGINE=InnoDB AUTO_INCREMENT=132550 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.management_funds: ~23 rows (approximately)
INSERT INTO `management_funds` (`id`, `job_name`, `amount`, `type`) VALUES
	(1, 'police', 3861, 'boss'),
	(2, 'ambulance', 0, 'boss'),
	(3, 'realestate', 0, 'boss'),
	(4, 'taxi', 0, 'boss'),
	(5, 'cardealer', 0, 'boss'),
	(6, 'mechanic', 0, 'boss'),
	(7, 'lostmc', 0, 'gang'),
	(8, 'ballas', 0, 'gang'),
	(9, 'vagos', 0, 'gang'),
	(10, 'cartel', 0, 'gang'),
	(11, 'families', 0, 'gang'),
	(12, 'triads', 0, 'gang'),
	(25, 'uwu', 0, 'boss'),
	(2347, 'atom', 0, 'boss'),
	(5216, 'luxury', 1100, 'boss'),
	(11742, 'hayes', 0, 'boss'),
	(11762, 'ottos', 0, 'boss'),
	(38847, 'bennys', 0, 'boss'),
	(55410, 'hornys', 0, 'boss'),
	(77773, 'weapon', 0, 'boss'),
	(95259, 'beanmachine', 0, 'boss'),
	(113446, 'casino', 0, 'boss'),
	(126824, 'marabunta', 0, 'gang');

-- Dumping structure for table rc2filesv2.0.management_outfits
CREATE TABLE IF NOT EXISTS `management_outfits` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `job_name` varchar(50) NOT NULL,
  `type` varchar(50) NOT NULL,
  `minrank` int(11) NOT NULL DEFAULT 0,
  `name` varchar(50) NOT NULL DEFAULT 'Cool Outfit',
  `gender` varchar(50) NOT NULL DEFAULT 'male',
  `model` varchar(50) DEFAULT NULL,
  `props` varchar(1000) DEFAULT NULL,
  `components` varchar(1500) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.management_outfits: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.mdt_bolos
CREATE TABLE IF NOT EXISTS `mdt_bolos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `author` varchar(50) DEFAULT NULL,
  `title` varchar(50) DEFAULT NULL,
  `plate` varchar(50) DEFAULT NULL,
  `owner` varchar(50) DEFAULT NULL,
  `individual` varchar(50) DEFAULT NULL,
  `detail` text DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `gallery` text DEFAULT NULL,
  `officersinvolved` text DEFAULT NULL,
  `time` varchar(20) DEFAULT NULL,
  `jobtype` varchar(25) NOT NULL DEFAULT 'police',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.mdt_bolos: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.mdt_bulletin
CREATE TABLE IF NOT EXISTS `mdt_bulletin` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` text NOT NULL,
  `desc` text NOT NULL,
  `author` varchar(50) NOT NULL,
  `time` varchar(20) NOT NULL,
  `jobtype` varchar(25) DEFAULT 'police',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=90 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.mdt_bulletin: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.mdt_convictions
CREATE TABLE IF NOT EXISTS `mdt_convictions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cid` varchar(50) DEFAULT NULL,
  `linkedincident` int(11) NOT NULL DEFAULT 0,
  `warrant` varchar(50) DEFAULT NULL,
  `guilty` varchar(50) DEFAULT NULL,
  `processed` varchar(50) DEFAULT NULL,
  `associated` varchar(50) DEFAULT '0',
  `charges` text DEFAULT NULL,
  `fine` int(11) DEFAULT 0,
  `sentence` int(11) DEFAULT 0,
  `recfine` int(11) DEFAULT 0,
  `recsentence` int(11) DEFAULT 0,
  `time` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.mdt_convictions: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.mdt_data
CREATE TABLE IF NOT EXISTS `mdt_data` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cid` varchar(20) NOT NULL,
  `information` mediumtext DEFAULT NULL,
  `tags` text NOT NULL,
  `gallery` text NOT NULL,
  `jobtype` varchar(25) DEFAULT 'police',
  `pfp` text DEFAULT NULL,
  `fingerprint` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`cid`),
  KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.mdt_data: ~47 rows (approximately)
INSERT INTO `mdt_data` (`id`, `cid`, `information`, `tags`, `gallery`, `jobtype`, `pfp`, `fingerprint`) VALUES
	(38, '0461', NULL, '', '', 'police', NULL, 'wo987q30xDJ3111'),
	(49, '0595', NULL, '', '', 'police', NULL, 'xT376l23eAF2836'),
	(35, '0887', NULL, '', '', 'police', NULL, 'oX499F79trF0144'),
	(43, '09', NULL, '', '', 'police', NULL, 'kd824x93ryq1829'),
	(33, '141195', NULL, '', '', 'police', NULL, 'Qe495P92SFH0910'),
	(14, '16', NULL, '', '', 'police', NULL, 'lb669l74bEa3339'),
	(31, '19', NULL, '', '', 'police', NULL, 'mn416I34zFg3305'),
	(48, '193367', NULL, '', '', 'police', NULL, 'hY877B72RJm8197'),
	(12, '21', NULL, '', '', 'police', NULL, 'me288w47BDt0494'),
	(36, '24', NULL, '', '', 'police', NULL, 'kU032e17kOT6466'),
	(55, '2651', NULL, '', '', 'police', NULL, 'ic149x94KtO5172'),
	(47, '27', NULL, '', '', 'police', NULL, 'hy373f48MKR8979'),
	(4, '2700', NULL, '', '', 'police', NULL, 'fs742M50Pno7693'),
	(17, '2721', NULL, '', '', 'police', NULL, 'eo940n14Yae8151'),
	(30, '289411', NULL, '', '', 'police', NULL, 'zs649j77Xnz3322'),
	(25, '29', NULL, '', '', 'police', NULL, 'vd857r90aVk7154'),
	(29, '299180', NULL, '', '', 'police', NULL, 'LB248W39zrY6523'),
	(10, '30', NULL, '', '', 'police', NULL, 'dh289A69FFR3828'),
	(5, '3379', NULL, '', '', 'police', NULL, 'zE781W72oIh7828'),
	(45, '345963', NULL, '', '', 'police', NULL, 'Bo106y22XZa2399'),
	(34, '355660', NULL, '', '', 'police', NULL, 'aq449Y34ogP9066'),
	(26, '379095', NULL, '', '', 'police', NULL, 'Ho206w15OPv3951'),
	(50, '41', NULL, '', '', 'police', NULL, 'PA096V99HWS2097'),
	(52, '412211', NULL, '', '', 'police', NULL, 'Fs261s29MAP9628'),
	(16, '417707', NULL, '', '', 'police', NULL, 'DO364l01BGu3492'),
	(11, '417755', NULL, '', '', 'police', NULL, 'Pd673S73mPC9982'),
	(22, '429474', NULL, '', '', 'police', NULL, 'Il075m66Qbc7354'),
	(54, '486445', NULL, '', '', 'police', NULL, 'nU033c37zTE9979'),
	(13, '49', NULL, '', '', 'police', NULL, 'hh707R76Pgj7151'),
	(42, '55', NULL, '', '', 'police', NULL, 'LE293S21Tkc1915'),
	(53, '58', NULL, '', '', 'police', NULL, 'JW594F35tGL1697'),
	(9, '590679', NULL, '', '', 'police', NULL, 'PC661r12ppQ4244'),
	(51, '6270', NULL, '', '', 'police', NULL, 'IK429E31PjE1549'),
	(8, '63', NULL, '', '', 'police', NULL, 'eL212s66cgH3699'),
	(24, '638517', NULL, '', '', 'police', NULL, 'bB129G86tQT5051'),
	(23, '646241', NULL, '', '', 'police', NULL, 'ni105m30zpL0402'),
	(44, '65', NULL, '', '', 'police', NULL, 'IR309H45fai7554'),
	(20, '6840', NULL, '', '', 'police', NULL, 'Hx317H92pzZ0973'),
	(40, '69', NULL, '', '', 'police', NULL, 'iU317J34Gza0211'),
	(19, '70', NULL, '', '', 'police', NULL, 'xo215w99hji2598'),
	(21, '7044', NULL, '', '', 'police', NULL, 'WU587O85oqX4692'),
	(27, '75', NULL, '', '', 'police', NULL, 'Ig589B50LzW8360'),
	(15, '780964', NULL, '', '', 'police', NULL, 'hA138S47GeP8139'),
	(6, '8130', NULL, '', '', 'police', NULL, 'tG778Q63uUl9243'),
	(32, '82', NULL, '', '', 'police', NULL, 'Cl102O80zDc5516'),
	(56, '85', NULL, '', '', 'police', NULL, 'wl364q49kJx1371'),
	(46, '86', NULL, '', '', 'police', NULL, 'bX308b41cxO0820'),
	(37, '863075', NULL, '', '', 'police', NULL, 'RT321S46TBz7521'),
	(39, '884908', NULL, '', '', 'police', NULL, 'cm775d72hqC2374'),
	(18, '8917', NULL, '', '', 'police', NULL, 'hF417y60WvB8316'),
	(28, '92', NULL, '', '', 'police', NULL, 'ne617P81tIW2265'),
	(7, '99', NULL, '', '', 'police', NULL, 'lC800I74hTo9398');

-- Dumping structure for table rc2filesv2.0.mdt_impound
CREATE TABLE IF NOT EXISTS `mdt_impound` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `vehicleid` int(11) NOT NULL,
  `linkedreport` int(11) NOT NULL,
  `fee` int(11) DEFAULT NULL,
  `time` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.mdt_impound: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.mdt_incidents
CREATE TABLE IF NOT EXISTS `mdt_incidents` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `author` varchar(50) NOT NULL DEFAULT '',
  `title` varchar(50) NOT NULL DEFAULT '0',
  `details` text NOT NULL,
  `tags` text NOT NULL,
  `officersinvolved` text NOT NULL,
  `civsinvolved` text NOT NULL,
  `evidence` text NOT NULL,
  `time` varchar(20) DEFAULT NULL,
  `jobtype` varchar(25) NOT NULL DEFAULT 'police',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.mdt_incidents: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.mdt_logs
CREATE TABLE IF NOT EXISTS `mdt_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `text` text NOT NULL,
  `time` varchar(20) DEFAULT NULL,
  `jobtype` varchar(25) DEFAULT 'police',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.mdt_logs: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.mdt_reports
CREATE TABLE IF NOT EXISTS `mdt_reports` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `author` varchar(50) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `tags` text DEFAULT NULL,
  `officersinvolved` text DEFAULT NULL,
  `civsinvolved` text DEFAULT NULL,
  `gallery` text DEFAULT NULL,
  `time` varchar(20) DEFAULT NULL,
  `jobtype` varchar(25) DEFAULT 'police',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.mdt_reports: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.mdt_vehicleinfo
CREATE TABLE IF NOT EXISTS `mdt_vehicleinfo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `plate` varchar(50) DEFAULT NULL,
  `information` text NOT NULL DEFAULT '',
  `stolen` tinyint(1) NOT NULL DEFAULT 0,
  `code5` tinyint(1) NOT NULL DEFAULT 0,
  `image` text NOT NULL DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.mdt_vehicleinfo: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.newscript
CREATE TABLE IF NOT EXISTS `newscript` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` longtext NOT NULL,
  `item` longtext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.newscript: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.objects
CREATE TABLE IF NOT EXISTS `objects` (
  `id` int(11) NOT NULL,
  `model` longtext NOT NULL,
  `coords` longtext NOT NULL,
  `type` longtext NOT NULL,
  `options` longtext NOT NULL,
  `name` longtext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.objects: ~16 rows (approximately)
INSERT INTO `objects` (`id`, `model`, `coords`, `type`, `options`, `name`) VALUES
	(1, 'prop_pap_camera_01', '{"x":-542.607177734375,"y":-197.76051330566407,"z":37.7710075378418,"w":0.0}', '', '{"SpawnRange":100}', 'cam'),
	(3, 'prop_ing_camera_01', '{"x":-543.35693359375,"y":-198.58139038085938,"z":38.12596893310547,"w":260.0}', '', '{"SpawnRange":100}', 'prop_ing_camera_01'),
	(5, 'prop_office_desk_01', '{"x":-1565.1898193359376,"y":-1026.10693359375,"z":12.01833248138427,"w":320.0}', '', '{"SpawnRange":200}', 'Speedone 1'),
	(6, 'v_club_officechair', '{"x":-1565.8369140625,"y":-1026.7659912109376,"z":12.01833629608154,"w":140.0}', '', '{"SpawnRange":200}', 'speedone 2'),
	(7, 'prop_cs_office_chair', '{"x":-1565.181396484375,"y":-1025.1728515625,"z":12.01836585998535,"w":50.0}', '', '{"SpawnRange":200}', 'speedone 3'),
	(8, 'prop_cs_office_chair', '{"x":-1564.2799072265626,"y":-1025.9232177734376,"z":12.0182991027832,"w":230.0}', '', '{"SpawnRange":100}', 'speedone 4'),
	(9, 'ex_office_swag_pills4', '{"x":-1564.2899169921876,"y":-1026.841552734375,"z":12.01826572418212,"w":50.0}', '', '{"SpawnRange":100}', 'speedone 5'),
	(10, 'v_ilev_mp_bedsidebook', '{"x":-1564.706298828125,"y":-1026.463623046875,"z":12.73817253112793,"w":0.0}', '', '{"SpawnRange":100}', 'speedone 6'),
	(12, 'bkr_prop_fakeid_clipboard_01a', '{"x":-1565.67236328125,"y":-1025.862060546875,"z":12.73817253112793,"w":345.0}', '', '{"SpawnRange":100}', 'bkr_prop_fakeid_clipboard'),
	(13, 'xm_prop_x17_computer_01', '{"x":-69.87239074707031,"y":73.25511169433594,"z":75.64765167236328,"w":60.0}', '', '{"SpawnRange":100}', 'xm_prop_x17_computer_01'),
	(14, 'v_res_mousemat', '{"x":-69.39205932617188,"y":73.45680236816406,"z":75.64765167236328,"w":60.0}', '', '{"SpawnRange":100}', 'v_res_mousemat'),
	(15, 'prop_office_desk_01', '{"x":272.94281005859377,"y":-3017.76318359375,"z":4.70536613464355,"w":90.0}', '', '{"SpawnRange":100}', 'truckD 1'),
	(18, 'v_club_officechair', '{"x":273.91845703125,"y":-3017.8271484375,"z":4.70171880722045,"w":270.0}', '', '{"SpawnRange":100}', 'v_club_officechair 2'),
	(19, 'prop_cs_office_chair', '{"x":272.1376953125,"y":-3017.18408203125,"z":4.70837545394897,"w":0.0}', '', '{"SpawnRange":100}', 'prop_cs_office_chair 2'),
	(20, 'prop_cs_office_chair', '{"x":272.1457214355469,"y":-3018.25390625,"z":4.70834589004516,"w":180.0}', '', '{"SpawnRange":100}', 'prop_cs_office_chair 22'),
	(21, 'v_ilev_mp_bedsidebook', '{"x":272.9459228515625,"y":-3017.171142578125,"z":5.42525053024292,"w":320.0}', '', '{"SpawnRange":100}', 'v_ilev_mp_bedsidebook 2');

-- Dumping structure for table rc2filesv2.0.occasion_vehicles
CREATE TABLE IF NOT EXISTS `occasion_vehicles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `seller` varchar(50) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `plate` varchar(50) DEFAULT NULL,
  `model` varchar(50) DEFAULT NULL,
  `mods` text DEFAULT NULL,
  `occasionid` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `occasionId` (`occasionid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.occasion_vehicles: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.otherstashitems
CREATE TABLE IF NOT EXISTS `otherstashitems` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `stash` varchar(255) NOT NULL DEFAULT '[]',
  `items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`stash`) USING BTREE,
  KEY `id` (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.otherstashitems: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.ox_doorlock
CREATE TABLE IF NOT EXISTS `ox_doorlock` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=334 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.ox_doorlock: ~173 rows (approximately)
INSERT INTO `ox_doorlock` (`id`, `name`, `data`) VALUES
	(65, 'mafia', '{"maxDistance":2,"state":1,"doors":[{"model":-52575179,"coords":{"x":1395.8284912109376,"y":1151.6588134765626,"z":114.48335266113281},"heading":270},{"model":-1032171637,"coords":{"x":1395.8284912109376,"y":1153.8577880859376,"z":114.48335266113281},"heading":270}],"doorRate":1,"coords":{"x":1395.8284912109376,"y":1152.75830078125,"z":114.48335266113281},"groups":{"mafia":0}}'),
	(67, 'mafia1', '{"maxDistance":2,"state":1,"doors":[{"model":-1032171637,"coords":{"x":1390.4779052734376,"y":1163.4378662109376,"z":114.48320007324219},"heading":270},{"model":-52575179,"coords":{"x":1390.4779052734376,"y":1161.2379150390626,"z":114.48320007324219},"heading":270}],"doorRate":1,"coords":{"x":1390.4779052734376,"y":1162.337890625,"z":114.48320007324219},"groups":{"mafia":0}}'),
	(68, 'mafia', '{"maxDistance":2,"state":1,"doors":[{"model":1504256620,"coords":{"x":1395.9202880859376,"y":1142.904052734375,"z":114.79020690917969},"heading":270},{"model":262671971,"coords":{"x":1395.919921875,"y":1140.70458984375,"z":114.79020690917969},"heading":90}],"doorRate":1,"coords":{"x":1395.920166015625,"y":1141.8043212890626,"z":114.79020690917969},"groups":{"mafia":0}}'),
	(69, 'mafia', '{"maxDistance":2,"state":1,"doors":[{"model":-52575179,"coords":{"x":1390.665771484375,"y":1133.3172607421876,"z":114.48084259033203},"heading":90},{"model":-1032171637,"coords":{"x":1390.665771484375,"y":1131.1170654296876,"z":114.48084259033203},"heading":90}],"doorRate":1,"coords":{"x":1390.665771484375,"y":1132.2171630859376,"z":114.48084259033203},"groups":{"mafia":0}}'),
	(71, 'mafia', '{"maxDistance":2,"state":1,"doors":[{"model":-52575179,"coords":{"x":1398.2886962890626,"y":1128.314208984375,"z":114.48359680175781},"heading":180},{"model":-1032171637,"coords":{"x":1400.4888916015626,"y":1128.314208984375,"z":114.48359680175781},"heading":180}],"doorRate":1,"coords":{"x":1399.3887939453126,"y":1128.314208984375,"z":114.48359680175781},"groups":{"mafia":0}}'),
	(72, 'mafia', '{"maxDistance":2,"state":1,"doors":[{"model":-1032171637,"coords":{"x":1402.688232421875,"y":1128.314208984375,"z":114.48359680175781},"heading":180},{"model":-52575179,"coords":{"x":1400.4881591796876,"y":1128.314208984375,"z":114.48359680175781},"heading":180}],"doorRate":1,"coords":{"x":1401.588134765625,"y":1128.314208984375,"z":114.48359680175781},"groups":{"mafia":0}}'),
	(73, 'mafia', '{"maxDistance":2,"state":1,"doors":[{"model":-52575179,"coords":{"x":1409.292236328125,"y":1148.454345703125,"z":114.4869155883789},"heading":90},{"model":-1032171637,"coords":{"x":1409.2921142578126,"y":1146.254150390625,"z":114.4869155883789},"heading":90}],"doorRate":1,"coords":{"x":1409.292236328125,"y":1147.354248046875,"z":114.4869155883789},"groups":{"mafia":0}}'),
	(74, 'mafia', '{"maxDistance":2,"state":1,"doors":[{"model":-52575179,"coords":{"x":1409.292236328125,"y":1150.654296875,"z":114.4869155883789},"heading":90},{"model":-1032171637,"coords":{"x":1409.2921142578126,"y":1148.4541015625,"z":114.4869155883789},"heading":90}],"doorRate":1,"coords":{"x":1409.292236328125,"y":1149.55419921875,"z":114.4869155883789},"groups":{"mafia":0}}'),
	(75, 'mafia', '{"maxDistance":2,"state":1,"doors":[{"model":-1032171637,"coords":{"x":1409.2921142578126,"y":1144.05419921875,"z":114.4869155883789},"heading":90},{"model":-52575179,"coords":{"x":1409.292236328125,"y":1146.2542724609376,"z":114.4869155883789},"heading":90}],"doorRate":1,"coords":{"x":1409.292236328125,"y":1145.154296875,"z":114.4869155883789},"groups":{"mafia":0}}'),
	(76, 'mafia', '{"maxDistance":2,"state":1,"doors":[{"model":-52575179,"coords":{"x":1408.5811767578126,"y":1158.965087890625,"z":114.4832992553711},"heading":270},{"model":-1032171637,"coords":{"x":1408.5811767578126,"y":1161.164794921875,"z":114.4832992553711},"heading":270}],"doorRate":1,"coords":{"x":1408.5811767578126,"y":1160.06494140625,"z":114.4832992553711},"groups":{"mafia":0}}'),
	(77, 'mafia', '{"maxDistance":2,"state":1,"doors":[{"model":-1032171637,"coords":{"x":1408.5811767578126,"y":1165.8338623046876,"z":114.4832992553711},"heading":270},{"model":-52575179,"coords":{"x":1408.5811767578126,"y":1163.6341552734376,"z":114.4832992553711},"heading":270}],"doorRate":1,"coords":{"x":1408.5811767578126,"y":1164.7340087890626,"z":114.4832992553711},"groups":{"mafia":0}}'),
	(78, 'mafia', '{"maxDistance":2,"heading":90,"doors":false,"doorRate":1,"model":-1170718279,"coords":{"x":1404.603759765625,"y":1137.4656982421876,"z":114.58918762207031},"groups":{"mafia":0},"state":1}'),
	(80, 'burger', '{"groups":{"burgershot":0},"doors":[{"model":1724308471,"heading":124,"coords":{"x":-1183.3726806640626,"y":-885.5643920898438,"z":13.90346240997314}},{"model":-571782594,"heading":304,"coords":{"x":-1184.7164306640626,"y":-883.5756225585938,"z":13.90346240997314}}],"doorRate":1,"state":1,"maxDistance":3,"coords":{"x":-1184.0445556640626,"y":-884.5700073242188,"z":13.90346240997314}}'),
	(81, 'burger', '{"groups":{"burgershot":0},"maxDistance":3,"model":1618088565,"coords":{"x":-1185.4970703125,"y":-894.5897827148438,"z":13.90246200561523},"doors":false,"state":1,"doorRate":1,"heading":124}'),
	(82, 'burger', '{"groups":{"burgershot":0},"maxDistance":3,"coords":{"x":-1197.7823486328126,"y":-884.361328125,"z":13.90346240997314},"doors":[{"coords":{"x":-1196.7879638671876,"y":-883.689453125,"z":13.90346240997314},"model":1724308471,"heading":214},{"coords":{"x":-1198.7767333984376,"y":-885.0332641601563,"z":13.90346240997314},"model":-571782594,"heading":34}],"state":1,"doorRate":1}'),
	(83, 'burger', '{"groups":{"burgershot":0},"maxDistance":3,"model":547885802,"coords":{"x":-1182.503173828125,"y":-899.5582275390625,"z":13.90246200561523},"doors":false,"state":1,"doorRate":1,"heading":124}'),
	(84, 'burger', '{"groups":{"burgershot":0},"maxDistance":3,"model":1009568243,"coords":{"x":-1176.6092529296876,"y":-895.5757446289063,"z":13.90446281433105},"doors":false,"state":1,"doorRate":1,"heading":124}'),
	(85, 'a', '{"groups":{"atom":0},"maxDistance":3,"coords":{"x":81.59193420410156,"y":275.4132995605469,"z":110.56688690185547},"doors":[{"coords":{"x":82.76136016845703,"y":274.9876708984375,"z":110.56688690185547},"model":-862896030,"heading":340},{"coords":{"x":80.4225082397461,"y":275.83892822265627,"z":110.56688690185547},"model":2050300835,"heading":160}],"state":1,"doorRate":1}'),
	(86, 'a', '{"groups":{"atom":0},"maxDistance":3,"coords":{"x":79.60089111328125,"y":288.948486328125,"z":110.56688690185547},"doors":[{"coords":{"x":80.02653503417969,"y":290.117919921875,"z":110.56688690185547},"model":2050300835,"heading":70},{"coords":{"x":79.17525482177735,"y":287.7790832519531,"z":110.56688690185547},"model":-862896030,"heading":250}],"state":1,"doorRate":1}'),
	(87, 'a', '{"groups":{"atom":0},"maxDistance":3,"coords":{"x":89.17538452148438,"y":290.46746826171877,"z":109.71540069580078},"doors":[{"coords":{"x":89.02409362792969,"y":290.0517883300781,"z":109.71540069580078},"model":-93286271,"heading":250},{"coords":{"x":89.32667541503906,"y":290.8831481933594,"z":109.71540069580078},"model":-93286271,"heading":70}],"state":1,"doorRate":1}'),
	(89, 'a', '{"state":1,"coords":{"x":90.48094177246094,"y":297.510986328125,"z":110.34552764892578},"model":717680614,"maxDistance":2,"doorRate":1,"groups":{"atom":0},"doors":false,"heading":340}'),
	(90, 'a', '{"groups":{"atom":0},"maxDistance":2,"model":1801511700,"coords":{"x":86.11734771728516,"y":298.1405944824219,"z":110.3944091796875},"doors":false,"state":1,"doorRate":1,"heading":70}'),
	(91, 'a', '{"groups":{"atom":0},"maxDistance":2,"model":1801511700,"coords":{"x":87.54962921142578,"y":295.3215026855469,"z":110.3944091796875},"doors":false,"state":1,"doorRate":1,"heading":340}'),
	(92, 'h', '{"groups":{"hornys":0},"maxDistance":2,"coords":{"x":1241.745849609375,"y":-366.2578125,"z":69.2342300415039},"doors":[{"coords":{"x":1243.01611328125,"y":-366.5981750488281,"z":69.2342300415039},"model":-726346986,"heading":165},{"coords":{"x":1240.4754638671876,"y":-365.91741943359377,"z":69.2342300415039},"model":501736823,"heading":345}],"state":1,"doorRate":1}'),
	(93, 'h', '{"groups":{"hornys":0},"maxDistance":2,"coords":{"x":1235.200439453125,"y":-355.0050354003906,"z":69.2342300415039},"doors":[{"coords":{"x":1235.5408935546876,"y":-353.73419189453127,"z":69.2342300415039},"model":501736823,"heading":255},{"coords":{"x":1234.85986328125,"y":-356.27587890625,"z":69.2342300415039},"model":-726346986,"heading":75}],"state":1,"doorRate":1}'),
	(94, 'h', '{"groups":{"hornys":0},"maxDistance":2,"model":1358044601,"coords":{"x":1242.441162109375,"y":-353.7304382324219,"z":69.22708129882813},"doors":false,"state":1,"doorRate":1,"heading":165}'),
	(95, 'h', '{"groups":{"hornys":0},"maxDistance":2,"model":-1265474312,"coords":{"x":1247.08642578125,"y":-355.6158447265625,"z":69.22708129882813},"doors":false,"state":1,"doorRate":1,"heading":345}'),
	(96, 'h', '{"groups":{"hornys":0},"maxDistance":2,"model":1358044601,"coords":{"x":1246.71533203125,"y":-353.67572021484377,"z":69.22708129882813},"doors":false,"state":1,"doorRate":1,"heading":75}'),
	(97, 'h', '{"groups":{"hornys":0},"maxDistance":2,"model":-147325430,"coords":{"x":1246.293212890625,"y":-350.56890869140627,"z":69.22213745117188},"doors":false,"state":1,"doorRate":1,"heading":165}'),
	(98, 'h', '{"groups":{"hornys":0},"maxDistance":2,"model":2096461247,"coords":{"x":1241.003662109375,"y":-350.7965087890625,"z":69.22708129882813},"doors":false,"state":1,"doorRate":1,"heading":255}'),
	(99, 's', '{"groups":{"seafood":0},"maxDistance":2,"coords":{"x":-1824.295654296875,"y":-1185.231689453125,"z":14.45957946777343},"doors":[{"coords":{"x":-1825.3056640625,"y":-1184.6485595703126,"z":14.45957946777343},"model":-689707675,"heading":330},{"coords":{"x":-1823.2857666015626,"y":-1185.814697265625,"z":14.45957946777343},"model":-1427501726,"heading":330}],"state":1,"doorRate":1}'),
	(100, 's', '{"groups":{"seafood":0},"maxDistance":2,"coords":{"x":-1833.71533203125,"y":-1201.546875,"z":14.45957946777343},"doors":[{"coords":{"x":-1834.725341796875,"y":-1200.9637451171876,"z":14.45957946777343},"model":-1427501726,"heading":150},{"coords":{"x":-1832.705322265625,"y":-1202.1298828125,"z":14.45957946777343},"model":-689707675,"heading":150}],"state":1,"doorRate":1}'),
	(101, 's', '{"groups":{"seafood":0},"maxDistance":2,"coords":{"x":-1817.01611328125,"y":-1194.27587890625,"z":14.45957946777343},"doors":[{"coords":{"x":-1816.006103515625,"y":-1194.8590087890626,"z":14.45957946777343},"model":-1427501726,"heading":330},{"coords":{"x":-1818.026123046875,"y":-1193.6927490234376,"z":14.45957946777343},"model":-689707675,"heading":330}],"state":1,"doorRate":1}'),
	(102, 's', '{"groups":{"seafood":0},"maxDistance":2,"model":-1262354275,"coords":{"x":-1840.8992919921876,"y":-1196.2825927734376,"z":14.45421028137207},"doors":false,"state":1,"doorRate":1,"heading":60}'),
	(103, 's', '{"groups":{"seafood":0},"maxDistance":2,"model":2009869895,"coords":{"x":-1845.698974609375,"y":-1191.345458984375,"z":14.45421123504638},"doors":false,"state":1,"doorRate":1,"heading":330}'),
	(104, 's', '{"groups":{"seafood":0},"maxDistance":2,"model":-147325430,"coords":{"x":-1847.2374267578126,"y":-1190.0897216796876,"z":14.45908737182617},"doors":false,"state":1,"doorRate":1,"heading":330}'),
	(105, 's', '{"groups":{"seafood":0},"maxDistance":2,"model":2009869895,"coords":{"x":-1841.6021728515626,"y":-1189.04150390625,"z":14.45421123504638},"doors":false,"state":1,"doorRate":1,"heading":60}'),
	(106, 's', '{"groups":{"seafood":0},"maxDistance":2,"model":1045259123,"coords":{"x":-1844.4951171875,"y":-1185.3121337890626,"z":14.45421123504638},"doors":false,"state":1,"doorRate":1,"heading":330}'),
	(107, 'p', '{"groups":{"pizzeria":0},"maxDistance":2,"coords":{"x":804.4680786132813,"y":-747.9281616210938,"z":27.02702140808105},"doors":[{"coords":{"x":803.2781982421875,"y":-747.9281616210938,"z":27.02702140808105},"model":-49173194,"heading":180},{"coords":{"x":805.657958984375,"y":-747.9281616210938,"z":27.02702140808105},"model":95403626,"heading":180}],"state":1,"doorRate":1}'),
	(108, 'p', '{"groups":{"pizzeria":0},"maxDistance":2,"coords":{"x":794.2511596679688,"y":-758.2516479492188,"z":27.02702140808105},"doors":[{"coords":{"x":794.2511596679688,"y":-757.061767578125,"z":27.02702140808105},"model":95403626,"heading":270},{"coords":{"x":794.2511596679688,"y":-759.4415283203125,"z":27.02702140808105},"model":-49173194,"heading":270}],"state":1,"doorRate":1}'),
	(109, 'p', '{"groups":{"pizzeria":0},"maxDistance":2,"model":1984391163,"coords":{"x":810.4091796875,"y":-756.2732543945313,"z":26.93464088439941},"doors":false,"state":1,"doorRate":1,"heading":0}'),
	(110, 'p', '{"groups":{"pizzeria":0},"maxDistance":2,"model":1984391163,"coords":{"x":806.2781372070313,"y":-765.8098754882813,"z":26.93464088439941},"doors":false,"state":1,"doorRate":1,"heading":180}'),
	(111, 'p', '{"groups":{"pizzeria":0},"maxDistance":2,"model":1984391163,"coords":{"x":811.9174194335938,"y":-762.4280395507813,"z":26.93464088439941},"doors":false,"state":1,"doorRate":1,"heading":90}'),
	(112, 'c', '{"auto":true,"groups":{"carzone":0},"maxDistance":6,"model":1298048347,"coords":{"x":-561.0889892578125,"y":-930.16259765625,"z":25.7881908416748},"doors":false,"state":1,"doorRate":1,"heading":90}'),
	(113, 'b', '{"auto":true,"groups":{"bennys":0},"maxDistance":5,"model":-48831039,"coords":{"x":-230.8119659423828,"y":-1326.9986572265626,"z":30.24859428405761},"doors":false,"state":1,"doorRate":1,"heading":270}'),
	(114, 'b', '{"auto":true,"groups":{"bennys":0},"maxDistance":5,"model":-1453834687,"coords":{"x":-215.73533630371095,"y":-1313.28564453125,"z":30.45402145385742},"doors":false,"state":1,"doorRate":1,"heading":180}'),
	(115, 'b', '{"auto":true,"groups":{"bennys":0},"maxDistance":5,"model":-1453834687,"coords":{"x":-207.76943969726563,"y":-1313.28564453125,"z":30.45402145385742},"doors":false,"state":1,"doorRate":1,"heading":180}'),
	(116, 'b', '{"groups":{"bennys":0},"maxDistance":2,"model":-147325430,"coords":{"x":-197.44644165039063,"y":-1322.0712890625,"z":31.46076011657715},"doors":false,"state":1,"doorRate":1,"heading":90}'),
	(117, 'o', '{"groups":{"ottos":0},"maxDistance":2,"model":-147325430,"coords":{"x":823.7611694335938,"y":-828.9948120117188,"z":26.48237609863281},"doors":false,"state":1,"doorRate":1,"heading":90}'),
	(118, 'o', '{"auto":true,"groups":{"ottos":0},"maxDistance":5,"model":270330101,"coords":{"x":823.8390502929688,"y":-820.27099609375,"z":27.39545822143554},"doors":false,"state":1,"doorRate":1,"heading":270}'),
	(119, 'o', '{"auto":true,"groups":{"ottos":0},"maxDistance":5,"model":270330101,"coords":{"x":823.8389892578125,"y":-812.9501953125,"z":27.39545822143554},"doors":false,"state":1,"doorRate":1,"heading":270}'),
	(120, 'o', '{"auto":true,"groups":{"ottos":0},"maxDistance":5,"model":270330101,"coords":{"x":823.8389892578125,"y":-805.58203125,"z":27.39545822143554},"doors":false,"state":1,"doorRate":1,"heading":270}'),
	(121, 'o', '{"groups":{"ottos":0},"maxDistance":2,"model":-147325430,"coords":{"x":800.3914794921875,"y":-824.3545532226563,"z":26.48451614379882},"doors":false,"state":1,"doorRate":1,"heading":0}'),
	(122, 'o', '{"groups":{"ottos":0},"maxDistance":2,"model":-147325430,"coords":{"x":830.6199340820313,"y":-829.0283813476563,"z":26.48237609863281},"doors":false,"state":1,"doorRate":1,"heading":90}'),
	(123, 'o', '{"groups":{"ottos":0},"maxDistance":2,"model":-147325430,"coords":{"x":829.9662475585938,"y":-824.6747436523438,"z":26.48237609863281},"doors":false,"state":1,"doorRate":1,"heading":180}'),
	(124, 'o', '{"groups":{"ottos":0},"maxDistance":2,"model":263193286,"coords":{"x":840.5321044921875,"y":-820.5624389648438,"z":26.48237228393554},"doors":false,"state":1,"doorRate":1,"heading":0}'),
	(125, 'o', '{"groups":{"ottos":0},"maxDistance":2,"model":-147325430,"coords":{"x":837.6531372070313,"y":-821.3134765625,"z":26.48237609863281},"doors":false,"state":1,"doorRate":1,"heading":270}'),
	(126, 'hy', '{"groups":{"hayes":0},"maxDistance":2,"model":-634936098,"coords":{"x":-1434.1552734375,"y":-448.5860900878906,"z":36.05923461914062},"doors":false,"state":1,"doorRate":1,"heading":32}'),
	(127, 'hy', '{"auto":true,"groups":{"hayes":0},"maxDistance":5,"model":1715394473,"coords":{"x":-1414.869140625,"y":-436.3675231933594,"z":34.77351760864258},"doors":false,"state":1,"doorRate":1,"heading":32}'),
	(128, 'hy', '{"auto":true,"groups":{"hayes":0},"maxDistance":5,"model":1715394473,"coords":{"x":-1427.3262939453126,"y":-444.1515808105469,"z":34.77351760864258},"doors":false,"state":1,"doorRate":1,"heading":32}'),
	(129, 'hy', '{"auto":true,"groups":{"hayes":0},"maxDistance":4,"model":1715394473,"coords":{"x":-1421.1177978515626,"y":-440.2720642089844,"z":34.77351760864258},"doors":false,"state":1,"doorRate":1,"heading":32}'),
	(130, 'hy', '{"doorRate":1,"maxDistance":2,"model":1289778077,"coords":{"x":-1427.525390625,"y":-455.6804504394531,"z":36.05956268310547},"doors":false,"state":1,"heading":302}'),
	(131, 'st', '{"auto":true,"groups":{"strokemaster":0},"maxDistance":5,"model":1195640306,"coords":{"x":-1625.6602783203126,"y":-814.9097900390625,"z":11.84185600280761},"doors":false,"state":1,"doorRate":1,"heading":139}'),
	(132, 'st', '{"auto":true,"groups":{"strokemaster":0},"maxDistance":5,"model":-1733711684,"coords":{"x":-1621.1563720703126,"y":-818.8241577148438,"z":11.84185600280761},"doors":false,"state":1,"doorRate":1,"heading":139}'),
	(133, 'st', '{"auto":true,"groups":{"strokemaster":0},"maxDistance":5,"model":-1216387481,"coords":{"x":-1616.6942138671876,"y":-822.7373046875,"z":11.84185600280761},"doors":false,"state":1,"doorRate":1,"heading":139}'),
	(134, 'st', '{"auto":true,"groups":{"strokemaster":0},"maxDistance":5,"model":-1733711684,"coords":{"x":-1612.2193603515626,"y":-826.6301879882813,"z":11.84185600280761},"doors":false,"state":1,"doorRate":1,"heading":139}'),
	(135, 'st', '{"auto":true,"groups":{"strokemaster":0},"maxDistance":5,"model":-1436005319,"coords":{"x":-1607.760009765625,"y":-830.513427734375,"z":11.84185600280761},"doors":false,"state":1,"doorRate":1,"heading":139}'),
	(136, 'vec3(-1605.212036, -832.447205, 10.378550)', '{"groups":{"strokemaster":0},"maxDistance":2,"model":714428445,"coords":{"x":-1605.2120361328126,"y":-832.4472045898438,"z":10.37854957580566},"doors":false,"state":1,"doorRate":1,"heading":319}'),
	(137, 'st', '{"groups":{"strokemaster":0},"maxDistance":2,"model":-598592616,"coords":{"x":-1607.89892578125,"y":-834.97509765625,"z":10.47097587585449},"doors":false,"state":1,"doorRate":1,"heading":229}'),
	(138, 'st', '{"groups":{"strokemaster":0},"maxDistance":5,"model":-1611744562,"coords":{"x":-1612.47998046875,"y":-840.25634765625,"z":10.46283912658691},"doors":false,"state":1,"doorRate":1,"heading":229}'),
	(139, 'st', '{"groups":{"strokemaster":0},"maxDistance":5,"model":-743902296,"coords":{"x":-1584.038330078125,"y":-838.5380859375,"z":10.26577568054199},"doors":false,"state":1,"doorRate":1,"heading":49}'),
	(140, 'luxury', '{"groups":{"luxury":0},"maxDistance":2,"model":1973010099,"coords":{"x":-48.12820434570312,"y":-1103.4998779296876,"z":27.61301040649414},"doors":false,"state":0,"doorRate":1,"heading":340}'),
	(141, 'lur', '{"groups":{"luxury":0},"maxDistance":2,"model":1973010099,"coords":{"x":-55.95074081420898,"y":-1088.0653076171876,"z":27.61301040649414},"doors":false,"state":0,"doorRate":1,"heading":250}'),
	(142, 'lur', '{"groups":{"luxury":0},"maxDistance":2,"model":2089009131,"coords":{"x":-32.64266967773437,"y":-1108.5592041015626,"z":27.42458724975586},"doors":false,"state":1,"doorRate":1,"heading":250}'),
	(143, 'lur', '{"groups":{"luxury":0},"maxDistance":2,"model":2089009131,"coords":{"x":-30.42845916748047,"y":-1102.47021484375,"z":27.42458724975586},"doors":false,"state":1,"doorRate":1,"heading":70}'),
	(144, 'lur', '{"groups":{"luxury":0},"maxDistance":2,"model":2089009131,"coords":{"x":-27.62104797363281,"y":-1094.7628173828126,"z":27.42458724975586},"doors":false,"state":1,"doorRate":1,"heading":250}'),
	(145, 'tuner', '{"auto":true,"groups":{"tuner":0},"maxDistance":4,"model":-550347177,"coords":{"x":-1145.897705078125,"y":-1991.1444091796876,"z":14.18356990814209},"doors":false,"state":1,"doorRate":1,"heading":135}'),
	(146, 'we', '{"groups":{"weapon":0},"maxDistance":3,"coords":{"x":17.34993934631347,"y":-1115.050048828125,"z":29.94693565368652},"doors":[{"coords":{"x":18.5720100402832,"y":-1115.4947509765626,"z":29.94693565368652},"model":-8873588,"heading":340},{"coords":{"x":16.12786865234375,"y":-1114.605224609375,"z":29.94693565368652},"model":97297972,"heading":160}],"state":1,"doorRate":1}'),
	(147, 'w', '{"groups":{"weapon":0},"maxDistance":3,"model":44561767,"coords":{"x":7.14657020568847,"y":-1101.1256103515626,"z":29.89739036560058},"doors":false,"state":1,"doorRate":1,"heading":340}'),
	(148, 'classicdealer', '{"auto":true,"groups":{"classicdealer":0},"maxDistance":5,"model":2044752428,"coords":{"x":-62.28646850585937,"y":79.83850860595703,"z":72.3387222290039},"doors":false,"state":1,"doorRate":1,"heading":246}'),
	(149, 'classicdealer', '{"groups":{"classicdealer":0},"maxDistance":3,"coords":{"x":-68.76311492919922,"y":64.23542022705078,"z":72.119140625},"doors":[{"coords":{"x":-67.93951416015625,"y":63.76554489135742,"z":72.119140625},"model":2059227086,"heading":150},{"coords":{"x":-69.58671569824219,"y":64.7052993774414,"z":72.119140625},"model":2059227086,"heading":330}],"state":1,"doorRate":1}'),
	(150, 'classicdealer', '{"groups":{"classicdealer":0},"maxDistance":3,"model":-1320876379,"coords":{"x":-56.02398681640625,"y":71.56344604492188,"z":71.9902114868164},"doors":false,"state":1,"doorRate":1,"heading":245}'),
	(151, 'bikedealer', '{"groups":{"bikedealer":0},"maxDistance":3,"coords":{"x":-880.553466796875,"y":-183.53158569335938,"z":38.0025405883789},"doors":[{"coords":{"x":-879.405517578125,"y":-182.92935180664063,"z":38.0025405883789},"model":1132276166,"heading":208},{"coords":{"x":-881.7013549804688,"y":-184.13380432128907,"z":38.0025405883789},"model":1132276166,"heading":27}],"state":1,"doorRate":1}'),
	(152, 'bikedealer', '{"groups":{"bikedealer":0},"maxDistance":3,"coords":{"x":-864.4356689453125,"y":-192.74716186523438,"z":38.0025405883789},"doors":[{"coords":{"x":-865.0850830078125,"y":-191.62464904785157,"z":38.0025405883789},"model":1132276166,"heading":300},{"coords":{"x":-863.7862548828125,"y":-193.8696746826172,"z":38.0025405883789},"model":1132276166,"heading":120}],"state":1,"doorRate":1}'),
	(153, 'be', '{"groups":{"beanmachine":0},"maxDistance":3,"model":494354570,"coords":{"x":128.21339416503907,"y":-1029.455322265625,"z":29.26180076599121},"doors":false,"state":1,"doorRate":1,"heading":340}'),
	(154, 'beanmachine', '{"groups":{"beanmachine":0},"maxDistance":3,"coords":{"x":114.96929931640625,"y":-1038.7716064453126,"z":29.34832000732422},"doors":[{"coords":{"x":114.56291198730469,"y":-1039.88818359375,"z":29.34832000732422},"model":-1182160879,"heading":250},{"coords":{"x":115.37569427490235,"y":-1037.655029296875,"z":29.34832000732422},"model":-747011272,"heading":70}],"state":1,"doorRate":1}'),
	(155, 'police', '{"coords":{"x":1845.3372802734376,"y":2585.348876953125,"z":46.08554077148437},"heading":90,"doorRate":1,"groups":{"police":0},"state":1,"doors":false,"maxDistance":2,"model":1373390714}'),
	(156, 'p', '{"coords":{"x":1835.529052734375,"y":2587.44140625,"z":46.03715515136719},"heading":90,"doorRate":1,"groups":{"police":0},"state":1,"doors":false,"maxDistance":2,"model":-684929024}'),
	(157, 'p', '{"coords":{"x":1837.63525390625,"y":2576.992919921875,"z":46.03863525390625},"heading":0,"doorRate":1,"groups":{"police":0},"state":1,"doors":false,"maxDistance":2,"model":2024969025}'),
	(158, 'p', '{"coords":{"x":1844.4052734375,"y":2576.998291015625,"z":46.03564071655273},"heading":0,"doorRate":1,"groups":{"police":0},"state":1,"doors":false,"maxDistance":2,"model":2024969025}'),
	(159, 'p', '{"coords":{"x":1837.743408203125,"y":2592.1630859375,"z":46.03961181640625},"heading":0,"doorRate":1,"groups":{"police":0},"state":1,"doors":false,"maxDistance":2,"model":-684929024}'),
	(160, 'p', '{"coords":{"x":1838.618408203125,"y":2593.706298828125,"z":46.03639602661133},"heading":270,"doorRate":1,"groups":{"police":0},"state":1,"doors":false,"maxDistance":2,"model":-684929024}'),
	(161, 'p', '{"coords":{"x":1831.3414306640626,"y":2594.993408203125,"z":46.03794860839844},"heading":90,"doorRate":1,"groups":{"police":0},"state":1,"doors":false,"maxDistance":2,"model":-684929024}'),
	(162, 'p', '{"auto":true,"coords":{"x":1844.9984130859376,"y":2604.8125,"z":44.63977813720703},"heading":90,"doorRate":1,"groups":{"police":0},"state":1,"doors":false,"maxDistance":5,"model":741314661}'),
	(163, 'p', '{"auto":true,"coords":{"x":1818.5428466796876,"y":2604.8125,"z":44.61100387573242},"heading":90,"doorRate":1,"groups":{"police":0},"state":1,"doors":false,"maxDistance":5,"model":741314661}'),
	(164, 'p', '{"coords":{"x":1797.7608642578126,"y":2596.56494140625,"z":46.3873062133789},"heading":180,"doorRate":1,"groups":{"police":0},"state":1,"doors":false,"maxDistance":2,"model":-1156020871}'),
	(167, 'p', '{"auto":true,"coords":{"x":1799.6083984375,"y":2616.975341796875,"z":44.6032485961914},"heading":180,"doorRate":1,"groups":{"police":0},"state":1,"doors":false,"maxDistance":5,"model":741314661}'),
	(168, 'p', '{"auto":true,"coords":{"x":1830.13427734375,"y":2703.49853515625,"z":44.44670104980469},"heading":289,"doorRate":1,"groups":{"police":0},"state":1,"doors":false,"maxDistance":5,"model":741314661}'),
	(169, 'vec3(1835.284790, 2689.104004, 44.446701)', '{"auto":true,"coords":{"x":1835.2847900390626,"y":2689.10400390625,"z":44.44670104980469},"heading":110,"doorRate":1,"groups":{"police":0},"state":1,"doors":false,"maxDistance":5,"model":741314661}'),
	(224, 'be', '{"heading":90,"doorRate":1,"model":-147325430,"groups":{"bennys":0},"state":1,"maxDistance":2,"coords":{"x":-226.0601043701172,"y":-1322.0716552734376,"z":31.45024108886718},"doors":false}'),
	(225, 'be', '{"heading":270,"doorRate":1,"model":-147325430,"groups":{"bennys":0},"state":1,"maxDistance":2,"coords":{"x":-230.69924926757813,"y":-1315.1455078125,"z":31.45024108886718},"doors":false}'),
	(230, 'ambulance', '{"state":1,"coords":{"x":346.84515380859377,"y":-1420.841552734375,"z":32.58076477050781},"groups":{"ambulance":0},"maxDistance":2,"doors":[{"coords":{"x":346.0675964355469,"y":-1421.690185546875,"z":32.58143997192383},"model":-1026546088,"heading":50},{"coords":{"x":347.6227111816406,"y":-1419.992919921875,"z":32.5800895690918},"model":-1026546088,"heading":230}],"doorRate":1}'),
	(231, 'ambulance', '{"heading":140,"state":1,"coords":{"x":351.8100891113281,"y":-1427.0751953125,"z":32.5795669555664},"groups":{"ambulance":0},"maxDistance":2,"doors":false,"model":-1789670568,"doorRate":1}'),
	(232, 'ambulance', '{"heading":230,"state":1,"coords":{"x":354.9862976074219,"y":-1426.9510498046876,"z":32.58097839355469},"groups":{"ambulance":0},"maxDistance":2,"doors":false,"model":-1789670568,"doorRate":1}'),
	(233, 'ambulance', '{"state":1,"coords":{"x":363.57696533203127,"y":-1390.58447265625,"z":33.08734130859375},"groups":{"ambulance":0},"maxDistance":2,"doors":[{"coords":{"x":362.79901123046877,"y":-1391.432861328125,"z":33.08734130859375},"model":-1026546088,"heading":50},{"coords":{"x":364.3549499511719,"y":-1389.7362060546876,"z":33.08734130859375},"model":-1026546088,"heading":230}],"doorRate":1}'),
	(234, 'ambulance', '{"state":1,"coords":{"x":368.8619384765625,"y":-1395.01953125,"z":33.08782958984375},"groups":{"ambulance":0},"maxDistance":2,"doors":[{"coords":{"x":368.0843505859375,"y":-1395.8690185546876,"z":33.08782958984375},"model":-1026546088,"heading":50},{"coords":{"x":369.6395568847656,"y":-1394.1700439453126,"z":33.08782958984375},"model":-1026546088,"heading":230}],"doorRate":1}'),
	(251, 'police', '{"coords":{"x":434.6980285644531,"y":-984.3187255859375,"z":30.84099960327148},"doorRate":1,"state":1,"groups":{"police":0},"doors":[{"heading":270,"coords":{"x":434.6980285644531,"y":-985.6184692382813,"z":30.84099960327148},"model":-1095702117},{"heading":90,"coords":{"x":434.6980285644531,"y":-983.0189819335938,"z":30.84099960327148},"model":1239973900}],"maxDistance":2}'),
	(252, 'p', '{"coords":{"x":434.6980285644531,"y":-980.9344482421875,"z":30.84099960327148},"doorRate":1,"state":1,"groups":{"police":0},"doors":[{"heading":90,"coords":{"x":434.6980285644531,"y":-979.6344604492188,"z":30.84099960327148},"model":1239973900},{"heading":270,"coords":{"x":434.6980285644531,"y":-982.2344970703125,"z":30.84099960327148},"model":-1095702117}],"maxDistance":2}'),
	(255, 'w', '{"model":1079515784,"coords":{"x":450.006103515625,"y":-990.751708984375,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":0}'),
	(256, 'w', '{"model":1079515784,"coords":{"x":450.1200256347656,"y":-978.0226440429688,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":270}'),
	(257, 'w', '{"model":1079515784,"coords":{"x":441.2765808105469,"y":-978.0226440429688,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":270}'),
	(258, 'w', '{"model":1079515784,"coords":{"x":453.1710510253906,"y":-974.9238891601563,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":0}'),
	(259, 'w', '{"model":1079515784,"coords":{"x":453.1710205078125,"y":-978.4536743164063,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":0}'),
	(260, 'w', '{"model":1079515784,"coords":{"x":466.22003173828127,"y":-978.0142211914063,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":270}'),
	(262, 'w', '{"coords":{"x":468.7214660644531,"y":-972.0289306640625,"z":30.84099960327148},"doorRate":1,"state":1,"groups":{"police":0},"doors":[{"heading":0,"coords":{"x":470.0209655761719,"y":-972.0289306640625,"z":30.84099960327148},"model":1239973900},{"heading":180,"coords":{"x":467.4219665527344,"y":-972.0289306640625,"z":30.84099960327148},"model":-1095702117}],"maxDistance":2}'),
	(263, 'w', '{"model":1079515784,"coords":{"x":471.2921142578125,"y":-978.9506225585938,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":270}'),
	(264, 'w', '{"model":1079515784,"coords":{"x":474.9697570800781,"y":-985.6483154296875,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":90}'),
	(265, 'w', '{"model":1079515784,"coords":{"x":466.19744873046877,"y":-991.2904663085938,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":90}'),
	(266, 'w', '{"model":1079515784,"coords":{"x":466.80047607421877,"y":-1004.4009399414063,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":90}'),
	(267, 'w', '{"model":1079515784,"coords":{"x":473.1282043457031,"y":-1005.7008666992188,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":270}'),
	(268, 'w', '{"model":1079515784,"coords":{"x":473.1286926269531,"y":-1001.600830078125,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":90}'),
	(269, 'w', '{"model":1079515784,"coords":{"x":458.94708251953127,"y":-990.878662109375,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":0}'),
	(270, 'w', '{"model":1079515784,"coords":{"x":439.07025146484377,"y":-997.6221313476563,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":270}'),
	(271, 'w', '{"coords":{"x":441.89031982421877,"y":-998.8184204101563,"z":30.84099960327148},"doorRate":1,"state":1,"groups":{"police":0},"doors":[{"heading":180,"coords":{"x":440.5908508300781,"y":-998.8184204101563,"z":30.84099960327148},"model":-1095702117},{"heading":0,"coords":{"x":443.1898193359375,"y":-998.8184204101563,"z":30.84099960327148},"model":1239973900}],"maxDistance":2}'),
	(272, 'w', '{"model":794198680,"coords":{"x":425.7547302246094,"y":-998.7609252929688,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":0}'),
	(273, 'w', '{"coords":{"x":440.38116455078127,"y":-988.5215454101563,"z":30.83899879455566},"doorRate":1,"state":1,"groups":{"police":0},"doors":[{"heading":270,"coords":{"x":440.38092041015627,"y":-989.8220825195313,"z":30.83899879455566},"model":1079515784},{"heading":90,"coords":{"x":440.38140869140627,"y":-987.2210083007813,"z":30.83899879455566},"model":1079515784}],"maxDistance":2}'),
	(274, 'w', '{"auto":true,"model":-246583363,"coords":{"x":432.5428466796875,"y":-1001.2202758789063,"z":26.67620849609375},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":5,"heading":0}'),
	(275, 'vec3(451.387207, -1001.220276, 26.669605)', '{"auto":true,"model":-246583363,"coords":{"x":451.38720703125,"y":-1001.2202758789063,"z":26.66960525512695},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":5,"heading":0}'),
	(276, 'w', '{"coords":{"x":457.5987548828125,"y":-992.9671630859375,"z":26.53605842590332},"doorRate":1,"state":1,"groups":{"police":0},"doors":[{"heading":270,"coords":{"x":457.5987548828125,"y":-994.2671508789063,"z":26.53605842590332},"model":1079515784},{"heading":90,"coords":{"x":457.5987548828125,"y":-991.6671142578125,"z":26.53605842590332},"model":1079515784}],"maxDistance":2}'),
	(277, 'w', '{"coords":{"x":457.5987548828125,"y":-980.9132080078125,"z":26.53605842590332},"doorRate":1,"state":1,"groups":{"police":0},"doors":[{"heading":270,"coords":{"x":457.5987548828125,"y":-982.2132568359375,"z":26.53605842590332},"model":1079515784},{"heading":90,"coords":{"x":457.5987548828125,"y":-979.6132202148438,"z":26.53605842590332},"model":1079515784}],"maxDistance":2}'),
	(278, 'w', '{"model":1079515784,"coords":{"x":461.43377685546877,"y":-982.7382202148438,"z":26.53605842590332},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":0}'),
	(279, 'w', '{"model":1079515784,"coords":{"x":471.29217529296877,"y":-978.9482421875,"z":26.53605842590332},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":270}'),
	(280, 'w', '{"model":1079515784,"coords":{"x":478.99212646484377,"y":-980.4404296875,"z":26.53605842590332},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":90}'),
	(281, 'w', '{"model":1079515784,"coords":{"x":466.8006591796875,"y":-1001.6914672851563,"z":26.53605842590332},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":90}'),
	(282, 'w', '{"coords":{"x":468.719970703125,"y":-1004.5409545898438,"z":26.53605842590332},"doorRate":1,"state":1,"groups":{"police":0},"doors":[{"heading":180,"coords":{"x":467.41998291015627,"y":-1004.5409545898438,"z":26.53605842590332},"model":1079515784},{"heading":0,"coords":{"x":470.0199890136719,"y":-1004.5409545898438,"z":26.53605842590332},"model":1079515784}],"maxDistance":2}'),
	(283, 'w', '{"coords":{"x":471.24310302734377,"y":-1006.5909423828125,"z":26.53605842590332},"doorRate":1,"state":1,"groups":{"police":0},"doors":[{"heading":270,"coords":{"x":471.24310302734377,"y":-1007.8909301757813,"z":26.53605842590332},"model":1079515784},{"heading":90,"coords":{"x":471.24310302734377,"y":-1005.2908935546875,"z":26.53605842590332},"model":1079515784}],"maxDistance":2}'),
	(284, 'w', '{"model":1079515784,"coords":{"x":474.11187744140627,"y":-1008.5360107421875,"z":26.53605842590332},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":0}'),
	(285, 'w', '{"model":1079515784,"coords":{"x":476.7686462402344,"y":-1008.5360107421875,"z":26.53605842590332},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":180}'),
	(286, 'w', '{"model":1079515784,"coords":{"x":485.6356506347656,"y":-1008.5360107421875,"z":26.53605842590332},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":180}'),
	(287, 'w', '{"model":1079515784,"coords":{"x":482.96759033203127,"y":-1008.5360107421875,"z":26.53605842590332},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":0}'),
	(288, 'ص', '{"model":1079515784,"coords":{"x":478.2431335449219,"y":-1000.890869140625,"z":26.53605842590332},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":90}'),
	(289, 'w', '{"model":1079515784,"coords":{"x":478.2431335449219,"y":-997.7409057617188,"z":26.53605842590332},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":90}'),
	(290, 'w', '{"model":1079515784,"coords":{"x":481.1180725097656,"y":-986.8786010742188,"z":26.53605842590332},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":0}'),
	(291, 'w', '{"model":794198680,"coords":{"x":469.67364501953127,"y":-983.3413696289063,"z":45.36003875732422},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":180}'),
	(292, 'w', '{"model":-158854912,"coords":{"x":469.67364501953127,"y":-990.5397338867188,"z":45.36003875732422},"doorRate":1,"state":1,"groups":{"police":0},"doors":false,"maxDistance":2,"heading":180}'),
	(293, 'w', '{"coords":{"x":471.2909240722656,"y":-986.9407958984375,"z":40.3573989868164},"doorRate":1,"state":1,"groups":{"police":0},"doors":[{"heading":90,"coords":{"x":471.2909240722656,"y":-985.6407470703125,"z":40.3573989868164},"model":1079515784},{"heading":270,"coords":{"x":471.2909240722656,"y":-988.2408447265625,"z":40.3573989868164},"model":1079515784}],"maxDistance":2}'),
	(294, 'w', '{"coords":{"x":468.719970703125,"y":-1014.5009155273438,"z":26.53596115112304},"doorRate":1,"state":1,"groups":{"police":0},"doors":[{"heading":180,"coords":{"x":470.0199890136719,"y":-1014.5009155273438,"z":26.53596115112304},"model":-158854912},{"heading":0,"coords":{"x":467.41998291015627,"y":-1014.5009155273438,"z":26.53596115112304},"model":794198680}],"maxDistance":2}'),
	(295, 'w', '{"maxDistance":2,"coords":{"x":461.43377685546877,"y":-991.1405029296875,"z":26.53605842590332},"doorRate":1,"doors":false,"model":1079515784,"groups":{"police":0},"state":1,"heading":0}'),
	(296, 'w', '{"maxDistance":2,"coords":{"x":471.2420959472656,"y":-994.5169677734375,"z":26.53605842590332},"doorRate":1,"doors":false,"model":1079515784,"groups":{"police":0},"state":1,"heading":90}'),
	(297, 'w', '{"maxDistance":2,"coords":{"x":482.2794189453125,"y":-996.7158813476563,"z":26.45516586303711},"lockSound":"metal_locker","doors":false,"model":-113421396,"groups":{"police":0},"state":1,"heading":180,"unlockSound":"metallic_creak","doorRate":1}'),
	(298, 'w', '{"maxDistance":2,"coords":{"x":484.3464660644531,"y":-998.3005981445313,"z":26.56681060791015},"lockSound":"metal_locker","doors":false,"model":-300093563,"groups":{"police":0},"state":1,"heading":90,"unlockSound":"metallic_creak","doorRate":1}'),
	(299, 'w', '{"maxDistance":2,"coords":{"x":484.3464660644531,"y":-1002.8811645507813,"z":26.56681060791015},"lockSound":"metal_locker","doors":false,"model":11515395,"groups":{"police":0},"state":1,"heading":90,"unlockSound":"metallic_creak","doorRate":1}'),
	(300, 'w', '{"maxDistance":2,"coords":{"x":485.429443359375,"y":-986.9352416992188,"z":25.4171199798584},"lockSound":"metal_locker","doors":false,"model":-691335480,"groups":{"police":0},"state":1,"heading":0,"unlockSound":"metallic_creak","doorRate":1}'),
	(301, 'w', '{"maxDistance":2,"coords":{"x":478.9941101074219,"y":-987.70458984375,"z":26.45516586303711},"lockSound":"metal_locker","doors":false,"model":-113421396,"groups":{"police":0},"state":1,"heading":90,"unlockSound":"metallic_creak","doorRate":1}'),
	(302, 'w', '{"maxDistance":2,"coords":{"x":477.40838623046877,"y":-989.7466430664063,"z":26.56681060791015},"lockSound":"metal_locker","doors":false,"model":-300093563,"groups":{"police":0},"state":1,"heading":0,"unlockSound":"metallic_creak","doorRate":1}'),
	(303, 'w', '{"maxDistance":2,"coords":{"x":477.40838623046877,"y":-986.9625854492188,"z":26.56681060791015},"lockSound":"metal_locker","doors":false,"model":11515395,"groups":{"police":0},"state":1,"heading":180,"unlockSound":"metallic_creak","doorRate":1}'),
	(304, 'w', '{"maxDistance":2,"coords":{"x":472.6778259277344,"y":-989.7466430664063,"z":26.56681060791015},"lockSound":"metal_locker","doors":false,"model":11515395,"groups":{"police":0},"state":1,"heading":0,"unlockSound":"metallic_creak","doorRate":1}'),
	(305, 'w', '{"maxDistance":2,"coords":{"x":472.6778259277344,"y":-986.9625854492188,"z":26.56681060791015},"lockSound":"metal_locker","doors":false,"model":-300093563,"groups":{"police":0},"state":1,"heading":180,"unlockSound":"metallic_creak","doorRate":1}'),
	(306, 'w', '{"maxDistance":2,"coords":{"x":480.76812744140627,"y":-1000.515869140625,"z":26.47961616516113},"lockSound":"metal_locker","doors":false,"model":-113421396,"groups":{"police":0},"state":1,"heading":0,"unlockSound":"metallic_creak","doorRate":1}'),
	(307, 'w', '{"maxDistance":2,"coords":{"x":480.76812744140627,"y":-1004.6221313476563,"z":26.47961616516113},"lockSound":"metal_locker","doors":false,"model":-113421396,"groups":{"police":0},"state":1,"heading":0,"unlockSound":"metallic_creak","doorRate":1}'),
	(308, 'a', '{"doorRate":1,"heading":140,"doors":false,"state":1,"maxDistance":2,"model":-1298168329,"coords":{"x":381.6592102050781,"y":-1407.841796875,"z":33.09044647216797},"groups":{"ambulance":0}}'),
	(309, 'c', '{"doorRate":1,"coords":{"x":204.01898193359376,"y":-1314.8917236328126,"z":3.19447231292724},"heading":50,"maxDistance":2,"state":1,"items":[{"name":"weapon_crowbar"}],"model":1937164699,"doors":false}'),
	(310, 'c', '{"doorRate":1,"coords":{"x":-5.95417118072509,"y":-1843.3702392578126,"z":17.57982635498047},"heading":16,"maxDistance":2,"state":1,"items":[{"name":"weapon_crowbar"}],"model":-262779532,"doors":false}'),
	(311, 'w', '{"doorRate":1,"coords":{"x":431.697998046875,"y":-1687.93505859375,"z":3.19447231292724},"heading":230,"maxDistance":2,"state":1,"items":[{"name":"weapon_crowbar"}],"model":1937164699,"doors":false}'),
	(312, 'w', '{"doorRate":1,"coords":{"x":433.6004333496094,"y":-1719.8045654296876,"z":3.19447612762451},"heading":320,"maxDistance":2,"state":1,"items":[{"name":"weapon_crowbar"}],"model":1937164699,"doors":false}'),
	(313, 'w', '{"doorRate":1,"coords":{"x":-106.27808380126953,"y":-1587.3203125,"z":24.54656791687011},"heading":325,"maxDistance":2,"state":1,"items":[{"name":"weapon_crowbar"}],"model":-868781489,"doors":false}'),
	(314, 'w', '{"doorRate":1,"coords":{"x":485.553466796875,"y":-1502.3167724609376,"z":3.19447422027587},"heading":320,"maxDistance":2,"state":1,"items":[{"name":"weapon_crowbar"}],"model":1937164699,"doors":false}'),
	(317, 'crowbar', '{"state":1,"doors":false,"maxDistance":2,"items":[{"name":"weapon_crowbar"}],"coords":{"x":174.58291625976563,"y":-1994.352783203125,"z":3.1944727897644},"doorRate":1,"heading":230,"model":1937164699}'),
	(318, 'policesandy', '{"doorRate":1,"doors":[{"model":-1140355308,"coords":{"x":1868.6370849609376,"y":3686.693359375,"z":34.4212646484375},"heading":210},{"model":-1140355308,"coords":{"x":1866.38818359375,"y":3685.395263671875,"z":34.4212646484375},"heading":30}],"coords":{"x":1867.5126953125,"y":3686.04443359375,"z":34.4212646484375},"state":1,"maxDistance":2,"groups":{"police":0}}'),
	(319, 'sa', '{"doorRate":1,"doors":[{"model":841810412,"coords":{"x":1870.5904541015626,"y":3695.083984375,"z":34.39527130126953},"heading":300},{"model":1209636955,"coords":{"x":1869.5147705078126,"y":3696.948486328125,"z":34.39856719970703},"heading":300}],"coords":{"x":1870.0526123046876,"y":3696.01611328125,"z":34.39691925048828},"state":1,"maxDistance":2,"groups":{"police":0}}'),
	(320, 'sa', '{"model":385070503,"doorRate":1,"doors":false,"coords":{"x":1858.078125,"y":3688.169189453125,"z":34.39422225952148},"state":1,"maxDistance":2,"heading":30,"groups":{"police":0}}'),
	(321, 'sa', '{"doorRate":1,"doors":[{"model":-906299485,"coords":{"x":1853.380615234375,"y":3688.990478515625,"z":34.39634704589844},"heading":300},{"model":-906299485,"coords":{"x":1854.3175048828126,"y":3687.360595703125,"z":34.39634704589844},"heading":120}],"coords":{"x":1853.84912109375,"y":3688.175537109375,"z":34.39634704589844},"state":1,"maxDistance":2,"groups":{"police":0}}'),
	(322, 'w', '{"model":385070503,"doorRate":1,"doors":false,"coords":{"x":1853.2943115234376,"y":3686.32080078125,"z":34.39641189575195},"state":1,"maxDistance":2,"heading":210,"groups":{"police":0}}'),
	(323, 's', '{"model":-848769624,"doorRate":1,"doors":false,"coords":{"x":1849.0062255859376,"y":3688.071533203125,"z":34.39497756958008},"state":1,"maxDistance":2,"heading":120,"groups":{"police":0}}'),
	(324, 's', '{"model":385070503,"doorRate":1,"doors":false,"coords":{"x":1847.5052490234376,"y":3690.66552734375,"z":34.39462661743164},"state":1,"maxDistance":2,"heading":120,"groups":{"police":0}}'),
	(325, 's', '{"model":385070503,"doorRate":1,"doors":false,"coords":{"x":1848.597900390625,"y":3697.45654296875,"z":34.39399719238281},"state":1,"maxDistance":2,"heading":210,"groups":{"police":0}}'),
	(326, 's', '{"model":385070503,"doorRate":1,"doors":false,"coords":{"x":1850.333251953125,"y":3698.5146484375,"z":34.39593124389648},"state":1,"maxDistance":2,"heading":30,"groups":{"police":0}}'),
	(327, 's', '{"model":385070503,"doorRate":1,"doors":false,"coords":{"x":1855.3372802734376,"y":3699.841552734375,"z":34.39334869384765},"state":1,"maxDistance":2,"heading":300,"groups":{"police":0}}'),
	(328, 's', '{"model":385070503,"doorRate":1,"doors":false,"coords":{"x":1854.6490478515626,"y":3696.43603515625,"z":34.39836883544922},"state":1,"maxDistance":2,"heading":30,"groups":{"police":0}}'),
	(329, 'w', '{"model":385070503,"doorRate":1,"doors":false,"coords":{"x":1851.19384765625,"y":3692.802490234375,"z":34.39631652832031},"state":1,"maxDistance":2,"heading":300,"groups":{"police":0}}'),
	(330, 's', '{"model":-1385904007,"doorRate":1,"doors":false,"coords":{"x":1853.4305419921876,"y":3705.595703125,"z":34.30850219726562},"state":1,"maxDistance":2,"heading":210,"groups":{"police":0}}'),
	(331, 'sandy', '{"maxDistance":2,"model":-1919309060,"unlockSound":"metallic_creak","coords":{"x":1856.818603515625,"y":3702.30810546875,"z":34.39589691162109},"doorRate":1,"state":1,"heading":30,"doors":false,"groups":{"police":0},"lockSound":"metal_locker"}'),
	(332, 'sa', '{"maxDistance":2,"model":-1919309060,"unlockSound":"metallic_creak","coords":{"x":1861.9898681640626,"y":3702.181884765625,"z":34.39391326904297},"doorRate":1,"state":1,"heading":299,"doors":false,"groups":{"police":0},"lockSound":"metal_locker"}'),
	(333, 'sa', '{"maxDistance":2,"model":-1919309060,"unlockSound":"metallic_creak","coords":{"x":1871.79345703125,"y":3710.73193359375,"z":34.39398193359375},"doorRate":1,"state":1,"heading":120,"doors":false,"groups":{"police":0},"lockSound":"metal_locker"}');

-- Dumping structure for table rc2filesv2.0.permissions
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `license` varchar(255) NOT NULL,
  `permission` varchar(255) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `license` (`license`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=389 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.permissions: ~1 rows (approximately)
INSERT INTO `permissions` (`id`, `name`, `license`, `permission`) VALUES
	(388, 'jaberdev', 'license:ce8c58b3e7693a8bbf58c638fa4acc5a28064c42', 'god');

-- Dumping structure for table rc2filesv2.0.phone_chatrooms
CREATE TABLE IF NOT EXISTS `phone_chatrooms` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `room_code` varchar(10) NOT NULL,
  `room_name` varchar(15) NOT NULL,
  `room_owner_id` varchar(20) DEFAULT NULL,
  `room_owner_name` varchar(60) DEFAULT NULL,
  `room_members` text DEFAULT '{}',
  `room_pin` varchar(50) DEFAULT NULL,
  `unpaid_balance` decimal(10,2) DEFAULT 0.00,
  `is_pinned` tinyint(1) DEFAULT 0,
  `created` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `room_code` (`room_code`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.phone_chatrooms: ~3 rows (approximately)
INSERT INTO `phone_chatrooms` (`id`, `room_code`, `room_name`, `room_owner_id`, `room_owner_name`, `room_members`, `room_pin`, `unpaid_balance`, `is_pinned`, `created`) VALUES
	(1, '411', '411', 'official', 'Government', '{}', NULL, 0.00, 1, '2023-05-03 15:08:18'),
	(2, 'lounge', 'The Lounge', 'official', 'Government', '{}', NULL, 0.00, 1, '2023-05-03 15:08:18'),
	(3, 'events', 'Events', 'official', 'Government', '{}', NULL, 0.00, 1, '2023-05-03 15:08:18');

-- Dumping structure for table rc2filesv2.0.phone_chatroom_messages
CREATE TABLE IF NOT EXISTS `phone_chatroom_messages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `room_id` int(10) unsigned DEFAULT NULL,
  `member_id` varchar(20) DEFAULT NULL,
  `member_name` varchar(50) DEFAULT NULL,
  `message` text NOT NULL,
  `is_pinned` tinyint(1) DEFAULT 0,
  `created` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.phone_chatroom_messages: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.phone_gallery
CREATE TABLE IF NOT EXISTS `phone_gallery` (
  `citizenid` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `date` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.phone_gallery: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.phone_invoices
CREATE TABLE IF NOT EXISTS `phone_invoices` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) DEFAULT NULL,
  `amount` int(11) NOT NULL DEFAULT 0,
  `society` tinytext DEFAULT NULL,
  `sender` varchar(50) DEFAULT NULL,
  `sendercitizenid` varchar(50) DEFAULT NULL,
  `time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `citizenid` (`citizenid`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.phone_invoices: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.phone_messages
CREATE TABLE IF NOT EXISTS `phone_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) DEFAULT NULL,
  `number` varchar(50) DEFAULT NULL,
  `messages` text DEFAULT NULL,
  `time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `citizenid` (`citizenid`),
  KEY `number` (`number`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.phone_messages: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.phone_note
CREATE TABLE IF NOT EXISTS `phone_note` (
  `id` int(10) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) DEFAULT NULL,
  `title` text DEFAULT NULL,
  `text` text DEFAULT NULL,
  `lastupdate` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `citizenid` (`citizenid`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.phone_note: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.phone_tweets
CREATE TABLE IF NOT EXISTS `phone_tweets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) DEFAULT NULL,
  `firstName` varchar(25) DEFAULT NULL,
  `lastName` varchar(25) DEFAULT NULL,
  `type` varchar(25) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `url` text DEFAULT NULL,
  `tweetId` varchar(25) NOT NULL,
  `date` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `citizenid` (`citizenid`)
) ENGINE=InnoDB AUTO_INCREMENT=289 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.phone_tweets: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.players
CREATE TABLE IF NOT EXISTS `players` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) NOT NULL,
  `cid` int(11) DEFAULT NULL,
  `steam` varchar(50) DEFAULT NULL,
  `license` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `money` text NOT NULL,
  `charinfo` text DEFAULT NULL,
  `job` text NOT NULL,
  `company` text NOT NULL,
  `gang` text DEFAULT NULL,
  `position` text NOT NULL,
  `metadata` text NOT NULL,
  `inventory` longtext DEFAULT NULL,
  `last_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `garage_limit` int(10) DEFAULT 7,
  PRIMARY KEY (`citizenid`),
  KEY `id` (`id`),
  KEY `last_updated` (`last_updated`),
  KEY `license` (`license`)
) ENGINE=InnoDB AUTO_INCREMENT=2147 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.players: ~1 rows (approximately)
INSERT INTO `players` (`id`, `citizenid`, `cid`, `steam`, `license`, `name`, `money`, `charinfo`, `job`, `company`, `gang`, `position`, `metadata`, `inventory`, `last_updated`, `garage_limit`) VALUES
	(1749, '2651', 2, 'steam:11000016330e55b', 'license:ce8c58b3e7693a8bbf58c638fa4acc5a28064c42', 'jabereyad83', '{"cash":8995773.0,"bank":35171.0,"coins":0,"crypto":0}', '{"lastname":"ww","cid":2,"backstory":"placeholder backstory","phone":"0569273410","nationality":"ww","firstname":"ww","account":"US04OL3045333263","gender":0,"birthdate":"2023-12-31"}', '{"type":"leo","name":"police","label":"Law Enforcement","onduty":false,"grade":{"level":11,"name":"Assistant Chief"},"isboss":true,"payment":1000,"dutys":{"Break":false,"Busy":false,"Dispatch":false}}', '{"name":"seafood","label":"Seafood","onduty":false,"grade":{"level":3,"name":"Owner"},"isboss":true,"payment":850,"isowner":true}', '{"name":"none","spray":{"sprayremovecount":0,"spraycount":0,"xp":0},"label":"No Gang Affiliaton","grade":{"level":0,"name":"none"},"isboss":false}', '{"z":15.05859375,"h":121.88976287841797,"x":-661.5823974609375,"y":-1104.2901611328126}', '{"craftingrep":0,"paycheck":{"amount":16300,"ispaid":false,"ispaymentday":false},"apartment":{"room":101,"floor":1,"bucket":0,"floorbucket":1,"building":1},"phone":[],"timeplayedm":60,"policefines":{"amount":0},"attachmentcraftingrep":0,"bloodtype":"B+","ems":{"dispatch":false,"iswing":true,"dutyhours":0.75,"dispatchpoints":0},"moneyboost":{"amount":0,"stresshold":false},"blueprint":{"pistol_ammo":false,"weapon_pistol_mk2":false,"weapon_heavypistol":false,"weapon_snspistol_mk2":false,"weapon_pistol":false,"weapon_snspistol":false,"weapon_pistol50":false,"weapon_vintagepistol":false},"inlaststand":false,"extrawights":0,"walletid":"FL-80756274","health":100,"criminalrecord":{"hasRecord":false},"recycle":{"grade":1,"amount":0,"progress":1},"dailyluck":{"luck":0},"dealerrep":0,"scrapdata":{"item":"none","time":0,"amount":0},"tracker":{"istracked":false},"services":false,"status":[],"hunger":80.39999999999999,"weapons":{"isammo":false,"ammoamount":0,"ammotype":"none","weapon":"none","iscrafting":false,"time":0,"xp":0},"walkstyle":"none","licences":{"driver":true,"business":false,"weapon":true},"injail":0,"fingerprint":"ic149x94KtO5172","carboostrep":0,"jailitems":[],"inapartment":false,"policelevel":0,"extraslots":0,"crime":{"smallmoneywash":{"time":0,"progress":0,"iswashing":false,"amount":0,"grade":1},"lester":{"moneystorm":{"grade":1,"progress":1}},"storerobbery":{"hackskill":1,"grade":1,"progress":1}},"fishing":{"grade":1,"progress":1},"crimerep":0,"crypto":{"xcoin":0,"lme":0,"gne":0,"shung":0},"thirst":87.40000000000006,"fitbit":[],"ambulancepoints":1,"melting":{"gold":{"amount":0,"ismelting":false}},"policepoints":7,"ambulancelevel":0,"jobrep":{"taxi":{"grade":1,"goods":0,"payment":0,"progress":1},"trucker":{"grade":1,"goods":0,"payment":0,"progress":1},"garbage":{"grade":1,"goods":0,"payment":0,"progress":1},"tow":{"grade":1,"goods":0,"payment":0,"progress":1}},"crafting":{"weapons":{"level":1}},"callbalance":0,"inside":{"apartment":[]},"cops":{"iswing":true,"dispatchpoints":0,"ismotor":false,"dispatch":false,"dutyhours":3.25,"points":3.25},"callsign":"NO TAG","timeplayedh":19,"armor":100,"ishandcuffed":false,"isdead":false,"laptop":{"darkfont":false,"background":"default"},"commandbinds":[],"carboostclass":"D","stress":0,"phonedata":{"InstalledApps":[],"SerialNumber":27184504}}', '[{"name":"ciggypack","type":"item","created":1717781013,"info":[],"amount":1,"slot":1},{"name":"ciggypack","type":"item","created":1717781022,"info":{"worth":20},"amount":1,"slot":2},{"name":"weapon_crowbar","type":"weapon","created":1717793552,"info":{"serie":"65HBU5iC708apUu","ammo":0,"quality":100},"amount":1,"slot":3},{"name":"weapon_pistol","type":"weapon","created":1717955354,"info":{"serie":"31hvV5kB296JIeY","ammo":0,"quality":100},"amount":1,"slot":4},{"name":"ziptie","type":"item","created":1717804716,"info":[],"amount":1,"slot":5},{"name":"lockpick","type":"item","created":1717803494,"info":{"uses":10},"amount":1,"slot":6},{"name":"screwdriverset","type":"item","created":1717803494,"info":[],"amount":1,"slot":7},{"name":"radio","type":"item","created":1717807327,"info":[],"amount":1,"slot":8},{"name":"ciggypack","type":"item","created":1717808227,"info":{"uses":17},"amount":1,"slot":9},{"name":"lighter","type":"item","created":1717808225,"info":[],"amount":1,"slot":10},{"name":"cardrc2","type":"item","created":1717954774,"info":[],"amount":1,"slot":11},{"name":"hacking_device","type":"item","created":1717848471,"info":{"explable":"11/6/2024 5:7","exp":1718107671},"amount":1,"slot":12},{"name":"hacking_device","type":"item","created":1717848717,"info":{"explable":"11/6/2024 5:11","exp":1718107917},"amount":1,"slot":13},{"name":"lockpick","type":"item","created":1717885498,"info":{"uses":10},"amount":1,"slot":14},{"name":"radio","type":"item","created":1717921532,"info":[],"amount":1,"slot":15},{"name":"syphoningkit","type":"item","created":1717885507,"info":{"gasamount":0},"amount":1,"slot":17}]', '2024-06-09 19:44:01', 7);

-- Dumping structure for table rc2filesv2.0.playerskins
CREATE TABLE IF NOT EXISTS `playerskins` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(255) NOT NULL,
  `model` varchar(255) NOT NULL,
  `skin` text NOT NULL,
  `active` tinyint(4) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `citizenid` (`citizenid`),
  KEY `active` (`active`)
) ENGINE=InnoDB AUTO_INCREMENT=118 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.playerskins: ~49 rows (approximately)
INSERT INTO `playerskins` (`id`, `citizenid`, `model`, `skin`, `active`) VALUES
	(11, '3379', 'mp_m_freemode_01', '{"headOverlays":{"lipstick":{"style":0,"color":0,"opacity":0},"chestHair":{"style":0,"color":0,"opacity":0},"blemishes":{"style":0,"color":0,"opacity":0},"blush":{"style":0,"color":0,"opacity":0},"makeUp":{"style":0,"color":0,"secondColor":0,"opacity":0},"sunDamage":{"style":0,"color":0,"opacity":0},"ageing":{"style":0,"color":0,"opacity":0},"eyebrows":{"style":0,"color":0,"opacity":0},"complexion":{"style":0,"color":0,"opacity":0},"beard":{"style":0,"color":0,"opacity":0},"bodyBlemishes":{"style":0,"color":0,"opacity":0},"moleAndFreckles":{"style":0,"color":0,"opacity":0}},"eyeColor":-1,"headBlend":{"shapeThird":0,"skinThird":0,"skinMix":0,"thirdMix":0,"shapeSecond":0,"skinSecond":0,"skinFirst":0,"shapeMix":0,"shapeFirst":0},"model":"mp_m_freemode_01","tattoos":[],"hair":{"style":0,"color":0,"texture":0,"highlight":0},"faceFeatures":{"cheeksWidth":0,"noseWidth":0,"lipsThickness":0,"chinBoneLenght":0,"chinBoneLowering":0,"jawBoneWidth":0,"noseBoneHigh":0,"eyesOpening":0,"cheeksBoneHigh":0,"chinBoneSize":0,"noseBoneTwist":0,"nosePeakHigh":0,"jawBoneBackSize":0,"cheeksBoneWidth":0,"nosePeakLowering":0,"nosePeakSize":0,"neckThickness":0,"chinHole":0,"eyeBrownForward":0,"eyeBrownHigh":0},"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"props":[{"texture":-1,"drawable":-1,"prop_id":0},{"texture":-1,"drawable":-1,"prop_id":1},{"texture":-1,"drawable":-1,"prop_id":2},{"texture":-1,"drawable":-1,"prop_id":6},{"texture":-1,"drawable":-1,"prop_id":7}]}', 1),
	(12, '8130', 'mp_m_freemode_01', '{"model":"mp_m_freemode_01","tattoos":[],"hair":{"highlight":0,"texture":0,"color":0,"style":0},"faceFeatures":{"noseBoneHigh":0,"chinBoneLenght":0,"jawBoneWidth":0,"nosePeakLowering":0,"nosePeakSize":0,"eyeBrownHigh":0,"chinBoneLowering":0,"neckThickness":0,"noseWidth":0,"chinBoneSize":0,"cheeksBoneWidth":0,"chinHole":0,"cheeksWidth":0,"lipsThickness":0,"eyesOpening":0,"noseBoneTwist":0,"jawBoneBackSize":0,"cheeksBoneHigh":0,"eyeBrownForward":0,"nosePeakHigh":0},"headBlend":{"skinSecond":0,"skinThird":0,"shapeMix":0,"shapeThird":0,"skinFirst":0,"shapeSecond":0,"thirdMix":0,"shapeFirst":0,"skinMix":0},"headOverlays":{"eyebrows":{"opacity":0,"color":0,"style":0},"blemishes":{"opacity":0,"color":0,"style":0},"chestHair":{"opacity":0,"color":0,"style":0},"moleAndFreckles":{"opacity":0,"color":0,"style":0},"sunDamage":{"opacity":0,"color":0,"style":0},"lipstick":{"opacity":0,"color":0,"style":0},"bodyBlemishes":{"opacity":0,"color":0,"style":0},"ageing":{"opacity":0,"color":0,"style":0},"complexion":{"opacity":0,"color":0,"style":0},"beard":{"opacity":0,"color":0,"style":0},"makeUp":{"secondColor":0,"opacity":0,"color":0,"style":0},"blush":{"opacity":0,"color":0,"style":0}},"components":[{"texture":0,"component_id":0,"drawable":0},{"texture":0,"component_id":1,"drawable":0},{"texture":0,"component_id":2,"drawable":0},{"texture":0,"component_id":3,"drawable":0},{"texture":0,"component_id":4,"drawable":0},{"texture":0,"component_id":5,"drawable":0},{"texture":0,"component_id":6,"drawable":0},{"texture":0,"component_id":7,"drawable":0},{"texture":0,"component_id":8,"drawable":0},{"texture":0,"component_id":9,"drawable":0},{"texture":0,"component_id":10,"drawable":0},{"texture":0,"component_id":11,"drawable":0}],"eyeColor":-1,"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}]}', 1),
	(13, '99', 'mp_m_freemode_01', '{"headBlend":{"skinMix":0,"thirdMix":0,"skinFirst":0,"shapeThird":0,"shapeSecond":0,"shapeFirst":0,"skinThird":0,"skinSecond":0,"shapeMix":0},"eyeColor":-1,"hair":{"highlight":0,"color":0,"style":0,"texture":0},"faceFeatures":{"eyesOpening":0,"lipsThickness":0,"jawBoneWidth":0,"jawBoneBackSize":0,"cheeksBoneWidth":0,"chinBoneLowering":0,"nosePeakLowering":0,"noseBoneTwist":0,"chinBoneSize":0,"noseBoneHigh":0,"nosePeakHigh":0,"eyeBrownForward":0,"neckThickness":0,"chinBoneLenght":0,"chinHole":0,"nosePeakSize":0,"eyeBrownHigh":0,"cheeksBoneHigh":0,"noseWidth":0,"cheeksWidth":0},"headOverlays":{"beard":{"opacity":0,"color":0,"style":0},"chestHair":{"opacity":0,"color":0,"style":0},"lipstick":{"opacity":0,"color":0,"style":0},"complexion":{"opacity":0,"color":0,"style":0},"ageing":{"opacity":0,"color":0,"style":0},"eyebrows":{"opacity":0,"color":0,"style":0},"makeUp":{"opacity":0,"secondColor":0,"style":0,"color":0},"sunDamage":{"opacity":0,"color":0,"style":0},"blush":{"opacity":0,"color":0,"style":0},"moleAndFreckles":{"opacity":0,"color":0,"style":0},"blemishes":{"opacity":0,"color":0,"style":0},"bodyBlemishes":{"opacity":0,"color":0,"style":0}},"components":[{"drawable":0,"component_id":0,"texture":0},{"drawable":0,"component_id":1,"texture":0},{"drawable":0,"component_id":2,"texture":0},{"drawable":0,"component_id":3,"texture":0},{"drawable":0,"component_id":4,"texture":0},{"drawable":0,"component_id":5,"texture":0},{"drawable":0,"component_id":6,"texture":0},{"drawable":0,"component_id":7,"texture":0},{"drawable":0,"component_id":8,"texture":0},{"drawable":0,"component_id":9,"texture":0},{"drawable":0,"component_id":10,"texture":0},{"drawable":0,"component_id":11,"texture":0}],"model":"mp_m_freemode_01","props":[{"drawable":-1,"prop_id":0,"texture":-1},{"drawable":-1,"prop_id":1,"texture":-1},{"drawable":-1,"prop_id":2,"texture":-1},{"drawable":-1,"prop_id":6,"texture":-1},{"drawable":-1,"prop_id":7,"texture":-1}],"tattoos":[]}', 1),
	(14, '63', 'mp_m_freemode_01', '{"headOverlays":{"sunDamage":{"style":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"moleAndFreckles":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"makeUp":{"secondColor":0,"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0}},"props":[{"texture":-1,"drawable":-1,"prop_id":0},{"texture":-1,"drawable":-1,"prop_id":1},{"texture":-1,"drawable":-1,"prop_id":2},{"texture":-1,"drawable":-1,"prop_id":6},{"texture":-1,"drawable":-1,"prop_id":7}],"tattoos":[],"hair":{"texture":0,"style":0,"highlight":0,"color":0},"eyeColor":-1,"model":"mp_m_freemode_01","components":[{"texture":0,"drawable":0,"component_id":0},{"texture":0,"drawable":0,"component_id":1},{"texture":0,"drawable":0,"component_id":2},{"texture":0,"drawable":0,"component_id":3},{"texture":0,"drawable":0,"component_id":4},{"texture":0,"drawable":0,"component_id":5},{"texture":0,"drawable":0,"component_id":6},{"texture":0,"drawable":0,"component_id":7},{"texture":0,"drawable":0,"component_id":8},{"texture":0,"drawable":0,"component_id":9},{"texture":0,"drawable":0,"component_id":10},{"texture":0,"drawable":0,"component_id":11}],"headBlend":{"skinFirst":0,"shapeThird":0,"shapeFirst":0,"shapeSecond":0,"skinMix":0,"skinThird":0,"thirdMix":0,"shapeMix":0,"skinSecond":0},"faceFeatures":{"nosePeakLowering":0,"nosePeakSize":0,"jawBoneBackSize":0,"eyesOpening":0,"cheeksBoneHigh":0,"eyeBrownForward":0,"noseBoneHigh":0,"noseBoneTwist":0,"cheeksBoneWidth":0,"lipsThickness":0,"jawBoneWidth":0,"nosePeakHigh":0,"noseWidth":0,"eyeBrownHigh":0,"neckThickness":0,"chinBoneLowering":0,"chinBoneSize":0,"chinHole":0,"chinBoneLenght":0,"cheeksWidth":0}}', 1),
	(15, '590679', 'mp_m_freemode_01', '{"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"model":"mp_m_freemode_01","faceFeatures":{"eyeBrownHigh":0,"cheeksWidth":0,"lipsThickness":0,"nosePeakLowering":0,"cheeksBoneWidth":0,"cheeksBoneHigh":0,"chinHole":0,"chinBoneLowering":0,"noseBoneTwist":0,"noseWidth":0,"eyesOpening":0,"jawBoneBackSize":0,"eyeBrownForward":0,"neckThickness":0,"chinBoneSize":0,"nosePeakHigh":0,"jawBoneWidth":0,"nosePeakSize":0,"noseBoneHigh":0,"chinBoneLenght":0},"headBlend":{"thirdMix":0,"shapeThird":0,"shapeMix":0,"shapeSecond":0,"skinThird":0,"skinFirst":0,"shapeFirst":0,"skinMix":0,"skinSecond":0},"headOverlays":{"eyebrows":{"opacity":0,"color":0,"style":0},"chestHair":{"opacity":0,"color":0,"style":0},"ageing":{"opacity":0,"color":0,"style":0},"makeUp":{"color":0,"opacity":0,"secondColor":0,"style":0},"moleAndFreckles":{"opacity":0,"color":0,"style":0},"sunDamage":{"opacity":0,"color":0,"style":0},"beard":{"opacity":0,"color":0,"style":0},"lipstick":{"opacity":0,"color":0,"style":0},"complexion":{"opacity":0,"color":0,"style":0},"blemishes":{"opacity":0,"color":0,"style":0},"bodyBlemishes":{"opacity":0,"color":0,"style":0},"blush":{"opacity":0,"color":0,"style":0}},"hair":{"color":0,"texture":0,"highlight":0,"style":0},"components":[{"component_id":0,"drawable":0,"texture":0},{"component_id":1,"drawable":0,"texture":0},{"component_id":2,"drawable":0,"texture":0},{"component_id":3,"drawable":0,"texture":0},{"component_id":4,"drawable":0,"texture":0},{"component_id":5,"drawable":0,"texture":0},{"component_id":6,"drawable":0,"texture":0},{"component_id":7,"drawable":0,"texture":0},{"component_id":8,"drawable":0,"texture":0},{"component_id":9,"drawable":0,"texture":0},{"component_id":10,"drawable":0,"texture":0},{"component_id":11,"drawable":0,"texture":0}],"tattoos":[],"eyeColor":-1}', 1),
	(16, '30', 'mp_m_freemode_01', '{"headOverlays":{"blush":{"color":0,"style":0,"opacity":0},"lipstick":{"color":0,"style":0,"opacity":0},"beard":{"color":0,"style":0,"opacity":0},"makeUp":{"color":0,"opacity":0,"style":0,"secondColor":0},"ageing":{"color":0,"style":0,"opacity":0},"chestHair":{"color":0,"style":0,"opacity":0},"complexion":{"color":0,"style":0,"opacity":0},"eyebrows":{"color":0,"style":0,"opacity":0},"moleAndFreckles":{"color":0,"style":0,"opacity":0},"blemishes":{"color":0,"style":0,"opacity":0},"sunDamage":{"color":0,"style":0,"opacity":0},"bodyBlemishes":{"color":0,"style":0,"opacity":0}},"faceFeatures":{"chinBoneLowering":0,"nosePeakLowering":0,"cheeksBoneWidth":0,"chinHole":0,"eyeBrownHigh":0,"nosePeakSize":0,"jawBoneBackSize":0,"jawBoneWidth":0,"noseWidth":0,"nosePeakHigh":0,"chinBoneLenght":0,"lipsThickness":0,"eyesOpening":0,"cheeksWidth":0,"noseBoneTwist":0,"neckThickness":0,"eyeBrownForward":0,"chinBoneSize":0,"noseBoneHigh":0,"cheeksBoneHigh":0},"tattoos":[],"hair":{"color":0,"highlight":0,"style":0,"texture":0},"model":"mp_m_freemode_01","headBlend":{"shapeThird":0,"thirdMix":0,"skinSecond":0,"skinThird":0,"shapeSecond":0,"shapeFirst":0,"skinMix":0,"skinFirst":0,"shapeMix":0},"components":[{"drawable":0,"texture":0,"component_id":0},{"drawable":0,"texture":0,"component_id":1},{"drawable":0,"texture":0,"component_id":2},{"drawable":0,"texture":0,"component_id":3},{"drawable":0,"texture":0,"component_id":4},{"drawable":0,"texture":0,"component_id":5},{"drawable":0,"texture":0,"component_id":6},{"drawable":0,"texture":0,"component_id":7},{"drawable":0,"texture":0,"component_id":8},{"drawable":0,"texture":0,"component_id":9},{"drawable":0,"texture":0,"component_id":10},{"drawable":0,"texture":0,"component_id":11}],"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"eyeColor":-1}', 1),
	(17, '417755', 'mp_m_freemode_01', '{"hair":{"texture":0,"color":0,"highlight":0,"style":0},"components":[{"texture":0,"drawable":0,"component_id":0},{"texture":0,"drawable":0,"component_id":1},{"texture":0,"drawable":0,"component_id":2},{"texture":0,"drawable":0,"component_id":3},{"texture":0,"drawable":0,"component_id":4},{"texture":0,"drawable":0,"component_id":5},{"texture":0,"drawable":0,"component_id":6},{"texture":0,"drawable":0,"component_id":7},{"texture":0,"drawable":0,"component_id":8},{"texture":0,"drawable":0,"component_id":9},{"texture":0,"drawable":0,"component_id":10},{"texture":0,"drawable":0,"component_id":11}],"model":"mp_m_freemode_01","props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"eyeColor":-1,"headBlend":{"skinSecond":0,"skinMix":0,"shapeFirst":0,"skinFirst":0,"skinThird":0,"shapeThird":0,"shapeMix":0,"shapeSecond":0,"thirdMix":0},"faceFeatures":{"noseWidth":0,"neckThickness":0,"nosePeakSize":0,"nosePeakLowering":0,"chinBoneLenght":0,"cheeksBoneHigh":0,"cheeksWidth":0,"noseBoneTwist":0,"nosePeakHigh":0,"noseBoneHigh":0,"chinHole":0,"jawBoneWidth":0,"eyeBrownForward":0,"cheeksBoneWidth":0,"jawBoneBackSize":0,"lipsThickness":0,"eyesOpening":0,"chinBoneLowering":0,"chinBoneSize":0,"eyeBrownHigh":0},"headOverlays":{"eyebrows":{"color":0,"opacity":0,"style":0},"complexion":{"color":0,"opacity":0,"style":0},"blush":{"color":0,"opacity":0,"style":0},"lipstick":{"color":0,"opacity":0,"style":0},"sunDamage":{"color":0,"opacity":0,"style":0},"bodyBlemishes":{"color":0,"opacity":0,"style":0},"ageing":{"color":0,"opacity":0,"style":0},"beard":{"color":0,"opacity":0,"style":0},"chestHair":{"color":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"opacity":0,"style":0},"makeUp":{"secondColor":0,"color":0,"opacity":0,"style":0},"blemishes":{"color":0,"opacity":0,"style":0}},"tattoos":[]}', 1),
	(36, '2700', 'mp_m_freemode_01', '{"props":[{"drawable":-1,"prop_id":0,"texture":-1},{"drawable":-1,"prop_id":1,"texture":-1},{"drawable":-1,"prop_id":2,"texture":-1},{"drawable":-1,"prop_id":6,"texture":-1},{"drawable":-1,"prop_id":7,"texture":-1}],"model":"mp_m_freemode_01","hair":{"texture":2,"highlight":0,"color":0,"style":39},"headOverlays":{"chestHair":{"color":0,"opacity":0,"style":0},"eyebrows":{"color":0,"opacity":0,"style":0},"makeUp":{"color":0,"style":0,"opacity":0,"secondColor":0},"beard":{"color":0,"opacity":1,"style":15},"bodyBlemishes":{"color":0,"opacity":0,"style":0},"complexion":{"color":0,"opacity":0,"style":0},"sunDamage":{"color":0,"opacity":0,"style":0},"ageing":{"color":0,"opacity":0,"style":0},"blemishes":{"color":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"opacity":0,"style":0},"lipstick":{"color":0,"opacity":0,"style":0},"blush":{"color":0,"opacity":0,"style":0}},"tattoos":[],"eyeColor":-1,"headBlend":{"skinThird":0,"thirdMix":0,"shapeSecond":0,"shapeThird":0,"shapeMix":0,"skinFirst":14,"skinSecond":0,"skinMix":0,"shapeFirst":44},"faceFeatures":{"cheeksBoneHigh":0,"cheeksBoneWidth":0,"cheeksWidth":0,"neckThickness":0,"noseBoneHigh":0,"jawBoneBackSize":0,"nosePeakLowering":0,"chinBoneSize":0,"nosePeakHigh":0,"nosePeakSize":0,"chinBoneLenght":0,"chinHole":0,"eyesOpening":0,"eyeBrownForward":0,"noseBoneTwist":0,"noseWidth":0,"eyeBrownHigh":0,"lipsThickness":0,"jawBoneWidth":0,"chinBoneLowering":0},"components":[{"texture":0,"drawable":0,"component_id":0},{"texture":0,"drawable":0,"component_id":1},{"texture":2,"drawable":39,"component_id":2},{"texture":0,"drawable":18,"component_id":3},{"texture":0,"drawable":225,"component_id":4},{"texture":0,"drawable":0,"component_id":5},{"texture":0,"drawable":178,"component_id":6},{"texture":0,"drawable":0,"component_id":7},{"texture":0,"drawable":59,"component_id":8},{"texture":4,"drawable":100,"component_id":9},{"texture":0,"drawable":0,"component_id":10},{"texture":0,"drawable":523,"component_id":11}]}', 1),
	(37, '49', 'mp_m_freemode_01', '{"props":[{"texture":-1,"drawable":-1,"prop_id":0},{"texture":-1,"drawable":-1,"prop_id":1},{"texture":-1,"drawable":-1,"prop_id":2},{"texture":-1,"drawable":-1,"prop_id":6},{"texture":-1,"drawable":-1,"prop_id":7}],"eyeColor":-1,"tattoos":[],"components":[{"texture":0,"drawable":0,"component_id":0},{"texture":0,"drawable":0,"component_id":1},{"texture":0,"drawable":0,"component_id":2},{"texture":0,"drawable":0,"component_id":3},{"texture":0,"drawable":0,"component_id":4},{"texture":0,"drawable":0,"component_id":5},{"texture":0,"drawable":0,"component_id":6},{"texture":0,"drawable":0,"component_id":7},{"texture":0,"drawable":0,"component_id":8},{"texture":0,"drawable":0,"component_id":9},{"texture":0,"drawable":0,"component_id":10},{"texture":0,"drawable":0,"component_id":11}],"headOverlays":{"makeUp":{"opacity":0,"style":0,"color":0,"secondColor":0},"ageing":{"opacity":0,"style":0,"color":0},"eyebrows":{"opacity":0,"style":0,"color":0},"sunDamage":{"opacity":0,"style":0,"color":0},"blush":{"opacity":0,"style":0,"color":0},"bodyBlemishes":{"opacity":0,"style":0,"color":0},"blemishes":{"opacity":0,"style":0,"color":0},"complexion":{"opacity":0,"style":0,"color":0},"moleAndFreckles":{"opacity":0,"style":0,"color":0},"lipstick":{"opacity":0,"style":0,"color":0},"beard":{"opacity":0,"style":0,"color":0},"chestHair":{"opacity":0,"style":0,"color":0}},"model":"mp_m_freemode_01","headBlend":{"skinThird":0,"shapeSecond":0,"skinMix":0,"skinFirst":0,"skinSecond":0,"shapeThird":0,"shapeFirst":0,"shapeMix":0,"thirdMix":0},"hair":{"texture":0,"style":0,"color":0,"highlight":0},"faceFeatures":{"chinHole":0,"nosePeakLowering":0,"cheeksWidth":0,"noseBoneTwist":0,"cheeksBoneHigh":0,"noseBoneHigh":0,"chinBoneLenght":0,"nosePeakHigh":0,"eyeBrownHigh":0,"eyesOpening":0,"lipsThickness":0,"jawBoneBackSize":0,"noseWidth":0,"nosePeakSize":0,"cheeksBoneWidth":0,"neckThickness":0,"chinBoneLowering":0,"chinBoneSize":0,"eyeBrownForward":0,"jawBoneWidth":0}}', 1),
	(38, '16', 'mp_m_freemode_01', '{"hair":{"texture":0,"color":0,"style":0,"highlight":0},"eyeColor":-1,"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"faceFeatures":{"eyeBrownForward":0,"noseBoneHigh":0,"cheeksWidth":0,"noseWidth":0,"nosePeakLowering":0,"eyesOpening":0,"cheeksBoneHigh":0,"jawBoneWidth":0,"nosePeakHigh":0,"eyeBrownHigh":0,"neckThickness":0,"jawBoneBackSize":0,"chinBoneLenght":0,"noseBoneTwist":0,"chinBoneSize":0,"chinBoneLowering":0,"nosePeakSize":0,"cheeksBoneWidth":0,"chinHole":0,"lipsThickness":0},"tattoos":[],"headOverlays":{"complexion":{"color":0,"opacity":0,"style":0},"ageing":{"color":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"opacity":0,"style":0},"eyebrows":{"color":0,"opacity":0,"style":0},"blemishes":{"color":0,"opacity":0,"style":0},"lipstick":{"color":0,"opacity":0,"style":0},"makeUp":{"color":0,"opacity":0,"style":0,"secondColor":0},"blush":{"color":0,"opacity":0,"style":0},"bodyBlemishes":{"color":0,"opacity":0,"style":0},"sunDamage":{"color":0,"opacity":0,"style":0},"beard":{"color":0,"opacity":0,"style":0},"chestHair":{"color":0,"opacity":0,"style":0}},"model":"mp_m_freemode_01","props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}],"headBlend":{"shapeFirst":0,"skinMix":0,"skinThird":0,"shapeMix":0,"shapeSecond":0,"thirdMix":0,"shapeThird":0,"skinSecond":0,"skinFirst":0}}', 1),
	(39, '780964', 'mp_m_freemode_01', '{"tattoos":[],"model":"mp_m_freemode_01","components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"headOverlays":{"ageing":{"color":0,"style":0,"opacity":0},"chestHair":{"color":0,"style":0,"opacity":0},"beard":{"color":0,"style":0,"opacity":0},"lipstick":{"color":0,"style":0,"opacity":0},"complexion":{"color":0,"style":0,"opacity":0},"sunDamage":{"color":0,"style":0,"opacity":0},"blemishes":{"color":0,"style":0,"opacity":0},"eyebrows":{"color":0,"style":0,"opacity":0},"makeUp":{"color":0,"opacity":0,"style":0,"secondColor":0},"blush":{"color":0,"style":0,"opacity":0},"bodyBlemishes":{"color":0,"style":0,"opacity":0},"moleAndFreckles":{"color":0,"style":0,"opacity":0}},"headBlend":{"thirdMix":0,"shapeSecond":0,"skinThird":0,"skinSecond":0,"shapeThird":0,"skinMix":0,"shapeMix":0,"skinFirst":0,"shapeFirst":0},"faceFeatures":{"noseBoneTwist":0,"eyesOpening":0,"cheeksBoneWidth":0,"chinBoneLenght":0,"neckThickness":0,"cheeksBoneHigh":0,"nosePeakSize":0,"eyeBrownHigh":0,"chinBoneLowering":0,"chinHole":0,"jawBoneWidth":0,"nosePeakHigh":0,"noseBoneHigh":0,"eyeBrownForward":0,"cheeksWidth":0,"jawBoneBackSize":0,"nosePeakLowering":0,"chinBoneSize":0,"noseWidth":0,"lipsThickness":0},"eyeColor":-1,"hair":{"color":0,"texture":0,"style":0,"highlight":0},"props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}]}', 1),
	(41, '417707', 'mp_m_freemode_01', '{"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"eyeColor":-1,"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"hair":{"highlight":0,"color":0,"texture":0,"style":0},"headOverlays":{"lipstick":{"opacity":0,"color":0,"style":0},"sunDamage":{"opacity":0,"color":0,"style":0},"eyebrows":{"opacity":0,"color":0,"style":0},"bodyBlemishes":{"opacity":0,"color":0,"style":0},"ageing":{"opacity":0,"color":0,"style":0},"blush":{"opacity":0,"color":0,"style":0},"makeUp":{"opacity":0,"secondColor":0,"color":0,"style":0},"blemishes":{"opacity":0,"color":0,"style":0},"beard":{"opacity":0,"color":0,"style":0},"chestHair":{"opacity":0,"color":0,"style":0},"complexion":{"opacity":0,"color":0,"style":0},"moleAndFreckles":{"opacity":0,"color":0,"style":0}},"tattoos":[],"model":"mp_m_freemode_01","headBlend":{"shapeMix":0,"skinSecond":0,"skinThird":0,"shapeFirst":0,"thirdMix":0,"shapeThird":0,"skinFirst":0,"skinMix":0,"shapeSecond":0},"faceFeatures":{"nosePeakLowering":0,"nosePeakSize":0,"eyeBrownHigh":0,"eyeBrownForward":0,"noseBoneTwist":0,"cheeksBoneWidth":0,"cheeksBoneHigh":0,"chinBoneLenght":0,"chinBoneSize":0,"chinHole":0,"noseWidth":0,"jawBoneBackSize":0,"lipsThickness":0,"neckThickness":0,"nosePeakHigh":0,"jawBoneWidth":0,"chinBoneLowering":0,"eyesOpening":0,"cheeksWidth":0,"noseBoneHigh":0}}', 1),
	(42, '2721', 'mp_m_freemode_01', '{"tattoos":[],"hair":{"texture":0,"style":0,"highlight":0,"color":0},"model":"mp_m_freemode_01","headBlend":{"skinSecond":0,"thirdMix":0,"skinThird":0,"skinMix":0,"shapeFirst":0,"shapeThird":0,"shapeMix":0,"skinFirst":0,"shapeSecond":0},"faceFeatures":{"nosePeakSize":0,"nosePeakHigh":0,"chinBoneLowering":0,"lipsThickness":0,"noseWidth":0,"nosePeakLowering":0,"jawBoneWidth":0,"eyeBrownForward":0,"neckThickness":0,"eyeBrownHigh":0,"jawBoneBackSize":0,"eyesOpening":0,"noseBoneHigh":0,"cheeksBoneWidth":0,"cheeksWidth":0,"chinBoneLenght":0,"noseBoneTwist":0,"chinBoneSize":0,"cheeksBoneHigh":0,"chinHole":0},"eyeColor":-1,"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}],"headOverlays":{"blemishes":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"moleAndFreckles":{"style":0,"opacity":0,"color":0},"makeUp":{"opacity":0,"style":0,"secondColor":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0}}}', 1),
	(43, '8917', 'mp_m_freemode_01', '{"eyeColor":-1,"faceFeatures":{"eyeBrownForward":0,"chinHole":0,"noseBoneTwist":0,"lipsThickness":0,"chinBoneLowering":0,"jawBoneBackSize":0,"eyeBrownHigh":0,"jawBoneWidth":0,"chinBoneLenght":0,"neckThickness":0,"noseBoneHigh":0,"eyesOpening":0,"nosePeakSize":0,"cheeksBoneWidth":0,"nosePeakHigh":0,"chinBoneSize":0,"noseWidth":0,"nosePeakLowering":0,"cheeksBoneHigh":0,"cheeksWidth":0},"components":[{"texture":0,"component_id":0,"drawable":0},{"texture":0,"component_id":1,"drawable":0},{"texture":0,"component_id":2,"drawable":0},{"texture":0,"component_id":3,"drawable":0},{"texture":0,"component_id":4,"drawable":0},{"texture":0,"component_id":5,"drawable":0},{"texture":0,"component_id":6,"drawable":0},{"texture":0,"component_id":7,"drawable":0},{"texture":0,"component_id":8,"drawable":0},{"texture":0,"component_id":9,"drawable":0},{"texture":0,"component_id":10,"drawable":0},{"texture":0,"component_id":11,"drawable":0}],"model":"mp_m_freemode_01","tattoos":[],"headBlend":{"thirdMix":0,"shapeThird":0,"skinSecond":0,"shapeSecond":0,"skinThird":0,"skinFirst":0,"shapeFirst":0,"shapeMix":0,"skinMix":0},"hair":{"color":0,"style":0,"highlight":0,"texture":0},"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"headOverlays":{"blemishes":{"color":0,"style":0,"opacity":0},"sunDamage":{"color":0,"style":0,"opacity":0},"eyebrows":{"color":0,"style":0,"opacity":0},"blush":{"color":0,"style":0,"opacity":0},"lipstick":{"color":0,"style":0,"opacity":0},"ageing":{"color":0,"style":0,"opacity":0},"complexion":{"color":0,"style":0,"opacity":0},"makeUp":{"color":0,"secondColor":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"style":0,"opacity":0},"chestHair":{"color":0,"style":0,"opacity":0},"beard":{"color":0,"style":0,"opacity":0},"bodyBlemishes":{"color":0,"style":0,"opacity":0}}}', 1),
	(44, '70', 'mp_m_freemode_01', '{"eyeColor":-1,"faceFeatures":{"eyeBrownForward":0,"noseBoneHigh":0,"lipsThickness":0,"neckThickness":0,"nosePeakSize":0,"jawBoneBackSize":0,"eyeBrownHigh":0,"nosePeakLowering":0,"noseBoneTwist":0,"chinHole":0,"chinBoneLowering":0,"jawBoneWidth":0,"chinBoneLenght":0,"cheeksBoneWidth":0,"nosePeakHigh":0,"chinBoneSize":0,"eyesOpening":0,"noseWidth":0,"cheeksBoneHigh":0,"cheeksWidth":0},"components":[{"texture":0,"component_id":0,"drawable":0},{"texture":0,"component_id":1,"drawable":0},{"texture":0,"component_id":2,"drawable":0},{"texture":0,"component_id":3,"drawable":0},{"texture":0,"component_id":4,"drawable":0},{"texture":0,"component_id":5,"drawable":0},{"texture":0,"component_id":6,"drawable":0},{"texture":0,"component_id":7,"drawable":0},{"texture":0,"component_id":8,"drawable":0},{"texture":0,"component_id":9,"drawable":0},{"texture":0,"component_id":10,"drawable":0},{"texture":0,"component_id":11,"drawable":0}],"model":"mp_m_freemode_01","tattoos":[],"headBlend":{"thirdMix":0,"shapeThird":0,"skinSecond":0,"shapeSecond":0,"skinThird":0,"skinFirst":0,"shapeFirst":0,"shapeMix":0,"skinMix":0},"hair":{"texture":0,"style":0,"highlight":0,"color":0},"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"headOverlays":{"blemishes":{"color":0,"style":0,"opacity":0},"sunDamage":{"color":0,"style":0,"opacity":0},"eyebrows":{"color":0,"style":0,"opacity":0},"blush":{"color":0,"style":0,"opacity":0},"lipstick":{"color":0,"style":0,"opacity":0},"ageing":{"color":0,"style":0,"opacity":0},"chestHair":{"color":0,"style":0,"opacity":0},"makeUp":{"color":0,"secondColor":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"style":0,"opacity":0},"bodyBlemishes":{"color":0,"style":0,"opacity":0},"beard":{"color":0,"style":0,"opacity":0},"complexion":{"color":0,"style":0,"opacity":0}}}', 1),
	(45, '6840', 'mp_m_freemode_01', '{"eyeColor":-1,"faceFeatures":{"eyeBrownForward":0,"noseBoneHigh":0,"lipsThickness":0,"neckThickness":0,"nosePeakSize":0,"jawBoneBackSize":0,"eyeBrownHigh":0,"nosePeakLowering":0,"noseBoneTwist":0,"chinHole":0,"chinBoneLowering":0,"jawBoneWidth":0,"chinBoneLenght":0,"cheeksBoneWidth":0,"nosePeakHigh":0,"chinBoneSize":0,"eyesOpening":0,"noseWidth":0,"cheeksBoneHigh":0,"cheeksWidth":0},"components":[{"texture":0,"component_id":0,"drawable":0},{"texture":0,"component_id":1,"drawable":0},{"texture":0,"component_id":2,"drawable":0},{"texture":0,"component_id":3,"drawable":0},{"texture":0,"component_id":4,"drawable":0},{"texture":0,"component_id":5,"drawable":0},{"texture":0,"component_id":6,"drawable":0},{"texture":0,"component_id":7,"drawable":0},{"texture":0,"component_id":8,"drawable":0},{"texture":0,"component_id":9,"drawable":0},{"texture":0,"component_id":10,"drawable":0},{"texture":0,"component_id":11,"drawable":0}],"model":"mp_m_freemode_01","tattoos":[],"headBlend":{"thirdMix":0,"shapeThird":0,"skinSecond":0,"shapeSecond":0,"skinThird":0,"skinFirst":0,"shapeFirst":0,"shapeMix":0,"skinMix":0},"hair":{"texture":0,"style":0,"highlight":0,"color":0},"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"headOverlays":{"blemishes":{"color":0,"style":0,"opacity":0},"sunDamage":{"color":0,"style":0,"opacity":0},"eyebrows":{"color":0,"style":0,"opacity":0},"blush":{"color":0,"style":0,"opacity":0},"lipstick":{"color":0,"style":0,"opacity":0},"ageing":{"color":0,"style":0,"opacity":0},"chestHair":{"color":0,"style":0,"opacity":0},"makeUp":{"color":0,"secondColor":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"style":0,"opacity":0},"bodyBlemishes":{"color":0,"style":0,"opacity":0},"beard":{"color":0,"style":0,"opacity":0},"complexion":{"color":0,"style":0,"opacity":0}}}', 1),
	(46, '7044', 'mp_m_freemode_01', '{"eyeColor":-1,"faceFeatures":{"eyeBrownForward":0,"noseBoneHigh":0,"lipsThickness":0,"neckThickness":0,"nosePeakSize":0,"jawBoneBackSize":0,"eyeBrownHigh":0,"nosePeakLowering":0,"noseBoneTwist":0,"chinHole":0,"chinBoneLowering":0,"jawBoneWidth":0,"chinBoneLenght":0,"cheeksBoneWidth":0,"nosePeakHigh":0,"chinBoneSize":0,"eyesOpening":0,"noseWidth":0,"cheeksBoneHigh":0,"cheeksWidth":0},"components":[{"texture":0,"component_id":0,"drawable":0},{"texture":0,"component_id":1,"drawable":0},{"texture":0,"component_id":2,"drawable":0},{"texture":0,"component_id":3,"drawable":0},{"texture":0,"component_id":4,"drawable":0},{"texture":0,"component_id":5,"drawable":0},{"texture":0,"component_id":6,"drawable":0},{"texture":0,"component_id":7,"drawable":0},{"texture":0,"component_id":8,"drawable":0},{"texture":0,"component_id":9,"drawable":0},{"texture":0,"component_id":10,"drawable":0},{"texture":0,"component_id":11,"drawable":0}],"model":"mp_m_freemode_01","tattoos":[],"headBlend":{"thirdMix":0,"shapeThird":0,"skinSecond":0,"shapeSecond":0,"skinThird":0,"skinFirst":0,"shapeFirst":0,"shapeMix":0,"skinMix":0},"hair":{"texture":0,"style":0,"highlight":0,"color":0},"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"headOverlays":{"blemishes":{"color":0,"style":0,"opacity":0},"sunDamage":{"color":0,"style":0,"opacity":0},"eyebrows":{"color":0,"style":0,"opacity":0},"blush":{"color":0,"style":0,"opacity":0},"lipstick":{"color":0,"style":0,"opacity":0},"ageing":{"color":0,"style":0,"opacity":0},"chestHair":{"color":0,"style":0,"opacity":0},"makeUp":{"color":0,"secondColor":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"style":0,"opacity":0},"bodyBlemishes":{"color":0,"style":0,"opacity":0},"beard":{"color":0,"style":0,"opacity":0},"complexion":{"color":0,"style":0,"opacity":0}}}', 1),
	(47, '429474', 'mp_m_freemode_01', '{"eyeColor":-1,"faceFeatures":{"eyeBrownForward":0,"noseBoneHigh":0,"lipsThickness":0,"neckThickness":0,"nosePeakSize":0,"jawBoneBackSize":0,"eyeBrownHigh":0,"nosePeakLowering":0,"noseBoneTwist":0,"chinHole":0,"chinBoneLowering":0,"jawBoneWidth":0,"chinBoneLenght":0,"cheeksBoneWidth":0,"nosePeakHigh":0,"chinBoneSize":0,"eyesOpening":0,"noseWidth":0,"cheeksBoneHigh":0,"cheeksWidth":0},"components":[{"texture":0,"component_id":0,"drawable":0},{"texture":0,"component_id":1,"drawable":0},{"texture":0,"component_id":2,"drawable":0},{"texture":0,"component_id":3,"drawable":0},{"texture":0,"component_id":4,"drawable":0},{"texture":0,"component_id":5,"drawable":0},{"texture":0,"component_id":6,"drawable":0},{"texture":0,"component_id":7,"drawable":0},{"texture":0,"component_id":8,"drawable":0},{"texture":0,"component_id":9,"drawable":0},{"texture":0,"component_id":10,"drawable":0},{"texture":0,"component_id":11,"drawable":0}],"model":"mp_m_freemode_01","tattoos":[],"headBlend":{"thirdMix":0,"shapeThird":0,"skinSecond":0,"shapeSecond":0,"skinThird":0,"skinFirst":0,"shapeFirst":0,"shapeMix":0,"skinMix":0},"hair":{"texture":0,"style":0,"highlight":0,"color":0},"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"headOverlays":{"blemishes":{"color":0,"style":0,"opacity":0},"sunDamage":{"color":0,"style":0,"opacity":0},"eyebrows":{"color":0,"style":0,"opacity":0},"blush":{"color":0,"style":0,"opacity":0},"lipstick":{"color":0,"style":0,"opacity":0},"ageing":{"color":0,"style":0,"opacity":0},"chestHair":{"color":0,"style":0,"opacity":0},"makeUp":{"color":0,"secondColor":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"style":0,"opacity":0},"bodyBlemishes":{"color":0,"style":0,"opacity":0},"beard":{"color":0,"style":0,"opacity":0},"complexion":{"color":0,"style":0,"opacity":0}}}', 1),
	(48, '646241', 'mp_m_freemode_01', '{"eyeColor":-1,"faceFeatures":{"eyeBrownForward":0,"noseBoneHigh":0,"lipsThickness":0,"neckThickness":0,"nosePeakSize":0,"jawBoneBackSize":0,"eyeBrownHigh":0,"nosePeakLowering":0,"noseBoneTwist":0,"chinHole":0,"chinBoneLowering":0,"jawBoneWidth":0,"chinBoneLenght":0,"cheeksBoneWidth":0,"nosePeakHigh":0,"chinBoneSize":0,"eyesOpening":0,"noseWidth":0,"cheeksBoneHigh":0,"cheeksWidth":0},"components":[{"texture":0,"component_id":0,"drawable":0},{"texture":0,"component_id":1,"drawable":0},{"texture":0,"component_id":2,"drawable":0},{"texture":0,"component_id":3,"drawable":0},{"texture":0,"component_id":4,"drawable":0},{"texture":0,"component_id":5,"drawable":0},{"texture":0,"component_id":6,"drawable":0},{"texture":0,"component_id":7,"drawable":0},{"texture":0,"component_id":8,"drawable":0},{"texture":0,"component_id":9,"drawable":0},{"texture":0,"component_id":10,"drawable":0},{"texture":0,"component_id":11,"drawable":0}],"model":"mp_m_freemode_01","tattoos":[],"headBlend":{"thirdMix":0,"shapeThird":0,"skinSecond":0,"shapeSecond":0,"skinThird":0,"skinFirst":0,"shapeFirst":0,"shapeMix":0,"skinMix":0},"hair":{"texture":0,"style":0,"highlight":0,"color":0},"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"headOverlays":{"blemishes":{"color":0,"style":0,"opacity":0},"sunDamage":{"color":0,"style":0,"opacity":0},"eyebrows":{"color":0,"style":0,"opacity":0},"blush":{"color":0,"style":0,"opacity":0},"lipstick":{"color":0,"style":0,"opacity":0},"ageing":{"color":0,"style":0,"opacity":0},"chestHair":{"color":0,"style":0,"opacity":0},"makeUp":{"color":0,"secondColor":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"style":0,"opacity":0},"bodyBlemishes":{"color":0,"style":0,"opacity":0},"beard":{"color":0,"style":0,"opacity":0},"complexion":{"color":0,"style":0,"opacity":0}}}', 1),
	(49, '638517', 'mp_m_freemode_01', '{"eyeColor":-1,"faceFeatures":{"eyeBrownForward":0,"noseBoneHigh":0,"lipsThickness":0,"neckThickness":0,"nosePeakSize":0,"jawBoneBackSize":0,"eyeBrownHigh":0,"nosePeakLowering":0,"noseBoneTwist":0,"chinHole":0,"chinBoneLowering":0,"jawBoneWidth":0,"chinBoneLenght":0,"cheeksBoneWidth":0,"nosePeakHigh":0,"chinBoneSize":0,"eyesOpening":0,"noseWidth":0,"cheeksBoneHigh":0,"cheeksWidth":0},"components":[{"texture":0,"component_id":0,"drawable":0},{"texture":0,"component_id":1,"drawable":0},{"texture":0,"component_id":2,"drawable":0},{"texture":0,"component_id":3,"drawable":0},{"texture":0,"component_id":4,"drawable":0},{"texture":0,"component_id":5,"drawable":0},{"texture":0,"component_id":6,"drawable":0},{"texture":0,"component_id":7,"drawable":0},{"texture":0,"component_id":8,"drawable":0},{"texture":0,"component_id":9,"drawable":0},{"texture":0,"component_id":10,"drawable":0},{"texture":0,"component_id":11,"drawable":0}],"model":"mp_m_freemode_01","tattoos":[],"headBlend":{"thirdMix":0,"shapeThird":0,"skinSecond":0,"shapeSecond":0,"skinThird":0,"skinFirst":0,"shapeFirst":0,"shapeMix":0,"skinMix":0},"hair":{"texture":0,"style":0,"highlight":0,"color":0},"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"headOverlays":{"blemishes":{"color":0,"style":0,"opacity":0},"sunDamage":{"color":0,"style":0,"opacity":0},"eyebrows":{"color":0,"style":0,"opacity":0},"blush":{"color":0,"style":0,"opacity":0},"lipstick":{"color":0,"style":0,"opacity":0},"ageing":{"color":0,"style":0,"opacity":0},"chestHair":{"color":0,"style":0,"opacity":0},"makeUp":{"color":0,"secondColor":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"style":0,"opacity":0},"bodyBlemishes":{"color":0,"style":0,"opacity":0},"beard":{"color":0,"style":0,"opacity":0},"complexion":{"color":0,"style":0,"opacity":0}}}', 1),
	(50, '29', 'mp_m_freemode_01', '{"eyeColor":-1,"faceFeatures":{"eyeBrownForward":0,"noseBoneHigh":0,"lipsThickness":0,"neckThickness":0,"nosePeakSize":0,"jawBoneBackSize":0,"eyeBrownHigh":0,"nosePeakLowering":0,"noseBoneTwist":0,"chinHole":0,"chinBoneLowering":0,"jawBoneWidth":0,"chinBoneLenght":0,"cheeksBoneWidth":0,"nosePeakHigh":0,"chinBoneSize":0,"eyesOpening":0,"noseWidth":0,"cheeksBoneHigh":0,"cheeksWidth":0},"components":[{"texture":0,"component_id":0,"drawable":0},{"texture":0,"component_id":1,"drawable":0},{"texture":0,"component_id":2,"drawable":0},{"texture":0,"component_id":3,"drawable":0},{"texture":0,"component_id":4,"drawable":0},{"texture":0,"component_id":5,"drawable":0},{"texture":0,"component_id":6,"drawable":0},{"texture":0,"component_id":7,"drawable":0},{"texture":0,"component_id":8,"drawable":0},{"texture":0,"component_id":9,"drawable":0},{"texture":0,"component_id":10,"drawable":0},{"texture":0,"component_id":11,"drawable":0}],"model":"mp_m_freemode_01","tattoos":[],"headBlend":{"thirdMix":0,"shapeThird":0,"skinSecond":0,"shapeSecond":0,"skinThird":0,"skinFirst":0,"shapeFirst":0,"shapeMix":0,"skinMix":0},"hair":{"texture":0,"style":0,"highlight":0,"color":0},"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"headOverlays":{"blemishes":{"color":0,"style":0,"opacity":0},"sunDamage":{"color":0,"style":0,"opacity":0},"eyebrows":{"color":0,"style":0,"opacity":0},"blush":{"color":0,"style":0,"opacity":0},"lipstick":{"color":0,"style":0,"opacity":0},"ageing":{"color":0,"style":0,"opacity":0},"chestHair":{"color":0,"style":0,"opacity":0},"makeUp":{"color":0,"secondColor":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"style":0,"opacity":0},"bodyBlemishes":{"color":0,"style":0,"opacity":0},"beard":{"color":0,"style":0,"opacity":0},"complexion":{"color":0,"style":0,"opacity":0}}}', 1),
	(51, '379095', 'mp_m_freemode_01', '{"eyeColor":-1,"faceFeatures":{"eyeBrownForward":0,"noseBoneHigh":0,"lipsThickness":0,"neckThickness":0,"nosePeakSize":0,"jawBoneBackSize":0,"eyeBrownHigh":0,"nosePeakLowering":0,"noseBoneTwist":0,"chinHole":0,"chinBoneLowering":0,"jawBoneWidth":0,"chinBoneLenght":0,"cheeksBoneWidth":0,"nosePeakHigh":0,"chinBoneSize":0,"eyesOpening":0,"noseWidth":0,"cheeksBoneHigh":0,"cheeksWidth":0},"components":[{"texture":0,"component_id":0,"drawable":0},{"texture":0,"component_id":1,"drawable":0},{"texture":0,"component_id":2,"drawable":0},{"texture":0,"component_id":3,"drawable":0},{"texture":0,"component_id":4,"drawable":0},{"texture":0,"component_id":5,"drawable":0},{"texture":0,"component_id":6,"drawable":0},{"texture":0,"component_id":7,"drawable":0},{"texture":0,"component_id":8,"drawable":0},{"texture":0,"component_id":9,"drawable":0},{"texture":0,"component_id":10,"drawable":0},{"texture":0,"component_id":11,"drawable":0}],"model":"mp_m_freemode_01","tattoos":[],"headBlend":{"thirdMix":0,"shapeThird":0,"skinSecond":0,"shapeSecond":0,"skinThird":0,"skinFirst":0,"shapeFirst":0,"shapeMix":0,"skinMix":0},"hair":{"texture":0,"style":0,"highlight":0,"color":0},"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"headOverlays":{"blemishes":{"color":0,"style":0,"opacity":0},"sunDamage":{"color":0,"style":0,"opacity":0},"eyebrows":{"color":0,"style":0,"opacity":0},"blush":{"color":0,"style":0,"opacity":0},"lipstick":{"color":0,"style":0,"opacity":0},"ageing":{"color":0,"style":0,"opacity":0},"chestHair":{"color":0,"style":0,"opacity":0},"makeUp":{"color":0,"secondColor":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"style":0,"opacity":0},"bodyBlemishes":{"color":0,"style":0,"opacity":0},"beard":{"color":0,"style":0,"opacity":0},"complexion":{"color":0,"style":0,"opacity":0}}}', 1),
	(52, '92', 'mp_m_freemode_01', '{"eyeColor":-1,"faceFeatures":{"eyeBrownForward":0,"noseBoneHigh":0,"lipsThickness":0,"neckThickness":0,"nosePeakSize":0,"jawBoneBackSize":0,"eyeBrownHigh":0,"nosePeakLowering":0,"noseBoneTwist":0,"chinHole":0,"chinBoneLowering":0,"jawBoneWidth":0,"chinBoneLenght":0,"cheeksBoneWidth":0,"nosePeakHigh":0,"chinBoneSize":0,"eyesOpening":0,"noseWidth":0,"cheeksBoneHigh":0,"cheeksWidth":0},"components":[{"texture":0,"component_id":0,"drawable":0},{"texture":0,"component_id":1,"drawable":0},{"texture":0,"component_id":2,"drawable":0},{"texture":0,"component_id":3,"drawable":0},{"texture":0,"component_id":4,"drawable":0},{"texture":0,"component_id":5,"drawable":0},{"texture":0,"component_id":6,"drawable":0},{"texture":0,"component_id":7,"drawable":0},{"texture":0,"component_id":8,"drawable":0},{"texture":0,"component_id":9,"drawable":0},{"texture":0,"component_id":10,"drawable":0},{"texture":0,"component_id":11,"drawable":0}],"model":"mp_m_freemode_01","tattoos":[],"headBlend":{"thirdMix":0,"shapeThird":0,"skinSecond":0,"shapeSecond":0,"skinThird":0,"skinFirst":0,"shapeFirst":0,"shapeMix":0,"skinMix":0},"hair":{"texture":0,"style":0,"highlight":0,"color":0},"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"headOverlays":{"blemishes":{"color":0,"style":0,"opacity":0},"sunDamage":{"color":0,"style":0,"opacity":0},"eyebrows":{"color":0,"style":0,"opacity":0},"blush":{"color":0,"style":0,"opacity":0},"lipstick":{"color":0,"style":0,"opacity":0},"ageing":{"color":0,"style":0,"opacity":0},"chestHair":{"color":0,"style":0,"opacity":0},"makeUp":{"color":0,"secondColor":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"style":0,"opacity":0},"bodyBlemishes":{"color":0,"style":0,"opacity":0},"beard":{"color":0,"style":0,"opacity":0},"complexion":{"color":0,"style":0,"opacity":0}}}', 1),
	(53, '299180', 'mp_f_freemode_01', '{"eyeColor":-1,"faceFeatures":{"eyeBrownForward":0,"noseBoneHigh":0,"lipsThickness":0,"neckThickness":0,"nosePeakSize":0,"jawBoneBackSize":0,"eyeBrownHigh":0,"nosePeakLowering":0,"noseBoneTwist":0,"chinHole":0,"chinBoneLowering":0,"jawBoneWidth":0,"chinBoneLenght":0,"cheeksBoneWidth":0,"nosePeakHigh":0,"chinBoneSize":0,"eyesOpening":0,"noseWidth":0,"cheeksBoneHigh":0,"cheeksWidth":0},"components":[{"texture":0,"component_id":0,"drawable":0},{"texture":0,"component_id":1,"drawable":0},{"texture":0,"component_id":2,"drawable":0},{"texture":0,"component_id":3,"drawable":0},{"texture":0,"component_id":4,"drawable":0},{"texture":0,"component_id":5,"drawable":0},{"texture":0,"component_id":6,"drawable":0},{"texture":0,"component_id":7,"drawable":0},{"texture":0,"component_id":8,"drawable":0},{"texture":0,"component_id":9,"drawable":0},{"texture":0,"component_id":10,"drawable":0},{"texture":0,"component_id":11,"drawable":0}],"model":"mp_f_freemode_01","tattoos":[],"headBlend":{"thirdMix":0,"shapeThird":0,"skinSecond":0,"shapeSecond":0,"skinThird":0,"skinFirst":0,"shapeFirst":0,"shapeMix":0,"skinMix":0},"hair":{"texture":0,"style":0,"highlight":0,"color":0},"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"headOverlays":{"blemishes":{"color":0,"style":0,"opacity":0},"sunDamage":{"color":0,"style":0,"opacity":0},"eyebrows":{"color":0,"style":0,"opacity":0},"blush":{"color":0,"style":0,"opacity":0},"lipstick":{"color":0,"style":0,"opacity":0},"ageing":{"color":0,"style":0,"opacity":0},"chestHair":{"color":0,"style":0,"opacity":0},"makeUp":{"color":0,"secondColor":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"style":0,"opacity":0},"bodyBlemishes":{"color":0,"style":0,"opacity":0},"beard":{"color":0,"style":0,"opacity":0},"complexion":{"color":0,"style":0,"opacity":0}}}', 1),
	(54, '19', 'mp_m_freemode_01', '{"faceFeatures":{"nosePeakLowering":0,"cheeksWidth":0,"nosePeakHigh":0,"eyeBrownForward":0,"chinBoneSize":0,"chinBoneLenght":0,"eyeBrownHigh":0,"jawBoneWidth":0,"nosePeakSize":0,"noseBoneTwist":0,"cheeksBoneWidth":0,"lipsThickness":0,"eyesOpening":0,"chinHole":0,"chinBoneLowering":0,"jawBoneBackSize":0,"neckThickness":0,"noseWidth":0,"noseBoneHigh":0,"cheeksBoneHigh":0},"props":[{"texture":-1,"drawable":-1,"prop_id":0},{"texture":-1,"drawable":-1,"prop_id":1},{"texture":-1,"drawable":-1,"prop_id":2},{"texture":-1,"drawable":-1,"prop_id":6},{"texture":-1,"drawable":-1,"prop_id":7}],"headOverlays":{"chestHair":{"color":0,"opacity":0,"style":0},"blemishes":{"color":0,"opacity":0,"style":0},"sunDamage":{"color":0,"opacity":0,"style":0},"complexion":{"color":0,"opacity":0,"style":0},"makeUp":{"style":0,"color":0,"opacity":0,"secondColor":0},"beard":{"color":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"opacity":0,"style":0},"lipstick":{"color":0,"opacity":0,"style":0},"blush":{"color":0,"opacity":0,"style":0},"bodyBlemishes":{"color":0,"opacity":0,"style":0},"ageing":{"color":0,"opacity":0,"style":0},"eyebrows":{"color":0,"opacity":0,"style":0}},"eyeColor":-1,"components":[{"texture":0,"drawable":0,"component_id":0},{"texture":0,"drawable":0,"component_id":1},{"texture":0,"drawable":0,"component_id":2},{"texture":0,"drawable":0,"component_id":3},{"texture":0,"drawable":0,"component_id":4},{"texture":0,"drawable":0,"component_id":5},{"texture":0,"drawable":0,"component_id":6},{"texture":0,"drawable":0,"component_id":7},{"texture":0,"drawable":0,"component_id":8},{"texture":0,"drawable":0,"component_id":9},{"texture":0,"drawable":0,"component_id":10},{"texture":0,"drawable":0,"component_id":11}],"headBlend":{"shapeMix":0,"shapeFirst":0,"skinSecond":0,"thirdMix":0,"skinFirst":0,"skinMix":0,"skinThird":0,"shapeSecond":0,"shapeThird":0},"model":"mp_m_freemode_01","tattoos":[],"hair":{"style":0,"texture":0,"highlight":0,"color":0}}', 1),
	(55, '82', 'mp_m_freemode_01', '{"headBlend":{"shapeMix":0,"skinThird":0,"skinFirst":0,"shapeFirst":0,"skinMix":0,"skinSecond":0,"shapeSecond":0,"thirdMix":0,"shapeThird":0},"components":[{"component_id":0,"drawable":0,"texture":0},{"component_id":1,"drawable":0,"texture":0},{"component_id":2,"drawable":0,"texture":0},{"component_id":3,"drawable":0,"texture":0},{"component_id":4,"drawable":0,"texture":0},{"component_id":5,"drawable":0,"texture":0},{"component_id":6,"drawable":0,"texture":0},{"component_id":7,"drawable":0,"texture":0},{"component_id":8,"drawable":0,"texture":0},{"component_id":9,"drawable":0,"texture":0},{"component_id":10,"drawable":0,"texture":0},{"component_id":11,"drawable":0,"texture":0}],"model":"mp_m_freemode_01","headOverlays":{"blemishes":{"color":0,"opacity":0,"style":0},"chestHair":{"color":0,"opacity":0,"style":0},"sunDamage":{"color":0,"opacity":0,"style":0},"blush":{"color":0,"opacity":0,"style":0},"beard":{"color":0,"opacity":0,"style":0},"eyebrows":{"color":0,"opacity":0,"style":0},"bodyBlemishes":{"color":0,"opacity":0,"style":0},"lipstick":{"color":0,"opacity":0,"style":0},"ageing":{"color":0,"opacity":0,"style":0},"makeUp":{"color":0,"secondColor":0,"opacity":0,"style":0},"moleAndFreckles":{"color":0,"opacity":0,"style":0},"complexion":{"color":0,"opacity":0,"style":0}},"tattoos":[],"faceFeatures":{"cheeksWidth":0,"eyeBrownHigh":0,"nosePeakHigh":0,"chinBoneLenght":0,"nosePeakSize":0,"eyesOpening":0,"chinBoneSize":0,"cheeksBoneHigh":0,"lipsThickness":0,"noseBoneTwist":0,"eyeBrownForward":0,"neckThickness":0,"chinHole":0,"jawBoneBackSize":0,"chinBoneLowering":0,"noseWidth":0,"cheeksBoneWidth":0,"noseBoneHigh":0,"jawBoneWidth":0,"nosePeakLowering":0},"hair":{"highlight":0,"color":0,"texture":0,"style":0},"props":[{"drawable":-1,"prop_id":0,"texture":-1},{"drawable":-1,"prop_id":1,"texture":-1},{"drawable":-1,"prop_id":2,"texture":-1},{"drawable":-1,"prop_id":6,"texture":-1},{"drawable":-1,"prop_id":7,"texture":-1}],"eyeColor":-1}', 1),
	(70, '141195', 'mp_m_freemode_01', '{"eyeColor":-1,"tattoos":[],"props":[{"drawable":3,"prop_id":0,"texture":0},{"drawable":2,"prop_id":1,"texture":0},{"drawable":-1,"prop_id":2,"texture":-1},{"drawable":-1,"prop_id":6,"texture":-1},{"drawable":-1,"prop_id":7,"texture":-1}],"hair":{"style":16,"color":0,"highlight":0,"texture":0},"headBlend":{"skinMix":0,"skinFirst":3,"skinThird":0,"shapeMix":0,"shapeSecond":0,"shapeFirst":25,"shapeThird":0,"thirdMix":0,"skinSecond":0},"model":"mp_m_freemode_01","headOverlays":{"lipstick":{"style":0,"opacity":0,"color":0},"makeUp":{"style":0,"opacity":0,"secondColor":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"moleAndFreckles":{"style":0,"opacity":0,"color":0}},"components":[{"drawable":0,"component_id":0,"texture":0},{"drawable":0,"component_id":1,"texture":0},{"drawable":16,"component_id":2,"texture":0},{"drawable":55,"component_id":3,"texture":0},{"drawable":225,"component_id":4,"texture":0},{"drawable":0,"component_id":5,"texture":0},{"drawable":10,"component_id":6,"texture":0},{"drawable":0,"component_id":7,"texture":0},{"drawable":16,"component_id":8,"texture":0},{"drawable":0,"component_id":9,"texture":0},{"drawable":0,"component_id":10,"texture":0},{"drawable":12,"component_id":11,"texture":0}],"faceFeatures":{"chinBoneLowering":0,"chinBoneSize":0,"lipsThickness":0,"noseWidth":0,"chinHole":0,"nosePeakLowering":0,"cheeksBoneWidth":0,"eyeBrownForward":0,"noseBoneTwist":0,"nosePeakSize":0,"noseBoneHigh":0,"neckThickness":0,"jawBoneBackSize":0,"jawBoneWidth":0,"cheeksBoneHigh":0,"nosePeakHigh":0,"cheeksWidth":0,"chinBoneLenght":0,"eyeBrownHigh":0,"eyesOpening":0}}', 1),
	(74, '355660', 'mp_m_freemode_01', '{"components":[{"drawable":0,"texture":0,"component_id":0},{"drawable":0,"texture":0,"component_id":1},{"drawable":8,"texture":0,"component_id":2},{"drawable":0,"texture":0,"component_id":3},{"drawable":225,"texture":0,"component_id":4},{"drawable":0,"texture":0,"component_id":5},{"drawable":105,"texture":0,"component_id":6},{"drawable":0,"texture":0,"component_id":7},{"drawable":59,"texture":0,"component_id":8},{"drawable":0,"texture":0,"component_id":9},{"drawable":0,"texture":0,"component_id":10},{"drawable":538,"texture":2,"component_id":11}],"model":"mp_m_freemode_01","tattoos":[],"hair":{"highlight":0,"style":10,"texture":0,"color":0},"eyeColor":-1,"faceFeatures":{"nosePeakSize":0,"jawBoneWidth":0,"chinBoneSize":0,"nosePeakLowering":0,"cheeksWidth":0,"nosePeakHigh":0,"cheeksBoneWidth":0,"noseBoneHigh":0,"jawBoneBackSize":0,"chinBoneLowering":0,"chinHole":0,"neckThickness":0,"noseWidth":0,"lipsThickness":0,"cheeksBoneHigh":0,"eyesOpening":0,"eyeBrownForward":0,"noseBoneTwist":0,"chinBoneLenght":0,"eyeBrownHigh":0},"props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}],"headBlend":{"shapeMix":0,"skinSecond":0,"skinMix":0,"skinThird":0,"thirdMix":0,"shapeFirst":31,"shapeSecond":0,"shapeThird":0,"skinFirst":8},"headOverlays":{"blemishes":{"opacity":0,"style":0,"color":0},"eyebrows":{"opacity":0,"style":0,"color":0},"beard":{"opacity":1,"style":7,"color":0},"complexion":{"opacity":0,"style":0,"color":0},"blush":{"opacity":0,"style":0,"color":0},"ageing":{"opacity":0,"style":0,"color":0},"sunDamage":{"opacity":0,"style":0,"color":0},"moleAndFreckles":{"opacity":0,"style":0,"color":0},"makeUp":{"secondColor":0,"style":0,"opacity":0,"color":0},"chestHair":{"opacity":0,"style":0,"color":0},"bodyBlemishes":{"opacity":0,"style":0,"color":0},"lipstick":{"opacity":0,"style":0,"color":0}}}', 1),
	(75, '0887', 'mp_m_freemode_01', '{"hair":{"highlight":0,"style":0,"texture":0,"color":0},"components":[{"component_id":0,"drawable":0,"texture":0},{"component_id":1,"drawable":0,"texture":0},{"component_id":2,"drawable":0,"texture":0},{"component_id":3,"drawable":0,"texture":0},{"component_id":4,"drawable":0,"texture":0},{"component_id":5,"drawable":0,"texture":0},{"component_id":6,"drawable":0,"texture":0},{"component_id":7,"drawable":0,"texture":0},{"component_id":8,"drawable":0,"texture":0},{"component_id":9,"drawable":0,"texture":0},{"component_id":10,"drawable":0,"texture":0},{"component_id":11,"drawable":0,"texture":0}],"props":[{"prop_id":0,"drawable":-1,"texture":-1},{"prop_id":1,"drawable":-1,"texture":-1},{"prop_id":2,"drawable":-1,"texture":-1},{"prop_id":6,"drawable":-1,"texture":-1},{"prop_id":7,"drawable":-1,"texture":-1}],"tattoos":[],"eyeColor":-1,"headBlend":{"shapeMix":0,"skinMix":0,"shapeSecond":0,"skinSecond":0,"skinFirst":0,"skinThird":0,"shapeFirst":0,"shapeThird":0,"thirdMix":0},"model":"mp_m_freemode_01","faceFeatures":{"chinHole":0,"cheeksWidth":0,"cheeksBoneHigh":0,"nosePeakSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"neckThickness":0,"lipsThickness":0,"jawBoneWidth":0,"nosePeakHigh":0,"chinBoneLowering":0,"nosePeakLowering":0,"eyesOpening":0,"jawBoneBackSize":0,"chinBoneLenght":0,"noseWidth":0,"noseBoneTwist":0,"eyeBrownHigh":0,"cheeksBoneWidth":0,"chinBoneSize":0},"headOverlays":{"bodyBlemishes":{"style":0,"opacity":0,"color":0},"moleAndFreckles":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"makeUp":{"secondColor":0,"style":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0}}}', 1),
	(76, '24', 'mp_m_freemode_01', '{"hair":{"highlight":0,"style":0,"texture":0,"color":0},"components":[{"component_id":0,"drawable":0,"texture":0},{"component_id":1,"drawable":0,"texture":0},{"component_id":2,"drawable":0,"texture":0},{"component_id":3,"drawable":0,"texture":0},{"component_id":4,"drawable":0,"texture":0},{"component_id":5,"drawable":0,"texture":0},{"component_id":6,"drawable":0,"texture":0},{"component_id":7,"drawable":0,"texture":0},{"component_id":8,"drawable":0,"texture":0},{"component_id":9,"drawable":0,"texture":0},{"component_id":10,"drawable":0,"texture":0},{"component_id":11,"drawable":0,"texture":0}],"props":[{"prop_id":0,"drawable":-1,"texture":-1},{"prop_id":1,"drawable":-1,"texture":-1},{"prop_id":2,"drawable":-1,"texture":-1},{"prop_id":6,"drawable":-1,"texture":-1},{"prop_id":7,"drawable":-1,"texture":-1}],"tattoos":[],"eyeColor":-1,"headBlend":{"shapeMix":0,"skinMix":0,"shapeSecond":0,"skinSecond":0,"skinFirst":0,"skinThird":0,"shapeFirst":0,"shapeThird":0,"thirdMix":0},"model":"mp_m_freemode_01","faceFeatures":{"chinHole":0,"cheeksWidth":0,"cheeksBoneHigh":0,"nosePeakSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"neckThickness":0,"lipsThickness":0,"jawBoneWidth":0,"nosePeakHigh":0,"chinBoneLowering":0,"nosePeakLowering":0,"eyesOpening":0,"jawBoneBackSize":0,"chinBoneLenght":0,"noseWidth":0,"noseBoneTwist":0,"eyeBrownHigh":0,"cheeksBoneWidth":0,"chinBoneSize":0},"headOverlays":{"bodyBlemishes":{"style":0,"opacity":0,"color":0},"moleAndFreckles":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"makeUp":{"secondColor":0,"style":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0}}}', 1),
	(77, '863075', 'mp_m_freemode_01', '{"hair":{"highlight":0,"style":0,"texture":0,"color":0},"components":[{"component_id":0,"drawable":0,"texture":0},{"component_id":1,"drawable":0,"texture":0},{"component_id":2,"drawable":0,"texture":0},{"component_id":3,"drawable":0,"texture":0},{"component_id":4,"drawable":0,"texture":0},{"component_id":5,"drawable":0,"texture":0},{"component_id":6,"drawable":0,"texture":0},{"component_id":7,"drawable":0,"texture":0},{"component_id":8,"drawable":0,"texture":0},{"component_id":9,"drawable":0,"texture":0},{"component_id":10,"drawable":0,"texture":0},{"component_id":11,"drawable":0,"texture":0}],"props":[{"prop_id":0,"drawable":-1,"texture":-1},{"prop_id":1,"drawable":-1,"texture":-1},{"prop_id":2,"drawable":-1,"texture":-1},{"prop_id":6,"drawable":-1,"texture":-1},{"prop_id":7,"drawable":-1,"texture":-1}],"tattoos":[],"eyeColor":-1,"headBlend":{"shapeMix":0,"skinMix":0,"shapeSecond":0,"skinSecond":0,"skinFirst":0,"skinThird":0,"shapeFirst":0,"shapeThird":0,"thirdMix":0},"model":"mp_m_freemode_01","faceFeatures":{"chinHole":0,"cheeksWidth":0,"cheeksBoneHigh":0,"nosePeakSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"neckThickness":0,"lipsThickness":0,"jawBoneWidth":0,"nosePeakHigh":0,"chinBoneLowering":0,"nosePeakLowering":0,"eyesOpening":0,"jawBoneBackSize":0,"chinBoneLenght":0,"noseWidth":0,"noseBoneTwist":0,"eyeBrownHigh":0,"cheeksBoneWidth":0,"chinBoneSize":0},"headOverlays":{"bodyBlemishes":{"style":0,"opacity":0,"color":0},"moleAndFreckles":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"makeUp":{"secondColor":0,"style":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0}}}', 1),
	(78, '884908', 'mp_m_freemode_01', '{"hair":{"highlight":0,"style":0,"texture":0,"color":0},"components":[{"component_id":0,"drawable":0,"texture":0},{"component_id":1,"drawable":0,"texture":0},{"component_id":2,"drawable":0,"texture":0},{"component_id":3,"drawable":0,"texture":0},{"component_id":4,"drawable":0,"texture":0},{"component_id":5,"drawable":0,"texture":0},{"component_id":6,"drawable":0,"texture":0},{"component_id":7,"drawable":0,"texture":0},{"component_id":8,"drawable":0,"texture":0},{"component_id":9,"drawable":0,"texture":0},{"component_id":10,"drawable":0,"texture":0},{"component_id":11,"drawable":0,"texture":0}],"props":[{"prop_id":0,"drawable":-1,"texture":-1},{"prop_id":1,"drawable":-1,"texture":-1},{"prop_id":2,"drawable":-1,"texture":-1},{"prop_id":6,"drawable":-1,"texture":-1},{"prop_id":7,"drawable":-1,"texture":-1}],"tattoos":[],"eyeColor":-1,"headBlend":{"shapeMix":0,"skinMix":0,"shapeSecond":0,"skinSecond":0,"skinFirst":0,"skinThird":0,"shapeFirst":0,"shapeThird":0,"thirdMix":0},"model":"mp_m_freemode_01","faceFeatures":{"chinHole":0,"cheeksWidth":0,"cheeksBoneHigh":0,"nosePeakSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"neckThickness":0,"lipsThickness":0,"jawBoneWidth":0,"nosePeakHigh":0,"chinBoneLowering":0,"nosePeakLowering":0,"eyesOpening":0,"jawBoneBackSize":0,"chinBoneLenght":0,"noseWidth":0,"noseBoneTwist":0,"eyeBrownHigh":0,"cheeksBoneWidth":0,"chinBoneSize":0},"headOverlays":{"bodyBlemishes":{"style":0,"opacity":0,"color":0},"moleAndFreckles":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"makeUp":{"secondColor":0,"style":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0}}}', 1),
	(79, '69', 'mp_m_freemode_01', '{"hair":{"highlight":0,"style":0,"texture":0,"color":0},"components":[{"component_id":0,"drawable":0,"texture":0},{"component_id":1,"drawable":0,"texture":0},{"component_id":2,"drawable":0,"texture":0},{"component_id":3,"drawable":0,"texture":0},{"component_id":4,"drawable":0,"texture":0},{"component_id":5,"drawable":0,"texture":0},{"component_id":6,"drawable":0,"texture":0},{"component_id":7,"drawable":0,"texture":0},{"component_id":8,"drawable":0,"texture":0},{"component_id":9,"drawable":0,"texture":0},{"component_id":10,"drawable":0,"texture":0},{"component_id":11,"drawable":0,"texture":0}],"props":[{"prop_id":0,"drawable":-1,"texture":-1},{"prop_id":1,"drawable":-1,"texture":-1},{"prop_id":2,"drawable":-1,"texture":-1},{"prop_id":6,"drawable":-1,"texture":-1},{"prop_id":7,"drawable":-1,"texture":-1}],"tattoos":[],"eyeColor":-1,"headBlend":{"shapeMix":0,"skinMix":0,"shapeSecond":0,"skinSecond":0,"skinFirst":0,"skinThird":0,"shapeFirst":0,"shapeThird":0,"thirdMix":0},"model":"mp_m_freemode_01","faceFeatures":{"chinHole":0,"cheeksWidth":0,"cheeksBoneHigh":0,"nosePeakSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"neckThickness":0,"lipsThickness":0,"jawBoneWidth":0,"nosePeakHigh":0,"chinBoneLowering":0,"nosePeakLowering":0,"eyesOpening":0,"jawBoneBackSize":0,"chinBoneLenght":0,"noseWidth":0,"noseBoneTwist":0,"eyeBrownHigh":0,"cheeksBoneWidth":0,"chinBoneSize":0},"headOverlays":{"bodyBlemishes":{"style":0,"opacity":0,"color":0},"moleAndFreckles":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"makeUp":{"secondColor":0,"style":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0}}}', 1),
	(80, '21', 'mp_m_freemode_01', '{"hair":{"highlight":0,"style":0,"texture":0,"color":0},"components":[{"component_id":0,"drawable":0,"texture":0},{"component_id":1,"drawable":0,"texture":0},{"component_id":2,"drawable":0,"texture":0},{"component_id":3,"drawable":0,"texture":0},{"component_id":4,"drawable":0,"texture":0},{"component_id":5,"drawable":0,"texture":0},{"component_id":6,"drawable":0,"texture":0},{"component_id":7,"drawable":0,"texture":0},{"component_id":8,"drawable":0,"texture":0},{"component_id":9,"drawable":0,"texture":0},{"component_id":10,"drawable":0,"texture":0},{"component_id":11,"drawable":0,"texture":0}],"props":[{"prop_id":0,"drawable":-1,"texture":-1},{"prop_id":1,"drawable":-1,"texture":-1},{"prop_id":2,"drawable":-1,"texture":-1},{"prop_id":6,"drawable":-1,"texture":-1},{"prop_id":7,"drawable":-1,"texture":-1}],"tattoos":[],"eyeColor":-1,"headBlend":{"shapeMix":0,"skinMix":0,"shapeSecond":0,"skinSecond":0,"skinFirst":0,"skinThird":0,"shapeFirst":0,"shapeThird":0,"thirdMix":0},"model":"mp_m_freemode_01","faceFeatures":{"chinHole":0,"cheeksWidth":0,"cheeksBoneHigh":0,"nosePeakSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"neckThickness":0,"lipsThickness":0,"jawBoneWidth":0,"nosePeakHigh":0,"chinBoneLowering":0,"nosePeakLowering":0,"eyesOpening":0,"jawBoneBackSize":0,"chinBoneLenght":0,"noseWidth":0,"noseBoneTwist":0,"eyeBrownHigh":0,"cheeksBoneWidth":0,"chinBoneSize":0},"headOverlays":{"bodyBlemishes":{"style":0,"opacity":0,"color":0},"moleAndFreckles":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"makeUp":{"secondColor":0,"style":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0}}}', 1),
	(81, '55', 'mp_m_freemode_01', '{"model":"mp_m_freemode_01","faceFeatures":{"nosePeakHigh":0,"nosePeakLowering":0,"nosePeakSize":0,"neckThickness":0,"noseBoneTwist":0,"chinBoneSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"noseWidth":0,"chinBoneLenght":0,"chinBoneLowering":0,"jawBoneBackSize":0,"cheeksBoneHigh":0,"eyesOpening":0,"eyeBrownHigh":0,"jawBoneWidth":0,"cheeksBoneWidth":0,"chinHole":0,"cheeksWidth":0,"lipsThickness":0},"headOverlays":{"moleAndFreckles":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"makeUp":{"style":0,"secondColor":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0}},"headBlend":{"skinSecond":0,"skinThird":0,"thirdMix":0,"skinFirst":0,"skinMix":0,"shapeMix":0,"shapeFirst":0,"shapeSecond":0,"shapeThird":0},"hair":{"style":0,"highlight":0,"texture":0,"color":0},"tattoos":[],"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}],"eyeColor":-1}', 1),
	(82, '09', 'mp_m_freemode_01', '{"model":"mp_m_freemode_01","faceFeatures":{"nosePeakHigh":0,"nosePeakLowering":0,"nosePeakSize":0,"neckThickness":0,"noseBoneTwist":0,"chinBoneSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"noseWidth":0,"chinBoneLenght":0,"chinBoneLowering":0,"jawBoneBackSize":0,"cheeksBoneHigh":0,"eyesOpening":0,"eyeBrownHigh":0,"jawBoneWidth":0,"cheeksBoneWidth":0,"chinHole":0,"cheeksWidth":0,"lipsThickness":0},"headOverlays":{"moleAndFreckles":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"makeUp":{"style":0,"secondColor":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0}},"headBlend":{"skinSecond":0,"skinThird":0,"thirdMix":0,"skinFirst":0,"skinMix":0,"shapeMix":0,"shapeFirst":0,"shapeSecond":0,"shapeThird":0},"hair":{"style":0,"highlight":0,"texture":0,"color":0},"tattoos":[],"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}],"eyeColor":-1}', 1),
	(83, '65', 'mp_m_freemode_01', '{"model":"mp_m_freemode_01","faceFeatures":{"nosePeakHigh":0,"nosePeakLowering":0,"nosePeakSize":0,"neckThickness":0,"noseBoneTwist":0,"chinBoneSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"noseWidth":0,"chinBoneLenght":0,"chinBoneLowering":0,"jawBoneBackSize":0,"cheeksBoneHigh":0,"eyesOpening":0,"eyeBrownHigh":0,"jawBoneWidth":0,"cheeksBoneWidth":0,"chinHole":0,"cheeksWidth":0,"lipsThickness":0},"headOverlays":{"moleAndFreckles":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"makeUp":{"style":0,"secondColor":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0}},"headBlend":{"skinSecond":0,"skinThird":0,"thirdMix":0,"skinFirst":0,"skinMix":0,"shapeMix":0,"shapeFirst":0,"shapeSecond":0,"shapeThird":0},"hair":{"style":0,"highlight":0,"texture":0,"color":0},"tattoos":[],"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}],"eyeColor":-1}', 1),
	(84, '345963', 'mp_m_freemode_01', '{"model":"mp_m_freemode_01","faceFeatures":{"nosePeakHigh":0,"nosePeakLowering":0,"nosePeakSize":0,"neckThickness":0,"noseBoneTwist":0,"chinBoneSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"noseWidth":0,"chinBoneLenght":0,"chinBoneLowering":0,"jawBoneBackSize":0,"cheeksBoneHigh":0,"eyesOpening":0,"eyeBrownHigh":0,"jawBoneWidth":0,"cheeksBoneWidth":0,"chinHole":0,"cheeksWidth":0,"lipsThickness":0},"headOverlays":{"moleAndFreckles":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"makeUp":{"style":0,"secondColor":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0}},"headBlend":{"skinSecond":0,"skinThird":0,"thirdMix":0,"skinFirst":0,"skinMix":0,"shapeMix":0,"shapeFirst":0,"shapeSecond":0,"shapeThird":0},"hair":{"style":0,"highlight":0,"texture":0,"color":0},"tattoos":[],"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}],"eyeColor":-1}', 1),
	(85, '86', 'mp_m_freemode_01', '{"model":"mp_m_freemode_01","faceFeatures":{"nosePeakHigh":0,"nosePeakLowering":0,"nosePeakSize":0,"neckThickness":0,"noseBoneTwist":0,"chinBoneSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"noseWidth":0,"chinBoneLenght":0,"chinBoneLowering":0,"jawBoneBackSize":0,"cheeksBoneHigh":0,"eyesOpening":0,"eyeBrownHigh":0,"jawBoneWidth":0,"cheeksBoneWidth":0,"chinHole":0,"cheeksWidth":0,"lipsThickness":0},"headOverlays":{"moleAndFreckles":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"makeUp":{"style":0,"secondColor":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0}},"headBlend":{"skinSecond":0,"skinThird":0,"thirdMix":0,"skinFirst":0,"skinMix":0,"shapeMix":0,"shapeFirst":0,"shapeSecond":0,"shapeThird":0},"hair":{"style":0,"highlight":0,"texture":0,"color":0},"tattoos":[],"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}],"eyeColor":-1}', 1),
	(86, '27', 'mp_m_freemode_01', '{"model":"mp_m_freemode_01","faceFeatures":{"nosePeakHigh":0,"nosePeakLowering":0,"nosePeakSize":0,"neckThickness":0,"noseBoneTwist":0,"chinBoneSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"noseWidth":0,"chinBoneLenght":0,"chinBoneLowering":0,"jawBoneBackSize":0,"cheeksBoneHigh":0,"eyesOpening":0,"eyeBrownHigh":0,"jawBoneWidth":0,"cheeksBoneWidth":0,"chinHole":0,"cheeksWidth":0,"lipsThickness":0},"headOverlays":{"moleAndFreckles":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"makeUp":{"style":0,"secondColor":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0}},"headBlend":{"skinSecond":0,"skinThird":0,"thirdMix":0,"skinFirst":0,"skinMix":0,"shapeMix":0,"shapeFirst":0,"shapeSecond":0,"shapeThird":0},"hair":{"style":0,"highlight":0,"texture":0,"color":0},"tattoos":[],"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}],"eyeColor":-1}', 1),
	(87, '193367', 'mp_m_freemode_01', '{"model":"mp_m_freemode_01","faceFeatures":{"nosePeakHigh":0,"nosePeakLowering":0,"nosePeakSize":0,"neckThickness":0,"noseBoneTwist":0,"chinBoneSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"noseWidth":0,"chinBoneLenght":0,"chinBoneLowering":0,"jawBoneBackSize":0,"cheeksBoneHigh":0,"eyesOpening":0,"eyeBrownHigh":0,"jawBoneWidth":0,"cheeksBoneWidth":0,"chinHole":0,"cheeksWidth":0,"lipsThickness":0},"headOverlays":{"moleAndFreckles":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"makeUp":{"style":0,"secondColor":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0}},"headBlend":{"skinSecond":0,"skinThird":0,"thirdMix":0,"skinFirst":0,"skinMix":0,"shapeMix":0,"shapeFirst":0,"shapeSecond":0,"shapeThird":0},"hair":{"style":0,"highlight":0,"texture":0,"color":0},"tattoos":[],"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}],"eyeColor":-1}', 1),
	(88, '0595', 'mp_m_freemode_01', '{"model":"mp_m_freemode_01","faceFeatures":{"nosePeakHigh":0,"nosePeakLowering":0,"nosePeakSize":0,"neckThickness":0,"noseBoneTwist":0,"chinBoneSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"noseWidth":0,"chinBoneLenght":0,"chinBoneLowering":0,"jawBoneBackSize":0,"cheeksBoneHigh":0,"eyesOpening":0,"eyeBrownHigh":0,"jawBoneWidth":0,"cheeksBoneWidth":0,"chinHole":0,"cheeksWidth":0,"lipsThickness":0},"headOverlays":{"moleAndFreckles":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"makeUp":{"style":0,"secondColor":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0}},"headBlend":{"skinSecond":0,"skinThird":0,"thirdMix":0,"skinFirst":0,"skinMix":0,"shapeMix":0,"shapeFirst":0,"shapeSecond":0,"shapeThird":0},"hair":{"style":0,"highlight":0,"texture":0,"color":0},"tattoos":[],"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}],"eyeColor":-1}', 1),
	(89, '41', 'mp_m_freemode_01', '{"model":"mp_m_freemode_01","faceFeatures":{"nosePeakHigh":0,"nosePeakLowering":0,"nosePeakSize":0,"neckThickness":0,"noseBoneTwist":0,"chinBoneSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"noseWidth":0,"chinBoneLenght":0,"chinBoneLowering":0,"jawBoneBackSize":0,"cheeksBoneHigh":0,"eyesOpening":0,"eyeBrownHigh":0,"jawBoneWidth":0,"cheeksBoneWidth":0,"chinHole":0,"cheeksWidth":0,"lipsThickness":0},"headOverlays":{"moleAndFreckles":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"makeUp":{"style":0,"secondColor":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0}},"headBlend":{"skinSecond":0,"skinThird":0,"thirdMix":0,"skinFirst":0,"skinMix":0,"shapeMix":0,"shapeFirst":0,"shapeSecond":0,"shapeThird":0},"hair":{"style":0,"highlight":0,"texture":0,"color":0},"tattoos":[],"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}],"eyeColor":-1}', 1),
	(90, '6270', 'mp_m_freemode_01', '{"model":"mp_m_freemode_01","faceFeatures":{"nosePeakHigh":0,"nosePeakLowering":0,"nosePeakSize":0,"neckThickness":0,"noseBoneTwist":0,"chinBoneSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"noseWidth":0,"chinBoneLenght":0,"chinBoneLowering":0,"jawBoneBackSize":0,"cheeksBoneHigh":0,"eyesOpening":0,"eyeBrownHigh":0,"jawBoneWidth":0,"cheeksBoneWidth":0,"chinHole":0,"cheeksWidth":0,"lipsThickness":0},"headOverlays":{"moleAndFreckles":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"makeUp":{"style":0,"secondColor":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0}},"headBlend":{"skinSecond":0,"skinThird":0,"thirdMix":0,"skinFirst":0,"skinMix":0,"shapeMix":0,"shapeFirst":0,"shapeSecond":0,"shapeThird":0},"hair":{"style":0,"highlight":0,"texture":0,"color":0},"tattoos":[],"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}],"eyeColor":-1}', 1),
	(91, '412211', 'mp_m_freemode_01', '{"model":"mp_m_freemode_01","faceFeatures":{"nosePeakHigh":0,"nosePeakLowering":0,"nosePeakSize":0,"neckThickness":0,"noseBoneTwist":0,"chinBoneSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"noseWidth":0,"chinBoneLenght":0,"chinBoneLowering":0,"jawBoneBackSize":0,"cheeksBoneHigh":0,"eyesOpening":0,"eyeBrownHigh":0,"jawBoneWidth":0,"cheeksBoneWidth":0,"chinHole":0,"cheeksWidth":0,"lipsThickness":0},"headOverlays":{"moleAndFreckles":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"makeUp":{"style":0,"secondColor":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0}},"headBlend":{"skinSecond":0,"skinThird":0,"thirdMix":0,"skinFirst":0,"skinMix":0,"shapeMix":0,"shapeFirst":0,"shapeSecond":0,"shapeThird":0},"hair":{"style":0,"highlight":0,"texture":0,"color":0},"tattoos":[],"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}],"eyeColor":-1}', 1),
	(92, '58', 'mp_m_freemode_01', '{"model":"mp_m_freemode_01","faceFeatures":{"nosePeakHigh":0,"nosePeakLowering":0,"nosePeakSize":0,"neckThickness":0,"noseBoneTwist":0,"chinBoneSize":0,"noseBoneHigh":0,"eyeBrownForward":0,"noseWidth":0,"chinBoneLenght":0,"chinBoneLowering":0,"jawBoneBackSize":0,"cheeksBoneHigh":0,"eyesOpening":0,"eyeBrownHigh":0,"jawBoneWidth":0,"cheeksBoneWidth":0,"chinHole":0,"cheeksWidth":0,"lipsThickness":0},"headOverlays":{"moleAndFreckles":{"style":0,"opacity":0,"color":0},"beard":{"style":0,"opacity":0,"color":0},"makeUp":{"style":0,"secondColor":0,"opacity":0,"color":0},"blush":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"sunDamage":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0}},"headBlend":{"skinSecond":0,"skinThird":0,"thirdMix":0,"skinFirst":0,"skinMix":0,"shapeMix":0,"shapeFirst":0,"shapeSecond":0,"shapeThird":0},"hair":{"style":0,"highlight":0,"texture":0,"color":0},"tattoos":[],"components":[{"component_id":0,"texture":0,"drawable":0},{"component_id":1,"texture":0,"drawable":0},{"component_id":2,"texture":0,"drawable":0},{"component_id":3,"texture":0,"drawable":0},{"component_id":4,"texture":0,"drawable":0},{"component_id":5,"texture":0,"drawable":0},{"component_id":6,"texture":0,"drawable":0},{"component_id":7,"texture":0,"drawable":0},{"component_id":8,"texture":0,"drawable":0},{"component_id":9,"texture":0,"drawable":0},{"component_id":10,"texture":0,"drawable":0},{"component_id":11,"texture":0,"drawable":0}],"props":[{"prop_id":0,"texture":-1,"drawable":-1},{"prop_id":1,"texture":-1,"drawable":-1},{"prop_id":2,"texture":-1,"drawable":-1},{"prop_id":6,"texture":-1,"drawable":-1},{"prop_id":7,"texture":-1,"drawable":-1}],"eyeColor":-1}', 1),
	(93, '486445', 'mp_m_freemode_01', '{"headBlend":{"skinMix":0,"shapeMix":0,"thirdMix":0,"skinThird":0,"skinSecond":0,"shapeSecond":0,"skinFirst":0,"shapeFirst":0,"shapeThird":0},"headOverlays":{"blemishes":{"color":0,"style":0,"opacity":0},"moleAndFreckles":{"color":0,"style":0,"opacity":0},"lipstick":{"color":0,"style":0,"opacity":0},"makeUp":{"secondColor":0,"color":0,"style":0,"opacity":0},"complexion":{"color":0,"style":0,"opacity":0},"ageing":{"color":0,"style":0,"opacity":0},"blush":{"color":0,"style":0,"opacity":0},"bodyBlemishes":{"color":0,"style":0,"opacity":0},"beard":{"color":0,"style":0,"opacity":0},"sunDamage":{"color":0,"style":0,"opacity":0},"chestHair":{"color":0,"style":0,"opacity":0},"eyebrows":{"color":0,"style":0,"opacity":0}},"model":"mp_m_freemode_01","hair":{"highlight":0,"color":0,"style":0,"texture":0},"eyeColor":-1,"tattoos":[],"components":[{"drawable":0,"component_id":0,"texture":0},{"drawable":0,"component_id":1,"texture":0},{"drawable":0,"component_id":2,"texture":0},{"drawable":0,"component_id":3,"texture":0},{"drawable":0,"component_id":4,"texture":0},{"drawable":0,"component_id":5,"texture":0},{"drawable":0,"component_id":6,"texture":0},{"drawable":0,"component_id":7,"texture":0},{"drawable":0,"component_id":8,"texture":0},{"drawable":0,"component_id":9,"texture":0},{"drawable":0,"component_id":10,"texture":0},{"drawable":0,"component_id":11,"texture":0}],"faceFeatures":{"cheeksBoneHigh":0,"eyeBrownForward":0,"chinBoneLenght":0,"jawBoneWidth":0,"nosePeakSize":0,"noseWidth":0,"chinBoneSize":0,"nosePeakLowering":0,"eyesOpening":0,"eyeBrownHigh":0,"lipsThickness":0,"nosePeakHigh":0,"cheeksWidth":0,"jawBoneBackSize":0,"chinBoneLowering":0,"neckThickness":0,"noseBoneTwist":0,"cheeksBoneWidth":0,"chinHole":0,"noseBoneHigh":0},"props":[{"drawable":-1,"prop_id":0,"texture":-1},{"drawable":-1,"prop_id":1,"texture":-1},{"drawable":-1,"prop_id":2,"texture":-1},{"drawable":-1,"prop_id":6,"texture":-1},{"drawable":-1,"prop_id":7,"texture":-1}]}', 1),
	(96, '85', 'mp_m_freemode_01', '{"components":[{"texture":0,"drawable":0,"component_id":0},{"texture":0,"drawable":0,"component_id":1},{"texture":0,"drawable":0,"component_id":2},{"texture":0,"drawable":0,"component_id":3},{"texture":0,"drawable":0,"component_id":4},{"texture":0,"drawable":0,"component_id":5},{"texture":0,"drawable":0,"component_id":6},{"texture":0,"drawable":0,"component_id":7},{"texture":0,"drawable":0,"component_id":8},{"texture":0,"drawable":0,"component_id":9},{"texture":0,"drawable":0,"component_id":10},{"texture":0,"drawable":0,"component_id":11}],"model":"mp_m_freemode_01","faceFeatures":{"neckThickness":0,"chinBoneLowering":0,"eyeBrownHigh":0,"cheeksBoneWidth":0,"nosePeakSize":0,"noseBoneTwist":0,"jawBoneWidth":0,"chinBoneLenght":0,"cheeksBoneHigh":0,"eyeBrownForward":0,"cheeksWidth":0,"jawBoneBackSize":0,"nosePeakHigh":0,"noseWidth":0,"eyesOpening":0,"lipsThickness":0,"chinBoneSize":0,"chinHole":0,"noseBoneHigh":0,"nosePeakLowering":0},"headOverlays":{"chestHair":{"opacity":0,"color":0,"style":0},"blemishes":{"opacity":0,"color":0,"style":0},"makeUp":{"opacity":0,"secondColor":0,"color":0,"style":0},"lipstick":{"opacity":0,"color":0,"style":0},"blush":{"opacity":0,"color":0,"style":0},"bodyBlemishes":{"opacity":0,"color":0,"style":0},"eyebrows":{"opacity":0,"color":0,"style":0},"complexion":{"opacity":0,"color":0,"style":0},"beard":{"opacity":0,"color":0,"style":0},"moleAndFreckles":{"opacity":0,"color":0,"style":0},"ageing":{"opacity":0,"color":0,"style":0},"sunDamage":{"opacity":0,"color":0,"style":0}},"hair":{"texture":0,"highlight":0,"color":0,"style":0},"tattoos":[],"props":[{"texture":-1,"prop_id":0,"drawable":-1},{"texture":-1,"prop_id":1,"drawable":-1},{"texture":-1,"prop_id":2,"drawable":-1},{"texture":-1,"prop_id":6,"drawable":-1},{"texture":-1,"prop_id":7,"drawable":-1}],"eyeColor":-1,"headBlend":{"skinFirst":0,"shapeFirst":0,"skinThird":0,"thirdMix":0,"shapeMix":0,"skinMix":0,"skinSecond":0,"shapeSecond":0,"shapeThird":0}}', 1),
	(117, '2651', 'mp_m_freemode_01', '{"headOverlays":{"blush":{"style":0,"opacity":0,"color":0},"makeUp":{"secondColor":0,"color":0,"opacity":0,"style":0},"sunDamage":{"style":0,"opacity":0,"color":0},"blemishes":{"style":0,"opacity":0,"color":0},"chestHair":{"style":0,"opacity":0,"color":0},"ageing":{"style":0,"opacity":0,"color":0},"bodyBlemishes":{"style":0,"opacity":0,"color":0},"lipstick":{"style":0,"opacity":0,"color":0},"beard":{"style":1,"opacity":1,"color":0},"moleAndFreckles":{"style":0,"opacity":0,"color":0},"eyebrows":{"style":0,"opacity":0,"color":0},"complexion":{"style":0,"opacity":0,"color":0}},"components":[{"texture":0,"component_id":0,"drawable":0},{"texture":0,"component_id":1,"drawable":0},{"texture":0,"component_id":2,"drawable":316},{"texture":0,"component_id":3,"drawable":15},{"texture":0,"component_id":4,"drawable":243},{"texture":6,"component_id":5,"drawable":86},{"texture":0,"component_id":6,"drawable":294},{"texture":0,"component_id":7,"drawable":0},{"texture":0,"component_id":8,"drawable":15},{"texture":0,"component_id":9,"drawable":0},{"texture":0,"component_id":10,"drawable":0},{"texture":0,"component_id":11,"drawable":15}],"headBlend":{"skinMix":0,"skinSecond":0,"skinFirst":9,"skinThird":0,"shapeSecond":0,"shapeFirst":31,"thirdMix":0,"shapeMix":0,"shapeThird":0},"eyeColor":-1,"model":"mp_m_freemode_01","hair":{"texture":0,"highlight":0,"style":316,"color":0},"tattoos":{"ZONE_RIGHT_ARM":[{"zone":"ZONE_RIGHT_ARM","name":"TAT_BB_026","label":"Tribal Sun","hashMale":"MP_Bea_M_RArm_000","collection":"mpbeach_overlays","hashFemale":""}],"ZONE_TORSO":[{"zone":"ZONE_TORSO","name":"TAT_FM_237","label":"Way of the Gun","hashMale":"FM_Tat_M_036","collection":"multiplayer_overlays","hashFemale":"FM_Tat_F_036"}],"ZONE_HEAD":[{"zone":"ZONE_HEAD","name":"TAT_BB_028","label":"Little Fish","hashMale":"MP_Bea_M_Neck_000","collection":"mpbeach_overlays","hashFemale":""}],"ZONE_LEFT_ARM":[{"zone":"ZONE_LEFT_ARM","name":"TAT_HP_043","label":"Triangle White","hashMale":"FM_Hip_M_Tat_043","collection":"mphipster_overlays","hashFemale":"FM_Hip_F_Tat_043"}]},"faceFeatures":{"jawBoneBackSize":0,"nosePeakLowering":0,"chinBoneLenght":0,"chinBoneSize":0,"noseBoneTwist":0,"eyeBrownForward":0,"jawBoneWidth":0,"chinHole":0,"eyesOpening":0,"cheeksBoneHigh":0,"noseBoneHigh":0,"cheeksWidth":0,"nosePeakHigh":0,"cheeksBoneWidth":0,"neckThickness":0,"eyeBrownHigh":0,"chinBoneLowering":0,"noseWidth":0,"lipsThickness":0,"nosePeakSize":0},"props":[{"texture":0,"drawable":176,"prop_id":0},{"texture":-1,"drawable":-1,"prop_id":2},{"texture":-1,"drawable":-1,"prop_id":6},{"texture":-1,"drawable":-1,"prop_id":7},{"texture":0,"drawable":7,"prop_id":1}]}', 1);

-- Dumping structure for table rc2filesv2.0.player_boats
CREATE TABLE IF NOT EXISTS `player_boats` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) DEFAULT NULL,
  `model` varchar(50) DEFAULT NULL,
  `plate` varchar(50) DEFAULT NULL,
  `boathouse` varchar(50) DEFAULT NULL,
  `fuel` int(11) NOT NULL DEFAULT 100,
  `state` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  KEY `citizenid` (`citizenid`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.player_boats: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.player_contacts
CREATE TABLE IF NOT EXISTS `player_contacts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL,
  `number` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `citizenid` (`citizenid`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.player_contacts: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.player_emotes
CREATE TABLE IF NOT EXISTS `player_emotes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `player_id` varchar(50) DEFAULT NULL,
  `emote_category` varchar(255) NOT NULL,
  `emote_index` int(11) NOT NULL,
  `emote_type` varchar(255) NOT NULL,
  `emote_value` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table rc2filesv2.0.player_emotes: ~3 rows (approximately)
INSERT INTO `player_emotes` (`id`, `player_id`, `emote_category`, `emote_index`, `emote_type`, `emote_value`) VALUES
	(14, '2700', 'placed', 15, 'favorite', 'sitscared3'),
	(15, '417707', 'placed', 15, 'favorite', 'sitscared3'),
	(16, '141195', 'dances', 10, 'favorite', '');

-- Dumping structure for table rc2filesv2.0.player_houses
CREATE TABLE IF NOT EXISTS `player_houses` (
  `id` int(255) NOT NULL AUTO_INCREMENT,
  `house` varchar(50) NOT NULL,
  `identifier` varchar(50) DEFAULT NULL,
  `citizenid` varchar(50) DEFAULT NULL,
  `keyholders` text DEFAULT NULL,
  `decorations` text DEFAULT NULL,
  `stash` text DEFAULT NULL,
  `outfit` text DEFAULT NULL,
  `logout` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `house` (`house`),
  KEY `citizenid` (`citizenid`),
  KEY `identifier` (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.player_houses: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.player_jobs
CREATE TABLE IF NOT EXISTS `player_jobs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `jobname` varchar(50) DEFAULT NULL,
  `employees` text DEFAULT NULL,
  `maxEmployee` tinyint(11) DEFAULT 15,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=106 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.player_jobs: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.player_mails
CREATE TABLE IF NOT EXISTS `player_mails` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) DEFAULT NULL,
  `sender` varchar(50) DEFAULT NULL,
  `subject` varchar(50) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `read` tinyint(4) DEFAULT 0,
  `mailid` int(11) DEFAULT NULL,
  `date` timestamp NULL DEFAULT current_timestamp(),
  `button` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `citizenid` (`citizenid`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.player_mails: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.player_outfits
CREATE TABLE IF NOT EXISTS `player_outfits` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) DEFAULT NULL,
  `outfitname` varchar(50) NOT NULL DEFAULT '0',
  `model` varchar(50) DEFAULT NULL,
  `props` varchar(1000) DEFAULT NULL,
  `components` varchar(1500) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `citizenid_outfitname_model` (`citizenid`,`outfitname`,`model`),
  KEY `citizenid` (`citizenid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.player_outfits: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.player_transactions
CREATE TABLE IF NOT EXISTS `player_transactions` (
  `id` varchar(50) NOT NULL,
  `isFrozen` int(11) DEFAULT 0,
  `transactions` longtext DEFAULT '[]',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.player_transactions: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.player_vehicles
CREATE TABLE IF NOT EXISTS `player_vehicles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `license` varchar(50) DEFAULT NULL,
  `citizenid` varchar(50) DEFAULT NULL,
  `vehicle` varchar(50) DEFAULT NULL,
  `hash` varchar(50) DEFAULT NULL,
  `mods` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `plate` varchar(50) NOT NULL,
  `fakeplate` varchar(50) DEFAULT NULL,
  `garage` varchar(50) DEFAULT NULL,
  `fuel` int(11) DEFAULT 100,
  `engine` float DEFAULT 1000,
  `body` float DEFAULT 1000,
  `state` int(11) DEFAULT 1,
  `depotprice` int(11) NOT NULL DEFAULT 0,
  `drivingdistance` int(50) DEFAULT NULL,
  `status` text DEFAULT NULL,
  `balance` int(11) NOT NULL DEFAULT 0,
  `paymentamount` int(11) NOT NULL DEFAULT 0,
  `paymentsleft` int(11) NOT NULL DEFAULT 0,
  `financetime` int(11) NOT NULL DEFAULT 0,
  `vinnumber` varchar(50) DEFAULT NULL,
  `vinscratch` int(2) DEFAULT 0,
  `expire` int(11) DEFAULT NULL,
  `nosColour` text DEFAULT NULL,
  `traveldistance` int(50) DEFAULT 0,
  `noslevel` int(10) DEFAULT 0,
  `hasnitro` tinyint(4) DEFAULT 0,
  `carplayID` int(11) DEFAULT NULL,
  `in_garage` tinyint(1) DEFAULT 0,
  `garage_id` varchar(50) DEFAULT 'A',
  `garage_type` varchar(50) DEFAULT 'car',
  `job_personalowned` varchar(50) DEFAULT '',
  `property` int(10) DEFAULT 0,
  `impound` int(10) DEFAULT 0,
  `impound_data` longtext DEFAULT '',
  `adv_stats` longtext DEFAULT '{"plate":"nil","mileage":0.0,"maxhealth":1000.0}',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `plate` (`plate`) USING BTREE,
  KEY `citizenid` (`citizenid`) USING BTREE,
  KEY `license` (`license`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.player_vehicles: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.player_warns
CREATE TABLE IF NOT EXISTS `player_warns` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `senderIdentifier` varchar(50) DEFAULT NULL,
  `targetIdentifier` varchar(50) DEFAULT NULL,
  `reason` text DEFAULT NULL,
  `warnId` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.player_warns: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.queue
CREATE TABLE IF NOT EXISTS `queue` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `steam` varchar(255) NOT NULL,
  `license` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `priority` int(11) NOT NULL,
  `time` int(11) DEFAULT NULL,
  `date` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=389 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.queue: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.rc2_gangs
CREATE TABLE IF NOT EXISTS `rc2_gangs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `label` varchar(255) DEFAULT NULL,
  `xp` int(11) DEFAULT NULL,
  `count` mediumtext DEFAULT NULL,
  `remove` mediumtext DEFAULT NULL,
  `spray1hash` mediumtext DEFAULT NULL,
  `spray2hash` mediumtext DEFAULT NULL,
  `spray1blip` mediumtext DEFAULT NULL,
  `spray2blip` mediumtext DEFAULT NULL,
  `Enabled` int(11) DEFAULT NULL,
  `logo` varchar(5000) DEFAULT NULL,
  `notify` longtext DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.rc2_gangs: ~1 rows (approximately)
INSERT INTO `rc2_gangs` (`id`, `name`, `label`, `xp`, `count`, `remove`, `spray1hash`, `spray2hash`, `spray1blip`, `spray2blip`, `Enabled`, `logo`, `notify`) VALUES
	(1, 'mafia', 'Mafia', 6000, '0', '0', 'none', 'none', 'none', 'none', 1, 'https://media.discordapp.net/attachments/1206048209999241316/1249531153317105715/sprays_mafiaV2.png?ex=6667a412&is=66665292&hm=4c122c30757e12f7c27968345a15adc420b42bf6094621288ab3e5632040fe4a&=&format=webp&quality=lossless&width=449&height=449', '');

-- Dumping structure for table rc2filesv2.0.rc2_sprays
CREATE TABLE IF NOT EXISTS `rc2_sprays` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `spray` varchar(32) NOT NULL,
  `hash` varchar(50) NOT NULL,
  `x` float(9,4) NOT NULL,
  `y` float(8,4) NOT NULL,
  `z` float(8,4) NOT NULL,
  `rx` float(8,4) NOT NULL,
  `ry` float(8,4) NOT NULL,
  `rz` float(8,4) NOT NULL DEFAULT 0.0000,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=224 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.rc2_sprays: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.rentvehs
CREATE TABLE IF NOT EXISTS `rentvehs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `citizenid` varchar(50) NOT NULL,
  `vehicle` varchar(50) NOT NULL,
  `plate` varchar(50) NOT NULL,
  `time` int(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.rentvehs: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.scenes
CREATE TABLE IF NOT EXISTS `scenes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `creator` varchar(50) DEFAULT NULL,
  `text` mediumtext DEFAULT NULL,
  `color` mediumtext DEFAULT NULL,
  `viewdistance` int(11) DEFAULT NULL,
  `expiration` int(11) DEFAULT NULL,
  `fontsize` decimal(10,1) DEFAULT NULL,
  `fontstyle` int(11) DEFAULT NULL,
  `coords` mediumtext DEFAULT NULL,
  `date_creation` datetime DEFAULT NULL,
  `date_deletion` datetime DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC;

-- Dumping data for table rc2filesv2.0.scenes: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.speedonedealer
CREATE TABLE IF NOT EXISTS `speedonedealer` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `seller` varchar(50) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `plate` varchar(50) DEFAULT NULL,
  `model` varchar(50) DEFAULT NULL,
  `mods` text DEFAULT NULL,
  `occasionid` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `occasionId` (`occasionid`)
) ENGINE=InnoDB AUTO_INCREMENT=325 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table rc2filesv2.0.speedonedealer: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.stashitems
CREATE TABLE IF NOT EXISTS `stashitems` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `stash` varchar(255) NOT NULL DEFAULT '[]',
  `items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`stash`),
  KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.stashitems: ~19 rows (approximately)
INSERT INTO `stashitems` (`id`, `stash`, `items`) VALUES
	(34, 'Atomorders2', '[]'),
	(65, 'banner_2651', '[]'),
	(33, 'banner_2700', '[]'),
	(40, 'BennyShop_417707', '[{"weight":4000,"slot":1,"name":"laptop","amount":1,"info":[],"unique":false,"image":"blaptop.png","description":"Expensive laptop","useable":false,"type":"item","label":"Laptop"}]'),
	(58, 'boss_police', '[]'),
	(51, 'carzoneSafe', '[]'),
	(48, 'container_2', '[]'),
	(42, 'crastenburg1', '[]'),
	(32, 'crastenburg2', '[]'),
	(43, 'crastenburg3', '[]'),
	(54, 'crastenburg4', '[]'),
	(59, 'crastunberg_2651', '[]'),
	(45, 'Drawer 1', '[null,null,null,null,null,{"info":{"quality":100},"type":"item","weight":300,"name":"evidencebox","unique":true,"label":"Evidence Box","amount":1,"slot":6,"image":"evidencebox.png","useable":true}]'),
	(50, 'leagon_appartment2', '[]'),
	(52, 'Mafiapersonal_141195', '[]'),
	(44, 'mrpdspersonalstash_141195', '[]'),
	(66, 'mrpdspersonalstash_2651', '[]'),
	(36, 'mrpdspersonalstash_2700', '[]'),
	(49, 'Weapon Tray', '[]');

-- Dumping structure for table rc2filesv2.0.trunkitems
CREATE TABLE IF NOT EXISTS `trunkitems` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `plate` varchar(255) NOT NULL DEFAULT '[]',
  `items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`plate`),
  KEY `id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.trunkitems: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.warns
CREATE TABLE IF NOT EXISTS `warns` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `license` varchar(50) NOT NULL,
  `reason` text NOT NULL,
  `warnedby` varchar(50) NOT NULL,
  `warnedtime` bigint(20) NOT NULL DEFAULT unix_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.warns: ~0 rows (approximately)

-- Dumping structure for table rc2filesv2.0.weaponrepair
CREATE TABLE IF NOT EXISTS `weaponrepair` (
  `serial` varchar(255) DEFAULT NULL,
  `MaxHealth` int(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Dumping data for table rc2filesv2.0.weaponrepair: ~1 rows (approximately)
INSERT INTO `weaponrepair` (`serial`, `MaxHealth`) VALUES
	('PDZhr0PT123uIng<br> Name : jaber <br> steam:11000016330e55b </h4>', 100),
	('03ZGf4sa373lxjf', 100);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
