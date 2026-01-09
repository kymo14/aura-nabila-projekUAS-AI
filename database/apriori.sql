-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 08, 2026 at 06:46 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `apriori`
--

-- --------------------------------------------------------

--
-- Table structure for table `confidence`
--

CREATE TABLE `confidence` (
  `kombinasi1` varchar(250) DEFAULT NULL,
  `kombinasi2` varchar(250) DEFAULT NULL,
  `support_AUB` double DEFAULT NULL,
  `support_A` double DEFAULT NULL,
  `confidence` double DEFAULT NULL,
  `lolos` tinyint(4) DEFAULT NULL,
  `min_support` double DEFAULT NULL,
  `min_confidence` double DEFAULT NULL,
  `nilai_uji_lift` double DEFAULT NULL,
  `korelasi_rule` varchar(50) DEFAULT NULL,
  `id_proses` int(11) NOT NULL DEFAULT 0,
  `jumlah_A` int(11) DEFAULT NULL,
  `jumlah_B` int(11) DEFAULT NULL,
  `jumlah_AB` int(11) DEFAULT NULL,
  `p_supp_A` double DEFAULT NULL,
  `p_supp_B` double DEFAULT NULL,
  `p_conf_AUB` double DEFAULT NULL,
  `from_itemset` int(11) DEFAULT NULL COMMENT 'dari itemset 2/3'
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `confidence`
--

INSERT INTO `confidence` (`kombinasi1`, `kombinasi2`, `support_AUB`, `support_A`, `confidence`, `lolos`, `min_support`, `min_confidence`, `nilai_uji_lift`, `korelasi_rule`, `id_proses`, `jumlah_A`, `jumlah_B`, `jumlah_AB`, `p_supp_A`, `p_supp_B`, `p_conf_AUB`, `from_itemset`) VALUES
('Chicken fish Dumpling 500gr', 'Fiesta chiken nugget 500gr', 33.333333333333, 66.666666666667, 50, 0, 30, 60, 1, 'tidak ada korelasi', 18, 16, 12, 8, 0.66666666666667, 0.5, 0.5, 2),
('Chicken fish Dumpling 500gr', 'Cedea fish dumpling chicken 200gr', 33.333333333333, 66.666666666667, 50, 0, 30, 60, 1, 'tidak ada korelasi', 18, 16, 12, 8, 0.66666666666667, 0.5, 0.5, 2),
('Cedea fish dumpling chicken 200gr', 'Chicken fish Dumpling 500gr', 33.333333333333, 50, 66.666666666666, 1, 30, 60, 1, 'tidak ada korelasi', 18, 12, 16, 8, 0.5, 0.66666666666667, 0.66666666666667, 2),
('Fiesta chiken nugget 500gr', 'Chicken fish Dumpling 500gr', 35.714285714286, 78.571428571429, 45.454545454546, 0, 30, 60, 0.79545454545455, 'korelasi negatif', 19, 11, 8, 5, 0.78571428571429, 0.57142857142857, 0.45454545454545, 2),
('Chicken fish Dumpling 500gr', 'Fiesta chiken nugget 500gr', 35.714285714286, 57.142857142857, 62.5, 1, 30, 60, 0.79545454545455, 'korelasi negatif', 19, 8, 11, 5, 0.57142857142857, 0.78571428571429, 0.625, 2),
('Fiesta chiken nugget 500gr', 'Champ nugget 250gr', 35.714285714286, 78.571428571429, 45.454545454546, 0, 30, 60, 0.90909090909091, 'korelasi negatif', 19, 11, 7, 5, 0.78571428571429, 0.5, 0.45454545454545, 2),
('Champ nugget 250gr', 'Fiesta chiken nugget 500gr', 35.714285714286, 50, 71.428571428572, 1, 30, 60, 0.90909090909091, 'korelasi negatif', 19, 7, 11, 5, 0.5, 0.78571428571429, 0.71428571428571, 2),
('Cedea Swie Kiaw Dumpling 500gr', 'Chicken fish Dumpling 500gr', 35.714285714286, 35.714285714286, 100, 1, 30, 60, 1.75, 'korelasi positif', 19, 5, 8, 5, 0.35714285714286, 0.57142857142857, 1, 2),
('Chicken fish Dumpling 500gr', 'Cedea Swie Kiaw Dumpling 500gr', 35.714285714286, 57.142857142857, 62.5, 1, 30, 60, 1.75, 'korelasi positif', 19, 8, 5, 5, 0.57142857142857, 0.35714285714286, 0.625, 2),
('Fiesta chiken nugget 500gr', 'Chicken fish Dumpling 500gr', 33.333333333333, 50, 66.666666666666, 1, 30, 60, 1, 'tidak ada korelasi', 18, 12, 16, 8, 0.5, 0.66666666666667, 0.66666666666667, 2),
('Chicken fish Dumpling 500gr', 'Champ sosis ayam 375gr', 50, 66.666666666667, 75, 1, 30, 60, 1.125, 'korelasi positif', 18, 16, 16, 12, 0.66666666666667, 0.66666666666667, 0.75, 2),
('Champ sosis ayam 375gr', 'Chicken fish Dumpling 500gr', 50, 66.666666666667, 75, 1, 30, 60, 1.125, 'korelasi positif', 18, 16, 16, 12, 0.66666666666667, 0.66666666666667, 0.75, 2);

-- --------------------------------------------------------

--
-- Table structure for table `itemset1`
--

CREATE TABLE `itemset1` (
  `atribut` varchar(200) DEFAULT NULL,
  `jumlah` int(11) DEFAULT NULL,
  `support` double DEFAULT NULL,
  `lolos` tinyint(4) DEFAULT NULL,
  `id_proses` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `itemset1`
--

INSERT INTO `itemset1` (`atribut`, `jumlah`, `support`, `lolos`, `id_proses`) VALUES
('Champ sosis ayam 375gr', 16, 66.666666666667, 1, 18),
(' Champ nugget 250gr', 0, 0, 0, 18),
(' Chicken fish Dumpling 500gr', 0, 0, 0, 18),
(' Cedea Swie Kiaw Dumpling 500gr', 0, 0, 0, 18),
(' Fiesta chiken nugget 500gr', 0, 0, 0, 18),
(' Fiesta karage 250gr', 0, 0, 0, 18),
('Fiesta chiken nugget 500gr', 12, 50, 1, 18),
(' Cedea fish dumpling chicken 200gr', 0, 0, 0, 18),
(' Champ sosis ayam 375gr', 0, 0, 0, 18),
(' Fish Dumpling cheese 500gr', 0, 0, 0, 18),
('Cedea fish dumpling cheese 200gr', 8, 33.333333333333, 1, 18),
('Chicken fish Dumpling 500gr', 16, 66.666666666667, 1, 18),
(' Cedea fish dumpling cheese 200gr', 0, 0, 0, 18),
('Cedea fish dumpling chicken 200gr', 12, 50, 1, 18),
('Champ nugget 250gr', 8, 33.333333333333, 1, 18),
('Cedea Swie Kiaw Dumpling 500gr', 10, 41.666666666667, 1, 18),
('Champ sosis ayam 375gr', 3, 21.428571428571, 0, 19),
(' Fish Dumpling cheese 500gr', 0, 0, 0, 19),
(' Cedea fish dumpling chicken 200gr', 0, 0, 0, 19),
(' Champ nugget 250gr', 0, 0, 0, 19),
(' Fiesta chiken nugget 500gr', 0, 0, 0, 19),
('Fiesta karage 250gr', 2, 14.285714285714, 0, 19),
('Cedea fish dumpling cheese 200gr', 1, 7.1428571428571, 0, 19),
(' Fiesta fried chiken 500gr', 0, 0, 0, 19),
('Fiesta chiken nugget 500gr', 11, 78.571428571429, 1, 19),
(' Chicken fish Dumpling 500gr', 0, 0, 0, 19),
(' Cedea Swie Kiaw Dumpling 500gr', 0, 0, 0, 19),
('Fiesta fried chiken 500gr', 3, 21.428571428571, 0, 19),
('Cedea Swie Kiaw Dumpling 500gr', 5, 35.714285714286, 1, 19),
('Chicken fish Dumpling 500gr', 8, 57.142857142857, 1, 19),
('Champ nugget 250gr', 7, 50, 1, 19),
(' Fiesta karage 250gr', 0, 0, 0, 19);

-- --------------------------------------------------------

--
-- Table structure for table `itemset2`
--

CREATE TABLE `itemset2` (
  `atribut1` varchar(200) DEFAULT NULL,
  `atribut2` varchar(200) DEFAULT NULL,
  `jumlah` int(11) DEFAULT NULL,
  `support` double DEFAULT NULL,
  `lolos` tinyint(4) DEFAULT NULL,
  `id_proses` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `itemset2`
--

INSERT INTO `itemset2` (`atribut1`, `atribut2`, `jumlah`, `support`, `lolos`, `id_proses`) VALUES
('Champ sosis ayam 375gr', 'Fiesta chiken nugget 500gr', 6, 25, 0, 18),
('Champ sosis ayam 375gr', 'Cedea fish dumpling cheese 200gr', 6, 25, 0, 18),
('Champ sosis ayam 375gr', 'Chicken fish Dumpling 500gr', 12, 50, 1, 18),
('Champ sosis ayam 375gr', 'Cedea fish dumpling chicken 200gr', 7, 29.166666666667, 0, 18),
('Champ sosis ayam 375gr', 'Champ nugget 250gr', 5, 20.833333333333, 0, 18),
('Champ sosis ayam 375gr', 'Cedea Swie Kiaw Dumpling 500gr', 6, 25, 0, 18),
('Fiesta chiken nugget 500gr', 'Cedea fish dumpling cheese 200gr', 3, 12.5, 0, 18),
('Fiesta chiken nugget 500gr', 'Chicken fish Dumpling 500gr', 8, 33.333333333333, 1, 18),
('Fiesta chiken nugget 500gr', 'Cedea fish dumpling chicken 200gr', 6, 25, 0, 18),
('Fiesta chiken nugget 500gr', 'Champ nugget 250gr', 4, 16.666666666667, 0, 18),
('Fiesta chiken nugget 500gr', 'Cedea Swie Kiaw Dumpling 500gr', 5, 20.833333333333, 0, 18),
('Cedea fish dumpling cheese 200gr', 'Chicken fish Dumpling 500gr', 5, 20.833333333333, 0, 18),
('Cedea fish dumpling cheese 200gr', 'Cedea fish dumpling chicken 200gr', 4, 16.666666666667, 0, 18),
('Cedea fish dumpling cheese 200gr', 'Champ nugget 250gr', 3, 12.5, 0, 18),
('Cedea fish dumpling cheese 200gr', 'Cedea Swie Kiaw Dumpling 500gr', 7, 29.166666666667, 0, 18),
('Chicken fish Dumpling 500gr', 'Cedea fish dumpling chicken 200gr', 8, 33.333333333333, 1, 18),
('Chicken fish Dumpling 500gr', 'Champ nugget 250gr', 5, 20.833333333333, 0, 18),
('Chicken fish Dumpling 500gr', 'Cedea Swie Kiaw Dumpling 500gr', 6, 25, 0, 18),
('Cedea fish dumpling chicken 200gr', 'Champ nugget 250gr', 5, 20.833333333333, 0, 18),
('Cedea fish dumpling chicken 200gr', 'Cedea Swie Kiaw Dumpling 500gr', 6, 25, 0, 18),
('Champ nugget 250gr', 'Cedea Swie Kiaw Dumpling 500gr', 4, 16.666666666667, 0, 18),
('Fiesta chiken nugget 500gr', 'Cedea Swie Kiaw Dumpling 500gr', 4, 28.571428571429, 0, 19),
('Fiesta chiken nugget 500gr', 'Chicken fish Dumpling 500gr', 5, 35.714285714286, 1, 19),
('Fiesta chiken nugget 500gr', 'Champ nugget 250gr', 5, 35.714285714286, 1, 19),
('Cedea Swie Kiaw Dumpling 500gr', 'Chicken fish Dumpling 500gr', 5, 35.714285714286, 1, 19),
('Cedea Swie Kiaw Dumpling 500gr', 'Champ nugget 250gr', 1, 7.1428571428571, 0, 19),
('Chicken fish Dumpling 500gr', 'Champ nugget 250gr', 4, 28.571428571429, 0, 19);

-- --------------------------------------------------------

--
-- Table structure for table `itemset3`
--

CREATE TABLE `itemset3` (
  `atribut1` varchar(200) DEFAULT NULL,
  `atribut2` varchar(200) DEFAULT NULL,
  `atribut3` varchar(200) DEFAULT NULL,
  `jumlah` int(11) DEFAULT NULL,
  `support` double DEFAULT NULL,
  `lolos` tinyint(4) DEFAULT NULL,
  `id_proses` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `itemset3`
--

INSERT INTO `itemset3` (`atribut1`, `atribut2`, `atribut3`, `jumlah`, `support`, `lolos`, `id_proses`) VALUES
('Champ sosis ayam 375gr', 'Fiesta chiken nugget 500gr', 'Chicken fish Dumpling 500gr', 5, 20.833333333333, 0, 18),
('Champ sosis ayam 375gr', 'Chicken fish Dumpling 500gr', 'Cedea fish dumpling chicken 200gr', 6, 25, 0, 18),
('Fiesta chiken nugget 500gr', 'Chicken fish Dumpling 500gr', 'Cedea fish dumpling chicken 200gr', 3, 12.5, 0, 18),
('Fiesta chiken nugget 500gr', 'Chicken fish Dumpling 500gr', 'Champ nugget 250gr', 2, 14.285714285714, 0, 19),
('Fiesta chiken nugget 500gr', 'Cedea Swie Kiaw Dumpling 500gr', 'Chicken fish Dumpling 500gr', 4, 28.571428571429, 0, 19),
('Fiesta chiken nugget 500gr', 'Cedea Swie Kiaw Dumpling 500gr', 'Champ nugget 250gr', 1, 7.1428571428571, 0, 19),
('Cedea Swie Kiaw Dumpling 500gr', 'Champ nugget 250gr', 'Chicken fish Dumpling 500gr', 1, 7.1428571428571, 0, 19);

-- --------------------------------------------------------

--
-- Table structure for table `proses_log`
--

CREATE TABLE `proses_log` (
  `id_proses` int(11) NOT NULL,
  `tanggal_mulai` date DEFAULT NULL,
  `tanggal_akhir` date DEFAULT NULL,
  `min_support` double DEFAULT NULL,
  `min_confidence` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `proses_log`
--

INSERT INTO `proses_log` (`id_proses`, `tanggal_mulai`, `tanggal_akhir`, `min_support`, `min_confidence`) VALUES
(18, '2025-12-25', '2026-01-04', 30, 60),
(19, '2025-12-21', '2025-12-25', 30, 60);

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` int(11) NOT NULL,
  `tanggal_transaksi` date DEFAULT NULL,
  `produk` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id_transaksi`, `tanggal_transaksi`, `produk`) VALUES
(1, '2025-12-15', 'Fish Dumpling cheese 500gr, Fiesta chiken nugget 500gr, Champ sosis ayam 375gr'),
(2, '2025-12-15', 'Champ sosis ayam 375gr, Cedea fish dumpling chicken 200gr, Champ nugget 250gr, Fiesta chiken nugget 500gr'),
(3, '2025-12-15', 'Cedea fish dumpling cheese 200gr, Cedea fish dumpling chicken 200gr, Cedea Swie Kiaw Dumpling 500gr, Champ sosis ayam 375gr'),
(4, '2025-12-15', 'Fiesta chiken nugget 500gr, Chicken fish Dumpling 500gr, Fiesta karage 250gr, Cedea fish dumpling chicken 200gr'),
(5, '2025-12-15', 'Champ sosis ayam 375gr, Chicken fish Dumpling 500gr, Champ nugget 250gr, Fiesta chiken nugget 500gr'),
(6, '2025-12-16', 'Cedea fish dumpling chicken 200gr, Champ sosis ayam 375gr'),
(7, '2025-12-16', 'Cedea fish dumpling cheese 200gr, Cedea fish dumpling chicken 200gr, Champ sosis ayam 375gr'),
(8, '2025-12-16', 'Champ nugget 250gr, Chicken fish Dumpling 500gr, Cedea fish dumpling chicken 200gr'),
(9, '2025-12-16', 'Cedea fish dumpling cheese 200gr, Cedea fish dumpling chicken 200gr, Cedea Swie Kiaw Dumpling 500gr, Champ sosis ayam 375gr'),
(10, '2025-12-16', 'Champ nugget 250gr, Chicken fish Dumpling 500gr, Fiesta chiken nugget 500gr'),
(11, '2025-12-16', 'Fiesta chiken nugget 500gr, Chicken fish Dumpling 500gr, Cedea fish dumpling chicken 200gr'),
(12, '2025-12-16', 'Fiesta chiken nugget 500gr, Chicken fish Dumpling 500gr, Cedea Swie Kiaw Dumpling 500gr, Cedea fish dumpling chicken 200gr'),
(13, '2025-12-17', 'Cedea fish dumpling cheese 200gr, Chicken fish Dumpling 500gr, Fiesta fried chiken 500gr, Cedea fish dumpling chicken 200gr'),
(14, '2025-12-17', 'Champ sosis ayam 375gr, Fish Dumpling cheese 500gr, Chicken fish Dumpling 500gr, Cedea fish dumpling cheese 200gr, Cedea fish dumpling chicken 200gr, Fiesta fried chiken 500gr, Fiesta karage 250gr'),
(15, '2025-12-17', 'Fiesta chiken nugget 500gr, Champ nugget 250gr, Chicken fish Dumpling 500gr, Cedea Swie Kiaw Dumpling 500gr, Cedea fish dumpling chicken 200gr'),
(16, '2025-12-18', 'Fiesta chiken nugget 500gr, Chicken fish Dumpling 500gr, Champ nugget 250gr, Cedea fish dumpling chicken 200gr'),
(17, '2025-12-19', 'Chicken fish Dumpling 500gr, Cedea fish dumpling cheese 200gr'),
(18, '2025-12-19', 'Cedea Swie Kiaw Dumpling 500gr, Fish Dumpling cheese 500gr, Fiesta chiken nugget 500gr, Champ nugget 250gr, Cedea fish dumpling cheese 200gr'),
(19, '2025-12-20', 'Champ sosis ayam 375gr, Chicken fish Dumpling 500gr, Cedea fish dumpling cheese 200gr, Cedea fish dumpling chicken 200gr'),
(20, '2025-12-20', 'Fish Dumpling cheese 500gr, Champ sosis ayam 375gr, Fiesta fried chiken 500gr, Cedea fish dumpling cheese 200gr'),
(21, '2025-12-20', 'Fish Dumpling cheese 500gr, Chicken fish Dumpling 500gr, Fiesta karage 250gr, Cedea fish dumpling chicken 200gr'),
(22, '2025-12-20', 'Champ sosis ayam 375gr, Chicken fish Dumpling 500gr, Fiesta karage 250gr, Cedea fish dumpling chicken 200gr'),
(23, '2025-12-21', 'Champ sosis ayam 375gr, Fish Dumpling cheese 500gr, Cedea fish dumpling chicken 200gr, Champ nugget 250gr, Fiesta chiken nugget 500gr'),
(24, '2025-12-22', 'Fiesta karage 250gr, Cedea fish dumpling chicken 200gr, Fiesta chiken nugget 500gr'),
(25, '2025-12-22', 'Cedea fish dumpling cheese 200gr, Cedea fish dumpling chicken 200gr, Fiesta fried chiken 500gr, Fiesta chiken nugget 500gr'),
(26, '2025-12-23', 'Fiesta chiken nugget 500gr, Chicken fish Dumpling 500gr, Champ nugget 250gr, Cedea fish dumpling chicken 200gr'),
(27, '2025-12-23', 'Fiesta chiken nugget 500gr, Chicken fish Dumpling 500gr, Cedea Swie Kiaw Dumpling 500gr, Cedea fish dumpling chicken 200gr'),
(28, '2025-12-23', 'Champ sosis ayam 375gr, Cedea fish dumpling chicken 200gr, Champ nugget 250gr, Fiesta chiken nugget 500gr'),
(29, '2025-12-23', 'Fiesta fried chiken 500gr, Fiesta chiken nugget 500gr, Champ nugget 250gr'),
(30, '2025-12-23', 'Cedea Swie Kiaw Dumpling 500gr, Chicken fish Dumpling 500gr, Cedea fish dumpling chicken 200gr'),
(31, '2025-12-24', 'Fiesta chiken nugget 500gr'),
(32, '2025-12-24', 'Chicken fish Dumpling 500gr, Champ nugget 250gr'),
(33, '2025-12-24', 'Champ nugget 250gr, Chicken fish Dumpling 500gr, Cedea fish dumpling chicken 200gr'),
(34, '2025-12-24', 'Cedea Swie Kiaw Dumpling 500gr, Chicken fish Dumpling 500gr, Fiesta fried chiken 500gr, Fiesta chiken nugget 500gr'),
(35, '2025-12-25', 'Champ sosis ayam 375gr, Champ nugget 250gr, Chicken fish Dumpling 500gr, Cedea Swie Kiaw Dumpling 500gr, Fiesta chiken nugget 500gr, Fiesta karage 250gr'),
(36, '2025-12-25', 'Fiesta chiken nugget 500gr, Chicken fish Dumpling 500gr, Cedea Swie Kiaw Dumpling 500gr, Cedea fish dumpling chicken 200gr'),
(37, '2025-12-26', 'Champ sosis ayam 375gr, Chicken fish Dumpling 500gr, Cedea fish dumpling chicken 200gr'),
(38, '2025-12-26', 'Fiesta chiken nugget 500gr, Chicken fish Dumpling 500gr, Champ nugget 250gr, Cedea fish dumpling chicken 200gr'),
(39, '2025-12-26', 'Fiesta chiken nugget 500gr, Champ nugget 250gr, Chicken fish Dumpling 500gr, Champ sosis ayam 375gr, Cedea fish dumpling chicken 200gr'),
(40, '2025-12-26', 'Champ sosis ayam 375gr, Fish Dumpling cheese 500gr'),
(41, '2025-12-26', 'Champ sosis ayam 375gr, Chicken fish Dumpling 500gr, Fish Dumpling cheese 500gr, Fiesta chiken nugget 500gr'),
(42, '2025-12-27', 'Cedea fish dumpling cheese 200gr, Fish Dumpling cheese 500gr, Fiesta chiken nugget 500gr, Cedea Swie Kiaw Dumpling 500gr, Champ sosis ayam 375gr'),
(43, '2025-12-27', 'Chicken fish Dumpling 500gr, Fiesta chiken nugget 500gr'),
(44, '2025-12-28', 'Champ sosis ayam 375gr, Cedea Swie Kiaw Dumpling 500gr, Chicken fish Dumpling 500gr, Cedea fish dumpling cheese 200gr, Cedea fish dumpling chicken 200gr, Fish Dumpling cheese 500gr'),
(45, '2025-12-28', 'Cedea fish dumpling chicken 200gr, Fiesta chiken nugget 500gr'),
(46, '2025-12-28', 'Champ nugget 250gr, Fiesta karage 250gr'),
(47, '2025-12-28', 'Cedea fish dumpling cheese 200gr, Champ nugget 250gr, Cedea fish dumpling chicken 200gr, Cedea Swie Kiaw Dumpling 500gr, Champ sosis ayam 375gr, Fish Dumpling cheese 500gr'),
(48, '2025-12-29', 'Champ sosis ayam 375gr, Chicken fish Dumpling 500gr, Champ nugget 250gr, Cedea fish dumpling chicken 200gr'),
(49, '2025-12-29', 'Champ sosis ayam 375gr, Chicken fish Dumpling 500gr, Fiesta karage 250gr, Fiesta chiken nugget 500gr'),
(50, '2025-12-29', 'Cedea Swie Kiaw Dumpling 500gr, Cedea fish dumpling chicken 200gr, Fiesta chiken nugget 500gr'),
(51, '2025-12-30', 'Champ sosis ayam 375gr'),
(52, '2025-12-31', 'Cedea Swie Kiaw Dumpling 500gr, Chicken fish Dumpling 500gr, Cedea fish dumpling cheese 200gr'),
(53, '2025-12-31', 'Cedea fish dumpling cheese 200gr, Champ nugget 250gr, Cedea fish dumpling chicken 200gr, Cedea Swie Kiaw Dumpling 500gr, Fiesta chiken nugget 500gr, Fish Dumpling cheese 500gr'),
(54, '2025-12-31', 'Champ sosis ayam 375gr, Cedea Swie Kiaw Dumpling 500gr, Chicken fish Dumpling 500gr, Cedea fish dumpling cheese 200gr, Cedea fish dumpling chicken 200gr'),
(55, '2025-12-31', 'Cedea fish dumpling cheese 200gr, Champ nugget 250gr, Chicken fish Dumpling 500gr, Cedea Swie Kiaw Dumpling 500gr, Champ sosis ayam 375gr'),
(56, '2026-01-01', 'Champ sosis ayam 375gr, Fish Dumpling cheese 500gr, Chicken fish Dumpling 500gr, Cedea fish dumpling cheese 200gr, Fiesta chiken nugget 500gr'),
(57, '2026-01-01', 'Champ sosis ayam 375gr, Fiesta karage 250gr, Chicken fish Dumpling 500gr, Fish Dumpling cheese 500gr, Cedea fish dumpling chicken 200gr'),
(58, '2026-01-02', 'Chicken fish Dumpling 500gr, Champ sosis ayam 375gr'),
(59, '2025-01-05', 'Cedea Swie Kiaw Dumpling 500gr, Chicken fish Dumpling 500gr, Cedea fish dumpling chicken 200gr'),
(60, '2025-01-05', 'Cedea Swie Kiaw Dumpling 500gr, Chicken fish Dumpling 500gr, Cedea fish dumpling chicken 200gr');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `level` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `password`, `level`) VALUES
(1, 'admin', '21232f297a57a5a743894a0e4a801fc3', 1),
(2, 'user', 'ee11cbb19052e40b07aac0ca060c23ee', 2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `proses_log`
--
ALTER TABLE `proses_log`
  ADD PRIMARY KEY (`id_proses`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `proses_log`
--
ALTER TABLE `proses_log`
  MODIFY `id_proses` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=655;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
