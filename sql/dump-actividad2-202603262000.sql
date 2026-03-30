-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: localhost    Database: actividad2
-- ------------------------------------------------------
-- Server version	9.6.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '4e1c1a86-19d3-11f1-8678-36bc7cb13b1e:1-111';

--
-- Table structure for table `Categoria_producto`
--

DROP TABLE IF EXISTS `Categoria_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Categoria_producto` (
  `Id_Categoria` int NOT NULL AUTO_INCREMENT,
  `Desc_Categoria` varchar(50) NOT NULL,
  `descripcion_texto` text,
  `descripcion_html` text,
  `imagen` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`Id_Categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Categoria_producto`
--

LOCK TABLES `Categoria_producto` WRITE;
/*!40000 ALTER TABLE `Categoria_producto` DISABLE KEYS */;
INSERT INTO `Categoria_producto` VALUES (1,'Herbaceas','Plantas para jardín decorativas',NULL,NULL),(2,'Herramientas','Herramientas para todo tipo de acción',NULL,NULL),(3,'Aromáticas','Plantas aromáticas',NULL,NULL),(4,'Frutales','Árboles pequeños de producción frutal',NULL,NULL),(5,'Ornamentales','Plantas vistosas para la decoración del jardín',NULL,NULL);
/*!40000 ALTER TABLE `Categoria_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `ID_cliente` int NOT NULL AUTO_INCREMENT,
  `nombre_cliente` varchar(50) NOT NULL,
  `nombre_contacto` varchar(30) DEFAULT NULL,
  `apellido_contacto` varchar(30) DEFAULT NULL,
  `telefono` varchar(15) NOT NULL,
  `fax` varchar(15) DEFAULT NULL,
  `linea_direccion1` varchar(50) NOT NULL,
  `linea_direccion2` varchar(50) DEFAULT NULL,
  `ciudad` varchar(50) NOT NULL,
  `region` varchar(50) DEFAULT NULL,
  `pais` varchar(50) DEFAULT NULL,
  `codigo_postal` varchar(10) DEFAULT NULL,
  `ID_empleado_rep_ventas` int DEFAULT NULL,
  `limite_credito` decimal(15,2) DEFAULT NULL,
  PRIMARY KEY (`ID_cliente`),
  KEY `ID_empleado_rep_ventas` (`ID_empleado_rep_ventas`),
  CONSTRAINT `cliente_ibfk_1` FOREIGN KEY (`ID_empleado_rep_ventas`) REFERENCES `empleado` (`ID_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'GoldFish Garden','Daniel','G','5556901745','5556901746','False Street 52 2 A',NULL,'San Francisco',NULL,'USA','24006',19,3000.00),(2,'Gardening Associates','Anne','Wright','5557410345','5557410346','Wall-e Avenue',NULL,'Miami','Miami','USA','24010',19,6000.00),(3,'Gerudo Valley','Link','Flaute','5552323129','5552323128','Oaks Avenue nº22',NULL,'New York',NULL,'USA','85495',22,12000.00),(4,'Tendo Garden','Akane','Tendo','55591233210','55591233211','Null Street nº69',NULL,'Miami',NULL,'USA','696969',22,600000.00),(5,'Lasas S.A.','Antonio','Lasas','34916540145','34914851312','C/Leganes 15',NULL,'Fuenlabrada','Madrid','Spain','28945',8,154310.00),(6,'Beragua','Jose','Bermejo','654987321','916549872','C/pintor segundo',NULL,'Getafe','Madrid','Spain','28942',11,20000.00),(7,'Club Golf Puerta del hierro','Paco','Lopez','62456810','919535678','C/sinesio delgado',NULL,'Madrid','Madrid','Spain','28930',11,40000.00),(8,'Naturagua','Guillermo','Rengifo','689234750','916428956','C/majadahonda',NULL,'Boadilla','Madrid','Spain','28947',11,32000.00),(9,'DaraDistribuciones','David','Serrano','675598001','916421756','C/azores',NULL,'Fuenlabrada','Madrid','Spain','28946',11,50000.00),(10,'Madrileña de riegos','Jose','Tacaño','655983045','916689215','C/Lagañas',NULL,'Fuenlabrada','Madrid','Spain','28943',11,20000.00),(11,'Camunas Jardines S.L.','Pedro','Camunas','34914873241','34914871541','C/Virgenes 45','C/Princesas 2 1ºB','San Lorenzo del Escorial','Madrid','Spain','28145',8,16481.00),(12,'Dardena S.A.','Juan','Rodriguez','34912453217','34912484764','C/Nueva York 74',NULL,'Madrid','Madrid','Spain','28003',8,321000.00),(13,'Jardin de Flores','Javier','Villar','654865643','914538776','C/Oña 34',NULL,'Madrid','Madrid','Spain','28950',30,40000.00),(14,'Flores Marivi','Maria','Rodriguez','666555444','912458657','C/Leganes24',NULL,'Fuenlabrada','Madrid','Spain','28945',5,1500.00),(15,'Flowers, S.A','Beatriz','Fernandez','698754159','978453216','C/Luis Salquillo4',NULL,'Montornes del valles','Barcelona','Spain','24586',5,3500.00),(16,'Naturajardin','Victoria','Cruz','612343529','916548735','Plaza Magallón 15',NULL,'Madrid','Madrid','Spain','28011',30,5050.00),(17,'Golf S.A.','Luis','Martinez','916458762','912354475','C/Estancado',NULL,'Santa cruz de Tenerife','Islas Canarias','Spain','38297',12,30000.00),(18,'Americh Golf Management SL','Mario','Suarez','964493072','964493063','C/Letardo',NULL,'Barcelona','Cataluña','Spain','12320',12,20000.00),(19,'Aloha','Cristian','Rodrigez','916485852','914489898','C/Roman 3',NULL,'Canarias','Canarias','Spain','35488',12,50000.00),(20,'El Prat','Francisco','Camacho','916882323','916493211','Avenida Tibidabo',NULL,'Barcelona','Cataluña','Spain','12320',12,30000.00),(21,'Sotogrande','Maria','Santillana','915576622','914825645','C/Paseo del Parque',NULL,'Sotogrande','Cadiz','Spain','11310',12,60000.00),(22,'Vivero Humanes','Federico','Gomez','654987690','916040875','C/Miguel Echegaray 54',NULL,'Humanes','Madrid','Spain','28970',30,7430.00),(23,'Fuenla City','Tony','Muñoz Mena','675842139','915483754','C/Callo 52',NULL,'Fuenlabrada','Madrid','Spain','28574',5,4500.00),(24,'Jardines y Mansiones Cactus SL','Eva María','Sánchez','916877445','914477777','Polígono Industrial Maspalomas, Nº52','Móstoles','Madrid','Madrid','Spain','29874',9,76000.00),(25,'Jardinerías Matías SL','Matías','San Martín','916544147','917897474','C/Francisco Arce, Nº44','Bustarviejo','Madrid','Madrid','Spain','37845',9,100500.00),(26,'Agrojardin','Benito','Lopez','675432926','916549264','C/Mar Caspio 43',NULL,'Getafe','Madrid','Spain','28904',30,8040.00),(27,'Top Campo','Joseluis','Sanchez','685746512','974315924','C/Ibiza 32',NULL,'Humanes','Madrid','Spain','28574',5,5500.00),(28,'Jardineria Sara','Sara','Marquez','675124537','912475843','C/Lima 1',NULL,'Fuenlabrada','Madrid','Spain','27584',5,7500.00),(29,'Campohermoso','Luis','Jimenez','645925376','916159116','C/Peru 78',NULL,'Fuenlabrada','Madrid','Spain','28945',30,3250.00),(30,'France Telecom','François','Toulou','(33)5120578961','(33)5120578961','6 place d Alleray 15ème',NULL,'Paris',NULL,'France','75010',16,10000.00),(31,'Musée du Louvre','Pierre','Delacroux','(33)0140205050','(33)0140205442','Quai du Louvre',NULL,'Paris',NULL,'France','75058',16,30000.00),(32,'Tutifruti S.A','Jacob','Jones','2 9261-2433','2 9283-1695','Level 24, St. Martins Tower.-31 Market St.',NULL,'Sydney','Nueva Gales del Sur','Australia','2000',31,10000.00),(33,'Flores S.L.','Antonio','Romero','654352981','685249700','Avenida España',NULL,'Madrid','Fuenlabrada','Spain','29643',18,6000.00),(34,'The Magic Garden','Richard','Mcain','926523468','9364875882','Lihgting Park',NULL,'London','London','United Kingdom','65930',18,10000.00),(35,'El Jardin Viviente S.L','Justin','Smith','2 8005-7161','2 8005-7162','176 Cumberland Street The rocks',NULL,'Sydney','Nueva Gales del Sur','Australia','2003',31,8000.00);
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_pedido`
--

DROP TABLE IF EXISTS `detalle_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pedido` (
  `ID_pedido` int NOT NULL,
  `ID_producto` varchar(15) NOT NULL,
  `cantidad` int NOT NULL,
  `precio_unidad` decimal(15,2) NOT NULL,
  `numero_linea` smallint NOT NULL,
  PRIMARY KEY (`ID_pedido`,`ID_producto`),
  KEY `ID_producto` (`ID_producto`),
  CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`ID_pedido`) REFERENCES `pedido` (`ID_pedido`),
  CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`ID_producto`) REFERENCES `producto` (`ID_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pedido`
--

LOCK TABLES `detalle_pedido` WRITE;
/*!40000 ALTER TABLE `detalle_pedido` DISABLE KEYS */;
INSERT INTO `detalle_pedido` VALUES (13,'11679',5,14.00,1),(13,'21636',12,14.00,2),(13,'FR-11',5,100.00,3),(16,'30310',12,12.00,1),(17,'11679',5,14.00,1),(17,'22225',5,12.00,3),(18,'FR-102',1,18.00,1),(20,'11679',14,14.00,1),(20,'30310',8,12.00,2),(20,'AR-001',4,1.00,1),(21,'21636',5,14.00,3),(28,'FR-103',1,25.00,2),(30,'AR-002',8,1.00,2),(30,'AR-004',10,1.00,6),(32,'11679',1,14.00,4),(34,'11679',12,14.00,1),(44,'FR-11',33,100.00,3);
/*!40000 ALTER TABLE `detalle_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_categoria`
--

DROP TABLE IF EXISTS `dim_categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_categoria` (
  `id_categoria_dim` int NOT NULL AUTO_INCREMENT,
  `id_categoria` int DEFAULT NULL,
  `desc_categoria` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_categoria_dim`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_categoria`
--

LOCK TABLES `dim_categoria` WRITE;
/*!40000 ALTER TABLE `dim_categoria` DISABLE KEYS */;
INSERT INTO `dim_categoria` VALUES (1,1,'Herbaceas'),(2,2,'Herramientas'),(3,3,'Aromáticas'),(4,4,'Frutales'),(5,5,'Ornamentales'),(8,1,'Herbaceas'),(9,2,'Herramientas'),(10,3,'Aromáticas'),(11,4,'Frutales'),(12,5,'Ornamentales');
/*!40000 ALTER TABLE `dim_categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_cliente`
--

DROP TABLE IF EXISTS `dim_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_cliente` (
  `id_cliente_dim` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int DEFAULT NULL,
  `nombre_cliente` varchar(50) DEFAULT NULL,
  `ciudad` varchar(50) DEFAULT NULL,
  `region` varchar(50) DEFAULT NULL,
  `pais` varchar(50) DEFAULT NULL,
  `limite_credito` decimal(15,2) DEFAULT NULL,
  PRIMARY KEY (`id_cliente_dim`)
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_cliente`
--

LOCK TABLES `dim_cliente` WRITE;
/*!40000 ALTER TABLE `dim_cliente` DISABLE KEYS */;
INSERT INTO `dim_cliente` VALUES (1,1,'GoldFish Garden','San Francisco',NULL,'USA',3000.00),(2,2,'Gardening Associates','Miami','Miami','USA',6000.00),(3,3,'Gerudo Valley','New York',NULL,'USA',12000.00),(4,4,'Tendo Garden','Miami',NULL,'USA',600000.00),(5,5,'Lasas S.A.','Fuenlabrada','Madrid','Spain',154310.00),(6,6,'Beragua','Getafe','Madrid','Spain',20000.00),(7,7,'Club Golf Puerta del hierro','Madrid','Madrid','Spain',40000.00),(8,8,'Naturagua','Boadilla','Madrid','Spain',32000.00),(9,9,'DaraDistribuciones','Fuenlabrada','Madrid','Spain',50000.00),(10,10,'Madrileña de riegos','Fuenlabrada','Madrid','Spain',20000.00),(11,11,'Camunas Jardines S.L.','San Lorenzo del Escorial','Madrid','Spain',16481.00),(12,12,'Dardena S.A.','Madrid','Madrid','Spain',321000.00),(13,13,'Jardin de Flores','Madrid','Madrid','Spain',40000.00),(14,14,'Flores Marivi','Fuenlabrada','Madrid','Spain',1500.00),(15,15,'Flowers, S.A','Montornes del valles','Barcelona','Spain',3500.00),(16,16,'Naturajardin','Madrid','Madrid','Spain',5050.00),(17,17,'Golf S.A.','Santa cruz de Tenerife','Islas Canarias','Spain',30000.00),(18,18,'Americh Golf Management SL','Barcelona','Cataluña','Spain',20000.00),(19,19,'Aloha','Canarias','Canarias','Spain',50000.00),(20,20,'El Prat','Barcelona','Cataluña','Spain',30000.00),(21,21,'Sotogrande','Sotogrande','Cadiz','Spain',60000.00),(22,22,'Vivero Humanes','Humanes','Madrid','Spain',7430.00),(23,23,'Fuenla City','Fuenlabrada','Madrid','Spain',4500.00),(24,24,'Jardines y Mansiones Cactus SL','Madrid','Madrid','Spain',76000.00),(25,25,'Jardinerías Matías SL','Madrid','Madrid','Spain',100500.00),(26,26,'Agrojardin','Getafe','Madrid','Spain',8040.00),(27,27,'Top Campo','Humanes','Madrid','Spain',5500.00),(28,28,'Jardineria Sara','Fuenlabrada','Madrid','Spain',7500.00),(29,29,'Campohermoso','Fuenlabrada','Madrid','Spain',3250.00),(30,30,'France Telecom','Paris',NULL,'France',10000.00),(31,31,'Musée du Louvre','Paris',NULL,'France',30000.00),(32,32,'Tutifruti S.A','Sydney','Nueva Gales del Sur','Australia',10000.00),(33,33,'Flores S.L.','Madrid','Fuenlabrada','Spain',6000.00),(34,34,'The Magic Garden','London','London','United Kingdom',10000.00),(35,35,'El Jardin Viviente S.L','Sydney','Nueva Gales del Sur','Australia',8000.00),(64,1,'GoldFish Garden','San Francisco',NULL,'USA',3000.00),(65,2,'Gardening Associates','Miami','Miami','USA',6000.00),(66,3,'Gerudo Valley','New York',NULL,'USA',12000.00),(67,4,'Tendo Garden','Miami',NULL,'USA',600000.00),(68,5,'Lasas S.A.','Fuenlabrada','Madrid','Spain',154310.00),(69,6,'Beragua','Getafe','Madrid','Spain',20000.00),(70,7,'Club Golf Puerta del hierro','Madrid','Madrid','Spain',40000.00),(71,8,'Naturagua','Boadilla','Madrid','Spain',32000.00),(72,9,'DaraDistribuciones','Fuenlabrada','Madrid','Spain',50000.00),(73,10,'Madrileña de riegos','Fuenlabrada','Madrid','Spain',20000.00),(74,11,'Camunas Jardines S.L.','San Lorenzo del Escorial','Madrid','Spain',16481.00),(75,12,'Dardena S.A.','Madrid','Madrid','Spain',321000.00),(76,13,'Jardin de Flores','Madrid','Madrid','Spain',40000.00),(77,14,'Flores Marivi','Fuenlabrada','Madrid','Spain',1500.00),(78,15,'Flowers, S.A','Montornes del valles','Barcelona','Spain',3500.00),(79,16,'Naturajardin','Madrid','Madrid','Spain',5050.00),(80,17,'Golf S.A.','Santa cruz de Tenerife','Islas Canarias','Spain',30000.00),(81,18,'Americh Golf Management SL','Barcelona','Cataluña','Spain',20000.00),(82,19,'Aloha','Canarias','Canarias','Spain',50000.00),(83,20,'El Prat','Barcelona','Cataluña','Spain',30000.00),(84,21,'Sotogrande','Sotogrande','Cadiz','Spain',60000.00),(85,22,'Vivero Humanes','Humanes','Madrid','Spain',7430.00),(86,23,'Fuenla City','Fuenlabrada','Madrid','Spain',4500.00),(87,24,'Jardines y Mansiones Cactus SL','Madrid','Madrid','Spain',76000.00),(88,25,'Jardinerías Matías SL','Madrid','Madrid','Spain',100500.00),(89,26,'Agrojardin','Getafe','Madrid','Spain',8040.00),(90,27,'Top Campo','Humanes','Madrid','Spain',5500.00),(91,28,'Jardineria Sara','Fuenlabrada','Madrid','Spain',7500.00),(92,29,'Campohermoso','Fuenlabrada','Madrid','Spain',3250.00),(93,30,'France Telecom','Paris',NULL,'France',10000.00),(94,31,'Musée du Louvre','Paris',NULL,'France',30000.00),(95,32,'Tutifruti S.A','Sydney','Nueva Gales del Sur','Australia',10000.00),(96,33,'Flores S.L.','Madrid','Fuenlabrada','Spain',6000.00),(97,34,'The Magic Garden','London','London','United Kingdom',10000.00),(98,35,'El Jardin Viviente S.L','Sydney','Nueva Gales del Sur','Australia',8000.00);
/*!40000 ALTER TABLE `dim_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_empleado`
--

DROP TABLE IF EXISTS `dim_empleado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_empleado` (
  `id_empleado_dim` int NOT NULL AUTO_INCREMENT,
  `id_empleado` int DEFAULT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `apellido1` varchar(50) DEFAULT NULL,
  `puesto` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_empleado_dim`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_empleado`
--

LOCK TABLES `dim_empleado` WRITE;
/*!40000 ALTER TABLE `dim_empleado` DISABLE KEYS */;
INSERT INTO `dim_empleado` VALUES (1,1,'Marcos','Magaña','Director General'),(2,2,'Ruben','López','Subdirector Marketing'),(3,3,'Alberto','Soria','Subdirector Ventas'),(4,4,'Maria','Solís','Secretaria'),(5,5,'Felipe','Rosas','Representante Ventas'),(6,6,'Juan Carlos','Ortiz','Representante Ventas'),(7,7,'Carlos','Soria','Director Oficina'),(8,8,'Mariano','López','Representante Ventas'),(9,9,'Lucio','Campoamor','Representante Ventas'),(10,10,'Hilario','Rodriguez','Representante Ventas'),(11,11,'Emmanuel','Magaña','Director Oficina'),(12,12,'José Manuel','Martinez','Representante Ventas'),(13,13,'David','Palma','Representante Ventas'),(14,14,'Oscar','Palma','Representante Ventas'),(15,15,'Francois','Fignon','Director Oficina'),(16,16,'Lionel','Narvaez','Representante Ventas'),(17,17,'Laurent','Serra','Representante Ventas'),(18,18,'Michael','Bolton','Director Oficina'),(19,19,'Walter Santiago','Sanchez','Representante Ventas'),(20,20,'Hilary','Washington','Director Oficina'),(21,21,'Marcus','Paxton','Representante Ventas'),(22,22,'Lorena','Paxton','Representante Ventas'),(23,23,'Nei','Nishikori','Director Oficina'),(24,24,'Narumi','Riko','Representante Ventas'),(25,25,'Takuma','Nomura','Representante Ventas'),(26,26,'Amy','Johnson','Director Oficina'),(27,27,'Larry','Westfalls','Representante Ventas'),(28,28,'John','Walton','Representante Ventas'),(29,29,'Kevin','Fallmer','Director Oficina'),(30,30,'Julian','Bellinelli','Representante Ventas'),(31,31,'Mariko','Kishi','Representante Ventas'),(32,1,'Marcos','Magaña','Director General'),(33,2,'Ruben','López','Subdirector Marketing'),(34,3,'Alberto','Soria','Subdirector Ventas'),(35,4,'Maria','Solís','Secretaria'),(36,5,'Felipe','Rosas','Representante Ventas'),(37,6,'Juan Carlos','Ortiz','Representante Ventas'),(38,7,'Carlos','Soria','Director Oficina'),(39,8,'Mariano','López','Representante Ventas'),(40,9,'Lucio','Campoamor','Representante Ventas'),(41,10,'Hilario','Rodriguez','Representante Ventas'),(42,11,'Emmanuel','Magaña','Director Oficina'),(43,12,'José Manuel','Martinez','Representante Ventas'),(44,13,'David','Palma','Representante Ventas'),(45,14,'Oscar','Palma','Representante Ventas'),(46,15,'Francois','Fignon','Director Oficina'),(47,16,'Lionel','Narvaez','Representante Ventas'),(48,17,'Laurent','Serra','Representante Ventas'),(49,18,'Michael','Bolton','Director Oficina'),(50,19,'Walter Santiago','Sanchez','Representante Ventas'),(51,20,'Hilary','Washington','Director Oficina'),(52,21,'Marcus','Paxton','Representante Ventas'),(53,22,'Lorena','Paxton','Representante Ventas'),(54,23,'Nei','Nishikori','Director Oficina'),(55,24,'Narumi','Riko','Representante Ventas'),(56,25,'Takuma','Nomura','Representante Ventas'),(57,26,'Amy','Johnson','Director Oficina'),(58,27,'Larry','Westfalls','Representante Ventas'),(59,28,'John','Walton','Representante Ventas'),(60,29,'Kevin','Fallmer','Director Oficina'),(61,30,'Julian','Bellinelli','Representante Ventas'),(62,31,'Mariko','Kishi','Representante Ventas');
/*!40000 ALTER TABLE `dim_empleado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_oficina`
--

DROP TABLE IF EXISTS `dim_oficina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_oficina` (
  `id_oficina_dim` int NOT NULL AUTO_INCREMENT,
  `id_oficina` int DEFAULT NULL,
  `ciudad` varchar(30) DEFAULT NULL,
  `pais` varchar(50) DEFAULT NULL,
  `region` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_oficina_dim`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_oficina`
--

LOCK TABLES `dim_oficina` WRITE;
/*!40000 ALTER TABLE `dim_oficina` DISABLE KEYS */;
INSERT INTO `dim_oficina` VALUES (1,1,'Barcelona','España','Barcelona'),(2,2,'Boston','EEUU','MA'),(3,3,'Londres','Inglaterra','EMEA'),(4,4,'Madrid','España','Madrid'),(5,5,'Paris','Francia','EMEA'),(6,6,'San Francisco','EEUU','CA'),(7,7,'Sydney','Australia','APAC'),(8,8,'Talavera de la Reina','España','Castilla-La Mancha'),(9,9,'Tokyo','Japón','Chiyoda-Ku'),(16,1,'Barcelona','España','Barcelona'),(17,2,'Boston','EEUU','MA'),(18,3,'Londres','Inglaterra','EMEA'),(19,4,'Madrid','España','Madrid'),(20,5,'Paris','Francia','EMEA'),(21,6,'San Francisco','EEUU','CA'),(22,7,'Sydney','Australia','APAC'),(23,8,'Talavera de la Reina','España','Castilla-La Mancha'),(24,9,'Tokyo','Japón','Chiyoda-Ku');
/*!40000 ALTER TABLE `dim_oficina` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_producto`
--

DROP TABLE IF EXISTS `dim_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_producto` (
  `id_producto_dim` int NOT NULL AUTO_INCREMENT,
  `id_producto` varchar(15) DEFAULT NULL,
  `nombre` varchar(70) DEFAULT NULL,
  `categoria` int DEFAULT NULL,
  `proveedor` varchar(50) DEFAULT NULL,
  `precio_venta` decimal(15,2) DEFAULT NULL,
  PRIMARY KEY (`id_producto_dim`)
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_producto`
--

LOCK TABLES `dim_producto` WRITE;
/*!40000 ALTER TABLE `dim_producto` DISABLE KEYS */;
INSERT INTO `dim_producto` VALUES (1,'11679','Sierra de Poda 400MM',1,'HiperGarden Tools',14.00),(2,'21636','Pala',1,'HiperGarden Tools',14.00),(3,'22225','Rastrillo de Jardín',1,'HiperGarden Tools',12.00),(4,'30310','Azadón',1,'HiperGarden Tools',12.00),(5,'AR-001','Ajedrea',2,'Murcia Seasons',1.00),(6,'AR-002','Lavándula Dentata',2,'Murcia Seasons',1.00),(7,'AR-003','Mejorana',2,'Murcia Seasons',1.00),(8,'AR-004','Melissa',2,'Murcia Seasons',1.00),(9,'AR-005','Mentha Sativa',2,'Murcia Seasons',1.00),(10,'AR-006','Petrosilium Hortense (Peregil)',2,'Murcia Seasons',1.00),(11,'AR-007','Salvia Mix',2,'Murcia Seasons',1.00),(12,'AR-008','Thymus Citriodra (Tomillo limón)',2,'Murcia Seasons',1.00),(13,'AR-009','Thymus Vulgaris',2,'Murcia Seasons',1.00),(14,'AR-010','Santolina Chamaecyparys',2,'Murcia Seasons',1.00),(15,'FR-1','Expositor Cítricos Mix',3,'Frutales Talavera S.A',7.00),(16,'FR-10','Limonero 2 años injerto',3,'NaranjasValencianas.com',7.00),(17,'FR-100','Nectarina',3,'Frutales Talavera S.A',11.00),(18,'FR-101','Nogal',3,'Frutales Talavera S.A',13.00),(19,'FR-102','Olea-Olivos',3,'Frutales Talavera S.A',18.00),(20,'FR-103','Olea-Olivos',3,'Frutales Talavera S.A',25.00),(21,'FR-104','Olea-Olivos',3,'Frutales Talavera S.A',49.00),(22,'FR-105','Olea-Olivos',3,'Frutales Talavera S.A',70.00),(23,'FR-106','Peral',3,'Frutales Talavera S.A',11.00),(24,'FR-107','Peral',3,'Frutales Talavera S.A',22.00),(25,'FR-108','Peral',3,'Frutales Talavera S.A',32.00),(26,'FR-11','Limonero 30/40',3,'NaranjasValencianas.com',100.00),(27,'FR-12','Kunquat',3,'NaranjasValencianas.com',21.00),(28,'FR-13','Kunquat EXTRA con FRUTA',3,'NaranjasValencianas.com',57.00),(29,'FR-14','Calamondin Mini',3,'Frutales Talavera S.A',10.00),(30,'FR-15','Calamondin Copa',3,'Frutales Talavera S.A',25.00),(31,'FR-16','Calamondin Copa EXTRA con FRUTA',3,'Frutales Talavera S.A',45.00),(32,'FR-17','Rosal bajo 1ª',3,'Frutales Talavera S.A',2.00),(33,'FR-18','ROSAL TREPADOR',3,'Frutales Talavera S.A',4.00),(34,'OR-127','Planta Ornamental A1',4,'Viveros del Sureste',4.00),(35,'OR-141','Planta Ornamental B2',4,'Viveros del Sureste',4.00),(36,'OR-157','Hiedra Decorativa',4,'Murcia Seasons',10.00),(37,'OR-208','Seto Vivo',4,'Viveros del Sureste',4.00),(38,'OR-213','Bonsai Selección',4,'Garden Center',266.00),(39,'OR-227','Palmera Enana',4,'Viveros del Sureste',64.00),(40,'OR-241','Arbusto Decorativo',4,'Garden Center',19.00),(41,'OR-247','Ejemplar Especial',4,'Viveros del Sureste',462.00),(42,'OR-99','Flor de Temporada',4,'Murcia Seasons',14.00),(64,'11679','Sierra de Poda 400MM',1,'HiperGarden Tools',14.00),(65,'21636','Pala',1,'HiperGarden Tools',14.00),(66,'22225','Rastrillo de Jardín',1,'HiperGarden Tools',12.00),(67,'30310','Azadón',1,'HiperGarden Tools',12.00),(68,'AR-001','Ajedrea',2,'Murcia Seasons',1.00),(69,'AR-002','Lavándula Dentata',2,'Murcia Seasons',1.00),(70,'AR-003','Mejorana',2,'Murcia Seasons',1.00),(71,'AR-004','Melissa',2,'Murcia Seasons',1.00),(72,'AR-005','Mentha Sativa',2,'Murcia Seasons',1.00),(73,'AR-006','Petrosilium Hortense (Peregil)',2,'Murcia Seasons',1.00),(74,'AR-007','Salvia Mix',2,'Murcia Seasons',1.00),(75,'AR-008','Thymus Citriodra (Tomillo limón)',2,'Murcia Seasons',1.00),(76,'AR-009','Thymus Vulgaris',2,'Murcia Seasons',1.00),(77,'AR-010','Santolina Chamaecyparys',2,'Murcia Seasons',1.00),(78,'FR-1','Expositor Cítricos Mix',3,'Frutales Talavera S.A',7.00),(79,'FR-10','Limonero 2 años injerto',3,'NaranjasValencianas.com',7.00),(80,'FR-100','Nectarina',3,'Frutales Talavera S.A',11.00),(81,'FR-101','Nogal',3,'Frutales Talavera S.A',13.00),(82,'FR-102','Olea-Olivos',3,'Frutales Talavera S.A',18.00),(83,'FR-103','Olea-Olivos',3,'Frutales Talavera S.A',25.00),(84,'FR-104','Olea-Olivos',3,'Frutales Talavera S.A',49.00),(85,'FR-105','Olea-Olivos',3,'Frutales Talavera S.A',70.00),(86,'FR-106','Peral',3,'Frutales Talavera S.A',11.00),(87,'FR-107','Peral',3,'Frutales Talavera S.A',22.00),(88,'FR-108','Peral',3,'Frutales Talavera S.A',32.00),(89,'FR-11','Limonero 30/40',3,'NaranjasValencianas.com',100.00),(90,'FR-12','Kunquat',3,'NaranjasValencianas.com',21.00),(91,'FR-13','Kunquat EXTRA con FRUTA',3,'NaranjasValencianas.com',57.00),(92,'FR-14','Calamondin Mini',3,'Frutales Talavera S.A',10.00),(93,'FR-15','Calamondin Copa',3,'Frutales Talavera S.A',25.00),(94,'FR-16','Calamondin Copa EXTRA con FRUTA',3,'Frutales Talavera S.A',45.00),(95,'FR-17','Rosal bajo 1ª',3,'Frutales Talavera S.A',2.00),(96,'FR-18','ROSAL TREPADOR',3,'Frutales Talavera S.A',4.00),(97,'OR-127','Planta Ornamental A1',4,'Viveros del Sureste',4.00),(98,'OR-141','Planta Ornamental B2',4,'Viveros del Sureste',4.00),(99,'OR-157','Hiedra Decorativa',4,'Murcia Seasons',10.00),(100,'OR-208','Seto Vivo',4,'Viveros del Sureste',4.00),(101,'OR-213','Bonsai Selección',4,'Garden Center',266.00),(102,'OR-227','Palmera Enana',4,'Viveros del Sureste',64.00),(103,'OR-241','Arbusto Decorativo',4,'Garden Center',19.00),(104,'OR-247','Ejemplar Especial',4,'Viveros del Sureste',462.00),(105,'OR-99','Flor de Temporada',4,'Murcia Seasons',14.00);
/*!40000 ALTER TABLE `dim_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_tiempo`
--

DROP TABLE IF EXISTS `dim_tiempo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_tiempo` (
  `id_tiempo` int NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `anio` int DEFAULT NULL,
  `mes` int DEFAULT NULL,
  `nombre_mes` varchar(20) DEFAULT NULL,
  `trimestre` int DEFAULT NULL,
  PRIMARY KEY (`id_tiempo`)
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_tiempo`
--

LOCK TABLES `dim_tiempo` WRITE;
/*!40000 ALTER TABLE `dim_tiempo` DISABLE KEYS */;
INSERT INTO `dim_tiempo` VALUES (1,'2006-01-17',2006,1,'January',1),(2,'2007-10-23',2007,10,'October',4),(3,'2008-06-20',2008,6,'June',2),(4,'2009-01-20',2009,1,'January',1),(5,'2008-11-09',2008,11,'November',4),(6,'2008-12-22',2008,12,'December',4),(7,'2009-01-15',2009,1,'January',1),(8,'2009-01-20',2009,1,'January',1),(9,'2009-01-22',2009,1,'January',1),(10,'2009-01-12',2009,1,'January',1),(11,'2009-01-02',2009,1,'January',1),(12,'2009-01-09',2009,1,'January',1),(13,'2009-01-06',2009,1,'January',1),(14,'2009-01-08',2009,1,'January',1),(15,'2009-01-05',2009,1,'January',1),(16,'2009-01-18',2009,1,'January',1),(17,'2009-01-20',2009,1,'January',1),(18,'2009-01-09',2009,1,'January',1),(19,'2009-01-11',2009,1,'January',1),(20,'2008-12-30',2008,12,'December',4),(21,'2008-07-14',2008,7,'July',3),(22,'2009-02-02',2009,2,'February',1),(23,'2009-02-06',2009,2,'February',1),(24,'2009-02-07',2009,2,'February',1),(25,'2009-02-10',2009,2,'February',1),(26,'2008-08-01',2008,8,'August',3),(27,'2008-08-03',2008,8,'August',3),(28,'2008-09-04',2008,9,'September',3),(29,'2007-01-07',2007,1,'January',1),(30,'2007-05-20',2007,5,'May',2),(31,'2007-06-20',2007,6,'June',2),(32,'2008-03-10',2008,3,'March',1),(33,'2008-10-15',2008,10,'October',4),(34,'2008-11-03',2008,11,'November',4),(35,'2009-03-05',2009,3,'March',1),(36,'2009-03-06',2009,3,'March',1),(37,'2009-03-09',2009,3,'March',1),(38,'2009-03-12',2009,3,'March',1),(39,'2009-03-22',2009,3,'March',1),(40,'2009-03-25',2009,3,'March',1),(41,'2009-03-26',2009,3,'March',1),(42,'2009-04-01',2009,4,'April',2),(43,'2009-04-03',2009,4,'April',2),(44,'2009-04-15',2009,4,'April',2),(64,'2006-01-17',2006,1,'January',1),(65,'2007-10-23',2007,10,'October',4),(66,'2008-06-20',2008,6,'June',2),(67,'2009-01-20',2009,1,'January',1),(68,'2008-11-09',2008,11,'November',4),(69,'2008-12-22',2008,12,'December',4),(70,'2009-01-15',2009,1,'January',1),(71,'2009-01-20',2009,1,'January',1),(72,'2009-01-22',2009,1,'January',1),(73,'2009-01-12',2009,1,'January',1),(74,'2009-01-02',2009,1,'January',1),(75,'2009-01-09',2009,1,'January',1),(76,'2009-01-06',2009,1,'January',1),(77,'2009-01-08',2009,1,'January',1),(78,'2009-01-05',2009,1,'January',1),(79,'2009-01-18',2009,1,'January',1),(80,'2009-01-20',2009,1,'January',1),(81,'2009-01-09',2009,1,'January',1),(82,'2009-01-11',2009,1,'January',1),(83,'2008-12-30',2008,12,'December',4),(84,'2008-07-14',2008,7,'July',3),(85,'2009-02-02',2009,2,'February',1),(86,'2009-02-06',2009,2,'February',1),(87,'2009-02-07',2009,2,'February',1),(88,'2009-02-10',2009,2,'February',1),(89,'2008-08-01',2008,8,'August',3),(90,'2008-08-03',2008,8,'August',3),(91,'2008-09-04',2008,9,'September',3),(92,'2007-01-07',2007,1,'January',1),(93,'2007-05-20',2007,5,'May',2),(94,'2007-06-20',2007,6,'June',2),(95,'2008-03-10',2008,3,'March',1),(96,'2008-10-15',2008,10,'October',4),(97,'2008-11-03',2008,11,'November',4),(98,'2009-03-05',2009,3,'March',1),(99,'2009-03-06',2009,3,'March',1),(100,'2009-03-09',2009,3,'March',1),(101,'2009-03-12',2009,3,'March',1),(102,'2009-03-22',2009,3,'March',1),(103,'2009-03-25',2009,3,'March',1),(104,'2009-03-26',2009,3,'March',1),(105,'2009-04-01',2009,4,'April',2),(106,'2009-04-03',2009,4,'April',2),(107,'2009-04-15',2009,4,'April',2);
/*!40000 ALTER TABLE `dim_tiempo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empleado`
--

DROP TABLE IF EXISTS `empleado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empleado` (
  `ID_empleado` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `apellido1` varchar(50) NOT NULL,
  `apellido2` varchar(50) DEFAULT NULL,
  `extension` varchar(10) NOT NULL,
  `email` varchar(100) NOT NULL,
  `ID_oficina` int NOT NULL,
  `ID_jefe` int DEFAULT NULL,
  `puesto` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID_empleado`),
  KEY `ID_oficina` (`ID_oficina`),
  KEY `ID_jefe` (`ID_jefe`),
  CONSTRAINT `empleado_ibfk_1` FOREIGN KEY (`ID_oficina`) REFERENCES `oficina` (`ID_oficina`),
  CONSTRAINT `empleado_ibfk_2` FOREIGN KEY (`ID_jefe`) REFERENCES `empleado` (`ID_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleado`
--

LOCK TABLES `empleado` WRITE;
/*!40000 ALTER TABLE `empleado` DISABLE KEYS */;
INSERT INTO `empleado` VALUES (1,'Marcos','Magaña','Perez','3897','marcos@jardineria.es',8,NULL,'Director General'),(2,'Ruben','López','Martinez','2899','rlopez@jardineria.es',8,1,'Subdirector Marketing'),(3,'Alberto','Soria','Carrasco','2837','asoria@jardineria.es',8,2,'Subdirector Ventas'),(4,'Maria','Solís','Jerez','2847','msolis@jardineria.es',8,2,'Secretaria'),(5,'Felipe','Rosas','Marquez','2844','frosas@jardineria.es',8,3,'Representante Ventas'),(6,'Juan Carlos','Ortiz','Serrano','2845','cortiz@jardineria.es',8,3,'Representante Ventas'),(7,'Carlos','Soria','Jimenez','2444','csoria@jardineria.es',4,3,'Director Oficina'),(8,'Mariano','López','Murcia','2442','mlopez@jardineria.es',4,7,'Representante Ventas'),(9,'Lucio','Campoamor','Martín','2442','lcampoamor@jardineria.es',4,7,'Representante Ventas'),(10,'Hilario','Rodriguez','Huertas','2444','hrodriguez@jardineria.es',4,7,'Representante Ventas'),(11,'Emmanuel','Magaña','Perez','2518','manu@jardineria.es',1,3,'Director Oficina'),(12,'José Manuel','Martinez','De la Osa','2519','jmmart@hotmail.es',1,11,'Representante Ventas'),(13,'David','Palma','Aceituno','2519','dpalma@jardineria.es',1,11,'Representante Ventas'),(14,'Oscar','Palma','Aceituno','2519','opalma@jardineria.es',1,11,'Representante Ventas'),(15,'Francois','Fignon',NULL,'9981','ffignon@gardening.com',5,3,'Director Oficina'),(16,'Lionel','Narvaez',NULL,'9982','lnarvaez@gardening.com',5,15,'Representante Ventas'),(17,'Laurent','Serra',NULL,'9982','lserra@gardening.com',5,15,'Representante Ventas'),(18,'Michael','Bolton',NULL,'7454','mbolton@gardening.com',6,3,'Director Oficina'),(19,'Walter Santiago','Sanchez','Lopez','7454','wssanchez@gardening.com',6,18,'Representante Ventas'),(20,'Hilary','Washington',NULL,'7565','hwashington@gardening.com',2,3,'Director Oficina'),(21,'Marcus','Paxton',NULL,'7565','mpaxton@gardening.com',2,20,'Representante Ventas'),(22,'Lorena','Paxton',NULL,'7665','lpaxton@gardening.com',2,20,'Representante Ventas'),(23,'Nei','Nishikori',NULL,'8734','nnishikori@gardening.com',9,3,'Director Oficina'),(24,'Narumi','Riko',NULL,'8734','nriko@gardening.com',9,23,'Representante Ventas'),(25,'Takuma','Nomura',NULL,'8735','tnomura@gardening.com',9,23,'Representante Ventas'),(26,'Amy','Johnson',NULL,'3321','ajohnson@gardening.com',3,3,'Director Oficina'),(27,'Larry','Westfalls',NULL,'3322','lwestfalls@gardening.com',3,26,'Representante Ventas'),(28,'John','Walton',NULL,'3322','jwalton@gardening.com',3,26,'Representante Ventas'),(29,'Kevin','Fallmer',NULL,'3210','kfalmer@gardening.com',7,3,'Director Oficina'),(30,'Julian','Bellinelli',NULL,'3211','jbellinelli@gardening.com',7,29,'Representante Ventas'),(31,'Mariko','Kishi',NULL,'3211','mkishi@gardening.com',7,29,'Representante Ventas');
/*!40000 ALTER TABLE `empleado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fact_ventas`
--

DROP TABLE IF EXISTS `fact_ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fact_ventas` (
  `id_fact` int NOT NULL AUTO_INCREMENT,
  `id_tiempo` int DEFAULT NULL,
  `id_cliente_dim` int DEFAULT NULL,
  `id_producto_dim` int DEFAULT NULL,
  `id_empleado_dim` int DEFAULT NULL,
  `id_categoria_dim` int DEFAULT NULL,
  `id_oficina_dim` int DEFAULT NULL,
  `cantidad` int DEFAULT NULL,
  `precio_unitario` decimal(15,2) DEFAULT NULL,
  `total` decimal(15,2) DEFAULT NULL,
  PRIMARY KEY (`id_fact`),
  KEY `id_tiempo` (`id_tiempo`),
  KEY `id_categoria_dim` (`id_categoria_dim`),
  KEY `id_cliente_dim` (`id_cliente_dim`),
  KEY `id_producto_dim` (`id_producto_dim`),
  KEY `id_empleado_dim` (`id_empleado_dim`),
  KEY `id_oficina_dim` (`id_oficina_dim`),
  CONSTRAINT `fact_ventas_ibfk_1` FOREIGN KEY (`id_tiempo`) REFERENCES `dim_tiempo` (`id_tiempo`),
  CONSTRAINT `fact_ventas_ibfk_2` FOREIGN KEY (`id_categoria_dim`) REFERENCES `dim_categoria` (`id_categoria_dim`),
  CONSTRAINT `fact_ventas_ibfk_3` FOREIGN KEY (`id_cliente_dim`) REFERENCES `dim_cliente` (`id_cliente_dim`),
  CONSTRAINT `fact_ventas_ibfk_4` FOREIGN KEY (`id_producto_dim`) REFERENCES `dim_producto` (`id_producto_dim`),
  CONSTRAINT `fact_ventas_ibfk_5` FOREIGN KEY (`id_empleado_dim`) REFERENCES `dim_empleado` (`id_empleado_dim`),
  CONSTRAINT `fact_ventas_ibfk_6` FOREIGN KEY (`id_oficina_dim`) REFERENCES `dim_oficina` (`id_oficina_dim`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fact_ventas`
--

LOCK TABLES `fact_ventas` WRITE;
/*!40000 ALTER TABLE `fact_ventas` DISABLE KEYS */;
INSERT INTO `fact_ventas` VALUES (1,1,1,1,1,1,1,5,10000.00,50000.00);
/*!40000 ALTER TABLE `fact_ventas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oficina`
--

DROP TABLE IF EXISTS `oficina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oficina` (
  `ID_oficina` int NOT NULL AUTO_INCREMENT,
  `Descripcion` varchar(50) NOT NULL,
  `ciudad` varchar(30) NOT NULL,
  `pais` varchar(50) NOT NULL,
  `region` varchar(50) DEFAULT NULL,
  `codigo_postal` varchar(10) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `linea_direccion1` varchar(50) NOT NULL,
  `linea_direccion2` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID_oficina`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oficina`
--

LOCK TABLES `oficina` WRITE;
/*!40000 ALTER TABLE `oficina` DISABLE KEYS */;
INSERT INTO `oficina` VALUES (1,'BCN-ES','Barcelona','España','Barcelona','08019','+34 93 3561182','Avenida Diagonal, 38','3A escalera Derecha'),(2,'BOS-USA','Boston','EEUU','MA','02108','+1 215 837 0825','1550 Court Place','Suite 102'),(3,'LON-UK','Londres','Inglaterra','EMEA','EC2N 1HN','+44 20 78772041','52 Old Broad Street','Ground Floor'),(4,'MAD-ES','Madrid','España','Madrid','28032','+34 91 7514487','Bulevar Indalecio Prieto, 32',NULL),(5,'PAR-FR','Paris','Francia','EMEA','75017','+33 14 723 4404','29 Rue Jouffroy d\'abbans',NULL),(6,'SFC-USA','San Francisco','EEUU','CA','94080','+1 650 219 4782','100 Market Street','Suite 300'),(7,'SYD-AU','Sydney','Australia','APAC','NSW 2010','+61 2 9264 2451','5-11 Wentworth Avenue','Floor #2'),(8,'TAL-ES','Talavera de la Reina','España','Castilla-La Mancha','45632','+34 925 867231','Francisco Aguirre, 32','5º piso (exterior)'),(9,'TOK-JP','Tokyo','Japón','Chiyoda-Ku','102-8578','+81 33 224 5000','4-1 Kioicho',NULL);
/*!40000 ALTER TABLE `oficina` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pago`
--

DROP TABLE IF EXISTS `pago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pago` (
  `ID_cliente` int NOT NULL,
  `forma_pago` varchar(40) NOT NULL,
  `id_transaccion` varchar(50) NOT NULL,
  `fecha_pago` date NOT NULL,
  `total` decimal(15,2) NOT NULL,
  PRIMARY KEY (`ID_cliente`,`id_transaccion`),
  CONSTRAINT `pago_ibfk_1` FOREIGN KEY (`ID_cliente`) REFERENCES `cliente` (`ID_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pago`
--

LOCK TABLES `pago` WRITE;
/*!40000 ALTER TABLE `pago` DISABLE KEYS */;
INSERT INTO `pago` VALUES (1,'PayPal','ak-std-000001','2008-11-10',2000.00),(1,'PayPal','ak-std-000002','2008-12-10',2000.00),(3,'PayPal','ak-std-000003','2009-01-16',5000.00),(9,'PayPal','ak-std-000013','2009-01-06',929.00),(13,'PayPal','ak-std-000014','2008-08-04',2246.00),(16,'PayPal','ak-std-000017','2009-02-16',4399.00),(28,'PayPal','ak-std-000026','2006-05-26',1171.00);
/*!40000 ALTER TABLE `pago` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `ID_pedido` int NOT NULL AUTO_INCREMENT,
  `fecha_pedido` date NOT NULL,
  `fecha_esperada` date NOT NULL,
  `fecha_entrega` date DEFAULT NULL,
  `estado` varchar(15) NOT NULL,
  `comentarios` text,
  `ID_cliente` int NOT NULL,
  PRIMARY KEY (`ID_pedido`),
  KEY `ID_cliente` (`ID_cliente`),
  CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`ID_cliente`) REFERENCES `cliente` (`ID_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido`
--

LOCK TABLES `pedido` WRITE;
/*!40000 ALTER TABLE `pedido` DISABLE KEYS */;
INSERT INTO `pedido` VALUES (1,'2006-01-17','2006-01-19','2006-01-19','Entregado','Pagado a plazos',5),(2,'2007-10-23','2007-10-28','2007-10-26','Entregado','La entrega llegó antes de lo esperado',5),(3,'2008-06-20','2008-06-25',NULL,'Rechazado','Límite de crédito superado',5),(4,'2009-01-20','2009-01-26',NULL,'Pendiente',NULL,5),(5,'2008-11-09','2008-11-14','2008-11-14','Entregado','El cliente paga la mitad con tarjeta y la otra mitad con efectivo, se le realizan dos facturas',1),(6,'2008-12-22','2008-12-27','2008-12-28','Entregado','El cliente comprobó la integridad del paquete, todo correcto',1),(7,'2009-01-15','2009-01-20',NULL,'Pendiente','El cliente llama para confirmar la fecha - Esperando al proveedor',3),(8,'2009-01-20','2009-01-27',NULL,'Pendiente','El cliente requiere entrega de 16:00 a 22:00',1),(9,'2009-01-22','2009-01-27',NULL,'Pendiente','El cliente requiere entrega de 9:00 a 13:00',1),(10,'2009-01-12','2009-01-14','2009-01-15','Entregado',NULL,7),(11,'2009-01-02','2009-01-02',NULL,'Rechazado','Mal pago',7),(12,'2009-01-09','2009-01-12','2009-01-11','Entregado',NULL,7),(13,'2009-01-06','2009-01-07','2009-01-15','Entregado',NULL,7),(14,'2009-01-08','2009-01-09','2009-01-11','Entregado','Mal estado',7),(15,'2009-01-05','2009-01-06','2009-01-07','Entregado',NULL,9),(16,'2009-01-18','2009-02-12',NULL,'Pendiente','Entregar en Murcia',9),(17,'2009-01-20','2009-02-15',NULL,'Pendiente',NULL,9),(18,'2009-01-09','2009-01-09','2009-01-09','Rechazado','Mal pago',9),(19,'2009-01-11','2009-01-11','2009-01-13','Entregado',NULL,9),(20,'2008-12-30','2009-01-10',NULL,'Rechazado','Pedido anulado por el cliente',5),(21,'2008-07-14','2008-07-31','2008-07-25','Entregado',NULL,14),(22,'2009-02-02','2009-02-08',NULL,'Rechazado','Cliente sin saldo en cuenta asociada',1),(23,'2009-02-06','2009-02-12',NULL,'Rechazado','Cliente anula operación para adquirir más producto',3),(24,'2009-02-07','2009-02-13',NULL,'Entregado','Pedido aparece como entregado pero sin fecha exacta',3),(25,'2009-02-10','2009-02-17','2009-02-20','Entregado','Cliente se queja de la espera asociada al producto',3),(26,'2008-08-01','2008-09-01','2008-09-01','Rechazado','Cliente no está conforme con el pedido',14),(27,'2008-08-03','2008-09-03','2008-08-31','Entregado',NULL,13),(28,'2008-09-04','2008-09-30','2008-10-04','Rechazado','Rechazado por llegar 5 días tarde',13),(29,'2007-01-07','2007-01-19','2007-01-27','Entregado','Entrega tardía, cliente presenta reclamación',4),(30,'2007-05-20','2007-05-28',NULL,'Rechazado','Pedido anulado por el cliente',4),(31,'2007-06-20','2008-06-28','2008-06-28','Entregado','Pagado a plazos',4),(32,'2008-03-10','2009-03-20',NULL,'Rechazado','Límite de crédito superado',4),(33,'2008-10-15','2008-12-15','2008-12-10','Entregado',NULL,14),(34,'2008-11-03','2009-11-13',NULL,'Pendiente','El pedido nunca llegó a destino',4),(35,'2009-03-05','2009-03-06','2009-03-07','Entregado',NULL,19),(36,'2009-03-06','2009-03-07','2009-03-09','Pendiente',NULL,19),(37,'2009-03-09','2009-03-10','2009-03-13','Rechazado',NULL,19),(38,'2009-03-12','2009-03-13','2009-03-13','Entregado',NULL,19),(39,'2009-03-22','2009-03-23','2009-03-27','Entregado',NULL,19),(40,'2009-03-25','2009-03-26','2009-03-28','Pendiente',NULL,23),(41,'2009-03-26','2009-03-27','2009-03-30','Pendiente',NULL,23),(42,'2009-04-01','2009-03-04','2009-03-07','Entregado',NULL,23),(43,'2009-04-03','2009-03-04','2009-03-05','Rechazado',NULL,23),(44,'2009-04-15','2009-03-17','2009-03-17','Entregado',NULL,23);
/*!40000 ALTER TABLE `pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `ID_producto` varchar(15) NOT NULL,
  `nombre` varchar(70) NOT NULL,
  `Categoria` int NOT NULL,
  `dimensiones` varchar(25) DEFAULT NULL,
  `proveedor` varchar(50) DEFAULT NULL,
  `descripcion` text,
  `cantidad_en_stock` smallint NOT NULL,
  `precio_venta` decimal(15,2) NOT NULL,
  `precio_proveedor` decimal(15,2) DEFAULT NULL,
  PRIMARY KEY (`ID_producto`),
  KEY `Categoria` (`Categoria`),
  CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`Categoria`) REFERENCES `Categoria_producto` (`Id_Categoria`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES ('11679','Sierra de Poda 400MM',1,'0,258','HiperGarden Tools','Gracias a la poda se consigue manipular un poco la naturaleza...',15,14.00,11.00),('21636','Pala',1,'0,156','HiperGarden Tools','Palas de acero con cresta de corte en la punta...',15,14.00,13.00),('22225','Rastrillo de Jardín',1,'1,064','HiperGarden Tools','Fabuloso rastillo que le ayudará a eliminar piedras...',15,12.00,11.00),('30310','Azadón',1,'0,168','HiperGarden Tools','Longitud: 24cm. Herramienta fabricada en acero...',15,12.00,11.00),('AR-001','Ajedrea',2,'15-20','Murcia Seasons','Planta aromática que fresca se utiliza para condimentar carnes...',140,1.00,0.00),('AR-002','Lavándula Dentata',2,'15-20','Murcia Seasons','Espliego de jardín, Alhucema rizada. Propiedades calmantes.',140,1.00,0.00),('AR-003','Mejorana',2,'15-20','Murcia Seasons','Origanum majorana. Sabor parecido al tomillo.',140,1.00,0.00),('AR-004','Melissa',2,'15-20','Murcia Seasons','Planta perenne conocida por su olor a limón.',140,1.00,0.00),('AR-005','Mentha Sativa',2,'15-20','Murcia Seasons','Hierbabuena. Muy aromática y cultivada extensamente.',140,1.00,0.00),('AR-006','Petrosilium Hortense (Peregil)',2,'15-20','Murcia Seasons','Perejil, Perejil rizado. Origen Mediterráneo.',140,1.00,0.00),('AR-007','Salvia Mix',2,'15-20','Murcia Seasons','Pequeño arbusto que llega hasta el metro de alto.',140,1.00,0.00),('AR-008','Thymus Citriodra (Tomillo limón)',2,'15-20','Murcia Seasons','Arbustillo bajo. Intenso aroma cítrico.',140,1.00,0.00),('AR-009','Thymus Vulgaris',2,'15-20','Murcia Seasons','Tomillo común. Uso medicinal y culinario.',140,1.00,0.00),('AR-010','Santolina Chamaecyparys',2,'15-20','Murcia Seasons','',140,1.00,0.00),('FR-1','Expositor Cítricos Mix',3,'100-120','Frutales Talavera S.A','',15,7.00,5.00),('FR-10','Limonero 2 años injerto',3,'','NaranjasValencianas.com','El limonero, pertenece al grupo de los cítricos...',15,7.00,5.00),('FR-100','Nectarina',3,'8/10','Frutales Talavera S.A','Árbol derivado por mutación de los melocotoneros.',50,11.00,8.00),('FR-101','Nogal',3,'8/10','Frutales Talavera S.A','',50,13.00,10.00),('FR-102','Olea-Olivos',3,'8/10','Frutales Talavera S.A','Origen en las costas de Siria, Líbano e Israel.',50,18.00,14.00),('FR-103','Olea-Olivos',3,'10/12','Frutales Talavera S.A','Olivo de mayor tamaño.',50,25.00,20.00),('FR-104','Olea-Olivos',3,'12/4','Frutales Talavera S.A','Olivo calibre superior.',50,49.00,39.00),('FR-105','Olea-Olivos',3,'14/16','Frutales Talavera S.A','Olivo de gran porte.',50,70.00,56.00),('FR-106','Peral',3,'8/10','Frutales Talavera S.A','Árbol piramidal de hasta 20 metros.',50,11.00,8.00),('FR-107','Peral',3,'10/12','Frutales Talavera S.A','Peral de crecimiento medio.',50,22.00,17.00),('FR-108','Peral',3,'12/14','Frutales Talavera S.A','Peral maduro.',50,32.00,25.00),('FR-11','Limonero 30/40',3,'','NaranjasValencianas.com','Limonero joven de alta calidad.',15,100.00,80.00),('FR-12','Kunquat',3,'','NaranjasValencianas.com','Cítrico pequeño con cáscara comestible.',15,21.00,16.00),('FR-13','Kunquat EXTRA con FRUTA',3,'150-170','NaranjasValencianas.com','Variedad con fruta ya presente.',15,57.00,45.00),('FR-14','Calamondin Mini',3,'','Frutales Talavera S.A','Pequeño arbolito de copa densa.',15,10.00,8.00),('FR-15','Calamondin Copa',3,'','Frutales Talavera S.A','Calamondin formado en copa.',15,25.00,20.00),('FR-16','Calamondin Copa EXTRA con FRUTA',3,'100-120','Frutales Talavera S.A','Calamondin de alta calidad.',15,45.00,36.00),('FR-17','Rosal bajo 1ª',3,'','Frutales Talavera S.A','En maceta, inicio de brotación.',15,2.00,1.00),('FR-18','ROSAL TREPADOR',3,'','Frutales Talavera S.A','',350,4.00,3.00),('OR-127','Planta Ornamental A1',4,'20-30','Viveros del Sureste','Planta decorativa de exterior.',200,4.00,2.50),('OR-141','Planta Ornamental B2',4,'15-25','Viveros del Sureste','Ideal para interiores iluminados.',150,4.00,2.00),('OR-157','Hiedra Decorativa',4,'Colgante','Murcia Seasons','Planta trepadora muy resistente.',120,10.00,6.00),('OR-208','Seto Vivo',4,'40-50','Viveros del Sureste','Ideal para delimitación de jardines.',500,4.00,1.50),('OR-213','Bonsai Selección',4,'30-40','Garden Center','Árbol miniatura con cuidados especiales.',15,266.00,180.00),('OR-227','Palmera Enana',4,'80-100','Viveros del Sureste','Perfecta para maceteros grandes.',50,64.00,45.00),('OR-241','Arbusto Decorativo',4,'50-60','Garden Center','Resistente a climas secos.',100,19.00,12.00),('OR-247','Ejemplar Especial',4,'150-200','Viveros del Sureste','Planta de gran porte y valor ornamental.',20,462.00,310.00),('OR-99','Flor de Temporada',4,'10-15','Murcia Seasons','Variedad de colores mixtos.',300,14.00,8.00);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'actividad2'
--
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-26 20:00:52
