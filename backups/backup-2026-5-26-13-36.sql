/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: actors
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `actors` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Skin` int(11) DEFAULT 1,
  `Anim` int(11) DEFAULT 0,
  `PosX` float DEFAULT 0,
  `PosY` float DEFAULT 0,
  `PosZ` float DEFAULT 0,
  `PosA` float DEFAULT 0,
  `Name` varchar(24) DEFAULT NULL,
  `World` int(11) DEFAULT 0,
  `Interior` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB AUTO_INCREMENT = 7 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: adminlogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `adminlogs` (
  `Name` varchar(64) DEFAULT 'N/A',
  `UCP` varchar(64) DEFAULT 'N/A',
  `Rank` varchar(64) DEFAULT 'N/A',
  `Activity` varchar(320) DEFAULT 'N/A',
  `Time` varchar(320) DEFAULT 'N/A'
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: arrestrecord
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `arrestrecord` (
  `ID` int(11) DEFAULT -1,
  `Date` varchar(64) DEFAULT NULL,
  `Reason` varchar(64) DEFAULT NULL,
  `Issuer` varchar(64) DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: atms
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `atms` (
  `id` int(11) NOT NULL,
  `posx` float DEFAULT NULL,
  `posy` float DEFAULT NULL,
  `posz` float DEFAULT NULL,
  `posrx` float DEFAULT NULL,
  `posry` float DEFAULT NULL,
  `posrz` float DEFAULT NULL,
  `interior` int(11) DEFAULT 0,
  `world` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: badside_brankas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `badside_brankas` (
  `ID` int(11) DEFAULT -1,
  `fItemID` int(11) NOT NULL AUTO_INCREMENT,
  `fItemName` varchar(32) DEFAULT NULL,
  `fItemModel` int(11) DEFAULT 0,
  `fItemQuantity` int(11) DEFAULT 0,
  PRIMARY KEY (`fItemID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: bengkel_brankas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `bengkel_brankas` (
  `PID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: bike_rentals
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `bike_rentals` (
  `RentID` int(11) NOT NULL DEFAULT -1,
  `RentalX` float DEFAULT 0,
  `RentalY` float DEFAULT 0,
  `RentalZ` float DEFAULT 0,
  `RentSpawnX` float DEFAULT 0,
  `RentSpawnY` float DEFAULT 0,
  `RentSpawnZ` float DEFAULT 0,
  `RentSpawnA` float DEFAULT 0,
  `RentType` int(11) DEFAULT 1,
  `RentTime` int(11) DEFAULT 0,
  `RentInterior` int(11) DEFAULT -1,
  `RentVW` int(11) DEFAULT -1,
  PRIMARY KEY (`RentID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: blacklist_players
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `blacklist_players` (
  `PID` int(11) DEFAULT -1,
  `PoliceIssuer` varchar(64) DEFAULT '',
  `PoliceIssuerRank` varchar(64) DEFAULT '',
  `PoliceReason` varchar(320) DEFAULT '',
  `PoliceDuration` int(11) DEFAULT 0,
  `PemerintahIssuer` varchar(64) DEFAULT '',
  `PemerintahIssuerRank` varchar(64) DEFAULT '',
  `PemerintahReason` varchar(320) DEFAULT '',
  `PemerintahDuration` int(11) DEFAULT 0,
  `EMSIssuer` varchar(64) DEFAULT '',
  `EMSIssuerRank` varchar(64) DEFAULT '',
  `EMSReason` varchar(320) DEFAULT '',
  `EMSDuration` int(11) DEFAULT 0,
  `BengkelIssuer` varchar(64) DEFAULT '',
  `BengkelIssuerRank` varchar(64) DEFAULT '',
  `BengkelReason` varchar(320) DEFAULT '',
  `BengkelDuration` int(11) DEFAULT 0,
  `PedagangIssuer` varchar(64) DEFAULT '',
  `PedagangIssuerRank` varchar(64) DEFAULT '',
  `PedagangReason` varchar(320) DEFAULT '',
  `PedagangDuration` int(11) DEFAULT 0
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: brankas_bengkel
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `brankas_bengkel` (
  `id` int(11) NOT NULL DEFAULT 0,
  `RepairKit` int(11) DEFAULT 0,
  `ToolsKit` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: brankas_ems
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `brankas_ems` (
  `id` int(11) NOT NULL DEFAULT 0,
  `moneysamd` int(11) DEFAULT 0,
  `medkit` int(11) DEFAULT 0,
  `pillstress` int(11) DEFAULT 0,
  `bandage` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: brankas_gojek
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `brankas_gojek` (
  `id` int(11) NOT NULL DEFAULT 0,
  `moneygojek` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: brankas_lounges
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `brankas_lounges` (
  `id` int(11) NOT NULL DEFAULT 0,
  `sambal` bigint(20) DEFAULT 0,
  `beras` bigint(20) DEFAULT 0,
  `gula` bigint(20) DEFAULT 0,
  `garam` bigint(20) DEFAULT 0,
  `ikan` bigint(20) DEFAULT 0,
  `ayamfillet` bigint(20) DEFAULT 0,
  `susuolahan` bigint(20) DEFAULT 0,
  `airmineral` bigint(20) DEFAULT 0,
  `nasigoreng` bigint(20) DEFAULT 0,
  `bakso` bigint(20) DEFAULT 0,
  `nasipecel` bigint(20) DEFAULT 0,
  `buburpedas` bigint(20) DEFAULT 0,
  `susufresh` bigint(20) DEFAULT 0,
  `esteh` bigint(20) DEFAULT 0,
  `kopikenangan` bigint(20) DEFAULT 0,
  `cochomatcha` bigint(20) DEFAULT 0,
  `moneypedagang` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: brankas_police
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `brankas_police` (
  `id` int(11) DEFAULT 0,
  `sapdmoney` int(11) DEFAULT 0
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: bulletin
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `bulletin` (
  `ID` int(11) DEFAULT NULL,
  `Date` varchar(64) DEFAULT 'N/A',
  `Text` varchar(128) DEFAULT 'N/A',
  `Issuer` varchar(24) DEFAULT 'N/A',
  `Suspect` varchar(24) DEFAULT 'N/A'
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: business
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `business` (
  `ID` int(11) NOT NULL,
  `Owner` varchar(64) DEFAULT NULL,
  `Name` varchar(128) DEFAULT NULL,
  `Money` int(11) DEFAULT NULL,
  `Type` int(11) DEFAULT NULL,
  `Stock` int(11) DEFAULT NULL,
  `Price0` int(11) DEFAULT NULL,
  `Price1` int(11) DEFAULT NULL,
  `Price2` int(11) DEFAULT NULL,
  `Price3` int(11) DEFAULT NULL,
  `Price4` int(11) DEFAULT NULL,
  `Price5` int(11) DEFAULT NULL,
  `Price6` int(11) DEFAULT NULL,
  `Price7` int(11) DEFAULT NULL,
  `Price8` int(11) DEFAULT NULL,
  `Price9` int(11) DEFAULT NULL,
  `Price10` int(11) DEFAULT NULL,
  `World` int(11) DEFAULT NULL,
  `Interior` int(11) DEFAULT NULL,
  `pointX` float DEFAULT NULL,
  `pointY` float DEFAULT NULL,
  `pointZ` float DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: buttons
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `buttons` (
  `ID` int(11) NOT NULL,
  `Faction` int(11) DEFAULT 0,
  `Faction2` int(11) DEFAULT 0,
  `Family` int(11) DEFAULT -1,
  `Owner` int(11) DEFAULT -1,
  `DoorModel` int(11) DEFAULT 0,
  `World` int(11) DEFAULT 0,
  `Interior` int(11) DEFAULT 0,
  `Speed` float DEFAULT 0,
  `ButtonX` float DEFAULT 0,
  `ButtonY` float DEFAULT 0,
  `ButtonZ` float DEFAULT 0,
  `ButtonRX` float DEFAULT 0,
  `ButtonRY` float DEFAULT 0,
  `ButtonRZ` float DEFAULT 0,
  `DoorCX` float DEFAULT 0,
  `DoorCY` float DEFAULT 0,
  `DoorCZ` float DEFAULT 0,
  `DoorCRX` float DEFAULT 0,
  `DoorCRY` float DEFAULT 0,
  `DoorCRZ` float DEFAULT 0,
  `DoorOX` float DEFAULT 0,
  `DoorOY` float DEFAULT 0,
  `DoorOZ` float DEFAULT 0,
  `DoorORX` float DEFAULT 0,
  `DoorORY` float DEFAULT 0,
  `DoorORZ` float DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: capres
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `capres` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Capres` varchar(50) DEFAULT NULL,
  `Cawapres` varchar(50) DEFAULT NULL,
  `Suara` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB AUTO_INCREMENT = 5 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: charges
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `charges` (
  `ChargesID` int(11) NOT NULL AUTO_INCREMENT,
  `ID` int(11) NOT NULL DEFAULT -1,
  `Date` varchar(64) NOT NULL DEFAULT 'N/A',
  `Description` varchar(128) NOT NULL DEFAULT 'N/A',
  `Issuer` varchar(64) NOT NULL DEFAULT 'N/A',
  `StatusActived` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ChargesID`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: clothes_wardrobe
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `clothes_wardrobe` (
  `IDs` int(11) DEFAULT -1,
  `clothesName` varchar(64) NOT NULL DEFAULT 'N/A',
  `clothesModel` int(11) DEFAULT 0,
  `acc0_model` int(11) DEFAULT 0,
  `acc0_bone` int(11) DEFAULT 0,
  `acc0_posX` float DEFAULT 0,
  `acc0_posY` float DEFAULT 0,
  `acc0_posZ` float DEFAULT 0,
  `acc0_posRX` float DEFAULT 0,
  `acc0_posRY` float DEFAULT 0,
  `acc0_posRZ` float DEFAULT 0,
  `acc0_posSX` float DEFAULT 0,
  `acc0_posSY` float DEFAULT 0,
  `acc0_posSZ` float DEFAULT 0,
  `acc1_model` int(11) DEFAULT 0,
  `acc1_bone` int(11) DEFAULT 0,
  `acc1_posX` float DEFAULT 0,
  `acc1_posY` float DEFAULT 0,
  `acc1_posZ` float DEFAULT 0,
  `acc1_posRX` float DEFAULT 0,
  `acc1_posRY` float DEFAULT 0,
  `acc1_posRZ` float DEFAULT 0,
  `acc1_posSX` float DEFAULT 0,
  `acc1_posSY` float DEFAULT 0,
  `acc1_posSZ` float DEFAULT 0,
  `acc2_model` int(11) DEFAULT 0,
  `acc2_bone` int(11) DEFAULT 0,
  `acc2_posX` float DEFAULT 0,
  `acc2_posY` float DEFAULT 0,
  `acc2_posZ` float DEFAULT 0,
  `acc2_posRX` float DEFAULT 0,
  `acc2_posRY` float DEFAULT 0,
  `acc2_posRZ` float DEFAULT 0,
  `acc2_posSX` float DEFAULT 0,
  `acc2_posSY` float DEFAULT 0,
  `acc2_posSZ` float DEFAULT 0,
  `acc3_model` int(11) DEFAULT 0,
  `acc3_bone` int(11) DEFAULT 0,
  `acc3_posX` float DEFAULT 0,
  `acc3_posY` float DEFAULT 0,
  `acc3_posZ` float DEFAULT 0,
  `acc3_posRX` float DEFAULT 0,
  `acc3_posRY` float DEFAULT 0,
  `acc3_posRZ` float DEFAULT 0,
  `acc3_posSX` float DEFAULT 0,
  `acc3_posSY` float DEFAULT 0,
  `acc3_posSZ` float DEFAULT 0
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: contacts
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `contacts` (
  `ID` int(11) DEFAULT -1,
  `contactID` int(11) NOT NULL AUTO_INCREMENT,
  `contactName` varchar(32) DEFAULT 'None',
  `contactNumber` varchar(64) NOT NULL DEFAULT '-',
  `contactOwner` int(11) DEFAULT -1,
  `contactUnread` int(11) DEFAULT 0,
  `contactBlocked` int(11) DEFAULT 0,
  PRIMARY KEY (`contactID`)
) ENGINE = InnoDB AUTO_INCREMENT = 16 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: crimebroadcast
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `crimebroadcast` (
  `ID` int(11) DEFAULT NULL,
  `Date` varchar(64) DEFAULT '-',
  `Text` varchar(128) DEFAULT '-',
  `Sender` varchar(64) DEFAULT '-'
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: criminallogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `criminallogs` (
  `OwnerID` int(11) DEFAULT NULL,
  `Sender` varchar(24) DEFAULT 'Unknows',
  `History` varchar(128) DEFAULT NULL,
  `Time` varchar(64) DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: damagelogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `damagelogs` (
  `IDs` int(11) DEFAULT -1,
  `dWeapon` int(11) DEFAULT 0,
  `dBodyPart` int(11) DEFAULT 0,
  `dAmount` float DEFAULT 0,
  `dIssuer` varchar(64) DEFAULT '-',
  `dTime` varchar(64) DEFAULT '-'
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: discordlog
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `discordlog` (
  `Admin` varchar(50) DEFAULT NULL,
  `Action` varchar(100) DEFAULT NULL,
  `Tujuan` varchar(50) DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: doors
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `doors` (
  `ID` int(11) NOT NULL,
  `name` varchar(50) DEFAULT 'None',
  `password` varchar(50) DEFAULT '',
  `icon` int(11) DEFAULT 19130,
  `mapicon` tinyint(4) DEFAULT 0,
  `locked` int(11) DEFAULT 0,
  `admin` int(11) DEFAULT 0,
  `owner` int(11) DEFAULT -1,
  `vip` int(11) DEFAULT 0,
  `faction` int(11) DEFAULT 0,
  `family` int(11) DEFAULT -1,
  `garage` tinyint(4) DEFAULT 0,
  `custom` int(11) DEFAULT 0,
  `extvw` int(11) DEFAULT 0,
  `extint` int(11) DEFAULT 0,
  `extposx` float DEFAULT 0,
  `extposy` float DEFAULT 0,
  `extposz` float DEFAULT 0,
  `extposa` float DEFAULT 0,
  `intvw` int(11) DEFAULT 0,
  `intint` int(11) DEFAULT 0,
  `intposx` float DEFAULT 0,
  `intposy` float DEFAULT 0,
  `intposz` float DEFAULT 0,
  `intposa` float DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: dropped
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `dropped` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `itemName` varchar(32) DEFAULT '0',
  `itemModel` int(11) DEFAULT 0,
  `itemX` float DEFAULT NULL,
  `itemY` float DEFAULT NULL,
  `itemZ` float DEFAULT NULL,
  `itemInt` int(11) DEFAULT 0,
  `itemWorld` int(11) DEFAULT 0,
  `itemQuantity` int(11) DEFAULT 0,
  `itemPlayer` varchar(24) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB AUTO_INCREMENT = 6 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: dynamic_rusun
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `dynamic_rusun` (
  `rID` int(11) NOT NULL,
  `RusunOwner` varchar(64) NOT NULL DEFAULT 'N/A',
  `RusunName` varchar(64) NOT NULL DEFAULT 'N/A',
  `RusunOwnerID` int(12) DEFAULT 0,
  `RusunPrice` int(12) DEFAULT 0,
  `RusunInterior` int(12) DEFAULT 0,
  `RusunExtInterior` int(12) DEFAULT 0,
  `RusunWorld` int(12) DEFAULT 0,
  `ExtPosX` float DEFAULT 0,
  `ExtPosY` float DEFAULT 0,
  `ExtPosZ` float DEFAULT 0,
  `ExtPosA` float DEFAULT 0,
  `IntPosX` float DEFAULT 0,
  `IntPosY` float DEFAULT 0,
  `IntPosZ` float DEFAULT 0,
  `IntPosA` float DEFAULT 0,
  PRIMARY KEY (`rID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: emergencylog
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `emergencylog` (
  `ID` int(11) NOT NULL DEFAULT 0,
  `pID` int(11) NOT NULL,
  `Name` varchar(32) DEFAULT '',
  `Phone` varchar(64) DEFAULT '',
  `Date` int(11) DEFAULT 0,
  `Location` varchar(64) DEFAULT '',
  `Description` varchar(128) DEFAULT ''
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: ems_brankas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `ems_brankas` (
  `PID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: factiongarage
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `factiongarage` (
  `ID` int(11) NOT NULL,
  `Name` varchar(258) NOT NULL DEFAULT 'None',
  `Type` int(11) NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `World` int(11) NOT NULL DEFAULT 0,
  `PosX` float NOT NULL DEFAULT 0,
  `PosY` float NOT NULL DEFAULT 0,
  `PosZ` float NOT NULL DEFAULT 0,
  `SpawnX` float NOT NULL DEFAULT 0,
  `SpawnY` float NOT NULL DEFAULT 0,
  `SpawnZ` float NOT NULL DEFAULT 0,
  `SpawnA` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: factionlogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `factionlogs` (
  `Name` varchar(64) DEFAULT 'N/A',
  `UCP` varchar(64) DEFAULT 'N/A',
  `Value` int(11) DEFAULT 0,
  `Faction` varchar(64) DEFAULT 'N/A',
  `Time` varchar(64) DEFAULT 'N/A'
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: families
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `families` (
  `F_ID` int(11) NOT NULL DEFAULT -1,
  `F_Name` varchar(50) DEFAULT 'N/A',
  `F_Leader` varchar(50) DEFAULT 'N/A',
  `F_Money` int(11) DEFAULT 0,
  `F_Icon` int(11) DEFAULT 0,
  `F_BrankasX` float DEFAULT 0,
  `F_BrankasY` float DEFAULT 0,
  `F_BrankasZ` float DEFAULT 0,
  `F_BosDeskX` float DEFAULT 0,
  `F_BosDeskY` float DEFAULT 0,
  `F_BosDeskZ` float DEFAULT 0,
  `F_ExtPosX` float DEFAULT 0,
  `F_ExtPosY` float DEFAULT 0,
  `F_ExtPosZ` float DEFAULT 0,
  `F_ExtPosA` float DEFAULT 0,
  `F_IntPosX` float DEFAULT 0,
  `F_IntPosY` float DEFAULT 0,
  `F_IntPosZ` float DEFAULT 0,
  `F_IntPosA` float DEFAULT 0,
  `F_Interior` int(11) DEFAULT 0,
  `F_Weapon1` int(11) DEFAULT 0,
  `F_Weapon2` int(11) DEFAULT 0,
  `F_Weapon3` int(11) DEFAULT 0,
  `F_Weapon4` int(11) DEFAULT 0,
  `F_Weapon5` int(11) DEFAULT 0,
  `F_Ammo1` int(11) DEFAULT 0,
  `F_Ammo2` int(11) DEFAULT 0,
  `F_Ammo3` int(11) DEFAULT 0,
  `F_Ammo4` int(11) DEFAULT 0,
  `F_Ammo5` int(11) DEFAULT 0,
  `F_RedMoney` int(11) DEFAULT 0,
  `F_GarageX` float DEFAULT 0,
  `F_GarageY` float DEFAULT 0,
  `F_GarageZ` float DEFAULT 0,
  `F_GarageSpawnX` float DEFAULT 0,
  `F_GarageSpawnY` float DEFAULT 0,
  `F_GarageSpawnZ` float DEFAULT 0,
  `F_GarageSpawnA` float DEFAULT 0,
  `F_GarageWorld` int(11) DEFAULT 0,
  `F_GarageInterior` int(11) DEFAULT 0,
  PRIMARY KEY (`F_ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: families_garage
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `families_garage` (
  `ID` int(11) NOT NULL DEFAULT 0,
  `gFamiliesID` int(11) NOT NULL DEFAULT 0,
  `gFamiliesName` varchar(64) NOT NULL DEFAULT 'N/A',
  `gFamiliesPOSX` float NOT NULL DEFAULT 0,
  `gFamiliesPOSY` float NOT NULL DEFAULT 0,
  `gFamiliesPOSZ` float NOT NULL DEFAULT 0,
  `gFamiliesSpawnX` float NOT NULL DEFAULT 0,
  `gFamiliesSpawnY` float NOT NULL DEFAULT 0,
  `gFamiliesSpawnZ` float NOT NULL DEFAULT 0,
  `gFamiliesSpawnA` float NOT NULL DEFAULT 0,
  `gFamiliesInterior` int(11) NOT NULL DEFAULT -1,
  `gFamiliesWorld` int(11) NOT NULL DEFAULT -1,
  `gFamiliesPickup` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: familieslogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `familieslogs` (
  `Name` varchar(64) DEFAULT NULL,
  `UCP` varchar(64) DEFAULT NULL,
  `Activity` varchar(320) DEFAULT NULL,
  `Families` varchar(100) DEFAULT NULL,
  `Time` varchar(100) DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: gate
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `gate` (
  `ID` int(11) NOT NULL,
  `Model` int(11) DEFAULT 0,
  `Faction` int(11) DEFAULT 0,
  `Family` int(11) DEFAULT -1,
  `House` int(11) DEFAULT -1,
  `Owner` int(11) DEFAULT -1,
  `Speed` float DEFAULT 0,
  `cX` float DEFAULT 0,
  `cY` float DEFAULT 0,
  `cZ` float DEFAULT 0,
  `cRX` float DEFAULT 0,
  `cRY` float DEFAULT 0,
  `cRZ` float DEFAULT 0,
  `oX` float DEFAULT 0,
  `oY` float DEFAULT 0,
  `oZ` float DEFAULT 0,
  `oRX` float DEFAULT 0,
  `oRY` float DEFAULT 0,
  `oRZ` float DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: gudang
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `gudang` (
  `GudangID` int(11) NOT NULL,
  `GudangName` varchar(64) DEFAULT '-',
  `GudangPrice` int(11) DEFAULT 0,
  `GudangX` float DEFAULT 0,
  `GudangY` float DEFAULT 0,
  `GudangZ` float DEFAULT 0,
  `GudangInterior` int(11) DEFAULT NULL,
  `GudangWorld` int(11) DEFAULT NULL,
  PRIMARY KEY (`GudangID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: house
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `house` (
  `ID` int(11) NOT NULL,
  `HS_Owner` varchar(50) NOT NULL DEFAULT '-',
  `HS_OwnerID` int(11) DEFAULT -1,
  `HS_Type` int(11) DEFAULT 0,
  `HS_Claimed` int(11) DEFAULT 0,
  `HS_ExtPosX` float DEFAULT 0,
  `HS_ExtPosY` float DEFAULT 0,
  `HS_ExtPosZ` float DEFAULT 0,
  `HS_ExtPosA` float DEFAULT 0,
  `HS_IntPosX` float DEFAULT 0,
  `HS_IntPosY` float DEFAULT 0,
  `HS_IntPosZ` float DEFAULT 0,
  `HS_IntPosA` float DEFAULT 0,
  `HS_Capacity` float DEFAULT 0,
  `HS_Interior` int(11) DEFAULT 0,
  `HS_Weapon1` int(11) DEFAULT 0,
  `HS_Weapon2` int(11) DEFAULT 0,
  `HS_Weapon3` int(11) DEFAULT 0,
  `HS_Weapon4` int(11) DEFAULT 0,
  `HS_Weapon5` int(11) DEFAULT 0,
  `HS_Ammo1` int(11) DEFAULT 0,
  `HS_Ammo2` int(11) DEFAULT 0,
  `HS_Ammo3` int(11) DEFAULT 0,
  `HS_Ammo4` int(11) DEFAULT 0,
  `HS_Ammo5` int(11) DEFAULT 0,
  `HS_GarageX` float DEFAULT 0,
  `HS_GarageY` float DEFAULT 0,
  `HS_GarageZ` float DEFAULT 0,
  `HS_GarageSpawnX` float DEFAULT 0,
  `HS_GarageSpawnY` float DEFAULT 0,
  `HS_GarageSpawnZ` float DEFAULT 0,
  `HS_GarageSpawnA` float DEFAULT 0,
  `HS_GarageInterior` int(11) DEFAULT 0,
  `HS_GarageWorld` int(11) DEFAULT 0,
  `HS_HelipadX` float DEFAULT 0,
  `HS_HelipadY` float DEFAULT 0,
  `HS_HelipadZ` float DEFAULT 0,
  `HS_HelipadSpawnX` float DEFAULT 0,
  `HS_HelipadSpawnY` float DEFAULT 0,
  `HS_HelipadSpawnZ` float DEFAULT 0,
  `HS_HelipadSpawnA` float DEFAULT 0,
  `HS_HelipadInterior` int(11) DEFAULT 0,
  `HS_HelipadWorld` int(11) DEFAULT 0,
  `HS_BrankasX` float DEFAULT 0,
  `HS_BrankasY` float DEFAULT 0,
  `HS_BrankasZ` float DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: house_garkot
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `house_garkot` (
  `id` int(11) NOT NULL DEFAULT 0,
  `GHouseID` int(11) NOT NULL DEFAULT -1,
  `posx` float NOT NULL DEFAULT 0,
  `posy` float NOT NULL DEFAULT 0,
  `posz` float NOT NULL DEFAULT 0,
  `spawnx` float NOT NULL DEFAULT 0,
  `spawny` float NOT NULL DEFAULT 0,
  `spawnz` float NOT NULL DEFAULT 0,
  `spawna` float NOT NULL DEFAULT 0,
  `interior` float NOT NULL DEFAULT 0,
  `world` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: hunting
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `hunting` (
  `DeerID` int(11) NOT NULL DEFAULT -1,
  `DeerX` float DEFAULT 0,
  `DeerY` float DEFAULT 0,
  `DeerZ` float DEFAULT 0,
  `DeerRX` float DEFAULT 0,
  `DeerRY` float DEFAULT 0,
  `DeerRZ` float DEFAULT 0,
  `DeerInterior` int(11) DEFAULT NULL,
  `DeerWorld` int(11) DEFAULT NULL,
  `DeerTime` int(11) DEFAULT NULL,
  PRIMARY KEY (`DeerID`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: iconmaps
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `iconmaps` (
  `ID` int(11) NOT NULL,
  `IconID` int(11) DEFAULT -1,
  `IconInterior` int(11) DEFAULT -1,
  `IconWorld` int(11) DEFAULT -1,
  `IconX` float DEFAULT 0,
  `IconY` float DEFAULT 0,
  `IconZ` float DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: icons
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `icons` (
  `iconID` int(11) NOT NULL AUTO_INCREMENT,
  `iconLocationX` float DEFAULT 0,
  `iconLocationY` float DEFAULT 0,
  `iconLocationZ` float DEFAULT 0,
  `iconInterior` int(11) DEFAULT NULL,
  `iconWorld` int(11) DEFAULT NULL,
  `iconType` int(11) DEFAULT NULL,
  PRIMARY KEY (`iconID`)
) ENGINE = InnoDB AUTO_INCREMENT = 15 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: inventory
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `inventory` (
  `ID` int(11) DEFAULT 0,
  `invID` int(11) NOT NULL AUTO_INCREMENT,
  `invItem` varchar(32) DEFAULT NULL,
  `invModel` int(11) DEFAULT 0,
  `invQuantity` int(11) DEFAULT 0,
  PRIMARY KEY (`invID`)
) ENGINE = InnoDB AUTO_INCREMENT = 233 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: invoices
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `invoices` (
  `invoiceID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(320) DEFAULT 'N/A',
  `Sender` int(11) DEFAULT -1,
  `Faction` int(11) DEFAULT 0,
  `Cost` int(11) DEFAULT 0,
  `Owner` int(11) DEFAULT -1,
  PRIMARY KEY (`invoiceID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: label_fivem
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `label_fivem` (
  `LabelID` int(11) NOT NULL,
  `LabelText` varchar(128) NOT NULL DEFAULT '-',
  `LabelX` float DEFAULT 0,
  `LabelY` float DEFAULT 0,
  `LabelZ` float DEFAULT 0,
  `LabelRX` float DEFAULT 0,
  `LabelRY` float DEFAULT 0,
  `LabelRZ` float DEFAULT 0,
  `LabelInterior` int(11) DEFAULT -1,
  `LabelWorld` int(11) DEFAULT -1,
  PRIMARY KEY (`LabelID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: ladang
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `ladang` (
  `id` int(11) NOT NULL,
  `kanabisX` float DEFAULT NULL,
  `kanabisY` float DEFAULT NULL,
  `kanabisZ` float DEFAULT NULL,
  `kanabisRX` float DEFAULT NULL,
  `kanabisRY` float DEFAULT NULL,
  `kanabisRZ` float DEFAULT NULL,
  `interior` int(11) DEFAULT 0,
  `world` int(11) DEFAULT 0,
  `kanabisTimer` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: loglogin
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `loglogin` (
  `no` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(40) NOT NULL DEFAULT 'None',
  `reg_id` int(11) NOT NULL DEFAULT 0,
  `password` varchar(40) NOT NULL DEFAULT 'None',
  `time` varchar(40) NOT NULL,
  PRIMARY KEY (`no`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: logpay
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `logpay` (
  `player` varchar(40) NOT NULL DEFAULT 'None',
  `playerid` int(11) NOT NULL DEFAULT 0,
  `toplayer` varchar(40) NOT NULL DEFAULT 'None',
  `toplayerid` int(11) NOT NULL DEFAULT 0,
  `ammount` int(11) NOT NULL DEFAULT 0,
  `time` bigint(20) NOT NULL
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: lumbung
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `lumbung` (
  `id` int(11) NOT NULL DEFAULT 0,
  `stock` int(11) NOT NULL DEFAULT 100,
  PRIMARY KEY (`id`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: objects
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `objects` (
  `ID` int(11) NOT NULL,
  `Model` int(11) DEFAULT NULL,
  `ObjectX` float DEFAULT NULL,
  `ObjectY` float DEFAULT NULL,
  `ObjectZ` float DEFAULT NULL,
  `ObjectRX` float DEFAULT NULL,
  `ObjectRY` float DEFAULT NULL,
  `ObjectRZ` float DEFAULT NULL,
  `ObjectInterior` int(11) DEFAULT 0,
  `ObjectWorld` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: objecttext
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `objecttext` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Text` varchar(128) NOT NULL DEFAULT 'Text',
  `PosX` float DEFAULT 0,
  `PosY` float DEFAULT 0,
  `PosZ` float DEFAULT 0,
  `posRX` float DEFAULT 0,
  `posRY` float DEFAULT 0,
  `posRZ` float DEFAULT 0,
  `Vw` int(11) DEFAULT 0,
  `Int` int(11) DEFAULT 0,
  `FontColor` int(11) DEFAULT -1,
  `BackColor` int(11) DEFAULT -1,
  `FontSize` int(11) DEFAULT 100,
  `FontNames` varchar(24) NOT NULL DEFAULT 'Arial',
  `Model` int(11) DEFAULT 18244,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: pasar
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `pasar` (
  `id` int(11) NOT NULL,
  `posx` float DEFAULT 0,
  `posy` float DEFAULT 0,
  `posz` float DEFAULT 0,
  `type` int(11) DEFAULT 0,
  `interior` int(11) DEFAULT 0,
  `world` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: pemerintah_brankas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `pemerintah_brankas` (
  `PID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: player_bans
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `player_bans` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(24) DEFAULT 'None',
  `ip` varchar(24) DEFAULT 'None',
  `longip` int(11) DEFAULT 0,
  `ban_expire` bigint(20) DEFAULT 0,
  `ban_date` bigint(20) DEFAULT 0,
  `last_activity_timestamp` bigint(20) DEFAULT 0,
  `admin` varchar(40) DEFAULT 'Server',
  `reason` varchar(128) DEFAULT 'None',
  PRIMARY KEY (`id`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: player_characters
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `player_characters` (
  `pID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Char_RegisterDate` varchar(30) DEFAULT '',
  `Char_LastLogin` varchar(30) DEFAULT '',
  `Char_Name` varchar(24) DEFAULT '',
  `Char_AdminName` varchar(24) DEFAULT 'None',
  `Char_AdminRankName` varchar(64) DEFAULT 'NULL',
  `Char_AdminPoint` int(11) unsigned DEFAULT 0,
  `Char_IP` varchar(24) DEFAULT '',
  `Char_OnlineTimer` int(10) unsigned DEFAULT 0,
  `Char_TheStars` tinyint(3) unsigned DEFAULT 0,
  `Char_TheStarsTime` bigint(20) unsigned DEFAULT 0,
  `Char_Admin` tinyint(3) unsigned DEFAULT 0,
  `Char_AdminToggle` tinyint(3) unsigned DEFAULT 1,
  `Char_Spy` int(11) unsigned DEFAULT 0,
  `Char_Level` int(10) unsigned DEFAULT 1,
  `Char_LevelUp` int(10) unsigned DEFAULT 0,
  `Char_Vip` tinyint(3) unsigned DEFAULT 0,
  `Char_VipTime` bigint(20) unsigned DEFAULT 0,
  `Char_VipName` varchar(256) DEFAULT '-',
  `Char_ClaimSP` int(11) DEFAULT 0,
  `Char_Money` int(11) DEFAULT 0,
  `Char_RedMoney` int(11) DEFAULT 0,
  `Char_BankMoney` int(11) DEFAULT 0,
  `Char_Gopay` int(11) DEFAULT 0,
  `Char_BankRek` mediumint(8) unsigned DEFAULT 0,
  `Char_BankPin` int(10) unsigned DEFAULT 0,
  `Char_PhoneNum` varchar(50) DEFAULT '-',
  `Char_PhoneOff` int(11) DEFAULT 1,
  `Char_PhoneBattery` int(11) DEFAULT 100,
  `Char_Hours` int(10) unsigned DEFAULT 0,
  `Char_Minutes` int(10) unsigned DEFAULT 0,
  `Char_Seconds` int(10) unsigned DEFAULT 0,
  `Char_Payday` int(10) unsigned DEFAULT 0,
  `Char_Skin` smallint(5) unsigned DEFAULT 0,
  `Char_Gender` tinyint(3) unsigned DEFAULT 0,
  `Char_Age` varchar(30) DEFAULT '',
  `Char_Origin` varchar(128) DEFAULT 'None',
  `Char_BodyHeight` mediumint(9) DEFAULT 0,
  `Char_BodyWeight` mediumint(9) DEFAULT 0,
  `Char_InDoor` mediumint(9) DEFAULT -1,
  `Char_InHouse` mediumint(9) DEFAULT -1,
  `Char_InRusun` mediumint(9) DEFAULT -1,
  `Char_InBiz` mediumint(9) DEFAULT -1,
  `Char_InFamily` mediumint(9) DEFAULT -1,
  `Char_PosX` float DEFAULT 0,
  `Char_PosY` float DEFAULT 0,
  `Char_PosZ` float DEFAULT 0,
  `Char_PosA` float DEFAULT 0,
  `Char_IntID` int(10) unsigned DEFAULT 0,
  `Char_WID` int(10) unsigned DEFAULT 0,
  `Char_Health` float DEFAULT 100,
  `Char_Armour` float DEFAULT 0,
  `Char_Hunger` int(11) DEFAULT 100,
  `Char_Thirst` int(11) DEFAULT 100,
  `Char_Stress` int(11) DEFAULT 100,
  `Char_KnockDown` tinyint(3) unsigned DEFAULT 0,
  `Char_KnockTime` int(11) DEFAULT 0,
  `Char_Faction` tinyint(3) unsigned DEFAULT 0,
  `Char_FactionRank` tinyint(3) unsigned DEFAULT 0,
  `Char_Family` tinyint(4) DEFAULT -1,
  `Char_FamilyRank` tinyint(3) unsigned DEFAULT 0,
  `Char_Jail` int(10) unsigned DEFAULT 0,
  `Char_JailTime` int(10) unsigned DEFAULT 0,
  `Char_JailReason` varchar(126) DEFAULT 'None',
  `Char_JailBy` varchar(64) DEFAULT 'Server',
  `Char_Arrest` int(11) DEFAULT 0,
  `Char_ArrestTime` int(10) DEFAULT 0,
  `Char_Uniform` int(11) DEFAULT 0,
  `Char_UsingUniform` int(11) DEFAULT 0,
  `Char_AskTime` int(10) unsigned DEFAULT 0,
  `Char_Warn` tinyint(3) unsigned DEFAULT 0,
  `Char_Job` tinyint(3) unsigned DEFAULT 0,
  `Char_JobExitTime` int(10) unsigned DEFAULT 0,
  `Char_MowerTime` int(10) unsigned DEFAULT 0,
  `Char_Helmet` tinyint(3) unsigned DEFAULT 0,
  `Char_TogPM` tinyint(3) unsigned DEFAULT 0,
  `Char_TogGlobal` tinyint(3) unsigned DEFAULT 1,
  `Char_Render` float unsigned DEFAULT 0,
  `Char_RenderValue` int(10) unsigned DEFAULT 0,
  `Char_XmasGift` bigint(20) unsigned DEFAULT 0,
  `Char_SKWB` int(10) unsigned DEFAULT 0,
  `Char_SKWBTime` bigint(20) unsigned DEFAULT 0,
  `Char_CallRingtone` varchar(128) DEFAULT 'None',
  `Char_NotifStyle` tinyint(4) DEFAULT 1,
  `Char_AirplaneMode` tinyint(4) DEFAULT 1,
  `Char_HUDMode` tinyint(4) DEFAULT 1,
  `Char_HudColor` int(11) DEFAULT -92245249,
  `Char_UrineTime` bigint(20) DEFAULT 0,
  `Char_Online` tinyint(4) DEFAULT 0,
  `Char_VotePilkada` tinyint(4) DEFAULT 0,
  `Char_Boombox` tinyint(4) DEFAULT 0,
  `Char_Streamer` tinyint(4) DEFAULT NULL,
  `Gun1` int(10) unsigned DEFAULT 0,
  `Gun2` int(10) unsigned DEFAULT 0,
  `Gun3` int(10) unsigned DEFAULT 0,
  `Gun4` int(10) unsigned DEFAULT 0,
  `Gun5` int(10) unsigned DEFAULT 0,
  `Gun6` int(10) unsigned DEFAULT 0,
  `Gun7` int(10) unsigned DEFAULT 0,
  `Gun8` int(10) unsigned DEFAULT 0,
  `Gun9` int(10) unsigned DEFAULT 0,
  `Gun10` int(10) unsigned DEFAULT 0,
  `Gun11` int(10) unsigned DEFAULT 0,
  `Gun12` int(10) unsigned DEFAULT 0,
  `Gun13` int(10) unsigned DEFAULT 0,
  `Ammo1` int(10) unsigned DEFAULT 0,
  `Ammo2` int(10) unsigned DEFAULT 0,
  `Ammo3` int(10) unsigned DEFAULT 0,
  `Ammo4` int(10) unsigned DEFAULT 0,
  `Ammo5` int(10) unsigned DEFAULT 0,
  `Ammo6` int(10) unsigned DEFAULT 0,
  `Ammo7` int(10) unsigned DEFAULT 0,
  `Ammo8` int(10) unsigned DEFAULT 0,
  `Ammo9` int(10) unsigned DEFAULT 0,
  `Ammo10` int(10) unsigned DEFAULT 0,
  `Ammo11` int(10) unsigned DEFAULT 0,
  `Ammo12` int(10) unsigned DEFAULT 0,
  `Ammo13` int(10) unsigned DEFAULT 0,
  `Char_Head` int(11) DEFAULT 0,
  `Char_Stomach` int(11) DEFAULT 0,
  `Char_LeftArm` int(11) DEFAULT 0,
  `Char_RightArm` int(11) DEFAULT 0,
  `Char_LeftFoot` int(11) DEFAULT 0,
  `Char_RightFoot` int(11) DEFAULT 0,
  `Char_DCTime` bigint(20) DEFAULT 0,
  `Char_BackpackWeight` float(20, 3) DEFAULT 0.000,
  `Char_HasGudangID` int(11) DEFAULT -1,
  `Char_HasRusunID` int(11) DEFAULT -1,
  `Char_GudangRentTime` bigint(20) unsigned DEFAULT 0,
  `Char_MaskID` int(11) DEFAULT 0,
  `Char_OnDuty` tinyint(3) unsigned DEFAULT 0,
  `Char_DutyPD` tinyint(3) unsigned DEFAULT 0,
  `Char_DutyPemerintah` tinyint(3) unsigned DEFAULT 0,
  `Char_DutyEms` tinyint(3) unsigned DEFAULT 0,
  `Char_DutyTrans` tinyint(3) unsigned DEFAULT 0,
  `Char_DutyPedagang` tinyint(3) unsigned DEFAULT 0,
  `Char_DutyBengkel` tinyint(3) unsigned DEFAULT 0,
  `Char_SimA` int(11) DEFAULT 0,
  `Char_SimATime` bigint(20) DEFAULT 0,
  `Char_SimB` int(11) DEFAULT 0,
  `Char_SimBTime` bigint(20) DEFAULT 0,
  `Char_SimC` int(11) DEFAULT 0,
  `Char_SimCTime` bigint(20) DEFAULT 0,
  `Char_WeaponLic` int(11) DEFAULT 0,
  `Char_WeaponLicTime` bigint(20) DEFAULT 0,
  `Char_HuntingLic` int(11) DEFAULT 0,
  `Char_HuntingLicTime` bigint(20) DEFAULT 0,
  `Char_Earphone` int(11) DEFAULT 0,
  `Char_Radio` int(11) DEFAULT 0,
  `Char_Ktp` tinyint(4) DEFAULT 0,
  `Char_KtpTime` int(11) DEFAULT 0,
  `Char_DownloadWhatsapp` tinyint(4) DEFAULT 0,
  `Char_DownloadGojek` tinyint(4) DEFAULT 0,
  `Char_DownloadSpotify` tinyint(4) DEFAULT 0,
  `Char_DownloadTwitter` tinyint(4) DEFAULT 0,
  `Char_Kompensasi` int(11) DEFAULT 0,
  `Char_AdminHide` int(11) DEFAULT 0,
  `Char_RusunStorage` float DEFAULT 0,
  `Char_GudangStorage` float DEFAULT 0,
  `Char_OwnedHouse` int(11) DEFAULT -1,
  `Char_FriendHouse` int(11) DEFAULT -1,
  `Char_TogAutoEngine` int(11) DEFAULT 0,
  `Char_SKS` int(11) DEFAULT 0,
  `Char_SKSTime` bigint(20) unsigned DEFAULT 0,
  `Char_SKSNameDoc` varchar(128) DEFAULT 'None',
  `Char_SKSRankDoc` varchar(128) DEFAULT 'None',
  `Char_SKSReason` varchar(128) DEFAULT 'None',
  `Char_SKCK` int(11) DEFAULT 0,
  `Char_SKCKTime` bigint(20) DEFAULT 0,
  `Char_SKCKNamePol` varchar(128) DEFAULT 'None',
  `Char_SKCKRankPol` varchar(128) DEFAULT 'None',
  `Char_SKCKReason` varchar(128) DEFAULT 'None',
  `Char_BPJS` int(11) DEFAULT 0,
  `Char_BPJSTime` bigint(20) DEFAULT 0,
  `Char_BPJSLevel` varchar(128) DEFAULT 'None',
  `Char_Twitter` int(12) DEFAULT 0,
  `Char_TwitterName` varchar(128) DEFAULT 'None',
  `Char_TwitterPassword` varchar(128) DEFAULT '',
  `Char_DelayTrashmaster` int(11) DEFAULT 0,
  `Char_SweeperDelay` int(11) DEFAULT 0,
  `Char_DeliveryDelay` int(11) DEFAULT 0,
  `Char_ForkliftDelay` int(11) DEFAULT 0,
  `Char_BusDelay` int(11) DEFAULT 0,
  `Char_UCP` varchar(22) DEFAULT NULL,
  PRIMARY KEY (`pID`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 32 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: player_factionvehicle
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `player_factionvehicle` (
  `vID` int(11) NOT NULL AUTO_INCREMENT,
  `PFVeh_OwnerID` int(11) DEFAULT -1,
  `PFVeh_ModelID` int(11) DEFAULT 0,
  `PFVeh_PosX` float DEFAULT 0,
  `PFVeh_PosY` float DEFAULT 0,
  `PFVeh_PosZ` float DEFAULT 0,
  `PFVeh_PosA` float DEFAULT 0,
  `PFVeh_Health` float DEFAULT 0,
  `PFVeh_Fuel` int(11) DEFAULT 0,
  `PFVeh_Interior` int(11) DEFAULT 0,
  `PFVeh_World` int(11) DEFAULT 0,
  `PFVeh_Damage0` int(11) DEFAULT 0,
  `PFVeh_Damage1` int(11) DEFAULT 0,
  `PFVeh_Damage2` int(11) DEFAULT 0,
  `PFVeh_Damage3` int(11) DEFAULT 0,
  `PFVeh_Color1` int(11) DEFAULT 0,
  `PFVeh_Color2` int(11) DEFAULT 0,
  `PFVeh_Faction` int(11) DEFAULT 0,
  `PFVeh_DCTime` int(11) DEFAULT 0,
  PRIMARY KEY (`vID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: player_gudang
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `player_gudang` (
  `ID` int(11) DEFAULT 0,
  `itemID` int(11) NOT NULL AUTO_INCREMENT,
  `itemName` varchar(32) DEFAULT NULL,
  `itemModel` int(11) DEFAULT 0,
  `itemQuantity` int(11) DEFAULT 0,
  PRIMARY KEY (`itemID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: player_housestorage
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `player_housestorage` (
  `ID` int(11) DEFAULT 0,
  `hsItemID` int(11) NOT NULL AUTO_INCREMENT,
  `hsItemName` varchar(32) DEFAULT NULL,
  `hsItemModel` int(11) DEFAULT 0,
  `hsItemQuantity` int(11) DEFAULT 0,
  PRIMARY KEY (`hsItemID`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: player_rusunstorage
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `player_rusunstorage` (
  `ID` int(11) DEFAULT 0,
  `rsItemID` int(11) NOT NULL AUTO_INCREMENT,
  `rsItemName` varchar(32) DEFAULT NULL,
  `rsItemModel` int(11) DEFAULT 0,
  `rsItemQuantity` int(11) DEFAULT 0,
  PRIMARY KEY (`rsItemID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: player_vehicles
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `player_vehicles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PVeh_OwnerID` int(11) DEFAULT -1,
  `PVeh_ModelID` int(11) DEFAULT 0,
  `PVeh_Color1` int(11) DEFAULT 0,
  `PVeh_Color2` int(11) DEFAULT 0,
  `PVeh_Paintjob` int(11) DEFAULT -1,
  `PVeh_Neon` int(11) DEFAULT 0,
  `PVeh_Locked` int(11) DEFAULT 0,
  `PVeh_Plate` varchar(50) NOT NULL DEFAULT 'None',
  `PVeh_PlateTime` bigint(20) DEFAULT 0,
  `PVeh_PlateOwned` int(11) DEFAULT 0,
  `PVeh_Price` int(11) DEFAULT 200000,
  `PVeh_Health` float DEFAULT 1000,
  `PVeh_Fuel` int(11) DEFAULT 100,
  `PVeh_PosX` float DEFAULT 0,
  `PVeh_PosY` float DEFAULT 0,
  `PVeh_PosZ` float DEFAULT 0,
  `PVeh_PosA` float DEFAULT 0,
  `PVeh_Interior` int(11) DEFAULT 0,
  `PVeh_World` int(11) DEFAULT 0,
  `PVeh_Damage0` int(11) DEFAULT 0,
  `PVeh_Damage1` int(11) DEFAULT 0,
  `PVeh_Damage2` int(11) DEFAULT 0,
  `PVeh_Damage3` int(11) DEFAULT 0,
  `PVeh_Mod0` int(11) DEFAULT 0,
  `PVeh_Mod1` int(11) DEFAULT 0,
  `PVeh_Mod2` int(11) DEFAULT 0,
  `PVeh_Mod3` int(11) DEFAULT 0,
  `PVeh_Mod4` int(11) DEFAULT 0,
  `PVeh_Mod5` int(11) DEFAULT 0,
  `PVeh_Mod6` int(11) DEFAULT 0,
  `PVeh_Mod7` int(11) DEFAULT 0,
  `PVeh_Mod8` int(11) DEFAULT 0,
  `PVeh_Mod9` int(11) DEFAULT 0,
  `PVeh_Mod10` int(11) DEFAULT 0,
  `PVeh_Mod11` int(11) DEFAULT 0,
  `PVeh_Mod12` int(11) DEFAULT 0,
  `PVeh_Mod13` int(11) DEFAULT 0,
  `PVeh_Mod14` int(11) DEFAULT 0,
  `PVeh_Mod15` int(11) DEFAULT 0,
  `PVeh_Mod16` int(11) DEFAULT 0,
  `PVeh_LockTire` int(11) DEFAULT 0,
  `PVeh_EngineUpgrade` int(11) DEFAULT 0,
  `PVeh_BodyUpgrade` int(11) DEFAULT 0,
  `PVeh_BodyRepair` float DEFAULT 0,
  `PVeh_Weapon1` int(11) DEFAULT 0,
  `PVeh_Weapon2` int(11) DEFAULT 0,
  `PVeh_Weapon3` int(11) DEFAULT 0,
  `PVeh_Ammo1` int(11) DEFAULT 0,
  `PVeh_Ammo2` int(11) DEFAULT 0,
  `PVeh_Ammo3` int(11) DEFAULT 0,
  `PVeh_Rental` int(11) DEFAULT -1,
  `PVeh_RentTime` bigint(20) DEFAULT 0,
  `PVeh_Parked` int(11) DEFAULT -1,
  `PVeh_Broken` tinyint(1) DEFAULT 0,
  `PVeh_Insuranced` int(11) DEFAULT 0,
  `PVeh_Faction` int(11) DEFAULT 0,
  `PVeh_Donation` int(11) DEFAULT 0,
  `PVeh_DCTime` bigint(20) DEFAULT 0,
  `PVeh_Impounded` int(11) DEFAULT 0,
  `PVeh_ImpoundedTime` bigint(20) DEFAULT 0,
  `PVeh_ImpoundedPrice` int(11) DEFAULT 0,
  `PVeh_ImpoundedReason` varchar(128) DEFAULT '-',
  `PVeh_Housed` int(11) DEFAULT -1,
  `PVeh_Helipad` int(11) DEFAULT -1,
  `PVeh_Families` int(11) DEFAULT -1,
  `PVeh_FactionGarage` int(11) DEFAULT -1,
  `PVeh_Capacity` float DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 31 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: playerlogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `playerlogs` (
  `Name` varchar(50) DEFAULT NULL,
  `UCP` varchar(50) DEFAULT NULL,
  `Activity` varchar(320) DEFAULT NULL,
  `Value` int(11) DEFAULT 0,
  `Time` varchar(320) DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: playerucp
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `playerucp` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `ucp` varchar(22) DEFAULT NULL,
  `verifycode` int(11) DEFAULT 0,
  `DiscordID` varchar(50) DEFAULT '',
  `password` varchar(64) DEFAULT '',
  `salt` varchar(16) DEFAULT '',
  `extrac` int(11) DEFAULT 0,
  `reedem` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB AUTO_INCREMENT = 37 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: polisi_brankas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `polisi_brankas` (
  `PID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: public_garage
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `public_garage` (
  `pgID` int(11) NOT NULL,
  `pgName` varchar(64) DEFAULT 'N/A',
  `pgPosX` float DEFAULT 0,
  `pgPosY` float DEFAULT 0,
  `pgPosZ` float DEFAULT 0,
  `pgSpawnX` float DEFAULT 0,
  `pgSpawnY` float DEFAULT 0,
  `pgSpawnZ` float DEFAULT 0,
  `pgSpawnA` float DEFAULT 0,
  `pgInterior` int(11) NOT NULL DEFAULT 0,
  `pgWorld` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`pgID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: reports
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `reports` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Reporter` varchar(24) NOT NULL,
  `Reason` varchar(200) NOT NULL,
  `Date` varchar(30) NOT NULL,
  `Accepted` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: robbery
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `robbery` (
  `RobberyID` int(11) DEFAULT NULL,
  `RobberyX` float DEFAULT 0,
  `RobberyY` float DEFAULT 0,
  `RobberyZ` float DEFAULT 0,
  `RobberyRX` float DEFAULT 0,
  `RobberyRY` float DEFAULT 0,
  `RobberyRZ` float DEFAULT 0,
  `RobberyInterior` int(11) DEFAULT 0,
  `RobberyWorld` int(11) DEFAULT 0
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: slotmachine
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `slotmachine` (
  `ID` int(11) NOT NULL,
  `PosX` float DEFAULT NULL,
  `PosY` float DEFAULT NULL,
  `PosZ` float DEFAULT NULL,
  `RotX` float DEFAULT NULL,
  `RotY` float DEFAULT NULL,
  `RotZ` float DEFAULT NULL,
  `Interior` int(11) DEFAULT NULL,
  `World` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: socket
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `socket` (
  `SocketID` int(11) DEFAULT NULL,
  `SocketX` float DEFAULT NULL,
  `SocketY` float DEFAULT NULL,
  `SocketZ` float DEFAULT NULL,
  `SocketA` float DEFAULT NULL,
  `Interior` int(11) DEFAULT NULL,
  `World` int(11) DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: speedcameras
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `speedcameras` (
  `speedID` int(12) NOT NULL AUTO_INCREMENT,
  `speedRange` float DEFAULT 0,
  `speedLimit` float DEFAULT 0,
  `speedX` float DEFAULT 0,
  `speedY` float DEFAULT 0,
  `speedZ` float DEFAULT 0,
  `speedAngle` float DEFAULT 0,
  PRIMARY KEY (`speedID`)
) ENGINE = InnoDB AUTO_INCREMENT = 29 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: stuffs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `stuffs` (
  `ID` int(11) DEFAULT 0,
  `policemoneyvault` int(11) DEFAULT 0,
  `pemerintahmoneyvault` int(11) DEFAULT 0,
  `emsmoneyvault` int(11) DEFAULT 0,
  `bengkelmoneyvault` int(11) DEFAULT 0,
  `restomoneyvault` int(11) DEFAULT 0,
  `gojekmoneyvault` int(11) DEFAULT 0,
  `transmoneyvault` int(11) DEFAULT 0,
  `globaltime_rusun` bigint(20) DEFAULT 0,
  `ShowroomStock` int(11) DEFAULT 0,
  `CraftingPassword` varchar(128) DEFAULT 'N/A'
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: tags
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `tags` (
  `tagId` int(11) NOT NULL AUTO_INCREMENT,
  `tagText` varchar(64) DEFAULT NULL,
  `tagFont` varchar(24) DEFAULT NULL,
  `tagCreated` varchar(24) DEFAULT NULL,
  `tagColor` int(10) unsigned DEFAULT NULL,
  `tagFontsize` int(10) unsigned DEFAULT NULL,
  `tagBold` int(10) unsigned DEFAULT NULL,
  `tagOwner` int(10) unsigned DEFAULT NULL,
  `tagPosx` float DEFAULT NULL,
  `tagPosy` float DEFAULT NULL,
  `tagPosz` float DEFAULT NULL,
  `tagRotx` float DEFAULT NULL,
  `tagRoty` float DEFAULT NULL,
  `tagRotz` float DEFAULT NULL,
  `tagExpired` int(11) DEFAULT 0,
  PRIMARY KEY (`tagId`)
) ENGINE = InnoDB AUTO_INCREMENT = 2295 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: toys
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `toys` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Owner` varchar(40) DEFAULT '',
  `Slot0_Model` int(11) DEFAULT 0,
  `Slot0_Bone` int(11) DEFAULT 0,
  `Slot0_Status` int(11) DEFAULT 0,
  `Slot0_XPos` float DEFAULT 0,
  `Slot0_YPos` float DEFAULT 0,
  `Slot0_ZPos` float DEFAULT 0,
  `Slot0_XRot` float DEFAULT 0,
  `Slot0_YRot` float DEFAULT 0,
  `Slot0_ZRot` float DEFAULT 0,
  `Slot0_XScale` float DEFAULT 0,
  `Slot0_YScale` float DEFAULT 0,
  `Slot0_ZScale` float DEFAULT 0,
  `Slot1_Model` int(11) DEFAULT 0,
  `Slot1_Bone` int(11) DEFAULT 0,
  `Slot1_Status` int(11) DEFAULT 0,
  `Slot1_XPos` float DEFAULT 0,
  `Slot1_YPos` float DEFAULT 0,
  `Slot1_ZPos` float DEFAULT 0,
  `Slot1_XRot` float DEFAULT 0,
  `Slot1_YRot` float DEFAULT 0,
  `Slot1_ZRot` float DEFAULT 0,
  `Slot1_XScale` float DEFAULT 0,
  `Slot1_YScale` float DEFAULT 0,
  `Slot1_ZScale` float DEFAULT 0,
  `Slot2_Model` int(11) DEFAULT 0,
  `Slot2_Bone` int(11) DEFAULT 0,
  `Slot2_Status` int(11) DEFAULT 0,
  `Slot2_XPos` float DEFAULT 0,
  `Slot2_YPos` float DEFAULT 0,
  `Slot2_ZPos` float DEFAULT 0,
  `Slot2_XRot` float DEFAULT 0,
  `Slot2_YRot` float DEFAULT 0,
  `Slot2_ZRot` float DEFAULT 0,
  `Slot2_XScale` float DEFAULT 0,
  `Slot2_YScale` float DEFAULT 0,
  `Slot2_ZScale` float DEFAULT 0,
  `Slot3_Model` int(11) DEFAULT 0,
  `Slot3_Bone` int(11) DEFAULT 0,
  `Slot3_Status` int(11) DEFAULT 0,
  `Slot3_XPos` float DEFAULT 0,
  `Slot3_YPos` float DEFAULT 0,
  `Slot3_ZPos` float DEFAULT 0,
  `Slot3_XRot` float DEFAULT 0,
  `Slot3_YRot` float DEFAULT 0,
  `Slot3_ZRot` float DEFAULT 0,
  `Slot3_XScale` float DEFAULT 0,
  `Slot3_YScale` float DEFAULT 0,
  `Slot3_ZScale` float DEFAULT 0,
  PRIMARY KEY (`Id`)
) ENGINE = MyISAM AUTO_INCREMENT = 4 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: trans_brankas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `trans_brankas` (
  `PID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB AUTO_INCREMENT = 1086 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: transferlogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `transferlogs` (
  `pID` int(11) NOT NULL,
  `Type` int(11) NOT NULL,
  `Value` int(11) NOT NULL,
  `TargetSender` varchar(32) NOT NULL DEFAULT '',
  `Date` varchar(64) NOT NULL DEFAULT ''
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: trash
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `trash` (
  `ID` int(11) NOT NULL,
  `Model` int(11) DEFAULT 0,
  `Cooldown` int(11) DEFAULT 0,
  `Interior` int(11) DEFAULT 0,
  `World` int(11) DEFAULT 0,
  `PosX` float DEFAULT 0,
  `PosY` float DEFAULT 0,
  `PosZ` float DEFAULT 0,
  `RotX` float DEFAULT 0,
  `RotY` float DEFAULT 0,
  `RotZ` float DEFAULT 0,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: tweetlogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `tweetlogs` (
  `Name` varchar(32) DEFAULT 'None',
  `UCP` varchar(64) DEFAULT 'None',
  `Text` varchar(128) DEFAULT 'None',
  `Time` varchar(255) DEFAULT 'None'
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: tweets
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `tweets` (
  `ID` int(11) DEFAULT 1,
  `TwitterFrom` varchar(64) NOT NULL DEFAULT '-',
  `TwitterDate` varchar(64) DEFAULT '-',
  `TwitterText` varchar(128) DEFAULT '-'
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: uranium
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `uranium` (
  `ID` int(11) NOT NULL,
  `UraniumX` float DEFAULT NULL,
  `UraniumY` float DEFAULT NULL,
  `UraniumZ` float DEFAULT NULL,
  `UraniumRX` float DEFAULT NULL,
  `UraniumRY` float DEFAULT NULL,
  `UraniumRZ` float DEFAULT NULL,
  `Interior` tinyint(4) DEFAULT 0,
  `World` tinyint(4) DEFAULT 0,
  `Timer` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: vehicle_bagasi
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `vehicle_bagasi` (
  `vID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: vehicle_object
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `vehicle_object` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `model` int(11) DEFAULT NULL,
  `toggle` int(11) DEFAULT 0,
  `color` varchar(24) DEFAULT NULL,
  `vehicle` int(11) DEFAULT NULL,
  `type` tinyint(4) DEFAULT NULL,
  `x` float DEFAULT NULL,
  `y` float DEFAULT NULL,
  `z` float DEFAULT NULL,
  `rx` float DEFAULT NULL,
  `ry` float DEFAULT NULL,
  `rz` float DEFAULT NULL,
  `text` varchar(32) DEFAULT 'Unknowns',
  `font` varchar(24) DEFAULT NULL,
  `fontcolor` int(11) DEFAULT NULL,
  `fontsize` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE = InnoDB AUTO_INCREMENT = 4 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: voucher
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `voucher` (
  `VoucherID` int(11) DEFAULT NULL,
  `VoucherCode` varchar(50) DEFAULT NULL,
  `VoucherFee` int(11) DEFAULT 0,
  `VoucherTime` int(11) DEFAULT 0
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: warninglogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `warninglogs` (
  `pID` int(11) DEFAULT -1,
  `WarnType` int(11) DEFAULT 0,
  `WarnTime` bigint(20) DEFAULT 0,
  `WarnSender` varchar(64) DEFAULT NULL,
  `WarnReason` varchar(64) DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: warrants
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `warrants` (
  `WarrantsID` int(11) NOT NULL AUTO_INCREMENT,
  `ID` int(11) NOT NULL DEFAULT -1,
  `Date` varchar(64) NOT NULL DEFAULT 'N/A',
  `Reason` varchar(128) NOT NULL DEFAULT 'N/A',
  `Issuer` varchar(64) NOT NULL DEFAULT 'N/A',
  PRIMARY KEY (`WarrantsID`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: warung
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `warung` (
  `ShopID` int(11) DEFAULT -1,
  `ShopX` float DEFAULT 0,
  `ShopY` float DEFAULT 0,
  `ShopZ` float DEFAULT 0,
  `ShopInterior` int(11) DEFAULT NULL,
  `ShopWorld` int(11) DEFAULT NULL,
  `ShopType` int(11) DEFAULT 0
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: weapon_factions
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `weapon_factions` (
  `Owner_ID` int(11) NOT NULL,
  `Slot` int(11) NOT NULL,
  `Weapon` int(11) DEFAULT 0,
  `Ammo` int(11) DEFAULT 0,
  PRIMARY KEY (`Owner_ID`, `Slot`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: weaponsettings
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `weaponsettings` (
  `Owner` int(11) NOT NULL,
  `WeaponID` tinyint(4) NOT NULL,
  `PosX` float DEFAULT -0.116,
  `PosY` float DEFAULT 0.189,
  `PosZ` float DEFAULT 0.088,
  `RotX` float DEFAULT 0,
  `RotY` float DEFAULT 44.5,
  `RotZ` float DEFAULT 0,
  `Bone` tinyint(4) DEFAULT 1,
  `Hidden` tinyint(4) DEFAULT 0,
  PRIMARY KEY (`Owner`, `WeaponID`),
  UNIQUE KEY `Owner` (`Owner`, `WeaponID`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: weeds
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `weeds` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Type` int(11) DEFAULT 0,
  `Time` int(11) DEFAULT 0,
  `PosX` float DEFAULT 0,
  `PosY` float DEFAULT 0,
  `PosZ` float DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB AUTO_INCREMENT = 85347 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: whatsapp_chats
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `whatsapp_chats` (
  `ID` int(11) DEFAULT NULL,
  `chatTimestamp` varchar(64) DEFAULT '-',
  `chatSender` varchar(64) DEFAULT '-',
  `chatMessage` varchar(128) DEFAULT '-',
  `SenderID` int(11) NOT NULL DEFAULT -1
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: yellowpages
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `yellowpages` (
  `ID` int(11) DEFAULT 1,
  `YellowDate` varchar(64) DEFAULT '-',
  `YellowFrom` varchar(64) DEFAULT '-',
  `YellowPhone` varchar(64) DEFAULT '-',
  `YellowText` varchar(128) DEFAULT '-'
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: actors
# ------------------------------------------------------------

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: actors
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `actors` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Skin` int(11) DEFAULT 1,
  `Anim` int(11) DEFAULT 0,
  `PosX` float DEFAULT 0,
  `PosY` float DEFAULT 0,
  `PosZ` float DEFAULT 0,
  `PosA` float DEFAULT 0,
  `Name` varchar(24) DEFAULT NULL,
  `World` int(11) DEFAULT 0,
  `Interior` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB AUTO_INCREMENT = 7 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: adminlogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `adminlogs` (
  `Name` varchar(64) DEFAULT 'N/A',
  `UCP` varchar(64) DEFAULT 'N/A',
  `Rank` varchar(64) DEFAULT 'N/A',
  `Activity` varchar(320) DEFAULT 'N/A',
  `Time` varchar(320) DEFAULT 'N/A'
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: arrestrecord
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `arrestrecord` (
  `ID` int(11) DEFAULT -1,
  `Date` varchar(64) DEFAULT NULL,
  `Reason` varchar(64) DEFAULT NULL,
  `Issuer` varchar(64) DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: atms
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `atms` (
  `id` int(11) NOT NULL,
  `posx` float DEFAULT NULL,
  `posy` float DEFAULT NULL,
  `posz` float DEFAULT NULL,
  `posrx` float DEFAULT NULL,
  `posry` float DEFAULT NULL,
  `posrz` float DEFAULT NULL,
  `interior` int(11) DEFAULT 0,
  `world` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: badside_brankas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `badside_brankas` (
  `ID` int(11) DEFAULT -1,
  `fItemID` int(11) NOT NULL AUTO_INCREMENT,
  `fItemName` varchar(32) DEFAULT NULL,
  `fItemModel` int(11) DEFAULT 0,
  `fItemQuantity` int(11) DEFAULT 0,
  PRIMARY KEY (`fItemID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: bengkel_brankas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `bengkel_brankas` (
  `PID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: bike_rentals
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `bike_rentals` (
  `RentID` int(11) NOT NULL DEFAULT -1,
  `RentalX` float DEFAULT 0,
  `RentalY` float DEFAULT 0,
  `RentalZ` float DEFAULT 0,
  `RentSpawnX` float DEFAULT 0,
  `RentSpawnY` float DEFAULT 0,
  `RentSpawnZ` float DEFAULT 0,
  `RentSpawnA` float DEFAULT 0,
  `RentType` int(11) DEFAULT 1,
  `RentTime` int(11) DEFAULT 0,
  `RentInterior` int(11) DEFAULT -1,
  `RentVW` int(11) DEFAULT -1,
  PRIMARY KEY (`RentID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: blacklist_players
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `blacklist_players` (
  `PID` int(11) DEFAULT -1,
  `PoliceIssuer` varchar(64) DEFAULT '',
  `PoliceIssuerRank` varchar(64) DEFAULT '',
  `PoliceReason` varchar(320) DEFAULT '',
  `PoliceDuration` int(11) DEFAULT 0,
  `PemerintahIssuer` varchar(64) DEFAULT '',
  `PemerintahIssuerRank` varchar(64) DEFAULT '',
  `PemerintahReason` varchar(320) DEFAULT '',
  `PemerintahDuration` int(11) DEFAULT 0,
  `EMSIssuer` varchar(64) DEFAULT '',
  `EMSIssuerRank` varchar(64) DEFAULT '',
  `EMSReason` varchar(320) DEFAULT '',
  `EMSDuration` int(11) DEFAULT 0,
  `BengkelIssuer` varchar(64) DEFAULT '',
  `BengkelIssuerRank` varchar(64) DEFAULT '',
  `BengkelReason` varchar(320) DEFAULT '',
  `BengkelDuration` int(11) DEFAULT 0,
  `PedagangIssuer` varchar(64) DEFAULT '',
  `PedagangIssuerRank` varchar(64) DEFAULT '',
  `PedagangReason` varchar(320) DEFAULT '',
  `PedagangDuration` int(11) DEFAULT 0
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: brankas_bengkel
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `brankas_bengkel` (
  `id` int(11) NOT NULL DEFAULT 0,
  `RepairKit` int(11) DEFAULT 0,
  `ToolsKit` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: brankas_ems
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `brankas_ems` (
  `id` int(11) NOT NULL DEFAULT 0,
  `moneysamd` int(11) DEFAULT 0,
  `medkit` int(11) DEFAULT 0,
  `pillstress` int(11) DEFAULT 0,
  `bandage` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: brankas_gojek
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `brankas_gojek` (
  `id` int(11) NOT NULL DEFAULT 0,
  `moneygojek` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: brankas_lounges
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `brankas_lounges` (
  `id` int(11) NOT NULL DEFAULT 0,
  `sambal` bigint(20) DEFAULT 0,
  `beras` bigint(20) DEFAULT 0,
  `gula` bigint(20) DEFAULT 0,
  `garam` bigint(20) DEFAULT 0,
  `ikan` bigint(20) DEFAULT 0,
  `ayamfillet` bigint(20) DEFAULT 0,
  `susuolahan` bigint(20) DEFAULT 0,
  `airmineral` bigint(20) DEFAULT 0,
  `nasigoreng` bigint(20) DEFAULT 0,
  `bakso` bigint(20) DEFAULT 0,
  `nasipecel` bigint(20) DEFAULT 0,
  `buburpedas` bigint(20) DEFAULT 0,
  `susufresh` bigint(20) DEFAULT 0,
  `esteh` bigint(20) DEFAULT 0,
  `kopikenangan` bigint(20) DEFAULT 0,
  `cochomatcha` bigint(20) DEFAULT 0,
  `moneypedagang` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: brankas_police
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `brankas_police` (
  `id` int(11) DEFAULT 0,
  `sapdmoney` int(11) DEFAULT 0
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: bulletin
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `bulletin` (
  `ID` int(11) DEFAULT NULL,
  `Date` varchar(64) DEFAULT 'N/A',
  `Text` varchar(128) DEFAULT 'N/A',
  `Issuer` varchar(24) DEFAULT 'N/A',
  `Suspect` varchar(24) DEFAULT 'N/A'
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: business
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `business` (
  `ID` int(11) NOT NULL,
  `Owner` varchar(64) DEFAULT NULL,
  `Name` varchar(128) DEFAULT NULL,
  `Money` int(11) DEFAULT NULL,
  `Type` int(11) DEFAULT NULL,
  `Stock` int(11) DEFAULT NULL,
  `Price0` int(11) DEFAULT NULL,
  `Price1` int(11) DEFAULT NULL,
  `Price2` int(11) DEFAULT NULL,
  `Price3` int(11) DEFAULT NULL,
  `Price4` int(11) DEFAULT NULL,
  `Price5` int(11) DEFAULT NULL,
  `Price6` int(11) DEFAULT NULL,
  `Price7` int(11) DEFAULT NULL,
  `Price8` int(11) DEFAULT NULL,
  `Price9` int(11) DEFAULT NULL,
  `Price10` int(11) DEFAULT NULL,
  `World` int(11) DEFAULT NULL,
  `Interior` int(11) DEFAULT NULL,
  `pointX` float DEFAULT NULL,
  `pointY` float DEFAULT NULL,
  `pointZ` float DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: buttons
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `buttons` (
  `ID` int(11) NOT NULL,
  `Faction` int(11) DEFAULT 0,
  `Faction2` int(11) DEFAULT 0,
  `Family` int(11) DEFAULT -1,
  `Owner` int(11) DEFAULT -1,
  `DoorModel` int(11) DEFAULT 0,
  `World` int(11) DEFAULT 0,
  `Interior` int(11) DEFAULT 0,
  `Speed` float DEFAULT 0,
  `ButtonX` float DEFAULT 0,
  `ButtonY` float DEFAULT 0,
  `ButtonZ` float DEFAULT 0,
  `ButtonRX` float DEFAULT 0,
  `ButtonRY` float DEFAULT 0,
  `ButtonRZ` float DEFAULT 0,
  `DoorCX` float DEFAULT 0,
  `DoorCY` float DEFAULT 0,
  `DoorCZ` float DEFAULT 0,
  `DoorCRX` float DEFAULT 0,
  `DoorCRY` float DEFAULT 0,
  `DoorCRZ` float DEFAULT 0,
  `DoorOX` float DEFAULT 0,
  `DoorOY` float DEFAULT 0,
  `DoorOZ` float DEFAULT 0,
  `DoorORX` float DEFAULT 0,
  `DoorORY` float DEFAULT 0,
  `DoorORZ` float DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: capres
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `capres` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Capres` varchar(50) DEFAULT NULL,
  `Cawapres` varchar(50) DEFAULT NULL,
  `Suara` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB AUTO_INCREMENT = 5 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: charges
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `charges` (
  `ChargesID` int(11) NOT NULL AUTO_INCREMENT,
  `ID` int(11) NOT NULL DEFAULT -1,
  `Date` varchar(64) NOT NULL DEFAULT 'N/A',
  `Description` varchar(128) NOT NULL DEFAULT 'N/A',
  `Issuer` varchar(64) NOT NULL DEFAULT 'N/A',
  `StatusActived` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ChargesID`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: clothes_wardrobe
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `clothes_wardrobe` (
  `IDs` int(11) DEFAULT -1,
  `clothesName` varchar(64) NOT NULL DEFAULT 'N/A',
  `clothesModel` int(11) DEFAULT 0,
  `acc0_model` int(11) DEFAULT 0,
  `acc0_bone` int(11) DEFAULT 0,
  `acc0_posX` float DEFAULT 0,
  `acc0_posY` float DEFAULT 0,
  `acc0_posZ` float DEFAULT 0,
  `acc0_posRX` float DEFAULT 0,
  `acc0_posRY` float DEFAULT 0,
  `acc0_posRZ` float DEFAULT 0,
  `acc0_posSX` float DEFAULT 0,
  `acc0_posSY` float DEFAULT 0,
  `acc0_posSZ` float DEFAULT 0,
  `acc1_model` int(11) DEFAULT 0,
  `acc1_bone` int(11) DEFAULT 0,
  `acc1_posX` float DEFAULT 0,
  `acc1_posY` float DEFAULT 0,
  `acc1_posZ` float DEFAULT 0,
  `acc1_posRX` float DEFAULT 0,
  `acc1_posRY` float DEFAULT 0,
  `acc1_posRZ` float DEFAULT 0,
  `acc1_posSX` float DEFAULT 0,
  `acc1_posSY` float DEFAULT 0,
  `acc1_posSZ` float DEFAULT 0,
  `acc2_model` int(11) DEFAULT 0,
  `acc2_bone` int(11) DEFAULT 0,
  `acc2_posX` float DEFAULT 0,
  `acc2_posY` float DEFAULT 0,
  `acc2_posZ` float DEFAULT 0,
  `acc2_posRX` float DEFAULT 0,
  `acc2_posRY` float DEFAULT 0,
  `acc2_posRZ` float DEFAULT 0,
  `acc2_posSX` float DEFAULT 0,
  `acc2_posSY` float DEFAULT 0,
  `acc2_posSZ` float DEFAULT 0,
  `acc3_model` int(11) DEFAULT 0,
  `acc3_bone` int(11) DEFAULT 0,
  `acc3_posX` float DEFAULT 0,
  `acc3_posY` float DEFAULT 0,
  `acc3_posZ` float DEFAULT 0,
  `acc3_posRX` float DEFAULT 0,
  `acc3_posRY` float DEFAULT 0,
  `acc3_posRZ` float DEFAULT 0,
  `acc3_posSX` float DEFAULT 0,
  `acc3_posSY` float DEFAULT 0,
  `acc3_posSZ` float DEFAULT 0
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: contacts
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `contacts` (
  `ID` int(11) DEFAULT -1,
  `contactID` int(11) NOT NULL AUTO_INCREMENT,
  `contactName` varchar(32) DEFAULT 'None',
  `contactNumber` varchar(64) NOT NULL DEFAULT '-',
  `contactOwner` int(11) DEFAULT -1,
  `contactUnread` int(11) DEFAULT 0,
  `contactBlocked` int(11) DEFAULT 0,
  PRIMARY KEY (`contactID`)
) ENGINE = InnoDB AUTO_INCREMENT = 16 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: crimebroadcast
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `crimebroadcast` (
  `ID` int(11) DEFAULT NULL,
  `Date` varchar(64) DEFAULT '-',
  `Text` varchar(128) DEFAULT '-',
  `Sender` varchar(64) DEFAULT '-'
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: criminallogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `criminallogs` (
  `OwnerID` int(11) DEFAULT NULL,
  `Sender` varchar(24) DEFAULT 'Unknows',
  `History` varchar(128) DEFAULT NULL,
  `Time` varchar(64) DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: damagelogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `damagelogs` (
  `IDs` int(11) DEFAULT -1,
  `dWeapon` int(11) DEFAULT 0,
  `dBodyPart` int(11) DEFAULT 0,
  `dAmount` float DEFAULT 0,
  `dIssuer` varchar(64) DEFAULT '-',
  `dTime` varchar(64) DEFAULT '-'
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: discordlog
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `discordlog` (
  `Admin` varchar(50) DEFAULT NULL,
  `Action` varchar(100) DEFAULT NULL,
  `Tujuan` varchar(50) DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: doors
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `doors` (
  `ID` int(11) NOT NULL,
  `name` varchar(50) DEFAULT 'None',
  `password` varchar(50) DEFAULT '',
  `icon` int(11) DEFAULT 19130,
  `mapicon` tinyint(4) DEFAULT 0,
  `locked` int(11) DEFAULT 0,
  `admin` int(11) DEFAULT 0,
  `owner` int(11) DEFAULT -1,
  `vip` int(11) DEFAULT 0,
  `faction` int(11) DEFAULT 0,
  `family` int(11) DEFAULT -1,
  `garage` tinyint(4) DEFAULT 0,
  `custom` int(11) DEFAULT 0,
  `extvw` int(11) DEFAULT 0,
  `extint` int(11) DEFAULT 0,
  `extposx` float DEFAULT 0,
  `extposy` float DEFAULT 0,
  `extposz` float DEFAULT 0,
  `extposa` float DEFAULT 0,
  `intvw` int(11) DEFAULT 0,
  `intint` int(11) DEFAULT 0,
  `intposx` float DEFAULT 0,
  `intposy` float DEFAULT 0,
  `intposz` float DEFAULT 0,
  `intposa` float DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: dropped
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `dropped` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `itemName` varchar(32) DEFAULT '0',
  `itemModel` int(11) DEFAULT 0,
  `itemX` float DEFAULT NULL,
  `itemY` float DEFAULT NULL,
  `itemZ` float DEFAULT NULL,
  `itemInt` int(11) DEFAULT 0,
  `itemWorld` int(11) DEFAULT 0,
  `itemQuantity` int(11) DEFAULT 0,
  `itemPlayer` varchar(24) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB AUTO_INCREMENT = 6 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: dynamic_rusun
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `dynamic_rusun` (
  `rID` int(11) NOT NULL,
  `RusunOwner` varchar(64) NOT NULL DEFAULT 'N/A',
  `RusunName` varchar(64) NOT NULL DEFAULT 'N/A',
  `RusunOwnerID` int(12) DEFAULT 0,
  `RusunPrice` int(12) DEFAULT 0,
  `RusunInterior` int(12) DEFAULT 0,
  `RusunExtInterior` int(12) DEFAULT 0,
  `RusunWorld` int(12) DEFAULT 0,
  `ExtPosX` float DEFAULT 0,
  `ExtPosY` float DEFAULT 0,
  `ExtPosZ` float DEFAULT 0,
  `ExtPosA` float DEFAULT 0,
  `IntPosX` float DEFAULT 0,
  `IntPosY` float DEFAULT 0,
  `IntPosZ` float DEFAULT 0,
  `IntPosA` float DEFAULT 0,
  PRIMARY KEY (`rID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: emergencylog
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `emergencylog` (
  `ID` int(11) NOT NULL DEFAULT 0,
  `pID` int(11) NOT NULL,
  `Name` varchar(32) DEFAULT '',
  `Phone` varchar(64) DEFAULT '',
  `Date` int(11) DEFAULT 0,
  `Location` varchar(64) DEFAULT '',
  `Description` varchar(128) DEFAULT ''
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: ems_brankas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `ems_brankas` (
  `PID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: factiongarage
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `factiongarage` (
  `ID` int(11) NOT NULL,
  `Name` varchar(258) NOT NULL DEFAULT 'None',
  `Type` int(11) NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `World` int(11) NOT NULL DEFAULT 0,
  `PosX` float NOT NULL DEFAULT 0,
  `PosY` float NOT NULL DEFAULT 0,
  `PosZ` float NOT NULL DEFAULT 0,
  `SpawnX` float NOT NULL DEFAULT 0,
  `SpawnY` float NOT NULL DEFAULT 0,
  `SpawnZ` float NOT NULL DEFAULT 0,
  `SpawnA` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: factionlogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `factionlogs` (
  `Name` varchar(64) DEFAULT 'N/A',
  `UCP` varchar(64) DEFAULT 'N/A',
  `Value` int(11) DEFAULT 0,
  `Faction` varchar(64) DEFAULT 'N/A',
  `Time` varchar(64) DEFAULT 'N/A'
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: families
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `families` (
  `F_ID` int(11) NOT NULL DEFAULT -1,
  `F_Name` varchar(50) DEFAULT 'N/A',
  `F_Leader` varchar(50) DEFAULT 'N/A',
  `F_Money` int(11) DEFAULT 0,
  `F_Icon` int(11) DEFAULT 0,
  `F_BrankasX` float DEFAULT 0,
  `F_BrankasY` float DEFAULT 0,
  `F_BrankasZ` float DEFAULT 0,
  `F_BosDeskX` float DEFAULT 0,
  `F_BosDeskY` float DEFAULT 0,
  `F_BosDeskZ` float DEFAULT 0,
  `F_ExtPosX` float DEFAULT 0,
  `F_ExtPosY` float DEFAULT 0,
  `F_ExtPosZ` float DEFAULT 0,
  `F_ExtPosA` float DEFAULT 0,
  `F_IntPosX` float DEFAULT 0,
  `F_IntPosY` float DEFAULT 0,
  `F_IntPosZ` float DEFAULT 0,
  `F_IntPosA` float DEFAULT 0,
  `F_Interior` int(11) DEFAULT 0,
  `F_Weapon1` int(11) DEFAULT 0,
  `F_Weapon2` int(11) DEFAULT 0,
  `F_Weapon3` int(11) DEFAULT 0,
  `F_Weapon4` int(11) DEFAULT 0,
  `F_Weapon5` int(11) DEFAULT 0,
  `F_Ammo1` int(11) DEFAULT 0,
  `F_Ammo2` int(11) DEFAULT 0,
  `F_Ammo3` int(11) DEFAULT 0,
  `F_Ammo4` int(11) DEFAULT 0,
  `F_Ammo5` int(11) DEFAULT 0,
  `F_RedMoney` int(11) DEFAULT 0,
  `F_GarageX` float DEFAULT 0,
  `F_GarageY` float DEFAULT 0,
  `F_GarageZ` float DEFAULT 0,
  `F_GarageSpawnX` float DEFAULT 0,
  `F_GarageSpawnY` float DEFAULT 0,
  `F_GarageSpawnZ` float DEFAULT 0,
  `F_GarageSpawnA` float DEFAULT 0,
  `F_GarageWorld` int(11) DEFAULT 0,
  `F_GarageInterior` int(11) DEFAULT 0,
  PRIMARY KEY (`F_ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: families_garage
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `families_garage` (
  `ID` int(11) NOT NULL DEFAULT 0,
  `gFamiliesID` int(11) NOT NULL DEFAULT 0,
  `gFamiliesName` varchar(64) NOT NULL DEFAULT 'N/A',
  `gFamiliesPOSX` float NOT NULL DEFAULT 0,
  `gFamiliesPOSY` float NOT NULL DEFAULT 0,
  `gFamiliesPOSZ` float NOT NULL DEFAULT 0,
  `gFamiliesSpawnX` float NOT NULL DEFAULT 0,
  `gFamiliesSpawnY` float NOT NULL DEFAULT 0,
  `gFamiliesSpawnZ` float NOT NULL DEFAULT 0,
  `gFamiliesSpawnA` float NOT NULL DEFAULT 0,
  `gFamiliesInterior` int(11) NOT NULL DEFAULT -1,
  `gFamiliesWorld` int(11) NOT NULL DEFAULT -1,
  `gFamiliesPickup` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: familieslogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `familieslogs` (
  `Name` varchar(64) DEFAULT NULL,
  `UCP` varchar(64) DEFAULT NULL,
  `Activity` varchar(320) DEFAULT NULL,
  `Families` varchar(100) DEFAULT NULL,
  `Time` varchar(100) DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: gate
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `gate` (
  `ID` int(11) NOT NULL,
  `Model` int(11) DEFAULT 0,
  `Faction` int(11) DEFAULT 0,
  `Family` int(11) DEFAULT -1,
  `House` int(11) DEFAULT -1,
  `Owner` int(11) DEFAULT -1,
  `Speed` float DEFAULT 0,
  `cX` float DEFAULT 0,
  `cY` float DEFAULT 0,
  `cZ` float DEFAULT 0,
  `cRX` float DEFAULT 0,
  `cRY` float DEFAULT 0,
  `cRZ` float DEFAULT 0,
  `oX` float DEFAULT 0,
  `oY` float DEFAULT 0,
  `oZ` float DEFAULT 0,
  `oRX` float DEFAULT 0,
  `oRY` float DEFAULT 0,
  `oRZ` float DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: gudang
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `gudang` (
  `GudangID` int(11) NOT NULL,
  `GudangName` varchar(64) DEFAULT '-',
  `GudangPrice` int(11) DEFAULT 0,
  `GudangX` float DEFAULT 0,
  `GudangY` float DEFAULT 0,
  `GudangZ` float DEFAULT 0,
  `GudangInterior` int(11) DEFAULT NULL,
  `GudangWorld` int(11) DEFAULT NULL,
  PRIMARY KEY (`GudangID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: house
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `house` (
  `ID` int(11) NOT NULL,
  `HS_Owner` varchar(50) NOT NULL DEFAULT '-',
  `HS_OwnerID` int(11) DEFAULT -1,
  `HS_Type` int(11) DEFAULT 0,
  `HS_Claimed` int(11) DEFAULT 0,
  `HS_ExtPosX` float DEFAULT 0,
  `HS_ExtPosY` float DEFAULT 0,
  `HS_ExtPosZ` float DEFAULT 0,
  `HS_ExtPosA` float DEFAULT 0,
  `HS_IntPosX` float DEFAULT 0,
  `HS_IntPosY` float DEFAULT 0,
  `HS_IntPosZ` float DEFAULT 0,
  `HS_IntPosA` float DEFAULT 0,
  `HS_Capacity` float DEFAULT 0,
  `HS_Interior` int(11) DEFAULT 0,
  `HS_Weapon1` int(11) DEFAULT 0,
  `HS_Weapon2` int(11) DEFAULT 0,
  `HS_Weapon3` int(11) DEFAULT 0,
  `HS_Weapon4` int(11) DEFAULT 0,
  `HS_Weapon5` int(11) DEFAULT 0,
  `HS_Ammo1` int(11) DEFAULT 0,
  `HS_Ammo2` int(11) DEFAULT 0,
  `HS_Ammo3` int(11) DEFAULT 0,
  `HS_Ammo4` int(11) DEFAULT 0,
  `HS_Ammo5` int(11) DEFAULT 0,
  `HS_GarageX` float DEFAULT 0,
  `HS_GarageY` float DEFAULT 0,
  `HS_GarageZ` float DEFAULT 0,
  `HS_GarageSpawnX` float DEFAULT 0,
  `HS_GarageSpawnY` float DEFAULT 0,
  `HS_GarageSpawnZ` float DEFAULT 0,
  `HS_GarageSpawnA` float DEFAULT 0,
  `HS_GarageInterior` int(11) DEFAULT 0,
  `HS_GarageWorld` int(11) DEFAULT 0,
  `HS_HelipadX` float DEFAULT 0,
  `HS_HelipadY` float DEFAULT 0,
  `HS_HelipadZ` float DEFAULT 0,
  `HS_HelipadSpawnX` float DEFAULT 0,
  `HS_HelipadSpawnY` float DEFAULT 0,
  `HS_HelipadSpawnZ` float DEFAULT 0,
  `HS_HelipadSpawnA` float DEFAULT 0,
  `HS_HelipadInterior` int(11) DEFAULT 0,
  `HS_HelipadWorld` int(11) DEFAULT 0,
  `HS_BrankasX` float DEFAULT 0,
  `HS_BrankasY` float DEFAULT 0,
  `HS_BrankasZ` float DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: house_garkot
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `house_garkot` (
  `id` int(11) NOT NULL DEFAULT 0,
  `GHouseID` int(11) NOT NULL DEFAULT -1,
  `posx` float NOT NULL DEFAULT 0,
  `posy` float NOT NULL DEFAULT 0,
  `posz` float NOT NULL DEFAULT 0,
  `spawnx` float NOT NULL DEFAULT 0,
  `spawny` float NOT NULL DEFAULT 0,
  `spawnz` float NOT NULL DEFAULT 0,
  `spawna` float NOT NULL DEFAULT 0,
  `interior` float NOT NULL DEFAULT 0,
  `world` float NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: hunting
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `hunting` (
  `DeerID` int(11) NOT NULL DEFAULT -1,
  `DeerX` float DEFAULT 0,
  `DeerY` float DEFAULT 0,
  `DeerZ` float DEFAULT 0,
  `DeerRX` float DEFAULT 0,
  `DeerRY` float DEFAULT 0,
  `DeerRZ` float DEFAULT 0,
  `DeerInterior` int(11) DEFAULT NULL,
  `DeerWorld` int(11) DEFAULT NULL,
  `DeerTime` int(11) DEFAULT NULL,
  PRIMARY KEY (`DeerID`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: iconmaps
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `iconmaps` (
  `ID` int(11) NOT NULL,
  `IconID` int(11) DEFAULT -1,
  `IconInterior` int(11) DEFAULT -1,
  `IconWorld` int(11) DEFAULT -1,
  `IconX` float DEFAULT 0,
  `IconY` float DEFAULT 0,
  `IconZ` float DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: icons
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `icons` (
  `iconID` int(11) NOT NULL AUTO_INCREMENT,
  `iconLocationX` float DEFAULT 0,
  `iconLocationY` float DEFAULT 0,
  `iconLocationZ` float DEFAULT 0,
  `iconInterior` int(11) DEFAULT NULL,
  `iconWorld` int(11) DEFAULT NULL,
  `iconType` int(11) DEFAULT NULL,
  PRIMARY KEY (`iconID`)
) ENGINE = InnoDB AUTO_INCREMENT = 15 DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: inventory
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `inventory` (
  `ID` int(11) DEFAULT 0,
  `invID` int(11) NOT NULL AUTO_INCREMENT,
  `invItem` varchar(32) DEFAULT NULL,
  `invModel` int(11) DEFAULT 0,
  `invQuantity` int(11) DEFAULT 0,
  PRIMARY KEY (`invID`)
) ENGINE = InnoDB AUTO_INCREMENT = 233 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: invoices
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `invoices` (
  `invoiceID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(320) DEFAULT 'N/A',
  `Sender` int(11) DEFAULT -1,
  `Faction` int(11) DEFAULT 0,
  `Cost` int(11) DEFAULT 0,
  `Owner` int(11) DEFAULT -1,
  PRIMARY KEY (`invoiceID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: label_fivem
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `label_fivem` (
  `LabelID` int(11) NOT NULL,
  `LabelText` varchar(128) NOT NULL DEFAULT '-',
  `LabelX` float DEFAULT 0,
  `LabelY` float DEFAULT 0,
  `LabelZ` float DEFAULT 0,
  `LabelRX` float DEFAULT 0,
  `LabelRY` float DEFAULT 0,
  `LabelRZ` float DEFAULT 0,
  `LabelInterior` int(11) DEFAULT -1,
  `LabelWorld` int(11) DEFAULT -1,
  PRIMARY KEY (`LabelID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: ladang
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `ladang` (
  `id` int(11) NOT NULL,
  `kanabisX` float DEFAULT NULL,
  `kanabisY` float DEFAULT NULL,
  `kanabisZ` float DEFAULT NULL,
  `kanabisRX` float DEFAULT NULL,
  `kanabisRY` float DEFAULT NULL,
  `kanabisRZ` float DEFAULT NULL,
  `interior` int(11) DEFAULT 0,
  `world` int(11) DEFAULT 0,
  `kanabisTimer` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: loglogin
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `loglogin` (
  `no` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(40) NOT NULL DEFAULT 'None',
  `reg_id` int(11) NOT NULL DEFAULT 0,
  `password` varchar(40) NOT NULL DEFAULT 'None',
  `time` varchar(40) NOT NULL,
  PRIMARY KEY (`no`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: logpay
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `logpay` (
  `player` varchar(40) NOT NULL DEFAULT 'None',
  `playerid` int(11) NOT NULL DEFAULT 0,
  `toplayer` varchar(40) NOT NULL DEFAULT 'None',
  `toplayerid` int(11) NOT NULL DEFAULT 0,
  `ammount` int(11) NOT NULL DEFAULT 0,
  `time` bigint(20) NOT NULL
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: lumbung
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `lumbung` (
  `id` int(11) NOT NULL DEFAULT 0,
  `stock` int(11) NOT NULL DEFAULT 100,
  PRIMARY KEY (`id`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: objects
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `objects` (
  `ID` int(11) NOT NULL,
  `Model` int(11) DEFAULT NULL,
  `ObjectX` float DEFAULT NULL,
  `ObjectY` float DEFAULT NULL,
  `ObjectZ` float DEFAULT NULL,
  `ObjectRX` float DEFAULT NULL,
  `ObjectRY` float DEFAULT NULL,
  `ObjectRZ` float DEFAULT NULL,
  `ObjectInterior` int(11) DEFAULT 0,
  `ObjectWorld` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: objecttext
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `objecttext` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Text` varchar(128) NOT NULL DEFAULT 'Text',
  `PosX` float DEFAULT 0,
  `PosY` float DEFAULT 0,
  `PosZ` float DEFAULT 0,
  `posRX` float DEFAULT 0,
  `posRY` float DEFAULT 0,
  `posRZ` float DEFAULT 0,
  `Vw` int(11) DEFAULT 0,
  `Int` int(11) DEFAULT 0,
  `FontColor` int(11) DEFAULT -1,
  `BackColor` int(11) DEFAULT -1,
  `FontSize` int(11) DEFAULT 100,
  `FontNames` varchar(24) NOT NULL DEFAULT 'Arial',
  `Model` int(11) DEFAULT 18244,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: pasar
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `pasar` (
  `id` int(11) NOT NULL,
  `posx` float DEFAULT 0,
  `posy` float DEFAULT 0,
  `posz` float DEFAULT 0,
  `type` int(11) DEFAULT 0,
  `interior` int(11) DEFAULT 0,
  `world` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: pemerintah_brankas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `pemerintah_brankas` (
  `PID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: player_bans
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `player_bans` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(24) DEFAULT 'None',
  `ip` varchar(24) DEFAULT 'None',
  `longip` int(11) DEFAULT 0,
  `ban_expire` bigint(20) DEFAULT 0,
  `ban_date` bigint(20) DEFAULT 0,
  `last_activity_timestamp` bigint(20) DEFAULT 0,
  `admin` varchar(40) DEFAULT 'Server',
  `reason` varchar(128) DEFAULT 'None',
  PRIMARY KEY (`id`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: player_characters
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `player_characters` (
  `pID` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `Char_RegisterDate` varchar(30) DEFAULT '',
  `Char_LastLogin` varchar(30) DEFAULT '',
  `Char_Name` varchar(24) DEFAULT '',
  `Char_AdminName` varchar(24) DEFAULT 'None',
  `Char_AdminRankName` varchar(64) DEFAULT 'NULL',
  `Char_AdminPoint` int(11) unsigned DEFAULT 0,
  `Char_IP` varchar(24) DEFAULT '',
  `Char_OnlineTimer` int(10) unsigned DEFAULT 0,
  `Char_TheStars` tinyint(3) unsigned DEFAULT 0,
  `Char_TheStarsTime` bigint(20) unsigned DEFAULT 0,
  `Char_Admin` tinyint(3) unsigned DEFAULT 0,
  `Char_AdminToggle` tinyint(3) unsigned DEFAULT 1,
  `Char_Spy` int(11) unsigned DEFAULT 0,
  `Char_Level` int(10) unsigned DEFAULT 1,
  `Char_LevelUp` int(10) unsigned DEFAULT 0,
  `Char_Vip` tinyint(3) unsigned DEFAULT 0,
  `Char_VipTime` bigint(20) unsigned DEFAULT 0,
  `Char_VipName` varchar(256) DEFAULT '-',
  `Char_ClaimSP` int(11) DEFAULT 0,
  `Char_Money` int(11) DEFAULT 0,
  `Char_RedMoney` int(11) DEFAULT 0,
  `Char_BankMoney` int(11) DEFAULT 0,
  `Char_Gopay` int(11) DEFAULT 0,
  `Char_BankRek` mediumint(8) unsigned DEFAULT 0,
  `Char_BankPin` int(10) unsigned DEFAULT 0,
  `Char_PhoneNum` varchar(50) DEFAULT '-',
  `Char_PhoneOff` int(11) DEFAULT 1,
  `Char_PhoneBattery` int(11) DEFAULT 100,
  `Char_Hours` int(10) unsigned DEFAULT 0,
  `Char_Minutes` int(10) unsigned DEFAULT 0,
  `Char_Seconds` int(10) unsigned DEFAULT 0,
  `Char_Payday` int(10) unsigned DEFAULT 0,
  `Char_Skin` smallint(5) unsigned DEFAULT 0,
  `Char_Gender` tinyint(3) unsigned DEFAULT 0,
  `Char_Age` varchar(30) DEFAULT '',
  `Char_Origin` varchar(128) DEFAULT 'None',
  `Char_BodyHeight` mediumint(9) DEFAULT 0,
  `Char_BodyWeight` mediumint(9) DEFAULT 0,
  `Char_InDoor` mediumint(9) DEFAULT -1,
  `Char_InHouse` mediumint(9) DEFAULT -1,
  `Char_InRusun` mediumint(9) DEFAULT -1,
  `Char_InBiz` mediumint(9) DEFAULT -1,
  `Char_InFamily` mediumint(9) DEFAULT -1,
  `Char_PosX` float DEFAULT 0,
  `Char_PosY` float DEFAULT 0,
  `Char_PosZ` float DEFAULT 0,
  `Char_PosA` float DEFAULT 0,
  `Char_IntID` int(10) unsigned DEFAULT 0,
  `Char_WID` int(10) unsigned DEFAULT 0,
  `Char_Health` float DEFAULT 100,
  `Char_Armour` float DEFAULT 0,
  `Char_Hunger` int(11) DEFAULT 100,
  `Char_Thirst` int(11) DEFAULT 100,
  `Char_Stress` int(11) DEFAULT 100,
  `Char_KnockDown` tinyint(3) unsigned DEFAULT 0,
  `Char_KnockTime` int(11) DEFAULT 0,
  `Char_Faction` tinyint(3) unsigned DEFAULT 0,
  `Char_FactionRank` tinyint(3) unsigned DEFAULT 0,
  `Char_Family` tinyint(4) DEFAULT -1,
  `Char_FamilyRank` tinyint(3) unsigned DEFAULT 0,
  `Char_Jail` int(10) unsigned DEFAULT 0,
  `Char_JailTime` int(10) unsigned DEFAULT 0,
  `Char_JailReason` varchar(126) DEFAULT 'None',
  `Char_JailBy` varchar(64) DEFAULT 'Server',
  `Char_Arrest` int(11) DEFAULT 0,
  `Char_ArrestTime` int(10) DEFAULT 0,
  `Char_Uniform` int(11) DEFAULT 0,
  `Char_UsingUniform` int(11) DEFAULT 0,
  `Char_AskTime` int(10) unsigned DEFAULT 0,
  `Char_Warn` tinyint(3) unsigned DEFAULT 0,
  `Char_Job` tinyint(3) unsigned DEFAULT 0,
  `Char_JobExitTime` int(10) unsigned DEFAULT 0,
  `Char_MowerTime` int(10) unsigned DEFAULT 0,
  `Char_Helmet` tinyint(3) unsigned DEFAULT 0,
  `Char_TogPM` tinyint(3) unsigned DEFAULT 0,
  `Char_TogGlobal` tinyint(3) unsigned DEFAULT 1,
  `Char_Render` float unsigned DEFAULT 0,
  `Char_RenderValue` int(10) unsigned DEFAULT 0,
  `Char_XmasGift` bigint(20) unsigned DEFAULT 0,
  `Char_SKWB` int(10) unsigned DEFAULT 0,
  `Char_SKWBTime` bigint(20) unsigned DEFAULT 0,
  `Char_CallRingtone` varchar(128) DEFAULT 'None',
  `Char_NotifStyle` tinyint(4) DEFAULT 1,
  `Char_AirplaneMode` tinyint(4) DEFAULT 1,
  `Char_HUDMode` tinyint(4) DEFAULT 1,
  `Char_HudColor` int(11) DEFAULT -92245249,
  `Char_UrineTime` bigint(20) DEFAULT 0,
  `Char_Online` tinyint(4) DEFAULT 0,
  `Char_VotePilkada` tinyint(4) DEFAULT 0,
  `Char_Boombox` tinyint(4) DEFAULT 0,
  `Char_Streamer` tinyint(4) DEFAULT NULL,
  `Gun1` int(10) unsigned DEFAULT 0,
  `Gun2` int(10) unsigned DEFAULT 0,
  `Gun3` int(10) unsigned DEFAULT 0,
  `Gun4` int(10) unsigned DEFAULT 0,
  `Gun5` int(10) unsigned DEFAULT 0,
  `Gun6` int(10) unsigned DEFAULT 0,
  `Gun7` int(10) unsigned DEFAULT 0,
  `Gun8` int(10) unsigned DEFAULT 0,
  `Gun9` int(10) unsigned DEFAULT 0,
  `Gun10` int(10) unsigned DEFAULT 0,
  `Gun11` int(10) unsigned DEFAULT 0,
  `Gun12` int(10) unsigned DEFAULT 0,
  `Gun13` int(10) unsigned DEFAULT 0,
  `Ammo1` int(10) unsigned DEFAULT 0,
  `Ammo2` int(10) unsigned DEFAULT 0,
  `Ammo3` int(10) unsigned DEFAULT 0,
  `Ammo4` int(10) unsigned DEFAULT 0,
  `Ammo5` int(10) unsigned DEFAULT 0,
  `Ammo6` int(10) unsigned DEFAULT 0,
  `Ammo7` int(10) unsigned DEFAULT 0,
  `Ammo8` int(10) unsigned DEFAULT 0,
  `Ammo9` int(10) unsigned DEFAULT 0,
  `Ammo10` int(10) unsigned DEFAULT 0,
  `Ammo11` int(10) unsigned DEFAULT 0,
  `Ammo12` int(10) unsigned DEFAULT 0,
  `Ammo13` int(10) unsigned DEFAULT 0,
  `Char_Head` int(11) DEFAULT 0,
  `Char_Stomach` int(11) DEFAULT 0,
  `Char_LeftArm` int(11) DEFAULT 0,
  `Char_RightArm` int(11) DEFAULT 0,
  `Char_LeftFoot` int(11) DEFAULT 0,
  `Char_RightFoot` int(11) DEFAULT 0,
  `Char_DCTime` bigint(20) DEFAULT 0,
  `Char_BackpackWeight` float(20, 3) DEFAULT 0.000,
  `Char_HasGudangID` int(11) DEFAULT -1,
  `Char_HasRusunID` int(11) DEFAULT -1,
  `Char_GudangRentTime` bigint(20) unsigned DEFAULT 0,
  `Char_MaskID` int(11) DEFAULT 0,
  `Char_OnDuty` tinyint(3) unsigned DEFAULT 0,
  `Char_DutyPD` tinyint(3) unsigned DEFAULT 0,
  `Char_DutyPemerintah` tinyint(3) unsigned DEFAULT 0,
  `Char_DutyEms` tinyint(3) unsigned DEFAULT 0,
  `Char_DutyTrans` tinyint(3) unsigned DEFAULT 0,
  `Char_DutyPedagang` tinyint(3) unsigned DEFAULT 0,
  `Char_DutyBengkel` tinyint(3) unsigned DEFAULT 0,
  `Char_SimA` int(11) DEFAULT 0,
  `Char_SimATime` bigint(20) DEFAULT 0,
  `Char_SimB` int(11) DEFAULT 0,
  `Char_SimBTime` bigint(20) DEFAULT 0,
  `Char_SimC` int(11) DEFAULT 0,
  `Char_SimCTime` bigint(20) DEFAULT 0,
  `Char_WeaponLic` int(11) DEFAULT 0,
  `Char_WeaponLicTime` bigint(20) DEFAULT 0,
  `Char_HuntingLic` int(11) DEFAULT 0,
  `Char_HuntingLicTime` bigint(20) DEFAULT 0,
  `Char_Earphone` int(11) DEFAULT 0,
  `Char_Radio` int(11) DEFAULT 0,
  `Char_Ktp` tinyint(4) DEFAULT 0,
  `Char_KtpTime` int(11) DEFAULT 0,
  `Char_DownloadWhatsapp` tinyint(4) DEFAULT 0,
  `Char_DownloadGojek` tinyint(4) DEFAULT 0,
  `Char_DownloadSpotify` tinyint(4) DEFAULT 0,
  `Char_DownloadTwitter` tinyint(4) DEFAULT 0,
  `Char_Kompensasi` int(11) DEFAULT 0,
  `Char_AdminHide` int(11) DEFAULT 0,
  `Char_RusunStorage` float DEFAULT 0,
  `Char_GudangStorage` float DEFAULT 0,
  `Char_OwnedHouse` int(11) DEFAULT -1,
  `Char_FriendHouse` int(11) DEFAULT -1,
  `Char_TogAutoEngine` int(11) DEFAULT 0,
  `Char_SKS` int(11) DEFAULT 0,
  `Char_SKSTime` bigint(20) unsigned DEFAULT 0,
  `Char_SKSNameDoc` varchar(128) DEFAULT 'None',
  `Char_SKSRankDoc` varchar(128) DEFAULT 'None',
  `Char_SKSReason` varchar(128) DEFAULT 'None',
  `Char_SKCK` int(11) DEFAULT 0,
  `Char_SKCKTime` bigint(20) DEFAULT 0,
  `Char_SKCKNamePol` varchar(128) DEFAULT 'None',
  `Char_SKCKRankPol` varchar(128) DEFAULT 'None',
  `Char_SKCKReason` varchar(128) DEFAULT 'None',
  `Char_BPJS` int(11) DEFAULT 0,
  `Char_BPJSTime` bigint(20) DEFAULT 0,
  `Char_BPJSLevel` varchar(128) DEFAULT 'None',
  `Char_Twitter` int(12) DEFAULT 0,
  `Char_TwitterName` varchar(128) DEFAULT 'None',
  `Char_TwitterPassword` varchar(128) DEFAULT '',
  `Char_DelayTrashmaster` int(11) DEFAULT 0,
  `Char_SweeperDelay` int(11) DEFAULT 0,
  `Char_DeliveryDelay` int(11) DEFAULT 0,
  `Char_ForkliftDelay` int(11) DEFAULT 0,
  `Char_BusDelay` int(11) DEFAULT 0,
  `Char_UCP` varchar(22) DEFAULT NULL,
  PRIMARY KEY (`pID`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 32 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: player_factionvehicle
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `player_factionvehicle` (
  `vID` int(11) NOT NULL AUTO_INCREMENT,
  `PFVeh_OwnerID` int(11) DEFAULT -1,
  `PFVeh_ModelID` int(11) DEFAULT 0,
  `PFVeh_PosX` float DEFAULT 0,
  `PFVeh_PosY` float DEFAULT 0,
  `PFVeh_PosZ` float DEFAULT 0,
  `PFVeh_PosA` float DEFAULT 0,
  `PFVeh_Health` float DEFAULT 0,
  `PFVeh_Fuel` int(11) DEFAULT 0,
  `PFVeh_Interior` int(11) DEFAULT 0,
  `PFVeh_World` int(11) DEFAULT 0,
  `PFVeh_Damage0` int(11) DEFAULT 0,
  `PFVeh_Damage1` int(11) DEFAULT 0,
  `PFVeh_Damage2` int(11) DEFAULT 0,
  `PFVeh_Damage3` int(11) DEFAULT 0,
  `PFVeh_Color1` int(11) DEFAULT 0,
  `PFVeh_Color2` int(11) DEFAULT 0,
  `PFVeh_Faction` int(11) DEFAULT 0,
  `PFVeh_DCTime` int(11) DEFAULT 0,
  PRIMARY KEY (`vID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: player_gudang
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `player_gudang` (
  `ID` int(11) DEFAULT 0,
  `itemID` int(11) NOT NULL AUTO_INCREMENT,
  `itemName` varchar(32) DEFAULT NULL,
  `itemModel` int(11) DEFAULT 0,
  `itemQuantity` int(11) DEFAULT 0,
  PRIMARY KEY (`itemID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: player_housestorage
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `player_housestorage` (
  `ID` int(11) DEFAULT 0,
  `hsItemID` int(11) NOT NULL AUTO_INCREMENT,
  `hsItemName` varchar(32) DEFAULT NULL,
  `hsItemModel` int(11) DEFAULT 0,
  `hsItemQuantity` int(11) DEFAULT 0,
  PRIMARY KEY (`hsItemID`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: player_rusunstorage
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `player_rusunstorage` (
  `ID` int(11) DEFAULT 0,
  `rsItemID` int(11) NOT NULL AUTO_INCREMENT,
  `rsItemName` varchar(32) DEFAULT NULL,
  `rsItemModel` int(11) DEFAULT 0,
  `rsItemQuantity` int(11) DEFAULT 0,
  PRIMARY KEY (`rsItemID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: player_vehicles
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `player_vehicles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `PVeh_OwnerID` int(11) DEFAULT -1,
  `PVeh_ModelID` int(11) DEFAULT 0,
  `PVeh_Color1` int(11) DEFAULT 0,
  `PVeh_Color2` int(11) DEFAULT 0,
  `PVeh_Paintjob` int(11) DEFAULT -1,
  `PVeh_Neon` int(11) DEFAULT 0,
  `PVeh_Locked` int(11) DEFAULT 0,
  `PVeh_Plate` varchar(50) NOT NULL DEFAULT 'None',
  `PVeh_PlateTime` bigint(20) DEFAULT 0,
  `PVeh_PlateOwned` int(11) DEFAULT 0,
  `PVeh_Price` int(11) DEFAULT 200000,
  `PVeh_Health` float DEFAULT 1000,
  `PVeh_Fuel` int(11) DEFAULT 100,
  `PVeh_PosX` float DEFAULT 0,
  `PVeh_PosY` float DEFAULT 0,
  `PVeh_PosZ` float DEFAULT 0,
  `PVeh_PosA` float DEFAULT 0,
  `PVeh_Interior` int(11) DEFAULT 0,
  `PVeh_World` int(11) DEFAULT 0,
  `PVeh_Damage0` int(11) DEFAULT 0,
  `PVeh_Damage1` int(11) DEFAULT 0,
  `PVeh_Damage2` int(11) DEFAULT 0,
  `PVeh_Damage3` int(11) DEFAULT 0,
  `PVeh_Mod0` int(11) DEFAULT 0,
  `PVeh_Mod1` int(11) DEFAULT 0,
  `PVeh_Mod2` int(11) DEFAULT 0,
  `PVeh_Mod3` int(11) DEFAULT 0,
  `PVeh_Mod4` int(11) DEFAULT 0,
  `PVeh_Mod5` int(11) DEFAULT 0,
  `PVeh_Mod6` int(11) DEFAULT 0,
  `PVeh_Mod7` int(11) DEFAULT 0,
  `PVeh_Mod8` int(11) DEFAULT 0,
  `PVeh_Mod9` int(11) DEFAULT 0,
  `PVeh_Mod10` int(11) DEFAULT 0,
  `PVeh_Mod11` int(11) DEFAULT 0,
  `PVeh_Mod12` int(11) DEFAULT 0,
  `PVeh_Mod13` int(11) DEFAULT 0,
  `PVeh_Mod14` int(11) DEFAULT 0,
  `PVeh_Mod15` int(11) DEFAULT 0,
  `PVeh_Mod16` int(11) DEFAULT 0,
  `PVeh_LockTire` int(11) DEFAULT 0,
  `PVeh_EngineUpgrade` int(11) DEFAULT 0,
  `PVeh_BodyUpgrade` int(11) DEFAULT 0,
  `PVeh_BodyRepair` float DEFAULT 0,
  `PVeh_Weapon1` int(11) DEFAULT 0,
  `PVeh_Weapon2` int(11) DEFAULT 0,
  `PVeh_Weapon3` int(11) DEFAULT 0,
  `PVeh_Ammo1` int(11) DEFAULT 0,
  `PVeh_Ammo2` int(11) DEFAULT 0,
  `PVeh_Ammo3` int(11) DEFAULT 0,
  `PVeh_Rental` int(11) DEFAULT -1,
  `PVeh_RentTime` bigint(20) DEFAULT 0,
  `PVeh_Parked` int(11) DEFAULT -1,
  `PVeh_Broken` tinyint(1) DEFAULT 0,
  `PVeh_Insuranced` int(11) DEFAULT 0,
  `PVeh_Faction` int(11) DEFAULT 0,
  `PVeh_Donation` int(11) DEFAULT 0,
  `PVeh_DCTime` bigint(20) DEFAULT 0,
  `PVeh_Impounded` int(11) DEFAULT 0,
  `PVeh_ImpoundedTime` bigint(20) DEFAULT 0,
  `PVeh_ImpoundedPrice` int(11) DEFAULT 0,
  `PVeh_ImpoundedReason` varchar(128) DEFAULT '-',
  `PVeh_Housed` int(11) DEFAULT -1,
  `PVeh_Helipad` int(11) DEFAULT -1,
  `PVeh_Families` int(11) DEFAULT -1,
  `PVeh_FactionGarage` int(11) DEFAULT -1,
  `PVeh_Capacity` float DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 31 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: playerlogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `playerlogs` (
  `Name` varchar(50) DEFAULT NULL,
  `UCP` varchar(50) DEFAULT NULL,
  `Activity` varchar(320) DEFAULT NULL,
  `Value` int(11) DEFAULT 0,
  `Time` varchar(320) DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: playerucp
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `playerucp` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `ucp` varchar(22) DEFAULT NULL,
  `verifycode` int(11) DEFAULT 0,
  `DiscordID` varchar(50) DEFAULT '',
  `password` varchar(64) DEFAULT '',
  `salt` varchar(16) DEFAULT '',
  `extrac` int(11) DEFAULT 0,
  `reedem` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB AUTO_INCREMENT = 37 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: polisi_brankas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `polisi_brankas` (
  `PID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: public_garage
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `public_garage` (
  `pgID` int(11) NOT NULL,
  `pgName` varchar(64) DEFAULT 'N/A',
  `pgPosX` float DEFAULT 0,
  `pgPosY` float DEFAULT 0,
  `pgPosZ` float DEFAULT 0,
  `pgSpawnX` float DEFAULT 0,
  `pgSpawnY` float DEFAULT 0,
  `pgSpawnZ` float DEFAULT 0,
  `pgSpawnA` float DEFAULT 0,
  `pgInterior` int(11) NOT NULL DEFAULT 0,
  `pgWorld` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`pgID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: reports
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `reports` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Reporter` varchar(24) NOT NULL,
  `Reason` varchar(200) NOT NULL,
  `Date` varchar(30) NOT NULL,
  `Accepted` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: robbery
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `robbery` (
  `RobberyID` int(11) DEFAULT NULL,
  `RobberyX` float DEFAULT 0,
  `RobberyY` float DEFAULT 0,
  `RobberyZ` float DEFAULT 0,
  `RobberyRX` float DEFAULT 0,
  `RobberyRY` float DEFAULT 0,
  `RobberyRZ` float DEFAULT 0,
  `RobberyInterior` int(11) DEFAULT 0,
  `RobberyWorld` int(11) DEFAULT 0
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: slotmachine
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `slotmachine` (
  `ID` int(11) NOT NULL,
  `PosX` float DEFAULT NULL,
  `PosY` float DEFAULT NULL,
  `PosZ` float DEFAULT NULL,
  `RotX` float DEFAULT NULL,
  `RotY` float DEFAULT NULL,
  `RotZ` float DEFAULT NULL,
  `Interior` int(11) DEFAULT NULL,
  `World` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: socket
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `socket` (
  `SocketID` int(11) DEFAULT NULL,
  `SocketX` float DEFAULT NULL,
  `SocketY` float DEFAULT NULL,
  `SocketZ` float DEFAULT NULL,
  `SocketA` float DEFAULT NULL,
  `Interior` int(11) DEFAULT NULL,
  `World` int(11) DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: speedcameras
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `speedcameras` (
  `speedID` int(12) NOT NULL AUTO_INCREMENT,
  `speedRange` float DEFAULT 0,
  `speedLimit` float DEFAULT 0,
  `speedX` float DEFAULT 0,
  `speedY` float DEFAULT 0,
  `speedZ` float DEFAULT 0,
  `speedAngle` float DEFAULT 0,
  PRIMARY KEY (`speedID`)
) ENGINE = InnoDB AUTO_INCREMENT = 29 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: stuffs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `stuffs` (
  `ID` int(11) DEFAULT 0,
  `policemoneyvault` int(11) DEFAULT 0,
  `pemerintahmoneyvault` int(11) DEFAULT 0,
  `emsmoneyvault` int(11) DEFAULT 0,
  `bengkelmoneyvault` int(11) DEFAULT 0,
  `restomoneyvault` int(11) DEFAULT 0,
  `gojekmoneyvault` int(11) DEFAULT 0,
  `transmoneyvault` int(11) DEFAULT 0,
  `globaltime_rusun` bigint(20) DEFAULT 0,
  `ShowroomStock` int(11) DEFAULT 0,
  `CraftingPassword` varchar(128) DEFAULT 'N/A'
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: tags
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `tags` (
  `tagId` int(11) NOT NULL AUTO_INCREMENT,
  `tagText` varchar(64) DEFAULT NULL,
  `tagFont` varchar(24) DEFAULT NULL,
  `tagCreated` varchar(24) DEFAULT NULL,
  `tagColor` int(10) unsigned DEFAULT NULL,
  `tagFontsize` int(10) unsigned DEFAULT NULL,
  `tagBold` int(10) unsigned DEFAULT NULL,
  `tagOwner` int(10) unsigned DEFAULT NULL,
  `tagPosx` float DEFAULT NULL,
  `tagPosy` float DEFAULT NULL,
  `tagPosz` float DEFAULT NULL,
  `tagRotx` float DEFAULT NULL,
  `tagRoty` float DEFAULT NULL,
  `tagRotz` float DEFAULT NULL,
  `tagExpired` int(11) DEFAULT 0,
  PRIMARY KEY (`tagId`)
) ENGINE = InnoDB AUTO_INCREMENT = 2295 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: toys
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `toys` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Owner` varchar(40) DEFAULT '',
  `Slot0_Model` int(11) DEFAULT 0,
  `Slot0_Bone` int(11) DEFAULT 0,
  `Slot0_Status` int(11) DEFAULT 0,
  `Slot0_XPos` float DEFAULT 0,
  `Slot0_YPos` float DEFAULT 0,
  `Slot0_ZPos` float DEFAULT 0,
  `Slot0_XRot` float DEFAULT 0,
  `Slot0_YRot` float DEFAULT 0,
  `Slot0_ZRot` float DEFAULT 0,
  `Slot0_XScale` float DEFAULT 0,
  `Slot0_YScale` float DEFAULT 0,
  `Slot0_ZScale` float DEFAULT 0,
  `Slot1_Model` int(11) DEFAULT 0,
  `Slot1_Bone` int(11) DEFAULT 0,
  `Slot1_Status` int(11) DEFAULT 0,
  `Slot1_XPos` float DEFAULT 0,
  `Slot1_YPos` float DEFAULT 0,
  `Slot1_ZPos` float DEFAULT 0,
  `Slot1_XRot` float DEFAULT 0,
  `Slot1_YRot` float DEFAULT 0,
  `Slot1_ZRot` float DEFAULT 0,
  `Slot1_XScale` float DEFAULT 0,
  `Slot1_YScale` float DEFAULT 0,
  `Slot1_ZScale` float DEFAULT 0,
  `Slot2_Model` int(11) DEFAULT 0,
  `Slot2_Bone` int(11) DEFAULT 0,
  `Slot2_Status` int(11) DEFAULT 0,
  `Slot2_XPos` float DEFAULT 0,
  `Slot2_YPos` float DEFAULT 0,
  `Slot2_ZPos` float DEFAULT 0,
  `Slot2_XRot` float DEFAULT 0,
  `Slot2_YRot` float DEFAULT 0,
  `Slot2_ZRot` float DEFAULT 0,
  `Slot2_XScale` float DEFAULT 0,
  `Slot2_YScale` float DEFAULT 0,
  `Slot2_ZScale` float DEFAULT 0,
  `Slot3_Model` int(11) DEFAULT 0,
  `Slot3_Bone` int(11) DEFAULT 0,
  `Slot3_Status` int(11) DEFAULT 0,
  `Slot3_XPos` float DEFAULT 0,
  `Slot3_YPos` float DEFAULT 0,
  `Slot3_ZPos` float DEFAULT 0,
  `Slot3_XRot` float DEFAULT 0,
  `Slot3_YRot` float DEFAULT 0,
  `Slot3_ZRot` float DEFAULT 0,
  `Slot3_XScale` float DEFAULT 0,
  `Slot3_YScale` float DEFAULT 0,
  `Slot3_ZScale` float DEFAULT 0,
  PRIMARY KEY (`Id`)
) ENGINE = MyISAM AUTO_INCREMENT = 4 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: trans_brankas
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `trans_brankas` (
  `PID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB AUTO_INCREMENT = 1086 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: transferlogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `transferlogs` (
  `pID` int(11) NOT NULL,
  `Type` int(11) NOT NULL,
  `Value` int(11) NOT NULL,
  `TargetSender` varchar(32) NOT NULL DEFAULT '',
  `Date` varchar(64) NOT NULL DEFAULT ''
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: trash
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `trash` (
  `ID` int(11) NOT NULL,
  `Model` int(11) DEFAULT 0,
  `Cooldown` int(11) DEFAULT 0,
  `Interior` int(11) DEFAULT 0,
  `World` int(11) DEFAULT 0,
  `PosX` float DEFAULT 0,
  `PosY` float DEFAULT 0,
  `PosZ` float DEFAULT 0,
  `RotX` float DEFAULT 0,
  `RotY` float DEFAULT 0,
  `RotZ` float DEFAULT 0,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: tweetlogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `tweetlogs` (
  `Name` varchar(32) DEFAULT 'None',
  `UCP` varchar(64) DEFAULT 'None',
  `Text` varchar(128) DEFAULT 'None',
  `Time` varchar(255) DEFAULT 'None'
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: tweets
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `tweets` (
  `ID` int(11) DEFAULT 1,
  `TwitterFrom` varchar(64) NOT NULL DEFAULT '-',
  `TwitterDate` varchar(64) DEFAULT '-',
  `TwitterText` varchar(128) DEFAULT '-'
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: uranium
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `uranium` (
  `ID` int(11) NOT NULL,
  `UraniumX` float DEFAULT NULL,
  `UraniumY` float DEFAULT NULL,
  `UraniumZ` float DEFAULT NULL,
  `UraniumRX` float DEFAULT NULL,
  `UraniumRY` float DEFAULT NULL,
  `UraniumRZ` float DEFAULT NULL,
  `Interior` tinyint(4) DEFAULT 0,
  `World` tinyint(4) DEFAULT 0,
  `Timer` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: vehicle_bagasi
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `vehicle_bagasi` (
  `vID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: vehicle_object
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `vehicle_object` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `model` int(11) DEFAULT NULL,
  `toggle` int(11) DEFAULT 0,
  `color` varchar(24) DEFAULT NULL,
  `vehicle` int(11) DEFAULT NULL,
  `type` tinyint(4) DEFAULT NULL,
  `x` float DEFAULT NULL,
  `y` float DEFAULT NULL,
  `z` float DEFAULT NULL,
  `rx` float DEFAULT NULL,
  `ry` float DEFAULT NULL,
  `rz` float DEFAULT NULL,
  `text` varchar(32) DEFAULT 'Unknowns',
  `font` varchar(24) DEFAULT NULL,
  `fontcolor` int(11) DEFAULT NULL,
  `fontsize` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE = InnoDB AUTO_INCREMENT = 4 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: voucher
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `voucher` (
  `VoucherID` int(11) DEFAULT NULL,
  `VoucherCode` varchar(50) DEFAULT NULL,
  `VoucherFee` int(11) DEFAULT 0,
  `VoucherTime` int(11) DEFAULT 0
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: warninglogs
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `warninglogs` (
  `pID` int(11) DEFAULT -1,
  `WarnType` int(11) DEFAULT 0,
  `WarnTime` bigint(20) DEFAULT 0,
  `WarnSender` varchar(64) DEFAULT NULL,
  `WarnReason` varchar(64) DEFAULT NULL
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: warrants
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `warrants` (
  `WarrantsID` int(11) NOT NULL AUTO_INCREMENT,
  `ID` int(11) NOT NULL DEFAULT -1,
  `Date` varchar(64) NOT NULL DEFAULT 'N/A',
  `Reason` varchar(128) NOT NULL DEFAULT 'N/A',
  `Issuer` varchar(64) NOT NULL DEFAULT 'N/A',
  PRIMARY KEY (`WarrantsID`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COLLATE = utf8mb4_general_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: warung
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `warung` (
  `ShopID` int(11) DEFAULT -1,
  `ShopX` float DEFAULT 0,
  `ShopY` float DEFAULT 0,
  `ShopZ` float DEFAULT 0,
  `ShopInterior` int(11) DEFAULT NULL,
  `ShopWorld` int(11) DEFAULT NULL,
  `ShopType` int(11) DEFAULT 0
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: weapon_factions
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `weapon_factions` (
  `Owner_ID` int(11) NOT NULL,
  `Slot` int(11) NOT NULL,
  `Weapon` int(11) DEFAULT 0,
  `Ammo` int(11) DEFAULT 0,
  PRIMARY KEY (`Owner_ID`, `Slot`)
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: weaponsettings
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `weaponsettings` (
  `Owner` int(11) NOT NULL,
  `WeaponID` tinyint(4) NOT NULL,
  `PosX` float DEFAULT -0.116,
  `PosY` float DEFAULT 0.189,
  `PosZ` float DEFAULT 0.088,
  `RotX` float DEFAULT 0,
  `RotY` float DEFAULT 44.5,
  `RotZ` float DEFAULT 0,
  `Bone` tinyint(4) DEFAULT 1,
  `Hidden` tinyint(4) DEFAULT 0,
  PRIMARY KEY (`Owner`, `WeaponID`),
  UNIQUE KEY `Owner` (`Owner`, `WeaponID`)
) ENGINE = MyISAM DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: weeds
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `weeds` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Type` int(11) DEFAULT 0,
  `Time` int(11) DEFAULT 0,
  `PosX` float DEFAULT 0,
  `PosY` float DEFAULT 0,
  `PosZ` float DEFAULT 0,
  PRIMARY KEY (`ID`)
) ENGINE = InnoDB AUTO_INCREMENT = 85347 DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: whatsapp_chats
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `whatsapp_chats` (
  `ID` int(11) DEFAULT NULL,
  `chatTimestamp` varchar(64) DEFAULT '-',
  `chatSender` varchar(64) DEFAULT '-',
  `chatMessage` varchar(128) DEFAULT '-',
  `SenderID` int(11) NOT NULL DEFAULT -1
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# SCHEMA DUMP FOR TABLE: yellowpages
# ------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `yellowpages` (
  `ID` int(11) DEFAULT 1,
  `YellowDate` varchar(64) DEFAULT '-',
  `YellowFrom` varchar(64) DEFAULT '-',
  `YellowPhone` varchar(64) DEFAULT '-',
  `YellowText` varchar(128) DEFAULT '-'
) ENGINE = InnoDB DEFAULT CHARSET = latin1 COLLATE = latin1_swedish_ci;

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: actors
# ------------------------------------------------------------

INSERT INTO
  `actors` (
    `ID`,
    `Skin`,
    `Anim`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `PosA`,
    `Name`,
    `World`,
    `Interior`
  )
VALUES
  (
    1,
    93,
    384,
    1160.98,
    -1635.43,
    -26.7109,
    90.6856,
    'Melisa',
    3,
    3
  );
INSERT INTO
  `actors` (
    `ID`,
    `Skin`,
    `Anim`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `PosA`,
    `Name`,
    `World`,
    `Interior`
  )
VALUES
  (
    6,
    140,
    738,
    1160.99,
    -1640.24,
    -26.7109,
    85.0629,
    'Reyka',
    3,
    3
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: adminlogs
# ------------------------------------------------------------

INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan Command /mingrilcuy',
    '2025-01-31 00:05:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction EMS Kota Java - .',
    '2025-01-31 00:07:02'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'John_Carl',
    'Kyzyyy',
    '{FF0000}Management',
    'Menggunakan Command /mingrilcuy',
    '2025-01-31 01:41:27'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'John_Carl',
    'Kyzyyy',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada John_Carl menjadi Faction Pemerintah Java - .',
    '2025-01-31 01:43:28'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Chymocii_Ruby menjadi admin level 6.',
    '2025-01-31 14:00:04'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /givemoneyall dengan jumlah $500.',
    '2025-01-31 14:05:21'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /makepv membuat kendaraan Sultan dan diberikan kepada Zuqqi_Daneswara.',
    '2025-01-31 14:10:16'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /makepv membuat kendaraan Sultan dan diberikan kepada Jackson_Sentison.',
    '2025-01-31 14:10:28'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /addhouse dengan type rumah  id 0.',
    '2025-01-31 15:52:17'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /givemoneyall dengan jumlah $500.',
    '2025-01-31 16:01:05'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'menggunakan cmd /setmoney untuk Zuqqi_Daneswara dengan jumlah $100,000.',
    '2025-01-31 16:06:39'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Dafa_Escobar menjadi admin level 6.',
    '2025-01-31 19:49:21'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem ak47 (1 amount) kepada pemain Dafa_Escobar.',
    '2025-01-31 20:29:54'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /explode kepada Dafa_Escobar.',
    '2025-01-31 20:31:09'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /explode kepada singkong.',
    '2025-01-31 20:31:22'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /makepv membuat kendaraan Infernus dan diberikan kepada Zuqqi_Daneswara.',
    '2025-01-31 22:04:43'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /addhouse dengan type rumah Standart id 1.',
    '2025-01-31 22:14:23'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /edithouse [type] Modern pada House ID: 1.',
    '2025-01-31 22:14:39'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setvip {FF0000}Rangers Merah 0 hari kepada akun Zuqqi_Daneswara.',
    '2025-01-31 22:15:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /edithouse [owner] pada House ID: milik owner menjadi milik -.',
    '2025-01-31 22:15:33'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /edithouse [delete] pada House ID: 1.',
    '2025-01-31 22:16:25'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /addhouse dengan type rumah  id 1.',
    '2025-01-31 22:16:34'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /aimportveh membuat kendaraan Infernus dan diberikan kepada Zuqqi_Daneswara.',
    '2025-02-01 02:56:58'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem ammk(1 amount) kepada pemain Dafa_Escobar.',
    '2025-02-01 16:51:37'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem ammo(1 amount) kepada pemain Dafa_Escobar.',
    '2025-02-01 16:51:39'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setvip {FF0000}Rangers Merah 10 hari kepada akun Dafa_Escobar.',
    '2025-02-01 16:54:15'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /aimportveh membuat kendaraan Infernus dan diberikan kepada Zuqqi_Daneswara.',
    '2025-02-02 00:45:05'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap Rocket Launcher(100 ammo) kepada akun dengan nama Zuqqi_Daneswara.',
    '2025-02-02 01:03:38'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Bengkel Java - .',
    '2025-02-02 04:54:14'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Transportasi Java - .',
    '2025-02-02 04:54:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction EMS Kota Java - .',
    '2025-02-02 04:54:25'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Pedagang Java - .',
    '2025-02-02 04:54:30'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setitem Tool kit(1 amount) kepada pemain Zuqqi_Daneswara.',
    '2025-02-02 06:58:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /explode kepada ahmazuqi.',
    '2025-02-02 07:01:07'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction EMS Kota Java - .',
    '2025-02-02 07:36:10'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /aimportveh membuat kendaraan Infernus dan diberikan kepada Zuqqi_Daneswara.',
    '2025-02-02 07:37:32'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /customnumber untuk mengubah nomor telepon Zuqqi_Daneswara menjadi 082146860872.',
    '2025-02-03 15:14:26'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem money(30000 amount) kepada pemain Kurayami_Chitato.',
    '2025-02-03 17:08:15'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'menggunakan cmd /setmoney untuk Kurayami_Chitato dengan jumlah $25,000.',
    '2025-02-03 17:08:27'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem pizza(20 amount) kepada pemain Kurayami_Chitato.',
    '2025-02-03 17:08:42'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /makepv membuat kendaraan Sultan dan diberikan kepada Kurayami_Chitato.',
    '2025-02-03 17:10:17'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem hendphone(1 amount) kepada pemain Dafa_Escobar.',
    '2025-02-03 17:11:04'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /explode kepada singkong.',
    '2025-02-03 17:20:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /explode kepada Chymocii_Ruby.',
    '2025-02-03 17:20:50'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /aimportveh membuat kendaraan Infernus dan diberikan kepada Zuqqi_Daneswara.',
    '2025-02-03 19:38:14'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Warga - Warga.',
    '2025-02-03 19:59:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Kepolisian Java - KOMJEN.',
    '2025-02-03 20:00:07'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /edithouse [type] Mansion pada House ID: 0.',
    '2025-02-03 18:00:36'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction EMS Kota Java - .',
    '2025-02-03 20:12:58'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /aimportveh membuat kendaraan Infernus dan diberikan kepada Zuqqi_Daneswara.',
    '2025-02-03 20:18:13'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Mazuqi_Alexandra',
    'mrzqii',
    '{FF0000}Management',
    'Menggunakan Command /mingrilcuy',
    '2025-02-05 06:16:33'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /jail kepada pemain Farel_Hazem selama 2 menit + $0 denda',
    '2025-02-05 11:05:23'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Chymocii_Ruby',
    'Chimoci',
    '{FF0000}Pengurus',
    'menggunakan cmd /setmoney untuk Chymocii_Ruby dengan jumlah $1,000,000.',
    '2025-02-05 11:39:06'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /aimportveh membuat kendaraan Infernus dan diberikan kepada Chymocii_Ruby.',
    '2025-02-05 11:43:35'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /makepv membuat kendaraan Sultan dan diberikan kepada Farel_Hazem.',
    '2025-02-05 12:00:38'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /makepv membuat kendaraan NRG-500 dan diberikan kepada Dafa_Escobar.',
    '2025-02-05 12:06:39'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /aimportveh membuat kendaraan Sultan dan diberikan kepada Farel_Hazem.',
    '2025-02-05 12:11:30'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Chymocii_Ruby menjadi Faction Bengkel Java - .',
    '2025-02-05 12:19:56'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Chymocii_Ruby menjadi Faction Pedagang Java - .',
    '2025-02-05 12:19:59'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Mazuqi_Alexandra',
    'mrzqii',
    '{FF0000}Management',
    'Menggunakan cmd /addhouse dengan type rumah  id 2.',
    '2025-02-05 12:23:09'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Bengkel Java - .',
    '2025-02-05 12:25:24'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Pedagang Java - .',
    '2025-02-05 12:25:32'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Chymocii_Ruby menjadi Faction Pedagang Java - .',
    '2025-02-05 12:28:03'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Bengkel Java - .',
    '2025-02-05 12:30:23'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Pedagang Java - .',
    '2025-02-05 12:31:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Chymocii_Ruby',
    'Chimoci',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Farel_Hazem menjadi Faction Pedagang Java - Wakil CEO.',
    '2025-02-05 12:31:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Pedagang Java - CEO.',
    '2025-02-05 12:32:30'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Pedagang Java - CEO.',
    '2025-02-05 12:32:36'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Chymocii_Ruby menjadi Faction Pedagang Java - CEO.',
    '2025-02-05 12:32:50'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Pedagang Java - Wakil CEO.',
    '2025-02-05 12:32:55'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Pedagang Java - Manager.',
    '2025-02-05 12:33:01'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Chymocii_Ruby',
    'Chimoci',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Kenzio_Alvaro menjadi Faction Pedagang Java - Magang.',
    '2025-02-05 12:37:18'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan CMD /addgarkot dengan ID: 0 - Balkot',
    '2025-02-05 12:45:07'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /addhouse dengan type rumah Modern id 3.',
    '2025-02-05 12:48:08'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /addhouse dengan type rumah Modern id 4.',
    '2025-02-05 12:50:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /aimportveh membuat kendaraan Infernus dan diberikan kepada Zuqqi_Daneswara.',
    '2025-02-05 13:08:48'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem money(20000 amount) kepada pemain Farel_Hazem.',
    '2025-02-05 13:32:21'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'menggunakan cmd /setmoney untuk Farel_Hazem dengan jumlah $20,000.',
    '2025-02-05 13:32:29'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /explode kepada Dafa_Escobar.',
    '2025-02-05 13:48:04'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'menggunakan cmd /setmoney untuk Dafa_Escobar dengan jumlah $20,000.',
    '2025-02-05 14:09:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Kepolisian Java - IPDA.',
    '2025-02-05 14:11:54'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /giveweap Desert Eagle(200 ammo) kepada akun dengan nama Dafa_Escobar.',
    '2025-02-06 15:50:26'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /giveweap AK47(200 ammo) kepada akun dengan nama Dafa_Escobar.',
    '2025-02-06 15:50:51'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Arya_Wiguna',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan Command /mingrilcuy',
    '2025-02-06 16:32:57'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction EMS Kota Java - Komisi Umum.',
    '2025-02-06 16:48:46'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Transportasi Java - .',
    '2025-02-06 16:48:49'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Mazuqi_Alexandra',
    'mrzqii',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Mazuqi_Alexandra menjadi Faction EMS Kota Java - SEKBEN.',
    '2025-02-07 10:09:53'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap Desert Eagle(100 ammo) kepada akun dengan nama Ryuxa_Korpse.',
    '2026-04-20 17:04:30'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setvip {FF0000}Rangers Merah 0 hari kepada akun Ryuxa_Korpse.',
    '2026-04-20 18:36:52'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap Desert Eagle(200 ammo) kepada akun dengan nama Ryuxa_Korpse.',
    '2026-04-20 18:37:33'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap Desert Eagle(500 ammo) kepada akun dengan nama Ryuxa_Korpse.',
    '2026-04-21 18:06:51'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan CMD /addgarkot dengan ID: 1 - job container',
    '2026-04-21 18:17:41'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 1.',
    '2026-04-21 18:20:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 0.',
    '2026-04-21 18:20:50'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-04-26 01:16:01'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-04-26 01:16:08'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan CMD /addgarkot dengan ID: 2 - RUMAH SAKIT',
    '2026-04-26 01:23:43'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Pemerintah GarudaUnity - .',
    '2026-04-26 03:02:35'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - .',
    '2026-04-26 03:02:38'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Perawat.',
    '2026-04-26 03:03:30'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Dokter Umum.',
    '2026-04-26 03:03:32'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Dokter Spesialis.',
    '2026-04-26 03:03:33'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Komisi Umum.',
    '2026-04-26 03:03:34'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - SEKBEN.',
    '2026-04-26 03:03:37'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Wadir Utama.',
    '2026-04-26 03:03:39'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Direktur Utama.',
    '2026-04-26 03:03:41'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-04-26 03:28:20'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-05-05 05:09:50'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Pemerintah GarudaUnity - .',
    '2026-05-05 05:09:55'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Bengkel GarudaUnity - Magang.',
    '2026-05-05 05:09:58'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan CMD /addgarkot dengan ID: 3 - karnaval',
    '2026-05-06 15:06:52'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menghapus Dynamic Button ID: 2',
    '2026-05-06 15:12:49'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIPTU.',
    '2026-05-06 15:15:32'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menghapus Dynamic Button ID: 2',
    '2026-05-06 15:17:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Pemerintah GarudaUnity - Magang.',
    '2026-05-06 15:18:57'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - .',
    '2026-05-06 15:19:02'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menghapus Dynamic Button ID: 2',
    '2026-05-06 15:43:12'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Warga - Warga.',
    '2026-05-06 15:44:22'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada  menjadi admin level 6.',
    '2026-05-06 17:39:39'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Jing_Kontol menjadi admin level 5.',
    '2026-05-06 22:18:26'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Jing_Kontol menjadi admin level 6.',
    '2026-05-06 22:18:34'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 18.',
    '2026-05-06 23:29:02'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 18.',
    '2026-05-06 23:29:04'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 20.',
    '2026-05-06 23:29:26'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 18.',
    '2026-05-06 23:30:28'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 20.',
    '2026-05-06 23:30:30'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 21.',
    '2026-05-06 23:30:32'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 14.',
    '2026-05-06 23:32:05'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 14.',
    '2026-05-06 23:32:26'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 14.',
    '2026-05-06 23:32:36'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /giveitem money(500000 amount) kepada pemain Jing_Kontol.',
    '2026-05-06 23:33:06'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem money(500000 amount) kepada pemain Jing_Kontol.',
    '2026-05-06 23:34:52'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /givemoney untuk Ryuxa_Korpse dengan jumlah $99,999.',
    '2026-05-06 23:35:31'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /givemoney untuk Ryuxa_Korpse dengan jumlah $99,999.',
    '2026-05-06 23:35:40'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /givemoney untuk Ryuxa_Korpse dengan jumlah $9,999,999.',
    '2026-05-06 23:35:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /givemoney untuk Jing_Kontol dengan jumlah $100,000.',
    '2026-05-06 23:36:44'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /givemoney untuk Jing_Kontol dengan jumlah $100,000.',
    '2026-05-06 23:37:07'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 14.',
    '2026-05-06 23:38:43'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan CMD /addgarkot dengan ID: 4 - Bandara ',
    '2026-05-06 23:40:57'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 114.',
    '2026-05-06 23:42:25'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 14.',
    '2026-05-06 23:42:29'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setvip {FF0000}Rangers Merah 999 hari kepada akun Jing_Kontol.',
    '2026-05-07 08:53:43'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /giveitem perban(1 amount) kepada pemain Jing_Kontol.',
    '2026-05-07 09:12:13'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Transportasi GarudaUnity - Magang.',
    '2026-05-07 10:28:06'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Pemerintah GarudaUnity - Magang.',
    '2026-05-07 10:28:16'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction EMS Kota GarudaUnity - Training.',
    '2026-05-07 10:28:24'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Transportasi GarudaUnity - Magang.',
    '2026-05-07 10:28:41'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Bengkel GarudaUnity - Magang.',
    '2026-05-07 10:28:48'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Pedagang GarudaUnity - Magang.',
    '2026-05-07 10:28:55'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Pedagang GarudaUnity - Wakil CEO.',
    '2026-05-07 10:29:07'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Pedagang GarudaUnity - CEO.',
    '2026-05-07 10:29:16'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Bengkel GarudaUnity - Kepala Bengkel.',
    '2026-05-07 10:30:16'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Warga - Warga.',
    '2026-05-08 01:10:14'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /giveitem pqncingan(1 amount) kepada pemain Jing_Kontol.',
    '2026-05-08 01:23:49'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /giveitem cacing(100 amount) kepada pemain Jing_Kontol.',
    '2026-05-08 01:24:16'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap Desert Eagle(100 ammo) kepada akun dengan nama Ryuxa_Korpse.',
    '2026-05-08 18:37:22'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap Desert Eagle(200 ammo) kepada akun dengan nama Ryuxa_Korpse.',
    '2026-05-09 22:08:15'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan CMD /addgarkot dengan ID: 5 - Pantat',
    '2026-05-09 23:09:14'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveitem batu bersih (100 amount) kepada pemain Ryuxa_Korpse.',
    '2026-05-13 01:15:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveitem batubersih(100 amount) kepada pemain Ryuxa_Korpse.',
    '2026-05-13 01:15:51'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Ryuxa_Korpse menjadi admin level 7.',
    '2026-05-13 02:36:48'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan CMD /addgarkot dengan ID: 6 - Penambang',
    '2026-05-13 09:57:43'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveitem batukotor(100 amount) kepada pemain Ryuxa_Korpse.',
    '2026-05-14 00:04:24'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveitem batukotor(100 amount) kepada pemain Ryuxa_Korpse.',
    '2026-05-14 00:04:35'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveitem batu(100 amount) kepada pemain Ryuxa_Korpse.',
    '2026-05-14 00:04:38'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - AIPTU.',
    '2026-05-14 00:25:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Pemerintah GarudaUnity - Kepala Divisi.',
    '2026-05-14 00:25:23'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Komisi Disiplin.',
    '2026-05-14 00:25:26'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Transportasi GarudaUnity - Trans CEO.',
    '2026-05-14 00:25:29'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Bengkel GarudaUnity - Wakil Bengkel.',
    '2026-05-14 00:25:33'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap Desert Eagle(500 ammo) kepada akun dengan nama Ryuxa_Korpse.',
    '2026-05-14 10:02:59'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap AK47(500 ammo) kepada akun dengan nama Ryuxa_Korpse.',
    '2026-05-14 10:04:49'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'menggunakan cmd /setmoney untuk Ryuxa_Korpse dengan jumlah $100,000.',
    '2026-05-14 10:58:27'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menghapus Dynamic Button ID: 2',
    '2026-05-14 11:18:57'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIPTU.',
    '2026-05-14 11:22:05'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menghapus Dynamic Button ID: 2',
    '2026-05-14 11:24:13'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menghapus Dynamic Button ID: 2',
    '2026-05-14 11:28:03'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-05-14 12:04:31'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Pemerintah GarudaUnity - Magang.',
    '2026-05-14 12:05:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Komisi Disiplin.',
    '2026-05-14 12:05:21'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-05-14 12:06:37'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Pemerintah GarudaUnity - Kepala Divisi.',
    '2026-05-14 16:35:02'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Bengkel GarudaUnity - Wakil Bengkel.',
    '2026-05-14 16:35:05'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - AIPTU.',
    '2026-05-14 16:35:08'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Komisi Disiplin.',
    '2026-05-14 16:35:11'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Pemerintah GarudaUnity - Kepala Divisi.',
    '2026-05-14 16:42:20'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Komisi Disiplin.',
    '2026-05-14 16:42:25'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'menggunakan cmd /setmoney untuk Ryuxa_Korpse dengan jumlah $100,000.',
    '2026-05-14 16:44:52'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Warga - Warga.',
    '2026-05-14 17:13:37'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-05-14 20:13:32'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-05-15 00:18:14'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - KOMJEN.',
    '2026-05-15 00:18:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Kenou_Sweze menjadi admin level 7.',
    '2026-05-15 00:39:27'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Kenou_Sweze menjadi admin level 6.',
    '2026-05-15 00:39:33'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Kenou_Sweze menjadi admin level 7.',
    '2026-05-15 00:39:37'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Kenou_Sweze',
    'kontollbakar',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Kenou_Sweze menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-05-15 00:41:45'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Boby_Malvyn menjadi admin level 3.',
    '2026-05-15 17:59:15'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Boby_Malvyn menjadi admin level 4.',
    '2026-05-15 17:59:24'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Boby_Malvyn menjadi admin level 5.',
    '2026-05-15 17:59:27'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Boby_Malvyn menjadi admin level 6.',
    '2026-05-15 17:59:39'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Boby_Malvyn',
    'poiboy',
    '{FF0000}Pengurus',
    'Menggunakan cmd /addhouse dengan type rumah Modern id 5.',
    '2026-05-15 18:12:23'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Boby_Malvyn',
    'poiboy',
    '{FF0000}Pengurus',
    'Menggunakan cmd /addhouse dengan type rumah Modern id 6.',
    '2026-05-15 18:15:33'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Boby_Malvyn',
    'poiboy',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setvip {FF0000}Rangers Merah 0 hari kepada akun Boby_Malvyn.',
    '2026-05-15 18:15:53'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Boby_Malvyn',
    'poiboy',
    '{FF0000}Pengurus',
    'Menggunakan cmd /edithouse [delete] pada House ID: 5.',
    '2026-05-15 18:16:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /edithouse [delete] pada House ID: 6.',
    '2026-05-15 18:18:47'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: arrestrecord
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: atms
# ------------------------------------------------------------

INSERT INTO
  `actors` (
    `ID`,
    `Skin`,
    `Anim`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `PosA`,
    `Name`,
    `World`,
    `Interior`
  )
VALUES
  (
    1,
    93,
    384,
    1160.98,
    -1635.43,
    -26.7109,
    90.6856,
    'Melisa',
    3,
    3
  );
INSERT INTO
  `actors` (
    `ID`,
    `Skin`,
    `Anim`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `PosA`,
    `Name`,
    `World`,
    `Interior`
  )
VALUES
  (
    6,
    140,
    738,
    1160.99,
    -1640.24,
    -26.7109,
    85.0629,
    'Reyka',
    3,
    3
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: adminlogs
# ------------------------------------------------------------

INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan Command /mingrilcuy',
    '2025-01-31 00:05:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction EMS Kota Java - .',
    '2025-01-31 00:07:02'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'John_Carl',
    'Kyzyyy',
    '{FF0000}Management',
    'Menggunakan Command /mingrilcuy',
    '2025-01-31 01:41:27'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'John_Carl',
    'Kyzyyy',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada John_Carl menjadi Faction Pemerintah Java - .',
    '2025-01-31 01:43:28'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Chymocii_Ruby menjadi admin level 6.',
    '2025-01-31 14:00:04'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /givemoneyall dengan jumlah $500.',
    '2025-01-31 14:05:21'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /makepv membuat kendaraan Sultan dan diberikan kepada Zuqqi_Daneswara.',
    '2025-01-31 14:10:16'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /makepv membuat kendaraan Sultan dan diberikan kepada Jackson_Sentison.',
    '2025-01-31 14:10:28'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /addhouse dengan type rumah  id 0.',
    '2025-01-31 15:52:17'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /givemoneyall dengan jumlah $500.',
    '2025-01-31 16:01:05'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'menggunakan cmd /setmoney untuk Zuqqi_Daneswara dengan jumlah $100,000.',
    '2025-01-31 16:06:39'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Dafa_Escobar menjadi admin level 6.',
    '2025-01-31 19:49:21'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem ak47 (1 amount) kepada pemain Dafa_Escobar.',
    '2025-01-31 20:29:54'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /explode kepada Dafa_Escobar.',
    '2025-01-31 20:31:09'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /explode kepada singkong.',
    '2025-01-31 20:31:22'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /makepv membuat kendaraan Infernus dan diberikan kepada Zuqqi_Daneswara.',
    '2025-01-31 22:04:43'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /addhouse dengan type rumah Standart id 1.',
    '2025-01-31 22:14:23'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /edithouse [type] Modern pada House ID: 1.',
    '2025-01-31 22:14:39'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setvip {FF0000}Rangers Merah 0 hari kepada akun Zuqqi_Daneswara.',
    '2025-01-31 22:15:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /edithouse [owner] pada House ID: milik owner menjadi milik -.',
    '2025-01-31 22:15:33'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /edithouse [delete] pada House ID: 1.',
    '2025-01-31 22:16:25'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /addhouse dengan type rumah  id 1.',
    '2025-01-31 22:16:34'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /aimportveh membuat kendaraan Infernus dan diberikan kepada Zuqqi_Daneswara.',
    '2025-02-01 02:56:58'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem ammk(1 amount) kepada pemain Dafa_Escobar.',
    '2025-02-01 16:51:37'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem ammo(1 amount) kepada pemain Dafa_Escobar.',
    '2025-02-01 16:51:39'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setvip {FF0000}Rangers Merah 10 hari kepada akun Dafa_Escobar.',
    '2025-02-01 16:54:15'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /aimportveh membuat kendaraan Infernus dan diberikan kepada Zuqqi_Daneswara.',
    '2025-02-02 00:45:05'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap Rocket Launcher(100 ammo) kepada akun dengan nama Zuqqi_Daneswara.',
    '2025-02-02 01:03:38'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Bengkel Java - .',
    '2025-02-02 04:54:14'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Transportasi Java - .',
    '2025-02-02 04:54:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction EMS Kota Java - .',
    '2025-02-02 04:54:25'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Pedagang Java - .',
    '2025-02-02 04:54:30'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setitem Tool kit(1 amount) kepada pemain Zuqqi_Daneswara.',
    '2025-02-02 06:58:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /explode kepada ahmazuqi.',
    '2025-02-02 07:01:07'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction EMS Kota Java - .',
    '2025-02-02 07:36:10'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /aimportveh membuat kendaraan Infernus dan diberikan kepada Zuqqi_Daneswara.',
    '2025-02-02 07:37:32'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /customnumber untuk mengubah nomor telepon Zuqqi_Daneswara menjadi 082146860872.',
    '2025-02-03 15:14:26'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem money(30000 amount) kepada pemain Kurayami_Chitato.',
    '2025-02-03 17:08:15'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'menggunakan cmd /setmoney untuk Kurayami_Chitato dengan jumlah $25,000.',
    '2025-02-03 17:08:27'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem pizza(20 amount) kepada pemain Kurayami_Chitato.',
    '2025-02-03 17:08:42'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /makepv membuat kendaraan Sultan dan diberikan kepada Kurayami_Chitato.',
    '2025-02-03 17:10:17'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem hendphone(1 amount) kepada pemain Dafa_Escobar.',
    '2025-02-03 17:11:04'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /explode kepada singkong.',
    '2025-02-03 17:20:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /explode kepada Chymocii_Ruby.',
    '2025-02-03 17:20:50'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /aimportveh membuat kendaraan Infernus dan diberikan kepada Zuqqi_Daneswara.',
    '2025-02-03 19:38:14'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Warga - Warga.',
    '2025-02-03 19:59:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Kepolisian Java - KOMJEN.',
    '2025-02-03 20:00:07'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /edithouse [type] Mansion pada House ID: 0.',
    '2025-02-03 18:00:36'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction EMS Kota Java - .',
    '2025-02-03 20:12:58'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /aimportveh membuat kendaraan Infernus dan diberikan kepada Zuqqi_Daneswara.',
    '2025-02-03 20:18:13'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Mazuqi_Alexandra',
    'mrzqii',
    '{FF0000}Management',
    'Menggunakan Command /mingrilcuy',
    '2025-02-05 06:16:33'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /jail kepada pemain Farel_Hazem selama 2 menit + $0 denda',
    '2025-02-05 11:05:23'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Chymocii_Ruby',
    'Chimoci',
    '{FF0000}Pengurus',
    'menggunakan cmd /setmoney untuk Chymocii_Ruby dengan jumlah $1,000,000.',
    '2025-02-05 11:39:06'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{00FF00}The Stars',
    'Menggunakan cmd /aimportveh membuat kendaraan Infernus dan diberikan kepada Chymocii_Ruby.',
    '2025-02-05 11:43:35'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /makepv membuat kendaraan Sultan dan diberikan kepada Farel_Hazem.',
    '2025-02-05 12:00:38'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /makepv membuat kendaraan NRG-500 dan diberikan kepada Dafa_Escobar.',
    '2025-02-05 12:06:39'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /aimportveh membuat kendaraan Sultan dan diberikan kepada Farel_Hazem.',
    '2025-02-05 12:11:30'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Chymocii_Ruby menjadi Faction Bengkel Java - .',
    '2025-02-05 12:19:56'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Chymocii_Ruby menjadi Faction Pedagang Java - .',
    '2025-02-05 12:19:59'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Mazuqi_Alexandra',
    'mrzqii',
    '{FF0000}Management',
    'Menggunakan cmd /addhouse dengan type rumah  id 2.',
    '2025-02-05 12:23:09'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Bengkel Java - .',
    '2025-02-05 12:25:24'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Pedagang Java - .',
    '2025-02-05 12:25:32'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Chymocii_Ruby menjadi Faction Pedagang Java - .',
    '2025-02-05 12:28:03'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Bengkel Java - .',
    '2025-02-05 12:30:23'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Pedagang Java - .',
    '2025-02-05 12:31:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Chymocii_Ruby',
    'Chimoci',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Farel_Hazem menjadi Faction Pedagang Java - Wakil CEO.',
    '2025-02-05 12:31:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Pedagang Java - CEO.',
    '2025-02-05 12:32:30'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Pedagang Java - CEO.',
    '2025-02-05 12:32:36'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Chymocii_Ruby menjadi Faction Pedagang Java - CEO.',
    '2025-02-05 12:32:50'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Pedagang Java - Wakil CEO.',
    '2025-02-05 12:32:55'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Pedagang Java - Manager.',
    '2025-02-05 12:33:01'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Chymocii_Ruby',
    'Chimoci',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Kenzio_Alvaro menjadi Faction Pedagang Java - Magang.',
    '2025-02-05 12:37:18'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan CMD /addgarkot dengan ID: 0 - Balkot',
    '2025-02-05 12:45:07'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /addhouse dengan type rumah Modern id 3.',
    '2025-02-05 12:48:08'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /addhouse dengan type rumah Modern id 4.',
    '2025-02-05 12:50:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /aimportveh membuat kendaraan Infernus dan diberikan kepada Zuqqi_Daneswara.',
    '2025-02-05 13:08:48'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem money(20000 amount) kepada pemain Farel_Hazem.',
    '2025-02-05 13:32:21'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'menggunakan cmd /setmoney untuk Farel_Hazem dengan jumlah $20,000.',
    '2025-02-05 13:32:29'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /explode kepada Dafa_Escobar.',
    '2025-02-05 13:48:04'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'menggunakan cmd /setmoney untuk Dafa_Escobar dengan jumlah $20,000.',
    '2025-02-05 14:09:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Kepolisian Java - IPDA.',
    '2025-02-05 14:11:54'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /giveweap Desert Eagle(200 ammo) kepada akun dengan nama Dafa_Escobar.',
    '2025-02-06 15:50:26'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    '{FF0000}Pengurus',
    'Menggunakan cmd /giveweap AK47(200 ammo) kepada akun dengan nama Dafa_Escobar.',
    '2025-02-06 15:50:51'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Arya_Wiguna',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan Command /mingrilcuy',
    '2025-02-06 16:32:57'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction EMS Kota Java - Komisi Umum.',
    '2025-02-06 16:48:46'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Zuqqi_Daneswara menjadi Faction Transportasi Java - .',
    '2025-02-06 16:48:49'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Mazuqi_Alexandra',
    'mrzqii',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Mazuqi_Alexandra menjadi Faction EMS Kota Java - SEKBEN.',
    '2025-02-07 10:09:53'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap Desert Eagle(100 ammo) kepada akun dengan nama Ryuxa_Korpse.',
    '2026-04-20 17:04:30'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setvip {FF0000}Rangers Merah 0 hari kepada akun Ryuxa_Korpse.',
    '2026-04-20 18:36:52'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap Desert Eagle(200 ammo) kepada akun dengan nama Ryuxa_Korpse.',
    '2026-04-20 18:37:33'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap Desert Eagle(500 ammo) kepada akun dengan nama Ryuxa_Korpse.',
    '2026-04-21 18:06:51'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan CMD /addgarkot dengan ID: 1 - job container',
    '2026-04-21 18:17:41'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 1.',
    '2026-04-21 18:20:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 0.',
    '2026-04-21 18:20:50'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-04-26 01:16:01'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-04-26 01:16:08'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan CMD /addgarkot dengan ID: 2 - RUMAH SAKIT',
    '2026-04-26 01:23:43'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Pemerintah GarudaUnity - .',
    '2026-04-26 03:02:35'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - .',
    '2026-04-26 03:02:38'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Perawat.',
    '2026-04-26 03:03:30'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Dokter Umum.',
    '2026-04-26 03:03:32'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Dokter Spesialis.',
    '2026-04-26 03:03:33'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Komisi Umum.',
    '2026-04-26 03:03:34'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - SEKBEN.',
    '2026-04-26 03:03:37'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Wadir Utama.',
    '2026-04-26 03:03:39'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Direktur Utama.',
    '2026-04-26 03:03:41'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-04-26 03:28:20'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-05-05 05:09:50'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Pemerintah GarudaUnity - .',
    '2026-05-05 05:09:55'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Bengkel GarudaUnity - Magang.',
    '2026-05-05 05:09:58'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan CMD /addgarkot dengan ID: 3 - karnaval',
    '2026-05-06 15:06:52'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menghapus Dynamic Button ID: 2',
    '2026-05-06 15:12:49'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIPTU.',
    '2026-05-06 15:15:32'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menghapus Dynamic Button ID: 2',
    '2026-05-06 15:17:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Pemerintah GarudaUnity - Magang.',
    '2026-05-06 15:18:57'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - .',
    '2026-05-06 15:19:02'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menghapus Dynamic Button ID: 2',
    '2026-05-06 15:43:12'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Warga - Warga.',
    '2026-05-06 15:44:22'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada  menjadi admin level 6.',
    '2026-05-06 17:39:39'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Jing_Kontol menjadi admin level 5.',
    '2026-05-06 22:18:26'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Jing_Kontol menjadi admin level 6.',
    '2026-05-06 22:18:34'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 18.',
    '2026-05-06 23:29:02'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 18.',
    '2026-05-06 23:29:04'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 20.',
    '2026-05-06 23:29:26'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 18.',
    '2026-05-06 23:30:28'
  );
INSERT INTO
  `atms` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `posrx`,
    `posry`,
    `posrz`,
    `interior`,
    `world`
  )
VALUES
  (0, 1680.16, -2335.94, 13.5469, 0, 0, 179.9, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: badside_brankas
# ------------------------------------------------------------

INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 20.',
    '2026-05-06 23:30:30'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 21.',
    '2026-05-06 23:30:32'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 14.',
    '2026-05-06 23:32:05'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 14.',
    '2026-05-06 23:32:26'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 14.',
    '2026-05-06 23:32:36'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /giveitem money(500000 amount) kepada pemain Jing_Kontol.',
    '2026-05-06 23:33:06'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setitem money(500000 amount) kepada pemain Jing_Kontol.',
    '2026-05-06 23:34:52'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /givemoney untuk Ryuxa_Korpse dengan jumlah $99,999.',
    '2026-05-06 23:35:31'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /givemoney untuk Ryuxa_Korpse dengan jumlah $99,999.',
    '2026-05-06 23:35:40'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /givemoney untuk Ryuxa_Korpse dengan jumlah $9,999,999.',
    '2026-05-06 23:35:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /givemoney untuk Jing_Kontol dengan jumlah $100,000.',
    '2026-05-06 23:36:44'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /givemoney untuk Jing_Kontol dengan jumlah $100,000.',
    '2026-05-06 23:37:07'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 14.',
    '2026-05-06 23:38:43'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan CMD /addgarkot dengan ID: 4 - Bandara ',
    '2026-05-06 23:40:57'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 114.',
    '2026-05-06 23:42:25'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /deletepv menghapus kendaraan vID: 14.',
    '2026-05-06 23:42:29'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setvip {FF0000}Rangers Merah 999 hari kepada akun Jing_Kontol.',
    '2026-05-07 08:53:43'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /giveitem perban(1 amount) kepada pemain Jing_Kontol.',
    '2026-05-07 09:12:13'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Transportasi GarudaUnity - Magang.',
    '2026-05-07 10:28:06'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Pemerintah GarudaUnity - Magang.',
    '2026-05-07 10:28:16'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction EMS Kota GarudaUnity - Training.',
    '2026-05-07 10:28:24'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Transportasi GarudaUnity - Magang.',
    '2026-05-07 10:28:41'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Bengkel GarudaUnity - Magang.',
    '2026-05-07 10:28:48'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Pedagang GarudaUnity - Magang.',
    '2026-05-07 10:28:55'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Pedagang GarudaUnity - Wakil CEO.',
    '2026-05-07 10:29:07'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Pedagang GarudaUnity - CEO.',
    '2026-05-07 10:29:16'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Bengkel GarudaUnity - Kepala Bengkel.',
    '2026-05-07 10:30:16'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Warga - Warga.',
    '2026-05-08 01:10:14'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /giveitem pqncingan(1 amount) kepada pemain Jing_Kontol.',
    '2026-05-08 01:23:49'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /giveitem cacing(100 amount) kepada pemain Jing_Kontol.',
    '2026-05-08 01:24:16'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap Desert Eagle(100 ammo) kepada akun dengan nama Ryuxa_Korpse.',
    '2026-05-08 18:37:22'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap Desert Eagle(200 ammo) kepada akun dengan nama Ryuxa_Korpse.',
    '2026-05-09 22:08:15'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan CMD /addgarkot dengan ID: 5 - Pantat',
    '2026-05-09 23:09:14'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveitem batu bersih (100 amount) kepada pemain Ryuxa_Korpse.',
    '2026-05-13 01:15:47'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveitem batubersih(100 amount) kepada pemain Ryuxa_Korpse.',
    '2026-05-13 01:15:51'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Ryuxa_Korpse menjadi admin level 7.',
    '2026-05-13 02:36:48'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan CMD /addgarkot dengan ID: 6 - Penambang',
    '2026-05-13 09:57:43'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveitem batukotor(100 amount) kepada pemain Ryuxa_Korpse.',
    '2026-05-14 00:04:24'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveitem batukotor(100 amount) kepada pemain Ryuxa_Korpse.',
    '2026-05-14 00:04:35'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveitem batu(100 amount) kepada pemain Ryuxa_Korpse.',
    '2026-05-14 00:04:38'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - AIPTU.',
    '2026-05-14 00:25:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Pemerintah GarudaUnity - Kepala Divisi.',
    '2026-05-14 00:25:23'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Komisi Disiplin.',
    '2026-05-14 00:25:26'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Transportasi GarudaUnity - Trans CEO.',
    '2026-05-14 00:25:29'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Bengkel GarudaUnity - Wakil Bengkel.',
    '2026-05-14 00:25:33'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap Desert Eagle(500 ammo) kepada akun dengan nama Ryuxa_Korpse.',
    '2026-05-14 10:02:59'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /giveweap AK47(500 ammo) kepada akun dengan nama Ryuxa_Korpse.',
    '2026-05-14 10:04:49'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'menggunakan cmd /setmoney untuk Ryuxa_Korpse dengan jumlah $100,000.',
    '2026-05-14 10:58:27'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menghapus Dynamic Button ID: 2',
    '2026-05-14 11:18:57'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIPTU.',
    '2026-05-14 11:22:05'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menghapus Dynamic Button ID: 2',
    '2026-05-14 11:24:13'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menghapus Dynamic Button ID: 2',
    '2026-05-14 11:28:03'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-05-14 12:04:31'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Pemerintah GarudaUnity - Magang.',
    '2026-05-14 12:05:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Komisi Disiplin.',
    '2026-05-14 12:05:21'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-05-14 12:06:37'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Pemerintah GarudaUnity - Kepala Divisi.',
    '2026-05-14 16:35:02'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Bengkel GarudaUnity - Wakil Bengkel.',
    '2026-05-14 16:35:05'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - AIPTU.',
    '2026-05-14 16:35:08'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Komisi Disiplin.',
    '2026-05-14 16:35:11'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Pemerintah GarudaUnity - Kepala Divisi.',
    '2026-05-14 16:42:20'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction EMS Kota GarudaUnity - Komisi Disiplin.',
    '2026-05-14 16:42:25'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'menggunakan cmd /setmoney untuk Ryuxa_Korpse dengan jumlah $100,000.',
    '2026-05-14 16:44:52'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setfaction kepada Jing_Kontol menjadi Faction Warga - Warga.',
    '2026-05-14 17:13:37'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-05-14 20:13:32'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-05-15 00:18:14'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Ryuxa_Korpse menjadi Faction Kepolisian GarudaUnity - KOMJEN.',
    '2026-05-15 00:18:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Kenou_Sweze menjadi admin level 7.',
    '2026-05-15 00:39:27'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Kenou_Sweze menjadi admin level 6.',
    '2026-05-15 00:39:33'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Kenou_Sweze menjadi admin level 7.',
    '2026-05-15 00:39:37'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Kenou_Sweze',
    'kontollbakar',
    '{FF0000}Management',
    'Menggunakan cmd /setfaction kepada Kenou_Sweze menjadi Faction Kepolisian GarudaUnity - BRIGJEN.',
    '2026-05-15 00:41:45'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Boby_Malvyn menjadi admin level 3.',
    '2026-05-15 17:59:15'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Boby_Malvyn menjadi admin level 4.',
    '2026-05-15 17:59:24'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Boby_Malvyn menjadi admin level 5.',
    '2026-05-15 17:59:27'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /setadmin kepada Boby_Malvyn menjadi admin level 6.',
    '2026-05-15 17:59:39'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Boby_Malvyn',
    'poiboy',
    '{FF0000}Pengurus',
    'Menggunakan cmd /addhouse dengan type rumah Modern id 5.',
    '2026-05-15 18:12:23'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Boby_Malvyn',
    'poiboy',
    '{FF0000}Pengurus',
    'Menggunakan cmd /addhouse dengan type rumah Modern id 6.',
    '2026-05-15 18:15:33'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Boby_Malvyn',
    'poiboy',
    '{FF0000}Pengurus',
    'Menggunakan cmd /setvip {FF0000}Rangers Merah 0 hari kepada akun Boby_Malvyn.',
    '2026-05-15 18:15:53'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Boby_Malvyn',
    'poiboy',
    '{FF0000}Pengurus',
    'Menggunakan cmd /edithouse [delete] pada House ID: 5.',
    '2026-05-15 18:16:19'
  );
INSERT INTO
  `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    '{FF0000}Management',
    'Menggunakan cmd /edithouse [delete] pada House ID: 6.',
    '2026-05-15 18:18:47'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: arrestrecord
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: bengkel_brankas
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: atms
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: bike_rentals
# ------------------------------------------------------------

INSERT INTO
  `atms` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `posrx`,
    `posry`,
    `posrz`,
    `interior`,
    `world`
  )
VALUES
  (0, 1680.16, -2335.94, 13.5469, 0, 0, 179.9, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: badside_brankas
# ------------------------------------------------------------

INSERT INTO
  `bike_rentals` (
    `RentID`,
    `RentalX`,
    `RentalY`,
    `RentalZ`,
    `RentSpawnX`,
    `RentSpawnY`,
    `RentSpawnZ`,
    `RentSpawnA`,
    `RentType`,
    `RentTime`,
    `RentInterior`,
    `RentVW`
  )
VALUES
  (
    0,
    1685.29,
    -2312.63,
    13.5469,
    1697.32,
    -2316.46,
    13.3828,
    88.2552,
    1,
    1800,
    0,
    0
  );
INSERT INTO
  `bike_rentals` (
    `RentID`,
    `RentalX`,
    `RentalY`,
    `RentalZ`,
    `RentSpawnX`,
    `RentSpawnY`,
    `RentSpawnZ`,
    `RentSpawnA`,
    `RentType`,
    `RentTime`,
    `RentInterior`,
    `RentVW`
  )
VALUES
  (
    1,
    376.942,
    -2019.83,
    7.83594,
    372.21,
    -2016.91,
    7.67188,
    358.964,
    1,
    1800,
    0,
    0
  );
INSERT INTO
  `bike_rentals` (
    `RentID`,
    `RentalX`,
    `RentalY`,
    `RentalZ`,
    `RentSpawnX`,
    `RentSpawnY`,
    `RentSpawnZ`,
    `RentSpawnA`,
    `RentType`,
    `RentTime`,
    `RentInterior`,
    `RentVW`
  )
VALUES
  (
    2,
    147.719,
    -1905.43,
    3.77344,
    135.524,
    -1907.35,
    -0.631321,
    157.835,
    2,
    1800,
    0,
    0
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: blacklist_players
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: bengkel_brankas
# ------------------------------------------------------------

INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    1,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    2,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    3,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    4,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    5,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    6,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    7,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    8,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    9,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    10,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    11,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    12,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    13,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    14,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    15,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    16,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    17,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    18,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    19,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    20,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    21,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    22,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    23,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    24,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    25,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    26,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    27,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    28,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    29,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    30,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    31,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: brankas_bengkel
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: bike_rentals
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: brankas_ems
# ------------------------------------------------------------

INSERT INTO
  `bike_rentals` (
    `RentID`,
    `RentalX`,
    `RentalY`,
    `RentalZ`,
    `RentSpawnX`,
    `RentSpawnY`,
    `RentSpawnZ`,
    `RentSpawnA`,
    `RentType`,
    `RentTime`,
    `RentInterior`,
    `RentVW`
  )
VALUES
  (
    0,
    1685.29,
    -2312.63,
    13.5469,
    1697.32,
    -2316.46,
    13.3828,
    88.2552,
    1,
    1800,
    0,
    0
  );
INSERT INTO
  `bike_rentals` (
    `RentID`,
    `RentalX`,
    `RentalY`,
    `RentalZ`,
    `RentSpawnX`,
    `RentSpawnY`,
    `RentSpawnZ`,
    `RentSpawnA`,
    `RentType`,
    `RentTime`,
    `RentInterior`,
    `RentVW`
  )
VALUES
  (
    1,
    376.942,
    -2019.83,
    7.83594,
    372.21,
    -2016.91,
    7.67188,
    358.964,
    1,
    1800,
    0,
    0
  );
INSERT INTO
  `bike_rentals` (
    `RentID`,
    `RentalX`,
    `RentalY`,
    `RentalZ`,
    `RentSpawnX`,
    `RentSpawnY`,
    `RentSpawnZ`,
    `RentSpawnA`,
    `RentType`,
    `RentTime`,
    `RentInterior`,
    `RentVW`
  )
VALUES
  (
    2,
    147.719,
    -1905.43,
    3.77344,
    135.524,
    -1907.35,
    -0.631321,
    157.835,
    2,
    1800,
    0,
    0
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: blacklist_players
# ------------------------------------------------------------

INSERT INTO
  `brankas_ems` (`id`, `moneysamd`, `medkit`, `pillstress`, `bandage`)
VALUES
  (0, 1000, 3558, 2836, 1745);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: brankas_gojek
# ------------------------------------------------------------

INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    1,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    2,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    3,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    4,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    5,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    6,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    7,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    8,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    9,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    10,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    11,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    12,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    13,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    14,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    15,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    16,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    17,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    18,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    19,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    20,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    21,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    22,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    23,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    24,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    25,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    26,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    27,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    28,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    29,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    30,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );
INSERT INTO
  `blacklist_players` (
    `PID`,
    `PoliceIssuer`,
    `PoliceIssuerRank`,
    `PoliceReason`,
    `PoliceDuration`,
    `PemerintahIssuer`,
    `PemerintahIssuerRank`,
    `PemerintahReason`,
    `PemerintahDuration`,
    `EMSIssuer`,
    `EMSIssuerRank`,
    `EMSReason`,
    `EMSDuration`,
    `BengkelIssuer`,
    `BengkelIssuerRank`,
    `BengkelReason`,
    `BengkelDuration`,
    `PedagangIssuer`,
    `PedagangIssuerRank`,
    `PedagangReason`,
    `PedagangDuration`
  )
VALUES
  (
    31,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0,
    '',
    '',
    '',
    0
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: brankas_bengkel
# ------------------------------------------------------------

INSERT INTO
  `brankas_gojek` (`id`, `moneygojek`)
VALUES
  (0, 194000);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: brankas_lounges
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: brankas_ems
# ------------------------------------------------------------

INSERT INTO
  `brankas_lounges` (
    `id`,
    `sambal`,
    `beras`,
    `gula`,
    `garam`,
    `ikan`,
    `ayamfillet`,
    `susuolahan`,
    `airmineral`,
    `nasigoreng`,
    `bakso`,
    `nasipecel`,
    `buburpedas`,
    `susufresh`,
    `esteh`,
    `kopikenangan`,
    `cochomatcha`,
    `moneypedagang`
  )
VALUES
  (
    0,
    950,
    958,
    980,
    970,
    968,
    1000,
    1000,
    980,
    1000,
    1000,
    1000,
    1000,
    1000,
    1000,
    1000,
    1000,
    1000
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: brankas_police
# ------------------------------------------------------------

INSERT INTO
  `brankas_ems` (`id`, `moneysamd`, `medkit`, `pillstress`, `bandage`)
VALUES
  (0, 1000, 3558, 2836, 1745);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: brankas_gojek
# ------------------------------------------------------------

INSERT INTO
  `brankas_police` (`id`, `sapdmoney`)
VALUES
  (0, 151205);
INSERT INTO
  `brankas_police` (`id`, `sapdmoney`)
VALUES
  (0, 151205);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: bulletin
# ------------------------------------------------------------

INSERT INTO
  `brankas_gojek` (`id`, `moneygojek`)
VALUES
  (0, 194000);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: brankas_lounges
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: business
# ------------------------------------------------------------

INSERT INTO
  `brankas_lounges` (
    `id`,
    `sambal`,
    `beras`,
    `gula`,
    `garam`,
    `ikan`,
    `ayamfillet`,
    `susuolahan`,
    `airmineral`,
    `nasigoreng`,
    `bakso`,
    `nasipecel`,
    `buburpedas`,
    `susufresh`,
    `esteh`,
    `kopikenangan`,
    `cochomatcha`,
    `moneypedagang`
  )
VALUES
  (
    0,
    950,
    958,
    980,
    970,
    968,
    1000,
    1000,
    980,
    1000,
    1000,
    1000,
    1000,
    1000,
    1000,
    1000,
    1000,
    1000
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: brankas_police
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: buttons
# ------------------------------------------------------------

INSERT INTO
  `brankas_police` (`id`, `sapdmoney`)
VALUES
  (0, 151205);
INSERT INTO
  `brankas_police` (`id`, `sapdmoney`)
VALUES
  (0, 151205);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: bulletin
# ------------------------------------------------------------

INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    0,
    3,
    0,
    -1,
    -1,
    971,
    0,
    0,
    5,
    1288.24,
    749.779,
    11.4903,
    0,
    0,
    89.5001,
    1291.6,
    749.634,
    11.0703,
    0,
    0,
    0,
    1291.6,
    749.634,
    4.58028,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    1,
    1,
    0,
    2,
    -1,
    11327,
    0,
    0,
    4,
    -1852.17,
    -1627.04,
    22.4197,
    0,
    0,
    0,
    -1857.4,
    -1627.02,
    22.9173,
    0,
    0,
    89.4,
    -1857.4,
    -1627.02,
    19.1672,
    0,
    0,
    89.4
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    3,
    0,
    0,
    -1,
    -1,
    19302,
    0,
    0,
    1,
    830.098,
    -2017.46,
    13.2772,
    0,
    0,
    -177.8,
    828.74,
    -2017.5,
    13.1472,
    0,
    0,
    0,
    828.74,
    -2017.5,
    10.4972,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    4,
    0,
    0,
    1,
    -1,
    19303,
    1,
    1,
    1,
    -792.876,
    495.755,
    1372.27,
    0,
    0,
    88.8,
    -791.871,
    495.3,
    1372.03,
    0,
    0,
    0,
    -790.599,
    495.238,
    1371.96,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    6,
    0,
    0,
    -1,
    -1,
    2634,
    1,
    3,
    1,
    961.913,
    -4.53518,
    1001.66,
    0,
    0,
    0,
    961.034,
    -4.4087,
    1001.32,
    0,
    0,
    -179.8,
    961.034,
    -4.4087,
    998.587,
    0,
    0,
    -179.8
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    8,
    0,
    0,
    -1,
    -1,
    19336,
    0,
    0,
    1,
    165.126,
    -1962.69,
    4.25965,
    0,
    0,
    -124.1,
    155.136,
    -1959.22,
    2.73965,
    0,
    0,
    0,
    155.136,
    -1959.22,
    53.9597,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    9,
    3,
    0,
    -1,
    -1,
    3089,
    0,
    0,
    3,
    1250.51,
    -1312.25,
    1061.71,
    0,
    0,
    179.3,
    1250.88,
    -1312.28,
    1061.31,
    0,
    0,
    0,
    1249.36,
    -1312.28,
    1061.31,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    12,
    6,
    6,
    -1,
    -1,
    3089,
    0,
    0,
    3,
    2877.14,
    -1997.35,
    11.5684,
    0,
    0,
    -0.300005,
    2877.21,
    -1998.86,
    11.3184,
    0,
    0,
    89.8,
    2877.21,
    -2000.31,
    11.3184,
    0,
    0,
    89.8
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    13,
    1,
    3,
    -1,
    -1,
    3089,
    0,
    0,
    2.5,
    238.403,
    1873.31,
    12.0109,
    0,
    0,
    -89.8999,
    238.439,
    1873.06,
    11.2809,
    0,
    0,
    -90,
    238.439,
    1874.62,
    11.2809,
    0,
    0,
    -90
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    14,
    1,
    1,
    -1,
    -1,
    19857,
    0,
    0,
    2.5,
    240.337,
    1862.78,
    14.3773,
    0,
    0,
    178.9,
    238.583,
    1862.77,
    14.3602,
    0,
    0,
    0,
    237.023,
    1862.77,
    14.3602,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    15,
    1,
    3,
    -1,
    -1,
    3089,
    0,
    0,
    2.5,
    248.159,
    1842.12,
    9.30269,
    0,
    0,
    -179.9,
    248.596,
    1842.12,
    9.01345,
    0,
    0,
    0,
    250.136,
    1842.12,
    9.01345,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    16,
    1,
    3,
    -1,
    -1,
    3089,
    0,
    0,
    2.5,
    295.629,
    1821.66,
    8.41052,
    0,
    0,
    0,
    295.977,
    1821.67,
    7.98052,
    0,
    0,
    0,
    294.477,
    1821.67,
    7.98052,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    27,
    1,
    1,
    -1,
    -1,
    3089,
    6,
    6,
    3,
    1498.19,
    -2853.07,
    1591.98,
    0,
    0,
    -90,
    1498.23,
    -2854.9,
    1591.7,
    0,
    0,
    90,
    1498.23,
    -2856.32,
    1591.7,
    0,
    0,
    90
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    28,
    1,
    1,
    -1,
    -1,
    3089,
    6,
    6,
    3,
    1497.69,
    -2872.78,
    1591.96,
    0,
    0,
    179.9,
    1495.9,
    -2872.84,
    1591.73,
    0,
    0,
    0,
    1497.36,
    -2872.84,
    1591.73,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    29,
    6,
    6,
    -1,
    -1,
    3089,
    0,
    0,
    3,
    2882.73,
    -1998.6,
    16.4684,
    0,
    0,
    -90,
    2882.8,
    -1996.86,
    16.2084,
    0,
    0,
    -89.7,
    2882.81,
    -1998.53,
    16.2084,
    0,
    0,
    -89.7
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    30,
    6,
    6,
    -1,
    -1,
    10575,
    0,
    0,
    5,
    2869.03,
    -1988.4,
    11.4916,
    0,
    0,
    0,
    2868.72,
    -1991.26,
    12.1816,
    0,
    0,
    0,
    2868.72,
    -1991.26,
    8.25155,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    31,
    6,
    6,
    -1,
    -1,
    11416,
    0,
    0,
    5,
    2876.9,
    -2003.1,
    11.3684,
    0,
    0,
    -92.4001,
    2875.04,
    -2004.71,
    11.1384,
    0,
    0,
    90.5,
    2875.04,
    -2004.71,
    8.05835,
    0,
    0,
    90.5
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    32,
    6,
    6,
    -1,
    -1,
    2963,
    0,
    0,
    5,
    2894.97,
    -2003.58,
    11.5384,
    0,
    0,
    93.5,
    2896.7,
    -2004.22,
    11.2784,
    0,
    0,
    89.4,
    2896.7,
    -2004.22,
    7.96837,
    0,
    0,
    89.4
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    33,
    6,
    6,
    -1,
    -1,
    11416,
    0,
    0,
    5,
    2898.35,
    -1989.84,
    11.6184,
    0,
    0,
    -93.0001,
    2898.64,
    -1992.68,
    11.3684,
    0,
    0,
    0,
    2898.64,
    -1992.68,
    8.07835,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    37,
    0,
    0,
    -1,
    -1,
    9241,
    0,
    0,
    10,
    -1482.87,
    709.68,
    6.00663,
    0,
    0,
    87.5,
    -1464.27,
    697.807,
    -11.0497,
    0,
    0,
    -89.5,
    -1464.27,
    697.807,
    1.94031,
    0,
    0,
    -87.2999
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    38,
    0,
    0,
    -1,
    -1,
    19859,
    0,
    0,
    5,
    847.291,
    -1368.46,
    22.9753,
    0,
    0,
    88.4,
    847.242,
    -1368.11,
    22.7722,
    0,
    0,
    90.3999,
    847.23,
    -1366.54,
    22.7722,
    0,
    0,
    90.3999
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: capres
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: business
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: charges
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: buttons
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: clothes_wardrobe
# ------------------------------------------------------------

INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    0,
    3,
    0,
    -1,
    -1,
    971,
    0,
    0,
    5,
    1288.24,
    749.779,
    11.4903,
    0,
    0,
    89.5001,
    1291.6,
    749.634,
    11.0703,
    0,
    0,
    0,
    1291.6,
    749.634,
    4.58028,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    1,
    1,
    0,
    2,
    -1,
    11327,
    0,
    0,
    4,
    -1852.17,
    -1627.04,
    22.4197,
    0,
    0,
    0,
    -1857.4,
    -1627.02,
    22.9173,
    0,
    0,
    89.4,
    -1857.4,
    -1627.02,
    19.1672,
    0,
    0,
    89.4
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    3,
    0,
    0,
    -1,
    -1,
    19302,
    0,
    0,
    1,
    830.098,
    -2017.46,
    13.2772,
    0,
    0,
    -177.8,
    828.74,
    -2017.5,
    13.1472,
    0,
    0,
    0,
    828.74,
    -2017.5,
    10.4972,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    4,
    0,
    0,
    1,
    -1,
    19303,
    1,
    1,
    1,
    -792.876,
    495.755,
    1372.27,
    0,
    0,
    88.8,
    -791.871,
    495.3,
    1372.03,
    0,
    0,
    0,
    -790.599,
    495.238,
    1371.96,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    6,
    0,
    0,
    -1,
    -1,
    2634,
    1,
    3,
    1,
    961.913,
    -4.53518,
    1001.66,
    0,
    0,
    0,
    961.034,
    -4.4087,
    1001.32,
    0,
    0,
    -179.8,
    961.034,
    -4.4087,
    998.587,
    0,
    0,
    -179.8
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    8,
    0,
    0,
    -1,
    -1,
    19336,
    0,
    0,
    1,
    165.126,
    -1962.69,
    4.25965,
    0,
    0,
    -124.1,
    155.136,
    -1959.22,
    2.73965,
    0,
    0,
    0,
    155.136,
    -1959.22,
    53.9597,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    9,
    3,
    0,
    -1,
    -1,
    3089,
    0,
    0,
    3,
    1250.51,
    -1312.25,
    1061.71,
    0,
    0,
    179.3,
    1250.88,
    -1312.28,
    1061.31,
    0,
    0,
    0,
    1249.36,
    -1312.28,
    1061.31,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    12,
    6,
    6,
    -1,
    -1,
    3089,
    0,
    0,
    3,
    2877.14,
    -1997.35,
    11.5684,
    0,
    0,
    -0.300005,
    2877.21,
    -1998.86,
    11.3184,
    0,
    0,
    89.8,
    2877.21,
    -2000.31,
    11.3184,
    0,
    0,
    89.8
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    13,
    1,
    3,
    -1,
    -1,
    3089,
    0,
    0,
    2.5,
    238.403,
    1873.31,
    12.0109,
    0,
    0,
    -89.8999,
    238.439,
    1873.06,
    11.2809,
    0,
    0,
    -90,
    238.439,
    1874.62,
    11.2809,
    0,
    0,
    -90
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    14,
    1,
    1,
    -1,
    -1,
    19857,
    0,
    0,
    2.5,
    240.337,
    1862.78,
    14.3773,
    0,
    0,
    178.9,
    238.583,
    1862.77,
    14.3602,
    0,
    0,
    0,
    237.023,
    1862.77,
    14.3602,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    15,
    1,
    3,
    -1,
    -1,
    3089,
    0,
    0,
    2.5,
    248.159,
    1842.12,
    9.30269,
    0,
    0,
    -179.9,
    248.596,
    1842.12,
    9.01345,
    0,
    0,
    0,
    250.136,
    1842.12,
    9.01345,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    16,
    1,
    3,
    -1,
    -1,
    3089,
    0,
    0,
    2.5,
    295.629,
    1821.66,
    8.41052,
    0,
    0,
    0,
    295.977,
    1821.67,
    7.98052,
    0,
    0,
    0,
    294.477,
    1821.67,
    7.98052,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    27,
    1,
    1,
    -1,
    -1,
    3089,
    6,
    6,
    3,
    1498.19,
    -2853.07,
    1591.98,
    0,
    0,
    -90,
    1498.23,
    -2854.9,
    1591.7,
    0,
    0,
    90,
    1498.23,
    -2856.32,
    1591.7,
    0,
    0,
    90
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    28,
    1,
    1,
    -1,
    -1,
    3089,
    6,
    6,
    3,
    1497.69,
    -2872.78,
    1591.96,
    0,
    0,
    179.9,
    1495.9,
    -2872.84,
    1591.73,
    0,
    0,
    0,
    1497.36,
    -2872.84,
    1591.73,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    29,
    6,
    6,
    -1,
    -1,
    3089,
    0,
    0,
    3,
    2882.73,
    -1998.6,
    16.4684,
    0,
    0,
    -90,
    2882.8,
    -1996.86,
    16.2084,
    0,
    0,
    -89.7,
    2882.81,
    -1998.53,
    16.2084,
    0,
    0,
    -89.7
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    30,
    6,
    6,
    -1,
    -1,
    10575,
    0,
    0,
    5,
    2869.03,
    -1988.4,
    11.4916,
    0,
    0,
    0,
    2868.72,
    -1991.26,
    12.1816,
    0,
    0,
    0,
    2868.72,
    -1991.26,
    8.25155,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    31,
    6,
    6,
    -1,
    -1,
    11416,
    0,
    0,
    5,
    2876.9,
    -2003.1,
    11.3684,
    0,
    0,
    -92.4001,
    2875.04,
    -2004.71,
    11.1384,
    0,
    0,
    90.5,
    2875.04,
    -2004.71,
    8.05835,
    0,
    0,
    90.5
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    32,
    6,
    6,
    -1,
    -1,
    2963,
    0,
    0,
    5,
    2894.97,
    -2003.58,
    11.5384,
    0,
    0,
    93.5,
    2896.7,
    -2004.22,
    11.2784,
    0,
    0,
    89.4,
    2896.7,
    -2004.22,
    7.96837,
    0,
    0,
    89.4
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    33,
    6,
    6,
    -1,
    -1,
    11416,
    0,
    0,
    5,
    2898.35,
    -1989.84,
    11.6184,
    0,
    0,
    -93.0001,
    2898.64,
    -1992.68,
    11.3684,
    0,
    0,
    0,
    2898.64,
    -1992.68,
    8.07835,
    0,
    0,
    0
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    37,
    0,
    0,
    -1,
    -1,
    9241,
    0,
    0,
    10,
    -1482.87,
    709.68,
    6.00663,
    0,
    0,
    87.5,
    -1464.27,
    697.807,
    -11.0497,
    0,
    0,
    -89.5,
    -1464.27,
    697.807,
    1.94031,
    0,
    0,
    -87.2999
  );
INSERT INTO
  `buttons` (
    `ID`,
    `Faction`,
    `Faction2`,
    `Family`,
    `Owner`,
    `DoorModel`,
    `World`,
    `Interior`,
    `Speed`,
    `ButtonX`,
    `ButtonY`,
    `ButtonZ`,
    `ButtonRX`,
    `ButtonRY`,
    `ButtonRZ`,
    `DoorCX`,
    `DoorCY`,
    `DoorCZ`,
    `DoorCRX`,
    `DoorCRY`,
    `DoorCRZ`,
    `DoorOX`,
    `DoorOY`,
    `DoorOZ`,
    `DoorORX`,
    `DoorORY`,
    `DoorORZ`
  )
VALUES
  (
    38,
    0,
    0,
    -1,
    -1,
    19859,
    0,
    0,
    5,
    847.291,
    -1368.46,
    22.9753,
    0,
    0,
    88.4,
    847.242,
    -1368.11,
    22.7722,
    0,
    0,
    90.3999,
    847.23,
    -1366.54,
    22.7722,
    0,
    0,
    90.3999
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: capres
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: contacts
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: charges
# ------------------------------------------------------------

INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (5, 2, 'Zuqqi Daneswara', '081257669537', 5, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (1, 3, 'singkong', '081216778623', 1, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (6, 4, 'Zuqqi Daneswara', '081257669537', 6, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (20, 5, 'Zuqqi Daneswara', '082146860872', 20, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (1, 6, 'Juki Tajiwa', '081245568296', 1, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (5, 7, 'Dafa Escobar', '081216778623', 5, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (6, 8, 'Chymocii Ruby', '081285161194', 6, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (23, 9, 'Chymocii Ruby', '081285161194', 23, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (23, 10, 'ahmazuqi', '082146860872', 23, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (1, 11, 'Kenzio Alvaro', '081256571625', 1, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (23, 12, 'Kenzio Alvaro', '081256571625', 23, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (24, 13, 'ahmazuqi', '082146860872', 24, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (1, 14, 'Farel Hazem', '081225683241', 1, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (24, 15, 'Farel Hazem', '081225683241', 24, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: crimebroadcast
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: clothes_wardrobe
# ------------------------------------------------------------

INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-07-16 17:34:15',
    'DIHARAPKAN WARGA UNTUK MENJAUH DARI SEKITAR WARUNG VINEWOOD',
    'Cecep Sugeni'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (1, '2024-07-17 00:14:09', 'tes', 'Bagio Pattinson');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-07-17 18:35:15',
    'pasal 1111',
    'Abdul Firmansyah'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-07-17 19:04:57',
    'tes tes',
    'Abdul Firmansyah'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (1, '2024-07-18 15:59:51', 'tes', 'Jojo Marhudin');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (1, '2024-07-19 23:25:11', 'tes', 'Ardy Pattinson');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-07-19 23:45:41',
    'UUD 3.1 3.4 3.5 4.4 4.5 5.1 5.4 5.9 6.9 SIAGA 3',
    'Arga Alvino'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (1, '2024-07-20 10:38:22', 'test', 'Ardian Siregar');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-07-24 21:58:50',
    'SIAGA 2 DIDAERAH IDLEWOOD KAMI NYATAKAN, TERIMAKASIH.',
    'Bagio Pattinson'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-07-25 16:01:40',
    'PENGANCAMAN KEPADA PETUGAS KEPOLISIAN',
    'Sukri Marsudi'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-08-03 22:10:53',
    'WARGA HARAP MENJAUH DARI ROMBONGAN KEPOLISIAN ATAU AKAN KAMI TINDAK TEGASS',
    'Bagio Pattinson'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-08-20 21:08:14',
    'senjata ilegal dan penembakan',
    'Alvian Mahesa'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-08-22 21:54:48',
    '4.4,5.1,6.0',
    'Partolo Dininggrat'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (1, '2024-08-22 21:59:34', '4.4', 'Zevanya Atmadewa');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-08-24 21:54:56',
    'Baron Prawiraharja Mantan Jenderal Polisi, Kasus Membawa barang Sitaan saat mengundurkan Diri.',
    'Yeremia Endang'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-08-30 21:22:38',
    '5.1,3.1,5.4,4.5,47',
    'Moji Laskawara'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-08-31 21:48:00',
    '5.1 4.5 2.6 1.0',
    'Aziel Juniper'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-10-09 22:34:41',
    '3.9,4.4,4.5,5.1,5.4,5.7,5.8,5.9,6.3',
    'Keenan Aksarna'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-10-16 23:12:24',
    '1,8.3,6 16000 25',
    'Moji Laskawara'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-10-24 15:55:07',
    'Add new criminal broadcats            ',
    'Ethan Ravendra'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-10-25 13:06:40',
    'need backup',
    'Alvian Mahesa'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: criminallogs
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: contacts
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: damagelogs
# ------------------------------------------------------------

INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (5, 2, 'Zuqqi Daneswara', '081257669537', 5, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (1, 3, 'singkong', '081216778623', 1, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (6, 4, 'Zuqqi Daneswara', '081257669537', 6, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (20, 5, 'Zuqqi Daneswara', '082146860872', 20, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (1, 6, 'Juki Tajiwa', '081245568296', 1, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (5, 7, 'Dafa Escobar', '081216778623', 5, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (6, 8, 'Chymocii Ruby', '081285161194', 6, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (23, 9, 'Chymocii Ruby', '081285161194', 23, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (23, 10, 'ahmazuqi', '082146860872', 23, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (1, 11, 'Kenzio Alvaro', '081256571625', 1, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (23, 12, 'Kenzio Alvaro', '081256571625', 23, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (24, 13, 'ahmazuqi', '082146860872', 24, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (1, 14, 'Farel Hazem', '081225683241', 1, 0, 0);
INSERT INTO
  `contacts` (
    `ID`,
    `contactID`,
    `contactName`,
    `contactNumber`,
    `contactOwner`,
    `contactUnread`,
    `contactBlocked`
  )
VALUES
  (24, 15, 'Farel Hazem', '081225683241', 24, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: crimebroadcast
# ------------------------------------------------------------

INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 00:04:36');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-07-16 17:34:15',
    'DIHARAPKAN WARGA UNTUK MENJAUH DARI SEKITAR WARUNG VINEWOOD',
    'Cecep Sugeni'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 26.6, 'Diri Sendiri', '2025-01-31 00:09:53');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (1, '2024-07-17 00:14:09', 'tes', 'Bagio Pattinson');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 35.8, 'Diri Sendiri', '2025-01-31 00:10:00');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-07-17 18:35:15',
    'pasal 1111',
    'Abdul Firmansyah'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 00:10:09');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-07-17 19:04:57',
    'tes tes',
    'Abdul Firmansyah'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 42.1, 'Diri Sendiri', '2025-01-31 00:10:34');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (1, '2024-07-18 15:59:51', 'tes', 'Jojo Marhudin');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2025-01-31 00:10:34');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 03:51:11');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (1, '2024-07-19 23:25:11', 'tes', 'Ardy Pattinson');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.6, 'Diri Sendiri', '2025-01-31 03:51:31');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-07-19 23:45:41',
    'UUD 3.1 3.4 3.5 4.4 4.5 5.1 5.4 5.9 6.9 SIAGA 3',
    'Arga Alvino'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 30.4, 'Diri Sendiri', '2025-01-31 04:03:36');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (1, '2024-07-20 10:38:22', 'test', 'Ardian Siregar');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 16.6, 'Diri Sendiri', '2025-01-31 04:03:37');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-07-24 21:58:50',
    'SIAGA 2 DIDAERAH IDLEWOOD KAMI NYATAKAN, TERIMAKASIH.',
    'Bagio Pattinson'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 41, 'Diri Sendiri', '2025-01-31 04:03:43');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-07-25 16:01:40',
    'PENGANCAMAN KEPADA PETUGAS KEPOLISIAN',
    'Sukri Marsudi'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-01-31 04:03:45');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-08-03 22:10:53',
    'WARGA HARAP MENJAUH DARI ROMBONGAN KEPOLISIAN ATAU AKAN KAMI TINDAK TEGASS',
    'Bagio Pattinson'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 35.9, 'Diri Sendiri', '2025-01-31 04:03:49');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-08-20 21:08:14',
    'senjata ilegal dan penembakan',
    'Alvian Mahesa'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 04:06:50');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-08-22 21:54:48',
    '4.4,5.1,6.0',
    'Partolo Dininggrat'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 43.8, 'Diri Sendiri', '2025-01-31 04:08:23');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (1, '2024-08-22 21:59:34', '4.4', 'Zevanya Atmadewa');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (4, 0, 3, 1.3, 'Diri Sendiri', '2025-01-31 13:59:23');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-08-24 21:54:56',
    'Baron Prawiraharja Mantan Jenderal Polisi, Kasus Membawa barang Sitaan saat mengundurkan Diri.',
    'Yeremia Endang'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    5,
    0,
    3,
    1.3,
    'Jackson Sentison',
    '2025-01-31 14:03:39'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-08-30 21:22:38',
    '5.1,3.1,5.4,4.5,47',
    'Moji Laskawara'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    5,
    0,
    3,
    1.3,
    'Jackson Sentison',
    '2025-01-31 14:03:42'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-08-31 21:48:00',
    '5.1 4.5 2.6 1.0',
    'Aziel Juniper'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Diri Sendiri', '2025-01-31 14:04:34');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-10-09 22:34:41',
    '3.9,4.4,4.5,5.1,5.4,5.7,5.8,5.9,6.3',
    'Keenan Aksarna'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Diri Sendiri', '2025-01-31 14:04:38');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-10-16 23:12:24',
    '1,8.3,6 16000 25',
    'Moji Laskawara'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Diri Sendiri', '2025-01-31 14:04:39');
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-10-24 15:55:07',
    'Add new criminal broadcats            ',
    'Ethan Ravendra'
  );
INSERT INTO
  `crimebroadcast` (`ID`, `Date`, `Text`, `Sender`)
VALUES
  (
    1,
    '2024-10-25 13:06:40',
    'need backup',
    'Alvian Mahesa'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: criminallogs
# ------------------------------------------------------------

INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Diri Sendiri', '2025-01-31 14:04:49');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 15:47:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 22.8, 'Diri Sendiri', '2025-01-31 15:48:15');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 21.6, 'Diri Sendiri', '2025-01-31 15:48:17');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (7, 54, 3, 30, 'Diri Sendiri', '2025-01-31 16:00:35');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 42.6, 'Diri Sendiri', '2025-01-31 16:54:48');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 51, 3, 82.5, 'Diri Sendiri', '2025-01-31 20:31:09');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 51, 3, 82.5, 'Diri Sendiri', '2025-01-31 20:31:22');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 4, 'Diri Sendiri', '2025-01-31 20:33:36');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 5, 'Diri Sendiri', '2025-01-31 20:36:46');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 22:41:52');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 22:43:20');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 22:43:57');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (10, 54, 3, 5, 'Diri Sendiri', '2025-02-01 04:41:58');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 21.3, 'Diri Sendiri', '2025-02-01 15:39:49');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-01 15:51:40');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 17.1, 'Diri Sendiri', '2025-02-01 15:59:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-01 15:59:35');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 18.7, 'Diri Sendiri', '2025-02-01 16:59:06');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 5, 'Diri Sendiri', '2025-02-01 16:59:24');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 5, 'Diri Sendiri', '2025-02-01 17:00:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 5, 'Diri Sendiri', '2025-02-01 17:01:21');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (3, 54, 3, 5, 'Diri Sendiri', '2025-02-02 00:04:23');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-02 01:07:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (12, 54, 3, 5, 'Diri Sendiri', '2025-02-02 01:59:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-02-02 04:47:37');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-02-02 04:47:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 51, 3, 82.5, 'Diri Sendiri', '2025-02-02 04:47:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2025-02-02 04:47:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-02 04:56:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-02 05:00:18');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-02 06:56:20');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 51, 3, 82.5, 'Diri Sendiri', '2025-02-02 07:01:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-02 07:16:22');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 5, 'Diri Sendiri', '2025-02-02 23:25:59');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Kyzyyy', '2025-02-02 23:27:36');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (2, 0, 3, 1.3, 'Dafa Escobar', '2025-02-02 23:27:38');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Kyzyyy', '2025-02-02 23:27:45');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (16, 54, 3, 5, 'Diri Sendiri', '2025-02-03 11:02:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-03 17:19:47');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-03 17:19:47');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 4, 'Chymocii Ruby', '2025-02-03 17:19:48');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-03 17:19:48');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-03 17:19:49');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    2.3,
    'Kurayami Chitato',
    '2025-02-03 17:19:53'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Kurayami Chitato', '2025-02-03 17:19:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    1.3,
    'Kurayami Chitato',
    '2025-02-03 17:20:07'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 6.6, 'Chymocii Ruby', '2025-02-03 17:20:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-03 17:20:08');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-03 17:20:08');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 4, 'Chymocii Ruby', '2025-02-03 17:20:09');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    1.3,
    'Kurayami Chitato',
    '2025-02-03 17:20:10'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    2.3,
    'Kurayami Chitato',
    '2025-02-03 17:20:11'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 51, 3, 82.5, '', '2025-02-03 17:20:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 51, 3, 82.5, '', '2025-02-03 17:20:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 51, 3, 82.5, '', '2025-02-03 17:20:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 54, 3, 3.3, '', '2025-02-03 17:20:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 51, 3, 82.5, '', '2025-02-03 17:20:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 51, 3, 82.5, '', '2025-02-03 17:20:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 51, 3, 82.5, '', '2025-02-03 17:20:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 51, 3, 82.5, '', '2025-02-03 17:20:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 51, 3, 82.5, '', '2025-02-03 17:20:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-03 17:21:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-03 17:21:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Chymocii Ruby', '2025-02-03 17:21:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-03 17:21:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-03 17:21:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Chymocii Ruby', '2025-02-03 17:21:06');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    1.3,
    'Kurayami Chitato',
    '2025-02-03 17:21:07'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    2.3,
    'Kurayami Chitato',
    '2025-02-03 17:21:08'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Kurayami Chitato', '2025-02-03 17:21:08');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    1.3,
    'Kurayami Chitato',
    '2025-02-03 17:21:09'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    2.3,
    'Kurayami Chitato',
    '2025-02-03 17:21:10'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Kurayami Chitato', '2025-02-03 17:21:10');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    1.3,
    'Kurayami Chitato',
    '2025-02-03 17:21:11'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    2.3,
    'Kurayami Chitato',
    '2025-02-03 17:21:11'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Kurayami Chitato', '2025-02-03 17:21:12');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    1.3,
    'Kurayami Chitato',
    '2025-02-03 17:21:13'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 6.6, 'Chymocii Ruby', '2025-02-03 17:21:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-03 17:21:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Chymocii Ruby', '2025-02-03 17:21:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-03 17:21:44');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 54, 3, 5, '', '2025-02-03 17:24:20');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 54, 3, 5, '', '2025-02-03 17:24:31');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 54, 3, 165, '', '2025-02-03 17:25:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 54, 3, 5, '', '2025-02-03 17:26:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 54, 3, 5, '', '2025-02-03 17:26:16');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 54, 3, 5, '', '2025-02-03 17:26:23');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 30.1, 'Diri Sendiri', '2025-02-03 19:34:26');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-03 17:54:36');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-03 17:59:32');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-03 18:07:20');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2025-02-03 20:14:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Diri Sendiri', '2025-02-04 19:55:34');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (22, 54, 3, 5, 'Diri Sendiri', '2025-02-05 09:44:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    22,
    54,
    3,
    19.9,
    'Diri Sendiri',
    '2025-02-05 09:49:45'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-02-05 10:08:16');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Diri Sendiri', '2025-02-05 11:02:13');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Diri Sendiri', '2025-02-05 11:42:51');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 54, 3, 5, 'Diri Sendiri', '2025-02-05 11:47:46');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 54, 3, 5, 'Diri Sendiri', '2025-02-05 11:53:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'Diri Sendiri', '2025-02-05 11:59:17');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-05 12:08:22');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 6.6, 'Dafa Escobar', '2025-02-05 12:20:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (23, 0, 3, 6.6, 'Chymocii Ruby', '2025-02-05 12:22:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 6.6, 'Chymocii Ruby', '2025-02-05 12:22:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 54, 3, 4, '', '2025-02-05 12:32:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:34:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:34:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 4, 'Chymocii Ruby', '2025-02-05 12:34:55');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:34:56');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (23, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:00');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:00');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:04');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (23, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:26');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:26');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:30');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (23, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:37');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:38');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:37:12');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:37:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:37:38');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:37:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:37:48');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, '', '2025-02-05 12:37:52');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:38');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Diri Sendiri', '2025-02-05 12:38:38');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:39');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:39');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:41');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:38:41');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:38:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:38:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Chymocii Ruby', '2025-02-05 12:38:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:55');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:38:55');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:40:57');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:40:58');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:40:59');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:41:00');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:41:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:41:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 6.6, 'Chymocii Ruby', '2025-02-05 12:41:04');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:41:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 32.6, '', '2025-02-05 12:47:27');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, '', '2025-02-05 12:47:28');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 54, 3, 2.8, '', '2025-02-05 12:47:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, '', '2025-02-05 12:50:28');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 13:01:31');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 2.3, 'ahmazuqi', '2025-02-05 13:01:32');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 26.7, '', '2025-02-05 13:04:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    23,
    51,
    3,
    82.5,
    'Diri Sendiri',
    '2025-02-05 13:48:10'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Farel Hazem', '2025-02-05 14:16:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-05 14:16:59');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-05 14:18:45');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-05 14:18:47');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 0, 'Diri Sendiri', '2025-02-05 14:32:13');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-05 15:12:32');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-05 15:13:45');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-02-05 15:13:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2025-02-05 15:13:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-02-05 15:17:00');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2025-02-05 15:17:00');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-02-05 15:31:35');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2025-02-05 15:31:36');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-02-05 16:30:26');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2025-02-05 16:30:26');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-06 06:17:49');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-06 06:18:20');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-06 11:02:48');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-06 11:05:47');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-06 11:21:57');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (21, 54, 3, 5, 'Diri Sendiri', '2025-02-06 12:23:33');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (26, 54, 3, 5, 'Diri Sendiri', '2025-02-06 16:13:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (27, 54, 3, 5, 'Diri Sendiri', '2025-02-06 16:24:46');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (21, 54, 3, 5, 'Diri Sendiri', '2025-02-07 01:07:36');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (21, 54, 3, 5, 'Diri Sendiri', '2025-02-07 01:07:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (21, 54, 3, 3.3, 'Diri Sendiri', '2025-02-07 10:08:55');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    21,
    54,
    3,
    19.4,
    'Diri Sendiri',
    '2025-02-07 10:13:08'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-04-20 17:01:41');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 21.1, 'Diri Sendiri', '2026-04-20 17:01:45');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 30.5, 'Diri Sendiri', '2026-04-20 17:01:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 28.3, 'Diri Sendiri', '2026-04-20 17:04:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-04-24 21:35:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-04-26 03:21:25');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 25.1, 'Diri Sendiri', '2026-04-26 03:24:00');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-04-26 03:25:39');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-04-26 03:25:41');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 18.1, 'Diri Sendiri', '2026-04-26 03:26:29');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-04-26 03:30:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 18.2, 'Diri Sendiri', '2026-04-26 03:36:41');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-04 14:44:44');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-04 14:49:38');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 37.7, 'Diri Sendiri', '2026-05-04 14:59:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-06 15:08:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-06 15:12:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 1.5, 'Diri Sendiri', '2026-05-06 15:24:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 19.1, 'Diri Sendiri', '2026-05-06 15:45:27');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 17:39:59');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 165, 'Diri Sendiri', '2026-05-06 22:09:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 22:09:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-06 22:12:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 17.3, 'Diri Sendiri', '2026-05-06 22:12:06');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-06 22:12:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 22:12:32');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 22:14:27');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Jing Kontol', '2026-05-06 22:14:51');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Jing Kontol', '2026-05-06 22:14:51');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Jing Kontol', '2026-05-06 22:14:52');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 2.3, 'Jing Kontol', '2026-05-06 22:14:52');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 4, 'Jing Kontol', '2026-05-06 22:14:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Jing Kontol', '2026-05-06 22:14:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 2.3, 'Jing Kontol', '2026-05-06 22:14:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 22:29:58');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 22:29:58');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    28,
    24,
    4,
    46.2,
    'Ryuxa Korpse',
    '2026-05-06 22:33:18'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    28,
    24,
    3,
    46.2,
    'Ryuxa Korpse',
    '2026-05-06 22:33:21'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, '', '2026-05-06 22:33:21');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 22:33:37');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    28,
    24,
    7,
    46.2,
    'Ryuxa Korpse',
    '2026-05-06 22:33:48'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 4, 'RIKI', '2026-05-06 22:34:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 22:48:13');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 22:54:04');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 23:00:18');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 23:00:31');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 23:01:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 23:16:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 23:16:57');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 23:16:59');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 23:17:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 23:17:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 23:17:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 23:17:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 23:18:27');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 8.6, 'Diri Sendiri', '2026-05-06 23:22:51');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 9.5, 'Diri Sendiri', '2026-05-06 23:24:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 23:45:58');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-07 00:08:25');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-07 08:54:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-07 09:00:10');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-07 09:24:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-07 10:30:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-08 18:38:32');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-08 18:57:15');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 34.2, 'Diri Sendiri', '2026-05-09 22:10:25');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-09 23:08:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 165, 'Diri Sendiri', '2026-05-09 23:10:20');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 165, 'Diri Sendiri', '2026-05-09 23:15:11');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-09 23:33:46');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-09 23:35:38');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 37.6, 'Diri Sendiri', '2026-05-09 23:39:33');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 38.5, 'Diri Sendiri', '2026-05-09 23:39:39');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 44, 'Diri Sendiri', '2026-05-09 23:40:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-09 23:41:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 37.8, 'Diri Sendiri', '2026-05-09 23:54:39');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 40.7, 'Diri Sendiri', '2026-05-10 21:31:41');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-10 21:36:36');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 21.1, 'Diri Sendiri', '2026-05-10 21:42:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 19.9, 'Diri Sendiri', '2026-05-13 01:18:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-13 01:20:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 18.7, 'Diri Sendiri', '2026-05-13 01:20:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-13 09:56:16');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 16.8, 'Diri Sendiri', '2026-05-13 12:29:52');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 00:00:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 00:16:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 25.2, 'Diri Sendiri', '2026-05-14 00:17:00');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 00:30:13');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 00:30:14');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 2.4, 'Diri Sendiri', '2026-05-14 00:53:04');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 09:55:37');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 09:56:21');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 09:58:13');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 10:57:59');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 14:48:17');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 15:57:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 16:02:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 16:33:06');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 16:35:37');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 16:36:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 16:42:04');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 41.4, 'Diri Sendiri', '2026-05-14 16:43:10');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 16:43:23');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 16:52:16');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-14 17:12:21');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 23, 'Diri Sendiri', '2026-05-14 17:15:58');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 18:26:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 18:37:39');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-14 18:38:16');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 19, 'Diri Sendiri', '2026-05-14 18:39:17');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 20:14:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-15 00:39:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (30, 54, 3, 5, 'Diri Sendiri', '2026-05-15 10:00:23');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 5, 'Diri Sendiri', '2026-05-15 17:57:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-15 18:00:41');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:17');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:20');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:22');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:24');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:26');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:49');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:51');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:52');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:02:25');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:06:57');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:06:59');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:07:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:07:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 5, 'Diri Sendiri', '2026-05-15 18:07:04');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:07:04');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 5, 'Diri Sendiri', '2026-05-15 18:09:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-15 18:15:40');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 5, 'Diri Sendiri', '2026-05-15 18:17:29');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 165, 'Diri Sendiri', '2026-05-15 18:17:33');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:17:33');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-15 18:17:48');

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: discordlog
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: doors
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: damagelogs
# ------------------------------------------------------------

INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 00:04:36');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 26.6, 'Diri Sendiri', '2025-01-31 00:09:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 35.8, 'Diri Sendiri', '2025-01-31 00:10:00');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 00:10:09');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 42.1, 'Diri Sendiri', '2025-01-31 00:10:34');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2025-01-31 00:10:34');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 03:51:11');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.6, 'Diri Sendiri', '2025-01-31 03:51:31');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 30.4, 'Diri Sendiri', '2025-01-31 04:03:36');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 16.6, 'Diri Sendiri', '2025-01-31 04:03:37');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 41, 'Diri Sendiri', '2025-01-31 04:03:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-01-31 04:03:45');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 35.9, 'Diri Sendiri', '2025-01-31 04:03:49');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 04:06:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 43.8, 'Diri Sendiri', '2025-01-31 04:08:23');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (4, 0, 3, 1.3, 'Diri Sendiri', '2025-01-31 13:59:23');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    5,
    0,
    3,
    1.3,
    'Jackson Sentison',
    '2025-01-31 14:03:39'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    5,
    0,
    3,
    1.3,
    'Jackson Sentison',
    '2025-01-31 14:03:42'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Diri Sendiri', '2025-01-31 14:04:34');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Diri Sendiri', '2025-01-31 14:04:38');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Diri Sendiri', '2025-01-31 14:04:39');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Diri Sendiri', '2025-01-31 14:04:49');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 15:47:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 22.8, 'Diri Sendiri', '2025-01-31 15:48:15');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 21.6, 'Diri Sendiri', '2025-01-31 15:48:17');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (7, 54, 3, 30, 'Diri Sendiri', '2025-01-31 16:00:35');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 42.6, 'Diri Sendiri', '2025-01-31 16:54:48');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 51, 3, 82.5, 'Diri Sendiri', '2025-01-31 20:31:09');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 51, 3, 82.5, 'Diri Sendiri', '2025-01-31 20:31:22');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 4, 'Diri Sendiri', '2025-01-31 20:33:36');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 5, 'Diri Sendiri', '2025-01-31 20:36:46');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 22:41:52');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 22:43:20');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-01-31 22:43:57');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (10, 54, 3, 5, 'Diri Sendiri', '2025-02-01 04:41:58');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 21.3, 'Diri Sendiri', '2025-02-01 15:39:49');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-01 15:51:40');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 17.1, 'Diri Sendiri', '2025-02-01 15:59:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-01 15:59:35');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 18.7, 'Diri Sendiri', '2025-02-01 16:59:06');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 5, 'Diri Sendiri', '2025-02-01 16:59:24');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 5, 'Diri Sendiri', '2025-02-01 17:00:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 5, 'Diri Sendiri', '2025-02-01 17:01:21');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (3, 54, 3, 5, 'Diri Sendiri', '2025-02-02 00:04:23');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-02 01:07:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (12, 54, 3, 5, 'Diri Sendiri', '2025-02-02 01:59:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-02-02 04:47:37');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-02-02 04:47:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 51, 3, 82.5, 'Diri Sendiri', '2025-02-02 04:47:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2025-02-02 04:47:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-02 04:56:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-02 05:00:18');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-02 06:56:20');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 51, 3, 82.5, 'Diri Sendiri', '2025-02-02 07:01:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-02 07:16:22');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 5, 'Diri Sendiri', '2025-02-02 23:25:59');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Kyzyyy', '2025-02-02 23:27:36');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (2, 0, 3, 1.3, 'Dafa Escobar', '2025-02-02 23:27:38');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Kyzyyy', '2025-02-02 23:27:45');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (16, 54, 3, 5, 'Diri Sendiri', '2025-02-03 11:02:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-03 17:19:47');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-03 17:19:47');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 4, 'Chymocii Ruby', '2025-02-03 17:19:48');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-03 17:19:48');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-03 17:19:49');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    2.3,
    'Kurayami Chitato',
    '2025-02-03 17:19:53'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Kurayami Chitato', '2025-02-03 17:19:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    1.3,
    'Kurayami Chitato',
    '2025-02-03 17:20:07'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 6.6, 'Chymocii Ruby', '2025-02-03 17:20:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-03 17:20:08');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-03 17:20:08');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 4, 'Chymocii Ruby', '2025-02-03 17:20:09');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    1.3,
    'Kurayami Chitato',
    '2025-02-03 17:20:10'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    2.3,
    'Kurayami Chitato',
    '2025-02-03 17:20:11'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 51, 3, 82.5, '', '2025-02-03 17:20:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 51, 3, 82.5, '', '2025-02-03 17:20:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 51, 3, 82.5, '', '2025-02-03 17:20:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 54, 3, 3.3, '', '2025-02-03 17:20:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 51, 3, 82.5, '', '2025-02-03 17:20:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 51, 3, 82.5, '', '2025-02-03 17:20:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 51, 3, 82.5, '', '2025-02-03 17:20:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 51, 3, 82.5, '', '2025-02-03 17:20:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 51, 3, 82.5, '', '2025-02-03 17:20:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-03 17:21:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-03 17:21:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Chymocii Ruby', '2025-02-03 17:21:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-03 17:21:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-03 17:21:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Chymocii Ruby', '2025-02-03 17:21:06');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    1.3,
    'Kurayami Chitato',
    '2025-02-03 17:21:07'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    2.3,
    'Kurayami Chitato',
    '2025-02-03 17:21:08'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Kurayami Chitato', '2025-02-03 17:21:08');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    1.3,
    'Kurayami Chitato',
    '2025-02-03 17:21:09'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    2.3,
    'Kurayami Chitato',
    '2025-02-03 17:21:10'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Kurayami Chitato', '2025-02-03 17:21:10');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    1.3,
    'Kurayami Chitato',
    '2025-02-03 17:21:11'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    2.3,
    'Kurayami Chitato',
    '2025-02-03 17:21:11'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Kurayami Chitato', '2025-02-03 17:21:12');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    6,
    0,
    3,
    1.3,
    'Kurayami Chitato',
    '2025-02-03 17:21:13'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 6.6, 'Chymocii Ruby', '2025-02-03 17:21:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-03 17:21:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Chymocii Ruby', '2025-02-03 17:21:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-03 17:21:44');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 54, 3, 5, '', '2025-02-03 17:24:20');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 54, 3, 5, '', '2025-02-03 17:24:31');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 54, 3, 165, '', '2025-02-03 17:25:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 54, 3, 5, '', '2025-02-03 17:26:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 54, 3, 5, '', '2025-02-03 17:26:16');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (17, 54, 3, 5, '', '2025-02-03 17:26:23');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 30.1, 'Diri Sendiri', '2025-02-03 19:34:26');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-03 17:54:36');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-03 17:59:32');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-03 18:07:20');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2025-02-03 20:14:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Diri Sendiri', '2025-02-04 19:55:34');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (22, 54, 3, 5, 'Diri Sendiri', '2025-02-05 09:44:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    22,
    54,
    3,
    19.9,
    'Diri Sendiri',
    '2025-02-05 09:49:45'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-02-05 10:08:16');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Diri Sendiri', '2025-02-05 11:02:13');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Diri Sendiri', '2025-02-05 11:42:51');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 54, 3, 5, 'Diri Sendiri', '2025-02-05 11:47:46');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 54, 3, 5, 'Diri Sendiri', '2025-02-05 11:53:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'Diri Sendiri', '2025-02-05 11:59:17');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-05 12:08:22');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 6.6, 'Dafa Escobar', '2025-02-05 12:20:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (23, 0, 3, 6.6, 'Chymocii Ruby', '2025-02-05 12:22:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 6.6, 'Chymocii Ruby', '2025-02-05 12:22:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 54, 3, 4, '', '2025-02-05 12:32:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:34:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:34:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 4, 'Chymocii Ruby', '2025-02-05 12:34:55');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:34:56');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (23, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:00');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:00');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:04');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (23, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:26');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:26');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:30');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (23, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:37');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:38');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:36:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:37:12');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:37:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:37:38');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:37:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 12:37:48');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, '', '2025-02-05 12:37:52');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:38');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Diri Sendiri', '2025-02-05 12:38:38');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:39');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:39');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:41');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:38:41');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:38:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:38:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 4, 'Chymocii Ruby', '2025-02-05 12:38:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:38:55');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:38:55');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:40:57');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:40:58');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:40:59');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:41:00');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:41:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 2.3, 'Chymocii Ruby', '2025-02-05 12:41:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 6.6, 'Chymocii Ruby', '2025-02-05 12:41:04');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Chymocii Ruby', '2025-02-05 12:41:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 32.6, '', '2025-02-05 12:47:27');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, '', '2025-02-05 12:47:28');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 54, 3, 2.8, '', '2025-02-05 12:47:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, '', '2025-02-05 12:50:28');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 1.3, 'ahmazuqi', '2025-02-05 13:01:31');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (5, 0, 3, 2.3, 'ahmazuqi', '2025-02-05 13:01:32');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 26.7, '', '2025-02-05 13:04:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    23,
    51,
    3,
    82.5,
    'Diri Sendiri',
    '2025-02-05 13:48:10'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 0, 3, 1.3, 'Farel Hazem', '2025-02-05 14:16:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-05 14:16:59');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-05 14:18:45');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-05 14:18:47');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (6, 54, 3, 0, 'Diri Sendiri', '2025-02-05 14:32:13');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-05 15:12:32');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-05 15:13:45');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-02-05 15:13:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2025-02-05 15:13:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-02-05 15:17:00');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2025-02-05 15:17:00');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-02-05 15:31:35');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2025-02-05 15:31:36');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2025-02-05 16:30:26');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2025-02-05 16:30:26');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-06 06:17:49');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-06 06:18:20');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-06 11:02:48');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-06 11:05:47');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2025-02-06 11:21:57');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (21, 54, 3, 5, 'Diri Sendiri', '2025-02-06 12:23:33');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (26, 54, 3, 5, 'Diri Sendiri', '2025-02-06 16:13:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (27, 54, 3, 5, 'Diri Sendiri', '2025-02-06 16:24:46');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (21, 54, 3, 5, 'Diri Sendiri', '2025-02-07 01:07:36');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (21, 54, 3, 5, 'Diri Sendiri', '2025-02-07 01:07:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (21, 54, 3, 3.3, 'Diri Sendiri', '2025-02-07 10:08:55');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    21,
    54,
    3,
    19.4,
    'Diri Sendiri',
    '2025-02-07 10:13:08'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-04-20 17:01:41');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 21.1, 'Diri Sendiri', '2026-04-20 17:01:45');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 30.5, 'Diri Sendiri', '2026-04-20 17:01:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 28.3, 'Diri Sendiri', '2026-04-20 17:04:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-04-24 21:35:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-04-26 03:21:25');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 25.1, 'Diri Sendiri', '2026-04-26 03:24:00');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-04-26 03:25:39');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-04-26 03:25:41');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 18.1, 'Diri Sendiri', '2026-04-26 03:26:29');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-04-26 03:30:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 18.2, 'Diri Sendiri', '2026-04-26 03:36:41');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-04 14:44:44');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-04 14:49:38');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 37.7, 'Diri Sendiri', '2026-05-04 14:59:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-06 15:08:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-06 15:12:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 1.5, 'Diri Sendiri', '2026-05-06 15:24:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 19.1, 'Diri Sendiri', '2026-05-06 15:45:27');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 17:39:59');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 165, 'Diri Sendiri', '2026-05-06 22:09:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 22:09:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-06 22:12:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 17.3, 'Diri Sendiri', '2026-05-06 22:12:06');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-06 22:12:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 22:12:32');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 22:14:27');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Jing Kontol', '2026-05-06 22:14:51');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Jing Kontol', '2026-05-06 22:14:51');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Jing Kontol', '2026-05-06 22:14:52');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 2.3, 'Jing Kontol', '2026-05-06 22:14:52');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 4, 'Jing Kontol', '2026-05-06 22:14:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 1.3, 'Jing Kontol', '2026-05-06 22:14:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 2.3, 'Jing Kontol', '2026-05-06 22:14:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 22:29:58');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 22:29:58');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    28,
    24,
    4,
    46.2,
    'Ryuxa Korpse',
    '2026-05-06 22:33:18'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    28,
    24,
    3,
    46.2,
    'Ryuxa Korpse',
    '2026-05-06 22:33:21'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, '', '2026-05-06 22:33:21');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 22:33:37');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (
    28,
    24,
    7,
    46.2,
    'Ryuxa Korpse',
    '2026-05-06 22:33:48'
  );
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 0, 3, 4, 'RIKI', '2026-05-06 22:34:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 22:48:13');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 22:54:04');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 23:00:18');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 23:00:31');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 23:01:50');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 23:16:54');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 23:16:57');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 23:16:59');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 23:17:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 23:17:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 23:17:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-06 23:17:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 23:18:27');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 8.6, 'Diri Sendiri', '2026-05-06 23:22:51');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 9.5, 'Diri Sendiri', '2026-05-06 23:24:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-06 23:45:58');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-07 00:08:25');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-07 08:54:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-07 09:00:10');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-07 09:24:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-07 10:30:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-08 18:38:32');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-08 18:57:15');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 34.2, 'Diri Sendiri', '2026-05-09 22:10:25');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-09 23:08:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 165, 'Diri Sendiri', '2026-05-09 23:10:20');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 165, 'Diri Sendiri', '2026-05-09 23:15:11');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-09 23:33:46');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-09 23:35:38');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 37.6, 'Diri Sendiri', '2026-05-09 23:39:33');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 38.5, 'Diri Sendiri', '2026-05-09 23:39:39');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 44, 'Diri Sendiri', '2026-05-09 23:40:42');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-09 23:41:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 37.8, 'Diri Sendiri', '2026-05-09 23:54:39');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 40.7, 'Diri Sendiri', '2026-05-10 21:31:41');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-10 21:36:36');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 21.1, 'Diri Sendiri', '2026-05-10 21:42:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 19.9, 'Diri Sendiri', '2026-05-13 01:18:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-13 01:20:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 18.7, 'Diri Sendiri', '2026-05-13 01:20:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-13 09:56:16');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 16.8, 'Diri Sendiri', '2026-05-13 12:29:52');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 00:00:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 00:16:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 25.2, 'Diri Sendiri', '2026-05-14 00:17:00');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 00:30:13');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 00:30:14');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 2.4, 'Diri Sendiri', '2026-05-14 00:53:04');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 09:55:37');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 09:56:21');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 09:58:13');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 10:57:59');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 14:48:17');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 15:57:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 16:02:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 16:33:06');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 16:35:37');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 16:36:53');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 16:42:04');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 41.4, 'Diri Sendiri', '2026-05-14 16:43:10');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 16:43:23');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 16:52:16');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 5, 'Diri Sendiri', '2026-05-14 17:12:21');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 23, 'Diri Sendiri', '2026-05-14 17:15:58');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (28, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 18:26:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-14 18:37:39');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 165, 'Diri Sendiri', '2026-05-14 18:38:16');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 19, 'Diri Sendiri', '2026-05-14 18:39:17');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-14 20:14:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-15 00:39:07');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (30, 54, 3, 5, 'Diri Sendiri', '2026-05-15 10:00:23');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 5, 'Diri Sendiri', '2026-05-15 17:57:05');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-15 18:00:41');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:17');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:19');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:20');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:22');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:24');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:26');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:43');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:49');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:51');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:01:52');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:02:25');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:06:57');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:06:59');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:07:01');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:07:03');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 5, 'Diri Sendiri', '2026-05-15 18:07:04');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:07:04');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 5, 'Diri Sendiri', '2026-05-15 18:09:02');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-15 18:15:40');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 5, 'Diri Sendiri', '2026-05-15 18:17:29');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 165, 'Diri Sendiri', '2026-05-15 18:17:33');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (31, 54, 3, 3.3, 'Diri Sendiri', '2026-05-15 18:17:33');
INSERT INTO
  `damagelogs` (
    `IDs`,
    `dWeapon`,
    `dBodyPart`,
    `dAmount`,
    `dIssuer`,
    `dTime`
  )
VALUES
  (1, 54, 3, 5, 'Diri Sendiri', '2026-05-15 18:17:48');

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: discordlog
# ------------------------------------------------------------

INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    1,
    'Bahamas',
    '',
    1318,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    2421.54,
    -1219.58,
    25.54,
    180.488,
    55,
    2,
    1204.78,
    -13.6534,
    1000.92,
    357.277
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    3,
    'Pintu Penjara Federal',
    '',
    1247,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    313.489,
    1838.33,
    7.82812,
    0.777832,
    0,
    0,
    313.538,
    1835.4,
    7.80739,
    182.257
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    6,
    'Recycler',
    '',
    2912,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    2291.87,
    2764.06,
    10.8203,
    269.608,
    0,
    6,
    -1464.84,
    2646.84,
    28.9015,
    178.457
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    7,
    'Bandara International',
    '',
    19130,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    1685.74,
    -2335.33,
    13.5469,
    2.29448,
    0,
    0,
    1771.7,
    -2517.23,
    20.2869,
    89.3074
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    8,
    'Pemerintah Daerah',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    1122.95,
    -2037.01,
    69.8995,
    268.111,
    6,
    6,
    1411.48,
    1541.84,
    16.3877,
    268.612
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    10,
    'SHOWROOM',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    557.224,
    -1293.52,
    17.2483,
    3.17169,
    0,
    2,
    1026.39,
    252.53,
    15.5392,
    178.872
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    5,
    'Kepolisian Garuda Unity',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    1555.41,
    -1675.57,
    16.1953,
    274.274,
    0,
    0,
    1552.8,
    -1674.51,
    2113.03,
    91.7622
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    12,
    'Boxing',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    2229.86,
    -1721.22,
    13.5608,
    134.421,
    0,
    7,
    774.001,
    -78.8461,
    1000.66,
    1.02202
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    13,
    'Bahamas LV',
    '',
    1314,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    2227.15,
    1837.09,
    10.8203,
    93.4703,
    100,
    3,
    -2636.59,
    1402.55,
    906.461,
    0.027976
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    14,
    'Bahamas',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    -2442.96,
    755.412,
    35.1719,
    179.937,
    5,
    17,
    493.394,
    -24.4781,
    1000.68,
    3.14442
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    15,
    'Universitas',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    2792.8,
    -1087.6,
    30.7188,
    271.79,
    7,
    7,
    1796.61,
    1314.53,
    1047.28,
    0
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    22,
    'Gedung Bintang',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    1570.44,
    -1337.45,
    16.4844,
    130.807,
    0,
    0,
    1548.41,
    -1363.74,
    326.218,
    177.6
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    23,
    'Ammunation Center',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    1368.8,
    -1279.86,
    13.5469,
    96.0912,
    0,
    7,
    315.647,
    -143.663,
    999.602,
    358.704
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    25,
    'Kantin',
    '',
    19130,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    288.603,
    1838.27,
    7.72656,
    357.048,
    0,
    0,
    288.671,
    1834.66,
    8.07565,
    180.614
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    26,
    'Basement',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    1,
    -1,
    0,
    0,
    0,
    0,
    1568.59,
    -1689.97,
    6.21875,
    177.857,
    6,
    6,
    1484.32,
    -2885.13,
    1586.5,
    268.962
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    29,
    'STAFF ONLY',
    '',
    19130,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    1,
    3,
    973.109,
    8.28099,
    1001.15,
    182.667,
    1,
    3,
    1494.47,
    1303.8,
    1093.29,
    0.034264
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    33,
    'VVIP ROOM',
    '',
    19130,
    3,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    1,
    1,
    -789.498,
    510.487,
    1367.37,
    181.348,
    1,
    3,
    934.563,
    8.20358,
    1000.99,
    181.931
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    0,
    'Rumah Sakit',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    2031.68,
    -1401.89,
    17.2711,
    178.063,
    5,
    5,
    873.714,
    702.618,
    5005.04,
    357.425
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    2,
    'Penambang',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    696.704,
    905.797,
    -38.6118,
    113.705,
    1,
    10,
    2541.68,
    1623.12,
    -5.52354,
    268.934
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    4,
    'Dragon Casino',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    2019.32,
    1007.8,
    10.8203,
    85.1605,
    0,
    10,
    2018.78,
    1017.86,
    996.875,
    92.7579
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: dropped
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: doors
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: dynamic_rusun
# ------------------------------------------------------------

INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    1,
    'Bahamas',
    '',
    1318,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    2421.54,
    -1219.58,
    25.54,
    180.488,
    55,
    2,
    1204.78,
    -13.6534,
    1000.92,
    357.277
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    3,
    'Pintu Penjara Federal',
    '',
    1247,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    313.489,
    1838.33,
    7.82812,
    0.777832,
    0,
    0,
    313.538,
    1835.4,
    7.80739,
    182.257
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    6,
    'Recycler',
    '',
    2912,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    2291.87,
    2764.06,
    10.8203,
    269.608,
    0,
    6,
    -1464.84,
    2646.84,
    28.9015,
    178.457
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    7,
    'Bandara International',
    '',
    19130,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    1685.74,
    -2335.33,
    13.5469,
    2.29448,
    0,
    0,
    1771.7,
    -2517.23,
    20.2869,
    89.3074
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    8,
    'Pemerintah Daerah',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    1122.95,
    -2037.01,
    69.8995,
    268.111,
    6,
    6,
    1411.48,
    1541.84,
    16.3877,
    268.612
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    10,
    'SHOWROOM',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    557.224,
    -1293.52,
    17.2483,
    3.17169,
    0,
    2,
    1026.39,
    252.53,
    15.5392,
    178.872
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    5,
    'Kepolisian Garuda Unity',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    1555.41,
    -1675.57,
    16.1953,
    274.274,
    0,
    0,
    1552.8,
    -1674.51,
    2113.03,
    91.7622
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    12,
    'Boxing',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    2229.86,
    -1721.22,
    13.5608,
    134.421,
    0,
    7,
    774.001,
    -78.8461,
    1000.66,
    1.02202
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    13,
    'Bahamas LV',
    '',
    1314,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    2227.15,
    1837.09,
    10.8203,
    93.4703,
    100,
    3,
    -2636.59,
    1402.55,
    906.461,
    0.027976
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    14,
    'Bahamas',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    -2442.96,
    755.412,
    35.1719,
    179.937,
    5,
    17,
    493.394,
    -24.4781,
    1000.68,
    3.14442
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    15,
    'Universitas',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    2792.8,
    -1087.6,
    30.7188,
    271.79,
    7,
    7,
    1796.61,
    1314.53,
    1047.28,
    0
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    22,
    'Gedung Bintang',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    1570.44,
    -1337.45,
    16.4844,
    130.807,
    0,
    0,
    1548.41,
    -1363.74,
    326.218,
    177.6
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    23,
    'Ammunation Center',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    1368.8,
    -1279.86,
    13.5469,
    96.0912,
    0,
    7,
    315.647,
    -143.663,
    999.602,
    358.704
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    25,
    'Kantin',
    '',
    19130,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    288.603,
    1838.27,
    7.72656,
    357.048,
    0,
    0,
    288.671,
    1834.66,
    8.07565,
    180.614
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    26,
    'Basement',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    1,
    -1,
    0,
    0,
    0,
    0,
    1568.59,
    -1689.97,
    6.21875,
    177.857,
    6,
    6,
    1484.32,
    -2885.13,
    1586.5,
    268.962
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    29,
    'STAFF ONLY',
    '',
    19130,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    1,
    3,
    973.109,
    8.28099,
    1001.15,
    182.667,
    1,
    3,
    1494.47,
    1303.8,
    1093.29,
    0.034264
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    33,
    'VVIP ROOM',
    '',
    19130,
    3,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    1,
    1,
    -789.498,
    510.487,
    1367.37,
    181.348,
    1,
    3,
    934.563,
    8.20358,
    1000.99,
    181.931
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    0,
    'Rumah Sakit',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    2031.68,
    -1401.89,
    17.2711,
    178.063,
    5,
    5,
    873.714,
    702.618,
    5005.04,
    357.425
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    2,
    'Penambang',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    696.704,
    905.797,
    -38.6118,
    113.705,
    1,
    10,
    2541.68,
    1623.12,
    -5.52354,
    268.934
  );
INSERT INTO
  `doors` (
    `ID`,
    `name`,
    `password`,
    `icon`,
    `mapicon`,
    `locked`,
    `admin`,
    `owner`,
    `vip`,
    `faction`,
    `family`,
    `garage`,
    `custom`,
    `extvw`,
    `extint`,
    `extposx`,
    `extposy`,
    `extposz`,
    `extposa`,
    `intvw`,
    `intint`,
    `intposx`,
    `intposy`,
    `intposz`,
    `intposa`
  )
VALUES
  (
    4,
    'Dragon Casino',
    '',
    19197,
    0,
    0,
    0,
    -1,
    0,
    0,
    -1,
    0,
    0,
    0,
    0,
    2019.32,
    1007.8,
    10.8203,
    85.1605,
    0,
    10,
    2018.78,
    1017.86,
    996.875,
    92.7579
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: dropped
# ------------------------------------------------------------

INSERT INTO
  `dynamic_rusun` (
    `rID`,
    `RusunOwner`,
    `RusunName`,
    `RusunOwnerID`,
    `RusunPrice`,
    `RusunInterior`,
    `RusunExtInterior`,
    `RusunWorld`,
    `ExtPosX`,
    `ExtPosY`,
    `ExtPosZ`,
    `ExtPosA`,
    `IntPosX`,
    `IntPosY`,
    `IntPosZ`,
    `IntPosA`
  )
VALUES
  (
    0,
    'N/A',
    'Epep',
    0,
    1,
    5,
    0,
    0,
    2233.21,
    -1165.92,
    25.8906,
    286.565,
    2233.73,
    -1115.19,
    1050.88,
    0.1506
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: emergencylog
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: dynamic_rusun
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: ems_brankas
# ------------------------------------------------------------

INSERT INTO
  `dynamic_rusun` (
    `rID`,
    `RusunOwner`,
    `RusunName`,
    `RusunOwnerID`,
    `RusunPrice`,
    `RusunInterior`,
    `RusunExtInterior`,
    `RusunWorld`,
    `ExtPosX`,
    `ExtPosY`,
    `ExtPosZ`,
    `ExtPosA`,
    `IntPosX`,
    `IntPosY`,
    `IntPosZ`,
    `IntPosA`
  )
VALUES
  (
    0,
    'N/A',
    'Epep',
    0,
    1,
    5,
    0,
    0,
    2233.21,
    -1165.92,
    25.8906,
    286.565,
    2233.73,
    -1115.19,
    1050.88,
    0.1506
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: emergencylog
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: factiongarage
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: ems_brankas
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: factionlogs
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: factiongarage
# ------------------------------------------------------------

INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    10,
    'PEDAGANG - Mengambil Beras sebanyak 10 dari Kulkas',
    '2025-02-02 04:58:44'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    10,
    'PEDAGANG - Mengambil Sambal sebanyak 10 dari Kulkas',
    '2025-02-02 04:59:09'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    10,
    'PEDAGANG - Mengambil Garam sebanyak 10 dari Kulkas',
    '2025-02-02 04:59:18'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    12,
    'PEDAGANG - Mengambil Sambal sebanyak 12 dari Kulkas',
    '2025-02-05 12:40:53'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    12,
    'PEDAGANG - Mengambil Beras sebanyak 12 dari Kulkas',
    '2025-02-05 12:41:06'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    12,
    'PEDAGANG - Mengambil Garam sebanyak 12 dari Kulkas',
    '2025-02-05 12:41:18'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    12,
    'PEDAGANG - Mengambil Gula sebanyak 12 dari Kulkas',
    '2025-02-05 12:41:26'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Kenzio_Alvaro',
    'Konidin',
    10,
    'PEDAGANG - Mengambil Sambal sebanyak 10 dari Kulkas',
    '2025-02-05 12:47:24'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Kenzio_Alvaro',
    'Konidin',
    10,
    'PEDAGANG - Mengambil Beras sebanyak 10 dari Kulkas',
    '2025-02-05 12:47:30'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Kenzio_Alvaro',
    'Konidin',
    10,
    'PEDAGANG - Mengambil Ikan sebanyak 10 dari Kulkas',
    '2025-02-05 12:47:35'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    12,
    'PEDAGANG - Mengambil Ikan sebanyak 12 dari Kulkas',
    '2025-02-05 13:57:20'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    8,
    'PEDAGANG - Mengambil Sambal sebanyak 8 dari Kulkas',
    '2025-02-05 13:57:48'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    8,
    'PEDAGANG - Mengambil Garam sebanyak 8 dari Kulkas',
    '2025-02-05 13:58:21'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    10,
    'PEDAGANG - Mengambil Air Mineral sebanyak 10 dari Kulkas',
    '2025-02-05 13:59:21'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    10,
    'PEDAGANG - Mengambil Beras sebanyak 10 dari Kulkas',
    '2025-02-05 14:02:09'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    10,
    'PEDAGANG - Mengambil Ikan sebanyak 10 dari Kulkas',
    '2025-02-05 14:02:18'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    10,
    'PEDAGANG - Mengambil Sambal sebanyak 10 dari Kulkas',
    '2025-02-05 14:02:32'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    8,
    'PEDAGANG - Mengambil Gula sebanyak 8 dari Kulkas',
    '2025-02-05 14:03:16'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    10,
    'PEDAGANG - Mengambil Air Mineral sebanyak 10 dari Kulkas',
    '2025-02-05 14:03:28'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    41,
    'Polda',
    '2026-05-15 00:18:38'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Kenou_Sweze',
    'kontollbakar',
    5000,
    'POLISI - Membeli Desert Eagle Seharga $5000',
    '2026-05-15 09:56:40'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: families
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: factionlogs
# ------------------------------------------------------------

INSERT INTO
  `families` (
    `F_ID`,
    `F_Name`,
    `F_Leader`,
    `F_Money`,
    `F_Icon`,
    `F_BrankasX`,
    `F_BrankasY`,
    `F_BrankasZ`,
    `F_BosDeskX`,
    `F_BosDeskY`,
    `F_BosDeskZ`,
    `F_ExtPosX`,
    `F_ExtPosY`,
    `F_ExtPosZ`,
    `F_ExtPosA`,
    `F_IntPosX`,
    `F_IntPosY`,
    `F_IntPosZ`,
    `F_IntPosA`,
    `F_Interior`,
    `F_Weapon1`,
    `F_Weapon2`,
    `F_Weapon3`,
    `F_Weapon4`,
    `F_Weapon5`,
    `F_Ammo1`,
    `F_Ammo2`,
    `F_Ammo3`,
    `F_Ammo4`,
    `F_Ammo5`,
    `F_RedMoney`,
    `F_GarageX`,
    `F_GarageY`,
    `F_GarageZ`,
    `F_GarageSpawnX`,
    `F_GarageSpawnY`,
    `F_GarageSpawnZ`,
    `F_GarageSpawnA`,
    `F_GarageWorld`,
    `F_GarageInterior`
  )
VALUES
  (
    0,
    'FAMOUS',
    'Ryuxa_Korpse',
    0,
    1330,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    10,
    'PEDAGANG - Mengambil Beras sebanyak 10 dari Kulkas',
    '2025-02-02 04:58:44'
  );

INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    10,
    'PEDAGANG - Mengambil Sambal sebanyak 10 dari Kulkas',
    '2025-02-02 04:59:09'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    10,
    'PEDAGANG - Mengambil Garam sebanyak 10 dari Kulkas',
    '2025-02-02 04:59:18'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    12,
    'PEDAGANG - Mengambil Sambal sebanyak 12 dari Kulkas',
    '2025-02-05 12:40:53'
  );
# ------------------------------------------------------------
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    12,
    'PEDAGANG - Mengambil Beras sebanyak 12 dari Kulkas',
    '2025-02-05 12:41:06'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    12,
    'PEDAGANG - Mengambil Garam sebanyak 12 dari Kulkas',
    '2025-02-05 12:41:18'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    12,
    'PEDAGANG - Mengambil Gula sebanyak 12 dari Kulkas',
    '2025-02-05 12:41:26'
  );
# DATA DUMP FOR TABLE: families_garage
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Kenzio_Alvaro',
    'Konidin',
    10,
    'PEDAGANG - Mengambil Sambal sebanyak 10 dari Kulkas',
    '2025-02-05 12:47:24'
  );
# ------------------------------------------------------------
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Kenzio_Alvaro',
    'Konidin',
    10,
    'PEDAGANG - Mengambil Beras sebanyak 10 dari Kulkas',
    '2025-02-05 12:47:30'
  );

INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Kenzio_Alvaro',
    'Konidin',
    10,
    'PEDAGANG - Mengambil Ikan sebanyak 10 dari Kulkas',
    '2025-02-05 12:47:35'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    12,
    'PEDAGANG - Mengambil Ikan sebanyak 12 dari Kulkas',
    '2025-02-05 13:57:20'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    8,
    'PEDAGANG - Mengambil Sambal sebanyak 8 dari Kulkas',
    '2025-02-05 13:57:48'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    8,
    'PEDAGANG - Mengambil Garam sebanyak 8 dari Kulkas',
    '2025-02-05 13:58:21'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    10,
    'PEDAGANG - Mengambil Air Mineral sebanyak 10 dari Kulkas',
    '2025-02-05 13:59:21'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    10,
    'PEDAGANG - Mengambil Beras sebanyak 10 dari Kulkas',
    '2025-02-05 14:02:09'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    10,
    'PEDAGANG - Mengambil Ikan sebanyak 10 dari Kulkas',
    '2025-02-05 14:02:18'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    10,
    'PEDAGANG - Mengambil Sambal sebanyak 10 dari Kulkas',
    '2025-02-05 14:02:32'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    8,
    'PEDAGANG - Mengambil Gula sebanyak 8 dari Kulkas',
    '2025-02-05 14:03:16'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    10,
    'PEDAGANG - Mengambil Air Mineral sebanyak 10 dari Kulkas',
    '2025-02-05 14:03:28'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    41,
    'Polda',
    '2026-05-15 00:18:38'
  );
INSERT INTO
  `factionlogs` (`Name`, `UCP`, `Value`, `Faction`, `Time`)
VALUES
  (
    'Kenou_Sweze',
    'kontollbakar',
    5000,
    'POLISI - Membeli Desert Eagle Seharga $5000',
    '2026-05-15 09:56:40'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: families
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: familieslogs
# ------------------------------------------------------------

INSERT INTO
  `families` (
    `F_ID`,
    `F_Name`,
    `F_Leader`,
    `F_Money`,
    `F_Icon`,
    `F_BrankasX`,
    `F_BrankasY`,
    `F_BrankasZ`,
    `F_BosDeskX`,
    `F_BosDeskY`,
    `F_BosDeskZ`,
    `F_ExtPosX`,
    `F_ExtPosY`,
    `F_ExtPosZ`,
    `F_ExtPosA`,
    `F_IntPosX`,
    `F_IntPosY`,
    `F_IntPosZ`,
    `F_IntPosA`,
    `F_Interior`,
    `F_Weapon1`,
    `F_Weapon2`,
    `F_Weapon3`,
    `F_Weapon4`,
    `F_Weapon5`,
    `F_Ammo1`,
    `F_Ammo2`,
    `F_Ammo3`,
    `F_Ammo4`,
    `F_Ammo5`,
    `F_RedMoney`,
    `F_GarageX`,
    `F_GarageY`,
    `F_GarageZ`,
    `F_GarageSpawnX`,
    `F_GarageSpawnY`,
    `F_GarageSpawnZ`,
    `F_GarageSpawnA`,
    `F_GarageWorld`,
    `F_GarageInterior`
  )
VALUES
  (
    0,
    'FAMOUS',
    'Ryuxa_Korpse',
    0,
    1330,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: families_garage
# ------------------------------------------------------------



# ------------------------------------------------------------
# DATA DUMP FOR TABLE: gate
# ------------------------------------------------------------
# ------------------------------------------------------------

# DATA DUMP FOR TABLE: familieslogs
# ------------------------------------------------------------


INSERT INTO
  `gate` (
    `ID`,
    `Model`,
    `Faction`,
    `Family`,
    `House`,
    `Owner`,
    `Speed`,
    `cX`,
    `cY`,
    `cZ`,
    `cRX`,
    `cRY`,
    `cRZ`,
    `oX`,
    `oY`,
    `oZ`,
    `oRX`,
    `oRY`,
    `oRZ`
  )
VALUES
  (
    0,
    985,
    0,
    -1,
    -1,
    5,
    2,
    325.652,
    -1184.74,
    75.6191,
    0,
    0,
    38.8,
    321.268,
    -1188.43,
    75.5991,
    0,
    0,
    38.2
  );
# ------------------------------------------------------------

# DATA DUMP FOR TABLE: gate
# ------------------------------------------------------------
# ------------------------------------------------------------
# DATA DUMP FOR TABLE: gudang

# ------------------------------------------------------------

INSERT INTO
  `gate` (
    `ID`,
    `Model`,
    `Faction`,
    `Family`,
    `House`,
    `Owner`,
    `Speed`,
    `cX`,
    `cY`,
    `cZ`,
    `cRX`,
    `cRY`,
    `cRZ`,
    `oX`,
    `oY`,
    `oZ`,
    `oRX`,
    `oRY`,
    `oRZ`
  )
VALUES
  (
    0,
    985,
    0,
    -1,
    -1,
    5,
    2,
    325.652,
    -1184.74,
    75.6191,
    0,
    0,
    38.8,
    321.268,
    -1188.43,
    75.5991,
    0,
    0,
    38.2
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: gudang
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: house
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: house
# ------------------------------------------------------------

INSERT INTO
  `house` (
    `ID`,
    `HS_Owner`,
    `HS_OwnerID`,
    `HS_Type`,
    `HS_Claimed`,
    `HS_ExtPosX`,
    `HS_ExtPosY`,
    `HS_ExtPosZ`,
    `HS_ExtPosA`,
    `HS_IntPosX`,
    `HS_IntPosY`,
    `HS_IntPosZ`,
    `HS_IntPosA`,
    `HS_Capacity`,
    `HS_Interior`,
    `HS_Weapon1`,
    `HS_Weapon2`,
    `HS_Weapon3`,
    `HS_Weapon4`,
    `HS_Weapon5`,
    `HS_Ammo1`,
    `HS_Ammo2`,
    `HS_Ammo3`,
    `HS_Ammo4`,
    `HS_Ammo5`,
    `HS_GarageX`,
    `HS_GarageY`,
    `HS_GarageZ`,
    `HS_GarageSpawnX`,
    `HS_GarageSpawnY`,
    `HS_GarageSpawnZ`,
    `HS_GarageSpawnA`,
    `HS_GarageInterior`,
    `HS_GarageWorld`,
    `HS_HelipadX`,
    `HS_HelipadY`,
    `HS_HelipadZ`,
    `HS_HelipadSpawnX`,
    `HS_HelipadSpawnY`,
    `HS_HelipadSpawnZ`,
    `HS_HelipadSpawnA`,
    `HS_HelipadInterior`,
    `HS_HelipadWorld`,
    `HS_BrankasX`,
    `HS_BrankasY`,
    `HS_BrankasZ`
  )
VALUES
  (
    0,
    'Ryuxa_Korpse',
    1,
    4,
    1,
    2233.29,
    -1160.02,
    25.8906,
    307.698,
    1155.86,
    -1651.19,
    -26.7109,
    358.986,
    0,
    3,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1152.59,
    -1648.16,
    -30.4609
  );
INSERT INTO
  `house` (
    `ID`,
    `HS_Owner`,
    `HS_OwnerID`,
    `HS_Type`,
    `HS_Claimed`,
    `HS_ExtPosX`,
    `HS_ExtPosY`,
    `HS_ExtPosZ`,
    `HS_ExtPosA`,
    `HS_IntPosX`,
    `HS_IntPosY`,
    `HS_IntPosZ`,
    `HS_IntPosA`,
    `HS_Capacity`,
    `HS_Interior`,
    `HS_Weapon1`,
    `HS_Weapon2`,
    `HS_Weapon3`,
    `HS_Weapon4`,
    `HS_Weapon5`,
    `HS_Ammo1`,
    `HS_Ammo2`,
    `HS_Ammo3`,
    `HS_Ammo4`,
    `HS_Ammo5`,
    `HS_GarageX`,
    `HS_GarageY`,
    `HS_GarageZ`,
    `HS_GarageSpawnX`,
    `HS_GarageSpawnY`,
    `HS_GarageSpawnZ`,
    `HS_GarageSpawnA`,
    `HS_GarageInterior`,
    `HS_GarageWorld`,
    `HS_HelipadX`,
    `HS_HelipadY`,
    `HS_HelipadZ`,
    `HS_HelipadSpawnX`,
    `HS_HelipadSpawnY`,
    `HS_HelipadSpawnZ`,
    `HS_HelipadSpawnA`,
    `HS_HelipadInterior`,
    `HS_HelipadWorld`,
    `HS_BrankasX`,
    `HS_BrankasY`,
    `HS_BrankasZ`
  )
VALUES
  (
    1,
    'Ryuxa_Korpse',
    1,
    3,
    1,
    1411.1,
    -920.883,
    38.4269,
    349.253,
    1155.86,
    -1651.19,
    -26.7109,
    358.986,
    0.019998,
    3,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1152.04,
    -1633.69,
    -26.4713
  );
INSERT INTO
  `house` (
    `ID`,
    `HS_Owner`,
    `HS_OwnerID`,
    `HS_Type`,
    `HS_Claimed`,
    `HS_ExtPosX`,
    `HS_ExtPosY`,
    `HS_ExtPosZ`,
    `HS_ExtPosA`,
    `HS_IntPosX`,
    `HS_IntPosY`,
    `HS_IntPosZ`,
    `HS_IntPosA`,
    `HS_Capacity`,
    `HS_Interior`,
    `HS_Weapon1`,
    `HS_Weapon2`,
    `HS_Weapon3`,
    `HS_Weapon4`,
    `HS_Weapon5`,
    `HS_Ammo1`,
    `HS_Ammo2`,
    `HS_Ammo3`,
    `HS_Ammo4`,
    `HS_Ammo5`,
    `HS_GarageX`,
    `HS_GarageY`,
    `HS_GarageZ`,
    `HS_GarageSpawnX`,
    `HS_GarageSpawnY`,
    `HS_GarageSpawnZ`,
    `HS_GarageSpawnA`,
    `HS_GarageInterior`,
    `HS_GarageWorld`,
    `HS_HelipadX`,
    `HS_HelipadY`,
    `HS_HelipadZ`,
    `HS_HelipadSpawnX`,
    `HS_HelipadSpawnY`,
    `HS_HelipadSpawnZ`,
    `HS_HelipadSpawnA`,
    `HS_HelipadInterior`,
    `HS_HelipadWorld`,
    `HS_BrankasX`,
    `HS_BrankasY`,
    `HS_BrankasZ`
  )
VALUES
  (
    2,
    'Mazuqi_Alexandra',
    21,
    3,
    1,
    405.785,
    -1266.78,
    50.0398,
    210.862,
    1155.86,
    -1651.19,
    -26.7109,
    358.986,
    0.009999,
    3,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1165.6,
    -1643.98,
    -26.7109
  );
INSERT INTO
  `house` (
    `ID`,
    `HS_Owner`,
    `HS_OwnerID`,
    `HS_Type`,
    `HS_Claimed`,
    `HS_ExtPosX`,
    `HS_ExtPosY`,
    `HS_ExtPosZ`,
    `HS_ExtPosA`,
    `HS_IntPosX`,
    `HS_IntPosY`,
    `HS_IntPosZ`,
    `HS_IntPosA`,
    `HS_Capacity`,
    `HS_Interior`,
    `HS_Weapon1`,
    `HS_Weapon2`,
    `HS_Weapon3`,
    `HS_Weapon4`,
    `HS_Weapon5`,
    `HS_Ammo1`,
    `HS_Ammo2`,
    `HS_Ammo3`,
    `HS_Ammo4`,
    `HS_Ammo5`,
    `HS_GarageX`,
    `HS_GarageY`,
    `HS_GarageZ`,
    `HS_GarageSpawnX`,
    `HS_GarageSpawnY`,
    `HS_GarageSpawnZ`,
    `HS_GarageSpawnA`,
    `HS_GarageInterior`,
    `HS_GarageWorld`,
    `HS_HelipadX`,
    `HS_HelipadY`,
    `HS_HelipadZ`,
    `HS_HelipadSpawnX`,
    `HS_HelipadSpawnY`,
    `HS_HelipadSpawnZ`,
    `HS_HelipadSpawnA`,
    `HS_HelipadInterior`,
    `HS_HelipadWorld`,
    `HS_BrankasX`,
    `HS_BrankasY`,
    `HS_BrankasZ`
  )
VALUES
  (
    3,
    'singkong',
    6,
    3,
    1,
    1929.85,
    2774.1,
    10.8203,
    270.705,
    1155.86,
    -1651.19,
    -26.7109,
    358.986,
    0,
    3,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0
  );
INSERT INTO
  `house` (
    `ID`,
    `HS_Owner`,
    `HS_OwnerID`,
    `HS_Type`,
    `HS_Claimed`,
    `HS_ExtPosX`,
    `HS_ExtPosY`,
    `HS_ExtPosZ`,
    `HS_ExtPosA`,
    `HS_IntPosX`,
    `HS_IntPosY`,
    `HS_IntPosZ`,
    `HS_IntPosA`,
    `HS_Capacity`,
    `HS_Interior`,
    `HS_Weapon1`,
    `HS_Weapon2`,
    `HS_Weapon3`,
    `HS_Weapon4`,
    `HS_Weapon5`,
    `HS_Ammo1`,
    `HS_Ammo2`,
    `HS_Ammo3`,
    `HS_Ammo4`,
    `HS_Ammo5`,
    `HS_GarageX`,
    `HS_GarageY`,
    `HS_GarageZ`,
    `HS_GarageSpawnX`,
    `HS_GarageSpawnY`,
    `HS_GarageSpawnZ`,
    `HS_GarageSpawnA`,
    `HS_GarageInterior`,
    `HS_GarageWorld`,
    `HS_HelipadX`,
    `HS_HelipadY`,
    `HS_HelipadZ`,
    `HS_HelipadSpawnX`,
    `HS_HelipadSpawnY`,
    `HS_HelipadSpawnZ`,
    `HS_HelipadSpawnA`,
    `HS_HelipadInterior`,
    `HS_HelipadWorld`,
    `HS_BrankasX`,
    `HS_BrankasY`,
    `HS_BrankasZ`
  )
VALUES
  (
    4,
    'Chymocii_Ruby',
    5,
    3,
    1,
    300.218,
    -1154.44,
    81.3858,
    314.807,
    1155.86,
    -1651.19,
    -26.7109,
    358.986,
    0,
    3,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: house_garkot
# ------------------------------------------------------------

INSERT INTO
  `house` (
    `ID`,
    `HS_Owner`,
    `HS_OwnerID`,
    `HS_Type`,
    `HS_Claimed`,
    `HS_ExtPosX`,
    `HS_ExtPosY`,
    `HS_ExtPosZ`,
    `HS_ExtPosA`,
    `HS_IntPosX`,
    `HS_IntPosY`,
    `HS_IntPosZ`,
    `HS_IntPosA`,
    `HS_Capacity`,
    `HS_Interior`,
    `HS_Weapon1`,
    `HS_Weapon2`,
    `HS_Weapon3`,
    `HS_Weapon4`,
    `HS_Weapon5`,
    `HS_Ammo1`,
    `HS_Ammo2`,
    `HS_Ammo3`,
    `HS_Ammo4`,
    `HS_Ammo5`,
    `HS_GarageX`,
    `HS_GarageY`,
    `HS_GarageZ`,
    `HS_GarageSpawnX`,
    `HS_GarageSpawnY`,
    `HS_GarageSpawnZ`,
    `HS_GarageSpawnA`,
    `HS_GarageInterior`,
    `HS_GarageWorld`,
    `HS_HelipadX`,
    `HS_HelipadY`,
    `HS_HelipadZ`,
    `HS_HelipadSpawnX`,
    `HS_HelipadSpawnY`,
    `HS_HelipadSpawnZ`,
    `HS_HelipadSpawnA`,
    `HS_HelipadInterior`,
    `HS_HelipadWorld`,
    `HS_BrankasX`,
    `HS_BrankasY`,
    `HS_BrankasZ`
  )
VALUES
  (
    0,
    'Ryuxa_Korpse',
    1,
    4,
    1,
    2233.29,
    -1160.02,
    25.8906,
    307.698,
    1155.86,
    -1651.19,
    -26.7109,
    358.986,
    0,
    3,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1152.59,
    -1648.16,
    -30.4609
  );
INSERT INTO
  `house` (
    `ID`,
    `HS_Owner`,
    `HS_OwnerID`,
    `HS_Type`,
    `HS_Claimed`,
    `HS_ExtPosX`,
    `HS_ExtPosY`,
    `HS_ExtPosZ`,
    `HS_ExtPosA`,
    `HS_IntPosX`,
    `HS_IntPosY`,
    `HS_IntPosZ`,
    `HS_IntPosA`,
    `HS_Capacity`,
    `HS_Interior`,
    `HS_Weapon1`,
    `HS_Weapon2`,
    `HS_Weapon3`,
    `HS_Weapon4`,
    `HS_Weapon5`,
    `HS_Ammo1`,
    `HS_Ammo2`,
    `HS_Ammo3`,
    `HS_Ammo4`,
    `HS_Ammo5`,
    `HS_GarageX`,
    `HS_GarageY`,
    `HS_GarageZ`,
    `HS_GarageSpawnX`,
    `HS_GarageSpawnY`,
    `HS_GarageSpawnZ`,
    `HS_GarageSpawnA`,
    `HS_GarageInterior`,
    `HS_GarageWorld`,
    `HS_HelipadX`,
    `HS_HelipadY`,
    `HS_HelipadZ`,
    `HS_HelipadSpawnX`,
    `HS_HelipadSpawnY`,
    `HS_HelipadSpawnZ`,
    `HS_HelipadSpawnA`,
    `HS_HelipadInterior`,
    `HS_HelipadWorld`,
    `HS_BrankasX`,
    `HS_BrankasY`,
    `HS_BrankasZ`
  )
VALUES
  (
    1,
    'Ryuxa_Korpse',
    1,
    3,
    1,
    1411.1,
    -920.883,
    38.4269,
    349.253,
    1155.86,
    -1651.19,
    -26.7109,
    358.986,
    0.019998,
    3,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1152.04,
    -1633.69,
    -26.4713
  );
INSERT INTO
  `house` (
    `ID`,
    `HS_Owner`,
    `HS_OwnerID`,
    `HS_Type`,
    `HS_Claimed`,
    `HS_ExtPosX`,
    `HS_ExtPosY`,
    `HS_ExtPosZ`,
    `HS_ExtPosA`,
    `HS_IntPosX`,
    `HS_IntPosY`,
    `HS_IntPosZ`,
    `HS_IntPosA`,
    `HS_Capacity`,
    `HS_Interior`,
    `HS_Weapon1`,
    `HS_Weapon2`,
    `HS_Weapon3`,
    `HS_Weapon4`,
    `HS_Weapon5`,
    `HS_Ammo1`,
    `HS_Ammo2`,
    `HS_Ammo3`,
    `HS_Ammo4`,
    `HS_Ammo5`,
    `HS_GarageX`,
    `HS_GarageY`,
    `HS_GarageZ`,
    `HS_GarageSpawnX`,
    `HS_GarageSpawnY`,
    `HS_GarageSpawnZ`,
    `HS_GarageSpawnA`,
    `HS_GarageInterior`,
    `HS_GarageWorld`,
    `HS_HelipadX`,
    `HS_HelipadY`,
    `HS_HelipadZ`,
    `HS_HelipadSpawnX`,
    `HS_HelipadSpawnY`,
    `HS_HelipadSpawnZ`,
    `HS_HelipadSpawnA`,
    `HS_HelipadInterior`,
    `HS_HelipadWorld`,
    `HS_BrankasX`,
    `HS_BrankasY`,
    `HS_BrankasZ`
  )
VALUES
  (
    2,
    'Mazuqi_Alexandra',
    21,
    3,
    1,
    405.785,
    -1266.78,
    50.0398,
    210.862,
    1155.86,
    -1651.19,
    -26.7109,
    358.986,
    0.009999,
    3,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1165.6,
    -1643.98,
    -26.7109
  );
INSERT INTO
  `house` (
    `ID`,
    `HS_Owner`,
    `HS_OwnerID`,
    `HS_Type`,
    `HS_Claimed`,
    `HS_ExtPosX`,
    `HS_ExtPosY`,
    `HS_ExtPosZ`,
    `HS_ExtPosA`,
    `HS_IntPosX`,
    `HS_IntPosY`,
    `HS_IntPosZ`,
    `HS_IntPosA`,
    `HS_Capacity`,
    `HS_Interior`,
    `HS_Weapon1`,
    `HS_Weapon2`,
    `HS_Weapon3`,
    `HS_Weapon4`,
    `HS_Weapon5`,
    `HS_Ammo1`,
    `HS_Ammo2`,
    `HS_Ammo3`,
    `HS_Ammo4`,
    `HS_Ammo5`,
    `HS_GarageX`,
    `HS_GarageY`,
    `HS_GarageZ`,
    `HS_GarageSpawnX`,
    `HS_GarageSpawnY`,
    `HS_GarageSpawnZ`,
    `HS_GarageSpawnA`,
    `HS_GarageInterior`,
    `HS_GarageWorld`,
    `HS_HelipadX`,
    `HS_HelipadY`,
    `HS_HelipadZ`,
    `HS_HelipadSpawnX`,
    `HS_HelipadSpawnY`,
    `HS_HelipadSpawnZ`,
    `HS_HelipadSpawnA`,
    `HS_HelipadInterior`,
    `HS_HelipadWorld`,
    `HS_BrankasX`,
    `HS_BrankasY`,
    `HS_BrankasZ`
  )
VALUES
  (
    3,
    'singkong',
    6,
    3,
    1,
    1929.85,
    2774.1,
    10.8203,
    270.705,
    1155.86,
    -1651.19,
    -26.7109,
    358.986,
    0,
    3,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0
  );
INSERT INTO
  `house` (
    `ID`,
    `HS_Owner`,
    `HS_OwnerID`,
    `HS_Type`,
    `HS_Claimed`,
    `HS_ExtPosX`,
    `HS_ExtPosY`,
    `HS_ExtPosZ`,
    `HS_ExtPosA`,
    `HS_IntPosX`,
    `HS_IntPosY`,
    `HS_IntPosZ`,
    `HS_IntPosA`,
    `HS_Capacity`,
    `HS_Interior`,
    `HS_Weapon1`,
    `HS_Weapon2`,
    `HS_Weapon3`,
    `HS_Weapon4`,
    `HS_Weapon5`,
    `HS_Ammo1`,
    `HS_Ammo2`,
    `HS_Ammo3`,
    `HS_Ammo4`,
    `HS_Ammo5`,
    `HS_GarageX`,
    `HS_GarageY`,
    `HS_GarageZ`,
    `HS_GarageSpawnX`,
    `HS_GarageSpawnY`,
    `HS_GarageSpawnZ`,
    `HS_GarageSpawnA`,
    `HS_GarageInterior`,
    `HS_GarageWorld`,
    `HS_HelipadX`,
    `HS_HelipadY`,
    `HS_HelipadZ`,
    `HS_HelipadSpawnX`,
    `HS_HelipadSpawnY`,
    `HS_HelipadSpawnZ`,
    `HS_HelipadSpawnA`,
    `HS_HelipadInterior`,
    `HS_HelipadWorld`,
    `HS_BrankasX`,
    `HS_BrankasY`,
    `HS_BrankasZ`
  )
VALUES
  (
    4,
    'Chymocii_Ruby',
    5,
    3,
    1,
    300.218,
    -1154.44,
    81.3858,
    314.807,
    1155.86,
    -1651.19,
    -26.7109,
    358.986,
    0,
    3,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: house_garkot
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: hunting
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: hunting
# ------------------------------------------------------------

INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (1, -586, -2263, 25, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (0, -546.081, -2237, 31.4628, 0, -10, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (2, -588, -2290, 26.76, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (3, -590, -2351, 27, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (4, -583, -2383, 28, 0, -13, -34, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (5, -609, -2392, 27, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (6, -564.351, -2400, 45.8716, 0, -22, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (7, -525, -2365, 51, 0, -22, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (8, -520, -2345, 49, -5, -23, -2, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (9, -495.754, -2251.64, 37.921, 0, 8.3, -172.9, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (10, -500.922, -2199.1, 53.6064, 0, 12, -53, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (11, -533.003, -2208.06, 42.526, 0, 7, -93, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (12, -531.923, -2279.91, 30.8913, 0, -8, -128, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (13, -611, -2311, 29, 0, 6, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (14, -620, -2289, 26, 7, -2, 150, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (15, -618.978, -2262, 24.6396, 2, 0, 101, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (16, -639, -2312, 35, 0, -1, 11, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (17, -567, -2320, 27, 3, -7, 75, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (18, -507.057, -2292.01, 33.4867, 3, 6, -146, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (19, -610, -2233, 24, 0, 2, -177, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (20, -653.051, -2277.94, 27.9265, 0, 5, 130, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (21, -666, -2306, 32.17, 0, 0, -85, 0, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: iconmaps
# ------------------------------------------------------------

INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (1, -586, -2263, 25, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (0, -546.081, -2237, 31.4628, 0, -10, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (2, -588, -2290, 26.76, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (3, -590, -2351, 27, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (4, -583, -2383, 28, 0, -13, -34, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (5, -609, -2392, 27, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (6, -564.351, -2400, 45.8716, 0, -22, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (7, -525, -2365, 51, 0, -22, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (8, -520, -2345, 49, -5, -23, -2, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (9, -495.754, -2251.64, 37.921, 0, 8.3, -172.9, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (10, -500.922, -2199.1, 53.6064, 0, 12, -53, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (11, -533.003, -2208.06, 42.526, 0, 7, -93, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (12, -531.923, -2279.91, 30.8913, 0, -8, -128, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (13, -611, -2311, 29, 0, 6, 0, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (14, -620, -2289, 26, 7, -2, 150, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (15, -618.978, -2262, 24.6396, 2, 0, 101, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (16, -639, -2312, 35, 0, -1, 11, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (17, -567, -2320, 27, 3, -7, 75, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (18, -507.057, -2292.01, 33.4867, 3, 6, -146, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (19, -610, -2233, 24, 0, 2, -177, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (20, -653.051, -2277.94, 27.9265, 0, 5, 130, 0, 0, 0);
INSERT INTO
  `hunting` (
    `DeerID`,
    `DeerX`,
    `DeerY`,
    `DeerZ`,
    `DeerRX`,
    `DeerRY`,
    `DeerRZ`,
    `DeerInterior`,
    `DeerWorld`,
    `DeerTime`
  )
VALUES
  (21, -666, -2306, 32.17, 0, 0, -85, 0, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: iconmaps
# ------------------------------------------------------------

INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (0, 32, 0, 0, 2164.17, -1801.37, 13.376);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (1, 32, 0, 0, 2216.46, -1167.53, 25.7266);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (2, 5, 0, 0, 1687.78, -2292.09, -1.2281);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (3, 32, 0, 0, 184.959, -108.066, 2.02344);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (4, 32, 0, 0, -3.62687, 1220.92, 19.3527);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (5, 32, 0, 0, 2628.12, 738.582, 10.8203);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (6, 25, 0, 0, 1967.45, 1623.21, 12.8621);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (7, 25, 0, 0, 2196.79, 1677.22, 12.4672);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (8, 25, 0, 0, 2238.91, 1285.6, 10.9203);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (9, 40, 0, 0, 2847.95, -2067, 10.7737);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (10, 40, 0, 0, 3434.93, -2066.57, 15.5637);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (11, 54, 0, 0, 659.632, -1866.91, 5.46094);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: icons
# ------------------------------------------------------------

INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (0, 32, 0, 0, 2164.17, -1801.37, 13.376);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (1, 32, 0, 0, 2216.46, -1167.53, 25.7266);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (2, 5, 0, 0, 1687.78, -2292.09, -1.2281);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (3, 32, 0, 0, 184.959, -108.066, 2.02344);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (4, 32, 0, 0, -3.62687, 1220.92, 19.3527);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (5, 32, 0, 0, 2628.12, 738.582, 10.8203);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (6, 25, 0, 0, 1967.45, 1623.21, 12.8621);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (7, 25, 0, 0, 2196.79, 1677.22, 12.4672);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (8, 25, 0, 0, 2238.91, 1285.6, 10.9203);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (9, 40, 0, 0, 2847.95, -2067, 10.7737);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (10, 40, 0, 0, 3434.93, -2066.57, 15.5637);
INSERT INTO
  `iconmaps` (
    `ID`,
    `IconID`,
    `IconInterior`,
    `IconWorld`,
    `IconX`,
    `IconY`,
    `IconZ`
  )
VALUES
  (11, 54, 0, 0, 659.632, -1866.91, 5.46094);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: icons
# ------------------------------------------------------------

INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (0, 2164.17, -1801.37, 13.376, 0, 0, 32);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (1, 2216.46, -1167.53, 25.7266, 0, 0, 32);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (2, 1687.78, -2292.09, -1.2281, 0, 0, 5);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (3, 184.959, -108.066, 2.02344, 0, 0, 32);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (4, -3.62687, 1220.92, 19.3527, 0, 0, 32);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (5, 2628.12, 738.582, 10.8203, 0, 0, 32);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (6, 1967.45, 1623.21, 12.8621, 0, 0, 25);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (7, 2196.79, 1677.22, 12.4672, 0, 0, 25);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (8, 2238.91, 1285.6, 10.9203, 0, 0, 25);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (9, 2847.95, -2067, 10.7737, 0, 0, 40);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (10, 3434.93, -2066.57, 15.5637, 0, 0, 40);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (11, 659.632, -1866.91, 5.46094, 0, 0, 54);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (12, 2194.16, -999.307, 63.2494, 0, 0, 48);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (13, 2027.46, 1008.67, 10.8203, 0, 0, 49);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (14, 2182.78, -1986.65, 13.5503, 0, 0, 1);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: inventory
# ------------------------------------------------------------

INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (0, 2164.17, -1801.37, 13.376, 0, 0, 32);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (1, 2216.46, -1167.53, 25.7266, 0, 0, 32);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (2, 1687.78, -2292.09, -1.2281, 0, 0, 5);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (3, 184.959, -108.066, 2.02344, 0, 0, 32);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (4, -3.62687, 1220.92, 19.3527, 0, 0, 32);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (5, 2628.12, 738.582, 10.8203, 0, 0, 32);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (6, 1967.45, 1623.21, 12.8621, 0, 0, 25);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (7, 2196.79, 1677.22, 12.4672, 0, 0, 25);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (8, 2238.91, 1285.6, 10.9203, 0, 0, 25);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (9, 2847.95, -2067, 10.7737, 0, 0, 40);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (10, 3434.93, -2066.57, 15.5637, 0, 0, 40);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (11, 659.632, -1866.91, 5.46094, 0, 0, 54);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (12, 2194.16, -999.307, 63.2494, 0, 0, 48);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (13, 2027.46, 1008.67, 10.8203, 0, 0, 49);
INSERT INTO
  `icons` (
    `iconID`,
    `iconLocationX`,
    `iconLocationY`,
    `iconLocationZ`,
    `iconInterior`,
    `iconWorld`,
    `iconType`
  )
VALUES
  (14, 2182.78, -1986.65, 13.5503, 0, 0, 1);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: inventory
# ------------------------------------------------------------

INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (3, 7, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (3, 8, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (3, 9, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (2, 11, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (2, 12, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (4, 15, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (4, 16, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (4, 17, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (5, 20, 'Nasi Goreng', 2355, 12);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (5, 21, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (4, 23, 'Radio', 19942, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 26, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 27, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (7, 30, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (7, 31, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (7, 32, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 35, 'Earphone', 19424, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 37, 'Marijuana', 1575, 4);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (8, 39, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (8, 40, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (8, 41, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (10, 44, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (10, 45, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (10, 46, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (9, 47, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (9, 48, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (9, 49, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 53, 'Batu Kotor', 3930, 3);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 54, 'Material', 19843, 2);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (11, 55, 'Backpack', 3026, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (11, 56, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (11, 57, 'Radio', 19942, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (12, 60, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (12, 61, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (12, 62, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (12, 63, 'Rokok', 19896, 24);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (12, 64, 'Korek Api', 19998, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (13, 75, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (13, 76, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (13, 77, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (14, 79, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (14, 80, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (14, 81, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (15, 83, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (15, 84, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (15, 85, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (16, 89, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (16, 90, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (16, 91, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (17, 95, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (17, 96, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (17, 97, 'Jus Apel', 19564, 20);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (17, 98, 'Bakso', 19567, 20);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (18, 101, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (18, 102, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (18, 103, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (19, 105, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (19, 106, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (19, 107, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (20, 109, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (20, 110, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (20, 111, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (21, 113, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (21, 114, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (21, 115, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (22, 117, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (22, 118, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (22, 119, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 120, 'Backpack', 3026, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 121, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 122, 'Kebab A5', 2769, 20);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 123, 'Jus Apel', 19564, 19);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (5, 124, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (21, 126, 'Earphone', 19424, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (24, 127, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (24, 128, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (24, 129, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 131, 'Beras', 2060, 2);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 134, 'Nasi Goreng', 2355, 8);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 136, 'Sampah Makanan', 2840, 4);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (25, 137, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (25, 138, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (25, 139, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (24, 143, 'Nasi Pecel', 2355, 9);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (24, 144, 'Sampah Makanan', 2840, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 146, 'Ikan', 19630, 2);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 150, 'Kopi Kenangan', 19835, 9);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 151, 'Bakso', 19567, 9);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 158, 'Sampah Makanan', 2840, 2);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 159, 'Rokok', 19896, 20);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 160, 'Korek Api', 19998, 20);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 162, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 163, 'Rokok', 19896, 5);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 165, 'Petasan', 3790, 19);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (26, 166, 'Backpack', 3026, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (27, 167, 'Backpack', 3026, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (29, 173, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (29, 174, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (29, 175, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 177, 'Nasi Goreng', 2355, 8);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 178, 'Es Teh', 1546, 6);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 179, 'Batu Kotor', 3930, 2);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 180, 'Batu Bersih', 2936, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 181, 'Sampah Makanan', 2840, 6);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 182, 'Besi', 19809, 3);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 183, 'Tembaga', 11748, 3);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 184, 'Emas', 19941, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 187, 'Kayu Kemas', 2912, 4);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 189, 'Ayam Hidup', 16776, 2);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 190, 'Ayam Potong', 2804, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 191, 'Bulu', 19517, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 192, 'Ayam Kemas', 2768, 4);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 193, 'Benang', 1902, 9);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 194, 'Kain', 11747, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 195, 'Pakaian', 2399, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 196, 'Petrol', 19621, 5);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 197, 'Pure Oil', 3632, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 203, 'Boombox', 2103, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 204, 'Jerigen', 1650, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 206, 'Pancingan', 18632, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 207, 'Umpan', 1603, 100);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 208, 'Penyu', 1609, 2);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 209, 'Nemo', 1599, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 211, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 224, 'Alprazolam', 1241, 7);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (1, 225, 'Batu Kotor', 3930, 5);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (1, 226, 'Batu Bersih', 2936, 5);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (30, 227, 'Backpack', 3026, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (31, 229, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (31, 230, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (31, 231, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (1, 232, 'Smartphone', 18870, 1);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: invoices
# ------------------------------------------------------------

INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (3, 7, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (3, 8, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (3, 9, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (2, 11, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (2, 12, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (4, 15, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (4, 16, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (4, 17, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (5, 20, 'Nasi Goreng', 2355, 12);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (5, 21, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (4, 23, 'Radio', 19942, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 26, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 27, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (7, 30, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (7, 31, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (7, 32, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 35, 'Earphone', 19424, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 37, 'Marijuana', 1575, 4);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (8, 39, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (8, 40, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (8, 41, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (10, 44, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (10, 45, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (10, 46, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (9, 47, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (9, 48, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (9, 49, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 53, 'Batu Kotor', 3930, 3);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 54, 'Material', 19843, 2);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (11, 55, 'Backpack', 3026, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (11, 56, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (11, 57, 'Radio', 19942, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (12, 60, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (12, 61, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (12, 62, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (12, 63, 'Rokok', 19896, 24);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (12, 64, 'Korek Api', 19998, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (13, 75, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (13, 76, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (13, 77, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (14, 79, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (14, 80, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (14, 81, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (15, 83, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (15, 84, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (15, 85, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (16, 89, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (16, 90, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (16, 91, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (17, 95, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (17, 96, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (17, 97, 'Jus Apel', 19564, 20);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (17, 98, 'Bakso', 19567, 20);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (18, 101, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (18, 102, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (18, 103, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (19, 105, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (19, 106, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (19, 107, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (20, 109, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (20, 110, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (20, 111, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (21, 113, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (21, 114, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (21, 115, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (22, 117, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (22, 118, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (22, 119, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 120, 'Backpack', 3026, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 121, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 122, 'Kebab A5', 2769, 20);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 123, 'Jus Apel', 19564, 19);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (5, 124, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (21, 126, 'Earphone', 19424, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (24, 127, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (24, 128, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (24, 129, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 131, 'Beras', 2060, 2);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 134, 'Nasi Goreng', 2355, 8);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 136, 'Sampah Makanan', 2840, 4);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (25, 137, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (25, 138, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (25, 139, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (24, 143, 'Nasi Pecel', 2355, 9);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (24, 144, 'Sampah Makanan', 2840, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 146, 'Ikan', 19630, 2);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 150, 'Kopi Kenangan', 19835, 9);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 151, 'Bakso', 19567, 9);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 158, 'Sampah Makanan', 2840, 2);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 159, 'Rokok', 19896, 20);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 160, 'Korek Api', 19998, 20);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 162, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (23, 163, 'Rokok', 19896, 5);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (6, 165, 'Petasan', 3790, 19);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (26, 166, 'Backpack', 3026, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (27, 167, 'Backpack', 3026, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (29, 173, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (29, 174, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (29, 175, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 177, 'Nasi Goreng', 2355, 8);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 178, 'Es Teh', 1546, 6);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 179, 'Batu Kotor', 3930, 2);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 180, 'Batu Bersih', 2936, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 181, 'Sampah Makanan', 2840, 6);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 182, 'Besi', 19809, 3);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 183, 'Tembaga', 11748, 3);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 184, 'Emas', 19941, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 187, 'Kayu Kemas', 2912, 4);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 189, 'Ayam Hidup', 16776, 2);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 190, 'Ayam Potong', 2804, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 191, 'Bulu', 19517, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 192, 'Ayam Kemas', 2768, 4);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 193, 'Benang', 1902, 9);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 194, 'Kain', 11747, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 195, 'Pakaian', 2399, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 196, 'Petrol', 19621, 5);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 197, 'Pure Oil', 3632, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 203, 'Boombox', 2103, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 204, 'Jerigen', 1650, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 206, 'Pancingan', 18632, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 207, 'Umpan', 1603, 100);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 208, 'Penyu', 1609, 2);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 209, 'Nemo', 1599, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 211, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (28, 224, 'Alprazolam', 1241, 7);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (1, 225, 'Batu Kotor', 3930, 5);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (1, 226, 'Batu Bersih', 2936, 5);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (30, 227, 'Backpack', 3026, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (31, 229, 'Smartphone', 18870, 1);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (31, 230, 'Nasi Goreng', 2355, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (31, 231, 'Es Teh', 1546, 10);
INSERT INTO
  `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`)
VALUES
  (1, 232, 'Smartphone', 18870, 1);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: invoices
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: label_fivem
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: label_fivem
# ------------------------------------------------------------

INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    0,
    '{FFFF00}Garasi Umum',
    2425.67,
    -1234.03,
    24.68,
    0,
    0,
    48.5541,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    1,
    '{FFFF00}Garasi Umum',
    1275.21,
    -2038.63,
    59.0401,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    2,
    '{FFFF00}Garasi Umum',
    2861.93,
    -1950.65,
    10.9376,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    3,
    '{FFFF00}Garasi Umum',
    128.333,
    -273.537,
    1.57812,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    4,
    '{FFFF00}Garasi Umum',
    1929,
    -1808.24,
    13.6052,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    5,
    '{FFFF00}Garasi Umum',
    2797.95,
    -2421.65,
    13.685,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    6,
    '{FFFF00}Garasi Umum',
    1508.49,
    -2350.49,
    13.5469,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    7,
    '{FFFF00}GUNAKAN /SV BERBISIK',
    1257.86,
    -1287.49,
    1061.15,
    0,
    0,
    2.25854,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    8,
    '{FFFF00}TONGKRONGAN ORANG SAMBAT',
    -2125.43,
    -411.173,
    35.3359,
    0,
    0,
    158.042,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    9,
    '{FFFF00}Garasi Umum',
    900.031,
    -1172.92,
    16.9766,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    11,
    '{FFFF00}Garasi Umum',
    -520.715,
    -68.8575,
    62.3895,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    12,
    '{FFFF00}Garasi Umum',
    -1722.3,
    79.9458,
    3.54956,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    13,
    '{FFFF00}Garasi Umum',
    638.43,
    890.145,
    -42.9534,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    14,
    '{FFFF00}Garasi Umum',
    3498,
    -2177.83,
    16.0308,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    15,
    '{FFFF00}Garasi Umum',
    1549.3,
    25.9362,
    24.1406,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    16,
    '{FFFF00}Garasi Umum',
    1912.22,
    175.89,
    37.2775,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    19,
    '{FFFF00}MAX PETROL 100',
    486.406,
    1300.94,
    10.0656,
    0,
    0,
    180.798,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    20,
    '{FFFF00}MAX PETROL 100',
    490.226,
    1294.84,
    10.0656,
    0,
    0,
    272.346,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    21,
    '{FFFF00}MAX GAS 100',
    281.762,
    1340.88,
    11.8371,
    0,
    0,
    94.7752,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    22,
    '{FFFF00}MAX PUREOIL 100',
    485.842,
    1534.14,
    1.86507,
    0,
    0,
    89.9134,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    23,
    '{FFFF00}Garasi Umum',
    1107.57,
    -1218.14,
    17.8047,
    0,
    0,
    87.4698,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    24,
    '{FFFF00}Garasi Umum',
    367.679,
    -2042.9,
    7.67188,
    0,
    0,
    92.4359,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    25,
    '{FFFF00}TEMPAT SANTAI',
    380.798,
    -2034.55,
    7.83594,
    0,
    0,
    180.071,
    0,
    0
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: ladang
# ------------------------------------------------------------

INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    0,
    '{FFFF00}Garasi Umum',
    2425.67,
    -1234.03,
    24.68,
    0,
    0,
    48.5541,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    1,
    '{FFFF00}Garasi Umum',
    1275.21,
    -2038.63,
    59.0401,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    2,
    '{FFFF00}Garasi Umum',
    2861.93,
    -1950.65,
    10.9376,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    3,
    '{FFFF00}Garasi Umum',
    128.333,
    -273.537,
    1.57812,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    4,
    '{FFFF00}Garasi Umum',
    1929,
    -1808.24,
    13.6052,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    5,
    '{FFFF00}Garasi Umum',
    2797.95,
    -2421.65,
    13.685,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    6,
    '{FFFF00}Garasi Umum',
    1508.49,
    -2350.49,
    13.5469,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    7,
    '{FFFF00}GUNAKAN /SV BERBISIK',
    1257.86,
    -1287.49,
    1061.15,
    0,
    0,
    2.25854,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    8,
    '{FFFF00}TONGKRONGAN ORANG SAMBAT',
    -2125.43,
    -411.173,
    35.3359,
    0,
    0,
    158.042,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    9,
    '{FFFF00}Garasi Umum',
    900.031,
    -1172.92,
    16.9766,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    11,
    '{FFFF00}Garasi Umum',
    -520.715,
    -68.8575,
    62.3895,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    12,
    '{FFFF00}Garasi Umum',
    -1722.3,
    79.9458,
    3.54956,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    13,
    '{FFFF00}Garasi Umum',
    638.43,
    890.145,
    -42.9534,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    14,
    '{FFFF00}Garasi Umum',
    3498,
    -2177.83,
    16.0308,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    15,
    '{FFFF00}Garasi Umum',
    1549.3,
    25.9362,
    24.1406,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    16,
    '{FFFF00}Garasi Umum',
    1912.22,
    175.89,
    37.2775,
    0,
    0,
    105.545,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    19,
    '{FFFF00}MAX PETROL 100',
    486.406,
    1300.94,
    10.0656,
    0,
    0,
    180.798,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    20,
    '{FFFF00}MAX PETROL 100',
    490.226,
    1294.84,
    10.0656,
    0,
    0,
    272.346,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    21,
    '{FFFF00}MAX GAS 100',
    281.762,
    1340.88,
    11.8371,
    0,
    0,
    94.7752,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    22,
    '{FFFF00}MAX PUREOIL 100',
    485.842,
    1534.14,
    1.86507,
    0,
    0,
    89.9134,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    23,
    '{FFFF00}Garasi Umum',
    1107.57,
    -1218.14,
    17.8047,
    0,
    0,
    87.4698,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    24,
    '{FFFF00}Garasi Umum',
    367.679,
    -2042.9,
    7.67188,
    0,
    0,
    92.4359,
    0,
    0
  );
INSERT INTO
  `label_fivem` (
    `LabelID`,
    `LabelText`,
    `LabelX`,
    `LabelY`,
    `LabelZ`,
    `LabelRX`,
    `LabelRY`,
    `LabelRZ`,
    `LabelInterior`,
    `LabelWorld`
  )
VALUES
  (
    25,
    '{FFFF00}TEMPAT SANTAI',
    380.798,
    -2034.55,
    7.83594,
    0,
    0,
    180.071,
    0,
    0
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: ladang
# ------------------------------------------------------------

INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (4, 2177.15, -575.052, 125.257, 0, 12.5, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (5, 2186.14, -578.861, 124.123, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (6, 2188.55, -571.977, 123.265, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (7, 2187.9, -565.598, 123.049, 0, 8.8, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (8, 2190.05, -556.467, 122.17, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (9, 2196.78, -545.446, 119.84, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (10, 2197.98, -531.778, 117.904, -11.4, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (11, 2216.78, -533.687, 118.443, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (12, 2221.82, -550.424, 120.969, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (13, 2230.31, -566.071, 123.974, 0, -4.9, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (14, 2234.64, -558.299, 123.719, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (15, 2237.45, -543.548, 122.263, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (3, 2180.11, -565.491, 124.283, 0, 10, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (2, 2168.37, -552.886, 125.484, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (1, 2174.11, -561.063, 124.954, 0.199999, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (0, 2178.1, -547.519, 123.421, 0, 5.1, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (16, 2249.5, -540.455, 123.507, 0, -6.4, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (17, 2248.7, -549.716, 124.42, 0, -8.6, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (18, 2246.42, -560.242, 125.38, -6.7, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (19, 2244.11, -575.324, 126.578, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (20, 2251.25, -569.557, 127.073, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (21, 2174.58, -571.205, 125.177, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (22, 2165.18, -561.674, 126.443, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (23, 2184.72, -562.376, 123.157, 0, 0, 0, 0, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: loglogin
# ------------------------------------------------------------

INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (4, 2177.15, -575.052, 125.257, 0, 12.5, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (5, 2186.14, -578.861, 124.123, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (6, 2188.55, -571.977, 123.265, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (7, 2187.9, -565.598, 123.049, 0, 8.8, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (8, 2190.05, -556.467, 122.17, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (9, 2196.78, -545.446, 119.84, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (10, 2197.98, -531.778, 117.904, -11.4, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (11, 2216.78, -533.687, 118.443, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (12, 2221.82, -550.424, 120.969, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (13, 2230.31, -566.071, 123.974, 0, -4.9, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (14, 2234.64, -558.299, 123.719, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (15, 2237.45, -543.548, 122.263, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (3, 2180.11, -565.491, 124.283, 0, 10, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (2, 2168.37, -552.886, 125.484, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (1, 2174.11, -561.063, 124.954, 0.199999, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (0, 2178.1, -547.519, 123.421, 0, 5.1, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (16, 2249.5, -540.455, 123.507, 0, -6.4, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (17, 2248.7, -549.716, 124.42, 0, -8.6, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (18, 2246.42, -560.242, 125.38, -6.7, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (19, 2244.11, -575.324, 126.578, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (20, 2251.25, -569.557, 127.073, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (21, 2174.58, -571.205, 125.177, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (22, 2165.18, -561.674, 126.443, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `ladang` (
    `id`,
    `kanabisX`,
    `kanabisY`,
    `kanabisZ`,
    `kanabisRX`,
    `kanabisRY`,
    `kanabisRZ`,
    `interior`,
    `world`,
    `kanabisTimer`
  )
VALUES
  (23, 2184.72, -562.376, 123.157, 0, 0, 0, 0, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: loglogin
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: logpay
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: logpay
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: lumbung
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: lumbung
# ------------------------------------------------------------

INSERT INTO
  `lumbung` (`id`, `stock`)
VALUES
  (0, 1046);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: objects
# ------------------------------------------------------------

INSERT INTO
  `lumbung` (`id`, `stock`)
VALUES
  (0, 1046);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: objects
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: objecttext
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: objecttext
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: pasar
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: pasar
# ------------------------------------------------------------

INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (0, 848.266, -1210.29, 16.9935, 7, 0, 0);
INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (1, 829.055, -1211.28, 16.9935, 5, 0, 0);
INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (2, 830.418, -1196.48, 16.9935, 2, 0, 0);
INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (3, 834.492, -1187.64, 16.9935, 4, 0, 0);
INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (4, 850.796, -1187.64, 16.9935, 1, 0, 0);
INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (5, 863.186, -1209.67, 16.9935, 3, 0, 0);
INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (6, 1929.94, -1776.33, 13.5469, 8, 0, 0);
INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (7, 850.889, -1200.91, 16.9935, 9, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: pemerintah_brankas
# ------------------------------------------------------------

INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (0, 848.266, -1210.29, 16.9935, 7, 0, 0);
INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (1, 829.055, -1211.28, 16.9935, 5, 0, 0);
INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (2, 830.418, -1196.48, 16.9935, 2, 0, 0);
INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (3, 834.492, -1187.64, 16.9935, 4, 0, 0);
INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (4, 850.796, -1187.64, 16.9935, 1, 0, 0);
INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (5, 863.186, -1209.67, 16.9935, 3, 0, 0);
INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (6, 1929.94, -1776.33, 13.5469, 8, 0, 0);
INSERT INTO
  `pasar` (
    `id`,
    `posx`,
    `posy`,
    `posz`,
    `type`,
    `interior`,
    `world`
  )
VALUES
  (7, 850.889, -1200.91, 16.9935, 9, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: pemerintah_brankas
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: player_bans
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: player_bans
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: player_characters
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: player_characters
# ------------------------------------------------------------

INSERT INTO
  `player_characters` (
    `pID`,
    `Char_RegisterDate`,
    `Char_LastLogin`,
    `Char_Name`,
    `Char_AdminName`,
    `Char_AdminRankName`,
    `Char_AdminPoint`,
    `Char_IP`,
    `Char_OnlineTimer`,
    `Char_TheStars`,
    `Char_TheStarsTime`,
    `Char_Admin`,
    `Char_AdminToggle`,
    `Char_Spy`,
    `Char_Level`,
    `Char_LevelUp`,
    `Char_Vip`,
    `Char_VipTime`,
    `Char_VipName`,
    `Char_ClaimSP`,
    `Char_Money`,
    `Char_RedMoney`,
    `Char_BankMoney`,
    `Char_Gopay`,
    `Char_BankRek`,
    `Char_BankPin`,
    `Char_PhoneNum`,
    `Char_PhoneOff`,
    `Char_PhoneBattery`,
    `Char_Hours`,
    `Char_Minutes`,
    `Char_Seconds`,
    `Char_Payday`,
    `Char_Skin`,
    `Char_Gender`,
    `Char_Age`,
    `Char_Origin`,
    `Char_BodyHeight`,
    `Char_BodyWeight`,
    `Char_InDoor`,
    `Char_InHouse`,
    `Char_InRusun`,
    `Char_InBiz`,
    `Char_InFamily`,
    `Char_PosX`,
    `Char_PosY`,
    `Char_PosZ`,
    `Char_PosA`,
    `Char_IntID`,
    `Char_WID`,
    `Char_Health`,
    `Char_Armour`,
    `Char_Hunger`,
    `Char_Thirst`,
    `Char_Stress`,
    `Char_KnockDown`,
    `Char_KnockTime`,
    `Char_Faction`,
    `Char_FactionRank`,
    `Char_Family`,
    `Char_FamilyRank`,
    `Char_Jail`,
    `Char_JailTime`,
    `Char_JailReason`,
    `Char_JailBy`,
    `Char_Arrest`,
    `Char_ArrestTime`,
    `Char_Uniform`,
    `Char_UsingUniform`,
    `Char_AskTime`,
    `Char_Warn`,
    `Char_Job`,
    `Char_JobExitTime`,
    `Char_MowerTime`,
    `Char_Helmet`,
    `Char_TogPM`,
    `Char_TogGlobal`,
    `Char_Render`,
    `Char_RenderValue`,
    `Char_XmasGift`,
    `Char_SKWB`,
    `Char_SKWBTime`,
    `Char_CallRingtone`,
    `Char_NotifStyle`,
    `Char_AirplaneMode`,
    `Char_HUDMode`,
    `Char_HudColor`,
    `Char_UrineTime`,
    `Char_Online`,
    `Char_VotePilkada`,
    `Char_Boombox`,
    `Char_Streamer`,
    `Gun1`,
    `Gun2`,
    `Gun3`,
    `Gun4`,
    `Gun5`,
    `Gun6`,
    `Gun7`,
    `Gun8`,
    `Gun9`,
    `Gun10`,
    `Gun11`,
    `Gun12`,
    `Gun13`,
    `Ammo1`,
    `Ammo2`,
    `Ammo3`,
    `Ammo4`,
    `Ammo5`,
    `Ammo6`,
    `Ammo7`,
    `Ammo8`,
    `Ammo9`,
    `Ammo10`,
    `Ammo11`,
    `Ammo12`,
    `Ammo13`,
    `Char_Head`,
    `Char_Stomach`,
    `Char_LeftArm`,
    `Char_RightArm`,
    `Char_LeftFoot`,
    `Char_RightFoot`,
    `Char_DCTime`,
    `Char_BackpackWeight`,
    `Char_HasGudangID`,
    `Char_HasRusunID`,
    `Char_GudangRentTime`,
    `Char_MaskID`,
    `Char_OnDuty`,
    `Char_DutyPD`,
    `Char_DutyPemerintah`,
    `Char_DutyEms`,
    `Char_DutyTrans`,
    `Char_DutyPedagang`,
    `Char_DutyBengkel`,
    `Char_SimA`,
    `Char_SimATime`,
    `Char_SimB`,
    `Char_SimBTime`,
    `Char_SimC`,
    `Char_SimCTime`,
    `Char_WeaponLic`,
    `Char_WeaponLicTime`,
    `Char_HuntingLic`,
    `Char_HuntingLicTime`,
    `Char_Earphone`,
    `Char_Radio`,
    `Char_Ktp`,
    `Char_KtpTime`,
    `Char_DownloadWhatsapp`,
    `Char_DownloadGojek`,
    `Char_DownloadSpotify`,
    `Char_DownloadTwitter`,
    `Char_Kompensasi`,
    `Char_AdminHide`,
    `Char_RusunStorage`,
    `Char_GudangStorage`,
    `Char_OwnedHouse`,
    `Char_FriendHouse`,
    `Char_TogAutoEngine`,
    `Char_SKS`,
    `Char_SKSTime`,
    `Char_SKSNameDoc`,
    `Char_SKSRankDoc`,
    `Char_SKSReason`,
    `Char_SKCK`,
    `Char_SKCKTime`,
    `Char_SKCKNamePol`,
    `Char_SKCKRankPol`,
    `Char_SKCKReason`,
    `Char_BPJS`,
    `Char_BPJSTime`,
    `Char_BPJSLevel`,
    `Char_Twitter`,
    `Char_TwitterName`,
    `Char_TwitterPassword`,
    `Char_DelayTrashmaster`,
    `Char_SweeperDelay`,
    `Char_DeliveryDelay`,
    `Char_ForkliftDelay`,
    `Char_BusDelay`,
    `Char_UCP`
  )
VALUES
  (
    1,
    '2025-01-31 00:04:27',
    '2026-05-15 18:19:39',
    'Ryuxa_Korpse',
    'Ryuxa',
    'NULL',
    5,
    '255.255.255.255',
    23207,
    0,
    0,
    7,
    1,
    0,
    8,
    4045,
    3,
    0,
    '',
    0,
    97041,
    0,
    1018249,
    0,
    350444,
    0,
    '082146860872',
    1,
    100,
    0,
    0,
    0,
    0,
    25,
    1,
    '02/11/2001',
    'Indonesia',
    174,
    45,
    -1,
    -1,
    -1,
    -1,
    -1,
    1243.63,
    -758.562,
    93.5006,
    355.603,
    0,
    0,
    58,
    0,
    80,
    79,
    0,
    0,
    0,
    1,
    14,
    0,
    6,
    0,
    0,
    '',
    '',
    0,
    0,
    274,
    1,
    1776699576,
    0,
    2,
    0,
    0,
    0,
    0,
    0,
    2,
    1000,
    0,
    0,
    0,
    'http://g.top4top.io/m_3314e3ggd0.mp3',
    1,
    0,
    2,
    -92245249,
    0,
    0,
    0,
    0,
    NULL,
    0,
    0,
    24,
    0,
    0,
    30,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    346,
    0,
    0,
    380,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    100,
    100,
    100,
    100,
    100,
    100,
    1738864639,
    12.393,
    -1,
    -1,
    0,
    64884,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    -1,
    0,
    0,
    0,
    'N/A',
    'N/A',
    'N/A',
    0,
    0,
    'N/A',
    'N/A',
    '',
    0,
    0,
    'N/A',
    1,
    '2feb',
    '2feb',
    0,
    0,
    0,
    0,
    0,
    '2feb'
  );
INSERT INTO
  `player_characters` (
    `pID`,
    `Char_RegisterDate`,
    `Char_LastLogin`,
    `Char_Name`,
    `Char_AdminName`,
    `Char_AdminRankName`,
    `Char_AdminPoint`,
    `Char_IP`,
    `Char_OnlineTimer`,
    `Char_TheStars`,
    `Char_TheStarsTime`,
    `Char_Admin`,
    `Char_AdminToggle`,
    `Char_Spy`,
    `Char_Level`,
    `Char_LevelUp`,
    `Char_Vip`,
    `Char_VipTime`,
    `Char_VipName`,
    `Char_ClaimSP`,
    `Char_Money`,
    `Char_RedMoney`,
    `Char_BankMoney`,
    `Char_Gopay`,
    `Char_BankRek`,
    `Char_BankPin`,
    `Char_PhoneNum`,
    `Char_PhoneOff`,
    `Char_PhoneBattery`,
    `Char_Hours`,
    `Char_Minutes`,
    `Char_Seconds`,
    `Char_Payday`,
    `Char_Skin`,
    `Char_Gender`,
    `Char_Age`,
    `Char_Origin`,
    `Char_BodyHeight`,
    `Char_BodyWeight`,
    `Char_InDoor`,
    `Char_InHouse`,
    `Char_InRusun`,
    `Char_InBiz`,
    `Char_InFamily`,
    `Char_PosX`,
    `Char_PosY`,
    `Char_PosZ`,
    `Char_PosA`,
    `Char_IntID`,
    `Char_WID`,
    `Char_Health`,
    `Char_Armour`,
    `Char_Hunger`,
    `Char_Thirst`,
    `Char_Stress`,
    `Char_KnockDown`,
    `Char_KnockTime`,
    `Char_Faction`,
    `Char_FactionRank`,
    `Char_Family`,
    `Char_FamilyRank`,
    `Char_Jail`,
    `Char_JailTime`,
    `Char_JailReason`,
    `Char_JailBy`,
    `Char_Arrest`,
    `Char_ArrestTime`,
    `Char_Uniform`,
    `Char_UsingUniform`,
    `Char_AskTime`,
    `Char_Warn`,
    `Char_Job`,
    `Char_JobExitTime`,
    `Char_MowerTime`,
    `Char_Helmet`,
    `Char_TogPM`,
    `Char_TogGlobal`,
    `Char_Render`,
    `Char_RenderValue`,
    `Char_XmasGift`,
    `Char_SKWB`,
    `Char_SKWBTime`,
    `Char_CallRingtone`,
    `Char_NotifStyle`,
    `Char_AirplaneMode`,
    `Char_HUDMode`,
    `Char_HudColor`,
    `Char_UrineTime`,
    `Char_Online`,
    `Char_VotePilkada`,
    `Char_Boombox`,
    `Char_Streamer`,
    `Gun1`,
    `Gun2`,
    `Gun3`,
    `Gun4`,
    `Gun5`,
    `Gun6`,
    `Gun7`,
    `Gun8`,
    `Gun9`,
    `Gun10`,
    `Gun11`,
    `Gun12`,
    `Gun13`,
    `Ammo1`,
    `Ammo2`,
    `Ammo3`,
    `Ammo4`,
    `Ammo5`,
    `Ammo6`,
    `Ammo7`,
    `Ammo8`,
    `Ammo9`,
    `Ammo10`,
    `Ammo11`,
    `Ammo12`,
    `Ammo13`,
    `Char_Head`,
    `Char_Stomach`,
    `Char_LeftArm`,
    `Char_RightArm`,
    `Char_LeftFoot`,
    `Char_RightFoot`,
    `Char_DCTime`,
    `Char_BackpackWeight`,
    `Char_HasGudangID`,
    `Char_HasRusunID`,
    `Char_GudangRentTime`,
    `Char_MaskID`,
    `Char_OnDuty`,
    `Char_DutyPD`,
    `Char_DutyPemerintah`,
    `Char_DutyEms`,
    `Char_DutyTrans`,
    `Char_DutyPedagang`,
    `Char_DutyBengkel`,
    `Char_SimA`,
    `Char_SimATime`,
    `Char_SimB`,
    `Char_SimBTime`,
    `Char_SimC`,
    `Char_SimCTime`,
    `Char_WeaponLic`,
    `Char_WeaponLicTime`,
    `Char_HuntingLic`,
    `Char_HuntingLicTime`,
    `Char_Earphone`,
    `Char_Radio`,
    `Char_Ktp`,
    `Char_KtpTime`,
    `Char_DownloadWhatsapp`,
    `Char_DownloadGojek`,
    `Char_DownloadSpotify`,
    `Char_DownloadTwitter`,
    `Char_Kompensasi`,
    `Char_AdminHide`,
    `Char_RusunStorage`,
    `Char_GudangStorage`,
    `Char_OwnedHouse`,
    `Char_FriendHouse`,
    `Char_TogAutoEngine`,
    `Char_SKS`,
    `Char_SKSTime`,
    `Char_SKSNameDoc`,
    `Char_SKSRankDoc`,
    `Char_SKSReason`,
    `Char_SKCK`,
    `Char_SKCKTime`,
    `Char_SKCKNamePol`,
    `Char_SKCKRankPol`,
    `Char_SKCKReason`,
    `Char_BPJS`,
    `Char_BPJSTime`,
    `Char_BPJSLevel`,
    `Char_Twitter`,
    `Char_TwitterName`,
    `Char_TwitterPassword`,
    `Char_DelayTrashmaster`,
    `Char_SweeperDelay`,
    `Char_DeliveryDelay`,
    `Char_ForkliftDelay`,
    `Char_BusDelay`,
    `Char_UCP`
  )
VALUES
  (
    1,
    '2025-01-31 00:04:27',
    '2026-05-15 18:19:39',
    'Ryuxa_Korpse',
    'Ryuxa',
    'NULL',
    5,
    '255.255.255.255',
    23207,
    0,
    0,
    7,
    1,
    0,
    8,
    4045,
    3,
    0,
    '',
    0,
    97041,
    0,
    1018249,
    0,
    350444,
    0,
    '082146860872',
    1,
    100,
    0,
    0,
    0,
    0,
    25,
    1,
    '02/11/2001',
    'Indonesia',
    174,
    45,
    -1,
    -1,
    -1,
    -1,
    -1,
    1243.63,
    -758.562,
    93.5006,
    355.603,
    0,
    0,
    58,
    0,
    80,
    79,
    0,
    0,
    0,
    1,
    14,
    0,
    6,
    0,
    0,
    '',
    '',
    0,
    0,
    274,
    1,
    1776699576,
    0,
    2,
    0,
    0,
    0,
    0,
    0,
    2,
    1000,
    0,
    0,
    0,
    'http://g.top4top.io/m_3314e3ggd0.mp3',
    1,
    0,
    2,
    -92245249,
    0,
    0,
    0,
    0,
    NULL,
    0,
    0,
    24,
    0,
    0,
    30,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    346,
    0,
    0,
    380,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    100,
    100,
    100,
    100,
    100,
    100,
    1738864639,
    12.393,
    -1,
    -1,
    0,
    64884,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    -1,
    0,
    0,
    0,
    'N/A',
    'N/A',
    'N/A',
    0,
    0,
    'N/A',
    'N/A',
    '',
    0,
    0,
    'N/A',
    1,
    '2feb',
    '2feb',
    0,
    0,
    0,
    0,
    0,
    '2feb'
  );
INSERT INTO
  `player_characters` (
    `pID`,
    `Char_RegisterDate`,
    `Char_LastLogin`,
    `Char_Name`,
    `Char_AdminName`,
    `Char_AdminRankName`,
    `Char_AdminPoint`,
    `Char_IP`,
    `Char_OnlineTimer`,
    `Char_TheStars`,
    `Char_TheStarsTime`,
    `Char_Admin`,
    `Char_AdminToggle`,
    `Char_Spy`,
    `Char_Level`,
    `Char_LevelUp`,
    `Char_Vip`,
    `Char_VipTime`,
    `Char_VipName`,
    `Char_ClaimSP`,
    `Char_Money`,
    `Char_RedMoney`,
    `Char_BankMoney`,
    `Char_Gopay`,
    `Char_BankRek`,
    `Char_BankPin`,
    `Char_PhoneNum`,
    `Char_PhoneOff`,
    `Char_PhoneBattery`,
    `Char_Hours`,
    `Char_Minutes`,
    `Char_Seconds`,
    `Char_Payday`,
    `Char_Skin`,
    `Char_Gender`,
    `Char_Age`,
    `Char_Origin`,
    `Char_BodyHeight`,
    `Char_BodyWeight`,
    `Char_InDoor`,
    `Char_InHouse`,
    `Char_InRusun`,
    `Char_InBiz`,
    `Char_InFamily`,
    `Char_PosX`,
    `Char_PosY`,
    `Char_PosZ`,
    `Char_PosA`,
    `Char_IntID`,
    `Char_WID`,
    `Char_Health`,
    `Char_Armour`,
    `Char_Hunger`,
    `Char_Thirst`,
    `Char_Stress`,
    `Char_KnockDown`,
    `Char_KnockTime`,
    `Char_Faction`,
    `Char_FactionRank`,
    `Char_Family`,
    `Char_FamilyRank`,
    `Char_Jail`,
    `Char_JailTime`,
    `Char_JailReason`,
    `Char_JailBy`,
    `Char_Arrest`,
    `Char_ArrestTime`,
    `Char_Uniform`,
    `Char_UsingUniform`,
    `Char_AskTime`,
    `Char_Warn`,
    `Char_Job`,
    `Char_JobExitTime`,
    `Char_MowerTime`,
    `Char_Helmet`,
    `Char_TogPM`,
    `Char_TogGlobal`,
    `Char_Render`,
    `Char_RenderValue`,
    `Char_XmasGift`,
    `Char_SKWB`,
    `Char_SKWBTime`,
    `Char_CallRingtone`,
    `Char_NotifStyle`,
    `Char_AirplaneMode`,
    `Char_HUDMode`,
    `Char_HudColor`,
    `Char_UrineTime`,
    `Char_Online`,
    `Char_VotePilkada`,
    `Char_Boombox`,
    `Char_Streamer`,
    `Gun1`,
    `Gun2`,
    `Gun3`,
    `Gun4`,
    `Gun5`,
    `Gun6`,
    `Gun7`,
    `Gun8`,
    `Gun9`,
    `Gun10`,
    `Gun11`,
    `Gun12`,
    `Gun13`,
    `Ammo1`,
    `Ammo2`,
    `Ammo3`,
    `Ammo4`,
    `Ammo5`,
    `Ammo6`,
    `Ammo7`,
    `Ammo8`,
    `Ammo9`,
    `Ammo10`,
    `Ammo11`,
    `Ammo12`,
    `Ammo13`,
    `Char_Head`,
    `Char_Stomach`,
    `Char_LeftArm`,
    `Char_RightArm`,
    `Char_LeftFoot`,
    `Char_RightFoot`,
    `Char_DCTime`,
    `Char_BackpackWeight`,
    `Char_HasGudangID`,
    `Char_HasRusunID`,
    `Char_GudangRentTime`,
    `Char_MaskID`,
    `Char_OnDuty`,
    `Char_DutyPD`,
    `Char_DutyPemerintah`,
    `Char_DutyEms`,
    `Char_DutyTrans`,
    `Char_DutyPedagang`,
    `Char_DutyBengkel`,
    `Char_SimA`,
    `Char_SimATime`,
    `Char_SimB`,
    `Char_SimBTime`,
    `Char_SimC`,
    `Char_SimCTime`,
    `Char_WeaponLic`,
    `Char_WeaponLicTime`,
    `Char_HuntingLic`,
    `Char_HuntingLicTime`,
    `Char_Earphone`,
    `Char_Radio`,
    `Char_Ktp`,
    `Char_KtpTime`,
    `Char_DownloadWhatsapp`,
    `Char_DownloadGojek`,
    `Char_DownloadSpotify`,
    `Char_DownloadTwitter`,
    `Char_Kompensasi`,
    `Char_AdminHide`,
    `Char_RusunStorage`,
    `Char_GudangStorage`,
    `Char_OwnedHouse`,
    `Char_FriendHouse`,
    `Char_TogAutoEngine`,
    `Char_SKS`,
    `Char_SKSTime`,
    `Char_SKSNameDoc`,
    `Char_SKSRankDoc`,
    `Char_SKSReason`,
    `Char_SKCK`,
    `Char_SKCKTime`,
    `Char_SKCKNamePol`,
    `Char_SKCKRankPol`,
    `Char_SKCKReason`,
    `Char_BPJS`,
    `Char_BPJSTime`,
    `Char_BPJSLevel`,
    `Char_Twitter`,
    `Char_TwitterName`,
    `Char_TwitterPassword`,
    `Char_DelayTrashmaster`,
    `Char_SweeperDelay`,
    `Char_DeliveryDelay`,
    `Char_ForkliftDelay`,
    `Char_BusDelay`,
    `Char_UCP`
  )
VALUES
  (
    28,
    '2026-05-06 17:39:58',
    '2026-05-14 18:33:00',
    'Jing_Kontol',
    'RIKI',
    'NULL',
    0,
    '182.3.6.40',
    9462,
    0,
    0,
    6,
    1,
    0,
    1,
    162,
    3,
    1864432423,
    '',
    0,
    864,
    0,
    182950,
    0,
    155226,
    0,
    '081219943644',
    1,
    100,
    0,
    0,
    0,
    0,
    7,
    1,
    '21/05/2004',
    'Korea Utara',
    199,
    75,
    -1,
    -1,
    -1,
    -1,
    -1,
    675.461,
    -1867.44,
    9.51239,
    92.4971,
    0,
    0,
    100,
    0,
    100,
    100,
    25,
    0,
    0,
    0,
    0,
    -1,
    0,
    0,
    0,
    '',
    '',
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    0,
    1,
    1,
    2,
    1000,
    0,
    0,
    0,
    '',
    1,
    0,
    1,
    -92245249,
    0,
    0,
    0,
    0,
    NULL,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    100,
    98,
    100,
    100,
    94,
    100,
    0,
    4.438,
    -1,
    -1,
    0,
    22625,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    -1,
    -1,
    1,
    0,
    0,
    'N/A',
    'N/A',
    'N/A',
    0,
    0,
    'N/A',
    'N/A',
    '',
    0,
    0,
    'N/A',
    1,
    '',
    '',
    0,
    0,
    0,
    0,
    0,
    'RIKI'
  );
INSERT INTO
  `player_characters` (
    `pID`,
    `Char_RegisterDate`,
    `Char_LastLogin`,
    `Char_Name`,
    `Char_AdminName`,
    `Char_AdminRankName`,
    `Char_AdminPoint`,
    `Char_IP`,
    `Char_OnlineTimer`,
    `Char_TheStars`,
    `Char_TheStarsTime`,
    `Char_Admin`,
    `Char_AdminToggle`,
    `Char_Spy`,
    `Char_Level`,
    `Char_LevelUp`,
    `Char_Vip`,
    `Char_VipTime`,
    `Char_VipName`,
    `Char_ClaimSP`,
    `Char_Money`,
    `Char_RedMoney`,
    `Char_BankMoney`,
    `Char_Gopay`,
    `Char_BankRek`,
    `Char_BankPin`,
    `Char_PhoneNum`,
    `Char_PhoneOff`,
    `Char_PhoneBattery`,
    `Char_Hours`,
    `Char_Minutes`,
    `Char_Seconds`,
    `Char_Payday`,
    `Char_Skin`,
    `Char_Gender`,
    `Char_Age`,
    `Char_Origin`,
    `Char_BodyHeight`,
    `Char_BodyWeight`,
    `Char_InDoor`,
    `Char_InHouse`,
    `Char_InRusun`,
    `Char_InBiz`,
    `Char_InFamily`,
    `Char_PosX`,
    `Char_PosY`,
    `Char_PosZ`,
    `Char_PosA`,
    `Char_IntID`,
    `Char_WID`,
    `Char_Health`,
    `Char_Armour`,
    `Char_Hunger`,
    `Char_Thirst`,
    `Char_Stress`,
    `Char_KnockDown`,
    `Char_KnockTime`,
    `Char_Faction`,
    `Char_FactionRank`,
    `Char_Family`,
    `Char_FamilyRank`,
    `Char_Jail`,
    `Char_JailTime`,
    `Char_JailReason`,
    `Char_JailBy`,
    `Char_Arrest`,
    `Char_ArrestTime`,
    `Char_Uniform`,
    `Char_UsingUniform`,
    `Char_AskTime`,
    `Char_Warn`,
    `Char_Job`,
    `Char_JobExitTime`,
    `Char_MowerTime`,
    `Char_Helmet`,
    `Char_TogPM`,
    `Char_TogGlobal`,
    `Char_Render`,
    `Char_RenderValue`,
    `Char_XmasGift`,
    `Char_SKWB`,
    `Char_SKWBTime`,
    `Char_CallRingtone`,
    `Char_NotifStyle`,
    `Char_AirplaneMode`,
    `Char_HUDMode`,
    `Char_HudColor`,
    `Char_UrineTime`,
    `Char_Online`,
    `Char_VotePilkada`,
    `Char_Boombox`,
    `Char_Streamer`,
    `Gun1`,
    `Gun2`,
    `Gun3`,
    `Gun4`,
    `Gun5`,
    `Gun6`,
    `Gun7`,
    `Gun8`,
    `Gun9`,
    `Gun10`,
    `Gun11`,
    `Gun12`,
    `Gun13`,
    `Ammo1`,
    `Ammo2`,
    `Ammo3`,
    `Ammo4`,
    `Ammo5`,
    `Ammo6`,
    `Ammo7`,
    `Ammo8`,
    `Ammo9`,
    `Ammo10`,
    `Ammo11`,
    `Ammo12`,
    `Ammo13`,
    `Char_Head`,
    `Char_Stomach`,
    `Char_LeftArm`,
    `Char_RightArm`,
    `Char_LeftFoot`,
    `Char_RightFoot`,
    `Char_DCTime`,
    `Char_BackpackWeight`,
    `Char_HasGudangID`,
    `Char_HasRusunID`,
    `Char_GudangRentTime`,
    `Char_MaskID`,
    `Char_OnDuty`,
    `Char_DutyPD`,
    `Char_DutyPemerintah`,
    `Char_DutyEms`,
    `Char_DutyTrans`,
    `Char_DutyPedagang`,
    `Char_DutyBengkel`,
    `Char_SimA`,
    `Char_SimATime`,
    `Char_SimB`,
    `Char_SimBTime`,
    `Char_SimC`,
    `Char_SimCTime`,
    `Char_WeaponLic`,
    `Char_WeaponLicTime`,
    `Char_HuntingLic`,
    `Char_HuntingLicTime`,
    `Char_Earphone`,
    `Char_Radio`,
    `Char_Ktp`,
    `Char_KtpTime`,
    `Char_DownloadWhatsapp`,
    `Char_DownloadGojek`,
    `Char_DownloadSpotify`,
    `Char_DownloadTwitter`,
    `Char_Kompensasi`,
    `Char_AdminHide`,
    `Char_RusunStorage`,
    `Char_GudangStorage`,
    `Char_OwnedHouse`,
    `Char_FriendHouse`,
    `Char_TogAutoEngine`,
    `Char_SKS`,
    `Char_SKSTime`,
    `Char_SKSNameDoc`,
    `Char_SKSRankDoc`,
    `Char_SKSReason`,
    `Char_SKCK`,
    `Char_SKCKTime`,
    `Char_SKCKNamePol`,
    `Char_SKCKRankPol`,
    `Char_SKCKReason`,
    `Char_BPJS`,
    `Char_BPJSTime`,
    `Char_BPJSLevel`,
    `Char_Twitter`,
    `Char_TwitterName`,
    `Char_TwitterPassword`,
    `Char_DelayTrashmaster`,
    `Char_SweeperDelay`,
    `Char_DeliveryDelay`,
    `Char_ForkliftDelay`,
    `Char_BusDelay`,
    `Char_UCP`
  )
VALUES
  (
    28,
    '2026-05-06 17:39:58',
    '2026-05-14 18:33:00',
    'Jing_Kontol',
    'RIKI',
    'NULL',
    0,
    '182.3.6.40',
    9462,
    0,
    0,
    6,
    1,
    0,
    1,
    162,
    3,
    1864432423,
    '',
    0,
    864,
    0,
    182950,
    0,
    155226,
    0,
    '081219943644',
    1,
    100,
    0,
    0,
    0,
    0,
    7,
    1,
    '21/05/2004',
    'Korea Utara',
    199,
    75,
    -1,
    -1,
    -1,
    -1,
    -1,
    675.461,
    -1867.44,
    9.51239,
    92.4971,
    0,
    0,
    100,
    0,
    100,
    100,
    25,
    0,
    0,
    0,
    0,
    -1,
    0,
    0,
    0,
    '',
    '',
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    0,
    1,
    1,
    2,
    1000,
    0,
    0,
    0,
    '',
    1,
    0,
    1,
    -92245249,
    0,
    0,
    0,
    0,
    NULL,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    100,
    98,
    100,
    100,
    94,
    100,
    0,
    4.438,
    -1,
    -1,
    0,
    22625,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    -1,
    -1,
    1,
    0,
    0,
    'N/A',
    'N/A',
    'N/A',
    0,
    0,
    'N/A',
    'N/A',
    '',
    0,
    0,
    'N/A',
    1,
    '',
    '',
    0,
    0,
    0,
    0,
    0,
    'RIKI'
  );
INSERT INTO
  `player_characters` (
    `pID`,
    `Char_RegisterDate`,
    `Char_LastLogin`,
    `Char_Name`,
    `Char_AdminName`,
    `Char_AdminRankName`,
    `Char_AdminPoint`,
    `Char_IP`,
    `Char_OnlineTimer`,
    `Char_TheStars`,
    `Char_TheStarsTime`,
    `Char_Admin`,
    `Char_AdminToggle`,
    `Char_Spy`,
    `Char_Level`,
    `Char_LevelUp`,
    `Char_Vip`,
    `Char_VipTime`,
    `Char_VipName`,
    `Char_ClaimSP`,
    `Char_Money`,
    `Char_RedMoney`,
    `Char_BankMoney`,
    `Char_Gopay`,
    `Char_BankRek`,
    `Char_BankPin`,
    `Char_PhoneNum`,
    `Char_PhoneOff`,
    `Char_PhoneBattery`,
    `Char_Hours`,
    `Char_Minutes`,
    `Char_Seconds`,
    `Char_Payday`,
    `Char_Skin`,
    `Char_Gender`,
    `Char_Age`,
    `Char_Origin`,
    `Char_BodyHeight`,
    `Char_BodyWeight`,
    `Char_InDoor`,
    `Char_InHouse`,
    `Char_InRusun`,
    `Char_InBiz`,
    `Char_InFamily`,
    `Char_PosX`,
    `Char_PosY`,
    `Char_PosZ`,
    `Char_PosA`,
    `Char_IntID`,
    `Char_WID`,
    `Char_Health`,
    `Char_Armour`,
    `Char_Hunger`,
    `Char_Thirst`,
    `Char_Stress`,
    `Char_KnockDown`,
    `Char_KnockTime`,
    `Char_Faction`,
    `Char_FactionRank`,
    `Char_Family`,
    `Char_FamilyRank`,
    `Char_Jail`,
    `Char_JailTime`,
    `Char_JailReason`,
    `Char_JailBy`,
    `Char_Arrest`,
    `Char_ArrestTime`,
    `Char_Uniform`,
    `Char_UsingUniform`,
    `Char_AskTime`,
    `Char_Warn`,
    `Char_Job`,
    `Char_JobExitTime`,
    `Char_MowerTime`,
    `Char_Helmet`,
    `Char_TogPM`,
    `Char_TogGlobal`,
    `Char_Render`,
    `Char_RenderValue`,
    `Char_XmasGift`,
    `Char_SKWB`,
    `Char_SKWBTime`,
    `Char_CallRingtone`,
    `Char_NotifStyle`,
    `Char_AirplaneMode`,
    `Char_HUDMode`,
    `Char_HudColor`,
    `Char_UrineTime`,
    `Char_Online`,
    `Char_VotePilkada`,
    `Char_Boombox`,
    `Char_Streamer`,
    `Gun1`,
    `Gun2`,
    `Gun3`,
    `Gun4`,
    `Gun5`,
    `Gun6`,
    `Gun7`,
    `Gun8`,
    `Gun9`,
    `Gun10`,
    `Gun11`,
    `Gun12`,
    `Gun13`,
    `Ammo1`,
    `Ammo2`,
    `Ammo3`,
    `Ammo4`,
    `Ammo5`,
    `Ammo6`,
    `Ammo7`,
    `Ammo8`,
    `Ammo9`,
    `Ammo10`,
    `Ammo11`,
    `Ammo12`,
    `Ammo13`,
    `Char_Head`,
    `Char_Stomach`,
    `Char_LeftArm`,
    `Char_RightArm`,
    `Char_LeftFoot`,
    `Char_RightFoot`,
    `Char_DCTime`,
    `Char_BackpackWeight`,
    `Char_HasGudangID`,
    `Char_HasRusunID`,
    `Char_GudangRentTime`,
    `Char_MaskID`,
    `Char_OnDuty`,
    `Char_DutyPD`,
    `Char_DutyPemerintah`,
    `Char_DutyEms`,
    `Char_DutyTrans`,
    `Char_DutyPedagang`,
    `Char_DutyBengkel`,
    `Char_SimA`,
    `Char_SimATime`,
    `Char_SimB`,
    `Char_SimBTime`,
    `Char_SimC`,
    `Char_SimCTime`,
    `Char_WeaponLic`,
    `Char_WeaponLicTime`,
    `Char_HuntingLic`,
    `Char_HuntingLicTime`,
    `Char_Earphone`,
    `Char_Radio`,
    `Char_Ktp`,
    `Char_KtpTime`,
    `Char_DownloadWhatsapp`,
    `Char_DownloadGojek`,
    `Char_DownloadSpotify`,
    `Char_DownloadTwitter`,
    `Char_Kompensasi`,
    `Char_AdminHide`,
    `Char_RusunStorage`,
    `Char_GudangStorage`,
    `Char_OwnedHouse`,
    `Char_FriendHouse`,
    `Char_TogAutoEngine`,
    `Char_SKS`,
    `Char_SKSTime`,
    `Char_SKSNameDoc`,
    `Char_SKSRankDoc`,
    `Char_SKSReason`,
    `Char_SKCK`,
    `Char_SKCKTime`,
    `Char_SKCKNamePol`,
    `Char_SKCKRankPol`,
    `Char_SKCKReason`,
    `Char_BPJS`,
    `Char_BPJSTime`,
    `Char_BPJSLevel`,
    `Char_Twitter`,
    `Char_TwitterName`,
    `Char_TwitterPassword`,
    `Char_DelayTrashmaster`,
    `Char_SweeperDelay`,
    `Char_DeliveryDelay`,
    `Char_ForkliftDelay`,
    `Char_BusDelay`,
    `Char_UCP`
  )
VALUES
  (
    29,
    '2026-05-06 17:57:06',
    '2026-05-07 23:40:31',
    'Jajing_Wokok',
    '2feb',
    'NULL',
    0,
    '255.255.255.255',
    243,
    0,
    0,
    0,
    1,
    0,
    1,
    1,
    0,
    0,
    '',
    0,
    4580,
    0,
    2000,
    0,
    378719,
    0,
    '081278108990',
    1,
    100,
    0,
    0,
    0,
    0,
    59,
    1,
    '23/12/2000',
    'Indonesia',
    175,
    80,
    -1,
    -1,
    -1,
    -1,
    -1,
    645.573,
    -1463.62,
    15.1252,
    262.541,
    0,
    0,
    100,
    0,
    100,
    100,
    2,
    0,
    0,
    0,
    0,
    -1,
    0,
    0,
    0,
    '',
    '',
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    1,
    2,
    1000,
    0,
    1,
    1778669826,
    '',
    1,
    0,
    1,
    -92245249,
    0,
    0,
    0,
    0,
    NULL,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    100,
    100,
    100,
    100,
    100,
    100,
    0,
    0.450,
    -1,
    -1,
    0,
    55770,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    -1,
    -1,
    1,
    0,
    0,
    'N/A',
    'N/A',
    'N/A',
    0,
    0,
    'N/A',
    'N/A',
    '',
    0,
    0,
    'N/A',
    1,
    '',
    '',
    0,
    1792,
    0,
    0,
    0,
    '2feb'
  );
INSERT INTO
  `player_characters` (
    `pID`,
    `Char_RegisterDate`,
    `Char_LastLogin`,
    `Char_Name`,
    `Char_AdminName`,
    `Char_AdminRankName`,
    `Char_AdminPoint`,
    `Char_IP`,
    `Char_OnlineTimer`,
    `Char_TheStars`,
    `Char_TheStarsTime`,
    `Char_Admin`,
    `Char_AdminToggle`,
    `Char_Spy`,
    `Char_Level`,
    `Char_LevelUp`,
    `Char_Vip`,
    `Char_VipTime`,
    `Char_VipName`,
    `Char_ClaimSP`,
    `Char_Money`,
    `Char_RedMoney`,
    `Char_BankMoney`,
    `Char_Gopay`,
    `Char_BankRek`,
    `Char_BankPin`,
    `Char_PhoneNum`,
    `Char_PhoneOff`,
    `Char_PhoneBattery`,
    `Char_Hours`,
    `Char_Minutes`,
    `Char_Seconds`,
    `Char_Payday`,
    `Char_Skin`,
    `Char_Gender`,
    `Char_Age`,
    `Char_Origin`,
    `Char_BodyHeight`,
    `Char_BodyWeight`,
    `Char_InDoor`,
    `Char_InHouse`,
    `Char_InRusun`,
    `Char_InBiz`,
    `Char_InFamily`,
    `Char_PosX`,
    `Char_PosY`,
    `Char_PosZ`,
    `Char_PosA`,
    `Char_IntID`,
    `Char_WID`,
    `Char_Health`,
    `Char_Armour`,
    `Char_Hunger`,
    `Char_Thirst`,
    `Char_Stress`,
    `Char_KnockDown`,
    `Char_KnockTime`,
    `Char_Faction`,
    `Char_FactionRank`,
    `Char_Family`,
    `Char_FamilyRank`,
    `Char_Jail`,
    `Char_JailTime`,
    `Char_JailReason`,
    `Char_JailBy`,
    `Char_Arrest`,
    `Char_ArrestTime`,
    `Char_Uniform`,
    `Char_UsingUniform`,
    `Char_AskTime`,
    `Char_Warn`,
    `Char_Job`,
    `Char_JobExitTime`,
    `Char_MowerTime`,
    `Char_Helmet`,
    `Char_TogPM`,
    `Char_TogGlobal`,
    `Char_Render`,
    `Char_RenderValue`,
    `Char_XmasGift`,
    `Char_SKWB`,
    `Char_SKWBTime`,
    `Char_CallRingtone`,
    `Char_NotifStyle`,
    `Char_AirplaneMode`,
    `Char_HUDMode`,
    `Char_HudColor`,
    `Char_UrineTime`,
    `Char_Online`,
    `Char_VotePilkada`,
    `Char_Boombox`,
    `Char_Streamer`,
    `Gun1`,
    `Gun2`,
    `Gun3`,
    `Gun4`,
    `Gun5`,
    `Gun6`,
    `Gun7`,
    `Gun8`,
    `Gun9`,
    `Gun10`,
    `Gun11`,
    `Gun12`,
    `Gun13`,
    `Ammo1`,
    `Ammo2`,
    `Ammo3`,
    `Ammo4`,
    `Ammo5`,
    `Ammo6`,
    `Ammo7`,
    `Ammo8`,
    `Ammo9`,
    `Ammo10`,
    `Ammo11`,
    `Ammo12`,
    `Ammo13`,
    `Char_Head`,
    `Char_Stomach`,
    `Char_LeftArm`,
    `Char_RightArm`,
    `Char_LeftFoot`,
    `Char_RightFoot`,
    `Char_DCTime`,
    `Char_BackpackWeight`,
    `Char_HasGudangID`,
    `Char_HasRusunID`,
    `Char_GudangRentTime`,
    `Char_MaskID`,
    `Char_OnDuty`,
    `Char_DutyPD`,
    `Char_DutyPemerintah`,
    `Char_DutyEms`,
    `Char_DutyTrans`,
    `Char_DutyPedagang`,
    `Char_DutyBengkel`,
    `Char_SimA`,
    `Char_SimATime`,
    `Char_SimB`,
    `Char_SimBTime`,
    `Char_SimC`,
    `Char_SimCTime`,
    `Char_WeaponLic`,
    `Char_WeaponLicTime`,
    `Char_HuntingLic`,
    `Char_HuntingLicTime`,
    `Char_Earphone`,
    `Char_Radio`,
    `Char_Ktp`,
    `Char_KtpTime`,
    `Char_DownloadWhatsapp`,
    `Char_DownloadGojek`,
    `Char_DownloadSpotify`,
    `Char_DownloadTwitter`,
    `Char_Kompensasi`,
    `Char_AdminHide`,
    `Char_RusunStorage`,
    `Char_GudangStorage`,
    `Char_OwnedHouse`,
    `Char_FriendHouse`,
    `Char_TogAutoEngine`,
    `Char_SKS`,
    `Char_SKSTime`,
    `Char_SKSNameDoc`,
    `Char_SKSRankDoc`,
    `Char_SKSReason`,
    `Char_SKCK`,
    `Char_SKCKTime`,
    `Char_SKCKNamePol`,
    `Char_SKCKRankPol`,
    `Char_SKCKReason`,
    `Char_BPJS`,
    `Char_BPJSTime`,
    `Char_BPJSLevel`,
    `Char_Twitter`,
    `Char_TwitterName`,
    `Char_TwitterPassword`,
    `Char_DelayTrashmaster`,
    `Char_SweeperDelay`,
    `Char_DeliveryDelay`,
    `Char_ForkliftDelay`,
    `Char_BusDelay`,
    `Char_UCP`
  )
VALUES
  (
    29,
    '2026-05-06 17:57:06',
    '2026-05-07 23:40:31',
    'Jajing_Wokok',
    '2feb',
    'NULL',
    0,
    '255.255.255.255',
    243,
    0,
    0,
    0,
    1,
    0,
    1,
    1,
    0,
    0,
    '',
    0,
    4580,
    0,
    2000,
    0,
    378719,
    0,
    '081278108990',
    1,
    100,
    0,
    0,
    0,
    0,
    59,
    1,
    '23/12/2000',
    'Indonesia',
    175,
    80,
    -1,
    -1,
    -1,
    -1,
    -1,
    645.573,
    -1463.62,
    15.1252,
    262.541,
    0,
    0,
    100,
    0,
    100,
    100,
    2,
    0,
    0,
    0,
    0,
    -1,
    0,
    0,
    0,
    '',
    '',
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    1,
    2,
    1000,
    0,
    1,
    1778669826,
    '',
    1,
    0,
    1,
    -92245249,
    0,
    0,
    0,
    0,
    NULL,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    100,
    100,
    100,
    100,
    100,
    100,
    0,
    0.450,
    -1,
    -1,
    0,
    55770,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    -1,
    -1,
    1,
    0,
    0,
    'N/A',
    'N/A',
    'N/A',
    0,
    0,
    'N/A',
    'N/A',
    '',
    0,
    0,
    'N/A',
    1,
    '',
    '',
    0,
    1792,
    0,
    0,
    0,
    '2feb'
  );
INSERT INTO
  `player_characters` (
    `pID`,
    `Char_RegisterDate`,
    `Char_LastLogin`,
    `Char_Name`,
    `Char_AdminName`,
    `Char_AdminRankName`,
    `Char_AdminPoint`,
    `Char_IP`,
    `Char_OnlineTimer`,
    `Char_TheStars`,
    `Char_TheStarsTime`,
    `Char_Admin`,
    `Char_AdminToggle`,
    `Char_Spy`,
    `Char_Level`,
    `Char_LevelUp`,
    `Char_Vip`,
    `Char_VipTime`,
    `Char_VipName`,
    `Char_ClaimSP`,
    `Char_Money`,
    `Char_RedMoney`,
    `Char_BankMoney`,
    `Char_Gopay`,
    `Char_BankRek`,
    `Char_BankPin`,
    `Char_PhoneNum`,
    `Char_PhoneOff`,
    `Char_PhoneBattery`,
    `Char_Hours`,
    `Char_Minutes`,
    `Char_Seconds`,
    `Char_Payday`,
    `Char_Skin`,
    `Char_Gender`,
    `Char_Age`,
    `Char_Origin`,
    `Char_BodyHeight`,
    `Char_BodyWeight`,
    `Char_InDoor`,
    `Char_InHouse`,
    `Char_InRusun`,
    `Char_InBiz`,
    `Char_InFamily`,
    `Char_PosX`,
    `Char_PosY`,
    `Char_PosZ`,
    `Char_PosA`,
    `Char_IntID`,
    `Char_WID`,
    `Char_Health`,
    `Char_Armour`,
    `Char_Hunger`,
    `Char_Thirst`,
    `Char_Stress`,
    `Char_KnockDown`,
    `Char_KnockTime`,
    `Char_Faction`,
    `Char_FactionRank`,
    `Char_Family`,
    `Char_FamilyRank`,
    `Char_Jail`,
    `Char_JailTime`,
    `Char_JailReason`,
    `Char_JailBy`,
    `Char_Arrest`,
    `Char_ArrestTime`,
    `Char_Uniform`,
    `Char_UsingUniform`,
    `Char_AskTime`,
    `Char_Warn`,
    `Char_Job`,
    `Char_JobExitTime`,
    `Char_MowerTime`,
    `Char_Helmet`,
    `Char_TogPM`,
    `Char_TogGlobal`,
    `Char_Render`,
    `Char_RenderValue`,
    `Char_XmasGift`,
    `Char_SKWB`,
    `Char_SKWBTime`,
    `Char_CallRingtone`,
    `Char_NotifStyle`,
    `Char_AirplaneMode`,
    `Char_HUDMode`,
    `Char_HudColor`,
    `Char_UrineTime`,
    `Char_Online`,
    `Char_VotePilkada`,
    `Char_Boombox`,
    `Char_Streamer`,
    `Gun1`,
    `Gun2`,
    `Gun3`,
    `Gun4`,
    `Gun5`,
    `Gun6`,
    `Gun7`,
    `Gun8`,
    `Gun9`,
    `Gun10`,
    `Gun11`,
    `Gun12`,
    `Gun13`,
    `Ammo1`,
    `Ammo2`,
    `Ammo3`,
    `Ammo4`,
    `Ammo5`,
    `Ammo6`,
    `Ammo7`,
    `Ammo8`,
    `Ammo9`,
    `Ammo10`,
    `Ammo11`,
    `Ammo12`,
    `Ammo13`,
    `Char_Head`,
    `Char_Stomach`,
    `Char_LeftArm`,
    `Char_RightArm`,
    `Char_LeftFoot`,
    `Char_RightFoot`,
    `Char_DCTime`,
    `Char_BackpackWeight`,
    `Char_HasGudangID`,
    `Char_HasRusunID`,
    `Char_GudangRentTime`,
    `Char_MaskID`,
    `Char_OnDuty`,
    `Char_DutyPD`,
    `Char_DutyPemerintah`,
    `Char_DutyEms`,
    `Char_DutyTrans`,
    `Char_DutyPedagang`,
    `Char_DutyBengkel`,
    `Char_SimA`,
    `Char_SimATime`,
    `Char_SimB`,
    `Char_SimBTime`,
    `Char_SimC`,
    `Char_SimCTime`,
    `Char_WeaponLic`,
    `Char_WeaponLicTime`,
    `Char_HuntingLic`,
    `Char_HuntingLicTime`,
    `Char_Earphone`,
    `Char_Radio`,
    `Char_Ktp`,
    `Char_KtpTime`,
    `Char_DownloadWhatsapp`,
    `Char_DownloadGojek`,
    `Char_DownloadSpotify`,
    `Char_DownloadTwitter`,
    `Char_Kompensasi`,
    `Char_AdminHide`,
    `Char_RusunStorage`,
    `Char_GudangStorage`,
    `Char_OwnedHouse`,
    `Char_FriendHouse`,
    `Char_TogAutoEngine`,
    `Char_SKS`,
    `Char_SKSTime`,
    `Char_SKSNameDoc`,
    `Char_SKSRankDoc`,
    `Char_SKSReason`,
    `Char_SKCK`,
    `Char_SKCKTime`,
    `Char_SKCKNamePol`,
    `Char_SKCKRankPol`,
    `Char_SKCKReason`,
    `Char_BPJS`,
    `Char_BPJSTime`,
    `Char_BPJSLevel`,
    `Char_Twitter`,
    `Char_TwitterName`,
    `Char_TwitterPassword`,
    `Char_DelayTrashmaster`,
    `Char_SweeperDelay`,
    `Char_DeliveryDelay`,
    `Char_ForkliftDelay`,
    `Char_BusDelay`,
    `Char_UCP`
  )
VALUES
  (
    30,
    '2026-05-15 00:38:51',
    '2026-05-15 10:03:06',
    'Kenou_Sweze',
    'kontollbakar',
    'NULL',
    0,
    '255.255.255.255',
    341,
    0,
    0,
    7,
    1,
    0,
    1,
    1,
    0,
    0,
    '',
    0,
    1000,
    0,
    2000,
    0,
    670760,
    0,
    '081245181749',
    1,
    100,
    0,
    0,
    0,
    0,
    59,
    1,
    '04/12/2000',
    'UNITED KINGDOM',
    199,
    80,
    7,
    -1,
    -1,
    -1,
    -1,
    1157.24,
    -1747.61,
    14.3684,
    187.476,
    0,
    0,
    58,
    0,
    100,
    100,
    3,
    0,
    0,
    1,
    12,
    -1,
    0,
    0,
    0,
    '',
    '',
    0,
    0,
    303,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    1,
    2,
    1000,
    0,
    1,
    1779385131,
    '',
    1,
    0,
    1,
    -92245249,
    0,
    0,
    0,
    0,
    NULL,
    0,
    0,
    24,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    59,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    100,
    100,
    100,
    100,
    100,
    100,
    0,
    0.500,
    -1,
    -1,
    0,
    82068,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    -1,
    -1,
    1,
    0,
    0,
    'N/A',
    'N/A',
    'N/A',
    0,
    0,
    'N/A',
    'N/A',
    '',
    0,
    0,
    'N/A',
    0,
    '',
    '',
    0,
    0,
    0,
    0,
    0,
    'kontollbakar'
  );
INSERT INTO
  `player_characters` (
    `pID`,
    `Char_RegisterDate`,
    `Char_LastLogin`,
    `Char_Name`,
    `Char_AdminName`,
    `Char_AdminRankName`,
    `Char_AdminPoint`,
    `Char_IP`,
    `Char_OnlineTimer`,
    `Char_TheStars`,
    `Char_TheStarsTime`,
    `Char_Admin`,
    `Char_AdminToggle`,
    `Char_Spy`,
    `Char_Level`,
    `Char_LevelUp`,
    `Char_Vip`,
    `Char_VipTime`,
    `Char_VipName`,
    `Char_ClaimSP`,
    `Char_Money`,
    `Char_RedMoney`,
    `Char_BankMoney`,
    `Char_Gopay`,
    `Char_BankRek`,
    `Char_BankPin`,
    `Char_PhoneNum`,
    `Char_PhoneOff`,
    `Char_PhoneBattery`,
    `Char_Hours`,
    `Char_Minutes`,
    `Char_Seconds`,
    `Char_Payday`,
    `Char_Skin`,
    `Char_Gender`,
    `Char_Age`,
    `Char_Origin`,
    `Char_BodyHeight`,
    `Char_BodyWeight`,
    `Char_InDoor`,
    `Char_InHouse`,
    `Char_InRusun`,
    `Char_InBiz`,
    `Char_InFamily`,
    `Char_PosX`,
    `Char_PosY`,
    `Char_PosZ`,
    `Char_PosA`,
    `Char_IntID`,
    `Char_WID`,
    `Char_Health`,
    `Char_Armour`,
    `Char_Hunger`,
    `Char_Thirst`,
    `Char_Stress`,
    `Char_KnockDown`,
    `Char_KnockTime`,
    `Char_Faction`,
    `Char_FactionRank`,
    `Char_Family`,
    `Char_FamilyRank`,
    `Char_Jail`,
    `Char_JailTime`,
    `Char_JailReason`,
    `Char_JailBy`,
    `Char_Arrest`,
    `Char_ArrestTime`,
    `Char_Uniform`,
    `Char_UsingUniform`,
    `Char_AskTime`,
    `Char_Warn`,
    `Char_Job`,
    `Char_JobExitTime`,
    `Char_MowerTime`,
    `Char_Helmet`,
    `Char_TogPM`,
    `Char_TogGlobal`,
    `Char_Render`,
    `Char_RenderValue`,
    `Char_XmasGift`,
    `Char_SKWB`,
    `Char_SKWBTime`,
    `Char_CallRingtone`,
    `Char_NotifStyle`,
    `Char_AirplaneMode`,
    `Char_HUDMode`,
    `Char_HudColor`,
    `Char_UrineTime`,
    `Char_Online`,
    `Char_VotePilkada`,
    `Char_Boombox`,
    `Char_Streamer`,
    `Gun1`,
    `Gun2`,
    `Gun3`,
    `Gun4`,
    `Gun5`,
    `Gun6`,
    `Gun7`,
    `Gun8`,
    `Gun9`,
    `Gun10`,
    `Gun11`,
    `Gun12`,
    `Gun13`,
    `Ammo1`,
    `Ammo2`,
    `Ammo3`,
    `Ammo4`,
    `Ammo5`,
    `Ammo6`,
    `Ammo7`,
    `Ammo8`,
    `Ammo9`,
    `Ammo10`,
    `Ammo11`,
    `Ammo12`,
    `Ammo13`,
    `Char_Head`,
    `Char_Stomach`,
    `Char_LeftArm`,
    `Char_RightArm`,
    `Char_LeftFoot`,
    `Char_RightFoot`,
    `Char_DCTime`,
    `Char_BackpackWeight`,
    `Char_HasGudangID`,
    `Char_HasRusunID`,
    `Char_GudangRentTime`,
    `Char_MaskID`,
    `Char_OnDuty`,
    `Char_DutyPD`,
    `Char_DutyPemerintah`,
    `Char_DutyEms`,
    `Char_DutyTrans`,
    `Char_DutyPedagang`,
    `Char_DutyBengkel`,
    `Char_SimA`,
    `Char_SimATime`,
    `Char_SimB`,
    `Char_SimBTime`,
    `Char_SimC`,
    `Char_SimCTime`,
    `Char_WeaponLic`,
    `Char_WeaponLicTime`,
    `Char_HuntingLic`,
    `Char_HuntingLicTime`,
    `Char_Earphone`,
    `Char_Radio`,
    `Char_Ktp`,
    `Char_KtpTime`,
    `Char_DownloadWhatsapp`,
    `Char_DownloadGojek`,
    `Char_DownloadSpotify`,
    `Char_DownloadTwitter`,
    `Char_Kompensasi`,
    `Char_AdminHide`,
    `Char_RusunStorage`,
    `Char_GudangStorage`,
    `Char_OwnedHouse`,
    `Char_FriendHouse`,
    `Char_TogAutoEngine`,
    `Char_SKS`,
    `Char_SKSTime`,
    `Char_SKSNameDoc`,
    `Char_SKSRankDoc`,
    `Char_SKSReason`,
    `Char_SKCK`,
    `Char_SKCKTime`,
    `Char_SKCKNamePol`,
    `Char_SKCKRankPol`,
    `Char_SKCKReason`,
    `Char_BPJS`,
    `Char_BPJSTime`,
    `Char_BPJSLevel`,
    `Char_Twitter`,
    `Char_TwitterName`,
    `Char_TwitterPassword`,
    `Char_DelayTrashmaster`,
    `Char_SweeperDelay`,
    `Char_DeliveryDelay`,
    `Char_ForkliftDelay`,
    `Char_BusDelay`,
    `Char_UCP`
  )
VALUES
  (
    30,
    '2026-05-15 00:38:51',
    '2026-05-15 10:03:06',
    'Kenou_Sweze',
    'kontollbakar',
    'NULL',
    0,
    '255.255.255.255',
    341,
    0,
    0,
    7,
    1,
    0,
    1,
    1,
    0,
    0,
    '',
    0,
    1000,
    0,
    2000,
    0,
    670760,
    0,
    '081245181749',
    1,
    100,
    0,
    0,
    0,
    0,
    59,
    1,
    '04/12/2000',
    'UNITED KINGDOM',
    199,
    80,
    7,
    -1,
    -1,
    -1,
    -1,
    1157.24,
    -1747.61,
    14.3684,
    187.476,
    0,
    0,
    58,
    0,
    100,
    100,
    3,
    0,
    0,
    1,
    12,
    -1,
    0,
    0,
    0,
    '',
    '',
    0,
    0,
    303,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    1,
    2,
    1000,
    0,
    1,
    1779385131,
    '',
    1,
    0,
    1,
    -92245249,
    0,
    0,
    0,
    0,
    NULL,
    0,
    0,
    24,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    59,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    100,
    100,
    100,
    100,
    100,
    100,
    0,
    0.500,
    -1,
    -1,
    0,
    82068,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    -1,
    -1,
    1,
    0,
    0,
    'N/A',
    'N/A',
    'N/A',
    0,
    0,
    'N/A',
    'N/A',
    '',
    0,
    0,
    'N/A',
    0,
    '',
    '',
    0,
    0,
    0,
    0,
    0,
    'kontollbakar'
  );
INSERT INTO
  `player_characters` (
    `pID`,
    `Char_RegisterDate`,
    `Char_LastLogin`,
    `Char_Name`,
    `Char_AdminName`,
    `Char_AdminRankName`,
    `Char_AdminPoint`,
    `Char_IP`,
    `Char_OnlineTimer`,
    `Char_TheStars`,
    `Char_TheStarsTime`,
    `Char_Admin`,
    `Char_AdminToggle`,
    `Char_Spy`,
    `Char_Level`,
    `Char_LevelUp`,
    `Char_Vip`,
    `Char_VipTime`,
    `Char_VipName`,
    `Char_ClaimSP`,
    `Char_Money`,
    `Char_RedMoney`,
    `Char_BankMoney`,
    `Char_Gopay`,
    `Char_BankRek`,
    `Char_BankPin`,
    `Char_PhoneNum`,
    `Char_PhoneOff`,
    `Char_PhoneBattery`,
    `Char_Hours`,
    `Char_Minutes`,
    `Char_Seconds`,
    `Char_Payday`,
    `Char_Skin`,
    `Char_Gender`,
    `Char_Age`,
    `Char_Origin`,
    `Char_BodyHeight`,
    `Char_BodyWeight`,
    `Char_InDoor`,
    `Char_InHouse`,
    `Char_InRusun`,
    `Char_InBiz`,
    `Char_InFamily`,
    `Char_PosX`,
    `Char_PosY`,
    `Char_PosZ`,
    `Char_PosA`,
    `Char_IntID`,
    `Char_WID`,
    `Char_Health`,
    `Char_Armour`,
    `Char_Hunger`,
    `Char_Thirst`,
    `Char_Stress`,
    `Char_KnockDown`,
    `Char_KnockTime`,
    `Char_Faction`,
    `Char_FactionRank`,
    `Char_Family`,
    `Char_FamilyRank`,
    `Char_Jail`,
    `Char_JailTime`,
    `Char_JailReason`,
    `Char_JailBy`,
    `Char_Arrest`,
    `Char_ArrestTime`,
    `Char_Uniform`,
    `Char_UsingUniform`,
    `Char_AskTime`,
    `Char_Warn`,
    `Char_Job`,
    `Char_JobExitTime`,
    `Char_MowerTime`,
    `Char_Helmet`,
    `Char_TogPM`,
    `Char_TogGlobal`,
    `Char_Render`,
    `Char_RenderValue`,
    `Char_XmasGift`,
    `Char_SKWB`,
    `Char_SKWBTime`,
    `Char_CallRingtone`,
    `Char_NotifStyle`,
    `Char_AirplaneMode`,
    `Char_HUDMode`,
    `Char_HudColor`,
    `Char_UrineTime`,
    `Char_Online`,
    `Char_VotePilkada`,
    `Char_Boombox`,
    `Char_Streamer`,
    `Gun1`,
    `Gun2`,
    `Gun3`,
    `Gun4`,
    `Gun5`,
    `Gun6`,
    `Gun7`,
    `Gun8`,
    `Gun9`,
    `Gun10`,
    `Gun11`,
    `Gun12`,
    `Gun13`,
    `Ammo1`,
    `Ammo2`,
    `Ammo3`,
    `Ammo4`,
    `Ammo5`,
    `Ammo6`,
    `Ammo7`,
    `Ammo8`,
    `Ammo9`,
    `Ammo10`,
    `Ammo11`,
    `Ammo12`,
    `Ammo13`,
    `Char_Head`,
    `Char_Stomach`,
    `Char_LeftArm`,
    `Char_RightArm`,
    `Char_LeftFoot`,
    `Char_RightFoot`,
    `Char_DCTime`,
    `Char_BackpackWeight`,
    `Char_HasGudangID`,
    `Char_HasRusunID`,
    `Char_GudangRentTime`,
    `Char_MaskID`,
    `Char_OnDuty`,
    `Char_DutyPD`,
    `Char_DutyPemerintah`,
    `Char_DutyEms`,
    `Char_DutyTrans`,
    `Char_DutyPedagang`,
    `Char_DutyBengkel`,
    `Char_SimA`,
    `Char_SimATime`,
    `Char_SimB`,
    `Char_SimBTime`,
    `Char_SimC`,
    `Char_SimCTime`,
    `Char_WeaponLic`,
    `Char_WeaponLicTime`,
    `Char_HuntingLic`,
    `Char_HuntingLicTime`,
    `Char_Earphone`,
    `Char_Radio`,
    `Char_Ktp`,
    `Char_KtpTime`,
    `Char_DownloadWhatsapp`,
    `Char_DownloadGojek`,
    `Char_DownloadSpotify`,
    `Char_DownloadTwitter`,
    `Char_Kompensasi`,
    `Char_AdminHide`,
    `Char_RusunStorage`,
    `Char_GudangStorage`,
    `Char_OwnedHouse`,
    `Char_FriendHouse`,
    `Char_TogAutoEngine`,
    `Char_SKS`,
    `Char_SKSTime`,
    `Char_SKSNameDoc`,
    `Char_SKSRankDoc`,
    `Char_SKSReason`,
    `Char_SKCK`,
    `Char_SKCKTime`,
    `Char_SKCKNamePol`,
    `Char_SKCKRankPol`,
    `Char_SKCKReason`,
    `Char_BPJS`,
    `Char_BPJSTime`,
    `Char_BPJSLevel`,
    `Char_Twitter`,
    `Char_TwitterName`,
    `Char_TwitterPassword`,
    `Char_DelayTrashmaster`,
    `Char_SweeperDelay`,
    `Char_DeliveryDelay`,
    `Char_ForkliftDelay`,
    `Char_BusDelay`,
    `Char_UCP`
  )
VALUES
  (
    31,
    '2026-05-15 17:56:57',
    '2026-05-15 18:18:20',
    'Boby_Malvyn',
    'poiboy',
    'NULL',
    0,
    '255.255.255.255',
    810,
    0,
    0,
    6,
    1,
    0,
    1,
    1,
    3,
    0,
    '',
    0,
    5800,
    0,
    2050,
    0,
    383065,
    0,
    '081269740012',
    1,
    100,
    0,
    0,
    0,
    0,
    2,
    1,
    '15/06/2005',
    'Japan',
    175,
    65,
    -1,
    -1,
    -1,
    -1,
    -1,
    1257.27,
    -1060.39,
    30.2482,
    263.048,
    0,
    0,
    100,
    0,
    90,
    90,
    9,
    0,
    0,
    0,
    0,
    -1,
    0,
    0,
    0,
    '',
    '',
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    1,
    2,
    1000,
    0,
    1,
    1779447417,
    '',
    1,
    0,
    1,
    -92245249,
    0,
    0,
    0,
    0,
    NULL,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    100,
    100,
    100,
    100,
    100,
    100,
    0,
    0.450,
    -1,
    -1,
    0,
    90762,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    -1,
    -1,
    1,
    0,
    0,
    'N/A',
    'N/A',
    'N/A',
    0,
    0,
    'N/A',
    'N/A',
    '',
    0,
    0,
    'N/A',
    0,
    '',
    '',
    0,
    0,
    0,
    0,
    0,
    'poiboy'
  );

INSERT INTO
  `player_characters` (
    `pID`,
    `Char_RegisterDate`,
    `Char_LastLogin`,
    `Char_Name`,
    `Char_AdminName`,
    `Char_AdminRankName`,
    `Char_AdminPoint`,
    `Char_IP`,
    `Char_OnlineTimer`,
    `Char_TheStars`,
    `Char_TheStarsTime`,
    `Char_Admin`,
    `Char_AdminToggle`,
    `Char_Spy`,
    `Char_Level`,
    `Char_LevelUp`,
    `Char_Vip`,
    `Char_VipTime`,
    `Char_VipName`,
    `Char_ClaimSP`,
    `Char_Money`,
    `Char_RedMoney`,
    `Char_BankMoney`,
    `Char_Gopay`,
    `Char_BankRek`,
    `Char_BankPin`,
    `Char_PhoneNum`,
    `Char_PhoneOff`,
    `Char_PhoneBattery`,
    `Char_Hours`,
    `Char_Minutes`,
    `Char_Seconds`,
    `Char_Payday`,
    `Char_Skin`,
    `Char_Gender`,
    `Char_Age`,
    `Char_Origin`,
    `Char_BodyHeight`,
    `Char_BodyWeight`,
    `Char_InDoor`,
    `Char_InHouse`,
    `Char_InRusun`,
    `Char_InBiz`,
    `Char_InFamily`,
    `Char_PosX`,
    `Char_PosY`,
    `Char_PosZ`,
    `Char_PosA`,
    `Char_IntID`,
    `Char_WID`,
    `Char_Health`,
    `Char_Armour`,
    `Char_Hunger`,
    `Char_Thirst`,
    `Char_Stress`,
    `Char_KnockDown`,
    `Char_KnockTime`,
    `Char_Faction`,
    `Char_FactionRank`,
    `Char_Family`,
    `Char_FamilyRank`,
    `Char_Jail`,
    `Char_JailTime`,
    `Char_JailReason`,
    `Char_JailBy`,
    `Char_Arrest`,
    `Char_ArrestTime`,
    `Char_Uniform`,
    `Char_UsingUniform`,
    `Char_AskTime`,
    `Char_Warn`,
    `Char_Job`,
    `Char_JobExitTime`,
    `Char_MowerTime`,
    `Char_Helmet`,
    `Char_TogPM`,
    `Char_TogGlobal`,
    `Char_Render`,
    `Char_RenderValue`,
    `Char_XmasGift`,
    `Char_SKWB`,
    `Char_SKWBTime`,
    `Char_CallRingtone`,
    `Char_NotifStyle`,
    `Char_AirplaneMode`,
    `Char_HUDMode`,
    `Char_HudColor`,
    `Char_UrineTime`,
    `Char_Online`,
    `Char_VotePilkada`,
    `Char_Boombox`,
    `Char_Streamer`,
    `Gun1`,
    `Gun2`,
    `Gun3`,
    `Gun4`,
    `Gun5`,
    `Gun6`,
    `Gun7`,
    `Gun8`,
    `Gun9`,
    `Gun10`,
    `Gun11`,
    `Gun12`,
    `Gun13`,
    `Ammo1`,
    `Ammo2`,
    `Ammo3`,
    `Ammo4`,
    `Ammo5`,
    `Ammo6`,
    `Ammo7`,
    `Ammo8`,
    `Ammo9`,
    `Ammo10`,
    `Ammo11`,
    `Ammo12`,
    `Ammo13`,
    `Char_Head`,
    `Char_Stomach`,
    `Char_LeftArm`,
    `Char_RightArm`,
    `Char_LeftFoot`,
    `Char_RightFoot`,
    `Char_DCTime`,
    `Char_BackpackWeight`,
    `Char_HasGudangID`,
    `Char_HasRusunID`,
    `Char_GudangRentTime`,
    `Char_MaskID`,
    `Char_OnDuty`,
    `Char_DutyPD`,
    `Char_DutyPemerintah`,
    `Char_DutyEms`,
    `Char_DutyTrans`,
    `Char_DutyPedagang`,
    `Char_DutyBengkel`,
    `Char_SimA`,
    `Char_SimATime`,
    `Char_SimB`,
    `Char_SimBTime`,
    `Char_SimC`,
    `Char_SimCTime`,
    `Char_WeaponLic`,
    `Char_WeaponLicTime`,
    `Char_HuntingLic`,
    `Char_HuntingLicTime`,
    `Char_Earphone`,
    `Char_Radio`,
    `Char_Ktp`,
    `Char_KtpTime`,
    `Char_DownloadWhatsapp`,
    `Char_DownloadGojek`,
    `Char_DownloadSpotify`,
    `Char_DownloadTwitter`,
    `Char_Kompensasi`,
    `Char_AdminHide`,
    `Char_RusunStorage`,
    `Char_GudangStorage`,
    `Char_OwnedHouse`,
    `Char_FriendHouse`,
    `Char_TogAutoEngine`,
    `Char_SKS`,
    `Char_SKSTime`,
    `Char_SKSNameDoc`,
    `Char_SKSRankDoc`,
    `Char_SKSReason`,
    `Char_SKCK`,
    `Char_SKCKTime`,
    `Char_SKCKNamePol`,
    `Char_SKCKRankPol`,
    `Char_SKCKReason`,
    `Char_BPJS`,
    `Char_BPJSTime`,
    `Char_BPJSLevel`,
    `Char_Twitter`,
    `Char_TwitterName`,
    `Char_TwitterPassword`,
    `Char_DelayTrashmaster`,
    `Char_SweeperDelay`,
    `Char_DeliveryDelay`,
    `Char_ForkliftDelay`,
    `Char_BusDelay`,
    `Char_UCP`
  )
VALUES
  (
    31,
    '2026-05-15 17:56:57',
    '2026-05-15 18:18:20',
    'Boby_Malvyn',
    'poiboy',
    'NULL',
    0,
    '255.255.255.255',
    810,
    0,
    0,
    6,
    1,
    0,
    1,
    1,
    3,
    0,
    '',
    0,
    5800,
    0,
    2050,
    0,
    383065,
    0,
    '081269740012',
    1,
    100,
    0,
    0,
    0,
    0,
    2,
    1,
    '15/06/2005',
    'Japan',
    175,
    65,
    -1,
    -1,
    -1,
    -1,
    -1,
    1257.27,
    -1060.39,
    30.2482,
    263.048,
    0,
    0,
    100,
    0,
    90,
    90,
    9,
    0,
    0,
    0,
    0,
    -1,
    0,
    0,
    0,
    '',
    '',
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    1,
    2,
    1000,
    0,
    1,
    1779447417,
    '',
    1,
    0,
    1,
    -92245249,
    0,
    0,
    0,
    0,
    NULL,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    100,
    100,
    100,
    100,
    100,
    100,
    0,
    0.450,
    -1,
    -1,
    0,
    90762,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    -1,
    -1,
    1,
    0,
    0,
    'N/A',
    'N/A',
    'N/A',
    0,
    0,
    'N/A',
    'N/A',
    '',
    0,
    0,
    'N/A',
    0,
    '',
    '',
    0,
    0,
    0,
    0,
    0,
    'poiboy'
  );
# ------------------------------------------------------------

# DATA DUMP FOR TABLE: player_factionvehicle
# ------------------------------------------------------------
# ------------------------------------------------------------
# DATA DUMP FOR TABLE: player_factionvehicle

# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: player_gudang
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: player_gudang
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: player_housestorage
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: player_housestorage
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: player_rusunstorage
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: player_rusunstorage
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: player_vehicles
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: player_vehicles
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: playerlogs
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: playerlogs
# ------------------------------------------------------------

INSERT INTO
  `playerlogs` (`Name`, `UCP`, `Activity`, `Value`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    'Membeli kendaraan Sultan seharga $27,500',
    27500,
    '2025-01-31 16:06:48'
  );
INSERT INTO
  `playerlogs` (`Name`, `UCP`, `Activity`, `Value`, `Time`)
VALUES
  (
    'Chymocii_Ruby',
    'Chimoci',
    'Memberikan uang kepada Farel_Hazem sebesar $10000',
    10000,
    '2025-02-05 11:39:37'
  );
INSERT INTO
  `playerlogs` (`Name`, `UCP`, `Activity`, `Value`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    'Memberikan uang kepada Farel_Hazem sebesar $4000',
    4000,
    '2025-02-05 14:01:05'
  );
INSERT INTO
  `playerlogs` (`Name`, `UCP`, `Activity`, `Value`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    'Memberikan uang kepada Farel_Hazem sebesar $4800',
    4800,
    '2025-02-05 14:09:11'
  );
INSERT INTO
  `playerlogs` (`Name`, `UCP`, `Activity`, `Value`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    'Memberikan uang kepada Farel_Hazem sebesar $836',
    836,
    '2025-02-05 14:09:58'
  );
INSERT INTO
  `playerlogs` (`Name`, `UCP`, `Activity`, `Value`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    'KOMA',
    0,
    '2026-05-14 15:59:00'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: playerucp
# ------------------------------------------------------------

INSERT INTO
  `playerlogs` (`Name`, `UCP`, `Activity`, `Value`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    'Membeli kendaraan Sultan seharga $27,500',
    27500,
    '2025-01-31 16:06:48'
  );
INSERT INTO
  `playerlogs` (`Name`, `UCP`, `Activity`, `Value`, `Time`)
VALUES
  (
    'Chymocii_Ruby',
    'Chimoci',
    'Memberikan uang kepada Farel_Hazem sebesar $10000',
    10000,
    '2025-02-05 11:39:37'
  );
INSERT INTO
  `playerlogs` (`Name`, `UCP`, `Activity`, `Value`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    'Memberikan uang kepada Farel_Hazem sebesar $4000',
    4000,
    '2025-02-05 14:01:05'
  );
INSERT INTO
  `playerlogs` (`Name`, `UCP`, `Activity`, `Value`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    'Memberikan uang kepada Farel_Hazem sebesar $4800',
    4800,
    '2025-02-05 14:09:11'
  );
INSERT INTO
  `playerlogs` (`Name`, `UCP`, `Activity`, `Value`, `Time`)
VALUES
  (
    'Dafa_Escobar',
    'singkong',
    'Memberikan uang kepada Farel_Hazem sebesar $836',
    836,
    '2025-02-05 14:09:58'
  );
INSERT INTO
  `playerlogs` (`Name`, `UCP`, `Activity`, `Value`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    'KOMA',
    0,
    '2026-05-14 15:59:00'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: playerucp
# ------------------------------------------------------------

INSERT INTO
  `playerucp` (
    `ID`,
    `ucp`,
    `verifycode`,
    `DiscordID`,
    `password`,
    `salt`,
    `extrac`,
    `reedem`
  )
VALUES
  (
    1,
    '2feb',
    828344,
    '',
    '0E647BB3F177CFF96B1717DBE3AFED32D4F5F3466C43DE2C2596A1640BE9CEA2',
    '6CvSenPQ(7nn<K,*',
    0,
    0
  );
INSERT INTO
  `playerucp` (
    `ID`,
    `ucp`,
    `verifycode`,
    `DiscordID`,
    `password`,
    `salt`,
    `extrac`,
    `reedem`
  )
VALUES
  (
    34,
    'RIKI',
    34199,
    '704858956694028385',
    '5275C8C213A1346A91E3531C434DC32C755450046C18275F6BBCC5E24FD1A0FC',
    'r4}Ii/[W1tXC^q-K',
    0,
    0
  );
INSERT INTO
  `playerucp` (
    `ID`,
    `ucp`,
    `verifycode`,
    `DiscordID`,
    `password`,
    `salt`,
    `extrac`,
    `reedem`
  )
VALUES
  (
    35,
    'kontollbakar',
    4148,
    '',
    '58142E5F20AF71BA9B4606F0A984944DAACA7D1728036112420E7C4037D39D1C',
    'UL#X/5nY\'ZNu-sgc',
    0,
    0
  );
INSERT INTO
  `playerucp` (
    `ID`,
    `ucp`,
    `verifycode`,
    `DiscordID`,
    `password`,
    `salt`,
    `extrac`,
    `reedem`
  )
VALUES
  (
    36,
    'poiboy',
    59676,
    '1000287977672544306',
    'EC7553867926E2FDFCA17A46997E184B23385EB04FB73414E0441588F32A9E01',
    'u\\-:29SS\";d*lHx^',
    0,
    0
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: polisi_brankas
# ------------------------------------------------------------

INSERT INTO
  `playerucp` (
    `ID`,
    `ucp`,
    `verifycode`,
    `DiscordID`,
    `password`,
    `salt`,
    `extrac`,
    `reedem`
  )
VALUES
  (
    1,
    '2feb',
    828344,
    '',
    '0E647BB3F177CFF96B1717DBE3AFED32D4F5F3466C43DE2C2596A1640BE9CEA2',
    '6CvSenPQ(7nn<K,*',
    0,
    0
  );
INSERT INTO
  `playerucp` (
    `ID`,
    `ucp`,
    `verifycode`,
    `DiscordID`,
    `password`,
    `salt`,
    `extrac`,
    `reedem`
  )
VALUES
  (
    34,
    'RIKI',
    34199,
    '704858956694028385',
    '5275C8C213A1346A91E3531C434DC32C755450046C18275F6BBCC5E24FD1A0FC',
    'r4}Ii/[W1tXC^q-K',
    0,
    0
  );
INSERT INTO
  `playerucp` (
    `ID`,
    `ucp`,
    `verifycode`,
    `DiscordID`,
    `password`,
    `salt`,
    `extrac`,
    `reedem`
  )
VALUES
  (
    35,
    'kontollbakar',
    4148,
    '',
    '58142E5F20AF71BA9B4606F0A984944DAACA7D1728036112420E7C4037D39D1C',
    'UL#X/5nY\'ZNu-sgc',
    0,
    0
  );
INSERT INTO
  `playerucp` (
    `ID`,
    `ucp`,
    `verifycode`,
    `DiscordID`,
    `password`,
    `salt`,
    `extrac`,
    `reedem`
  )
VALUES
  (
    36,
    'poiboy',
    59676,
    '1000287977672544306',
    'EC7553867926E2FDFCA17A46997E184B23385EB04FB73414E0441588F32A9E01',
    'u\\-:29SS\";d*lHx^',
    0,
    0
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: polisi_brankas
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: public_garage
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: public_garage
# ------------------------------------------------------------

INSERT INTO
  `public_garage` (
    `pgID`,
    `pgName`,
    `pgPosX`,
    `pgPosY`,
    `pgPosZ`,
    `pgSpawnX`,
    `pgSpawnY`,
    `pgSpawnZ`,
    `pgSpawnA`,
    `pgInterior`,
    `pgWorld`
  )
VALUES
  (0, 'Balkot', 1246.01, -2023.76, 59.8267, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `public_garage` (
    `pgID`,
    `pgName`,
    `pgPosX`,
    `pgPosY`,
    `pgPosZ`,
    `pgSpawnX`,
    `pgSpawnY`,
    `pgSpawnZ`,
    `pgSpawnA`,
    `pgInterior`,
    `pgWorld`
  )
VALUES
  (
    1,
    'job container',
    128.291,
    -273.842,
    1.57812,
    134.73,
    -254.553,
    1.57812,
    92.0886,
    0,
    0
  );
INSERT INTO
  `public_garage` (
    `pgID`,
    `pgName`,
    `pgPosX`,
    `pgPosY`,
    `pgPosZ`,
    `pgSpawnX`,
    `pgSpawnY`,
    `pgSpawnZ`,
    `pgSpawnA`,
    `pgInterior`,
    `pgWorld`
  )
VALUES
  (
    2,
    'RUMAH SAKIT',
    1388.24,
    746.852,
    10.8203,
    1385.56,
    775.072,
    10.8203,
    94.122,
    0,
    0
  );
INSERT INTO
  `public_garage` (
    `pgID`,
    `pgName`,
    `pgPosX`,
    `pgPosY`,
    `pgPosZ`,
    `pgSpawnX`,
    `pgSpawnY`,
    `pgSpawnZ`,
    `pgSpawnA`,
    `pgInterior`,
    `pgWorld`
  )
VALUES
  (
    3,
    'karnaval',
    368.012,
    -2042.98,
    7.67188,
    371.876,
    -2033.69,
    7.67188,
    357.859,
    0,
    0
  );
INSERT INTO
  `public_garage` (
    `pgID`,
    `pgName`,
    `pgPosX`,
    `pgPosY`,
    `pgPosZ`,
    `pgSpawnX`,
    `pgSpawnY`,
    `pgSpawnZ`,
    `pgSpawnA`,
    `pgInterior`,
    `pgWorld`
  )
VALUES
  (
    4,
    'Bandara ',
    1561.07,
    -2328.17,
    13.5469,
    1562.53,
    -2318.98,
    13.5516,
    91.3002,
    0,
    0
  );
INSERT INTO
  `public_garage` (
    `pgID`,
    `pgName`,
    `pgPosX`,
    `pgPosY`,
    `pgPosZ`,
    `pgSpawnX`,
    `pgSpawnY`,
    `pgSpawnZ`,
    `pgSpawnA`,
    `pgInterior`,
    `pgWorld`
  )
VALUES
  (
    5,
    'Pantat',
    316.74,
    -1801.79,
    4.59829,
    319.884,
    -1795.12,
    4.67829,
    266.76,
    0,
    0
  );
INSERT INTO
  `public_garage` (
    `pgID`,
    `pgName`,
    `pgPosX`,
    `pgPosY`,
    `pgPosZ`,
    `pgSpawnX`,
    `pgSpawnY`,
    `pgSpawnZ`,
    `pgSpawnA`,
    `pgInterior`,
    `pgWorld`
  )
VALUES
  (
    6,
    'Penambang',
    638.403,
    890.324,
    -42.9534,
    645.526,
    905.244,
    -42.1966,
    82.4134,
    0,
    0
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: reports
# ------------------------------------------------------------

INSERT INTO
  `public_garage` (
    `pgID`,
    `pgName`,
    `pgPosX`,
    `pgPosY`,
    `pgPosZ`,
    `pgSpawnX`,
    `pgSpawnY`,
    `pgSpawnZ`,
    `pgSpawnA`,
    `pgInterior`,
    `pgWorld`
  )
VALUES
  (0, 'Balkot', 1246.01, -2023.76, 59.8267, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `public_garage` (
    `pgID`,
    `pgName`,
    `pgPosX`,
    `pgPosY`,
    `pgPosZ`,
    `pgSpawnX`,
    `pgSpawnY`,
    `pgSpawnZ`,
    `pgSpawnA`,
    `pgInterior`,
    `pgWorld`
  )
VALUES
  (
    1,
    'job container',
    128.291,
    -273.842,
    1.57812,
    134.73,
    -254.553,
    1.57812,
    92.0886,
    0,
    0
  );
INSERT INTO
  `public_garage` (
    `pgID`,
    `pgName`,
    `pgPosX`,
    `pgPosY`,
    `pgPosZ`,
    `pgSpawnX`,
    `pgSpawnY`,
    `pgSpawnZ`,
    `pgSpawnA`,
    `pgInterior`,
    `pgWorld`
  )
VALUES
  (
    2,
    'RUMAH SAKIT',
    1388.24,
    746.852,
    10.8203,
    1385.56,
    775.072,
    10.8203,
    94.122,
    0,
    0
  );
INSERT INTO
  `public_garage` (
    `pgID`,
    `pgName`,
    `pgPosX`,
    `pgPosY`,
    `pgPosZ`,
    `pgSpawnX`,
    `pgSpawnY`,
    `pgSpawnZ`,
    `pgSpawnA`,
    `pgInterior`,
    `pgWorld`
  )
VALUES
  (
    3,
    'karnaval',
    368.012,
    -2042.98,
    7.67188,
    371.876,
    -2033.69,
    7.67188,
    357.859,
    0,
    0
  );
INSERT INTO
  `public_garage` (
    `pgID`,
    `pgName`,
    `pgPosX`,
    `pgPosY`,
    `pgPosZ`,
    `pgSpawnX`,
    `pgSpawnY`,
    `pgSpawnZ`,
    `pgSpawnA`,
    `pgInterior`,
    `pgWorld`
  )
VALUES
  (
    4,
    'Bandara ',
    1561.07,
    -2328.17,
    13.5469,
    1562.53,
    -2318.98,
    13.5516,
    91.3002,
    0,
    0
  );
INSERT INTO
  `public_garage` (
    `pgID`,
    `pgName`,
    `pgPosX`,
    `pgPosY`,
    `pgPosZ`,
    `pgSpawnX`,
    `pgSpawnY`,
    `pgSpawnZ`,
    `pgSpawnA`,
    `pgInterior`,
    `pgWorld`
  )
VALUES
  (
    5,
    'Pantat',
    316.74,
    -1801.79,
    4.59829,
    319.884,
    -1795.12,
    4.67829,
    266.76,
    0,
    0
  );
INSERT INTO
  `public_garage` (
    `pgID`,
    `pgName`,
    `pgPosX`,
    `pgPosY`,
    `pgPosZ`,
    `pgSpawnX`,
    `pgSpawnY`,
    `pgSpawnZ`,
    `pgSpawnA`,
    `pgInterior`,
    `pgWorld`
  )
VALUES
  (
    6,
    'Penambang',
    638.403,
    890.324,
    -42.9534,
    645.526,
    905.244,
    -42.1966,
    82.4134,
    0,
    0
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: reports
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: robbery
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: robbery
# ------------------------------------------------------------

INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (1, 1308.95, -873.862, 40.7781, 0, 0, 0, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (2, 27.1736, -268.245, 2.80818, 0, 0, -90.4, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (3, -2192.78, -2240.74, 31.9481, 0, 0, -37.7, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (4, 2530.5, -1538.87, 25.1781, 0, 0, -179.8, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (5, -2353.63, 1018.97, 52.1882, 0, 0, 0.099968, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (6, 63.194, 1135.91, 20.9381, 0, 0, -93.5, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (7, 2570.85, 76.1996, 27.8481, 0, 0, 0, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (8, -2646.84, 1344.68, 8.37431, 0, 0, 90.2, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (9, 2321.97, 960.496, 12.0781, 0, 0, -90.7001, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (10, 245.154, -55.9351, 1.05764, 0, 0, 179.7, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (1, 1308.95, -873.862, 40.7781, 0, 0, 0, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (2, 27.1736, -268.245, 2.80818, 0, 0, -90.4, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (3, -2192.78, -2240.74, 31.9481, 0, 0, -37.7, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (4, 2530.5, -1538.87, 25.1781, 0, 0, -179.8, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (5, -2353.63, 1018.97, 52.1882, 0, 0, 0.099968, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (6, 63.194, 1135.91, 20.9381, 0, 0, -93.5, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (7, 2570.85, 76.1996, 27.8481, 0, 0, 0, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (8, -2646.84, 1344.68, 8.37431, 0, 0, 90.2, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (9, 2321.97, 960.496, 12.0781, 0, 0, -90.7001, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (10, 245.154, -55.9351, 1.05764, 0, 0, 179.7, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (11, 2213.29, 924.796, 11.2069, 0, 0, 0, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: slotmachine
# ------------------------------------------------------------

INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (1, 1308.95, -873.862, 40.7781, 0, 0, 0, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (2, 27.1736, -268.245, 2.80818, 0, 0, -90.4, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (3, -2192.78, -2240.74, 31.9481, 0, 0, -37.7, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (4, 2530.5, -1538.87, 25.1781, 0, 0, -179.8, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (5, -2353.63, 1018.97, 52.1882, 0, 0, 0.099968, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (6, 63.194, 1135.91, 20.9381, 0, 0, -93.5, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (7, 2570.85, 76.1996, 27.8481, 0, 0, 0, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (8, -2646.84, 1344.68, 8.37431, 0, 0, 90.2, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (9, 2321.97, 960.496, 12.0781, 0, 0, -90.7001, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (10, 245.154, -55.9351, 1.05764, 0, 0, 179.7, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (1, 1308.95, -873.862, 40.7781, 0, 0, 0, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (2, 27.1736, -268.245, 2.80818, 0, 0, -90.4, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (3, -2192.78, -2240.74, 31.9481, 0, 0, -37.7, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (4, 2530.5, -1538.87, 25.1781, 0, 0, -179.8, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (5, -2353.63, 1018.97, 52.1882, 0, 0, 0.099968, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (6, 63.194, 1135.91, 20.9381, 0, 0, -93.5, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (7, 2570.85, 76.1996, 27.8481, 0, 0, 0, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (8, -2646.84, 1344.68, 8.37431, 0, 0, 90.2, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (9, 2321.97, 960.496, 12.0781, 0, 0, -90.7001, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (10, 245.154, -55.9351, 1.05764, 0, 0, 179.7, 0, 0);
INSERT INTO
  `robbery` (
    `RobberyID`,
    `RobberyX`,
    `RobberyY`,
    `RobberyZ`,
    `RobberyRX`,
    `RobberyRY`,
    `RobberyRZ`,
    `RobberyInterior`,
    `RobberyWorld`
  )
VALUES
  (11, 2213.29, 924.796, 11.2069, 0, 0, 0, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: slotmachine
# ------------------------------------------------------------

INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (0, 1947.12, 993.837, 992.461, 0, 0, -94.3999, 10, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (1, 2235.47, 1610.16, 1006.19, 0, 0, -88.5, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (2, 2225.38, 1618.9, 1006.18, 0, 0, 90.9, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (3, 2235.64, 1608.69, 1006.18, 0, 0, -92.8, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (4, 2235.57, 1600.08, 1006.19, 0, 0, -89.9, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (5, 2225.39, 1587.8, 1006.18, 0, 0, 94.6, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (6, 2225.23, 1592.56, 1006.18, 0, 0, 88.1, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (7, 2235.47, 1599.75, 1006.19, 0, 0, -88.1999, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (8, 2236.27, 1608.6, 1006.18, 0, 0, 93.3, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (9, 2236.28, 1598.49, 1006.18, 0, 0, 90.4, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (10, 2246.37, 1616.99, 1006.18, 0, 0, -91.6, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (11, 2225.35, 1616.86, 1006.18, 0, 0, 88.2999, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (12, 2246.49, 1619.35, 1006.18, 0, 0, -90.1, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (13, 2246.46, 1614.34, 1006.18, 0, 0, -88.7, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (14, 2247.03, 1588.16, 1006.18, 0, 0, 92.7, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (15, 1946.96, 995.949, 992.461, 0, 0, -87.7, 10, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (16, 2246.98, 1595.2, 1006.18, 0, 0, 89.8, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (17, 2235.63, 1604.24, 1006.19, 0, 0, -88.9999, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (18, 512.318, -80.9137, 998.961, 0, 0, -90.1001, 11, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (19, 1934.28, 994.161, 992.469, 0, 0, 90.5, 10, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (20, 1934.27, 992.175, 992.469, 0, 0, 88.6, 10, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (21, 1951.35, 1025.23, 992.499, 0, 0, 89, 10, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (22, 1925.04, 1051.47, 994.469, 0, 0, 89.7, 10, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (23, 1925.07, 1055.41, 994.469, 0, 0, 87.9999, 10, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (24, 2225.33, 1620.44, 1006.18, 0, 0, 92.6, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (25, 2225.18, 1594.85, 1006.18, 0, 0, 91.1, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (26, 2225.34, 1589.72, 1006.25, 0, 0, 86.8, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (27, 2246.39, 1612.53, 1006.19, 0, 0, -92.9, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (28, 2246.96, 1590.32, 1006.18, 0, 0, 89.7, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (29, 2246.94, 1593.79, 1006.18, 0, 0, 85.2, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (30, 2292.06, 1604.99, 1008.36, 0, 0, -93.1999, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (31, 1924.96, 1029.25, 994.469, 0, 0, 92.7001, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (32, 1924.99, 1031.47, 994.469, 0, 0, 91.6, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (33, 1924.97, 1027, 994.469, 0, 0, 88.2999, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (34, 1924.99, 1024.66, 994.469, 0, 0, 90.4999, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (35, 1925.02, 1009.06, 994.469, 0, 0, 87.1999, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (36, 1925.06, 1011.21, 994.469, 0, 0, 87.8998, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (37, 1925.05, 1013.55, 994.469, 0, 0, 89.5, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (38, 1925.02, 1015.79, 994.479, 0, 0, 88, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (39, 2235.57, 1609.59, 1006.19, 0, 0, -90.8, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (40, 2235.53, 1600.06, 1006.19, 0, 0, -89.7, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (41, 2246.46, 1618.36, 1006.18, 0, 0, -91.4, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (42, 2246.36, 1612.88, 1006.18, 0, 0, -90.8, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (43, 2247.02, 1589.19, 1006.18, 0, 0, 86.2999, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (44, 2247.05, 1595.38, 1006.18, 0, 0, 85.2001, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (45, 2225.29, 1589.07, 1006.18, 0, 0, 91.9, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (47, 2224.68, 1612.68, 1006.18, 0, 0, -85.7, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (48, 2224.54, 1618.62, 1006.18, 0, 0, -84.4, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (49, 2225.36, 1613.26, 1006.18, 0, 0, 91.6, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (50, 1934.06, 995.124, 992.301, 0, 0, 89.5999, 10, 99);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (
    51,
    1934.01,
    991.385,
    992.211,
    0.1,
    -0.8,
    91.3999,
    10,
    99
  );
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (52, -2647.84, 1419.45, 906.363, 0, 0, -49.4, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (53, -2647.08, 1418.55, 906.351, 0, 0, -51, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (54, -2658.14, 1423.77, 906.273, 0, 0, 0, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (55, -2657.13, 1423.78, 906.251, 0, 0, 0, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (56, -2664.17, 1423.8, 906.331, 0, 0, 0, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (57, -2663.36, 1423.8, 906.321, 0, 0, 0, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (58, -2650.8, 1396.94, 906.273, 0, 0, -178.2, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (59, -2651.77, 1396.92, 906.271, 0, 0, -179.9, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (60, -2669.85, 1396.95, 906.461, 0, 0, -178.2, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (61, -2670.82, 1396.94, 906.461, 0, 0, -178.6, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (62, -2660.11, 1398.91, 906.461, 0, 0, -179, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (63, -2661.59, 1398.92, 906.461, 0, 0, 180, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (64, 960.678, 3.80781, 1000.92, 0, 0, 0, 3, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (65, 964.112, -0.374348, 1000.91, 0, 0, -87.6, 3, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (66, 957.733, -0.602614, 1001.09, 0, 0, 93.0001, 3, 1);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: socket
# ------------------------------------------------------------

INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (0, 1947.12, 993.837, 992.461, 0, 0, -94.3999, 10, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (1, 2235.47, 1610.16, 1006.19, 0, 0, -88.5, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (2, 2225.38, 1618.9, 1006.18, 0, 0, 90.9, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (3, 2235.64, 1608.69, 1006.18, 0, 0, -92.8, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (4, 2235.57, 1600.08, 1006.19, 0, 0, -89.9, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (5, 2225.39, 1587.8, 1006.18, 0, 0, 94.6, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (6, 2225.23, 1592.56, 1006.18, 0, 0, 88.1, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (7, 2235.47, 1599.75, 1006.19, 0, 0, -88.1999, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (8, 2236.27, 1608.6, 1006.18, 0, 0, 93.3, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (9, 2236.28, 1598.49, 1006.18, 0, 0, 90.4, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (10, 2246.37, 1616.99, 1006.18, 0, 0, -91.6, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (11, 2225.35, 1616.86, 1006.18, 0, 0, 88.2999, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (12, 2246.49, 1619.35, 1006.18, 0, 0, -90.1, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (13, 2246.46, 1614.34, 1006.18, 0, 0, -88.7, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (14, 2247.03, 1588.16, 1006.18, 0, 0, 92.7, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (15, 1946.96, 995.949, 992.461, 0, 0, -87.7, 10, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (16, 2246.98, 1595.2, 1006.18, 0, 0, 89.8, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (17, 2235.63, 1604.24, 1006.19, 0, 0, -88.9999, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (18, 512.318, -80.9137, 998.961, 0, 0, -90.1001, 11, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (19, 1934.28, 994.161, 992.469, 0, 0, 90.5, 10, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (20, 1934.27, 992.175, 992.469, 0, 0, 88.6, 10, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (21, 1951.35, 1025.23, 992.499, 0, 0, 89, 10, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (22, 1925.04, 1051.47, 994.469, 0, 0, 89.7, 10, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (23, 1925.07, 1055.41, 994.469, 0, 0, 87.9999, 10, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (24, 2225.33, 1620.44, 1006.18, 0, 0, 92.6, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (25, 2225.18, 1594.85, 1006.18, 0, 0, 91.1, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (26, 2225.34, 1589.72, 1006.25, 0, 0, 86.8, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (27, 2246.39, 1612.53, 1006.19, 0, 0, -92.9, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (28, 2246.96, 1590.32, 1006.18, 0, 0, 89.7, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (29, 2246.94, 1593.79, 1006.18, 0, 0, 85.2, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (30, 2292.06, 1604.99, 1008.36, 0, 0, -93.1999, 1, 0);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (31, 1924.96, 1029.25, 994.469, 0, 0, 92.7001, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (32, 1924.99, 1031.47, 994.469, 0, 0, 91.6, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (33, 1924.97, 1027, 994.469, 0, 0, 88.2999, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (34, 1924.99, 1024.66, 994.469, 0, 0, 90.4999, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (35, 1925.02, 1009.06, 994.469, 0, 0, 87.1999, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (36, 1925.06, 1011.21, 994.469, 0, 0, 87.8998, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (37, 1925.05, 1013.55, 994.469, 0, 0, 89.5, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (38, 1925.02, 1015.79, 994.479, 0, 0, 88, 10, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (39, 2235.57, 1609.59, 1006.19, 0, 0, -90.8, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (40, 2235.53, 1600.06, 1006.19, 0, 0, -89.7, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (41, 2246.46, 1618.36, 1006.18, 0, 0, -91.4, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (42, 2246.36, 1612.88, 1006.18, 0, 0, -90.8, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (43, 2247.02, 1589.19, 1006.18, 0, 0, 86.2999, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (44, 2247.05, 1595.38, 1006.18, 0, 0, 85.2001, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (45, 2225.29, 1589.07, 1006.18, 0, 0, 91.9, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (47, 2224.68, 1612.68, 1006.18, 0, 0, -85.7, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (48, 2224.54, 1618.62, 1006.18, 0, 0, -84.4, 1, 199);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (49, 2225.36, 1613.26, 1006.18, 0, 0, 91.6, 1, 59);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (50, 1934.06, 995.124, 992.301, 0, 0, 89.5999, 10, 99);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (
    51,
    1934.01,
    991.385,
    992.211,
    0.1,
    -0.8,
    91.3999,
    10,
    99
  );
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (52, -2647.84, 1419.45, 906.363, 0, 0, -49.4, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (53, -2647.08, 1418.55, 906.351, 0, 0, -51, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (54, -2658.14, 1423.77, 906.273, 0, 0, 0, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (55, -2657.13, 1423.78, 906.251, 0, 0, 0, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (56, -2664.17, 1423.8, 906.331, 0, 0, 0, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (57, -2663.36, 1423.8, 906.321, 0, 0, 0, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (58, -2650.8, 1396.94, 906.273, 0, 0, -178.2, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (59, -2651.77, 1396.92, 906.271, 0, 0, -179.9, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (60, -2669.85, 1396.95, 906.461, 0, 0, -178.2, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (61, -2670.82, 1396.94, 906.461, 0, 0, -178.6, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (62, -2660.11, 1398.91, 906.461, 0, 0, -179, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (63, -2661.59, 1398.92, 906.461, 0, 0, 180, 3, 11);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (64, 960.678, 3.80781, 1000.92, 0, 0, 0, 3, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (65, 964.112, -0.374348, 1000.91, 0, 0, -87.6, 3, 1);
INSERT INTO
  `slotmachine` (
    `ID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Interior`,
    `World`
  )
VALUES
  (66, 957.733, -0.602614, 1001.09, 0, 0, 93.0001, 3, 1);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: socket
# ------------------------------------------------------------

INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (0, 360.724, -2042.36, 7.33594, 447.935, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (1, 360.719, -2040.33, 7.33594, 448.461, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (2, 1681.72, 1454.04, 10.2727, 452.01, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (3, 2038.22, -1408.79, 16.6641, 269.175, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (4, 1538.62, -1661.1, 13.0469, 267.139, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (5, 283.793, 1828.84, 7.57565, 445.987, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (6, 1238.78, -2041.45, 59.3679, 447.316, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (7, 79.7126, -1608.65, 11.4315, 355.492, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (8, 225.96, 1865.65, 12.6406, 264.098, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (9, 2423.2, -1246.87, 23.3314, 363.685, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (10, 2424.96, -1246.87, 23.34, 363.79, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (11, 1694.8, -2334.6, 13.0469, 539.373, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (12, 1692.49, -2334.6, 13.0469, 539.373, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (13, 1664.6, -1722.58, 19.9844, 181.864, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (14, 614.623, -1686.1, 15.7365, 444.512, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: speedcameras
# ------------------------------------------------------------

INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (0, 360.724, -2042.36, 7.33594, 447.935, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (1, 360.719, -2040.33, 7.33594, 448.461, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (2, 1681.72, 1454.04, 10.2727, 452.01, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (3, 2038.22, -1408.79, 16.6641, 269.175, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (4, 1538.62, -1661.1, 13.0469, 267.139, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (5, 283.793, 1828.84, 7.57565, 445.987, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (6, 1238.78, -2041.45, 59.3679, 447.316, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (7, 79.7126, -1608.65, 11.4315, 355.492, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (8, 225.96, 1865.65, 12.6406, 264.098, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (9, 2423.2, -1246.87, 23.3314, 363.685, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (10, 2424.96, -1246.87, 23.34, 363.79, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (11, 1694.8, -2334.6, 13.0469, 539.373, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (12, 1692.49, -2334.6, 13.0469, 539.373, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (13, 1664.6, -1722.58, 19.9844, 181.864, 0, 0);
INSERT INTO
  `socket` (
    `SocketID`,
    `SocketX`,
    `SocketY`,
    `SocketZ`,
    `SocketA`,
    `Interior`,
    `World`
  )
VALUES
  (14, 614.623, -1686.1, 15.7365, 444.512, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: speedcameras
# ------------------------------------------------------------

INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (7, 0, 80, 919.133, -1780.69, 13.546, 86.128);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (8, 0, 100, 602.601, -1731.6, 13.665, 260.23);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (9, 0, 80, 1202.93, -952.878, 42.924, 92.662);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (10, 0, 80, 1348.13, -1291.38, 13.471, 357.528);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (11, 0, 80, 1283.18, -1857.7, 13.539, 90.535);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (12, 0, 80, 1036.92, -2253.34, 13.163, 200.258);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (13, 0, 120, 1602.67, -1660.78, 28.66, 190.426);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (14, 0, 80, 2729.9, -1618.78, 13.019, 359.659);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (15, 0, 80, 1702.6, -476.372, 33.373, 189.558);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (16, 0, 120, 2891.57, -1229.08, 10.875, 13.846);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (17, 0, 120, 1799.71, 843.385, 10.632, 90.565);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (18, 0, 120, 1797.85, 2258.77, 5.211, 183.488);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (19, 0, 120, 1217.24, 1846.34, 6.703, 2.303);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (20, 0, 120, 797.38, 684.186, 11.552, 114.684);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (21, 0, 120, -1421.11, 802.92, 47.612, 312.198);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (22, 0, 80, -1904.58, -1365.15, 40.405, 159.366);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (23, 0, 120, -1168.33, -2859.47, 67.718, 270.902);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (24, 0, 80, -127.549, -975.198, 26.154, 224.806);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (25, 0, 80, -214.038, 224.942, 11.995, 155.549);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (26, 0, 80, 406.236, -604.981, 34.797, 157.705);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (27, 0, 120, 2715.86, 1635.3, 6.72, 174.856);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (28, 0, 80, 2139.32, 2010.55, 10.803, 358.685);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: stuffs
# ------------------------------------------------------------

INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (7, 0, 80, 919.133, -1780.69, 13.546, 86.128);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (8, 0, 100, 602.601, -1731.6, 13.665, 260.23);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (9, 0, 80, 1202.93, -952.878, 42.924, 92.662);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (10, 0, 80, 1348.13, -1291.38, 13.471, 357.528);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (11, 0, 80, 1283.18, -1857.7, 13.539, 90.535);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (12, 0, 80, 1036.92, -2253.34, 13.163, 200.258);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (13, 0, 120, 1602.67, -1660.78, 28.66, 190.426);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (14, 0, 80, 2729.9, -1618.78, 13.019, 359.659);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (15, 0, 80, 1702.6, -476.372, 33.373, 189.558);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (16, 0, 120, 2891.57, -1229.08, 10.875, 13.846);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (17, 0, 120, 1799.71, 843.385, 10.632, 90.565);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (18, 0, 120, 1797.85, 2258.77, 5.211, 183.488);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (19, 0, 120, 1217.24, 1846.34, 6.703, 2.303);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (20, 0, 120, 797.38, 684.186, 11.552, 114.684);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (21, 0, 120, -1421.11, 802.92, 47.612, 312.198);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (22, 0, 80, -1904.58, -1365.15, 40.405, 159.366);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (23, 0, 120, -1168.33, -2859.47, 67.718, 270.902);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (24, 0, 80, -127.549, -975.198, 26.154, 224.806);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (25, 0, 80, -214.038, 224.942, 11.995, 155.549);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (26, 0, 80, 406.236, -604.981, 34.797, 157.705);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (27, 0, 120, 2715.86, 1635.3, 6.72, 174.856);
INSERT INTO
  `speedcameras` (
    `speedID`,
    `speedRange`,
    `speedLimit`,
    `speedX`,
    `speedY`,
    `speedZ`,
    `speedAngle`
  )
VALUES
  (28, 0, 80, 2139.32, 2010.55, 10.803, 358.685);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: stuffs
# ------------------------------------------------------------

INSERT INTO
  `stuffs` (
    `ID`,
    `policemoneyvault`,
    `pemerintahmoneyvault`,
    `emsmoneyvault`,
    `bengkelmoneyvault`,
    `restomoneyvault`,
    `gojekmoneyvault`,
    `transmoneyvault`,
    `globaltime_rusun`,
    `ShowroomStock`,
    `CraftingPassword`
  )
VALUES
  (
    0,
    7131510,
    4652665,
    5556720,
    7035744,
    6340673,
    200000,
    95000,
    1781405557,
    106,
    'KANCRAFT'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: tags
# ------------------------------------------------------------

INSERT INTO
  `stuffs` (
    `ID`,
    `policemoneyvault`,
    `pemerintahmoneyvault`,
    `emsmoneyvault`,
    `bengkelmoneyvault`,
    `restomoneyvault`,
    `gojekmoneyvault`,
    `transmoneyvault`,
    `globaltime_rusun`,
    `ShowroomStock`,
    `CraftingPassword`
  )
VALUES
  (
    0,
    7131510,
    4652665,
    5556720,
    7035744,
    6340673,
    200000,
    95000,
    1781405557,
    106,
    'KANCRAFT'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: tags
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: toys
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: toys
# ------------------------------------------------------------

INSERT INTO
  `toys` (
    `Id`,
    `Owner`,
    `Slot0_Model`,
    `Slot0_Bone`,
    `Slot0_Status`,
    `Slot0_XPos`,
    `Slot0_YPos`,
    `Slot0_ZPos`,
    `Slot0_XRot`,
    `Slot0_YRot`,
    `Slot0_ZRot`,
    `Slot0_XScale`,
    `Slot0_YScale`,
    `Slot0_ZScale`,
    `Slot1_Model`,
    `Slot1_Bone`,
    `Slot1_Status`,
    `Slot1_XPos`,
    `Slot1_YPos`,
    `Slot1_ZPos`,
    `Slot1_XRot`,
    `Slot1_YRot`,
    `Slot1_ZRot`,
    `Slot1_XScale`,
    `Slot1_YScale`,
    `Slot1_ZScale`,
    `Slot2_Model`,
    `Slot2_Bone`,
    `Slot2_Status`,
    `Slot2_XPos`,
    `Slot2_YPos`,
    `Slot2_ZPos`,
    `Slot2_XRot`,
    `Slot2_YRot`,
    `Slot2_ZRot`,
    `Slot2_XScale`,
    `Slot2_YScale`,
    `Slot2_ZScale`,
    `Slot3_Model`,
    `Slot3_Bone`,
    `Slot3_Status`,
    `Slot3_XPos`,
    `Slot3_YPos`,
    `Slot3_ZPos`,
    `Slot3_XRot`,
    `Slot3_YRot`,
    `Slot3_ZRot`,
    `Slot3_XScale`,
    `Slot3_YScale`,
    `Slot3_ZScale`
  )
VALUES
  (
    1,
    'Zuqqi_Daneswara',
    18962,
    2,
    1,
    0.178,
    0,
    0,
    0,
    0,
    0,
    1,
    1,
    1,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    11745,
    1,
    1,
    -0.2,
    -0.2,
    0,
    0,
    80,
    -90,
    1,
    1,
    1
  );
INSERT INTO
  `toys` (
    `Id`,
    `Owner`,
    `Slot0_Model`,
    `Slot0_Bone`,
    `Slot0_Status`,
    `Slot0_XPos`,
    `Slot0_YPos`,
    `Slot0_ZPos`,
    `Slot0_XRot`,
    `Slot0_YRot`,
    `Slot0_ZRot`,
    `Slot0_XScale`,
    `Slot0_YScale`,
    `Slot0_ZScale`,
    `Slot1_Model`,
    `Slot1_Bone`,
    `Slot1_Status`,
    `Slot1_XPos`,
    `Slot1_YPos`,
    `Slot1_ZPos`,
    `Slot1_XRot`,
    `Slot1_YRot`,
    `Slot1_ZRot`,
    `Slot1_XScale`,
    `Slot1_YScale`,
    `Slot1_ZScale`,
    `Slot2_Model`,
    `Slot2_Bone`,
    `Slot2_Status`,
    `Slot2_XPos`,
    `Slot2_YPos`,
    `Slot2_ZPos`,
    `Slot2_XRot`,
    `Slot2_YRot`,
    `Slot2_ZRot`,
    `Slot2_XScale`,
    `Slot2_YScale`,
    `Slot2_ZScale`,
    `Slot3_Model`,
    `Slot3_Bone`,
    `Slot3_Status`,
    `Slot3_XPos`,
    `Slot3_YPos`,
    `Slot3_ZPos`,
    `Slot3_XRot`,
    `Slot3_YRot`,
    `Slot3_ZRot`,
    `Slot3_XScale`,
    `Slot3_YScale`,
    `Slot3_ZScale`
  )
VALUES
  (
    2,
    'Zuqqi_Daneswara',
    18962,
    2,
    1,
    0.178,
    0,
    0,
    0,
    0,
    0,
    1,
    1,
    1,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    11745,
    1,
    1,
    -0.2,
    -0.2,
    0,
    0,
    80,
    -90,
    1,
    1,
    1
  );
INSERT INTO
  `toys` (
    `Id`,
    `Owner`,
    `Slot0_Model`,
    `Slot0_Bone`,
    `Slot0_Status`,
    `Slot0_XPos`,
    `Slot0_YPos`,
    `Slot0_ZPos`,
    `Slot0_XRot`,
    `Slot0_YRot`,
    `Slot0_ZRot`,
    `Slot0_XScale`,
    `Slot0_YScale`,
    `Slot0_ZScale`,
    `Slot1_Model`,
    `Slot1_Bone`,
    `Slot1_Status`,
    `Slot1_XPos`,
    `Slot1_YPos`,
    `Slot1_ZPos`,
    `Slot1_XRot`,
    `Slot1_YRot`,
    `Slot1_ZRot`,
    `Slot1_XScale`,
    `Slot1_YScale`,
    `Slot1_ZScale`,
    `Slot2_Model`,
    `Slot2_Bone`,
    `Slot2_Status`,
    `Slot2_XPos`,
    `Slot2_YPos`,
    `Slot2_ZPos`,
    `Slot2_XRot`,
    `Slot2_YRot`,
    `Slot2_ZRot`,
    `Slot2_XScale`,
    `Slot2_YScale`,
    `Slot2_ZScale`,
    `Slot3_Model`,
    `Slot3_Bone`,
    `Slot3_Status`,
    `Slot3_XPos`,
    `Slot3_YPos`,
    `Slot3_ZPos`,
    `Slot3_XRot`,
    `Slot3_YRot`,
    `Slot3_ZRot`,
    `Slot3_XScale`,
    `Slot3_YScale`,
    `Slot3_ZScale`
  )
VALUES
  (
    3,
    'Farel_Hazem',
    0,
    1,
    1,
    0.62,
    0.06,
    0,
    -15,
    -3,
    0,
    0.9,
    1,
    1.18,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: trans_brankas
# ------------------------------------------------------------

INSERT INTO
  `toys` (
    `Id`,
    `Owner`,
    `Slot0_Model`,
    `Slot0_Bone`,
    `Slot0_Status`,
    `Slot0_XPos`,
    `Slot0_YPos`,
    `Slot0_ZPos`,
    `Slot0_XRot`,
    `Slot0_YRot`,
    `Slot0_ZRot`,
    `Slot0_XScale`,
    `Slot0_YScale`,
    `Slot0_ZScale`,
    `Slot1_Model`,
    `Slot1_Bone`,
    `Slot1_Status`,
    `Slot1_XPos`,
    `Slot1_YPos`,
    `Slot1_ZPos`,
    `Slot1_XRot`,
    `Slot1_YRot`,
    `Slot1_ZRot`,
    `Slot1_XScale`,
    `Slot1_YScale`,
    `Slot1_ZScale`,
    `Slot2_Model`,
    `Slot2_Bone`,
    `Slot2_Status`,
    `Slot2_XPos`,
    `Slot2_YPos`,
    `Slot2_ZPos`,
    `Slot2_XRot`,
    `Slot2_YRot`,
    `Slot2_ZRot`,
    `Slot2_XScale`,
    `Slot2_YScale`,
    `Slot2_ZScale`,
    `Slot3_Model`,
    `Slot3_Bone`,
    `Slot3_Status`,
    `Slot3_XPos`,
    `Slot3_YPos`,
    `Slot3_ZPos`,
    `Slot3_XRot`,
    `Slot3_YRot`,
    `Slot3_ZRot`,
    `Slot3_XScale`,
    `Slot3_YScale`,
    `Slot3_ZScale`
  )
VALUES
  (
    1,
    'Zuqqi_Daneswara',
    18962,
    2,
    1,
    0.178,
    0,
    0,
    0,
    0,
    0,
    1,
    1,
    1,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    11745,
    1,
    1,
    -0.2,
    -0.2,
    0,
    0,
    80,
    -90,
    1,
    1,
    1
  );
INSERT INTO
  `toys` (
    `Id`,
    `Owner`,
    `Slot0_Model`,
    `Slot0_Bone`,
    `Slot0_Status`,
    `Slot0_XPos`,
    `Slot0_YPos`,
    `Slot0_ZPos`,
    `Slot0_XRot`,
    `Slot0_YRot`,
    `Slot0_ZRot`,
    `Slot0_XScale`,
    `Slot0_YScale`,
    `Slot0_ZScale`,
    `Slot1_Model`,
    `Slot1_Bone`,
    `Slot1_Status`,
    `Slot1_XPos`,
    `Slot1_YPos`,
    `Slot1_ZPos`,
    `Slot1_XRot`,
    `Slot1_YRot`,
    `Slot1_ZRot`,
    `Slot1_XScale`,
    `Slot1_YScale`,
    `Slot1_ZScale`,
    `Slot2_Model`,
    `Slot2_Bone`,
    `Slot2_Status`,
    `Slot2_XPos`,
    `Slot2_YPos`,
    `Slot2_ZPos`,
    `Slot2_XRot`,
    `Slot2_YRot`,
    `Slot2_ZRot`,
    `Slot2_XScale`,
    `Slot2_YScale`,
    `Slot2_ZScale`,
    `Slot3_Model`,
    `Slot3_Bone`,
    `Slot3_Status`,
    `Slot3_XPos`,
    `Slot3_YPos`,
    `Slot3_ZPos`,
    `Slot3_XRot`,
    `Slot3_YRot`,
    `Slot3_ZRot`,
    `Slot3_XScale`,
    `Slot3_YScale`,
    `Slot3_ZScale`
  )
VALUES
  (
    2,
    'Zuqqi_Daneswara',
    18962,
    2,
    1,
    0.178,
    0,
    0,
    0,
    0,
    0,
    1,
    1,
    1,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    11745,
    1,
    1,
    -0.2,
    -0.2,
    0,
    0,
    80,
    -90,
    1,
    1,
    1
  );
INSERT INTO
  `toys` (
    `Id`,
    `Owner`,
    `Slot0_Model`,
    `Slot0_Bone`,
    `Slot0_Status`,
    `Slot0_XPos`,
    `Slot0_YPos`,
    `Slot0_ZPos`,
    `Slot0_XRot`,
    `Slot0_YRot`,
    `Slot0_ZRot`,
    `Slot0_XScale`,
    `Slot0_YScale`,
    `Slot0_ZScale`,
    `Slot1_Model`,
    `Slot1_Bone`,
    `Slot1_Status`,
    `Slot1_XPos`,
    `Slot1_YPos`,
    `Slot1_ZPos`,
    `Slot1_XRot`,
    `Slot1_YRot`,
    `Slot1_ZRot`,
    `Slot1_XScale`,
    `Slot1_YScale`,
    `Slot1_ZScale`,
    `Slot2_Model`,
    `Slot2_Bone`,
    `Slot2_Status`,
    `Slot2_XPos`,
    `Slot2_YPos`,
    `Slot2_ZPos`,
    `Slot2_XRot`,
    `Slot2_YRot`,
    `Slot2_ZRot`,
    `Slot2_XScale`,
    `Slot2_YScale`,
    `Slot2_ZScale`,
    `Slot3_Model`,
    `Slot3_Bone`,
    `Slot3_Status`,
    `Slot3_XPos`,
    `Slot3_YPos`,
    `Slot3_ZPos`,
    `Slot3_XRot`,
    `Slot3_YRot`,
    `Slot3_ZRot`,
    `Slot3_XScale`,
    `Slot3_YScale`,
    `Slot3_ZScale`
  )
VALUES
  (
    3,
    'Farel_Hazem',
    0,
    1,
    1,
    0.62,
    0.06,
    0,
    -15,
    -3,
    0,
    0.9,
    1,
    1.18,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: trans_brankas
# ------------------------------------------------------------

INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1065, 'Besi', 19809, 2000);
INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1069, 'Tembaga', 11748, 2000);
INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1077, 'Kopi Kenangan', 19835, 300);
INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1078, 'Nasi Goreng', 2355, 300);
INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1082, 'Pure Oil', 3632, 518);
INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1083, 'Bandage', 11736, 12);
INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1084, 'Jerigen', 1650, 20);
INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1085, 'Alprazolam', 1241, 35);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: transferlogs
# ------------------------------------------------------------

INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1065, 'Besi', 19809, 2000);
INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1069, 'Tembaga', 11748, 2000);
INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1077, 'Kopi Kenangan', 19835, 300);
INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1078, 'Nasi Goreng', 2355, 300);
INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1082, 'Pure Oil', 3632, 518);
INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1083, 'Bandage', 11736, 12);
INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1084, 'Jerigen', 1650, 20);
INSERT INTO
  `trans_brankas` (`PID`, `ID`, `Item`, `Model`, `Quantity`)
VALUES
  (0, 1085, 'Alprazolam', 1241, 35);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: transferlogs
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: trash
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: trash
# ------------------------------------------------------------

INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (74, 1300, 0, 0, 0, 1022.41, 1680.57, -83.7005, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (73, 1300, 0, 0, 0, 122.765, 1930.57, 18.5294, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (72, 1300, 0, 0, 0, 1266.24, -1295.34, 1060.49, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (71, 1344, 0, 0, 0, 1542.98, -1664.92, 13.2653, 0, 0, -89.3);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (70, 1300, 0, 0, 0, -2413.03, 505.211, 29.4381, 0, 0, 23.2);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    69,
    1300,
    0,
    0,
    0,
    1181.13,
    -1333.31,
    12.9317,
    -0.199998,
    -0.3,
    -92.5
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (68, 1300, 0, 0, 0, 328.082, 1836.07, 7.1074, 0, 0, 90);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (67, 1227, 0, 0, 0, -2172.44, 701.944, 53.5906, 0, 0, -90);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    66,
    1300,
    0,
    0,
    0,
    2497.54,
    -1687.9,
    12.8406,
    -0.900001,
    0,
    9.6
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (65, 1227, 0, 0, 0, 51.2451, 1225.47, 18.7604, 0, 0, -90);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (64, 1227, 0, 0, 0, 418.109, -1320.27, 14.7344, 0, 0, -60);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (63, 1300, 0, 0, 0, 1303.58, -1868.12, 13.0069, 0, 0, -88.7);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (62, 1300, 0, 0, 0, 2235.86, -1150.18, 25.1969, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (61, 1300, 0, 0, 0, 2173.37, -1786.83, 12.9117, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (60, 1300, 0, 0, 0, 2117.79, -1910.71, 12.9828, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (59, 1300, 0, 0, 0, 1928.94, -1785.53, 12.9028, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (58, 1300, 0, 0, 0, 595.985, -1497.3, 14.5432, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (57, 1300, 0, 0, 0, -82.8607, -1183.88, 1.12, 0, 0, -24.1);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (56, 1300, 0, 0, 0, 2793.48, -1080.61, 30.0987, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (55, 1300, 0, 0, 0, 2402.18, -1377.67, 23.6895, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (54, 1300, 0, 0, 0, 1684.2, -1093.04, 23.4362, 0, 0, 45.9);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (53, 1300, 0, 0, 0, 1091.78, -1223.18, 15.1903, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (52, 1300, 0, 0, 0, 651.122, -1873.01, 4.84093, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    49,
    1300,
    -65,
    0,
    0,
    360.844,
    -2023.68,
    7.17594,
    0,
    0,
    -90.3001
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (50, 1300, 0, 0, 0, 153.413, -1967.22, 3.11344, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    51,
    1300,
    230,
    0,
    0,
    687.427,
    839.071,
    -43.4648,
    -2.8,
    0,
    -123.6
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    48,
    1300,
    0,
    0,
    0,
    -1570.83,
    -2726.34,
    48.0869,
    0,
    0,
    -33.7
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (47, 1300, 0, 0, 0, -2197, -2269.39, 30.015, 0, 0, 140.1);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (46, 1227, 0, 0, 0, -2118, -2476.14, 30.465, 0, 0, -131);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    45,
    1227,
    0,
    0,
    0,
    -566.135,
    -2361.63,
    28.2135,
    0,
    0,
    -124.3
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (44, 1300, 0, 0, 0, -382.649, -1448.27, 25.1666, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (43, 1300, 0, 0, 0, -438.361, -60.1532, 58.2541, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (42, 1300, 0, 0, 0, 35.7934, -287.336, 1.46584, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (41, 1300, 0, 0, 0, -57.727, 106.041, 2.46719, 0, 0, -36.9);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (40, 1300, 0, 0, 0, 256.317, -62.532, 0.958125, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (39, 1300, 0, 0, 0, 1391.79, 290.64, 18.9569, 0, 0, -21.9);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (38, 1300, 0, 0, 0, 2584.86, 51.0834, 25.8961, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (37, 1300, 0, 0, 0, 2355.68, -88.5847, 25.9044, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (36, 1300, 0, 0, 0, 2291.14, 2774.5, 10.0803, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (35, 1300, 0, 0, 0, 2188.25, 1805.19, 10.35, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (34, 1300, 0, 0, 0, 2296.72, 946.726, 10.2003, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (33, 1300, 0, 0, 0, 1676.47, 1301.99, 10.3703, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (32, 1300, 0, 10, 0, 2480.91, 1679.99, -24.7164, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    31,
    1227,
    0,
    10,
    0,
    2549.84,
    1662.07,
    -14.6435,
    0,
    0,
    -84.3998
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (30, 1227, 0, 0, 0, 313.466, 1144.03, 8.45481, 0, 0, 2.9);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (29, 1227, 0, 0, 0, 483.153, 1284.14, 9.12541, 0, 0, -25.1);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    28,
    1300,
    0,
    0,
    0,
    638.966,
    1679.1,
    6.53218,
    0,
    0,
    -51.4999
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    27,
    1227,
    0,
    0,
    0,
    490.675,
    1522.26,
    0.901486,
    0,
    0,
    92.7999
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (26, 1227, 0, 0, 0, 287.851, 1381.74, 10.4359, 0, 0, -89.5);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (25, 1227, 0, 0, 0, 2.40381, 1363.1, 9.0371, 0, 0, -88.1);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (24, 1227, 0, 0, 0, -358.239, 1149.25, 19.563, 0, 0, 179.2);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (23, 1300, 0, 0, 0, -2865.35, 508.788, 4.25405, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (22, 1300, 0, 0, 0, -2621.71, 1359.44, 6.4162, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (21, 1300, 0, 0, 0, -2448.72, 755.467, 34.5419, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (20, 1227, 0, 0, 0, -1731.14, 82.0497, 3.40956, 0, 0, 48.2);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    19,
    1227,
    0,
    0,
    0,
    2190.05,
    -2280.47,
    13.4155,
    0,
    0,
    -136.4
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (18, 1227, 0, 0, 0, -2329.89, 995.857, 50.7753, 0, 0, 91.4);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (10, 1300, 0, 0, 0, 670.696, -623.523, 15.6759, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (74, 1300, 0, 0, 0, 1022.41, 1680.57, -83.7005, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (16, 1300, 0, 0, 0, 871.374, -1216.22, 16.2765, 0, 0, -92.2);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (15, 1300, 0, 0, 0, -2022.86, 475.724, 34.5919, 0, 0, 89.5);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    14,
    1227,
    0,
    0,
    0,
    1936.31,
    172.562,
    37.1419,
    1,
    -0.1,
    -107.9
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (13, 1227, 0, 0, 0, 41.0016, 1138.8, 19.5931, 0, 0, -179.4);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (7, 1300, 0, 0, 0, 1661.53, -1692.46, 19.8871, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (11, 1300, 0, 0, 0, 1533.65, 8.6514, 23.337, 0, 0, -78.3);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (17, 1300, 0, 0, 0, 2730.88, -2448.45, 13.055, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (9, 1300, 0, 0, 0, 852.36, -2014.64, 12.3172, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (8, 1300, 0, 0, 0, 375.857, -2067.29, 7.24593, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    12,
    1227,
    0,
    0,
    0,
    -52.2606,
    -229.365,
    5.27493,
    -0.8,
    0,
    -178.1
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (6, 1300, 0, 0, 0, 1304.75, -901.234, 38.9282, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    5,
    1227,
    0,
    0,
    0,
    2867.12,
    -2013.37,
    11.0215,
    1.7,
    -0.400001,
    -90.4
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (4, 1300, 0, 0, 0, 1286.66, 749.036, 10.2903, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (3, 1227, 0, 0, 0, 2404.88, -1241.81, 23.6624, 0, 0, 88.4);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    2,
    1227,
    300,
    0,
    0,
    1239.47,
    -2032.53,
    59.8014,
    -0.800001,
    0,
    91.5001
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    1,
    1227,
    0,
    0,
    0,
    1479.95,
    -2181.31,
    13.4765,
    1.8,
    0.6,
    89.9
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (0, 1300, 300, 0, 0, 1676.62, -2309.69, 12.9424, 0, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: tweetlogs
# ------------------------------------------------------------

INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (73, 1300, 0, 0, 0, 122.765, 1930.57, 18.5294, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (72, 1300, 0, 0, 0, 1266.24, -1295.34, 1060.49, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (71, 1344, 0, 0, 0, 1542.98, -1664.92, 13.2653, 0, 0, -89.3);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (70, 1300, 0, 0, 0, -2413.03, 505.211, 29.4381, 0, 0, 23.2);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    69,
    1300,
    0,
    0,
    0,
    1181.13,
    -1333.31,
    12.9317,
    -0.199998,
    -0.3,
    -92.5
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (68, 1300, 0, 0, 0, 328.082, 1836.07, 7.1074, 0, 0, 90);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (67, 1227, 0, 0, 0, -2172.44, 701.944, 53.5906, 0, 0, -90);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    66,
    1300,
    0,
    0,
    0,
    2497.54,
    -1687.9,
    12.8406,
    -0.900001,
    0,
    9.6
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (65, 1227, 0, 0, 0, 51.2451, 1225.47, 18.7604, 0, 0, -90);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (64, 1227, 0, 0, 0, 418.109, -1320.27, 14.7344, 0, 0, -60);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (63, 1300, 0, 0, 0, 1303.58, -1868.12, 13.0069, 0, 0, -88.7);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (62, 1300, 0, 0, 0, 2235.86, -1150.18, 25.1969, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (61, 1300, 0, 0, 0, 2173.37, -1786.83, 12.9117, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (60, 1300, 0, 0, 0, 2117.79, -1910.71, 12.9828, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (59, 1300, 0, 0, 0, 1928.94, -1785.53, 12.9028, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (58, 1300, 0, 0, 0, 595.985, -1497.3, 14.5432, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (57, 1300, 0, 0, 0, -82.8607, -1183.88, 1.12, 0, 0, -24.1);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (56, 1300, 0, 0, 0, 2793.48, -1080.61, 30.0987, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (55, 1300, 0, 0, 0, 2402.18, -1377.67, 23.6895, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (54, 1300, 0, 0, 0, 1684.2, -1093.04, 23.4362, 0, 0, 45.9);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (53, 1300, 0, 0, 0, 1091.78, -1223.18, 15.1903, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (52, 1300, 0, 0, 0, 651.122, -1873.01, 4.84093, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    49,
    1300,
    -65,
    0,
    0,
    360.844,
    -2023.68,
    7.17594,
    0,
    0,
    -90.3001
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (50, 1300, 0, 0, 0, 153.413, -1967.22, 3.11344, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    51,
    1300,
    230,
    0,
    0,
    687.427,
    839.071,
    -43.4648,
    -2.8,
    0,
    -123.6
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    48,
    1300,
    0,
    0,
    0,
    -1570.83,
    -2726.34,
    48.0869,
    0,
    0,
    -33.7
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (47, 1300, 0, 0, 0, -2197, -2269.39, 30.015, 0, 0, 140.1);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (46, 1227, 0, 0, 0, -2118, -2476.14, 30.465, 0, 0, -131);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    45,
    1227,
    0,
    0,
    0,
    -566.135,
    -2361.63,
    28.2135,
    0,
    0,
    -124.3
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (44, 1300, 0, 0, 0, -382.649, -1448.27, 25.1666, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (43, 1300, 0, 0, 0, -438.361, -60.1532, 58.2541, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (42, 1300, 0, 0, 0, 35.7934, -287.336, 1.46584, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (41, 1300, 0, 0, 0, -57.727, 106.041, 2.46719, 0, 0, -36.9);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (40, 1300, 0, 0, 0, 256.317, -62.532, 0.958125, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (39, 1300, 0, 0, 0, 1391.79, 290.64, 18.9569, 0, 0, -21.9);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (38, 1300, 0, 0, 0, 2584.86, 51.0834, 25.8961, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (37, 1300, 0, 0, 0, 2355.68, -88.5847, 25.9044, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (36, 1300, 0, 0, 0, 2291.14, 2774.5, 10.0803, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (35, 1300, 0, 0, 0, 2188.25, 1805.19, 10.35, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (34, 1300, 0, 0, 0, 2296.72, 946.726, 10.2003, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (33, 1300, 0, 0, 0, 1676.47, 1301.99, 10.3703, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (32, 1300, 0, 10, 0, 2480.91, 1679.99, -24.7164, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    31,
    1227,
    0,
    10,
    0,
    2549.84,
    1662.07,
    -14.6435,
    0,
    0,
    -84.3998
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (30, 1227, 0, 0, 0, 313.466, 1144.03, 8.45481, 0, 0, 2.9);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (29, 1227, 0, 0, 0, 483.153, 1284.14, 9.12541, 0, 0, -25.1);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    28,
    1300,
    0,
    0,
    0,
    638.966,
    1679.1,
    6.53218,
    0,
    0,
    -51.4999
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    27,
    1227,
    0,
    0,
    0,
    490.675,
    1522.26,
    0.901486,
    0,
    0,
    92.7999
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (26, 1227, 0, 0, 0, 287.851, 1381.74, 10.4359, 0, 0, -89.5);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (25, 1227, 0, 0, 0, 2.40381, 1363.1, 9.0371, 0, 0, -88.1);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (24, 1227, 0, 0, 0, -358.239, 1149.25, 19.563, 0, 0, 179.2);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (23, 1300, 0, 0, 0, -2865.35, 508.788, 4.25405, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (22, 1300, 0, 0, 0, -2621.71, 1359.44, 6.4162, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (21, 1300, 0, 0, 0, -2448.72, 755.467, 34.5419, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (20, 1227, 0, 0, 0, -1731.14, 82.0497, 3.40956, 0, 0, 48.2);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    19,
    1227,
    0,
    0,
    0,
    2190.05,
    -2280.47,
    13.4155,
    0,
    0,
    -136.4
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (18, 1227, 0, 0, 0, -2329.89, 995.857, 50.7753, 0, 0, 91.4);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (10, 1300, 0, 0, 0, 670.696, -623.523, 15.6759, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (16, 1300, 0, 0, 0, 871.374, -1216.22, 16.2765, 0, 0, -92.2);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (15, 1300, 0, 0, 0, -2022.86, 475.724, 34.5919, 0, 0, 89.5);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    14,
    1227,
    0,
    0,
    0,
    1936.31,
    172.562,
    37.1419,
    1,
    -0.1,
    -107.9
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (13, 1227, 0, 0, 0, 41.0016, 1138.8, 19.5931, 0, 0, -179.4);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (7, 1300, 0, 0, 0, 1661.53, -1692.46, 19.8871, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (11, 1300, 0, 0, 0, 1533.65, 8.6514, 23.337, 0, 0, -78.3);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (17, 1300, 0, 0, 0, 2730.88, -2448.45, 13.055, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (9, 1300, 0, 0, 0, 852.36, -2014.64, 12.3172, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (8, 1300, 0, 0, 0, 375.857, -2067.29, 7.24593, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    12,
    1227,
    0,
    0,
    0,
    -52.2606,
    -229.365,
    5.27493,
    -0.8,
    0,
    -178.1
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (6, 1300, 0, 0, 0, 1304.75, -901.234, 38.9282, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    5,
    1227,
    0,
    0,
    0,
    2867.12,
    -2013.37,
    11.0215,
    1.7,
    -0.400001,
    -90.4
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (4, 1300, 0, 0, 0, 1286.66, 749.036, 10.2903, 0, 0, 0);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (3, 1227, 0, 0, 0, 2404.88, -1241.81, 23.6624, 0, 0, 88.4);
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    2,
    1227,
    300,
    0,
    0,
    1239.47,
    -2032.53,
    59.8014,
    -0.800001,
    0,
    91.5001
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (
    1,
    1227,
    0,
    0,
    0,
    1479.95,
    -2181.31,
    13.4765,
    1.8,
    0.6,
    89.9
  );
INSERT INTO
  `trash` (
    `ID`,
    `Model`,
    `Cooldown`,
    `Interior`,
    `World`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`
  )
VALUES
  (0, 1300, 300, 0, 0, 1676.62, -2309.69, 12.9424, 0, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: tweetlogs
# ------------------------------------------------------------

INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    'tes',
    '2025-01-31 04:11:56'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    'eoyyy',
    '2025-01-31 20:14:44'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    'ror',
    '2025-02-05 11:39:46'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    'tess',
    '2025-02-05 12:29:21'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    'tes',
    '2026-05-06 15:50:55'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jajing_Wokok',
    '2feb',
    'Roar',
    '2026-05-06 17:59:57'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jajing_Wokok',
    '2feb',
    'Alpha tes GURP',
    '2026-05-06 18:00:10'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    'halo',
    '2026-05-06 21:57:21'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    'halo',
    '2026-05-06 21:57:42'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    'halo',
    '2026-05-06 21:59:11'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  ('Jing_Kontol', 'RIKI', 'tes', '2026-05-06 21:59:28');
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    'TES',
    '2026-05-06 22:50:16'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    'KONTOL',
    '2026-05-06 22:50:28'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    'KONTOL',
    '2026-05-06 22:51:08'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    'cek',
    '2026-05-06 22:51:26'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    'dahdua',
    '2026-05-06 23:23:27'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    'ada',
    '2026-05-06 23:56:16'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    'selamat pagi',
    '2026-05-07 08:49:40'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: tweets
# ------------------------------------------------------------

INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    'tes',
    '2025-01-31 04:11:56'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    'eoyyy',
    '2025-01-31 20:14:44'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Zuqqi_Daneswara',
    'ahmazuqi',
    'ror',
    '2025-02-05 11:39:46'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Farel_Hazem',
    'Farel',
    'tess',
    '2025-02-05 12:29:21'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    'tes',
    '2026-05-06 15:50:55'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jajing_Wokok',
    '2feb',
    'Roar',
    '2026-05-06 17:59:57'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jajing_Wokok',
    '2feb',
    'Alpha tes GURP',
    '2026-05-06 18:00:10'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    'halo',
    '2026-05-06 21:57:21'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    'halo',
    '2026-05-06 21:57:42'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    'halo',
    '2026-05-06 21:59:11'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  ('Jing_Kontol', 'RIKI', 'tes', '2026-05-06 21:59:28');
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    'TES',
    '2026-05-06 22:50:16'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    'KONTOL',
    '2026-05-06 22:50:28'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    'KONTOL',
    '2026-05-06 22:51:08'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    'cek',
    '2026-05-06 22:51:26'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    'dahdua',
    '2026-05-06 23:23:27'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Ryuxa_Korpse',
    '2feb',
    'ada',
    '2026-05-06 23:56:16'
  );
INSERT INTO
  `tweetlogs` (`Name`, `UCP`, `Text`, `Time`)
VALUES
  (
    'Jing_Kontol',
    'RIKI',
    'selamat pagi',
    '2026-05-07 08:49:40'
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: tweets
# ------------------------------------------------------------

INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, 'ahmazuqi', '2025/01/31 04:11:56', 'tes');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, 'ahmazuqi', '2025/01/31 20:14:44', 'eoyyy');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, 'ahmazuqi', '2025/02/05 18:39:46', 'ror');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, 'FarelGanteng', '2025/02/05 19:29:21', 'tess');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '2feb', '2026/05/06 15:50:55', 'tes');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 10:59:57', 'Roar');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 11:00:10', 'Alpha tes GURP');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 14:57:21', 'halo');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 14:57:42', 'halo');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 14:59:11', 'halo');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 14:59:28', 'tes');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '2feb', '2026/05/06 15:50:16', 'TES');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 15:50:28', 'KONTOL');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 15:51:08', 'KONTOL');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '2feb', '2026/05/06 15:51:26', 'cek');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '2feb', '2026/05/06 23:23:27', 'dahdua');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '2feb', '2026/05/06 23:56:17', 'ada');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/07 01:49:40', 'selamat pagi');

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: uranium
# ------------------------------------------------------------

INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, 'ahmazuqi', '2025/01/31 04:11:56', 'tes');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, 'ahmazuqi', '2025/01/31 20:14:44', 'eoyyy');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, 'ahmazuqi', '2025/02/05 18:39:46', 'ror');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, 'FarelGanteng', '2025/02/05 19:29:21', 'tess');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '2feb', '2026/05/06 15:50:55', 'tes');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 10:59:57', 'Roar');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 11:00:10', 'Alpha tes GURP');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 14:57:21', 'halo');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 14:57:42', 'halo');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 14:59:11', 'halo');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 14:59:28', 'tes');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '2feb', '2026/05/06 15:50:16', 'TES');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 15:50:28', 'KONTOL');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/06 15:51:08', 'KONTOL');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '2feb', '2026/05/06 15:51:26', 'cek');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '2feb', '2026/05/06 23:23:27', 'dahdua');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '2feb', '2026/05/06 23:56:17', 'ada');
INSERT INTO
  `tweets` (`ID`, `TwitterFrom`, `TwitterDate`, `TwitterText`)
VALUES
  (1, '', '2026/05/07 01:49:40', 'selamat pagi');

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: uranium
# ------------------------------------------------------------

INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (0, -1120.46, -1627.58, 75.854, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (1, -1120.49, -1625.2, 75.8339, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (2, -1120.54, -1623.82, 75.8439, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (3, -1120.5, -1614.65, 75.8539, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (4, -1120.52, -1621.84, 75.864, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (5, -1120.51, -1619.11, 75.8539, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (6, -1120.54, -1616.88, 75.8639, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (7, -1117.47, -1614.56, 75.804, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (8, -1114.75, -1614.59, 75.7972, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (9, -1112.23, -1615.1, 75.7972, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (10, -1109.43, -1615.23, 75.8372, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (11, -1106.52, -1615.13, 75.8772, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (12, -1103.66, -1614.94, 75.8572, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (13, -1100.62, -1614.58, 75.8372, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (14, -1098.12, -1614.67, 75.8272, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (15, -1097.8, -1627.62, 75.8372, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (16, -1100.65, -1627.45, 75.8372, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (17, -1103.78, -1627.42, 75.8772, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (18, -1106.81, -1627.54, 75.8272, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (19, -1110.06, -1627.65, 75.8239, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (20, -1113.31, -1627.6, 75.8439, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (21, -1116.19, -1627.55, 75.8339, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (22, -1118.83, -1627.58, 75.8439, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (23, -1120.42, -1619.32, 75.7439, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (24, -1116.86, -1639.9, 75.8072, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (25, -1116.79, -1637.9, 75.7572, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (26, -1116.83, -1635.84, 75.8372, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (27, -1114.16, -1634.67, 75.8472, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (28, -1111.7, -1634.46, 75.8272, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (29, -1108.71, -1634.39, 75.8072, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (30, -1105.89, -1634.5, 75.8972, 0, 0, 0, 0, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: vehicle_bagasi
# ------------------------------------------------------------

INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (0, -1120.46, -1627.58, 75.854, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (1, -1120.49, -1625.2, 75.8339, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (2, -1120.54, -1623.82, 75.8439, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (3, -1120.5, -1614.65, 75.8539, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (4, -1120.52, -1621.84, 75.864, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (5, -1120.51, -1619.11, 75.8539, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (6, -1120.54, -1616.88, 75.8639, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (7, -1117.47, -1614.56, 75.804, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (8, -1114.75, -1614.59, 75.7972, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (9, -1112.23, -1615.1, 75.7972, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (10, -1109.43, -1615.23, 75.8372, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (11, -1106.52, -1615.13, 75.8772, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (12, -1103.66, -1614.94, 75.8572, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (13, -1100.62, -1614.58, 75.8372, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (14, -1098.12, -1614.67, 75.8272, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (15, -1097.8, -1627.62, 75.8372, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (16, -1100.65, -1627.45, 75.8372, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (17, -1103.78, -1627.42, 75.8772, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (18, -1106.81, -1627.54, 75.8272, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (19, -1110.06, -1627.65, 75.8239, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (20, -1113.31, -1627.6, 75.8439, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (21, -1116.19, -1627.55, 75.8339, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (22, -1118.83, -1627.58, 75.8439, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (23, -1120.42, -1619.32, 75.7439, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (24, -1116.86, -1639.9, 75.8072, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (25, -1116.79, -1637.9, 75.7572, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (26, -1116.83, -1635.84, 75.8372, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (27, -1114.16, -1634.67, 75.8472, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (28, -1111.7, -1634.46, 75.8272, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (29, -1108.71, -1634.39, 75.8072, 0, 0, 0, 0, 0, 0);
INSERT INTO
  `uranium` (
    `ID`,
    `UraniumX`,
    `UraniumY`,
    `UraniumZ`,
    `UraniumRX`,
    `UraniumRY`,
    `UraniumRZ`,
    `Interior`,
    `World`,
    `Timer`
  )
VALUES
  (30, -1105.89, -1634.5, 75.8972, 0, 0, 0, 0, 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: vehicle_bagasi
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: vehicle_object
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: vehicle_object
# ------------------------------------------------------------

INSERT INTO
  `vehicle_object` (
    `id`,
    `model`,
    `toggle`,
    `color`,
    `vehicle`,
    `type`,
    `x`,
    `y`,
    `z`,
    `rx`,
    `ry`,
    `rz`,
    `text`,
    `font`,
    `fontcolor`,
    `fontsize`
  )
VALUES
  (
    1,
    1001,
    0,
    '6',
    6,
    1,
    0,
    -2.39941,
    0.300001,
    0,
    0,
    0,
    '',
    '',
    0,
    0
  );
INSERT INTO
  `vehicle_object` (
    `id`,
    `model`,
    `toggle`,
    `color`,
    `vehicle`,
    `type`,
    `x`,
    `y`,
    `z`,
    `rx`,
    `ry`,
    `rz`,
    `text`,
    `font`,
    `fontcolor`,
    `fontsize`
  )
VALUES
  (3, 19284, 0, '0', 6, 3, 0, 0, 0, 0, 0, 0, '', '', 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: voucher
# ------------------------------------------------------------

INSERT INTO
  `vehicle_object` (
    `id`,
    `model`,
    `toggle`,
    `color`,
    `vehicle`,
    `type`,
    `x`,
    `y`,
    `z`,
    `rx`,
    `ry`,
    `rz`,
    `text`,
    `font`,
    `fontcolor`,
    `fontsize`
  )
VALUES
  (
    1,
    1001,
    0,
    '6',
    6,
    1,
    0,
    -2.39941,
    0.300001,
    0,
    0,
    0,
    '',
    '',
    0,
    0
  );
INSERT INTO
  `vehicle_object` (
    `id`,
    `model`,
    `toggle`,
    `color`,
    `vehicle`,
    `type`,
    `x`,
    `y`,
    `z`,
    `rx`,
    `ry`,
    `rz`,
    `text`,
    `font`,
    `fontcolor`,
    `fontsize`
  )
VALUES
  (3, 19284, 0, '0', 6, 3, 0, 0, 0, 0, 0, 0, '', '', 0, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: voucher
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: warninglogs
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: warninglogs
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: warrants
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: warrants
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: warung
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: warung
# ------------------------------------------------------------

INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (0, 1741.46, -2534.35, 13.5978, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (4, 25.1696, -274.063, 2.47818, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (7, 1293.59, -1874.64, 13.674, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (9, 664.927, -614.051, 16.394, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (10, 843.896, -1211.57, 16.9935, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (8, 1741.39, -2489.82, 13.6069, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (11, 2113.63, -1919.68, 13.5996, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (12, 251.845, -56.2792, 1.57031, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (5, -2204.56, -2258.13, 30.7981, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (13, -2352.19, 998.087, 51.0181, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (15, 42.3407, 1134.66, 19.7781, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (16, 2572.13, 55.1499, 26.6481, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (17, -2625.96, 1346.3, 7.16428, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (18, 2300.75, 959.276, 10.9281, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (0, 1741.46, -2534.35, 13.5978, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (4, 25.1696, -274.063, 2.47818, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (7, 1293.59, -1874.64, 13.674, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (9, 664.927, -614.051, 16.394, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (10, 843.896, -1211.57, 16.9935, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (8, 1741.39, -2489.82, 13.6069, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (11, 2113.63, -1919.68, 13.5996, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (12, 251.845, -56.2792, 1.57031, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (5, -2204.56, -2258.13, 30.7981, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (13, -2352.19, 998.087, 51.0181, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (15, 42.3407, 1134.66, 19.7781, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (16, 2572.13, 55.1499, 26.6481, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (17, -2625.96, 1346.3, 7.16428, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (18, 2300.75, 959.276, 10.9281, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (19, -2031.73, 479.039, 35.2981, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (1, 1310.21, -895.676, 39.6281, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (2, 2409.3, -1387.46, 24.4943, 0, 0, 2);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (3, 1745.5, -2516.78, 20.2869, 0, 0, 2);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (6, 2529.17, -1517.24, 24.0181, 0, 0, 1);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: weapon_factions
# ------------------------------------------------------------

INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (0, 1741.46, -2534.35, 13.5978, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (4, 25.1696, -274.063, 2.47818, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (7, 1293.59, -1874.64, 13.674, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (9, 664.927, -614.051, 16.394, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (10, 843.896, -1211.57, 16.9935, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (8, 1741.39, -2489.82, 13.6069, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (11, 2113.63, -1919.68, 13.5996, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (12, 251.845, -56.2792, 1.57031, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (5, -2204.56, -2258.13, 30.7981, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (13, -2352.19, 998.087, 51.0181, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (15, 42.3407, 1134.66, 19.7781, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (16, 2572.13, 55.1499, 26.6481, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (17, -2625.96, 1346.3, 7.16428, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (18, 2300.75, 959.276, 10.9281, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (0, 1741.46, -2534.35, 13.5978, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (4, 25.1696, -274.063, 2.47818, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (7, 1293.59, -1874.64, 13.674, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (9, 664.927, -614.051, 16.394, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (10, 843.896, -1211.57, 16.9935, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (8, 1741.39, -2489.82, 13.6069, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (11, 2113.63, -1919.68, 13.5996, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (12, 251.845, -56.2792, 1.57031, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (5, -2204.56, -2258.13, 30.7981, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (13, -2352.19, 998.087, 51.0181, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (15, 42.3407, 1134.66, 19.7781, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (16, 2572.13, 55.1499, 26.6481, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (17, -2625.96, 1346.3, 7.16428, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (18, 2300.75, 959.276, 10.9281, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (19, -2031.73, 479.039, 35.2981, 0, 0, 3);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (1, 1310.21, -895.676, 39.6281, 0, 0, 1);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (2, 2409.3, -1387.46, 24.4943, 0, 0, 2);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (3, 1745.5, -2516.78, 20.2869, 0, 0, 2);
INSERT INTO
  `warung` (
    `ShopID`,
    `ShopX`,
    `ShopY`,
    `ShopZ`,
    `ShopInterior`,
    `ShopWorld`,
    `ShopType`
  )
VALUES
  (6, 2529.17, -1517.24, 24.0181, 0, 0, 1);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: weapon_factions
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: weaponsettings
# ------------------------------------------------------------


# ------------------------------------------------------------
# DATA DUMP FOR TABLE: weaponsettings
# ------------------------------------------------------------

INSERT INTO
  `weaponsettings` (
    `Owner`,
    `WeaponID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Bone`,
    `Hidden`
  )
VALUES
  (6, 24, -0.116, -0.011, -0.212, 90, 184.5, 0, 1, 0);
INSERT INTO
  `weaponsettings` (
    `Owner`,
    `WeaponID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Bone`,
    `Hidden`
  )
VALUES
  (6, 30, -0.116, -0.111, 0.088, 0, 44.5, 0, 1, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: weeds
# ------------------------------------------------------------

INSERT INTO
  `weaponsettings` (
    `Owner`,
    `WeaponID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Bone`,
    `Hidden`
  )
VALUES
  (6, 24, -0.116, -0.011, -0.212, 90, 184.5, 0, 1, 0);
INSERT INTO
  `weaponsettings` (
    `Owner`,
    `WeaponID`,
    `PosX`,
    `PosY`,
    `PosZ`,
    `RotX`,
    `RotY`,
    `RotZ`,
    `Bone`,
    `Hidden`
  )
VALUES
  (6, 30, -0.116, -0.111, 0.088, 0, 44.5, 0, 1, 0);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: weeds
# ------------------------------------------------------------

INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (15043, 3, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (34424, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (41585, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (42052, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (49612, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (52817, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (52818, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (52819, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (54556, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (74689, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85271, 2, 0, -304.362, -1346.11, 8.23365);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85272, 2, 0, -306.355, -1348.71, 8.43384);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85298, 2, 0, -295.363, -1352.94, 8.04112);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85299, 2, 0, -299.199, -1352.72, 8.09745);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85325, 3, 0, -320.248, -1402.7, 13.617);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85326, 3, 0, -317.677, -1402.6, 13.608);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85327, 3, 0, -314.413, -1402.35, 13.586);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85328, 3, 0, -312.204, -1402.26, 13.578);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85329, 3, 0, -309.857, -1402.13, 13.5666);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85330, 3, 0, -306.943, -1402.03, 13.5584);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85331, 3, 0, -298.55, -1406.45, 13.3195);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85332, 3, 0, -302.096, -1406.9, 13.7381);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85333, 3, 0, -305.109, -1406.86, 13.8341);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85334, 3, 0, -309.178, -1406.79, 13.8373);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85335, 3, 0, -312.016, -1406.84, 13.8434);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85336, 3, 0, -316.396, -1406.67, 13.8429);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85337, 3, 0, -321.79, -1406.53, 13.8452);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85338, 3, 0, -319.45, -1406.95, 13.8591);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85339, 3, 0, -319.303, -1408.92, 13.9396);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85340, 3, 0, -312.541, -1409.21, 13.9417);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85341, 3, 0, -316.514, -1409.01, 13.9393);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85342, 3, 0, -322.133, -1409.14, 13.9529);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85343, 2, 0, -302.151, -1409.2, 13.813);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85344, 3, 0, -324.019, -1412.88, 14.1101);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85345, 3, 0, -323.851, -1414.38, 14.195);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85346, 3, 0, -320.771, -1414.34, 14.1651);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: whatsapp_chats
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (15043, 3, 0, 0, 0, 0);
# ------------------------------------------------------------

INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (34424, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (41585, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (42052, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (49612, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (52817, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (52818, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (52819, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (54556, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (74689, 0, 0, 0, 0, 0);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85271, 2, 0, -304.362, -1346.11, 8.23365);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85272, 2, 0, -306.355, -1348.71, 8.43384);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85298, 2, 0, -295.363, -1352.94, 8.04112);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85299, 2, 0, -299.199, -1352.72, 8.09745);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85325, 3, 0, -320.248, -1402.7, 13.617);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85326, 3, 0, -317.677, -1402.6, 13.608);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85327, 3, 0, -314.413, -1402.35, 13.586);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85328, 3, 0, -312.204, -1402.26, 13.578);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85329, 3, 0, -309.857, -1402.13, 13.5666);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85330, 3, 0, -306.943, -1402.03, 13.5584);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85331, 3, 0, -298.55, -1406.45, 13.3195);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85332, 3, 0, -302.096, -1406.9, 13.7381);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85333, 3, 0, -305.109, -1406.86, 13.8341);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85334, 3, 0, -309.178, -1406.79, 13.8373);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85335, 3, 0, -312.016, -1406.84, 13.8434);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85336, 3, 0, -316.396, -1406.67, 13.8429);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85337, 3, 0, -321.79, -1406.53, 13.8452);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85338, 3, 0, -319.45, -1406.95, 13.8591);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85339, 3, 0, -319.303, -1408.92, 13.9396);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85340, 3, 0, -312.541, -1409.21, 13.9417);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85341, 3, 0, -316.514, -1409.01, 13.9393);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85342, 3, 0, -322.133, -1409.14, 13.9529);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85343, 2, 0, -302.151, -1409.2, 13.813);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85344, 3, 0, -324.019, -1412.88, 14.1101);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85345, 3, 0, -323.851, -1414.38, 14.195);
INSERT INTO
  `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`)
VALUES
  (85346, 3, 0, -320.771, -1414.34, 14.1651);

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: whatsapp_chats
# ------------------------------------------------------------

INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.18', 'Zuqqi Daneswara', 'tes', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.19', 'Juki Tajiwa', 'tes', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.29', 'Juki Tajiwa', 'woi', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.30', 'Juki Tajiwa', 'kontol', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.31', 'Zuqqi Daneswara', 'apa', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.50', 'Juki Tajiwa', 'nggakpapa', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.50', 'Juki Tajiwa', 'nggakpapa', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.50', 'Zuqqi Daneswara', 'kontol', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.51', 'Juki Tajiwa', 'main epep yok', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.52', 'Zuqqi Daneswara', 'mager ege', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.53', 'Juki Tajiwa', 'main epep yok', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (
    126575,
    '03.53',
    'Juki Tajiwa',
    'mager mulu kontol',
    -1
  );
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (
    126575,
    '03.56',
    'Zuqqi Daneswara',
    'kaga seneng?',
    -1
  );
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (
    91842,
    '2025-02-05 19:48:22',
    '081225683241',
    'p',
    -1
  );
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (
    161032,
    '2025-02-05 19:49:11',
    '082146860872',
    'tes',
    -1
  );
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (
    161032,
    '2025-02-05 19:49:15',
    '082146860872',
    'anjay',
    -1
  );
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (161032, '2025-02-05 19:49:42', 'ahmazuqi', 'ror', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (
    91842,
    '2025-02-05 19:50:10',
    'ahmazuqi',
    'masok',
    -1
  );
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (
    91842,
    '2025-02-05 19:55:47',
    'Farel Hazem',
    'bang mobil gua sultan ada dua gk bisa di keluarin semua tolong',
    -1
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: yellowpages
# ------------------------------------------------------------

INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.18', 'Zuqqi Daneswara', 'tes', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.19', 'Juki Tajiwa', 'tes', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.29', 'Juki Tajiwa', 'woi', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.30', 'Juki Tajiwa', 'kontol', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.31', 'Zuqqi Daneswara', 'apa', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.50', 'Juki Tajiwa', 'nggakpapa', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.50', 'Juki Tajiwa', 'nggakpapa', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.50', 'Zuqqi Daneswara', 'kontol', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.51', 'Juki Tajiwa', 'main epep yok', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.52', 'Zuqqi Daneswara', 'mager ege', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (126575, '03.53', 'Juki Tajiwa', 'main epep yok', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (
    126575,
    '03.53',
    'Juki Tajiwa',
    'mager mulu kontol',
    -1
  );
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (
    126575,
    '03.56',
    'Zuqqi Daneswara',
    'kaga seneng?',
    -1
  );
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (
    91842,
    '2025-02-05 19:48:22',
    '081225683241',
    'p',
    -1
  );
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (
    161032,
    '2025-02-05 19:49:11',
    '082146860872',
    'tes',
    -1
  );
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (
    161032,
    '2025-02-05 19:49:15',
    '082146860872',
    'anjay',
    -1
  );
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (161032, '2025-02-05 19:49:42', 'ahmazuqi', 'ror', -1);
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (
    91842,
    '2025-02-05 19:50:10',
    'ahmazuqi',
    'masok',
    -1
  );
INSERT INTO
  `whatsapp_chats` (
    `ID`,
    `chatTimestamp`,
    `chatSender`,
    `chatMessage`,
    `SenderID`
  )
VALUES
  (
    91842,
    '2025-02-05 19:55:47',
    'Farel Hazem',
    'bang mobil gua sultan ada dua gk bisa di keluarin semua tolong',
    -1
  );

# ------------------------------------------------------------
# DATA DUMP FOR TABLE: yellowpages
# ------------------------------------------------------------


/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
