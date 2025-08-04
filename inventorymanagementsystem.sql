-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Aug 04, 2025 at 02:07 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `inventorymanagementsystem`
--

-- --------------------------------------------------------

--
-- Table structure for table `audittrails`
--

DROP TABLE IF EXISTS `audittrails`;
CREATE TABLE IF NOT EXISTS `audittrails` (
  `id` int NOT NULL AUTO_INCREMENT,
  `datetime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `username` varchar(250) NOT NULL,
  `action` varchar(250) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=783 DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
CREATE TABLE IF NOT EXISTS `category` (
  `categoryid` varchar(250) NOT NULL,
  `categoryname` varchar(250) NOT NULL,
  `categorydescription` varchar(250) NOT NULL,
  PRIMARY KEY (`categoryid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `companyprofile`
--

DROP TABLE IF EXISTS `companyprofile`;
CREATE TABLE IF NOT EXISTS `companyprofile` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(250) NOT NULL,
  `profilepicture` varchar(1000) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `companyprofile`
--

INSERT INTO `companyprofile` (`id`, `name`, `profilepicture`) VALUES
(1, 'PSRC IMS', 'picture/images.png');

-- --------------------------------------------------------

--
-- Table structure for table `deliverorder`
--

DROP TABLE IF EXISTS `deliverorder`;
CREATE TABLE IF NOT EXISTS `deliverorder` (
  `id` int NOT NULL AUTO_INCREMENT,
  `productid` varchar(250) NOT NULL,
  `name` varchar(250) NOT NULL,
  `variant` varchar(200) DEFAULT NULL,
  `quantity` int NOT NULL,
  `unitprice` int NOT NULL,
  `location` varchar(200) NOT NULL,
  `addeddate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ForwardTo` varchar(250) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=57 DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
CREATE TABLE IF NOT EXISTS `inventory` (
  `id` varchar(200) NOT NULL,
  `name` varchar(200) NOT NULL,
  `quantity` int NOT NULL,
  `unitprice` decimal(20,2) NOT NULL,
  `variant` varchar(200) DEFAULT NULL,
  `description` varchar(300) NOT NULL,
  `category` varchar(200) NOT NULL,
  `status` varchar(200) NOT NULL,
  `image` varchar(200) NOT NULL,
  `addeddate` timestamp NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `location`
--

DROP TABLE IF EXISTS `location`;
CREATE TABLE IF NOT EXISTS `location` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(250) NOT NULL,
  `address` varchar(250) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `location`
--

INSERT INTO `location` (`id`, `name`, `address`) VALUES
(3, 'Aeon Tebrau', 'Ã†ON Mall Tebrau City, S15 level 2, Centre Court, Aeon Tebrau City Shopping Centre, Persiaran Desa Tebrau, Taman Desa Tebrau, 81100 Johor Bahru, Johor'),
(6, 'Aeon Bukit Indah', 'Grand Mezzanine, 8, Jalan Indah 15/2, Taman Bukit Indah, 81200 Johor Bahru, Johor'),
(7, 'new location', '109, Jalan Putra Squre, Johor Bahru, Johor');

-- --------------------------------------------------------

--
-- Table structure for table `loginouthistory`
--

DROP TABLE IF EXISTS `loginouthistory`;
CREATE TABLE IF NOT EXISTS `loginouthistory` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(11) NOT NULL,
  `login` timestamp NOT NULL,
  `logout` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=156 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `loginouthistory`
--

INSERT INTO `loginouthistory` (`id`, `username`, `login`, `logout`) VALUES
(147, 'harzixuan', '2025-03-16 10:09:21', '2025-03-16 10:11:26'),
(146, 'harzixuan', '2025-03-12 14:22:13', '2025-03-12 14:23:26'),
(145, 'harzixuan', '2025-03-12 14:21:30', '2025-03-12 14:22:01'),
(144, 'harzixuan', '2025-03-12 14:19:32', '2025-03-12 14:21:15'),
(143, 'harzixuan', '2025-03-12 07:14:31', '2025-03-12 07:15:14'),
(142, 'harzixuan', '2025-03-12 07:08:46', '2025-03-12 07:14:10'),
(141, 'harzixuan', '2024-03-13 15:55:25', '2024-03-13 16:22:39'),
(140, 'harzixuan', '2023-12-30 16:52:27', '2023-12-30 16:54:48'),
(139, 'harzixuan', '2023-11-17 04:39:17', '2023-11-17 06:40:40'),
(138, 'harzixuan', '2023-11-17 01:42:46', '2023-11-17 01:42:58'),
(137, 'harzixuan', '2023-11-16 14:09:49', '2023-11-16 17:49:28'),
(136, 'harzixuan', '2023-11-16 07:17:48', '2023-11-16 07:17:54'),
(135, 'harzixuan', '2023-11-16 07:15:27', '2023-11-16 07:17:24'),
(134, 'admin1', '2023-11-16 07:12:55', '2023-11-16 07:15:05'),
(133, 'harzixuan', '2023-11-16 07:01:43', '2023-11-16 07:12:48'),
(132, 'harzixuan', '2023-11-16 06:32:38', '2023-11-16 06:55:52'),
(131, 'harzixuan', '2023-11-16 06:25:48', '2023-11-16 06:32:22'),
(130, 'harzixuan', '2023-11-16 05:19:44', '2023-11-16 06:08:50'),
(129, 'rc', '2023-11-16 03:25:42', '2023-11-16 04:09:08'),
(128, 'harzixuan', '2023-11-16 03:24:26', '2023-11-16 03:25:36'),
(127, 'harzixuan', '2023-11-16 02:47:00', '2023-11-16 03:24:03'),
(126, 'harzixuan', '2023-11-16 02:45:10', '2023-11-16 02:46:48'),
(125, 'harzixuan', '2023-11-16 02:19:23', '2023-11-16 02:44:38'),
(124, 'harzixuan', '2023-11-16 02:12:22', '2023-11-16 02:18:57'),
(123, 'harzixuan', '2023-11-16 02:11:53', '2023-11-16 02:11:55'),
(122, 'harzixuan', '2023-11-16 01:52:56', '2023-11-16 02:11:42'),
(121, 'admin2', '2023-11-16 01:17:13', '2023-11-16 01:38:54'),
(120, 'admin2', '2023-11-16 00:38:25', '2023-11-16 01:17:03'),
(119, 'admin2', '2023-11-16 00:37:39', '2023-11-16 00:37:56'),
(118, 'admin2', '2023-11-16 00:33:38', '2023-11-16 00:37:36'),
(117, 'admin2', '2023-11-15 15:22:30', '2023-11-15 19:56:54'),
(148, 'harzixuan', '2025-07-31 02:35:55', '2025-07-31 02:46:07'),
(149, 'harzixuan', '2025-07-31 02:46:23', '2025-07-31 03:45:36'),
(150, 'jxhnnn', '2025-07-31 03:45:54', '2025-07-31 03:48:11'),
(151, 'jxhnnn', '2025-08-01 01:00:56', '2025-08-01 01:42:45'),
(152, 'jxhnnn', '2025-08-01 01:47:15', '2025-08-01 01:51:50'),
(153, 'jxhnnn', '2025-08-01 01:52:36', '2025-08-04 00:32:57'),
(154, 'jxhnnn', '2025-08-04 01:09:10', '2025-08-04 01:09:53'),
(155, 'jxhnnn', '2025-08-04 01:41:25', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `report`
--

DROP TABLE IF EXISTS `report`;
CREATE TABLE IF NOT EXISTS `report` (
  `mainid` int NOT NULL AUTO_INCREMENT,
  `id` varchar(10) NOT NULL,
  `name` varchar(255) NOT NULL,
  `quantity` int NOT NULL,
  `unitprice` decimal(10,2) NOT NULL,
  `description` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL,
  `status` varchar(250) NOT NULL,
  `image` varchar(250) NOT NULL,
  `variant` varchar(255) NOT NULL,
  `Action` varchar(250) NOT NULL,
  `date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`mainid`)
) ENGINE=MyISAM AUTO_INCREMENT=278 DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `passw` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=28 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `passw`, `name`) VALUES
(26, 'admin1', '$2y$10$QywZo8z/lgMkJDHpVx1nXu40/bAQv4BXB31nm.bvMMtlkPcl9Zafy', 'admin1'),
(27, 'jxhnnn', '$2y$10$L0skTA4hFUYI4zbPTxE3GOfjj6A9Wj.IxrxJi432qD6n0xfdb69r.', 'jxhnnn');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
