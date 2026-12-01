/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-11.8.10-MariaDB, for linux-systemd (x86_64)
--
-- Host: 127.0.0.1    Database: academico
-- ------------------------------------------------------
-- Server version	11.8.10-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `resultados`
--

DROP TABLE IF EXISTS `resultados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `resultados` (
  `id` int(11) NOT NULL,
  `nota1` int(11) NOT NULL,
  `nota2` int(11) NOT NULL,
  `nivel` varchar(30) NOT NULL,
  `obsv` varchar(200) NOT NULL,
  `percentil` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `resultados_ibfk_1` FOREIGN KEY (`id`) REFERENCES `usuario` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resultados`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `resultados` WRITE;
/*!40000 ALTER TABLE `resultados` DISABLE KEYS */;
INSERT INTO `resultados` VALUES
(1,8,9,'Proceso','Requiere reforzar los aprendizajes desarrollados.',12),
(2,7,10,'Proceso','Presenta dificultades en algunos contenidos.',18),
(3,9,8,'Proceso','Necesita mayor práctica y acompañamiento.',22),
(4,6,9,'Proceso','Debe mejorar su desempeño académico.',8),
(5,10,10,'Proceso','Se recomienda reforzar los temas fundamentales.',28),
(6,12,13,'Logro','Alcanza los aprendizajes esperados.',38),
(7,14,13,'Logro','Demuestra un desempeño académico satisfactorio.',45),
(8,15,14,'Logro','Evidencia dominio de los contenidos desarrollados.',52),
(9,13,15,'Logro','Cumple satisfactoriamente con las actividades.',48),
(10,16,15,'Logro','Demuestra buen nivel de comprensión.',65),
(11,14,16,'Logro','Alcanza adecuadamente las competencias previstas.',60),
(12,15,16,'Logro','Presenta un desempeño favorable.',70),
(13,17,16,'Logro','Demuestra consistencia en sus aprendizajes.',75),
(14,18,19,'Logro destacado','Demuestra un dominio destacado de los aprendizajes.',88),
(15,20,19,'Logro destacado','Evidencia un desempeño académico sobresaliente.',96),
(16,19,20,'Logro destacado','Alcanza un nivel excelente de desempeño.',100);
/*!40000 ALTER TABLE `resultados` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `email` varchar(120) NOT NULL,
  `psw` char(64) NOT NULL,
  `Apellidos` varchar(120) NOT NULL,
  `Nombres` varchar(120) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES
(1,'canazamamani@unap.edu.co','6f56933c725dfb0bcc2664c3d45e8f409f74e506877ba58c0b2090b1a393d6b1','CANAZA MAMANI','YERENI CELIA'),
(2,'carlosvizacalloapaza@unap.edu.co','25d532e1597a43f7e52c52806779c0938466178ab1b1ce6206e83fd2d3da83e0','CARLOSVIZA CALLOAPAZA','FRANZ ABEL'),
(3,'castromayta@unap.edu.co','b647cf61ca0ea1e31a7d0be6e5b9ad5ad9f4032159eed5ad671e677394894ba5','CASTRO MAYTA','JHAIR ADRIAN'),
(4,'centenovelasquez@unap.edu.co','7f130e2647e5e9d362b49eebe147e18532e4b0fb3ac58937bc3c0cc570423abc','CENTENO VELASQUEZ','BRANDOM ANTAURO'),
(5,'chavezquispe@unap.edu.co','ed1560a115517e559f904e40ac7061a65ef10ae1c28149b9e0485c127c41ebf2','CHAVEZ QUISPE','CRISTIAN MELANIO'),
(6,'chuacuenta@unap.edu.co','415f00c618622b804fb449335473173a43742918a94bca74b4d386493245a18a','CHUA CUENTA','JHON DEIVID'),
(7,'enriquezlope@unap.edu.co','ed77b74fa26116fe6cfb4ad8ab0c055d610b43708c85419ed4b54bb90ab60109','ENRIQUEZ LOPE','JUAN CARLOS'),
(8,'huamanchoquepata@unap.edu.co','17323e9c38a0551ee15fe4bc15258e4404b7b24167611faad233aad91a6987f3','HUAMAN CHOQUEPATA','JHOSSELIN VERIOSKA'),
(9,'humpirihuaman@unap.edu.co','41b57ad729e8ed6cf30c8155118419db9efc6b4468bc8dfa7499c24dc185c40f','HUMPIRI HUAMAN','GUILLERMO KALED'),
(10,'llanochambi@unap.edu.co','6f8ed8784cb328fb65ef6257fd7d5ae222292965094934d0b7aeeff030099115','LLANO CHAMBI','ADELAIDA HEMA'),
(11,'llanosolivera@unap.edu.co','10c854c60b5eeab704b0bf25e470083539b658f7e758522ef11e006bdd89a5b5','LLANOS OLIVERA','EMANUEL SALVADOR'),
(12,'mamanicruz@unap.edu.co','ba38455b9595cb3dd5302aea8026e8e11b6be120cb683163ee42581414b37faf','MAMANI CRUZ','MAGMUTH ADEBAYOR'),
(13,'pilcoinchuña@unap.edu.co','d9c9bc72c3dbba901cc7910de4f50eee4c2d624c36890a2cd00a9767d36b68c9','PILCO INCHUÑA','AYDA MILAGROS'),
(14,'quispeponce@unap.edu.co','ec9c9fd8e65d651d63383488f51bb3ee5093fa2b976894c0e23a622be4359777','QUISPE PONCE','ELMER GABRIEL'),
(15,'quispesoncco@unap.edu.co','4256611e69a4ab0620906acea1ba3c249d952d022b9ecbefbf23557335e6028d','QUISPE SONCCO','RONALDIÑO AUGUSTO'),
(16,'quispevalera@unap.edu.co','417e4e4e8ede0b12dbde17e0128ecf053f5c49b501e5083023b815e8deb9623e','QUISPE VALERA','JIMI BRAYAN ANTHONY');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-01 14:52:40
