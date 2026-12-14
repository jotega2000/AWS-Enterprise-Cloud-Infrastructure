/*M!999999\- enable the sandbox mode */ 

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
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `infrastructure_inventory` (
  `id` int NOT NULL AUTO_INCREMENT,
  `resource_name` varchar(100) NOT NULL,
  `aws_service` varchar(50) NOT NULL,
  `deployment_method` varchar(50) NOT NULL,
  `deployment_status` varchar(30) NOT NULL,
  `security_control` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `infrastructure_inventory` WRITE;
/*!40000 ALTER TABLE `infrastructure_inventory` DISABLE KEYS */;
INSERT INTO `infrastructure_inventory` VALUES (1,'Project VPC','Amazon VPC','Console','Implemented','Network segmentation across two AZs','2026-12-14 14:41:00'),(2,'IAM Resources','AWS IAM','CloudFormation','Partially Implemented','Least privilege and SCP governance','2026-12-14 14:41:15'),(3,'Bastion Host','Amazon EC2','CloudFormation','Validated','Restricted SSH and IMDSv2','2026-12-14 14:41:26'),(4,'Private Application Servers','Amazon EC2','CloudFormation','Validated','Private IPs and restricted security groups','2026-12-14 14:41:40'),(5,'Application Load Balancer','Elastic Load Balancing','CloudFormation','Validated','Restricted application traffic','2026-12-14 14:42:05'),(6,'Auto Scaling Group','EC2 Auto Scaling','CloudFormation','Validated','Self-healing and 70 percent CPU scaling','2026-12-14 14:42:21'),(7,'S3 Gateway Endpoint','Amazon VPC','CloudFormation','Validated','Private S3 access without NAT Gateway','2026-12-14 14:42:34'),(8,'Static Portfolio Website','Amazon S3','CloudFormation','Validated','AES-256 encryption and restricted bucket policy','2026-12-14 14:42:47'),(9,'Private MySQL Database','Amazon RDS','CloudFormation','Validated','Private access, encrypted storage, TLS 1.3, AES-256-GCM, AWS CA trust, hostname verification and mandatory secure transport','2026-12-14 14:43:05');
/*!40000 ALTER TABLE `infrastructure_inventory` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

