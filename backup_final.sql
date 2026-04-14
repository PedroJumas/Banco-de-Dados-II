-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: faculdade
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `alunos`
--

DROP TABLE IF EXISTS `alunos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alunos` (
  `Matr` int NOT NULL,
  `Nome` varchar(50) DEFAULT NULL,
  `Sexo` char(1) DEFAULT NULL,
  `Cr` varchar(10) DEFAULT NULL,
  `campus` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Matr`),
  KEY `Cr` (`Cr`),
  CONSTRAINT `alunos_ibfk_1` FOREIGN KEY (`Cr`) REFERENCES `cursos` (`Cod`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alunos`
--

LOCK TABLES `alunos` WRITE;
/*!40000 ALTER TABLE `alunos` DISABLE KEYS */;
INSERT INTO `alunos` VALUES (1,'Teste 2','F','CC','Goianesia'),(2,'Bruno','M','SI','Goianesia'),(3,'Carla','F','CC','Goianesia'),(4,'Daniel','M','ADM','Goianesia'),(5,'Eduarda','F','SI','Goianesia'),(6,'Felipe','M','CC','Anapolis'),(7,'Gabriela','F','ADM','Anapolis'),(8,'Henrique','M','SI','Anapolis'),(9,'Isabela','F','CC','Anapolis'),(10,'Joao','M','ADM','Anapolis');
/*!40000 ALTER TABLE `alunos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `alunos_anapolis`
--

DROP TABLE IF EXISTS `alunos_anapolis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alunos_anapolis` (
  `Matr` int NOT NULL,
  `Nome` varchar(50) DEFAULT NULL,
  `Sexo` char(1) DEFAULT NULL,
  `Cr` varchar(10) DEFAULT NULL,
  `campus` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alunos_anapolis`
--

LOCK TABLES `alunos_anapolis` WRITE;
/*!40000 ALTER TABLE `alunos_anapolis` DISABLE KEYS */;
INSERT INTO `alunos_anapolis` VALUES (6,'Felipe','M','CC','Anapolis'),(7,'Gabriela','F','ADM','Anapolis'),(8,'Henrique','M','SI','Anapolis'),(9,'Isabela','F','CC','Anapolis'),(10,'Joao','M','ADM','Anapolis');
/*!40000 ALTER TABLE `alunos_anapolis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `alunos_global`
--

DROP TABLE IF EXISTS `alunos_global`;
/*!50001 DROP VIEW IF EXISTS `alunos_global`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `alunos_global` AS SELECT 
 1 AS `Matr`,
 1 AS `Nome`,
 1 AS `Sexo`,
 1 AS `Cr`,
 1 AS `campus`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `alunos_goianesia`
--

DROP TABLE IF EXISTS `alunos_goianesia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alunos_goianesia` (
  `Matr` int NOT NULL,
  `Nome` varchar(50) DEFAULT NULL,
  `Sexo` char(1) DEFAULT NULL,
  `Cr` varchar(10) DEFAULT NULL,
  `campus` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alunos_goianesia`
--

LOCK TABLES `alunos_goianesia` WRITE;
/*!40000 ALTER TABLE `alunos_goianesia` DISABLE KEYS */;
INSERT INTO `alunos_goianesia` VALUES (1,'Teste 2','F','CC','Goianesia'),(2,'Bruno','M','SI','Goianesia'),(3,'Carla','F','CC','Goianesia'),(4,'Daniel','M','ADM','Goianesia'),(5,'Eduarda','F','SI','Goianesia');
/*!40000 ALTER TABLE `alunos_goianesia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cursos`
--

DROP TABLE IF EXISTS `cursos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cursos` (
  `Cod` varchar(10) NOT NULL,
  `Nome` varchar(50) DEFAULT NULL,
  `Depto` varchar(50) DEFAULT NULL,
  `Coord` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Cod`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cursos`
--

LOCK TABLES `cursos` WRITE;
/*!40000 ALTER TABLE `cursos` DISABLE KEYS */;
INSERT INTO `cursos` VALUES ('ADM','Administracao','Humanas','Carlos'),('ADM1','Administracao 1','Humanas','Ana'),('ADM2','Administracao 2','Humanas','Pedro'),('BD','Banco de Dados','Exatas','Joao'),('CC','Ciencia da Computacao','Exatas','Joao'),('ED','Estrutura de Dados','Exatas','Maria'),('POO','Programacao Orientada a Objetos','Exatas','Carlos'),('SI','Sistemas de Informacao','Exatas','Maria');
/*!40000 ALTER TABLE `cursos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `matriculas`
--

DROP TABLE IF EXISTS `matriculas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `matriculas` (
  `Matr` int NOT NULL,
  `Disc` varchar(50) NOT NULL,
  `T` varchar(10) DEFAULT NULL,
  `Sem` varchar(10) NOT NULL,
  PRIMARY KEY (`Matr`,`Disc`,`Sem`),
  KEY `fk_matricula_curso` (`Disc`),
  CONSTRAINT `fk_matricula_curso` FOREIGN KEY (`Disc`) REFERENCES `cursos` (`Cod`),
  CONSTRAINT `matriculas_ibfk_1` FOREIGN KEY (`Matr`) REFERENCES `alunos` (`Matr`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `matriculas`
--

LOCK TABLES `matriculas` WRITE;
/*!40000 ALTER TABLE `matriculas` DISABLE KEYS */;
INSERT INTO `matriculas` VALUES (1,'BD','A','2026.1'),(1,'CC',NULL,'2026.1'),(1,'CC',NULL,'2026.2'),(1,'CC','A','2026.3'),(1,'CC','A','2026.4'),(1,'ED','A','2026.1'),(2,'BD','A','2026.1'),(2,'CC','A','2026.4'),(2,'CC','A','2026.5'),(2,'ED','A','2025.2'),(3,'BD','A','2025.2'),(3,'POO','B','2026.1'),(4,'ADM1','A','2026.1'),(4,'ADM2','A','2025.2'),(5,'BD','A','2025.2'),(5,'POO','B','2026.1'),(6,'BD','A','2025.2'),(6,'ED','A','2026.1'),(7,'ADM1','A','2026.1'),(7,'ADM2','A','2026.1'),(8,'BD','A','2025.2'),(8,'POO','B','2026.1'),(9,'BD','A','2026.1'),(9,'POO','B','2026.1'),(10,'ADM1','A','2026.1'),(10,'ADM2','A','2026.1');
/*!40000 ALTER TABLE `matriculas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `alunos_global`
--

/*!50001 DROP VIEW IF EXISTS `alunos_global`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `alunos_global` AS select `alunos_goianesia`.`Matr` AS `Matr`,`alunos_goianesia`.`Nome` AS `Nome`,`alunos_goianesia`.`Sexo` AS `Sexo`,`alunos_goianesia`.`Cr` AS `Cr`,`alunos_goianesia`.`campus` AS `campus` from `alunos_goianesia` union all select `alunos_anapolis`.`Matr` AS `Matr`,`alunos_anapolis`.`Nome` AS `Nome`,`alunos_anapolis`.`Sexo` AS `Sexo`,`alunos_anapolis`.`Cr` AS `Cr`,`alunos_anapolis`.`campus` AS `campus` from `alunos_anapolis` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-14  0:49:29
