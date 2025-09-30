CREATE DATABASE  IF NOT EXISTS `museu2` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `museu2`;
-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: museu2
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
-- Table structure for table `artefato`
--

DROP TABLE IF EXISTS `artefato`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `artefato` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `data_origem` varchar(50) DEFAULT NULL,
  `categoria` varchar(50) DEFAULT NULL,
  `status` enum('Em Exibição','Em Restauração','Armazenado') DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `artefato`
--

LOCK TABLES `artefato` WRITE;
/*!40000 ALTER TABLE `artefato` DISABLE KEYS */;
INSERT INTO `artefato` VALUES (1,'Pedra de Roseta','Artefato essencial para decifrar hieróglifos egípcios','196 a.C.','Arqueologia','Em Exibição'),(2,'Máscara de Tutancâmon','Máscara funerária de ouro maciço','1323 a.C.','Arqueologia','Em Exibição'),(3,'David de Michelangelo','Escultura em mármore criada por Michelangelo','1504','Escultura','Em Exibição'),(4,'Manuscrito de Voynich','Manuscrito medieval enigmático','Século XV','Manuscritos','Em Exibição'),(5,'Armadura de Henrique VIII','Armadura de combate de Henrique VIII, usada em batalhas no século XVI','1520','Arqueologia','Em Exibição');
/*!40000 ALTER TABLE `artefato` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `artefatoexibicao`
--

DROP TABLE IF EXISTS `artefatoexibicao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `artefatoexibicao` (
  `id_artefato` int(11) NOT NULL,
  `id_exibicao` int(11) NOT NULL,
  PRIMARY KEY (`id_artefato`,`id_exibicao`),
  KEY `id_exibicao` (`id_exibicao`),
  CONSTRAINT `artefatoexibicao_ibfk_1` FOREIGN KEY (`id_artefato`) REFERENCES `artefato` (`id`),
  CONSTRAINT `artefatoexibicao_ibfk_2` FOREIGN KEY (`id_exibicao`) REFERENCES `exibicao` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `artefatoexibicao`
--

LOCK TABLES `artefatoexibicao` WRITE;
/*!40000 ALTER TABLE `artefatoexibicao` DISABLE KEYS */;
INSERT INTO `artefatoexibicao` VALUES (1,1),(2,2),(3,3),(4,4),(5,5);
/*!40000 ALTER TABLE `artefatoexibicao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doacao`
--

DROP TABLE IF EXISTS `doacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doacao` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome_doador` varchar(100) DEFAULT NULL,
  `data_doacao` date DEFAULT NULL,
  `id_artefato` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id_artefato` (`id_artefato`),
  CONSTRAINT `doacao_ibfk_1` FOREIGN KEY (`id_artefato`) REFERENCES `artefato` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doacao`
--

LOCK TABLES `doacao` WRITE;
/*!40000 ALTER TABLE `doacao` DISABLE KEYS */;
INSERT INTO `doacao` VALUES (1,'Eduardo Lima','2024-11-20',3),(2,'Fernanda Costa','2024-11-22',5);
/*!40000 ALTER TABLE `doacao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eventoeducativo`
--

DROP TABLE IF EXISTS `eventoeducativo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventoeducativo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `titulo` varchar(100) DEFAULT NULL,
  `data` date DEFAULT NULL,
  `horario` time DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `palestrante` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventoeducativo`
--

LOCK TABLES `eventoeducativo` WRITE;
/*!40000 ALTER TABLE `eventoeducativo` DISABLE KEYS */;
INSERT INTO `eventoeducativo` VALUES (1,'Oficina de Escultura','2024-12-10','14:00:00','Oficina para aprender a esculpir em mármore','Roberto Martins'),(2,'Palestra sobre Egito Antigo','2024-12-15','10:00:00','Palestra sobre a civilização egípcia antiga e seus artefatos','Ana Costa');
/*!40000 ALTER TABLE `eventoeducativo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exibicao`
--

DROP TABLE IF EXISTS `exibicao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exibicao` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `titulo` varchar(100) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `data_inicio` date DEFAULT NULL,
  `data_termino` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exibicao`
--

LOCK TABLES `exibicao` WRITE;
/*!40000 ALTER TABLE `exibicao` DISABLE KEYS */;
INSERT INTO `exibicao` VALUES (1,'Pedra de Roseta','Exposição sobre a Pedra de Roseta','1799-07-15',NULL),(2,'Máscara de Tutancâmon','Exposição sobre a lendária Máscara de Tutancâmon','1922-11-04',NULL),(3,'David de Michelangelo','Exposição dedicada à escultura renascentista','1873-05-22',NULL),(4,'Manuscrito de Voynich','Exposição sobre o enigmático Manuscrito de Voynich','2000-05-15',NULL),(5,'Armadura de Henrique VIII','Exposição sobre a armadura de Henrique VIII','2005-03-15',NULL);
/*!40000 ALTER TABLE `exibicao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visitante`
--

DROP TABLE IF EXISTS `visitante`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visitante` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telefone` varchar(15) DEFAULT NULL,
  `lista_interesses` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visitante`
--

LOCK TABLES `visitante` WRITE;
/*!40000 ALTER TABLE `visitante` DISABLE KEYS */;
INSERT INTO `visitante` VALUES (1,'João Silva','joao.silva@email.com','1234-5678','História Antiga, Arqueologia'),(2,'Maria Oliveira','maria.oliveira@email.com','9876-5432','Arte Moderna, Escultura'),(3,'Carlos Souza','carlos.souza@email.com','5555-3333','Manuscritos, História Medieval');
/*!40000 ALTER TABLE `visitante` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visitanteevento`
--

DROP TABLE IF EXISTS `visitanteevento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visitanteevento` (
  `id_visitante` int(11) NOT NULL,
  `id_evento` int(11) NOT NULL,
  PRIMARY KEY (`id_visitante`,`id_evento`),
  KEY `id_evento` (`id_evento`),
  CONSTRAINT `visitanteevento_ibfk_1` FOREIGN KEY (`id_visitante`) REFERENCES `visitante` (`id`),
  CONSTRAINT `visitanteevento_ibfk_2` FOREIGN KEY (`id_evento`) REFERENCES `eventoeducativo` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visitanteevento`
--

LOCK TABLES `visitanteevento` WRITE;
/*!40000 ALTER TABLE `visitanteevento` DISABLE KEYS */;
INSERT INTO `visitanteevento` VALUES (1,2),(2,1),(3,2);
/*!40000 ALTER TABLE `visitanteevento` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-12-06  7:20:46
