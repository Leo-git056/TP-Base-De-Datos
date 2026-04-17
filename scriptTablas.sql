-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema EmpresaInstalacion
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema EmpresaInstalacion
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `EmpresaInstalacion` DEFAULT CHARACTER SET utf8 ;
USE `EmpresaInstalacion` ;

-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`persona`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`persona` (
  `dni` VARCHAR(10) NOT NULL,
  `nombre` VARCHAR(25) NOT NULL,
  `apellido` VARCHAR(25) NOT NULL,
  `telefono` VARCHAR(20) NOT NULL,
  `direccion` VARCHAR(45) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`dni`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`cliente`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`cliente` (
  `dni` VARCHAR(10) NOT NULL,
  `fecha_alta` DATE NOT NULL,
  PRIMARY KEY (`dni`),
  CONSTRAINT `dni`
    FOREIGN KEY (`dni`)
    REFERENCES `EmpresaInstalacion`.`persona` (`dni`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`tipoServicio`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`tipoServicio` (
  `id_tipo` INT NOT NULL AUTO_INCREMENT,
  `nombreServicio` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`id_tipo`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`cableOperadora`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`cableOperadora` (
  `id_cable` INT NOT NULL AUTO_INCREMENT,
  `nombre_cable` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`id_cable`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`pedidos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`pedidos` (
  `id_pedido` INT NOT NULL AUTO_INCREMENT,
  `fecha_solicitud` DATE NOT NULL,
  `fecha_compromiso` DATE NOT NULL,
  `id_tipo` INT NOT NULL,
  `dni_cliente` VARCHAR(10) NOT NULL,
  `id_cable` INT NOT NULL,
  PRIMARY KEY (`id_pedido`),
  INDEX `id_tipo_idx` (`id_tipo` ASC) VISIBLE,
  INDEX `dni_cliente_idx` (`dni_cliente` ASC) VISIBLE,
  INDEX `id_cable_idx` (`id_cable` ASC) VISIBLE,
  CONSTRAINT `id_tipo`
    FOREIGN KEY (`id_tipo`)
    REFERENCES `EmpresaInstalacion`.`tipoServicio` (`id_tipo`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE,
  CONSTRAINT `dni_cliente`
    FOREIGN KEY (`dni_cliente`)
    REFERENCES `EmpresaInstalacion`.`cliente` (`dni`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE,
  CONSTRAINT `id_cable`
    FOREIGN KEY (`id_cable`)
    REFERENCES `EmpresaInstalacion`.`cableOperadora` (`id_cable`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`empleado`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`empleado` (
  `id_empleado` INT NOT NULL AUTO_INCREMENT,
  `fecha_ingreso` DATE NOT NULL,
  `horario` TIME NOT NULL,
  `dni` VARCHAR(10) NOT NULL,
  PRIMARY KEY (`id_empleado`),
  INDEX `dni_idx` (`dni` ASC) VISIBLE,
  CONSTRAINT `fk_dni`
    FOREIGN KEY (`dni`)
    REFERENCES `EmpresaInstalacion`.`persona` (`dni`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`operador`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`operador` (
  `id_operador` INT NOT NULL,
  INDEX `id_empleado_idx` (`id_operador` ASC) VISIBLE,
  PRIMARY KEY (`id_operador`),
  CONSTRAINT `fk_id_empleado`
    FOREIGN KEY (`id_operador`)
    REFERENCES `EmpresaInstalacion`.`empleado` (`id_empleado`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`instalador`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`instalador` (
  `id_instalador` INT NOT NULL,
  PRIMARY KEY (`id_instalador`),
  INDEX `id_empleado_idx` (`id_instalador` ASC) VISIBLE,
  CONSTRAINT `fkd_id_empleado`
    FOREIGN KEY (`id_instalador`)
    REFERENCES `EmpresaInstalacion`.`empleado` (`id_empleado`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`estadoP`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`estadoP` (
  `id_estado` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`id_estado`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`pedidosEstado`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`pedidosEstado` (
  `id_pedido` INT NOT NULL,
  `id_estado` INT NOT NULL,
  PRIMARY KEY (`id_pedido`, `id_estado`),
  INDEX `id_estado_idx` (`id_estado` ASC) VISIBLE,
  CONSTRAINT `fk_id_pedido`
    FOREIGN KEY (`id_pedido`)
    REFERENCES `EmpresaInstalacion`.`pedidos` (`id_pedido`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE,
  CONSTRAINT `fk_id_estado`
    FOREIGN KEY (`id_estado`)
    REFERENCES `EmpresaInstalacion`.`estadoP` (`id_estado`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`resultado`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`resultado` (
  `id_resultado` INT NOT NULL AUTO_INCREMENT,
  `nombre_resultado` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`id_resultado`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`visita`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`visita` (
  `id_visita` INT NOT NULL AUTO_INCREMENT,
  `id_pedido` INT NOT NULL,
  `id_instalador` INT NOT NULL,
  PRIMARY KEY (`id_visita`),
  INDEX `id_pedido_idx` (`id_pedido` ASC) VISIBLE,
  INDEX `id_instalador_idx` (`id_instalador` ASC) VISIBLE,
  CONSTRAINT `fkd_id_pedido`
    FOREIGN KEY (`id_pedido`)
    REFERENCES `EmpresaInstalacion`.`pedidos` (`id_pedido`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE,
  CONSTRAINT `fk_id_instalador`
    FOREIGN KEY (`id_instalador`)
    REFERENCES `EmpresaInstalacion`.`instalador` (`id_instalador`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`visitaResultado`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`visitaResultado` (
  `id_visita` INT NOT NULL,
  `id_resultado` INT NOT NULL,
  `fecha_visita` DATE NOT NULL,
  `hora` TIME NOT NULL,
  `observacion` LONGTEXT NULL,
  PRIMARY KEY (`id_visita`, `id_resultado`),
  INDEX `id_resultado_idx` (`id_resultado` ASC) VISIBLE,
  CONSTRAINT `fk_id_visita`
    FOREIGN KEY (`id_visita`)
    REFERENCES `EmpresaInstalacion`.`visita` (`id_visita`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE,
  CONSTRAINT `fk_id_resultado`
    FOREIGN KEY (`id_resultado`)
    REFERENCES `EmpresaInstalacion`.`resultado` (`id_resultado`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`reclamos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`reclamos` (
  `id_reclamo` INT NOT NULL AUTO_INCREMENT,
  `id_pedido` INT NOT NULL,
  `id_operador` INT NOT NULL,
  PRIMARY KEY (`id_reclamo`),
  INDEX `id_pedido_idx` (`id_pedido` ASC) VISIBLE,
  INDEX `id_operador_idx` (`id_operador` ASC) VISIBLE,
  CONSTRAINT `fkr_id_pedido`
    FOREIGN KEY (`id_pedido`)
    REFERENCES `EmpresaInstalacion`.`pedidos` (`id_pedido`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE,
  CONSTRAINT `fk_id_operador`
    FOREIGN KEY (`id_operador`)
    REFERENCES `EmpresaInstalacion`.`operador` (`id_operador`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`estadoR`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`estadoR` (
  `id_estadoR` INT NOT NULL AUTO_INCREMENT,
  `nombre_estado` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`id_estadoR`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `EmpresaInstalacion`.`reclamoEstado`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `EmpresaInstalacion`.`reclamoEstado` (
  `id_reclamo` INT NOT NULL,
  `id_estado` INT NOT NULL,
  `fecha` DATE NOT NULL,
  `hora` TIME NOT NULL,
  PRIMARY KEY (`id_reclamo`, `id_estado`),
  INDEX `id_estado_idx` (`id_estado` ASC) VISIBLE,
  CONSTRAINT `fk_id_reclamo`
    FOREIGN KEY (`id_reclamo`)
    REFERENCES `EmpresaInstalacion`.`reclamos` (`id_reclamo`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE,
  CONSTRAINT `id_estado`
    FOREIGN KEY (`id_estado`)
    REFERENCES `EmpresaInstalacion`.`estadoR` (`id_estadoR`)
    ON DELETE NO ACTION
    ON UPDATE CASCADE)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
