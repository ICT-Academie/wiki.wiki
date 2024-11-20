-- phpMyAdmin SQL Dump
-- version 4.7.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:8889
-- Generation Time: Mar 12, 2018 at 08:00 PM
-- Server version: 5.6.35
-- PHP Version: 7.0.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dbBoeken`
--

-- --------------------------------------------------------

--
-- Table structure for table `auteur`
--

CREATE TABLE `auteur` (
  `auteur_id` bigint(20) NOT NULL,
  `naam` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `auteur`
--

INSERT INTO `auteur` (`auteur_id`, `naam`) VALUES
(1, 'Elsschot'),
(2, 'Boon'),
(3, 'Claus'),
(4, 'Lanoye'),
(5, 'Zinzen'),
(6, 'Tuchman'),
(7, 'Christie'),
(8, 'Bilzen'),
(9, 'Pauwels'),
(10, 'Konrad'),
(11, 'Breemeersch'),
(12, 'Jennings'),
(13, 'Meyer'),
(14, 'Jordan'),
(15, 'Swan');

-- --------------------------------------------------------

--
-- Table structure for table `boeken`
--

CREATE TABLE `boeken` (
  `boek_id` bigint(20) NOT NULL,
  `auteur_id` bigint(20) NOT NULL,
  `jaar` smallint(6) DEFAULT NULL,
  `titel` varchar(30) NOT NULL,
  `cat_id` bigint(20) NOT NULL,
  `uitg_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `boeken`
--

INSERT INTO `boeken` (`boek_id`, `auteur_id`, `jaar`, `titel`, `cat_id`, `uitg_id`) VALUES
(1, 1, 1953, 'Kaas', 2, 4),
(2, 2, 1962, 'Jan De Lichte', 2, 5),
(3, 2, 1964, 'Geuzenboek', 2, 5),
(4, 3, 1983, 'Het verdriet van België', 2, 6),
(5, 3, 1996, 'De geruchten', 1, 6),
(6, 3, 1970, 'De koele minnaar', 2, 6),
(7, 4, 1993, 'Kartonnen dozen', 2, 7),
(8, 5, 1995, 'Mobotu', 1, 1),
(9, 15, 1995, 'Programmeren met Turbo Pascal', 3, 9),
(10, 15, 1996, 'Programmeren met C++', 3, 9),
(11, 15, 1995, 'Programmeren met LISP', 3, 9),
(12, 14, 1989, 'Gestructureerde', 3, 9),
(13, 14, 1992, 'OO software ontwerp', 3, 9),
(14, 12, 1997, 'Compleet handboek Access 97', 3, 8),
(15, 12, 1999, 'Compleet handboek Access 2000', 3, 8),
(16, 12, 1995, 'Compleet handboek Access 95', 3, 8),
(17, 11, 1999, 'Tuinieren voor beginnners', 1, 7),
(18, 11, 1999, 'Tuinieren voor gevorderden', 1, 6),
(19, 11, 1998, 'Japanse tuinen', 1, 6),
(20, 11, 2000, 'Afrikaanse tuinen', 1, 6);

-- --------------------------------------------------------

--
-- Table structure for table `brouwers`
--

CREATE TABLE `brouwers` (
  `brouwernr` int(11) NOT NULL,
  `brnaam` varchar(50) DEFAULT NULL,
  `adres` varchar(50) DEFAULT NULL,
  `postcode` smallint(6) DEFAULT NULL,
  `gemeente` varchar(50) NOT NULL,
  `omzet` int(11) DEFAULT NULL,
  `test1` varchar(20) NOT NULL,
  `test3` varchar(10) DEFAULT NULL,
  `test2` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `categorie`
--

CREATE TABLE `categorie` (
  `cat_id` bigint(20) NOT NULL,
  `categorie` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `categorie`
--

INSERT INTO `categorie` (`cat_id`, `categorie`) VALUES
(1, 'non-fictie'),
(2, 'fictie'),
(3, 'wetenschappelijk');

-- --------------------------------------------------------

--
-- Table structure for table `klant`
--

CREATE TABLE `klant` (
  `klant_id` bigint(20) NOT NULL,
  `klantnaam` varchar(30) NOT NULL,
  `plaats` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `klant`
--

INSERT INTO `klant` (`klant_id`, `klantnaam`, `plaats`) VALUES
(1, 'Maertens', 'Brugge'),
(2, 'Deblaere', 'Gent'),
(3, 'Vanzever', 'Brugge'),
(4, 'Vermander', 'Brugge'),
(5, 'Willems', 'Gent'),
(6, 'Peeters', 'Brugge'),
(7, 'Peeters', 'Oostende'),
(8, 'Holvoet', 'Oostende'),
(9, 'Braet', 'Brugge'),
(10, 'Arnolds', 'Blankenberge');

-- --------------------------------------------------------

--
-- Table structure for table `uitgever`
--

CREATE TABLE `uitgever` (
  `uitg_id` bigint(20) NOT NULL,
  `uitgever` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `uitgever`
--

INSERT INTO `uitgever` (`uitg_id`, `uitgever`) VALUES
(1, 'Hadewijch'),
(4, 'Querido'),
(5, 'Arbeiderspers'),
(6, 'De Bezige Bij'),
(7, 'Prometheus'),
(8, 'QUE'),
(9, 'Academic');

-- --------------------------------------------------------

--
-- Table structure for table `uitleen`
--

CREATE TABLE `uitleen` (
  `uitlnr` bigint(20) NOT NULL,
  `boek_id` bigint(20) NOT NULL,
  `datum` date NOT NULL,
  `klant_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `uitleen`
--

INSERT INTO `uitleen` (`uitlnr`, `boek_id`, `datum`, `klant_id`) VALUES
(1, 3, '2008-05-01', 3),
(2, 2, '2008-05-01', 3),
(3, 8, '2008-05-03', 1),
(4, 4, '2008-05-03', 1),
(5, 7, '2008-05-06', 2),
(6, 14, '2008-09-01', 9),
(7, 15, '2008-09-01', 9),
(8, 18, '2008-09-05', 10),
(9, 12, '2008-09-12', 7),
(10, 20, '2008-09-09', 8);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auteur`
--
ALTER TABLE `auteur`
  ADD PRIMARY KEY (`auteur_id`);

--
-- Indexes for table `boeken`
--
ALTER TABLE `boeken`
  ADD PRIMARY KEY (`boek_id`),
  ADD KEY `auteur_id` (`auteur_id`),
  ADD KEY `cat_id` (`cat_id`),
  ADD KEY `uitg_id` (`uitg_id`);

--
-- Indexes for table `brouwers`
--
ALTER TABLE `brouwers`
  ADD PRIMARY KEY (`brouwernr`);

--
-- Indexes for table `categorie`
--
ALTER TABLE `categorie`
  ADD PRIMARY KEY (`cat_id`);

--
-- Indexes for table `klant`
--
ALTER TABLE `klant`
  ADD PRIMARY KEY (`klant_id`);

--
-- Indexes for table `uitgever`
--
ALTER TABLE `uitgever`
  ADD PRIMARY KEY (`uitg_id`);

--
-- Indexes for table `uitleen`
--
ALTER TABLE `uitleen`
  ADD PRIMARY KEY (`uitlnr`),
  ADD KEY `boek_id` (`boek_id`),
  ADD KEY `klant_id` (`klant_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brouwers`
--
ALTER TABLE `brouwers`
  MODIFY `brouwernr` int(11) NOT NULL AUTO_INCREMENT;
--
-- Constraints for dumped tables
--

--
-- Constraints for table `boeken`
--
ALTER TABLE `boeken`
  ADD CONSTRAINT `boeken_ibfk_1` FOREIGN KEY (`auteur_id`) REFERENCES `auteur` (`auteur_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `boeken_ibfk_2` FOREIGN KEY (`cat_id`) REFERENCES `categorie` (`cat_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `boeken_ibfk_3` FOREIGN KEY (`uitg_id`) REFERENCES `uitgever` (`uitg_id`) ON UPDATE CASCADE;

--
-- Constraints for table `uitleen`
--
ALTER TABLE `uitleen`
  ADD CONSTRAINT `uitleen_ibfk_1` FOREIGN KEY (`boek_id`) REFERENCES `boeken` (`boek_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `uitleen_ibfk_2` FOREIGN KEY (`klant_id`) REFERENCES `klant` (`klant_id`) ON UPDATE CASCADE;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
