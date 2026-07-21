CREATE DATABASE  IF NOT EXISTS `at_catering` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `at_catering`;
-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: at_catering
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
-- Table structure for table `alerta_vencimiento`
--

DROP TABLE IF EXISTS `alerta_vencimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alerta_vencimiento` (
  `codAlertaVencimiento` int(11) NOT NULL,
  `nivelUrgencia` varchar(45) NOT NULL,
  `Control_Vencimiento_codControl` int(11) NOT NULL,
  PRIMARY KEY (`codAlertaVencimiento`),
  KEY `fk_Alerta_Vencimiento_Control_Vencimiento1_idx` (`Control_Vencimiento_codControl`),
  CONSTRAINT `fk_Alerta_Vencimiento_Control_Vencimiento1` FOREIGN KEY (`Control_Vencimiento_codControl`) REFERENCES `control_vencimiento` (`codControl`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alerta_vencimiento`
--

LOCK TABLES `alerta_vencimiento` WRITE;
/*!40000 ALTER TABLE `alerta_vencimiento` DISABLE KEYS */;
INSERT INTO `alerta_vencimiento` VALUES (1,'Baja',1),(2,'Media',2),(3,'Alta',3),(4,'Crítica',4),(5,'Media',5);
/*!40000 ALTER TABLE `alerta_vencimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `asignacion_insumo`
--

DROP TABLE IF EXISTS `asignacion_insumo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `asignacion_insumo` (
  `Solicitud_Insumo_codSoInsumo` int(11) NOT NULL,
  `Insumo_codInsumo` int(11) NOT NULL,
  `cantidadAsignada` float NOT NULL,
  `fecAsignacion` date NOT NULL,
  PRIMARY KEY (`Solicitud_Insumo_codSoInsumo`,`Insumo_codInsumo`),
  KEY `fk_Asignacion_Insumo_Insumo1_idx` (`Insumo_codInsumo`),
  CONSTRAINT `fk_Asignacion_Insumo_Insumo1` FOREIGN KEY (`Insumo_codInsumo`) REFERENCES `insumo` (`codInsumo`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Asignacion_Insumo_Solicitud_Insumo1` FOREIGN KEY (`Solicitud_Insumo_codSoInsumo`) REFERENCES `solicitud_insumo` (`codSoInsumo`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asignacion_insumo`
--

LOCK TABLES `asignacion_insumo` WRITE;
/*!40000 ALTER TABLE `asignacion_insumo` DISABLE KEYS */;
INSERT INTO `asignacion_insumo` VALUES (1,1,20,'2026-07-02'),(2,2,15.5,'2026-07-04'),(3,3,30,'2026-07-06'),(4,4,25,'2026-07-08'),(5,5,10.5,'2026-07-10');
/*!40000 ALTER TABLE `asignacion_insumo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_abc`
--

DROP TABLE IF EXISTS `categoria_abc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_abc` (
  `codCategoria` int(11) NOT NULL,
  `clasificacion` varchar(45) NOT NULL,
  `porcentajeAcumulado` float NOT NULL,
  PRIMARY KEY (`codCategoria`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_abc`
--

LOCK TABLES `categoria_abc` WRITE;
/*!40000 ALTER TABLE `categoria_abc` DISABLE KEYS */;
INSERT INTO `categoria_abc` VALUES (1,'A',80),(2,'B',95),(3,'C',100);
/*!40000 ALTER TABLE `categoria_abc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `control_vencimiento`
--

DROP TABLE IF EXISTS `control_vencimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `control_vencimiento` (
  `codControl` int(11) NOT NULL,
  `fecControl` date NOT NULL,
  PRIMARY KEY (`codControl`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `control_vencimiento`
--

LOCK TABLES `control_vencimiento` WRITE;
/*!40000 ALTER TABLE `control_vencimiento` DISABLE KEYS */;
INSERT INTO `control_vencimiento` VALUES (1,'2026-12-15'),(2,'2027-01-15'),(3,'2027-02-15'),(4,'2027-03-15'),(5,'2027-04-15');
/*!40000 ALTER TABLE `control_vencimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_control_vencimiento`
--

DROP TABLE IF EXISTS `detalle_control_vencimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_control_vencimiento` (
  `Control_Vencimiento_codControl` int(11) NOT NULL,
  `Lote_Inventario_codInventario` int(11) NOT NULL,
  `Lote_Orden_Entrada_codEntrada` int(11) NOT NULL,
  PRIMARY KEY (`Control_Vencimiento_codControl`,`Lote_Inventario_codInventario`,`Lote_Orden_Entrada_codEntrada`),
  KEY `fk_Detalle_Control_Vencimiento_Lote1_idx` (`Lote_Inventario_codInventario`,`Lote_Orden_Entrada_codEntrada`),
  CONSTRAINT `fk_Detalle_Control_Vencimiento_Control_Vencimiento1` FOREIGN KEY (`Control_Vencimiento_codControl`) REFERENCES `control_vencimiento` (`codControl`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Detalle_Control_Vencimiento_Lote1` FOREIGN KEY (`Lote_Inventario_codInventario`, `Lote_Orden_Entrada_codEntrada`) REFERENCES `lote` (`Inventario_codInventario`, `Orden_Entrada_codEntrada`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_control_vencimiento`
--

LOCK TABLES `detalle_control_vencimiento` WRITE;
/*!40000 ALTER TABLE `detalle_control_vencimiento` DISABLE KEYS */;
INSERT INTO `detalle_control_vencimiento` VALUES (1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5);
/*!40000 ALTER TABLE `detalle_control_vencimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_orden_compra`
--

DROP TABLE IF EXISTS `detalle_orden_compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_orden_compra` (
  `Insumo_codInsumo` int(11) NOT NULL,
  `Orden_Compra_codOrCompra` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `costoUnitarioCompra` float NOT NULL,
  PRIMARY KEY (`Insumo_codInsumo`,`Orden_Compra_codOrCompra`),
  KEY `fk_Detalle_Orden_Compra_Orden_Compra1_idx` (`Orden_Compra_codOrCompra`),
  CONSTRAINT `fk_Detalle_Orden_Compra_Insumo1` FOREIGN KEY (`Insumo_codInsumo`) REFERENCES `insumo` (`codInsumo`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Detalle_Orden_Compra_Orden_Compra1` FOREIGN KEY (`Orden_Compra_codOrCompra`) REFERENCES `orden_compra` (`codOrCompra`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_orden_compra`
--

LOCK TABLES `detalle_orden_compra` WRITE;
/*!40000 ALTER TABLE `detalle_orden_compra` DISABLE KEYS */;
INSERT INTO `detalle_orden_compra` VALUES (1,1,100,8.5),(2,2,80,6.2),(3,3,120,10.3),(4,4,60,4.8),(5,5,150,7.9);
/*!40000 ALTER TABLE `detalle_orden_compra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_orden_entrada`
--

DROP TABLE IF EXISTS `detalle_orden_entrada`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_orden_entrada` (
  `Insumo_codInsumo` int(11) NOT NULL,
  `Orden_Entrada_codEntrada` int(11) NOT NULL,
  `cantidadRecepcionada` int(11) NOT NULL,
  PRIMARY KEY (`Insumo_codInsumo`,`Orden_Entrada_codEntrada`),
  KEY `fk_Detalle_Orden_Entrada_Orden_Entrada1_idx` (`Orden_Entrada_codEntrada`),
  CONSTRAINT `fk_Detalle_Orden_Entrada_Insumo1` FOREIGN KEY (`Insumo_codInsumo`) REFERENCES `insumo` (`codInsumo`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Detalle_Orden_Entrada_Orden_Entrada1` FOREIGN KEY (`Orden_Entrada_codEntrada`) REFERENCES `orden_entrada` (`codEntrada`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_orden_entrada`
--

LOCK TABLES `detalle_orden_entrada` WRITE;
/*!40000 ALTER TABLE `detalle_orden_entrada` DISABLE KEYS */;
INSERT INTO `detalle_orden_entrada` VALUES (1,1,100),(2,2,80),(3,3,120),(4,4,60),(5,5,150);
/*!40000 ALTER TABLE `detalle_orden_entrada` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_orden_produccion_producto`
--

DROP TABLE IF EXISTS `detalle_orden_produccion_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_orden_produccion_producto` (
  `Producto_codProd` int(11) NOT NULL,
  `Orden_Produccion_codOrProduccion` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  PRIMARY KEY (`Producto_codProd`,`Orden_Produccion_codOrProduccion`),
  KEY `fk_Detalle_Orden_Produccion_Producto_Orden_Produccion1_idx` (`Orden_Produccion_codOrProduccion`),
  CONSTRAINT `fk_Detalle_Orden_Produccion_Producto_Orden_Produccion1` FOREIGN KEY (`Orden_Produccion_codOrProduccion`) REFERENCES `orden_produccion` (`codOrProduccion`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Detalle_Orden_Produccion_Producto_Producto1` FOREIGN KEY (`Producto_codProd`) REFERENCES `producto` (`codProd`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_orden_produccion_producto`
--

LOCK TABLES `detalle_orden_produccion_producto` WRITE;
/*!40000 ALTER TABLE `detalle_orden_produccion_producto` DISABLE KEYS */;
INSERT INTO `detalle_orden_produccion_producto` VALUES (1,1,500),(1,4,600),(2,1,300),(2,4,400),(3,2,450),(3,5,350),(4,3,250),(4,5,200),(5,3,180),(5,5,150);
/*!40000 ALTER TABLE `detalle_orden_produccion_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_orden_salida`
--

DROP TABLE IF EXISTS `detalle_orden_salida`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_orden_salida` (
  `Orden_Salida_codSalida` int(11) NOT NULL,
  `Insumo_codInsumo` int(11) NOT NULL,
  `cantidadEntregada` int(11) NOT NULL,
  PRIMARY KEY (`Orden_Salida_codSalida`,`Insumo_codInsumo`),
  KEY `fk_Detalle_Orden_Salida_Insumo1_idx` (`Insumo_codInsumo`),
  CONSTRAINT `fk_Detalle_Orden_Salida_Insumo1` FOREIGN KEY (`Insumo_codInsumo`) REFERENCES `insumo` (`codInsumo`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Detalle_Orden_Salida_Orden_Salida1` FOREIGN KEY (`Orden_Salida_codSalida`) REFERENCES `orden_salida` (`codSalida`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_orden_salida`
--

LOCK TABLES `detalle_orden_salida` WRITE;
/*!40000 ALTER TABLE `detalle_orden_salida` DISABLE KEYS */;
INSERT INTO `detalle_orden_salida` VALUES (1,1,20),(2,2,15),(3,3,25),(4,4,10),(5,5,30);
/*!40000 ALTER TABLE `detalle_orden_salida` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_pack_productos`
--

DROP TABLE IF EXISTS `detalle_pack_productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_pack_productos` (
  `Producto_codProd` int(11) NOT NULL,
  `Pack_Productos_codPackProdu` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  PRIMARY KEY (`Producto_codProd`,`Pack_Productos_codPackProdu`),
  KEY `fk_Detalle_Pack_Productos_Pack_Productos1_idx` (`Pack_Productos_codPackProdu`),
  CONSTRAINT `fk_Detalle_Pack_Productos_Pack_Productos1` FOREIGN KEY (`Pack_Productos_codPackProdu`) REFERENCES `pack_productos` (`codPackProdu`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Detalle_Pack_Productos_Producto1` FOREIGN KEY (`Producto_codProd`) REFERENCES `producto` (`codProd`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_pack_productos`
--

LOCK TABLES `detalle_pack_productos` WRITE;
/*!40000 ALTER TABLE `detalle_pack_productos` DISABLE KEYS */;
INSERT INTO `detalle_pack_productos` VALUES (1,3,3),(1,5,4),(2,2,1),(2,3,2),(3,2,2),(3,4,2),(4,1,2),(4,5,2),(5,1,1),(5,4,1);
/*!40000 ALTER TABLE `detalle_pack_productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_produccion_maquina`
--

DROP TABLE IF EXISTS `detalle_produccion_maquina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_produccion_maquina` (
  `Produccion_Productos_codProduccion` int(11) NOT NULL,
  `Maquina_codMaquina` int(11) NOT NULL,
  `fecInicio` varchar(45) NOT NULL,
  `fecFin` varchar(45) NOT NULL,
  `obervacion` varchar(45) NOT NULL,
  PRIMARY KEY (`Produccion_Productos_codProduccion`,`Maquina_codMaquina`),
  KEY `fk_Detalle_Produccion_Maquina_Maquina1_idx` (`Maquina_codMaquina`),
  CONSTRAINT `fk_Detalle_Produccion_Maquina_Maquina1` FOREIGN KEY (`Maquina_codMaquina`) REFERENCES `maquina` (`codMaquina`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Detalle_Produccion_Maquina_Produccion_Productos1` FOREIGN KEY (`Produccion_Productos_codProduccion`) REFERENCES `produccion_productos` (`codProduccion`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_produccion_maquina`
--

LOCK TABLES `detalle_produccion_maquina` WRITE;
/*!40000 ALTER TABLE `detalle_produccion_maquina` DISABLE KEYS */;
/*!40000 ALTER TABLE `detalle_produccion_maquina` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_produccion_producto`
--

DROP TABLE IF EXISTS `detalle_produccion_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_produccion_producto` (
  `Produccion_Productos_codProduccion` int(11) NOT NULL,
  `Producto_codProd` int(11) NOT NULL,
  `cantidadElaborada` int(11) DEFAULT NULL,
  PRIMARY KEY (`Produccion_Productos_codProduccion`,`Producto_codProd`),
  KEY `fk_Detalle_Produccion_Producto_Producto1_idx` (`Producto_codProd`),
  CONSTRAINT `fk_Detalle_Produccion_Producto_Produccion_Productos1` FOREIGN KEY (`Produccion_Productos_codProduccion`) REFERENCES `produccion_productos` (`codProduccion`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Detalle_Produccion_Producto_Producto1` FOREIGN KEY (`Producto_codProd`) REFERENCES `producto` (`codProd`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_produccion_producto`
--

LOCK TABLES `detalle_produccion_producto` WRITE;
/*!40000 ALTER TABLE `detalle_produccion_producto` DISABLE KEYS */;
INSERT INTO `detalle_produccion_producto` VALUES (1,1,500),(1,2,300),(2,3,450),(3,4,250),(3,5,180),(4,1,600),(4,2,400),(5,3,350),(5,4,200),(5,5,150);
/*!40000 ALTER TABLE `detalle_produccion_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_requerimiento`
--

DROP TABLE IF EXISTS `detalle_requerimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_requerimiento` (
  `Requerimiento_Interno_codRequerimiento` int(11) NOT NULL,
  `Insumo_codInsumo` int(11) NOT NULL,
  `cantidadRequerida` int(11) NOT NULL,
  PRIMARY KEY (`Requerimiento_Interno_codRequerimiento`,`Insumo_codInsumo`),
  KEY `fk_DetalleRequerimiento_Insumo1_idx` (`Insumo_codInsumo`),
  CONSTRAINT `fk_DetalleRequerimiento_Insumo1` FOREIGN KEY (`Insumo_codInsumo`) REFERENCES `insumo` (`codInsumo`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_DetalleRequerimiento_Requerimiento_Interno1` FOREIGN KEY (`Requerimiento_Interno_codRequerimiento`) REFERENCES `requerimiento_interno` (`codRequerimiento`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_requerimiento`
--

LOCK TABLES `detalle_requerimiento` WRITE;
/*!40000 ALTER TABLE `detalle_requerimiento` DISABLE KEYS */;
INSERT INTO `detalle_requerimiento` VALUES (1,1,20),(2,2,15),(3,3,30),(4,4,25),(5,5,10);
/*!40000 ALTER TABLE `detalle_requerimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `diagnostico_tecnico`
--

DROP TABLE IF EXISTS `diagnostico_tecnico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diagnostico_tecnico` (
  `codDiagnostico` int(11) NOT NULL,
  `detalleEvaluacion` varchar(45) NOT NULL,
  `fecDiagnostico` varchar(45) NOT NULL,
  `tipoMantenimiento` varchar(45) NOT NULL,
  `Solicitud_Mantenimiento_codSolicitud` int(11) NOT NULL,
  PRIMARY KEY (`codDiagnostico`),
  KEY `fk_Diagnostico_Tecnico_Solicitud_Mantenimiento1_idx` (`Solicitud_Mantenimiento_codSolicitud`),
  CONSTRAINT `fk_Diagnostico_Tecnico_Solicitud_Mantenimiento1` FOREIGN KEY (`Solicitud_Mantenimiento_codSolicitud`) REFERENCES `solicitud_mantenimiento` (`codSolicitud`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diagnostico_tecnico`
--

LOCK TABLES `diagnostico_tecnico` WRITE;
/*!40000 ALTER TABLE `diagnostico_tecnico` DISABLE KEYS */;
/*!40000 ALTER TABLE `diagnostico_tecnico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documento_empaque`
--

DROP TABLE IF EXISTS `documento_empaque`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `documento_empaque` (
  `codDoEmpaque` int(11) NOT NULL,
  `fecRegistro` date NOT NULL,
  `observacion` varchar(45) NOT NULL,
  `Envio_Empaque_codEnEmpaque` int(11) NOT NULL,
  PRIMARY KEY (`codDoEmpaque`),
  KEY `fk_Documento_Empaque_Envio_Empaque1_idx` (`Envio_Empaque_codEnEmpaque`),
  CONSTRAINT `fk_Documento_Empaque_Envio_Empaque1` FOREIGN KEY (`Envio_Empaque_codEnEmpaque`) REFERENCES `envio_empaque` (`codEnEmpaque`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documento_empaque`
--

LOCK TABLES `documento_empaque` WRITE;
/*!40000 ALTER TABLE `documento_empaque` DISABLE KEYS */;
INSERT INTO `documento_empaque` VALUES (1,'2026-07-02','Documento generado correctamente',1),(2,'2026-07-04','Empaque conforme',2),(3,'2026-07-06','Productos embalados',3),(4,'2026-07-09','Envío autorizado',4),(5,'2026-07-11','Entrega lista para despacho',5);
/*!40000 ALTER TABLE `documento_empaque` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `envio_empaque`
--

DROP TABLE IF EXISTS `envio_empaque`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `envio_empaque` (
  `codEnEmpaque` int(11) NOT NULL,
  `fecEnvio` date NOT NULL,
  `Produccion_Productos_codProduccion` int(11) NOT NULL,
  PRIMARY KEY (`codEnEmpaque`),
  KEY `fk_Envio_Empaque_Produccion_Productos1_idx` (`Produccion_Productos_codProduccion`),
  CONSTRAINT `fk_Envio_Empaque_Produccion_Productos1` FOREIGN KEY (`Produccion_Productos_codProduccion`) REFERENCES `produccion_productos` (`codProduccion`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `envio_empaque`
--

LOCK TABLES `envio_empaque` WRITE;
/*!40000 ALTER TABLE `envio_empaque` DISABLE KEYS */;
INSERT INTO `envio_empaque` VALUES (1,'2026-07-02',1),(2,'2026-07-04',2),(3,'2026-07-06',3),(4,'2026-07-09',4),(5,'2026-07-11',5);
/*!40000 ALTER TABLE `envio_empaque` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historico_consumo`
--

DROP TABLE IF EXISTS `historico_consumo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historico_consumo` (
  `codHistorial` int(11) NOT NULL,
  `cantidadConsumida` int(11) NOT NULL,
  `fechaConsumo` date NOT NULL,
  `periodo` varchar(45) NOT NULL,
  `Insumo_codInsumo` int(11) NOT NULL,
  PRIMARY KEY (`codHistorial`),
  KEY `fk_Historico_Consumo_Insumo1_idx` (`Insumo_codInsumo`),
  CONSTRAINT `fk_Historico_Consumo_Insumo1` FOREIGN KEY (`Insumo_codInsumo`) REFERENCES `insumo` (`codInsumo`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historico_consumo`
--

LOCK TABLES `historico_consumo` WRITE;
/*!40000 ALTER TABLE `historico_consumo` DISABLE KEYS */;
INSERT INTO `historico_consumo` VALUES (1,120,'2026-01-31','Enero 2026',1),(2,95,'2026-02-28','Febrero 2026',2),(3,140,'2026-03-31','Marzo 2026',3),(4,110,'2026-04-30','Abril 2026',4),(5,130,'2026-05-31','Mayo 2026',5);
/*!40000 ALTER TABLE `historico_consumo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incidencia`
--

DROP TABLE IF EXISTS `incidencia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incidencia` (
  `codIncidencia` int(11) NOT NULL,
  `detalle` varchar(45) NOT NULL,
  `falla` varchar(45) NOT NULL,
  `fecReporte` varchar(45) NOT NULL,
  `Maquina_codMaquina` int(11) NOT NULL,
  PRIMARY KEY (`codIncidencia`),
  KEY `fk_Incidencia_Maquina1_idx` (`Maquina_codMaquina`),
  CONSTRAINT `fk_Incidencia_Maquina1` FOREIGN KEY (`Maquina_codMaquina`) REFERENCES `maquina` (`codMaquina`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incidencia`
--

LOCK TABLES `incidencia` WRITE;
/*!40000 ALTER TABLE `incidencia` DISABLE KEYS */;
INSERT INTO `incidencia` VALUES (1,'Motor con sobrecalentamiento','Sobrecalentamiento','2026-07-06',1),(2,'Correa desgastada','Desgaste','2026-07-07',2),(3,'Sensor averiado','Falla eléctrica','2026-07-08',3),(4,'Pérdida de presión','Falla hidráulica','2026-07-09',4),(5,'Ruido excesivo','Desajuste mecánico','2026-07-10',5);
/*!40000 ALTER TABLE `incidencia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `informe_orden_produccion`
--

DROP TABLE IF EXISTS `informe_orden_produccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `informe_orden_produccion` (
  `codInOrProduccion` int(11) NOT NULL,
  `descripcion` varchar(150) NOT NULL,
  `fecInforme` date NOT NULL,
  `Orden_Produccion_codOrProduccion` int(11) NOT NULL,
  PRIMARY KEY (`codInOrProduccion`),
  KEY `fk_Informe_Orden_Produccion_Orden_Produccion1_idx` (`Orden_Produccion_codOrProduccion`),
  CONSTRAINT `fk_Informe_Orden_Produccion_Orden_Produccion1` FOREIGN KEY (`Orden_Produccion_codOrProduccion`) REFERENCES `orden_produccion` (`codOrProduccion`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `informe_orden_produccion`
--

LOCK TABLES `informe_orden_produccion` WRITE;
/*!40000 ALTER TABLE `informe_orden_produccion` DISABLE KEYS */;
INSERT INTO `informe_orden_produccion` VALUES (1,'Producción completada sin observaciones','2026-07-02',1),(2,'Producción realizada conforme al plan','2026-07-04',2),(3,'Se presentó una ligera demora','2026-07-06',3),(4,'Producción culminada satisfactoriamente','2026-07-09',4),(5,'Producción final con control de calidad aprobado','2026-07-11',5);
/*!40000 ALTER TABLE `informe_orden_produccion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `insumo`
--

DROP TABLE IF EXISTS `insumo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `insumo` (
  `codInsumo` int(11) NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `categoria` varchar(45) NOT NULL,
  `unidadMedida` varchar(45) NOT NULL,
  `Categoria_ABC_codCategoria` int(11) NOT NULL,
  PRIMARY KEY (`codInsumo`),
  KEY `fk_Insumo_Categoria_ABC1_idx` (`Categoria_ABC_codCategoria`),
  CONSTRAINT `fk_Insumo_Categoria_ABC1` FOREIGN KEY (`Categoria_ABC_codCategoria`) REFERENCES `categoria_abc` (`codCategoria`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `insumo`
--

LOCK TABLES `insumo` WRITE;
/*!40000 ALTER TABLE `insumo` DISABLE KEYS */;
INSERT INTO `insumo` VALUES (1,'Arroz','Granos','Kilogramos',1),(2,'Azúcar','Endulzantes','Kilogramos',2),(3,'Aceite Vegetal','Aceites','Litros',1),(4,'Sal','Condimentos','Kilogramos',3),(5,'Harina de Trigo','Harinas','Kilogramos',2);
/*!40000 ALTER TABLE `insumo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventario`
--

DROP TABLE IF EXISTS `inventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventario` (
  `codInventario` int(11) NOT NULL,
  `stockActual` int(11) NOT NULL,
  `fecActualizacion` date NOT NULL,
  PRIMARY KEY (`codInventario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario`
--

LOCK TABLES `inventario` WRITE;
/*!40000 ALTER TABLE `inventario` DISABLE KEYS */;
INSERT INTO `inventario` VALUES (1,100,'2026-07-02'),(2,80,'2026-07-04'),(3,120,'2026-07-06'),(4,60,'2026-07-09'),(5,150,'2026-07-11');
/*!40000 ALTER TABLE `inventario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lote`
--

DROP TABLE IF EXISTS `lote`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lote` (
  `Inventario_codInventario` int(11) NOT NULL,
  `Orden_Entrada_codEntrada` int(11) NOT NULL,
  `cantidadLote` int(11) NOT NULL,
  `fecVencimiento` date NOT NULL,
  PRIMARY KEY (`Inventario_codInventario`,`Orden_Entrada_codEntrada`),
  KEY `fk_Lote_Orden_Entrada1_idx` (`Orden_Entrada_codEntrada`),
  CONSTRAINT `fk_Lote_Inventario1` FOREIGN KEY (`Inventario_codInventario`) REFERENCES `inventario` (`codInventario`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Lote_Orden_Entrada1` FOREIGN KEY (`Orden_Entrada_codEntrada`) REFERENCES `orden_entrada` (`codEntrada`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lote`
--

LOCK TABLES `lote` WRITE;
/*!40000 ALTER TABLE `lote` DISABLE KEYS */;
INSERT INTO `lote` VALUES (1,1,100,'2027-01-15'),(2,2,80,'2027-02-10'),(3,3,120,'2027-03-20'),(4,4,60,'2027-04-18'),(5,5,150,'2027-05-25');
/*!40000 ALTER TABLE `lote` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `maquina`
--

DROP TABLE IF EXISTS `maquina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `maquina` (
  `codMaquina` int(11) NOT NULL,
  `estado` varchar(45) NOT NULL,
  `fecAdquisicion` varchar(45) NOT NULL,
  `marcaModeloNombre` varchar(45) NOT NULL,
  `incidencia` varchar(45) NOT NULL,
  PRIMARY KEY (`codMaquina`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maquina`
--

LOCK TABLES `maquina` WRITE;
/*!40000 ALTER TABLE `maquina` DISABLE KEYS */;
/*!40000 ALTER TABLE `maquina` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `merma`
--

DROP TABLE IF EXISTS `merma`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `merma` (
  `codMerma` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `motivo` varchar(100) NOT NULL,
  `Produccion_Productos_codProduccion` int(11) NOT NULL,
  PRIMARY KEY (`codMerma`),
  KEY `fk_Merma_Produccion_Productos1_idx` (`Produccion_Productos_codProduccion`),
  CONSTRAINT `fk_Merma_Produccion_Productos1` FOREIGN KEY (`Produccion_Productos_codProduccion`) REFERENCES `produccion_productos` (`codProduccion`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `merma`
--

LOCK TABLES `merma` WRITE;
/*!40000 ALTER TABLE `merma` DISABLE KEYS */;
INSERT INTO `merma` VALUES (1,10,'Producto defectuoso',1),(2,5,'Daño durante el proceso',2),(3,8,'Control de calidad',3),(4,6,'Empaque defectuoso',4),(5,4,'Manipulación incorrecta',5);
/*!40000 ALTER TABLE `merma` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orden_compra`
--

DROP TABLE IF EXISTS `orden_compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orden_compra` (
  `codOrCompra` int(11) NOT NULL,
  `fecCompra` date NOT NULL,
  `IGV` float NOT NULL,
  `subTotal` float NOT NULL,
  `total` float NOT NULL,
  `Proveedor_codProveedor` int(11) NOT NULL,
  PRIMARY KEY (`codOrCompra`),
  KEY `fk_Orden_Compra_Proveedor1_idx` (`Proveedor_codProveedor`),
  CONSTRAINT `fk_Orden_Compra_Proveedor1` FOREIGN KEY (`Proveedor_codProveedor`) REFERENCES `proveedor` (`codProveedor`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orden_compra`
--

LOCK TABLES `orden_compra` WRITE;
/*!40000 ALTER TABLE `orden_compra` DISABLE KEYS */;
INSERT INTO `orden_compra` VALUES (1,'2026-07-01',18,1000,1180,1),(2,'2026-07-03',18,850,1003,2),(3,'2026-07-05',18,1200,1416,3),(4,'2026-07-08',18,950,1121,4),(5,'2026-07-10',18,1500,1770,5);
/*!40000 ALTER TABLE `orden_compra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orden_entrada`
--

DROP TABLE IF EXISTS `orden_entrada`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orden_entrada` (
  `codEntrada` int(11) NOT NULL,
  `fecEntrada` date NOT NULL,
  `Orden_Compra_codOrCompra` int(11) NOT NULL,
  PRIMARY KEY (`codEntrada`),
  KEY `fk_Orden_Entrada_Orden_Compra1_idx` (`Orden_Compra_codOrCompra`),
  CONSTRAINT `fk_Orden_Entrada_Orden_Compra1` FOREIGN KEY (`Orden_Compra_codOrCompra`) REFERENCES `orden_compra` (`codOrCompra`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orden_entrada`
--

LOCK TABLES `orden_entrada` WRITE;
/*!40000 ALTER TABLE `orden_entrada` DISABLE KEYS */;
INSERT INTO `orden_entrada` VALUES (1,'2026-07-02',1),(2,'2026-07-04',2),(3,'2026-07-06',3),(4,'2026-07-09',4),(5,'2026-07-11',5);
/*!40000 ALTER TABLE `orden_entrada` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orden_produccion`
--

DROP TABLE IF EXISTS `orden_produccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orden_produccion` (
  `codOrProduccion` int(11) NOT NULL,
  `fecRegistro` varchar(45) NOT NULL,
  PRIMARY KEY (`codOrProduccion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orden_produccion`
--

LOCK TABLES `orden_produccion` WRITE;
/*!40000 ALTER TABLE `orden_produccion` DISABLE KEYS */;
INSERT INTO `orden_produccion` VALUES (1,'2026-07-01'),(2,'2026-07-03'),(3,'2026-07-05'),(4,'2026-07-08'),(5,'2026-07-10');
/*!40000 ALTER TABLE `orden_produccion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orden_salida`
--

DROP TABLE IF EXISTS `orden_salida`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orden_salida` (
  `codSalida` int(11) NOT NULL,
  `fecSalida` date NOT NULL,
  `Inventario_codInventario` int(11) NOT NULL,
  PRIMARY KEY (`codSalida`),
  KEY `fk_Orden_Salida_Inventario1_idx` (`Inventario_codInventario`),
  CONSTRAINT `fk_Orden_Salida_Inventario1` FOREIGN KEY (`Inventario_codInventario`) REFERENCES `inventario` (`codInventario`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orden_salida`
--

LOCK TABLES `orden_salida` WRITE;
/*!40000 ALTER TABLE `orden_salida` DISABLE KEYS */;
INSERT INTO `orden_salida` VALUES (1,'2026-07-12',1),(2,'2026-07-13',2),(3,'2026-07-14',3),(4,'2026-07-15',4),(5,'2026-07-16',5);
/*!40000 ALTER TABLE `orden_salida` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pack_productos`
--

DROP TABLE IF EXISTS `pack_productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pack_productos` (
  `codPackProdu` int(11) NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `descripcion` varchar(45) NOT NULL,
  `estado` tinyint(4) NOT NULL,
  PRIMARY KEY (`codPackProdu`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pack_productos`
--

LOCK TABLES `pack_productos` WRITE;
/*!40000 ALTER TABLE `pack_productos` DISABLE KEYS */;
INSERT INTO `pack_productos` VALUES (1,'Pack Desayuno','Incluye granola y yogur',1),(2,'Pack Saludable','Incluye jugo y barra energética',1),(3,'Pack Escolar','Incluye galleta y jugo',1),(4,'Pack Deportivo','Incluye barra y granola',1),(5,'Pack Familiar','Productos variados',0);
/*!40000 ALTER TABLE `pack_productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `parametro_inventario`
--

DROP TABLE IF EXISTS `parametro_inventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parametro_inventario` (
  `codParametro` int(11) NOT NULL,
  `puntoReorden` int(11) NOT NULL,
  `stockSeguridad` int(11) NOT NULL,
  `leadTime` float NOT NULL,
  `stockMinimo` int(11) NOT NULL,
  `stockMaximo` int(11) NOT NULL,
  `Insumo_codInsumo` int(11) NOT NULL,
  PRIMARY KEY (`codParametro`),
  KEY `fk_Parametro_Inventario_Insumo1_idx` (`Insumo_codInsumo`),
  CONSTRAINT `fk_Parametro_Inventario_Insumo1` FOREIGN KEY (`Insumo_codInsumo`) REFERENCES `insumo` (`codInsumo`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parametro_inventario`
--

LOCK TABLES `parametro_inventario` WRITE;
/*!40000 ALTER TABLE `parametro_inventario` DISABLE KEYS */;
INSERT INTO `parametro_inventario` VALUES (1,50,20,2.5,30,150,1),(2,40,15,3,25,120,2),(3,60,25,2,35,180,3),(4,45,18,4,28,140,4),(5,55,22,3.5,32,160,5);
/*!40000 ALTER TABLE `parametro_inventario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produccion_productos`
--

DROP TABLE IF EXISTS `produccion_productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produccion_productos` (
  `codProduccion` int(11) NOT NULL,
  `fecProduccion` date NOT NULL,
  `observacion` varchar(45) NOT NULL,
  `Orden_Produccion_codOrProduccion` int(11) NOT NULL,
  PRIMARY KEY (`codProduccion`),
  KEY `fk_produccion_orden` (`Orden_Produccion_codOrProduccion`),
  CONSTRAINT `fk_produccion_orden` FOREIGN KEY (`Orden_Produccion_codOrProduccion`) REFERENCES `orden_produccion` (`codOrProduccion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produccion_productos`
--

LOCK TABLES `produccion_productos` WRITE;
/*!40000 ALTER TABLE `produccion_productos` DISABLE KEYS */;
INSERT INTO `produccion_productos` VALUES (1,'2026-07-01','Producción turno mañana',1),(2,'2026-07-02','Producción turno tarde',2),(3,'2026-07-03','Producción continua',3),(4,'2026-07-04','Producción especial',4),(5,'2026-07-05','Producción final',5);
/*!40000 ALTER TABLE `produccion_productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `codProd` int(11) NOT NULL,
  `descripcion` varchar(45) NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `uMedida` varchar(45) NOT NULL,
  PRIMARY KEY (`codProd`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,'Galleta de avena integral','Galleta Integral','Unidad'),(2,'Jugo natural de naranja','Jugo de Naranja','Litro'),(3,'Barra energética de cereal','Barra Energética','Unidad'),(4,'Yogur natural sin azúcar','Yogur Natural','Unidad'),(5,'Granola con frutos secos','Granola Premium','Kilogramo');
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pronostico`
--

DROP TABLE IF EXISTS `pronostico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pronostico` (
  `codPronostico` int(11) NOT NULL,
  `periodo` varchar(45) NOT NULL,
  `cantidadProyectada` int(11) NOT NULL,
  `fecGeneracion` date NOT NULL,
  `metodo` varchar(45) NOT NULL,
  `Insumo_codInsumo` int(11) NOT NULL,
  PRIMARY KEY (`codPronostico`),
  KEY `fk_Pronostico_Insumo1_idx` (`Insumo_codInsumo`),
  CONSTRAINT `fk_Pronostico_Insumo1` FOREIGN KEY (`Insumo_codInsumo`) REFERENCES `insumo` (`codInsumo`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pronostico`
--

LOCK TABLES `pronostico` WRITE;
/*!40000 ALTER TABLE `pronostico` DISABLE KEYS */;
INSERT INTO `pronostico` VALUES (1,'Enero 2026',250,'2025-12-20','Promedio móvil',1),(2,'Febrero 2026',180,'2026-01-20','Promedio móvil',2),(3,'Marzo 2026',320,'2026-02-20','Regresión lineal',3),(4,'Abril 2026',270,'2026-03-20','Suavización exponencial',4),(5,'Mayo 2026',210,'2026-04-20','Promedio móvil',5);
/*!40000 ALTER TABLE `pronostico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedor`
--

DROP TABLE IF EXISTS `proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proveedor` (
  `codProveedor` int(11) NOT NULL,
  `ruc` varchar(45) NOT NULL,
  `razonSocial` varchar(45) NOT NULL,
  `direccion` varchar(45) NOT NULL,
  `telefono` varchar(45) NOT NULL,
  `correo` varchar(45) NOT NULL,
  PRIMARY KEY (`codProveedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedor`
--

LOCK TABLES `proveedor` WRITE;
/*!40000 ALTER TABLE `proveedor` DISABLE KEYS */;
INSERT INTO `proveedor` VALUES (1,'20111111111','Distribuidora Andina SAC','Av. Los Olivos 120','987654321','ventas@andina.com'),(2,'20222222222','Alimentos del Perú SAC','Jr. Lima 456','987654322','contacto@alimentosperu.com'),(3,'20333333333','Insumos Industriales SAC','Av. Industrial 890','987654323','ventas@insumos.com'),(4,'20444444444','Proveedores Unidos SAC','Calle Comercio 250','987654324','informes@proveedores.com'),(5,'20555555555','Distribuciones Nacionales SAC','Av. Central 780','987654325','contacto@distribuciones.com');
/*!40000 ALTER TABLE `proveedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `requerimiento_interno`
--

DROP TABLE IF EXISTS `requerimiento_interno`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `requerimiento_interno` (
  `codRequerimiento` int(11) NOT NULL,
  `fechaEmision` date NOT NULL,
  PRIMARY KEY (`codRequerimiento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `requerimiento_interno`
--

LOCK TABLES `requerimiento_interno` WRITE;
/*!40000 ALTER TABLE `requerimiento_interno` DISABLE KEYS */;
INSERT INTO `requerimiento_interno` VALUES (1,'2026-07-01'),(2,'2026-07-03'),(3,'2026-07-05'),(4,'2026-07-08'),(5,'2026-07-10');
/*!40000 ALTER TABLE `requerimiento_interno` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `solicitud_insumo`
--

DROP TABLE IF EXISTS `solicitud_insumo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `solicitud_insumo` (
  `codSoInsumo` int(11) NOT NULL,
  `fecSolicitud` varchar(45) NOT NULL,
  `Orden_Produccion_codOrProduccion` int(11) NOT NULL,
  PRIMARY KEY (`codSoInsumo`),
  KEY `fk_Solicitud_Insumo_Orden_Produccion1_idx` (`Orden_Produccion_codOrProduccion`),
  CONSTRAINT `fk_Solicitud_Insumo_Orden_Produccion1` FOREIGN KEY (`Orden_Produccion_codOrProduccion`) REFERENCES `orden_produccion` (`codOrProduccion`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solicitud_insumo`
--

LOCK TABLES `solicitud_insumo` WRITE;
/*!40000 ALTER TABLE `solicitud_insumo` DISABLE KEYS */;
INSERT INTO `solicitud_insumo` VALUES (1,'2026-06-30',1),(2,'2026-07-02',2),(3,'2026-07-04',3),(4,'2026-07-07',4),(5,'2026-07-09',5);
/*!40000 ALTER TABLE `solicitud_insumo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `solicitud_mantenimiento`
--

DROP TABLE IF EXISTS `solicitud_mantenimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `solicitud_mantenimiento` (
  `codSolicitud` int(11) NOT NULL,
  `fecSolicitud` varchar(45) NOT NULL,
  `nivelUrgencia` varchar(45) NOT NULL,
  `Incidencia_codIncidencia` int(11) NOT NULL,
  PRIMARY KEY (`codSolicitud`),
  KEY `fk_Solicitud_Mantenimiento_Incidencia1_idx` (`Incidencia_codIncidencia`),
  CONSTRAINT `fk_Solicitud_Mantenimiento_Incidencia1` FOREIGN KEY (`Incidencia_codIncidencia`) REFERENCES `incidencia` (`codIncidencia`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solicitud_mantenimiento`
--

LOCK TABLES `solicitud_mantenimiento` WRITE;
/*!40000 ALTER TABLE `solicitud_mantenimiento` DISABLE KEYS */;
INSERT INTO `solicitud_mantenimiento` VALUES (1,'2026-07-06','Alta',1),(2,'2026-07-07','Media',2),(3,'2026-07-08','Alta',3),(4,'2026-07-09','Baja',4),(5,'2026-07-10','Media',5);
/*!40000 ALTER TABLE `solicitud_mantenimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `verificacion_lote`
--

DROP TABLE IF EXISTS `verificacion_lote`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `verificacion_lote` (
  `codVerificacion` int(11) NOT NULL,
  `fecVerificacion` date NOT NULL,
  `resultado` varchar(45) NOT NULL,
  `observacion` varchar(45) NOT NULL,
  `Lote_Inventario_codInventario` int(11) NOT NULL,
  `Lote_Orden_Entrada_codEntrada` int(11) NOT NULL,
  PRIMARY KEY (`codVerificacion`),
  KEY `fk_Verificacion_Lote_Lote1_idx` (`Lote_Inventario_codInventario`,`Lote_Orden_Entrada_codEntrada`),
  CONSTRAINT `fk_Verificacion_Lote_Lote1` FOREIGN KEY (`Lote_Inventario_codInventario`, `Lote_Orden_Entrada_codEntrada`) REFERENCES `lote` (`Inventario_codInventario`, `Orden_Entrada_codEntrada`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `verificacion_lote`
--

LOCK TABLES `verificacion_lote` WRITE;
/*!40000 ALTER TABLE `verificacion_lote` DISABLE KEYS */;
INSERT INTO `verificacion_lote` VALUES (1,'2026-07-02','Conforme','Lote completo',1,1),(2,'2026-07-04','Conforme','Sin observaciones',2,2),(3,'2026-07-06','Observado','Cantidad menor',3,3),(4,'2026-07-09','Conforme','Empaque correcto',4,4),(5,'2026-07-11','Conforme','Recepción satisfactoria',5,5);
/*!40000 ALTER TABLE `verificacion_lote` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'at_catering'
--

--
-- Dumping routines for database 'at_catering'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarAlertaVencimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarAlertaVencimiento`(
    IN p_codAlertaVencimiento INT,
    IN p_nivelUrgencia VARCHAR(45),
    IN p_Control_Vencimiento_codControl INT
)
BEGIN
    UPDATE Alerta_Vencimiento
    SET nivelUrgencia = p_nivelUrgencia,
        Control_Vencimiento_codControl = p_Control_Vencimiento_codControl
    WHERE codAlertaVencimiento = p_codAlertaVencimiento;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarAsignacionInsumo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarAsignacionInsumo`(
    IN p_Solicitud_Insumo_codSoInsumo INT,
    IN p_Insumo_codInsumo INT,
    IN p_cantidadAsignada FLOAT,
    IN p_fecAsignacion DATE
)
BEGIN
    UPDATE Asignacion_Insumo
    SET cantidadAsignada = p_cantidadAsignada,
        fecAsignacion = p_fecAsignacion
    WHERE Solicitud_Insumo_codSoInsumo = p_Solicitud_Insumo_codSoInsumo
      AND Insumo_codInsumo = p_Insumo_codInsumo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarCategoriaABC` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarCategoriaABC`(
    IN p_codCategoria INT,
    IN p_descripcion VARCHAR(45)
)
BEGIN
    UPDATE Categoria_ABC
    SET descripcion = p_descripcion
    WHERE codCategoria = p_codCategoria;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarControlVencimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarControlVencimiento`(
    IN p_codControl INT,
    IN p_fecControl DATE
)
BEGIN
    UPDATE Control_Vencimiento
    SET fecControl = p_fecControl
    WHERE codControl = p_codControl;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarDetalleControlVencimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarDetalleControlVencimiento`(
    IN p_Control_Vencimiento_codControl INT,
    IN p_Lote_Inventario_codInventario INT,
    IN p_Lote_Orden_Entrada_codEntrada INT
)
BEGIN
    UPDATE Detalle_Control_Vencimiento
    SET Lote_Inventario_codInventario = p_Lote_Inventario_codInventario,
        Lote_Orden_Entrada_codEntrada = p_Lote_Orden_Entrada_codEntrada
    WHERE Control_Vencimiento_codControl = p_Control_Vencimiento_codControl
      AND Lote_Inventario_codInventario = p_Lote_Inventario_codInventario
      AND Lote_Orden_Entrada_codEntrada = p_Lote_Orden_Entrada_codEntrada;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarDetalleOrdenCompra` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarDetalleOrdenCompra`(
    IN p_Insumo_codInsumo INT,
    IN p_Orden_Compra_codOrCompra INT,
    IN p_cantidad INT,
    IN p_costoUnitarioCompra FLOAT
)
BEGIN
    UPDATE Detalle_Orden_Compra
    SET cantidad = p_cantidad,
        costoUnitarioCompra = p_costoUnitarioCompra
    WHERE Insumo_codInsumo = p_Insumo_codInsumo
      AND Orden_Compra_codOrCompra = p_Orden_Compra_codOrCompra;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarDetalleOrdenEntrada` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarDetalleOrdenEntrada`(
    IN p_Insumo_codInsumo INT,
    IN p_Orden_Entrada_codEntrada INT,
    IN p_cantidadRecepcionada INT
)
BEGIN
    UPDATE Detalle_Orden_Entrada
    SET cantidadRecepcionada = p_cantidadRecepcionada
    WHERE Insumo_codInsumo = p_Insumo_codInsumo
      AND Orden_Entrada_codEntrada = p_Orden_Entrada_codEntrada;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarDetalleOrdenProduccion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarDetalleOrdenProduccion`(
    IN p_Producto_codProd INT,
    IN p_Orden_Produccion_codOrProduccion INT,
    IN p_cantidad INT
)
BEGIN
    UPDATE Detalle_Orden_Produccion_Producto
    SET
        cantidad = p_cantidad
    WHERE Producto_codProd = p_Producto_codProd
      AND Orden_Produccion_codOrProduccion = p_Orden_Produccion_codOrProduccion;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarDetalleOrdenSalida` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarDetalleOrdenSalida`(
    IN p_Orden_Salida_codSalida INT,
    IN p_Insumo_codInsumo INT,
    IN p_cantidadEntregada INT
)
BEGIN
    UPDATE Detalle_Orden_Salida
    SET cantidadEntregada = p_cantidadEntregada
    WHERE Orden_Salida_codSalida = p_Orden_Salida_codSalida
      AND Insumo_codInsumo = p_Insumo_codInsumo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarDetallePack` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarDetallePack`(
    IN p_codProducto INT,
    IN p_codPack INT,
    IN p_cantidad INT
)
BEGIN
    UPDATE Detalle_Pack_Productos
    SET cantidad = p_cantidad
    WHERE Producto_codProd = p_codProducto
      AND Pack_Productos_codPackProdu = p_codPack;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarDetalleProduccionProducto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarDetalleProduccionProducto`(
    IN p_Produccion_Productos_codProduccion INT,
    IN p_Producto_codProd INT,
    IN p_cantidadElaborada INT
)
BEGIN
    UPDATE Detalle_Produccion_Producto
    SET
        cantidadElaborada = p_cantidadElaborada
    WHERE Produccion_Productos_codProduccion = p_Produccion_Productos_codProduccion
      AND Producto_codProd = p_Producto_codProd;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarDetalleRequerimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarDetalleRequerimiento`(
    IN p_Requerimiento_Interno_codRequerimiento INT,
    IN p_Insumo_codInsumo INT,
    IN p_cantidadRequerida INT
)
BEGIN
    UPDATE Detalle_Requerimiento
    SET cantidadRequerida = p_cantidadRequerida
    WHERE Requerimiento_Interno_codRequerimiento = p_Requerimiento_Interno_codRequerimiento
      AND Insumo_codInsumo = p_Insumo_codInsumo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarDocumentoEmpaque` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarDocumentoEmpaque`(
    IN p_codDoEmpaque INT,
    IN p_descripcion VARCHAR(100),
    IN p_fechaDocumento VARCHAR(45),
    IN p_Envio_Empaque_codEnEmpaque INT
)
BEGIN
    UPDATE Documento_Empaque
    SET
        descripcion = p_descripcion,
        fechaDocumento = p_fechaDocumento,
        Envio_Empaque_codEnEmpaque = p_Envio_Empaque_codEnEmpaque
    WHERE codDoEmpaque = p_codDoEmpaque;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarEstadoPackProducto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarEstadoPackProducto`(
    IN p_codPackProdu INT,
    IN p_estado TINYINT
)
BEGIN
    UPDATE Pack_Productos
    SET estado = p_estado
    WHERE codPackProdu = p_codPackProdu;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarInsumo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarInsumo`(
    IN p_codInsumo INT,
    IN p_nombre VARCHAR(45),
    IN p_categoria VARCHAR(45),
    IN p_unidadMedida VARCHAR(45),
    IN p_Categoria_ABC_codCategoria INT
)
BEGIN
    UPDATE Insumo
    SET nombre = p_nombre,
        categoria = p_categoria,
        unidadMedida = p_unidadMedida,
        Categoria_ABC_codCategoria = p_Categoria_ABC_codCategoria
    WHERE codInsumo = p_codInsumo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarInventario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarInventario`(
    IN p_codInventario INT,
    IN p_stockActual INT,
    IN p_fecActualizacion DATE
)
BEGIN
    UPDATE Inventario
    SET stockActual = p_stockActual,
        fecActualizacion = p_fecActualizacion
    WHERE codInventario = p_codInventario;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarLote` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarLote`(
    IN p_Inventario_codInventario INT,
    IN p_Orden_Entrada_codEntrada INT,
    IN p_cantidadLote INT,
    IN p_fecVencimiento DATE
)
BEGIN
    UPDATE Lote
    SET cantidadLote = p_cantidadLote,
        fecVencimiento = p_fecVencimiento
    WHERE Inventario_codInventario = p_Inventario_codInventario
      AND Orden_Entrada_codEntrada = p_Orden_Entrada_codEntrada;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarOrdenCompra` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarOrdenCompra`(
    IN p_codOrCompra INT,
    IN p_fecCompra DATE,
    IN p_IGV FLOAT,
    IN p_subTotal FLOAT,
    IN p_total FLOAT,
    IN p_Proveedor_codProveedor INT
)
BEGIN
    UPDATE Orden_Compra
    SET fecCompra = p_fecCompra,
        IGV = p_IGV,
        subTotal = p_subTotal,
        total = p_total,
        Proveedor_codProveedor = p_Proveedor_codProveedor
    WHERE codOrCompra = p_codOrCompra;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarOrdenEntrada` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarOrdenEntrada`(
    IN p_codEntrada INT,
    IN p_fecEntrada DATE,
    IN p_Orden_Compra_codOrCompra INT
)
BEGIN
    UPDATE Orden_Entrada
    SET fecEntrada = p_fecEntrada,
        Orden_Compra_codOrCompra = p_Orden_Compra_codOrCompra
    WHERE codEntrada = p_codEntrada;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarOrdenSalida` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarOrdenSalida`(
    IN p_codSalida INT,
    IN p_fecSalida DATE,
    IN p_Inventario_codInventario INT
)
BEGIN
    UPDATE Orden_Salida
    SET fecSalida = p_fecSalida,
        Inventario_codInventario = p_Inventario_codInventario
    WHERE codSalida = p_codSalida;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarPackProducto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarPackProducto`(
    IN p_codPackProdu INT,
    IN p_nombre VARCHAR(45),
    IN p_descripcion VARCHAR(45),
    IN p_estado TINYINT
)
BEGIN
    UPDATE Pack_Productos
    SET
        nombre = p_nombre,
        descripcion = p_descripcion,
        estado = p_estado
    WHERE codPackProdu = p_codPackProdu;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarParametroInventario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarParametroInventario`(
    IN p_codParametro INT,
    IN p_puntoReorden INT,
    IN p_stockSeguridad INT,
    IN p_leadTime FLOAT,
    IN p_stockMinimo INT,
    IN p_stockMaximo INT,
    IN p_Insumo_codInsumo INT
)
BEGIN
    UPDATE Parametro_Inventario
    SET puntoReorden = p_puntoReorden,
        stockSeguridad = p_stockSeguridad,
        leadTime = p_leadTime,
        stockMinimo = p_stockMinimo,
        stockMaximo = p_stockMaximo,
        Insumo_codInsumo = p_Insumo_codInsumo
    WHERE codParametro = p_codParametro;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarProducto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarProducto`(
    IN p_codProd INT,
    IN p_descripcion VARCHAR(45),
    IN p_nombre VARCHAR(45),
    IN p_uMedida VARCHAR(45)
)
BEGIN
    UPDATE Producto
    SET
        descripcion = p_descripcion,
        nombre = p_nombre,
        uMedida = p_uMedida
    WHERE codProd = p_codProd;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarPronostico` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarPronostico`(
    IN p_codPronostico INT,
    IN p_periodo VARCHAR(45),
    IN p_cantidadProyectada INT,
    IN p_fecGeneracion DATE,
    IN p_metodo VARCHAR(45),
    IN p_Insumo_codInsumo INT
)
BEGIN
    UPDATE Pronostico
    SET periodo = p_periodo,
        cantidadProyectada = p_cantidadProyectada,
        fecGeneracion = p_fecGeneracion,
        metodo = p_metodo,
        Insumo_codInsumo = p_Insumo_codInsumo
    WHERE codPronostico = p_codPronostico;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarProveedor` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarProveedor`(
    IN p_codProveedor INT,
    IN p_ruc VARCHAR(45),
    IN p_razonSocial VARCHAR(45),
    IN p_direccion VARCHAR(45),
    IN p_telefono VARCHAR(45),
    IN p_correo VARCHAR(45)
)
BEGIN
    UPDATE Proveedor
    SET ruc = p_ruc,
        razonSocial = p_razonSocial,
        direccion = p_direccion,
        telefono = p_telefono,
        correo = p_correo
    WHERE codProveedor = p_codProveedor;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ActualizarVerificacionLote` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ActualizarVerificacionLote`(
    IN p_codVerificacion INT,
    IN p_fecVerificacion DATE,
    IN p_resultado VARCHAR(45),
    IN p_observacion VARCHAR(45),
    IN p_Lote_Inventario_codInventario INT,
    IN p_Lote_Orden_Entrada_codEntrada INT
)
BEGIN
    UPDATE Verificacion_Lote
    SET fecVerificacion = p_fecVerificacion,
        resultado = p_resultado,
        observacion = p_observacion,
        Lote_Inventario_codInventario = p_Lote_Inventario_codInventario,
        Lote_Orden_Entrada_codEntrada = p_Lote_Orden_Entrada_codEntrada
    WHERE codVerificacion = p_codVerificacion;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarAlertaVencimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarAlertaVencimiento`(
    IN p_codAlertaVencimiento INT
)
BEGIN
    SELECT *
    FROM Alerta_Vencimiento
    WHERE codAlertaVencimiento = p_codAlertaVencimiento;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarCategoriaABC` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarCategoriaABC`(
    IN p_codCategoria INT
)
BEGIN
    SELECT *
    FROM Categoria_ABC
    WHERE codCategoria = p_codCategoria;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarControlVencimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarControlVencimiento`(
    IN p_codControl INT
)
BEGIN
    SELECT *
    FROM Control_Vencimiento
    WHERE codControl = p_codControl;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarDocumentoEmpaque` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarDocumentoEmpaque`(
    IN p_codDoEmpaque INT
)
BEGIN
    SELECT
        de.codDoEmpaque,
        de.descripcion,
        de.fechaDocumento,
        ee.codEnEmpaque
    FROM Documento_Empaque de
    INNER JOIN Envio_Empaque ee
        ON de.Envio_Empaque_codEnEmpaque = ee.codEnEmpaque
    WHERE de.codDoEmpaque = p_codDoEmpaque;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarEnvioEmpaque` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarEnvioEmpaque`(
    IN p_codEnEmpaque INT
)
BEGIN
    SELECT
        ee.codEnEmpaque,
        ee.fechaEnvio,
        ee.estado,
        pp.codProduccion
    FROM Envio_Empaque ee
    INNER JOIN Produccion_Productos pp
        ON ee.Produccion_Productos_codProduccion = pp.codProduccion
    WHERE ee.codEnEmpaque = p_codEnEmpaque;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarHistoricoConsumo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarHistoricoConsumo`(
    IN p_Insumo_codInsumo INT
)
BEGIN
    SELECT *
    FROM Historico_Consumo
    WHERE Insumo_codInsumo = p_Insumo_codInsumo
    ORDER BY fechaConsumo DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarInformeOrdenProduccion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarInformeOrdenProduccion`(
    IN p_codInOrProduccion INT
)
BEGIN
    SELECT
        iop.codInOrProduccion,
        op.codOrProduccion,
        op.fecRegistro
    FROM Informe_Orden_Produccion iop
    INNER JOIN Orden_Produccion op
        ON iop.Orden_Produccion_codOrProduccion = op.codOrProduccion
    WHERE iop.codInOrProduccion = p_codInOrProduccion;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarInsumo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarInsumo`(
    IN p_busqueda VARCHAR(45)
)
BEGIN
    SELECT *
    FROM Insumo
    WHERE codInsumo = p_busqueda
       OR nombre LIKE CONCAT('%', p_busqueda, '%');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarInventario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarInventario`(
    IN p_codInventario INT
)
BEGIN
    SELECT *
    FROM Inventario
    WHERE codInventario = p_codInventario;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarLote` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarLote`(
    IN p_Inventario_codInventario INT,
    IN p_Orden_Entrada_codEntrada INT
)
BEGIN
    SELECT *
    FROM Lote
    WHERE Inventario_codInventario = p_Inventario_codInventario
      AND Orden_Entrada_codEntrada = p_Orden_Entrada_codEntrada;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarMerma` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarMerma`(
    IN p_codMerma INT
)
BEGIN
    SELECT
    m.codMerma,
    m.cantidad,
    m.motivo,
    p.fecProduccion
	FROM Merma m
	INNER JOIN Produccion_Productos p
		ON m.Produccion_Productos_codProduccion = p.codProduccion
	WHERE m.codMerma = p_codMerma;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarOrdenCompra` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarOrdenCompra`(
    IN p_codOrCompra INT
)
BEGIN
    SELECT *
    FROM Orden_Compra
    WHERE codOrCompra = p_codOrCompra;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarOrdenEntrada` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarOrdenEntrada`(
    IN p_codEntrada INT
)
BEGIN
    SELECT *
    FROM Orden_Entrada
    WHERE codEntrada = p_codEntrada;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarOrdenProduccion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarOrdenProduccion`(
    IN p_codOrdenProduccion INT
)
BEGIN
    SELECT
        codOrProduccion,
        fecRegistro
    FROM Orden_Produccion
    WHERE codOrProduccion = p_codOrdenProduccion;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarOrdenSalida` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarOrdenSalida`(
    IN p_codSalida INT
)
BEGIN
    SELECT *
    FROM Orden_Salida
    WHERE codSalida = p_codSalida;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarPackProductoCodigo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarPackProductoCodigo`(
    IN p_codPack INT
)
BEGIN
    SELECT
        codPackProdu,
        nombre,
        descripcion,
        estado
    FROM Pack_Productos
    WHERE codPackProdu = p_codPack;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarPackProductoNombre` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarPackProductoNombre`(
    IN p_nombre VARCHAR(45)
)
BEGIN
    SELECT
        codPackProdu,
        nombre,
        descripcion,
        estado
    FROM Pack_Productos
    WHERE nombre LIKE CONCAT('%', p_nombre, '%');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarProduccion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarProduccion`(
    IN p_codProduccion INT
)
BEGIN
    SELECT
        codProduccion,
        fecProduccion,
        observacion,
        Orden_Produccion_codOrProduccion
    FROM Produccion_Productos
    WHERE codProduccion = p_codProduccion;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarProducto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarProducto`(
    IN p_codProd INT
)
BEGIN
    SELECT
        codProd,
        descripcion,
        nombre,
        uMedida
    FROM Producto
    WHERE codProd = p_codProd;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarPronostico` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarPronostico`(
    IN p_codPronostico INT
)
BEGIN
    SELECT *
    FROM Pronostico
    WHERE codPronostico = p_codPronostico;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarProveedor` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarProveedor`(
    IN p_busqueda VARCHAR(45)
)
BEGIN
    SELECT *
    FROM Proveedor
    WHERE codProveedor = p_busqueda
       OR ruc = p_busqueda
       OR razonSocial LIKE CONCAT('%',p_busqueda,'%');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarRequerimientoInterno` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarRequerimientoInterno`(
    IN p_codRequerimiento INT
)
BEGIN
    SELECT
        codRequerimiento,
        fechaEmision
    FROM Requerimiento_Interno
    WHERE codRequerimiento = p_codRequerimiento;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_BuscarVerificacionLote` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_BuscarVerificacionLote`(
    IN p_codVerificacion INT
)
BEGIN
    SELECT *
    FROM Verificacion_Lote
    WHERE codVerificacion = p_codVerificacion;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_EliminarAsignacionInsumo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_EliminarAsignacionInsumo`(
    IN p_Solicitud_Insumo_codSoInsumo INT,
    IN p_Insumo_codInsumo INT
)
BEGIN
    DELETE FROM Asignacion_Insumo
    WHERE Solicitud_Insumo_codSoInsumo = p_Solicitud_Insumo_codSoInsumo
      AND Insumo_codInsumo = p_Insumo_codInsumo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_EliminarDetalleControlVencimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_EliminarDetalleControlVencimiento`(
    IN p_Control_Vencimiento_codControl INT,
    IN p_Lote_Inventario_codInventario INT,
    IN p_Lote_Orden_Entrada_codEntrada INT
)
BEGIN
    DELETE FROM Detalle_Control_Vencimiento
    WHERE Control_Vencimiento_codControl = p_Control_Vencimiento_codControl
      AND Lote_Inventario_codInventario = p_Lote_Inventario_codInventario
      AND Lote_Orden_Entrada_codEntrada = p_Lote_Orden_Entrada_codEntrada;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_EliminarDetalleOrdenCompra` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_EliminarDetalleOrdenCompra`(
    IN p_Insumo_codInsumo INT,
    IN p_Orden_Compra_codOrCompra INT
)
BEGIN
    DELETE FROM Detalle_Orden_Compra
    WHERE Insumo_codInsumo = p_Insumo_codInsumo
      AND Orden_Compra_codOrCompra = p_Orden_Compra_codOrCompra;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_EliminarDetalleOrdenEntrada` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_EliminarDetalleOrdenEntrada`(
    IN p_Insumo_codInsumo INT,
    IN p_Orden_Entrada_codEntrada INT
)
BEGIN
    DELETE FROM Detalle_Orden_Entrada
    WHERE Insumo_codInsumo = p_Insumo_codInsumo
      AND Orden_Entrada_codEntrada = p_Orden_Entrada_codEntrada;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_EliminarDetalleOrdenSalida` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_EliminarDetalleOrdenSalida`(
    IN p_Orden_Salida_codSalida INT,
    IN p_Insumo_codInsumo INT
)
BEGIN
    DELETE FROM Detalle_Orden_Salida
    WHERE Orden_Salida_codSalida = p_Orden_Salida_codSalida
      AND Insumo_codInsumo = p_Insumo_codInsumo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_EliminarDetallePack` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_EliminarDetallePack`(
    IN p_Producto_codProd INT,
    IN p_Pack_Productos_codPackProdu INT
)
BEGIN
    DELETE FROM Detalle_Pack_Productos
    WHERE Producto_codProd = p_Producto_codProd
      AND Pack_Productos_codPackProdu = p_Pack_Productos_codPackProdu;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_EliminarDetalleRequerimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_EliminarDetalleRequerimiento`(
    IN p_Requerimiento_Interno_codRequerimiento INT,
    IN p_Insumo_codInsumo INT
)
BEGIN
    DELETE FROM Detalle_Requerimiento
    WHERE Requerimiento_Interno_codRequerimiento = p_Requerimiento_Interno_codRequerimiento
      AND Insumo_codInsumo = p_Insumo_codInsumo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarAlertasVencimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarAlertasVencimiento`()
BEGIN
    SELECT *
    FROM Alerta_Vencimiento
    ORDER BY codAlertaVencimiento;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarAsignacionesInsumo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarAsignacionesInsumo`(
    IN p_Solicitud_Insumo_codSoInsumo INT
)
BEGIN
    SELECT
        Solicitud_Insumo_codSoInsumo,
        Insumo_codInsumo,
        cantidadAsignada,
        fecAsignacion
    FROM Asignacion_Insumo
    WHERE Solicitud_Insumo_codSoInsumo = p_Solicitud_Insumo_codSoInsumo
    ORDER BY Insumo_codInsumo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarCategoriasABC` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarCategoriasABC`()
BEGIN
    SELECT *
    FROM Categoria_ABC
    ORDER BY codCategoria;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarControlesVencimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarControlesVencimiento`()
BEGIN
    SELECT *
    FROM Control_Vencimiento
    ORDER BY codControl;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarDetalleControlVencimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarDetalleControlVencimiento`(
    IN p_codControl INT
)
BEGIN
    SELECT *
    FROM Detalle_Control_Vencimiento
    WHERE Control_Vencimiento_codControl = p_codControl;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarDetalleOrdenCompra` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarDetalleOrdenCompra`(
    IN p_Orden_Compra_codOrCompra INT
)
BEGIN
    SELECT *
    FROM Detalle_Orden_Compra
    WHERE Orden_Compra_codOrCompra = p_Orden_Compra_codOrCompra
    ORDER BY Insumo_codInsumo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarDetalleOrdenEntrada` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarDetalleOrdenEntrada`(
    IN p_Orden_Entrada_codEntrada INT
)
BEGIN
    SELECT *
    FROM Detalle_Orden_Entrada
    WHERE Orden_Entrada_codEntrada = p_Orden_Entrada_codEntrada
    ORDER BY Insumo_codInsumo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarDetalleOrdenProduccion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarDetalleOrdenProduccion`()
BEGIN
    SELECT
        dop.Orden_Produccion_codOrProduccion AS CodigoOrden,
        p.codProd AS CodigoProducto,
        p.nombre AS Producto,
        p.descripcion,
        p.uMedida,
        dop.cantidad
    FROM Detalle_Orden_Produccion_Producto dop
    INNER JOIN Producto p
        ON dop.Producto_codProd = p.codProd
    INNER JOIN Orden_Produccion op
        ON dop.Orden_Produccion_codOrProduccion = op.codOrProduccion
    ORDER BY dop.Orden_Produccion_codOrProduccion, p.nombre;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarDetalleOrdenSalida` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarDetalleOrdenSalida`(
    IN p_Orden_Salida_codSalida INT
)
BEGIN
    SELECT *
    FROM Detalle_Orden_Salida
    WHERE Orden_Salida_codSalida = p_Orden_Salida_codSalida
    ORDER BY Insumo_codInsumo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarDetallePack` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarDetallePack`(
    IN p_codPack INT
)
BEGIN
    SELECT
        dp.Producto_codProd,
        p.nombre AS producto,
        dp.cantidad
    FROM Detalle_Pack_Productos dp
    INNER JOIN Producto p
        ON dp.Producto_codProd = p.codProd
    WHERE dp.Pack_Productos_codPackProdu = p_codPack
    ORDER BY p.nombre;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarDetalleProduccionProducto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarDetalleProduccionProducto`()
BEGIN
    SELECT
        dpp.Produccion_Productos_codProduccion AS CodigoProduccion,
        p.codProd AS CodigoProducto,
        p.nombre AS Producto,
        p.descripcion,
        p.uMedida,
        dpp.cantidadElaborada
    FROM Detalle_Produccion_Producto dpp
    INNER JOIN Producto p
        ON dpp.Producto_codProd = p.codProd
    ORDER BY dpp.Produccion_Productos_codProduccion, p.nombre;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarDetalleRequerimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarDetalleRequerimiento`(
    IN p_Requerimiento_Interno_codRequerimiento INT
)
BEGIN
    SELECT
        Requerimiento_Interno_codRequerimiento,
        Insumo_codInsumo,
        cantidadRequerida
    FROM Detalle_Requerimiento
    WHERE Requerimiento_Interno_codRequerimiento = p_Requerimiento_Interno_codRequerimiento
    ORDER BY Insumo_codInsumo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarDocumentosEmpaque` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarDocumentosEmpaque`()
BEGIN
    SELECT
        de.codDoEmpaque,
        de.descripcion,
        de.fechaDocumento,
        ee.codEnEmpaque
    FROM Documento_Empaque de
    INNER JOIN Envio_Empaque ee
        ON de.Envio_Empaque_codEnEmpaque = ee.codEnEmpaque
    ORDER BY de.codDoEmpaque;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarEnviosEmpaque` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarEnviosEmpaque`()
BEGIN
    SELECT
        ee.codEnEmpaque,
        ee.fechaEnvio,
        ee.estado,
        pp.codProduccion
    FROM Envio_Empaque ee
    INNER JOIN Produccion_Productos pp
        ON ee.Produccion_Productos_codProduccion = pp.codProduccion
    ORDER BY ee.codEnEmpaque;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarHistoricoConsumo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarHistoricoConsumo`()
BEGIN
    SELECT *
    FROM Historico_Consumo
    ORDER BY fechaConsumo DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarInformesOrdenProduccion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarInformesOrdenProduccion`()
BEGIN
    SELECT
        iop.codInOrProduccion,
        op.codOrProduccion,
        op.fecRegistro
    FROM Informe_Orden_Produccion iop
    INNER JOIN Orden_Produccion op
        ON iop.Orden_Produccion_codOrProduccion = op.codOrProduccion
    ORDER BY iop.codInOrProduccion;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarInsumos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarInsumos`()
BEGIN
    SELECT *
    FROM Insumo
    ORDER BY codInsumo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarInventario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarInventario`()
BEGIN
    SELECT *
    FROM Inventario
    ORDER BY codInventario;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarLotes` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarLotes`()
BEGIN
    SELECT *
    FROM Lote
    ORDER BY Inventario_codInventario;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarMermas` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarMermas`()
BEGIN
    SELECT
        m.codMerma,
        m.cantidad,
        m.motivo,
        p.codProduccion
    FROM Merma m
    INNER JOIN Produccion_Productos p
        ON m.Produccion_Productos_codProduccion = p.codProduccion
    ORDER BY m.codMerma;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarOrdenesCompra` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarOrdenesCompra`()
BEGIN
    SELECT *
    FROM Orden_Compra
    ORDER BY codOrCompra;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarOrdenesEntrada` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarOrdenesEntrada`()
BEGIN
    SELECT *
    FROM Orden_Entrada
    ORDER BY codEntrada;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarOrdenesProduccion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarOrdenesProduccion`()
BEGIN
    SELECT
        codOrProduccion,
        fecRegistro
    FROM Orden_Produccion;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarOrdenesSalida` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarOrdenesSalida`()
BEGIN
    SELECT *
    FROM Orden_Salida
    ORDER BY codSalida;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarPackProductos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarPackProductos`()
BEGIN
    SELECT
        codPackProdu,
        nombre,
        descripcion,
        estado
    FROM Pack_Productos
    ORDER BY nombre ASC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarParametrosInventario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarParametrosInventario`()
BEGIN
    SELECT *
    FROM Parametro_Inventario
    ORDER BY codParametro;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarProducciones` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarProducciones`()
BEGIN
    SELECT
        codProduccion
    FROM Produccion_Productos
    ORDER BY codProduccion;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarProducto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarProducto`()
BEGIN
    SELECT
        codProd,
        descripcion,
        nombre,
        uMedida
    FROM Producto;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarPronosticos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarPronosticos`()
BEGIN
    SELECT *
    FROM Pronostico
    ORDER BY codPronostico;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarProveedores` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarProveedores`()
BEGIN
    SELECT *
    FROM Proveedor
    ORDER BY codProveedor;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarRequerimientosInternos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarRequerimientosInternos`()
BEGIN
    SELECT
        codRequerimiento,
        fechaEmision
    FROM Requerimiento_Interno
    ORDER BY fechaEmision DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarSolicitudesInsumos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarSolicitudesInsumos`()
BEGIN
    SELECT
        si.codSoInsumo,
        si.fecSolicitud,
        op.codOrProduccion AS CodigoOrdenProduccion
    FROM Solicitud_Insumo si
    INNER JOIN Orden_Produccion op
        ON si.Orden_Produccion_codOrProduccion = op.codOrProduccion
    ORDER BY si.codSoInsumo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ListarVerificacionesLote` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ListarVerificacionesLote`()
BEGIN
    SELECT *
    FROM Verificacion_Lote
    ORDER BY codVerificacion;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarAlertaVencimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarAlertaVencimiento`(
    IN p_codAlertaVencimiento INT,
    IN p_nivelUrgencia VARCHAR(45),
    IN p_Control_Vencimiento_codControl INT
)
BEGIN
    INSERT INTO Alerta_Vencimiento(
        codAlertaVencimiento,
        nivelUrgencia,
        Control_Vencimiento_codControl
    )
    VALUES(
        p_codAlertaVencimiento,
        p_nivelUrgencia,
        p_Control_Vencimiento_codControl
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarAsignacionInsumo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarAsignacionInsumo`(
    IN p_Solicitud_Insumo_codSoInsumo INT,
    IN p_Insumo_codInsumo INT,
    IN p_cantidadAsignada FLOAT,
    IN p_fecAsignacion DATE
)
BEGIN
    INSERT INTO Asignacion_Insumo(
        Solicitud_Insumo_codSoInsumo,
        Insumo_codInsumo,
        cantidadAsignada,
        fecAsignacion
    )
    VALUES(
        p_Solicitud_Insumo_codSoInsumo,
        p_Insumo_codInsumo,
        p_cantidadAsignada,
        p_fecAsignacion
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarCategoriaABC` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarCategoriaABC`(
    IN p_codCategoria INT,
    IN p_descripcion VARCHAR(45)
)
BEGIN
    INSERT INTO Categoria_ABC(
        codCategoria,
        descripcion
    )
    VALUES(
        p_codCategoria,
        p_descripcion
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarControlVencimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarControlVencimiento`(
    IN p_codControl INT,
    IN p_fecControl DATE
)
BEGIN
    INSERT INTO Control_Vencimiento(
        codControl,
        fecControl
    )
    VALUES(
        p_codControl,
        p_fecControl
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarDetalleControlVencimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarDetalleControlVencimiento`(
    IN p_Control_Vencimiento_codControl INT,
    IN p_Lote_Inventario_codInventario INT,
    IN p_Lote_Orden_Entrada_codEntrada INT
)
BEGIN
    INSERT INTO Detalle_Control_Vencimiento(
        Control_Vencimiento_codControl,
        Lote_Inventario_codInventario,
        Lote_Orden_Entrada_codEntrada
    )
    VALUES(
        p_Control_Vencimiento_codControl,
        p_Lote_Inventario_codInventario,
        p_Lote_Orden_Entrada_codEntrada
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarDetalleOrdenCompra` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarDetalleOrdenCompra`(
    IN p_Insumo_codInsumo INT,
    IN p_Orden_Compra_codOrCompra INT,
    IN p_cantidad INT,
    IN p_costoUnitarioCompra FLOAT
)
BEGIN
    INSERT INTO Detalle_Orden_Compra(
        Insumo_codInsumo,
        Orden_Compra_codOrCompra,
        cantidad,
        costoUnitarioCompra
    )
    VALUES(
        p_Insumo_codInsumo,
        p_Orden_Compra_codOrCompra,
        p_cantidad,
        p_costoUnitarioCompra
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarDetalleOrdenEntrada` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarDetalleOrdenEntrada`(
    IN p_Insumo_codInsumo INT,
    IN p_Orden_Entrada_codEntrada INT,
    IN p_cantidadRecepcionada INT
)
BEGIN
    INSERT INTO Detalle_Orden_Entrada(
        Insumo_codInsumo,
        Orden_Entrada_codEntrada,
        cantidadRecepcionada
    )
    VALUES(
        p_Insumo_codInsumo,
        p_Orden_Entrada_codEntrada,
        p_cantidadRecepcionada
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarDetalleOrdenProduccion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarDetalleOrdenProduccion`(
    IN p_Producto_codProd INT,
    IN p_Orden_Produccion_codOrProduccion INT,
    IN p_cantidad INT
)
BEGIN
    INSERT INTO Detalle_Orden_Produccion_Producto(
        Producto_codProd,
        Orden_Produccion_codOrProduccion,
        cantidad
    )
    VALUES(
        p_Producto_codProd,
        p_Orden_Produccion_codOrProduccion,
        p_cantidad
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarDetalleOrdenSalida` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarDetalleOrdenSalida`(
    IN p_Orden_Salida_codSalida INT,
    IN p_Insumo_codInsumo INT,
    IN p_cantidadEntregada INT
)
BEGIN
    INSERT INTO Detalle_Orden_Salida(
        Orden_Salida_codSalida,
        Insumo_codInsumo,
        cantidadEntregada
    )
    VALUES(
        p_Orden_Salida_codSalida,
        p_Insumo_codInsumo,
        p_cantidadEntregada
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarDetallePack` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarDetallePack`(
    IN p_Producto_codProd INT,
    IN p_Pack_Productos_codPackProdu INT,
    IN p_cantidad INT
)
BEGIN
    INSERT INTO Detalle_Pack_Productos(
        Producto_codProd,
        Pack_Productos_codPackProdu,
        cantidad
    )
    VALUES(
        p_Producto_codProd,
        p_Pack_Productos_codPackProdu,
        p_cantidad
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarDetalleProduccionProducto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarDetalleProduccionProducto`(
    IN p_Produccion_Productos_codProduccion INT,
    IN p_Producto_codProd INT,
    IN p_cantidadElaborada INT
)
BEGIN
    INSERT INTO Detalle_Produccion_Producto(
        Produccion_Productos_codProduccion,
        Producto_codProd,
        cantidadElaborada
    )
    VALUES(
        p_Produccion_Productos_codProduccion,
        p_Producto_codProd,
        p_cantidadElaborada
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarDetalleRequerimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarDetalleRequerimiento`(
    IN p_Requerimiento_Interno_codRequerimiento INT,
    IN p_Insumo_codInsumo INT,
    IN p_cantidadRequerida INT
)
BEGIN
    INSERT INTO Detalle_Requerimiento(
        Requerimiento_Interno_codRequerimiento,
        Insumo_codInsumo,
        cantidadRequerida
    )
    VALUES(
        p_Requerimiento_Interno_codRequerimiento,
        p_Insumo_codInsumo,
        p_cantidadRequerida
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarDocumentoEmpaque` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarDocumentoEmpaque`(
    IN p_codDoEmpaque INT,
    IN p_fecRegistro DATE,
    IN p_observacion VARCHAR(45),
    IN p_Envio_Empaque_codEnEmpaque INT
)
BEGIN
    INSERT INTO Documento_Empaque(
        codDoEmpaque,
        fecRegistro,
        observacion,
        Envio_Empaque_codEnEmpaque
    )
    VALUES(
        p_codDoEmpaque,
        p_fecRegistro,
        p_observacion,
        p_Envio_Empaque_codEnEmpaque
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarEnvioEmpaque` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarEnvioEmpaque`(
    IN p_codEnEmpaque INT,
    IN p_fecEnvio DATE,
    IN p_Produccion_Productos_codProduccion INT
)
BEGIN
    INSERT INTO Envio_Empaque(
        codEnEmpaque,
        fecEnvio,
        Produccion_Productos_codProduccion
    )
    VALUES(
        p_codEnEmpaque,
        p_fecEnvio,
        p_Produccion_Productos_codProduccion
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarHistoricoConsumo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarHistoricoConsumo`(
    IN p_codHistorial INT,
    IN p_cantidadConsumida INT,
    IN p_fechaConsumo DATE,
    IN p_periodo VARCHAR(45),
    IN p_Insumo_codInsumo INT
)
BEGIN
    INSERT INTO Historico_Consumo(
        codHistorial,
        cantidadConsumida,
        fechaConsumo,
        periodo,
        Insumo_codInsumo
    )
    VALUES(
        p_codHistorial,
        p_cantidadConsumida,
        p_fechaConsumo,
        p_periodo,
        p_Insumo_codInsumo
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarInformeOrdenProduccion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarInformeOrdenProduccion`(
    IN p_codInOrProduccion INT,
    IN p_descripcion VARCHAR(45),
    IN p_fecInforme DATE,
    IN p_Orden_Produccion_codOrProduccion INT
)
BEGIN
    INSERT INTO Informe_Orden_Produccion(
        codInOrProduccion,
        descripcion,
        fecInforme,
        Orden_Produccion_codOrProduccion
    )
    VALUES(
        p_codInOrProduccion,
        p_descripcion,
        p_fecInforme,
        p_Orden_Produccion_codOrProduccion
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarInsumo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarInsumo`(
    IN p_codInsumo INT,
    IN p_nombre VARCHAR(45),
    IN p_categoria VARCHAR(45),
    IN p_unidadMedida VARCHAR(45),
    IN p_Categoria_ABC_codCategoria INT
)
BEGIN
    INSERT INTO Insumo(
        codInsumo,
        nombre,
        categoria,
        unidadMedida,
        Categoria_ABC_codCategoria
    )
    VALUES(
        p_codInsumo,
        p_nombre,
        p_categoria,
        p_unidadMedida,
        p_Categoria_ABC_codCategoria
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarInventario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarInventario`(
    IN p_codInventario INT,
    IN p_stockActual INT,
    IN p_fecActualizacion DATE
)
BEGIN
    INSERT INTO Inventario(
        codInventario,
        stockActual,
        fecActualizacion
    )
    VALUES(
        p_codInventario,
        p_stockActual,
        p_fecActualizacion
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarLote` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarLote`(
    IN p_Inventario_codInventario INT,
    IN p_Orden_Entrada_codEntrada INT,
    IN p_cantidadLote INT,
    IN p_fecVencimiento DATE
)
BEGIN
    INSERT INTO Lote(
        Inventario_codInventario,
        Orden_Entrada_codEntrada,
        cantidadLote,
        fecVencimiento
    )
    VALUES(
        p_Inventario_codInventario,
        p_Orden_Entrada_codEntrada,
        p_cantidadLote,
        p_fecVencimiento
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarMerma` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarMerma`(
    IN p_codMerma INT,
    IN p_cantidad INT,
    IN p_motivo VARCHAR(100),
    IN p_Produccion_Productos_codProduccion INT
)
BEGIN
    INSERT INTO Merma(
        codMerma,
        cantidad,
        motivo,
        Produccion_Productos_codProduccion
    )
    VALUES(
        p_codMerma,
        p_cantidad,
        p_motivo,
        p_Produccion_Productos_codProduccion
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarOrdenCompra` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarOrdenCompra`(
    IN p_codOrCompra INT,
    IN p_fecCompra DATE,
    IN p_IGV FLOAT,
    IN p_subTotal FLOAT,
    IN p_total FLOAT,
    IN p_Proveedor_codProveedor INT
)
BEGIN
    INSERT INTO Orden_Compra(
        codOrCompra,
        fecCompra,
        IGV,
        subTotal,
        total,
        Proveedor_codProveedor
    )
    VALUES(
        p_codOrCompra,
        p_fecCompra,
        p_IGV,
        p_subTotal,
        p_total,
        p_Proveedor_codProveedor
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarOrdenEntrada` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarOrdenEntrada`(
    IN p_codEntrada INT,
    IN p_fecEntrada DATE,
    IN p_Orden_Compra_codOrCompra INT
)
BEGIN
    INSERT INTO Orden_Entrada(
        codEntrada,
        fecEntrada,
        Orden_Compra_codOrCompra
    )
    VALUES(
        p_codEntrada,
        p_fecEntrada,
        p_Orden_Compra_codOrCompra
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarOrdenProduccion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarOrdenProduccion`(
    IN p_codOrProduccion INT,
    IN p_fecRegistro VARCHAR(45)
)
BEGIN
    INSERT INTO Orden_Produccion(
        codOrProduccion,
        fecRegistro
    )
    VALUES(
        p_codOrProduccion,
        p_fecRegistro
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarOrdenSalida` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarOrdenSalida`(
    IN p_codSalida INT,
    IN p_fecSalida DATE,
    IN p_Inventario_codInventario INT
)
BEGIN
    INSERT INTO Orden_Salida(
        codSalida,
        fecSalida,
        Inventario_codInventario
    )
    VALUES(
        p_codSalida,
        p_fecSalida,
        p_Inventario_codInventario
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarPackProducto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarPackProducto`(
    IN p_codPackProdu INT,
    IN p_nombre VARCHAR(45),
    IN p_descripcion VARCHAR(45),
    IN p_estado TINYINT
)
BEGIN
    INSERT INTO Pack_Productos(
        codPackProdu,
        nombre,
        descripcion,
        estado
    )
    VALUES(
        p_codPackProdu,
        p_nombre,
        p_descripcion,
        p_estado
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarParametroInventario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarParametroInventario`(
    IN p_codParametro INT,
    IN p_puntoReorden INT,
    IN p_stockSeguridad INT,
    IN p_leadTime FLOAT,
    IN p_stockMinimo INT,
    IN p_stockMaximo INT,
    IN p_Insumo_codInsumo INT
)
BEGIN
    INSERT INTO Parametro_Inventario(
        codParametro,
        puntoReorden,
        stockSeguridad,
        leadTime,
        stockMinimo,
        stockMaximo,
        Insumo_codInsumo
    )
    VALUES(
        p_codParametro,
        p_puntoReorden,
        p_stockSeguridad,
        p_leadTime,
        p_stockMinimo,
        p_stockMaximo,
        p_Insumo_codInsumo
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarProduccion` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarProduccion`(
    IN p_codProduccion INT,
    IN p_fecProduccion DATE,
    IN p_observacion VARCHAR(45),
    IN p_codOrdenProduccion INT
)
BEGIN
    INSERT INTO Produccion_Productos(
        codProduccion,
        fecProduccion,
        observacion,
        Orden_Produccion_codOrProduccion
    )
    VALUES(
        p_codProduccion,
        p_fecProduccion,
        p_observacion,
        p_codOrdenProduccion
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarProducto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarProducto`(
    IN p_codProd INT,
    IN p_descripcion VARCHAR(45),
    IN p_nombre VARCHAR(45),
    IN p_uMedida VARCHAR(45)
)
BEGIN
    INSERT INTO Producto(codProd, descripcion, nombre, uMedida)
    VALUES (p_codProd, p_descripcion, p_nombre, p_uMedida);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarPronostico` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarPronostico`(
    IN p_codPronostico INT,
    IN p_periodo VARCHAR(45),
    IN p_cantidadProyectada INT,
    IN p_fecGeneracion DATE,
    IN p_metodo VARCHAR(45),
    IN p_Insumo_codInsumo INT
)
BEGIN
    INSERT INTO Pronostico(
        codPronostico,
        periodo,
        cantidadProyectada,
        fecGeneracion,
        metodo,
        Insumo_codInsumo
    )
    VALUES(
        p_codPronostico,
        p_periodo,
        p_cantidadProyectada,
        p_fecGeneracion,
        p_metodo,
        p_Insumo_codInsumo
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarProveedor` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarProveedor`(
    IN p_codProveedor INT,
    IN p_ruc VARCHAR(45),
    IN p_razonSocial VARCHAR(45),
    IN p_direccion VARCHAR(45),
    IN p_telefono VARCHAR(45),
    IN p_correo VARCHAR(45)
)
BEGIN
    INSERT INTO Proveedor(
        codProveedor,
        ruc,
        razonSocial,
        direccion,
        telefono,
        correo
    )
    VALUES(
        p_codProveedor,
        p_ruc,
        p_razonSocial,
        p_direccion,
        p_telefono,
        p_correo
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarRequerimientoInterno` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarRequerimientoInterno`(
    IN p_codRequerimiento INT,
    IN p_fechaEmision DATE
)
BEGIN
    INSERT INTO Requerimiento_Interno
    (codRequerimiento, fechaEmision)
    VALUES
    (p_codRequerimiento, p_fechaEmision);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarSolicitudInsumos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarSolicitudInsumos`(
    IN p_codSoInsumo INT,
    IN p_fecSolicitud VARCHAR(45),
    IN p_Orden_Produccion_codOrProduccion INT
)
BEGIN
    INSERT INTO Solicitud_Insumo(
        codSoInsumo,
        fecSolicitud,
        Orden_Produccion_codOrProduccion
    )
    VALUES(
        p_codSoInsumo,
        p_fecSolicitud,
        p_Orden_Produccion_codOrProduccion
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_RegistrarVerificacionLote` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_RegistrarVerificacionLote`(
    IN p_codVerificacion INT,
    IN p_fecVerificacion DATE,
    IN p_resultado VARCHAR(45),
    IN p_observacion VARCHAR(45),
    IN p_Lote_Inventario_codInventario INT,
    IN p_Lote_Orden_Entrada_codEntrada INT
)
BEGIN
    INSERT INTO Verificacion_Lote(
        codVerificacion,
        fecVerificacion,
        resultado,
        observacion,
        Lote_Inventario_codInventario,
        Lote_Orden_Entrada_codEntrada
    )
    VALUES(
        p_codVerificacion,
        p_fecVerificacion,
        p_resultado,
        p_observacion,
        p_Lote_Inventario_codInventario,
        p_Lote_Orden_Entrada_codEntrada
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-18 22:43:28
