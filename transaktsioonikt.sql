-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Loomise aeg: Dets 01, 2026 kell 08:59 EL
-- Serveri versioon: 10.4.32-MariaDB
-- PHP versioon: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Andmebaas: `transaktsioonikt`
--

DELIMITER $$
--
-- Toimingud
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `spUlekanne` ()   BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;
	select * from tblhoiusarve;
    select * from tblarveldusarve;
    START TRANSACTION;

    UPDATE tblHoiusarve
    SET saldo = saldo + 1000
    WHERE kliendiNr = 201;

    UPDATE tblArveldusarve
    SET saldo = saldo - 1000
    WHERE kliendiNr = 201;
	
    select * from tblhoiusarve;
    select * from tblarveldusarve;
    COMMIT;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `spUpdateAddress` ()   BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;

    UPDATE tblMailingAddress
    SET city = 'LONDON12'
    WHERE employeeNumber = 101;

    UPDATE tblPhysicalAddress
    SET city = 'LONDON LONDON'
    WHERE employeeNumber = 101;

    COMMIT;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblarveldusarve`
--

CREATE TABLE `tblarveldusarve` (
  `kontoId` int(11) NOT NULL,
  `kliendiNr` int(11) DEFAULT NULL,
  `omanik` varchar(30) DEFAULT NULL,
  `saldo` decimal(10,2) DEFAULT NULL CHECK (`saldo` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblarveldusarve`
--

INSERT INTO `tblarveldusarve` (`kontoId`, `kliendiNr`, `omanik`, `saldo`) VALUES
(1, 201, 'Mari Maasikas', 300.00);

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblhoiusarve`
--

CREATE TABLE `tblhoiusarve` (
  `kontoId` int(11) NOT NULL,
  `kliendiNr` int(11) DEFAULT NULL,
  `omanik` varchar(30) DEFAULT NULL,
  `saldo` decimal(10,2) DEFAULT NULL CHECK (`saldo` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblhoiusarve`
--

INSERT INTO `tblhoiusarve` (`kontoId`, `kliendiNr`, `omanik`, `saldo`) VALUES
(1, 201, 'Mari Maasikas', 1200.00);

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblmailingaddress`
--

CREATE TABLE `tblmailingaddress` (
  `addressId` int(11) NOT NULL,
  `employeeNumber` int(11) DEFAULT NULL,
  `houseNumber` varchar(50) DEFAULT NULL,
  `streetAddress` varchar(50) DEFAULT NULL,
  `city` varchar(10) DEFAULT NULL,
  `postalCode` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblmailingaddress`
--

INSERT INTO `tblmailingaddress` (`addressId`, `employeeNumber`, `houseNumber`, `streetAddress`, `city`, `postalCode`) VALUES
(1, 101, '#10', 'King Street', 'LONDON12', 'CR27DW');

-- --------------------------------------------------------

--
-- Tabeli struktuur tabelile `tblphysicaladdress`
--

CREATE TABLE `tblphysicaladdress` (
  `addressId` int(11) NOT NULL,
  `employeeNumber` int(11) DEFAULT NULL,
  `houseNumber` varchar(50) DEFAULT NULL,
  `streetAddress` varchar(50) DEFAULT NULL,
  `city` varchar(10) DEFAULT NULL,
  `postalCode` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Andmete tõmmistamine tabelile `tblphysicaladdress`
--

INSERT INTO `tblphysicaladdress` (`addressId`, `employeeNumber`, `houseNumber`, `streetAddress`, `city`, `postalCode`) VALUES
(1, 101, '#10', 'King Street', 'LONDON LON', 'CR27DW');

--
-- Indeksid tõmmistatud tabelitele
--

--
-- Indeksid tabelile `tblarveldusarve`
--
ALTER TABLE `tblarveldusarve`
  ADD PRIMARY KEY (`kontoId`);

--
-- Indeksid tabelile `tblhoiusarve`
--
ALTER TABLE `tblhoiusarve`
  ADD PRIMARY KEY (`kontoId`);

--
-- Indeksid tabelile `tblmailingaddress`
--
ALTER TABLE `tblmailingaddress`
  ADD PRIMARY KEY (`addressId`);

--
-- Indeksid tabelile `tblphysicaladdress`
--
ALTER TABLE `tblphysicaladdress`
  ADD PRIMARY KEY (`addressId`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
