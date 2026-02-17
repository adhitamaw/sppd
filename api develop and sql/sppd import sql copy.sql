-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3307
-- Generation Time: Feb 17, 2026 at 08:12 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sppd`
--

-- --------------------------------------------------------

--
-- Table structure for table `pesawat`
--

CREATE TABLE `pesawat` (
  `id` int NOT NULL,
  `Asal` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `Tujuan` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `harga` decimal(15,2) DEFAULT NULL,
  `airline` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `flight_code` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pesawat`
--

INSERT INTO `pesawat` (`id`, `Asal`, `Tujuan`, `harga`, `airline`, `flight_code`, `created_at`, `updated_at`) VALUES
(1, 'Jakarta', 'Batam', 850000.00, 'Garuda Indonesia', 'GA-123', '2026-02-17 17:48:11', '2026-02-17 17:48:11'),
(2, 'Batam', 'Jakarta', 900000.00, 'Garuda Indonesia', 'GA-124', '2026-02-17 17:48:11', '2026-02-17 17:48:11'),
(3, 'Jakarta', 'Surabaya', 750000.00, 'Lion Air', 'JT-456', '2026-02-17 17:48:11', '2026-02-17 17:48:11'),
(4, 'Surabaya', 'Jakarta', 780000.00, 'Lion Air', 'JT-457', '2026-02-17 17:48:11', '2026-02-17 17:48:11'),
(5, 'Batam', 'Medan', 650000.00, 'Citilink', 'QG-789', '2026-02-17 17:48:11', '2026-02-17 17:48:11'),
(6, 'Medan', 'Batam', 680000.00, 'Citilink', 'QG-790', '2026-02-17 17:48:11', '2026-02-17 17:48:11'),
(7, 'Jakarta', 'Bali', 1200000.00, 'Garuda Indonesia', 'GA-234', '2026-02-17 17:48:11', '2026-02-17 17:48:11'),
(8, 'Bali', 'Jakarta', 1250000.00, 'Garuda Indonesia', 'GA-235', '2026-02-17 17:48:11', '2026-02-17 17:48:11'),
(9, 'Banda Aceh', 'Jakarta', 1500000.00, 'Garuda Indonesia', 'GA-301', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(10, 'Jakarta', 'Banda Aceh', 1450000.00, 'Garuda Indonesia', 'GA-302', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(11, 'Banda Aceh', 'Medan', 800000.00, 'Citilink', 'QG-401', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(12, 'Medan', 'Banda Aceh', 820000.00, 'Citilink', 'QG-402', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(13, 'Medan', 'Jakarta', 1200000.00, 'Lion Air', 'JT-501', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(14, 'Jakarta', 'Medan', 1180000.00, 'Lion Air', 'JT-502', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(15, 'Medan', 'Surabaya', 1400000.00, 'Sriwijaya Air', 'SJ-601', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(16, 'Surabaya', 'Medan', 1420000.00, 'Sriwijaya Air', 'SJ-602', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(17, 'Padang', 'Jakarta', 1100000.00, 'Garuda Indonesia', 'GA-701', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(18, 'Jakarta', 'Padang', 1080000.00, 'Garuda Indonesia', 'GA-702', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(19, 'Padang', 'Batam', 700000.00, 'Lion Air', 'JT-801', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(20, 'Batam', 'Padang', 720000.00, 'Lion Air', 'JT-802', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(21, 'Pekanbaru', 'Jakarta', 950000.00, 'Citilink', 'QG-901', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(22, 'Jakarta', 'Pekanbaru', 930000.00, 'Citilink', 'QG-902', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(23, 'Pekanbaru', 'Batam', 600000.00, 'Sriwijaya Air', 'SJ-1001', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(24, 'Batam', 'Pekanbaru', 620000.00, 'Sriwijaya Air', 'SJ-1002', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(25, 'Pekanbaru', 'Medan', 750000.00, 'Lion Air', 'JT-1101', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(26, 'Medan', 'Pekanbaru', 770000.00, 'Lion Air', 'JT-1102', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(27, 'Jambi', 'Jakarta', 900000.00, 'Garuda Indonesia', 'GA-1201', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(28, 'Jakarta', 'Jambi', 880000.00, 'Garuda Indonesia', 'GA-1202', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(29, 'Jambi', 'Batam', 650000.00, 'Citilink', 'QG-1301', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(30, 'Batam', 'Jambi', 670000.00, 'Citilink', 'QG-1302', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(31, 'Palembang', 'Jakarta', 850000.00, 'Lion Air', 'JT-1401', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(32, 'Jakarta', 'Palembang', 830000.00, 'Lion Air', 'JT-1402', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(33, 'Palembang', 'Batam', 750000.00, 'Sriwijaya Air', 'SJ-1501', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(34, 'Batam', 'Palembang', 770000.00, 'Sriwijaya Air', 'SJ-1502', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(35, 'Bengkulu', 'Jakarta', 950000.00, 'Garuda Indonesia', 'GA-1601', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(36, 'Jakarta', 'Bengkulu', 930000.00, 'Garuda Indonesia', 'GA-1602', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(37, 'Bandar Lampung', 'Jakarta', 700000.00, 'Citilink', 'QG-1701', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(38, 'Jakarta', 'Bandar Lampung', 680000.00, 'Citilink', 'QG-1702', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(39, 'Pangkal Pinang', 'Jakarta', 800000.00, 'Lion Air', 'JT-1801', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(40, 'Jakarta', 'Pangkal Pinang', 780000.00, 'Lion Air', 'JT-1802', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(41, 'Pangkal Pinang', 'Batam', 550000.00, 'Sriwijaya Air', 'SJ-1901', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(42, 'Batam', 'Pangkal Pinang', 570000.00, 'Sriwijaya Air', 'SJ-1902', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(43, 'Tanjung Pinang', 'Jakarta', 900000.00, 'Garuda Indonesia', 'GA-2001', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(44, 'Jakarta', 'Tanjung Pinang', 880000.00, 'Garuda Indonesia', 'GA-2002', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(45, 'Tanjung Pinang', 'Batam', 350000.00, 'Citilink', 'QG-2101', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(46, 'Batam', 'Tanjung Pinang', 370000.00, 'Citilink', 'QG-2102', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(47, 'Bandung', 'Jakarta', 500000.00, 'Citilink', 'QG-2201', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(48, 'Jakarta', 'Bandung', 480000.00, 'Citilink', 'QG-2202', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(49, 'Bandung', 'Surabaya', 900000.00, 'Lion Air', 'JT-2301', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(50, 'Surabaya', 'Bandung', 920000.00, 'Lion Air', 'JT-2302', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(51, 'Semarang', 'Jakarta', 700000.00, 'Garuda Indonesia', 'GA-2401', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(52, 'Jakarta', 'Semarang', 680000.00, 'Garuda Indonesia', 'GA-2402', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(53, 'Semarang', 'Surabaya', 600000.00, 'Citilink', 'QG-2501', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(54, 'Surabaya', 'Semarang', 620000.00, 'Citilink', 'QG-2502', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(55, 'Yogyakarta', 'Jakarta', 750000.00, 'Garuda Indonesia', 'GA-2601', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(56, 'Jakarta', 'Yogyakarta', 730000.00, 'Garuda Indonesia', 'GA-2602', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(57, 'Yogyakarta', 'Batam', 1100000.00, 'Lion Air', 'JT-2701', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(58, 'Batam', 'Yogyakarta', 1120000.00, 'Lion Air', 'JT-2702', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(59, 'Surabaya', 'Batam', 1200000.00, 'Sriwijaya Air', 'SJ-2801', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(60, 'Batam', 'Surabaya', 1220000.00, 'Sriwijaya Air', 'SJ-2802', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(61, 'Surabaya', 'Bali', 450000.00, 'Citilink', 'QG-2901', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(62, 'Bali', 'Surabaya', 470000.00, 'Citilink', 'QG-2902', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(63, 'Denpasar', 'Batam', 1300000.00, 'Garuda Indonesia', 'GA-3001', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(64, 'Batam', 'Denpasar', 1320000.00, 'Garuda Indonesia', 'GA-3002', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(65, 'Denpasar', 'Medan', 1500000.00, 'Lion Air', 'JT-3101', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(66, 'Medan', 'Denpasar', 1520000.00, 'Lion Air', 'JT-3102', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(67, 'Makassar', 'Jakarta', 1400000.00, 'Garuda Indonesia', 'GA-3201', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(68, 'Jakarta', 'Makassar', 1380000.00, 'Garuda Indonesia', 'GA-3202', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(69, 'Makassar', 'Surabaya', 1100000.00, 'Lion Air', 'JT-3301', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(70, 'Surabaya', 'Makassar', 1120000.00, 'Lion Air', 'JT-3302', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(71, 'Makassar', 'Batam', 1600000.00, 'Sriwijaya Air', 'SJ-3401', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(72, 'Batam', 'Makassar', 1620000.00, 'Sriwijaya Air', 'SJ-3402', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(73, 'Manado', 'Jakarta', 1800000.00, 'Garuda Indonesia', 'GA-3501', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(74, 'Jakarta', 'Manado', 1780000.00, 'Garuda Indonesia', 'GA-3502', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(75, 'Manado', 'Makassar', 900000.00, 'Lion Air', 'JT-3601', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(76, 'Makassar', 'Manado', 920000.00, 'Lion Air', 'JT-3602', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(77, 'Balikpapan', 'Jakarta', 1500000.00, 'Garuda Indonesia', 'GA-3701', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(78, 'Jakarta', 'Balikpapan', 1480000.00, 'Garuda Indonesia', 'GA-3702', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(79, 'Balikpapan', 'Surabaya', 1200000.00, 'Citilink', 'QG-3801', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(80, 'Surabaya', 'Balikpapan', 1220000.00, 'Citilink', 'QG-3802', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(81, 'Banda Aceh', 'Pekanbaru', 1100000.00, 'Sriwijaya Air', 'SJ-9001', '2026-02-17 18:28:11', '2026-02-17 18:28:11'),
(82, 'Pekanbaru', 'Banda Aceh', 1120000.00, 'Sriwijaya Air', 'SJ-9002', '2026-02-17 18:28:11', '2026-02-17 18:28:11');

-- --------------------------------------------------------

--
-- Table structure for table `provinsi_indonesia`
--

CREATE TABLE `provinsi_indonesia` (
  `id` int NOT NULL,
  `kodeProv` varchar(4) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `namaProv` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `kodeKota` varchar(4) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `namaKota` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `provinsi_indonesia`
--

INSERT INTO `provinsi_indonesia` (`id`, `kodeProv`, `namaProv`, `kodeKota`, `namaKota`) VALUES
(1, 'P001', 'Aceh', 'K001', 'Banda Aceh'),
(2, 'P002', 'Sumatera Utara', 'K002', 'Medan'),
(3, 'P003', 'Sumatera Barat', 'K003', 'Padang'),
(4, 'P004', 'Riau', 'K004', 'Pekanbaru'),
(5, 'P005', 'Jambi', 'K005', 'Jambi'),
(6, 'P006', 'Sumatera Selatan', 'K006', 'Palembang'),
(7, 'P007', 'Bengkulu', 'K007', 'Bengkulu'),
(8, 'P008', 'Lampung', 'K008', 'Bandar Lampung'),
(9, 'P009', 'Kepulauan Bangka Belitung', 'K009', 'Pangkal Pinang'),
(10, 'P010', 'Kepulauan Riau', 'K010', 'Tanjung Pinang'),
(11, 'P011', 'DKI Jakarta', 'K011', 'Jakarta'),
(12, 'P012', 'Jawa Barat', 'K012', 'Bandung'),
(13, 'P013', 'Jawa Tengah', 'K013', 'Semarang'),
(14, 'P014', 'DI Yogyakarta', 'K014', 'Yogyakarta'),
(15, 'P015', 'Jawa Timur', 'K015', 'Surabaya'),
(16, 'P016', 'Banten', 'K016', 'Serang'),
(17, 'P017', 'Bali', 'K017', 'Denpasar'),
(18, 'P018', 'Nusa Tenggara Barat', 'K018', 'Mataram'),
(19, 'P019', 'Nusa Tenggara Timur', 'K019', 'Kupang'),
(20, 'P020', 'Kalimantan Barat', 'K020', 'Pontianak'),
(21, 'P021', 'Kalimantan Tengah', 'K021', 'Palangka Raya'),
(22, 'P022', 'Kalimantan Selatan', 'K022', 'Banjarmasin'),
(23, 'P023', 'Kalimantan Timur', 'K023', 'Samarinda'),
(24, 'P024', 'Kalimantan Utara', 'K024', 'Tanjung Selor'),
(25, 'P025', 'Sulawesi Utara', 'K025', 'Manado'),
(26, 'P026', 'Sulawesi Tengah', 'K026', 'Palu'),
(27, 'P027', 'Sulawesi Selatan', 'K027', 'Makassar'),
(28, 'P028', 'Sulawesi Tenggara', 'K028', 'Kendari'),
(29, 'P029', 'Gorontalo', 'K029', 'Gorontalo'),
(30, 'P030', 'Sulawesi Barat', 'K030', 'Mamuju'),
(31, 'P031', 'Maluku', 'K031', 'Ambon'),
(32, 'P032', 'Maluku Utara', 'K032', 'Sofifi'),
(33, 'P033', 'Papua', 'K033', 'Jayapura'),
(34, 'P034', 'Papua Barat', 'K034', 'Manokwari');

-- --------------------------------------------------------

--
-- Table structure for table `tablename`
--

CREATE TABLE `tablename` (
  `EMP_ID` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `CARD_NO` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `EMP_IMAGE_FILE_SEQ` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `EMP_NM` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `GELAR_DPN` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `GELAR_BLKG` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `BIRTH_PLACE` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `BIRTH_DT` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ADDR_JLN` text COLLATE utf8mb4_general_ci,
  `ADDR_KEL` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ADDR_KEC` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ADDR_KOTA` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ADDR_PROV` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `HGT_MEMO` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SKIN_MEMO` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `GEND_CD` varchar(10) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `OP_NO` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `BK_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ACNT_NO` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `OFFCR_STAT_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `FMLY_ALWN_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `GVRMT_ORG_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `GVRMT_ID_OLD` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `GVRMT_ID` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `TMT_CPNS` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `TMT_PNS` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `TMT_CAPEG` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `TMT_BP` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `GRD_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `GRD_CD_TMT` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `GVRMT_GRD_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `GVRMT_GRD_CD_TMT` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `EDU_LEVEL_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `EDU_END_YEAR` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `POS_TP_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `POS_STAT_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `POS_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `POS_CD_TMT` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `GRADE` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `WORK_TP_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `INDIV_MEMO` text COLLATE utf8mb4_general_ci,
  `ORG_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `PREV_WORK_PERD_YEAR_CNT` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `PREV_WORK_PERD_MONTH_CNT` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `OFFCR_TP_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `RES_TP_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `LEAV_TP_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `RETR_DT` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `RETR_RSN_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `RETR_STAT_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `REG_DMT` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `CHG_DMT` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `REG_USER_ID` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `CHG_USER_ID` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `RETR_DOC_NO` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `RETR_DOC_DT` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `RETR_IMAGE_FILE_SEQ` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `RETR_RSN_MEMO` text COLLATE utf8mb4_general_ci,
  `ATTD_SYS_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SIB_CNT` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SIB_SEQ` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `MARRI_STAT_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `HAIR_MEMO` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ENABLE_YN` varchar(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `JOB_NM` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `MKG` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `MKG_MM` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `TMT_BUP` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tablename`
--

INSERT INTO `tablename` (`EMP_ID`, `CARD_NO`, `EMP_IMAGE_FILE_SEQ`, `EMP_NM`, `GELAR_DPN`, `GELAR_BLKG`, `BIRTH_PLACE`, `BIRTH_DT`, `ADDR_JLN`, `ADDR_KEL`, `ADDR_KEC`, `ADDR_KOTA`, `ADDR_PROV`, `HGT_MEMO`, `SKIN_MEMO`, `GEND_CD`, `OP_NO`, `BK_CD`, `ACNT_NO`, `OFFCR_STAT_CD`, `FMLY_ALWN_CD`, `GVRMT_ORG_CD`, `GVRMT_ID_OLD`, `GVRMT_ID`, `TMT_CPNS`, `TMT_PNS`, `TMT_CAPEG`, `TMT_BP`, `GRD_CD`, `GRD_CD_TMT`, `GVRMT_GRD_CD`, `GVRMT_GRD_CD_TMT`, `EDU_LEVEL_CD`, `EDU_END_YEAR`, `POS_TP_CD`, `POS_STAT_CD`, `POS_CD`, `POS_CD_TMT`, `GRADE`, `WORK_TP_CD`, `INDIV_MEMO`, `ORG_CD`, `PREV_WORK_PERD_YEAR_CNT`, `PREV_WORK_PERD_MONTH_CNT`, `OFFCR_TP_CD`, `RES_TP_CD`, `LEAV_TP_CD`, `RETR_DT`, `RETR_RSN_CD`, `RETR_STAT_CD`, `REG_DMT`, `CHG_DMT`, `REG_USER_ID`, `CHG_USER_ID`, `RETR_DOC_NO`, `RETR_DOC_DT`, `RETR_IMAGE_FILE_SEQ`, `RETR_RSN_MEMO`, `ATTD_SYS_CD`, `SIB_CNT`, `SIB_SEQ`, `MARRI_STAT_CD`, `HAIR_MEMO`, `ENABLE_YN`, `JOB_NM`, `MKG`, `MKG_MM`, `TMT_BUP`) VALUES
('9000000000000001', '', '', 'BUDI SANTOSO', '', '', '', '19910115', '', '', '', '', '', '', '', 'Z9999', '', '', '', '', 'C9001', '', '', '', '', '', '', '', 'C9002', '', '', '', '', '', '', '', '', '', '', 'C9003', '', '888888', '0', '0', 'C9004', '', '99999', '', 'C9005', 'C9005', '', '', '', '', '', '', '', '', 'C9006', '0', '0', 'C9007', '', '', '', '', '', ''),
('9000000000000002', '', '', 'ANDI PRASETYO', '', '', '', '19930522', '', '', '', '', '', '', '', 'Z9999', '', '', '', '', 'C9001', '', '', '', '', '', '', '', 'C9002', '', '', '', '', '', '', '', '', '', '', 'C9003', '', '888888', '0', '0', 'C9004', '', '99999', '', 'C9005', 'C9005', '', '', '', '', '', '', '', '', 'C9006', '0', '0', 'C9007', '', '', '', '', '', ''),
('9000000000000003', '', '', 'RINA MAHARANI', '', '', '', '19960710', '', '', '', '', '', '', '', 'Z9999', '', '', '', '', 'C9001', '', '', '', '', '', '', '', 'C9002', '', '', '', '', '', '', '', '', '', '', 'C9003', '', '888888', '0', '0', 'C9004', '', '99999', '', 'C9005', 'C9005', '', '', '', '', '', '', '', '', 'C9006', '0', '0', 'C9007', '', '', '', '', '', ''),
('9000000000000004', '', '1,234', 'DEWI LESTARI', '', '', '', '19881201', '', '', '', '', '', '-', '-', 'Z9998', '', '', '', '', 'C9010', '', '', '', '', '', '', '', 'C9011', '', '', '', '', '', 'C9012', 'C9013', 'C9014', '', '', 'C9015', '-', '888888', '0', '0', 'C9016', '', 'C9017', '', '', 'C9018', '01/01/2020 10:00:00', '01/02/2020 12:00:00', 'user.demo', 'system.demo', '', '', '', '', 'C9020', '0', '0', 'C9021', '-', '', '', '', '', ''),
('9000000000000005', '', '', 'FAJAR NUGRAHA', '', '', '', '19901130', '', '', '', '', '', '', '', 'Z9999', '', '', '', 'C9025', '', '', '', '', '', '', '', '', 'C9002', '', '', '', 'C9026', '', 'C9012', '', '', '', '', '', '', '777777', '', '', 'C9030', '', '', '', '', 'C9031', '05/10/2021 00:00:00', '', 'IMPORT.SYSTEM', '', '', '', '', '-', '', '', '', '', '', '', 'IT SUPPORT SPECIALIST', '', '', ''),
('9000000000000006', '', '', 'AHMAD WIJAYA', '', '', '', '19930418', '', '', '', '', '', '-', '-', 'Z9999', '', 'A9999', '', 'C9040', 'C9041', '', '', '', '', '', '', '20220101', 'C9042', '', 'C9011', '', '', '', 'C9012', '', '', '', 'C9045', 'C9046', '-', '777777', '2', '0', 'C9016', '', 'C9017', '', '', 'C9031', '03/15/2022 08:30:00', '03/15/2022 08:45:00', 'admin.demo', 'admin.demo', '', '', '', '', 'C9050', '1', '4', 'C9021', '-', '', '', '', '', '20301231'),
('9000000000000007', '', '', 'NOVA SAPUTRI', '', '', '', '19980820', '', '', '', '', '', '', '', 'Z9999', '', '', '', '', 'C9001', '', '', '', '', '', '', '', 'C9002', '', '', '', '', '', '', '', '', '', '', 'C9003', '', '888888', '0', '0', 'C9004', '', '99999', '', 'C9005', 'C9005', '', '', '', '', '', '', '', '', 'C9006', '0', '0', 'C9007', '', '', '', '', '', ''),
('9000000000000008', '', '', 'HENDRA GUNAWAN', '', '', '', '19890517', '', '', '', '', '', '', '', 'Z9997', '', '', '', '', 'C9008', '', '', '', '', '', '', '', 'C9009', '', '', '', '', '', '', '', '', '', '', 'C9010', '', '555555', '0', '0', 'C9011', '', '88888', '', 'C9012', 'C9012', '', '', '', '', '', '', '', '', 'C9013', '0', '0', 'C9014', '', '', '', '', '', ''),
('9000000000000009', '', '', 'PUTRI AYUNDA', '', '', '', '19951212', '', '', '', '', '', '', '', 'Z9996', '', '', '', '', 'C9015', '', '', '', '', '', '', '', 'C9016', '', '', '', '', '', '', '', '', '', '', 'C9017', '', '444444', '0', '0', 'C9018', '', '77777', '', 'C9019', 'C9019', '', '', '', '', '', '', '', '', 'C9020', '0', '0', 'C9021', '', '', '', '', '', ''),
('9000000000000010', '', '', 'RIZKY PRATAMA', '', '', '', '19920909', '', '', '', '', '', '', '', 'Z9995', '', '', '', '', 'C9022', '', '', '', '', '', '', '', 'C9023', '', '', '', '', '', '', '', '', '', '', 'C9024', '', '333333', '0', '0', 'C9025', '', '66666', '', 'C9026', 'C9026', '', '', '', '', '', '', '', '', 'C9027', '0', '0', 'C9028', '', '', '', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `us_hr_tbhr_sppd_fee`
--

CREATE TABLE `us_hr_tbhr_sppd_fee` (
  `SPPD_SEQ` int NOT NULL,
  `SPPD_MST_SEQ` int NOT NULL,
  `SPPD_FEE_SEQ` int NOT NULL,
  `FEE_TP_CD` char(5) COLLATE utf8mb4_general_ci NOT NULL,
  `SPPD_ITEM_CD` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ACCM_YN` char(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'N',
  `SPPD_ITEM_NM` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SPPD_ITEM_USE_YN` char(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Y',
  `SPPD_ITEM_DESC` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ITEM_QTY` int DEFAULT NULL,
  `SPPD_FEE_AMT` decimal(15,2) DEFAULT NULL,
  `CURY_CD` char(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `REG_DMT` datetime DEFAULT NULL,
  `REG_USER_ID` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `CHG_DMT` datetime DEFAULT NULL,
  `CHG_USER_ID` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `DECR_VAL` decimal(4,1) DEFAULT NULL,
  `SPPD_ITEM_DETL_CD` char(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `TRANS_TICKET` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N',
  `ORIGIN_MGMT_NO` varchar(4) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `DEST_MGMT_NO` varchar(4) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SPPD_PAGU` decimal(15,2) DEFAULT NULL,
  `TRANSPORT_TP` char(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `KURS_DATE` date DEFAULT NULL,
  `SYS_MGMT_NO` varchar(10) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `EXCH_AMT` decimal(15,2) DEFAULT NULL,
  `PERCENTAGE` decimal(5,2) DEFAULT NULL,
  `PITSTOP_MGMT_NO` varchar(4) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `COUNTRY_CITY_CODE_TP` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `DESCRIPTION` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `us_hr_tbhr_sppd_fee`
--

INSERT INTO `us_hr_tbhr_sppd_fee` (`SPPD_SEQ`, `SPPD_MST_SEQ`, `SPPD_FEE_SEQ`, `FEE_TP_CD`, `SPPD_ITEM_CD`, `ACCM_YN`, `SPPD_ITEM_NM`, `SPPD_ITEM_USE_YN`, `SPPD_ITEM_DESC`, `ITEM_QTY`, `SPPD_FEE_AMT`, `CURY_CD`, `REG_DMT`, `REG_USER_ID`, `CHG_DMT`, `CHG_USER_ID`, `DECR_VAL`, `SPPD_ITEM_DETL_CD`, `TRANS_TICKET`, `ORIGIN_MGMT_NO`, `DEST_MGMT_NO`, `SPPD_PAGU`, `TRANSPORT_TP`, `KURS_DATE`, `SYS_MGMT_NO`, `EXCH_AMT`, `PERCENTAGE`, `PITSTOP_MGMT_NO`, `COUNTRY_CITY_CODE_TP`, `DESCRIPTION`) VALUES
(1, 31, 1, 'FEE01', NULL, 'N', 'hotel', 'Y', NULL, 2, 700000.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'N', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, 30, 1, 'FEE01', NULL, 'N', 'Transportasi', 'Y', NULL, 1, 150000.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'N', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `us_hr_tbhr_sppd_mst`
--

CREATE TABLE `us_hr_tbhr_sppd_mst` (
  `SPPD_MST_SEQ` int NOT NULL,
  `ORG_CD` char(6) COLLATE utf8mb4_general_ci NOT NULL,
  `RQEST_DT` char(8) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `RQST_DOC_NO` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SPPD_DOC_NO` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `PURPS_CNTT` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `TRSPT_CD` char(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ORG_MGMT_NO` varchar(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SPPD_ORG_MEMO` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `DEST_MGMT_NO` varchar(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SPPD_DEST_MEMO` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SPPD_ISSU_DT` char(8) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SPPD_STR_DT` char(8) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SPPD_END_DT` char(8) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ETC_MEMO` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `STAT_CD` char(5) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '00000',
  `APVL_EMP_ID` char(16) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `CC_CNTT` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `REG_DMT` datetime DEFAULT NULL,
  `REG_USER_ID` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `CHG_DMT` datetime DEFAULT NULL,
  `CHG_USER_ID` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ORG_TP` char(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `BASE_TP` char(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `PLH_TP` char(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ORG_NM` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `APRV_ORG_CD` char(6) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `APRV_EMP_ID` char(16) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `APRV_POS_TP` char(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `CHG_STAT_USER_ID` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `CHG_STAT_DMT` datetime DEFAULT NULL,
  `DIKLAT_YN` char(1) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ID_PPK` int DEFAULT NULL,
  `DOC_OWNER` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `us_hr_tbhr_sppd_mst`
--

INSERT INTO `us_hr_tbhr_sppd_mst` (`SPPD_MST_SEQ`, `ORG_CD`, `RQEST_DT`, `RQST_DOC_NO`, `SPPD_DOC_NO`, `PURPS_CNTT`, `TRSPT_CD`, `ORG_MGMT_NO`, `SPPD_ORG_MEMO`, `DEST_MGMT_NO`, `SPPD_DEST_MEMO`, `SPPD_ISSU_DT`, `SPPD_STR_DT`, `SPPD_END_DT`, `ETC_MEMO`, `STAT_CD`, `APVL_EMP_ID`, `CC_CNTT`, `REG_DMT`, `REG_USER_ID`, `CHG_DMT`, `CHG_USER_ID`, `ORG_TP`, `BASE_TP`, `PLH_TP`, `ORG_NM`, `APRV_ORG_CD`, `APRV_EMP_ID`, `APRV_POS_TP`, `CHG_STAT_USER_ID`, `CHG_STAT_DMT`, `DIKLAT_YN`, `ID_PPK`, `DOC_OWNER`) VALUES
(30, 'EXTR', '20260218', NULL, '/SPPD/2026/02/18', 'keren', 'C8001', 'P001', 'Aceh', 'P002', 'Sumatera Utara', '20260218', '20260215', '20260217', NULL, '0001', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'PDSI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(31, 'INTR', '20260201', NULL, '/SPPD/2026/02/18', 'mantap', 'C8001', 'P011', 'DKI Jakarta', 'P004', 'Riau', '20260218', '20260202', '20260203', NULL, '0001', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'PDSI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `us_hr_tbhr_sppd_ptcpnt_info`
--

CREATE TABLE `us_hr_tbhr_sppd_ptcpnt_info` (
  `SPPD_SEQ` int NOT NULL,
  `SPPD_MST_SEQ` int NOT NULL,
  `REGN_TP_CD` char(5) COLLATE utf8mb4_general_ci NOT NULL,
  `PTCPNT_TP_CD` char(5) COLLATE utf8mb4_general_ci NOT NULL,
  `SPPD_DOC_NO` varchar(30) COLLATE utf8mb4_general_ci NOT NULL,
  `PTCPNT_ID` varchar(30) COLLATE utf8mb4_general_ci NOT NULL,
  `PTCPNT_NM` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `SPPD_CLS_CD` char(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ORG_CD` char(6) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `GVRMT_ORG_NM` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `POS_LEVEL_CD` char(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `GRD_CD` char(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `DEST_TP_CD` char(5) COLLATE utf8mb4_general_ci NOT NULL,
  `SPPD_TP_CD` char(5) COLLATE utf8mb4_general_ci NOT NULL,
  `ORG_MGMT_NO` varchar(3) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SPPD_ORG_MEMO` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `DEST_MGMT_NO` varchar(3) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SPPD_DEST_MEMO` varchar(200) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SPPD_STR_DT` char(8) COLLATE utf8mb4_general_ci NOT NULL,
  `SPPD_END_DT` char(8) COLLATE utf8mb4_general_ci NOT NULL,
  `SPPD_OBJ_MEMO` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SPPD_EXCH_DT` char(8) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SPPD_STAT_CD` char(5) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'C6701',
  `REG_DMT` datetime DEFAULT NULL,
  `REG_USER_ID` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `CHG_DMT` datetime DEFAULT NULL,
  `CHG_USER_ID` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `OFFCR_STAT_CD` char(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `EVIDENCE_SPPD` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N',
  `EVIDENCE_TICKET` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N',
  `EVIDENCE_BOARD_PASS` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N',
  `NOTES` varchar(200) COLLATE utf8mb4_general_ci DEFAULT '-',
  `STATUS` char(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `APRV_ORG_CD` char(6) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `APRV_EMP_ID` char(16) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `APRV_POS_TP` char(5) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SYS_MGMT_NO` char(10) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SLIP_NO` char(12) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `COA_CD` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SPP_NO` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `SPP_DATE` date DEFAULT NULL,
  `PREV_SPPD_SEQ` int DEFAULT NULL,
  `PREV_SPPD_MST_SEQ` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `us_hr_tbhr_sppd_ptcpnt_info`
--

INSERT INTO `us_hr_tbhr_sppd_ptcpnt_info` (`SPPD_SEQ`, `SPPD_MST_SEQ`, `REGN_TP_CD`, `PTCPNT_TP_CD`, `SPPD_DOC_NO`, `PTCPNT_ID`, `PTCPNT_NM`, `SPPD_CLS_CD`, `ORG_CD`, `GVRMT_ORG_NM`, `POS_LEVEL_CD`, `GRD_CD`, `DEST_TP_CD`, `SPPD_TP_CD`, `ORG_MGMT_NO`, `SPPD_ORG_MEMO`, `DEST_MGMT_NO`, `SPPD_DEST_MEMO`, `SPPD_STR_DT`, `SPPD_END_DT`, `SPPD_OBJ_MEMO`, `SPPD_EXCH_DT`, `SPPD_STAT_CD`, `REG_DMT`, `REG_USER_ID`, `CHG_DMT`, `CHG_USER_ID`, `OFFCR_STAT_CD`, `EVIDENCE_SPPD`, `EVIDENCE_TICKET`, `EVIDENCE_BOARD_PASS`, `NOTES`, `STATUS`, `APRV_ORG_CD`, `APRV_EMP_ID`, `APRV_POS_TP`, `SYS_MGMT_NO`, `SLIP_NO`, `COA_CD`, `SPP_NO`, `SPP_DATE`, `PREV_SPPD_SEQ`, `PREV_SPPD_MST_SEQ`) VALUES
(1, 31, 'D0001', 'JP1', 'SPPD-DOC', '0000000000000023', 'Alfiansyah Ramadhani', 'C1900', NULL, 'PDSI', NULL, 'C3718', 'DKM11', 'SPPD1', '011', 'DKI Jakarta', '004', 'Riau', '20260201', '20260202', 'asdf', NULL, 'C1000', NULL, NULL, NULL, NULL, NULL, 'N', 'N', 'N', '-', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, 31, 'D0001', 'JP1', 'SPPD-DOC', '1965091990110485', 'SYLVIA JEANNETTE MALAIHOLLO', 'C1901', NULL, 'PDSI', NULL, 'C3714', 'DKM11', 'SPPD1', '011', 'DKI Jakarta', '004', 'Riau', '20260219', '20260219', 'Jualan', NULL, 'C3801', NULL, NULL, NULL, NULL, NULL, 'N', 'N', 'N', '-', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 30, 'D0001', 'JP1', 'SPPD-DOC', '0000000000000021', 'OLIVER JANUAR', 'C1900', NULL, 'PDSI', NULL, 'C3718', 'DKM11', 'SPPD1', '001', 'Aceh', '002', 'Sumatera Utara', '20220201', '20220225', 'tidak ada', NULL, 'C1000', NULL, NULL, NULL, NULL, NULL, 'N', 'N', 'N', '-', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pesawat`
--
ALTER TABLE `pesawat`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_pesawat_asal` (`Asal`),
  ADD KEY `idx_pesawat_tujuan` (`Tujuan`),
  ADD KEY `idx_pesawat_airline` (`airline`);

--
-- Indexes for table `provinsi_indonesia`
--
ALTER TABLE `provinsi_indonesia`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_prov_code` (`kodeProv`),
  ADD KEY `idx_kota_code` (`kodeKota`),
  ADD KEY `idx_prov_nama` (`namaProv`);

--
-- Indexes for table `tablename`
--
ALTER TABLE `tablename`
  ADD PRIMARY KEY (`EMP_ID`),
  ADD KEY `idx_emp_nm` (`EMP_NM`),
  ADD KEY `idx_org_cd` (`ORG_CD`),
  ADD KEY `idx_enable_yn` (`ENABLE_YN`);

--
-- Indexes for table `us_hr_tbhr_sppd_fee`
--
ALTER TABLE `us_hr_tbhr_sppd_fee`
  ADD PRIMARY KEY (`SPPD_SEQ`,`SPPD_MST_SEQ`,`SPPD_FEE_SEQ`),
  ADD KEY `fk_fee_sppd_mst` (`SPPD_MST_SEQ`),
  ADD KEY `idx_fee_tp_cd` (`FEE_TP_CD`),
  ADD KEY `idx_fee_item_cd` (`SPPD_ITEM_CD`);

--
-- Indexes for table `us_hr_tbhr_sppd_mst`
--
ALTER TABLE `us_hr_tbhr_sppd_mst`
  ADD PRIMARY KEY (`SPPD_MST_SEQ`),
  ADD KEY `idx_sppd_org_cd` (`ORG_CD`),
  ADD KEY `idx_sppd_issu_dt` (`SPPD_ISSU_DT`),
  ADD KEY `idx_sppd_stat_cd` (`STAT_CD`),
  ADD KEY `idx_sppd_str_dt` (`SPPD_STR_DT`),
  ADD KEY `idx_sppd_end_dt` (`SPPD_END_DT`);

--
-- Indexes for table `us_hr_tbhr_sppd_ptcpnt_info`
--
ALTER TABLE `us_hr_tbhr_sppd_ptcpnt_info`
  ADD PRIMARY KEY (`SPPD_SEQ`,`SPPD_MST_SEQ`),
  ADD KEY `fk_ptcpnt_sppd_mst` (`SPPD_MST_SEQ`),
  ADD KEY `idx_ptcpnt_id` (`PTCPNT_ID`),
  ADD KEY `idx_ptcpnt_stat` (`SPPD_STAT_CD`),
  ADD KEY `idx_ptcpnt_str_dt` (`SPPD_STR_DT`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pesawat`
--
ALTER TABLE `pesawat`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT for table `provinsi_indonesia`
--
ALTER TABLE `provinsi_indonesia`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT for table `us_hr_tbhr_sppd_mst`
--
ALTER TABLE `us_hr_tbhr_sppd_mst`
  MODIFY `SPPD_MST_SEQ` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `us_hr_tbhr_sppd_fee`
--
ALTER TABLE `us_hr_tbhr_sppd_fee`
  ADD CONSTRAINT `fk_fee_sppd_mst` FOREIGN KEY (`SPPD_MST_SEQ`) REFERENCES `us_hr_tbhr_sppd_mst` (`SPPD_MST_SEQ`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `us_hr_tbhr_sppd_ptcpnt_info`
--
ALTER TABLE `us_hr_tbhr_sppd_ptcpnt_info`
  ADD CONSTRAINT `fk_ptcpnt_sppd_mst` FOREIGN KEY (`SPPD_MST_SEQ`) REFERENCES `us_hr_tbhr_sppd_mst` (`SPPD_MST_SEQ`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
