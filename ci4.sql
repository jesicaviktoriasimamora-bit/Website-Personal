-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2025 at 12:57 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ci4`
--

-- --------------------------------------------------------

--
-- Table structure for table `hobby`
--

CREATE TABLE `hobby` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `moment` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hobby`
--

INSERT INTO `hobby` (`id`, `name`, `slug`, `description`, `moment`, `created_at`, `updated_at`) VALUES
(1, 'Drawing', 'drawing', 'Menggambar membantu saya menuangkan ide dan imajinasi ke bentuk visual. Saya biasanya mengikuti referensi, lalu mengembangkannya menjadi versi saya sendiri. Hobi ini membuat saya lebih fokus, tenang, dan melatih kemampuan detail.', 'gambar.jpg', NULL, NULL),
(2, 'Sing', 'sing', 'Bernyanyi adalah salah satu cara saya menikmati waktu. Dengan bernyanyi, saya bisa mengekspresikan perasaan dan meningkatkan kepercayaan diri. Musik membuat suasana jadi lebih hidup dan menyenangkan.', 'nyanyi.jpg', NULL, '2025-12-07 08:27:54');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `version` varchar(255) NOT NULL,
  `class` varchar(255) NOT NULL,
  `group` varchar(255) NOT NULL,
  `namespace` varchar(255) NOT NULL,
  `time` int(11) NOT NULL,
  `batch` int(11) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES
(1, '2025-12-07-113743', 'App\\Database\\Migrations\\Orang', 'default', 'App', 1765108101, 1);

-- --------------------------------------------------------

--
-- Table structure for table `orang`
--

CREATE TABLE `orang` (
  `id` int(11) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `alamat` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orang`
--

INSERT INTO `orang` (`id`, `nama`, `alamat`, `created_at`, `updated_at`) VALUES
(1, 'Betania Halimah', 'Gg. Basket No. 421, Manado 31927, Jambi', '1982-12-30 02:32:28', '2025-12-07 15:00:22'),
(2, 'Kasusra Widodo', 'Jln. Laswi No. 672, Padang 41848, Aceh', '1970-12-12 00:25:34', '2025-12-07 15:00:22'),
(3, 'Prabu Saptono', 'Ds. Yoga No. 355, Salatiga 58646, NTT', '1977-08-14 20:49:31', '2025-12-07 15:00:22'),
(4, 'Martani Natsir', 'Jr. Pelajar Pejuang 45 No. 51, Administrasi Jakarta Selatan 20920, DIY', '2024-05-07 23:06:47', '2025-12-07 15:00:22'),
(5, 'Tasnim Rajasa S.Gz', 'Ds. K.H. Wahid Hasyim (Kopo) No. 462, Sabang 97270, Bali', '1995-05-11 12:38:40', '2025-12-07 15:00:22'),
(6, 'Uchita Nasyiah S.E.I', 'Psr. Abdul. Muis No. 752, Kupang 56143, Kaltara', '1986-12-22 16:56:08', '2025-12-07 15:00:22'),
(7, 'Dinda Nasyidah', 'Jr. Bak Mandi No. 662, Cirebon 18061, Pabar', '2024-07-09 00:24:39', '2025-12-07 15:00:22'),
(8, 'Kambali Nardi Wibisono S.Farm', 'Jr. Bambu No. 454, Bukittinggi 22301, Banten', '1974-01-25 01:44:19', '2025-12-07 15:00:22'),
(9, 'Nadine Haryanti', 'Gg. Suryo Pranoto No. 752, Malang 60383, Sumbar', '1990-08-14 13:16:52', '2025-12-07 15:00:22'),
(10, 'Usyi Eva Rahmawati M.Pd', 'Dk. Hayam Wuruk No. 989, Yogyakarta 45905, Malut', '2008-05-25 21:36:37', '2025-12-07 15:00:22'),
(11, 'Jane Nuraini', 'Kpg. Basuki No. 924, Administrasi Jakarta Timur 13093, DIY', '1980-06-26 03:28:18', '2025-12-07 15:00:22'),
(12, 'Wulan Hasanah', 'Psr. Raden No. 977, Lhokseumawe 53645, Kalbar', '1981-07-22 09:01:41', '2025-12-07 15:00:22'),
(13, 'Tina Aryani S.IP', 'Gg. Ketandan No. 927, Manado 47185, Sumut', '1993-05-14 00:13:48', '2025-12-07 15:00:23'),
(14, 'Vino Imam Permadi', 'Ds. Kalimalang No. 945, Administrasi Jakarta Timur 10820, Pabar', '1980-06-08 14:38:03', '2025-12-07 15:00:23'),
(15, 'Icha Melani', 'Gg. Basuki Rahmat  No. 428, Salatiga 37893, Kalteng', '2017-12-04 20:02:25', '2025-12-07 15:00:23'),
(16, 'Limar Cengkir Prakasa M.TI.', 'Jln. Arifin No. 200, Padangsidempuan 86564, Kalbar', '2018-04-17 02:50:56', '2025-12-07 15:00:23'),
(17, 'Gamblang Zulkarnain', 'Psr. Yosodipuro No. 517, Administrasi Jakarta Selatan 12565, Jambi', '1989-06-07 17:59:51', '2025-12-07 15:00:23'),
(18, 'Jane Gawati Maryati S.Gz', 'Jln. Baha No. 825, Bukittinggi 76119, Kalbar', '1982-01-19 06:39:57', '2025-12-07 15:00:23'),
(19, 'Danuja Mulya Lazuardi S.IP', 'Kpg. Kebangkitan Nasional No. 249, Gorontalo 33411, Banten', '1999-04-29 01:27:16', '2025-12-07 15:00:23'),
(20, 'Kania Permata M.Pd', 'Jln. Gading No. 542, Tanjung Pinang 25186, Bali', '2022-06-07 23:10:31', '2025-12-07 15:00:23'),
(21, 'Parman Halim', 'Dk. Jakarta No. 659, Depok 57218, Kalteng', '2023-09-05 07:24:55', '2025-12-07 15:00:23'),
(22, 'Cemani Mandala', 'Psr. Bacang No. 359, Dumai 60250, Aceh', '1971-05-26 06:49:52', '2025-12-07 15:00:23'),
(23, 'Pandu Zulkarnain', 'Psr. Sumpah Pemuda No. 740, Kendari 88592, DKI', '1977-10-06 04:57:08', '2025-12-07 15:00:23'),
(24, 'Luhung Perkasa Najmudin', 'Kpg. Kebonjati No. 500, Lhokseumawe 34072, Babel', '1978-06-18 18:35:21', '2025-12-07 15:00:23'),
(25, 'Lulut Hasan Putra', 'Ds. Gajah No. 123, Sabang 10895, Jateng', '1999-11-17 09:11:58', '2025-12-07 15:00:23'),
(26, 'Ilyas Utama S.Gz', 'Kpg. Basuki No. 44, Pariaman 52596, Kalsel', '2001-12-26 12:07:18', '2025-12-07 15:00:23'),
(27, 'Eman Nasrullah Tampubolon', 'Gg. Sutoyo No. 795, Semarang 98550, Riau', '1993-12-28 01:52:33', '2025-12-07 15:00:23'),
(28, 'Indra Adriansyah S.E.', 'Gg. Bambon No. 193, Yogyakarta 96591, Sulsel', '1992-02-08 11:24:07', '2025-12-07 15:00:23'),
(29, 'Luis Saputra', 'Psr. Bappenas No. 359, Pagar Alam 65115, Kaltim', '2015-04-16 15:57:37', '2025-12-07 15:00:23'),
(30, 'Bakda Sirait', 'Ki. Camar No. 435, Kediri 16295, Jatim', '2021-04-27 14:14:42', '2025-12-07 15:00:23'),
(31, 'Maimunah Kuswandari S.Farm', 'Gg. Bakhita No. 441, Samarinda 76889, Sulbar', '1987-01-16 06:05:21', '2025-12-07 15:00:23'),
(32, 'Tugiman Prasetyo M.Pd', 'Dk. Aceh No. 937, Pontianak 81972, Sulteng', '2004-07-02 12:14:26', '2025-12-07 15:00:23'),
(33, 'Dina Lestari M.Kom.', 'Jr. Hayam Wuruk No. 827, Palu 75535, Sumut', '1979-07-01 14:01:44', '2025-12-07 15:00:23'),
(34, 'Jane Wulandari', 'Psr. Rajawali No. 972, Palembang 90615, Kaltim', '1993-09-01 07:13:00', '2025-12-07 15:00:23'),
(35, 'Tri Adriansyah', 'Kpg. Villa No. 139, Tanjung Pinang 93441, NTT', '1971-12-02 18:23:21', '2025-12-07 15:00:23'),
(36, 'Wani Tina Maryati', 'Kpg. Sutarjo No. 600, Pariaman 59857, Jatim', '1977-04-07 14:58:12', '2025-12-07 15:00:24'),
(37, 'Putri Usamah', 'Jr. Uluwatu No. 705, Medan 36252, Pabar', '1978-12-22 17:48:38', '2025-12-07 15:00:24'),
(38, 'Nilam Vivi Padmasari', 'Jr. Ki Hajar Dewantara No. 430, Banjarmasin 70177, Aceh', '1989-12-28 03:01:56', '2025-12-07 15:00:24'),
(39, 'Ratih Pertiwi', 'Gg. Sukabumi No. 72, Payakumbuh 89668, Babel', '2004-07-17 20:30:25', '2025-12-07 15:00:24'),
(40, 'Akarsana Nashiruddin', 'Dk. Gegerkalong Hilir No. 218, Langsa 74187, DIY', '2016-11-16 12:52:07', '2025-12-07 15:00:24'),
(41, 'Empluk Situmorang', 'Dk. Hasanuddin No. 556, Tarakan 37293, Gorontalo', '1982-01-15 05:32:02', '2025-12-07 15:00:24'),
(42, 'Sarah Michelle Puspasari M.Farm', 'Jln. Hang No. 39, Solok 12915, Kalteng', '2010-04-14 05:43:41', '2025-12-07 15:00:24'),
(43, 'Kasiyah Lestari', 'Dk. Babah No. 217, Tangerang 49520, Kalsel', '1979-09-10 01:34:18', '2025-12-07 15:00:24'),
(44, 'Tari Hafshah Mulyani', 'Jr. Merdeka No. 820, Palembang 60849, Sulut', '2000-05-20 02:30:32', '2025-12-07 15:00:24'),
(45, 'Jane Mardhiyah', 'Ds. Salak No. 270, Metro 50464, Sulteng', '2004-11-19 05:02:45', '2025-12-07 15:00:24'),
(46, 'Jaswadi Hutapea', 'Gg. Flora No. 926, Palu 32931, Babel', '1978-08-09 10:24:56', '2025-12-07 15:00:24'),
(47, 'Rosman Prabowo S.Gz', 'Psr. Hang No. 810, Pagar Alam 68146, Banten', '2015-10-31 16:01:47', '2025-12-07 15:00:24'),
(48, 'Lukman Marpaung', 'Jln. Tubagus Ismail No. 33, Binjai 10824, Sumsel', '1988-01-28 13:49:11', '2025-12-07 15:00:24'),
(49, 'Titi Puspasari', 'Ki. Kartini No. 657, Tidore Kepulauan 13111, Babel', '1988-08-19 12:58:10', '2025-12-07 15:00:24'),
(50, 'Febi Yunita Utami M.TI.', 'Dk. Abang No. 870, Palembang 95674, Sumbar', '1997-12-19 03:12:40', '2025-12-07 15:00:24'),
(51, 'Laksana Gandi Halim', 'Jln. Padma No. 192, Bandung 68124, Sulsel', '1990-03-31 08:01:29', '2025-12-07 15:00:24'),
(52, 'Raharja Mansur S.H.', 'Kpg. Sukabumi No. 707, Solok 50010, Kalbar', '2000-09-25 01:32:56', '2025-12-07 15:00:24'),
(53, 'Maya Irma Widiastuti M.Pd', 'Kpg. Rajawali No. 102, Kupang 97482, NTT', '2002-04-18 23:22:11', '2025-12-07 15:00:24'),
(54, 'Bagiya Wasis Lazuardi', 'Dk. Kebonjati No. 250, Gorontalo 40710, Kalsel', '2002-04-24 02:01:49', '2025-12-07 15:00:24'),
(55, 'Yuliana Janet Widiastuti', 'Psr. Yap Tjwan Bing No. 862, Mojokerto 21319, Kaltim', '2019-05-25 12:33:41', '2025-12-07 15:00:24'),
(56, 'Nugraha Anggriawan', 'Kpg. Sukajadi No. 94, Kediri 74571, Sumbar', '2003-01-08 18:50:50', '2025-12-07 15:00:24'),
(57, 'Maman Zulkarnain', 'Jln. Flora No. 898, Pagar Alam 19773, Bengkulu', '2013-05-09 04:40:05', '2025-12-07 15:00:24'),
(58, 'Alika Mandasari', 'Ki. Baja No. 499, Administrasi Jakarta Utara 75777, Bengkulu', '2023-06-25 05:34:13', '2025-12-07 15:00:24'),
(59, 'Tedi Umar Manullang', 'Jr. Sam Ratulangi No. 345, Batam 89965, Sulbar', '2018-02-28 21:47:36', '2025-12-07 15:00:24'),
(60, 'Tira Aryani', 'Jln. Cikutra Timur No. 178, Sawahlunto 27431, Babel', '2022-10-08 23:40:09', '2025-12-07 15:00:25'),
(61, 'Cecep Irawan', 'Ds. Juanda No. 755, Sabang 74060, Banten', '2024-10-11 05:02:22', '2025-12-07 15:00:25'),
(62, 'Kadir Situmorang', 'Jln. Rajiman No. 206, Tasikmalaya 35518, Jatim', '1986-09-29 03:07:37', '2025-12-07 15:00:25'),
(63, 'Muni Sihombing', 'Ki. Batako No. 427, Batam 80955, Sulbar', '2008-02-15 01:06:03', '2025-12-07 15:00:25'),
(64, 'Vanya Pudjiastuti', 'Ds. Basoka Raya No. 667, Mataram 57788, Sumbar', '2014-09-20 22:35:28', '2025-12-07 15:00:25'),
(65, 'Azalea Riyanti', 'Ki. Bakhita No. 811, Pekanbaru 25153, Jabar', '2015-03-20 20:18:11', '2025-12-07 15:00:25'),
(66, 'Melinda Tari Wulandari S.Pt', 'Jln. Daan No. 24, Batam 48455, Jateng', '2009-04-18 18:57:20', '2025-12-07 15:00:25'),
(67, 'Bagas Kuswoyo', 'Dk. Camar No. 960, Tomohon 17171, NTB', '1971-04-11 22:52:16', '2025-12-07 15:00:25'),
(68, 'Tina Lailasari', 'Ds. Reksoninten No. 803, Malang 73173, Kalteng', '2025-06-09 14:01:01', '2025-12-07 15:00:25'),
(69, 'Ajimat Lurhur Widodo', 'Jln. Pelajar Pejuang 45 No. 856, Sorong 57688, Babel', '1987-08-10 17:54:03', '2025-12-07 15:00:25'),
(70, 'Empluk Estiono Pranowo S.Pt', 'Kpg. Baranang Siang No. 747, Banjar 57273, Jabar', '2001-03-31 07:20:09', '2025-12-07 15:00:25'),
(71, 'Enteng Prabowo M.Ak', 'Ki. Casablanca No. 92, Samarinda 76430, Kaltim', '1984-02-11 15:27:36', '2025-12-07 15:00:25'),
(72, 'Pandu Jayeng Tarihoran S.T.', 'Dk. Pattimura No. 723, Pasuruan 31943, Bali', '1983-03-15 04:16:21', '2025-12-07 15:00:25'),
(73, 'Kasiyah Ifa Wulandari S.Kom', 'Jln. Siliwangi No. 534, Kendari 18609, Kaltara', '2002-05-30 03:26:50', '2025-12-07 15:00:25'),
(74, 'Jarwa Salahudin', 'Gg. Samanhudi No. 85, Palangka Raya 82581, Sumsel', '2012-01-10 00:23:56', '2025-12-07 15:00:25'),
(75, 'Lintang Purnawati', 'Jr. Baranang Siang Indah No. 50, Surakarta 46499, Lampung', '1970-01-26 21:51:00', '2025-12-07 15:00:25'),
(76, 'Elvina Ellis Mulyani S.IP', 'Kpg. Lada No. 234, Cirebon 91719, Sulteng', '2012-06-26 15:59:46', '2025-12-07 15:00:25'),
(77, 'Puti Queen Lailasari', 'Jln. Basoka No. 574, Batu 88867, Gorontalo', '2015-08-27 01:50:10', '2025-12-07 15:00:25'),
(78, 'Kayun Thamrin M.TI.', 'Gg. Kebonjati No. 113, Lubuklinggau 99195, Sulut', '1998-02-27 12:41:58', '2025-12-07 15:00:25'),
(79, 'Edward Dalimin Wibowo', 'Jln. Badak No. 369, Banda Aceh 23961, Kepri', '2006-08-31 05:12:06', '2025-12-07 15:00:25'),
(80, 'Hani Genta Farida', 'Kpg. Kali No. 32, Pematangsiantar 81210, Kalsel', '2002-01-25 22:03:18', '2025-12-07 15:00:25'),
(81, 'Vanesa Yessi Kusmawati S.Pd', 'Kpg. Sam Ratulangi No. 717, Kendari 95503, Bali', '2005-03-26 12:33:50', '2025-12-07 15:00:25'),
(82, 'Bagus Latupono', 'Jln. Kartini No. 365, Administrasi Jakarta Utara 49368, Papua', '2009-10-01 15:38:18', '2025-12-07 15:00:25'),
(83, 'Ophelia Yessi Susanti', 'Ki. Elang No. 103, Bekasi 84295, Jabar', '1971-05-12 04:22:54', '2025-12-07 15:00:25'),
(84, 'Xanana Aris Wasita M.M.', 'Ds. Wahid No. 895, Bitung 78473, NTB', '1977-09-19 15:35:36', '2025-12-07 15:00:25'),
(85, 'Asmadi Saragih', 'Gg. Bakin No. 15, Cimahi 89970, Riau', '2014-11-02 23:29:04', '2025-12-07 15:00:25'),
(86, 'Ulya Widiastuti', 'Jr. Padma No. 258, Tasikmalaya 93909, Sumsel', '1994-02-25 05:08:50', '2025-12-07 15:00:26'),
(87, 'Sari Mandasari', 'Ds. Ters. Buah Batu No. 834, Palu 51288, Kaltim', '1975-11-30 09:45:20', '2025-12-07 15:00:26'),
(88, 'Safina Mandasari S.Ked', 'Psr. Gajah Mada No. 959, Pariaman 26699, DIY', '2003-11-07 16:35:01', '2025-12-07 15:00:26'),
(89, 'Cemani Putra', 'Gg. Baja No. 326, Bogor 44872, Kalteng', '2013-01-08 21:10:11', '2025-12-07 15:00:26'),
(90, 'Ciaobella Maryati', 'Dk. Tubagus Ismail No. 443, Bontang 46385, Babel', '1974-11-11 17:07:10', '2025-12-07 15:00:26'),
(91, 'Fathonah Pudjiastuti', 'Ds. Bahagia  No. 202, Bogor 22802, DIY', '2020-01-04 08:52:59', '2025-12-07 15:00:26'),
(92, 'Laksana Gangsa Uwais S.Farm', 'Ds. Ir. H. Juanda No. 851, Jambi 67327, Malut', '1974-04-14 06:59:59', '2025-12-07 15:00:26'),
(93, 'Yessi Novitasari', 'Dk. Basudewo No. 239, Tual 98817, Aceh', '1991-06-11 05:59:07', '2025-12-07 15:00:26'),
(94, 'Prayoga Maheswara', 'Psr. Adisumarmo No. 448, Cimahi 88667, Sulut', '1983-06-28 00:40:33', '2025-12-07 15:00:26'),
(95, 'Lili Sabrina Safitri M.Pd', 'Gg. Pasir Koja No. 317, Cirebon 93818, Sulbar', '1996-08-19 21:20:08', '2025-12-07 15:00:26'),
(96, 'Humaira Widiastuti S.Ked', 'Kpg. Jakarta No. 908, Bukittinggi 80937, Sulsel', '1978-05-03 03:40:35', '2025-12-07 15:00:26'),
(97, 'Lanjar Carub Sirait S.Sos', 'Gg. Wora Wari No. 692, Kendari 94010, Jatim', '1988-03-09 02:34:42', '2025-12-07 15:00:26'),
(98, 'Keisha Rahimah', 'Jln. Bara Tambar No. 403, Tegal 96794, Papua', '2012-12-29 05:40:51', '2025-12-07 15:00:26'),
(99, 'Najwa Riyanti', 'Ki. Barat No. 375, Sibolga 30471, Papua', '2011-10-17 20:49:17', '2025-12-07 15:00:26'),
(100, 'Wani Hafshah Rahayu S.Farm', 'Dk. Daan No. 244, Bekasi 59313, DIY', '2024-06-18 20:00:36', '2025-12-07 15:00:26');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `hobby`
--
ALTER TABLE `hobby`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orang`
--
ALTER TABLE `orang`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `hobby`
--
ALTER TABLE `hobby`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orang`
--
ALTER TABLE `orang`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
