-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               12.1.2-MariaDB - MariaDB Server
-- Server OS:                    Win64
-- HeidiSQL Version:             12.11.0.7065
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for medinsight_health_analytics
DROP DATABASE IF EXISTS `medinsight_health_analytics`;
CREATE DATABASE IF NOT EXISTS `medinsight_health_analytics` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;
USE `medinsight_health_analytics`;

-- Dumping structure for table medinsight_health_analytics.audit
DROP TABLE IF EXISTS `audit`;
CREATE TABLE IF NOT EXISTS `audit` (
  `LogID` int(11) NOT NULL,
  `UserID` int(11) NOT NULL,
  PRIMARY KEY (`LogID`),
  KEY `UserID` (`UserID`),
  CONSTRAINT `1` FOREIGN KEY (`UserID`) REFERENCES `userinfo` (`UserID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;

-- Dumping data for table medinsight_health_analytics.audit: ~5 rows (approximately)
INSERT INTO `audit` (`LogID`, `UserID`) VALUES
	(1, 201),
	(2, 202),
	(3, 203),
	(5, 203);

-- Dumping structure for table medinsight_health_analytics.auditlog
DROP TABLE IF EXISTS `auditlog`;
CREATE TABLE IF NOT EXISTS `auditlog` (
  `LogID` int(11) NOT NULL,
  `LogTimestamp` datetime NOT NULL,
  `ActionType` varchar(50) NOT NULL,
  `ActionStatus` varchar(20) NOT NULL,
  `TableAffected` varchar(50) NOT NULL,
  `SystemModuleID` int(11) NOT NULL,
  PRIMARY KEY (`LogID`),
  KEY `SystemModuleID` (`SystemModuleID`),
  CONSTRAINT `1` FOREIGN KEY (`LogID`) REFERENCES `audit` (`LogID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`SystemModuleID`) REFERENCES `systemmodule` (`SystemModuleID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;

-- Dumping data for table medinsight_health_analytics.auditlog: ~5 rows (approximately)
INSERT INTO `auditlog` (`LogID`, `LogTimestamp`, `ActionType`, `ActionStatus`, `TableAffected`, `SystemModuleID`) VALUES
	(1, '2024-01-10 09:00:00', 'INSERT', 'Success', 'PatientAdmission', 1),
	(2, '2024-02-15 11:30:00', 'UPDATE', 'Success', 'BillingInvoice', 2),
	(3, '2024-03-01 14:00:00', 'INSERT', 'Success', 'ReportDelivery', 3),
	(5, '2024-04-01 08:00:00', 'UPDATE', 'Success', 'ClientContract', 2);

-- Dumping structure for table medinsight_health_analytics.client
DROP TABLE IF EXISTS `client`;
CREATE TABLE IF NOT EXISTS `client` (
  `ClientID` int(11) NOT NULL,
  `ClientName` varchar(100) NOT NULL,
  `ClientRegion` varchar(50) NOT NULL,
  `ClientIndustry` varchar(50) NOT NULL,
  PRIMARY KEY (`ClientID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;

-- Dumping data for table medinsight_health_analytics.client: ~3 rows (approximately)
INSERT INTO `client` (`ClientID`, `ClientName`, `ClientRegion`, `ClientIndustry`) VALUES
	(1, 'City Hospital', 'Dubai', 'Hospital'),
	(2, 'HealthCare Insurance Co', 'Abu Dhabi', 'Insurance'),
	(3, 'Al Noor Clinic', 'Sharjah', 'Clinic');

-- Dumping structure for table medinsight_health_analytics.clientcontract
DROP TABLE IF EXISTS `clientcontract`;
CREATE TABLE IF NOT EXISTS `clientcontract` (
  `ContractID` int(11) NOT NULL,
  `ClientID` int(11) NOT NULL,
  `ContractStartDate` date NOT NULL,
  `ContractEndDate` date NOT NULL,
  `ContractValue` decimal(15,2) NOT NULL,
  `ContractTypeID` int(11) NOT NULL,
  PRIMARY KEY (`ContractID`),
  KEY `ClientID` (`ClientID`),
  KEY `ContractTypeID` (`ContractTypeID`),
  CONSTRAINT `1` FOREIGN KEY (`ClientID`) REFERENCES `client` (`ClientID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`ContractTypeID`) REFERENCES `contracttype` (`ContractTypeID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;

-- Dumping data for table medinsight_health_analytics.clientcontract: ~5 rows (approximately)
INSERT INTO `clientcontract` (`ContractID`, `ClientID`, `ContractStartDate`, `ContractEndDate`, `ContractValue`, `ContractTypeID`) VALUES
	(101, 1, '2024-01-01', '2025-01-01', 120000.00, 1),
	(102, 2, '2024-02-01', '2024-08-01', 75000.00, 2),
	(103, 3, '2024-03-01', '2025-03-01', 50000.00, 3),
	(104, 1, '2024-04-01', '2025-04-01', 95000.00, 1),
	(105, 2, '2024-05-01', '2025-05-01', 60000.00, 3);

-- Dumping structure for table medinsight_health_analytics.contracttype
DROP TABLE IF EXISTS `contracttype`;
CREATE TABLE IF NOT EXISTS `contracttype` (
  `ContractTypeID` int(11) NOT NULL,
  `ContractTypeName` varchar(50) NOT NULL,
  `ContractTypeDescription` varchar(255) NOT NULL,
  PRIMARY KEY (`ContractTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;

-- Dumping data for table medinsight_health_analytics.contracttype: ~3 rows (approximately)
INSERT INTO `contracttype` (`ContractTypeID`, `ContractTypeName`, `ContractTypeDescription`) VALUES
	(1, 'Annual', 'Yearly contract with fixed billing cycle'),
	(2, 'Project-Based', 'One-time contract per analytics project'),
	(3, 'Retainer', 'Ongoing monthly engagement contract');

-- Dumping structure for table medinsight_health_analytics.datasource
DROP TABLE IF EXISTS `datasource`;
CREATE TABLE IF NOT EXISTS `datasource` (
  `DataSourceID` int(11) NOT NULL,
  `VendorID` int(11) NOT NULL,
  PRIMARY KEY (`DataSourceID`),
  KEY `VendorID` (`VendorID`),
  CONSTRAINT `1` FOREIGN KEY (`VendorID`) REFERENCES `vendor` (`VendorID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;

-- Dumping data for table medinsight_health_analytics.datasource: ~5 rows (approximately)
INSERT INTO `datasource` (`DataSourceID`, `VendorID`) VALUES
	(1, 1),
	(2, 2),
	(3, 3),
	(4, 1),
	(5, 2);

-- Dumping structure for table medinsight_health_analytics.datasourceinfo
DROP TABLE IF EXISTS `datasourceinfo`;
CREATE TABLE IF NOT EXISTS `datasourceinfo` (
  `DataSourceID` int(11) NOT NULL,
  `DataSourceName` varchar(100) NOT NULL,
  `DataSourceType` varchar(50) NOT NULL,
  `DataSourceFormat` varchar(50) NOT NULL,
  `IntegrationDate` date NOT NULL,
  `DataVolumeGB` decimal(10,2) NOT NULL,
  `ClientID` int(11) NOT NULL,
  PRIMARY KEY (`DataSourceID`),
  KEY `ClientID` (`ClientID`),
  CONSTRAINT `1` FOREIGN KEY (`DataSourceID`) REFERENCES `datasource` (`DataSourceID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`ClientID`) REFERENCES `client` (`ClientID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;

-- Dumping data for table medinsight_health_analytics.datasourceinfo: ~5 rows (approximately)
INSERT INTO `datasourceinfo` (`DataSourceID`, `DataSourceName`, `DataSourceType`, `DataSourceFormat`, `IntegrationDate`, `DataVolumeGB`, `ClientID`) VALUES
	(1, 'Patient Records 2024', 'EHR', 'HL7', '2024-01-05', 2.50, 1),
	(2, 'Claims Data Q1', 'Insurance', 'JSON', '2024-02-05', 3.20, 2),
	(3, 'Lab Results Archive', 'Laboratory', 'CSV', '2024-02-10', 0.80, 1),
	(4, 'Appointment History', 'Scheduling', 'FHIR', '2024-03-01', 0.50, 3),
	(5, 'Billing Records 2024', 'Billing', 'CSV', '2024-03-15', 1.20, 2);

-- Dumping structure for table medinsight_health_analytics.systemmodule
DROP TABLE IF EXISTS `systemmodule`;
CREATE TABLE IF NOT EXISTS `systemmodule` (
  `SystemModuleID` int(11) NOT NULL,
  `SystemModuleName` varchar(100) NOT NULL,
  `SystemModuleOwner` varchar(100) NOT NULL,
  PRIMARY KEY (`SystemModuleID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;

-- Dumping data for table medinsight_health_analytics.systemmodule: ~3 rows (approximately)
INSERT INTO `systemmodule` (`SystemModuleID`, `SystemModuleName`, `SystemModuleOwner`) VALUES
	(1, 'Patient Management', 'Sara Mitchell'),
	(2, 'Billing Module', 'David Brooks'),
	(3, 'Report Delivery', 'Lisa Chen');

-- Dumping structure for table medinsight_health_analytics.userinfo
DROP TABLE IF EXISTS `userinfo`;
CREATE TABLE IF NOT EXISTS `userinfo` (
  `UserID` int(11) NOT NULL,
  `UserName` varchar(100) NOT NULL,
  `UserRole` varchar(50) NOT NULL,
  `UserDepartment` varchar(50) NOT NULL,
  PRIMARY KEY (`UserID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;

-- Dumping data for table medinsight_health_analytics.userinfo: ~3 rows (approximately)
INSERT INTO `userinfo` (`UserID`, `UserName`, `UserRole`, `UserDepartment`) VALUES
	(201, 'Sara Mitchell', 'Lead Analyst', 'Clinical Analytics'),
	(202, 'James Owens', 'Data Analyst', 'Billing Analytics'),
	(203, 'Nadia Patel', 'Clinical Analyst', 'Operational Analytics');

-- Dumping structure for table medinsight_health_analytics.vendor
DROP TABLE IF EXISTS `vendor`;
CREATE TABLE IF NOT EXISTS `vendor` (
  `VendorID` int(11) NOT NULL,
  `VendorName` varchar(100) NOT NULL,
  `VendorCountry` varchar(50) NOT NULL,
  `VendorContactEmail` varchar(100) NOT NULL,
  PRIMARY KEY (`VendorID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_uca1400_ai_ci;

-- Dumping data for table medinsight_health_analytics.vendor: ~3 rows (approximately)
INSERT INTO `vendor` (`VendorID`, `VendorName`, `VendorCountry`, `VendorContactEmail`) VALUES
	(1, 'HealthData Systems', 'UAE', 'contact@healthdata.ae'),
	(2, 'MedTech Solutions', 'USA', 'info@medtech.com'),
	(3, 'ClaimsBridge Inc', 'UK', 'support@claimsbridge.co.uk');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
