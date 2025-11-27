-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`cor`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`cor` (
  `id_cor` INT NOT NULL AUTO_INCREMENT,
  `cor` VARCHAR(60) NOT NULL,
  PRIMARY KEY (`id_cor`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`conjuto_shorts`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`conjuto_shorts` (
  `id_conjunto` INT NOT NULL AUTO_INCREMENT,
  `conjuto_shorts` VARCHAR(45) NOT NULL,
  `preço` DECIMAL(8,2) NOT NULL,
  `tamanho` VARCHAR(45) NOT NULL,
  `id_cor` INT NOT NULL,
  PRIMARY KEY (`id_conjunto`),
  INDEX `fk_cor_3_idx` (`id_cor` ASC) VISIBLE,
  CONSTRAINT `fk_cor_3`
    FOREIGN KEY (`id_cor`)
    REFERENCES `mydb`.`cor` (`id_cor`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`conjunto_calca`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`conjunto_calca` (
  `id_conjunto_calca` INT NOT NULL AUTO_INCREMENT,
  `conjunto_calca` VARCHAR(45) NOT NULL,
  `preco` DECIMAL(8,2) NOT NULL,
  `tamanho` VARCHAR(45) NOT NULL,
  `id_cor` INT NOT NULL,
  PRIMARY KEY (`id_conjunto_calca`),
  INDEX `fk_3_cor_idx` (`id_cor` ASC) VISIBLE,
  CONSTRAINT `fk_3_cor`
    FOREIGN KEY (`id_cor`)
    REFERENCES `mydb`.`cor` (`id_cor`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`shorts_dry_tear`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`shorts_dry_tear` (
  `id_shorts_dry_tear` INT NOT NULL AUTO_INCREMENT,
  `shorts_drytear` VARCHAR(45) NOT NULL,
  `preco` DECIMAL(8,2) NOT NULL,
  `tamanho` VARCHAR(45) NOT NULL,
  `id_cor` INT NOT NULL,
  PRIMARY KEY (`id_shorts_dry_tear`),
  INDEX `fk_cor_4_idx` (`id_cor` ASC) VISIBLE,
  CONSTRAINT `fk_cor_4`
    FOREIGN KEY (`id_cor`)
    REFERENCES `mydb`.`cor` (`id_cor`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`shorts_canelado`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`shorts_canelado` (
  `id_shorts_canelado` INT NOT NULL,
  `shorts_canelado` VARCHAR(45) NOT NULL,
  `preco` DECIMAL(8,2) NOT NULL,
  `tamanho` VARCHAR(45) NOT NULL,
  `id_cor` INT NOT NULL,
  PRIMARY KEY (`id_shorts_canelado`),
  INDEX `fk_cor_4_idx` (`id_cor` ASC) VISIBLE,
  CONSTRAINT `fk_cor_5`
    FOREIGN KEY (`id_cor`)
    REFERENCES `mydb`.`cor` (`id_cor`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`calcas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`calcas` (
  `id_calcas` INT NOT NULL AUTO_INCREMENT,
  `calcas` VARCHAR(45) NOT NULL,
  `preco` DECIMAL(8,2) NOT NULL,
  `id_cor` INT NOT NULL,
  `tamanho` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_calcas`),
  INDEX `fk_cor1_idx` (`id_cor` ASC) VISIBLE,
  CONSTRAINT `fk_cor1`
    FOREIGN KEY (`id_cor`)
    REFERENCES `mydb`.`cor` (`id_cor`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`macaco`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`macaco` (
  `id_macaco` INT NOT NULL AUTO_INCREMENT,
  `macacao` VARCHAR(45) NOT NULL,
  `preco` DECIMAL(8,2) NOT NULL,
  `tamaho` VARCHAR(45) NOT NULL,
  `id_cor` INT NOT NULL,
  PRIMARY KEY (`id_macaco`),
  INDEX `fk_cor_1_idx` (`id_cor` ASC) VISIBLE,
  CONSTRAINT `fk_cor_1`
    FOREIGN KEY (`id_cor`)
    REFERENCES `mydb`.`cor` (`id_cor`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`produtos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`produtos` (
  `id_produtos` INT NOT NULL AUTO_INCREMENT,
  `Id_conjunto` INT NOT NULL,
  `id_shorts` INT NOT NULL,
  `id_calca` INT NOT NULL,
  `id_macaco` INT NOT NULL,
  PRIMARY KEY (`id_produtos`),
  INDEX `fk_1_produtos_idx` (`Id_conjunto` ASC) VISIBLE,
  INDEX `fk_3_produtos_idx` (`id_shorts` ASC) VISIBLE,
  INDEX `fk_5_produtos_idx` (`id_calca` ASC) VISIBLE,
  INDEX `fk_6_produtos_idx` (`id_macaco` ASC) VISIBLE,
  CONSTRAINT `fk_1_produtos`
    FOREIGN KEY (`Id_conjunto`)
    REFERENCES `mydb`.`conjuto_shorts` (`id_conjunto`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_2_produtos`
    FOREIGN KEY (`Id_conjunto`)
    REFERENCES `mydb`.`conjunto_calca` (`id_conjunto_calca`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_3_produtos`
    FOREIGN KEY (`id_shorts`)
    REFERENCES `mydb`.`shorts_dry_tear` (`id_shorts_dry_tear`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_4_produtos`
    FOREIGN KEY (`id_shorts`)
    REFERENCES `mydb`.`shorts_canelado` (`id_shorts_canelado`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_5_produtos`
    FOREIGN KEY (`id_calca`)
    REFERENCES `mydb`.`calcas` (`id_calcas`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_6_produtos`
    FOREIGN KEY (`id_macaco`)
    REFERENCES `mydb`.`macaco` (`id_macaco`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`clientes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`clientes` (
  `id_clientes` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NOT NULL,
  `celular` VARCHAR(11) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  `id_produtos` INT NOT NULL,
  PRIMARY KEY (`id_clientes`),
  INDEX `fk_clientes_idx` (`id_produtos` ASC) VISIBLE,
  CONSTRAINT `fk_clientes`
    FOREIGN KEY (`id_produtos`)
    REFERENCES `mydb`.`produtos` (`id_produtos`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
