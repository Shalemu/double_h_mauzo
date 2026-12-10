-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Dec 10, 2026 at 01:17 PM
-- Server version: 11.8.9-MariaDB
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `doublehcosmetics_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `attributes`
--

CREATE TABLE `attributes` (
  `attribute_id` int(10) UNSIGNED NOT NULL,
  `attribute_name` varchar(255) NOT NULL,
  `attribute_value` varchar(255) NOT NULL,
  `attribute_image` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `blog_id` int(10) UNSIGNED NOT NULL,
  `blogcategory_id` int(11) NOT NULL,
  `blog_name` varchar(255) NOT NULL,
  `blog_brief_description` varchar(255) NOT NULL,
  `blog_full_description` varchar(255) NOT NULL,
  `blog_image` varchar(255) NOT NULL,
  `meta_title` varchar(255) NOT NULL,
  `meta_keyword` varchar(255) NOT NULL,
  `meta_description` varchar(255) NOT NULL,
  `is_active` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(31, 'Palmers', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(32, 'VELVET', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(33, 'WIX', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(34, 'HARLEENM', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(35, 'ULTIMATE ORIGINALS', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(36, 'PERLAY', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(37, 'HOLLYWOOD', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(38, 'BELLE', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(39, 'BRAMLEY', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(40, 'LDR', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(41, 'TRIDEA', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(42, 'CLERE', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(43, 'VEET GOLD', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(44, 'QEEN HELERN', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(45, 'QUEEN ELIZABETH', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(46, 'AMERICAN DREAM', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(47, 'ASTRAL', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(48, 'RED FOX', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(49, 'NIVEA', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(50, 'CARRIBEAN LEMON', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(51, 'CREAM DE BEAUTE', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(52, 'ANGEL COSMETIC', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(53, 'CT+', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(54, 'WHITE SECRET', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(55, 'GANDOUR', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(56, 'B B CLEAR', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(57, 'GLUTATHION', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(58, 'DOVER', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(59, 'AMKA', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(60, 'OLAY', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(61, 'LUCY\'S 05', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(62, 'C/M', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(63, 'REVLON', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(64, 'R&R COSMETICS', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(65, 'RAZAC', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(66, 'THE DON', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(67, 'MISS WHITE', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(68, 'PARIS COLLECTION', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(69, 'VASELINE', NULL, '2026-11-05 13:11:46', '2026-11-05 13:11:46'),
(70, 'DOVE', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(71, 'E.T.BROWNE DRUG', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(72, 'ROUSHUN', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(73, 'KUSH SECRET', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(74, 'AMARA', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(75, 'PORTIAM', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(76, 'CANTU', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(77, 'SIAM COSMETIC', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(78, 'UNIPARCO', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(79, 'SCALA', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(80, 'R & R COSMETICS', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(81, 'VIERA', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(82, 'FOSTER', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(83, 'RORAL SECRET', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(84, 'COSMO', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(85, 'YOUNG FRESH', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(86, 'PEARL', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(87, 'OZZIESU', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(88, 'OMNI', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(89, 'HI', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(90, 'PARLEY', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(91, 'PSS', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(92, 'I.R.P', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(93, 'FRENCH COSMETICS', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(94, 'WHITEGOLD', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(95, 'BALANCE ACTIVE FORMULA', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(96, 'BALANCE ACTIVE FORMU MOISTURIZER SERUM', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(97, 'DR RASHEL', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(98, 'HUDABEAUTY', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(99, 'SIMPLE', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(100, 'DR. DAVEY', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(101, 'PROFFESSIONAL CAREMOISTURIZER', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(102, 'CREIGHTON', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(103, 'ST IVES', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(104, 'NEUTROGENA', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(105, 'CERAVE', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(106, 'SKIN LUXY', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(107, 'FRESH & GLOW', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(108, 'DR. RASHEL', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(109, 'JOHNSON\'S', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(110, 'DR.DAVEY', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(111, 'PALMER\'S', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(112, 'MISSFIAH', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(113, 'ORBI20', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(114, 'MISS WENDY', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(115, 'RANEE INT.', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(116, 'JD PHAMARCY', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(117, 'DR.MEINAIER ACEITE', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(118, 'ULTIMATE ORIGINAL', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(119, 'LAVENDER', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(120, 'WELL\'S', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(121, 'MINARA', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(122, 'HASWA OIL', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(123, 'SOFTY', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(124, 'ACTIVE MAMA', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(125, 'ANIMATE', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(126, 'EXPORT NEW PACK', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(127, 'SCITRA', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(128, 'NAOMI', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(129, 'DHIN DHIN', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(130, 'HOBBY', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(131, 'SATISKIN', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(132, 'IMAN', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(133, 'ADIDAS', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(134, 'SHOWET TO SHOWER', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(135, 'DALAN', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(136, 'LUMINA', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(137, 'VOI', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(138, 'ST. IVES', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(139, 'BELUX', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(140, 'ODEON', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(141, 'ODEN', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(142, 'GRACE', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(143, 'DETTOL', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(144, 'MENA', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(145, 'ASANTEE', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(146, 'DUDU OSUN', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(147, 'DREAM COSMETICS', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(148, 'PROTEX', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(149, 'PYARY', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(150, 'NANO D-ne', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(151, 'CHANDNI', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(152, 'CUSSONS', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(153, 'PEARS', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(154, 'ARENA GOLD', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(155, 'SKIN DOCTOR', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(156, 'ARGEVILLE', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(157, 'CHINIKA', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(158, 'PIRAMAL', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(159, 'RHOME', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(160, 'FLORAE', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(161, 'LEGANO', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(162, 'DOUBLE DOSE', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(163, 'CREATIONS AROMAT', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(164, 'ARABIYAT', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(165, 'RASASI', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(166, 'SMART COLLECTION', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(167, 'FRAGRANCE WORLD', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(168, 'CHRIS ADAMS', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(169, 'MARYAM', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(170, 'NABEER', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(171, 'BONANZA', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(172, 'INVICTO', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(173, 'LATTAFA', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(174, 'ARD AL ZAAFARAN', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(175, 'EMPER', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(176, 'PENDORA SCENTS', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(177, 'AL NASEEM', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(178, 'HOUSE OF SMART', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(179, 'CREATION LAMIS', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(180, 'BELLAGIO', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(181, 'VINI COSMETICS', NULL, '2026-11-05 13:11:47', '2026-11-05 13:11:47'),
(182, 'LE CHAMEAU', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(183, 'AXE', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(184, 'THE DREAM', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(185, 'PARIS CORNER', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(186, 'TAJ AL MALIK', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(187, 'RUE BROCA', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(188, 'RAVE', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(189, 'MAISON ALHAMBRA', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(190, 'LE FALCONE', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(191, 'STERLING', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(192, 'PARIS FRAGRANCE', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(193, 'GIORGIO ARMANI', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(194, 'REYANE TRADITION', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(195, 'REMY MAQUIS', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(196, 'CARING', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(197, 'EXPO', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(198, 'PARIS DELICE', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(199, 'PUIG FRANCE', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(200, 'PRISKILA', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(201, 'INVICTUS', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(202, 'LOMAN PARIS', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(203, 'TOM FORD', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(204, 'EAU DE TOILETTE', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(205, 'AL REEHAB', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(206, 'MALAKI', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(207, 'AL FAKHR', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(208, 'ULRIC DE VARENS', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(209, 'ROYAL MIRAGE', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(210, 'NASEEM', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(211, 'PRIVE', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(212, 'MY DEAR BODY', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(213, 'DEAR BODY', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(214, 'JAVA SERIES', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(215, 'DREAMY', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(216, 'EAU DE PARFUM', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(217, 'AMKA PRODUCTS', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(218, 'XAVIER LAURENT', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(219, 'HACO', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(220, 'FA.COM', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(221, 'UNILEVER', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(222, 'GILLETTE', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(223, 'VINNI COSMETIC', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(224, 'PORTIA M', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(225, 'CREZ', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(226, 'MORE UP', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(227, 'MOVIT', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(228, 'CARESONS', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(229, 'XUN Z LAN', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(230, 'DUREX', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(231, 'FUN TIME', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(232, 'STRICK LAND', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(233, 'VIRGIN', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(234, 'SOUL MATE', NULL, '2026-11-05 13:11:48', '2026-11-05 13:11:48'),
(235, 'AFRICAN HERBAL', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(236, 'FANTASIA', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(237, 'INDIAN HEMP', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(238, 'AICHUN BEAUTY', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(239, 'ADEFOLORUNSHO', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(240, 'ALESSAKOZMETIK', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(241, 'AUNT JACKIE\'S', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(242, 'MOULDIN GEL WAX', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(243, 'SHINE & LOVELY', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(244, 'STYLIN DREDZ', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(245, 'SKALA', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(246, 'M & M PRODUCT', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(247, 'DUKE', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(248, 'LANMENGSHI', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(249, 'DAX', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(250, 'TRESSA', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(251, 'OLIVE', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(252, 'TPPL', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(253, 'VATIKA', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(254, 'ORS', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(255, 'AFR NATURAL', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(256, 'REVLON RELIASTIC', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(257, 'LUODAIS', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(258, 'STA SOF FRO', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(259, 'TCB', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(260, 'SOFRIFREE', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(261, 'MEGA GROWTH', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(262, 'DARK & LOVELY', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(263, 'STHER', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(264, 'ROUX', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(265, 'HEAD & SHOULDERS', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(266, 'PANTENE', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(267, 'MATTE LIP STICK', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(268, 'IMAN OF NOBLE', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(269, 'ROMANTIC MAY', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(270, 'DIAMOND BEAUTY', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(271, 'CONFIDENCE IS KEY', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(272, 'DODO GIRL', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(273, 'ROMANTIC BIRD', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(274, 'FBI', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(275, 'BEAUTY', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(276, 'CHANLEEVI', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(277, 'MEENDA ROSE', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(278, 'ALOEVERA', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(279, 'LIDANXIU', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(280, 'KISS BEAUTY', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(281, 'ROMANTIC MATTE', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(282, 'VIBANIO', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(283, 'CHUPIO', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(284, 'UREMBO', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(285, 'ANGUOER', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(286, 'LA CHARME', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(287, 'EAGLE\'S', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(288, 'JANCHO', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(289, 'MAIRA', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(290, 'PINK KEY', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(291, 'HUADI PRETTY', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(292, 'BOBBIE FLOW', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(293, 'FFIOMROR', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(294, 'EVA', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(295, 'EVOK', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(296, 'CALVIN', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(297, 'SATIN EDGE', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(298, '20\"LARGE', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(299, 'SHELY', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(300, 'NUO YI', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(301, 'YARRISON', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(302, 'WICTQN', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(303, 'SUPER VICTAN', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(304, 'CHENSIYAN', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(305, 'JIADIBAO', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(306, 'A99LB', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(307, 'HUMAN CHERISH', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(308, 'SOFT CARE', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(309, 'CATHY', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(310, 'FREESTYLE', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(311, 'O.P.O.', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49'),
(312, 'F & L', NULL, '2026-11-05 13:11:49', '2026-11-05 13:11:49');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `discount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(10) UNSIGNED NOT NULL,
  `category_name` varchar(255) NOT NULL,
  `banner_image` varchar(255) NOT NULL,
  `meta_title` varchar(255) NOT NULL,
  `meta_description` varchar(255) NOT NULL,
  `content` varchar(255) NOT NULL,
  `is_parent` varchar(255) NOT NULL,
  `is_active` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `credit_payments`
--

CREATE TABLE `credit_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_invoice_id` bigint(20) UNSIGNED NOT NULL,
  `supplier_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `paid_at` datetime NOT NULL DEFAULT '2026-07-20 11:43:14',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `client_reference` varchar(64) DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`id`, `client_reference`, `shop_id`, `name`, `phone`, `date_of_birth`, `email`, `address`, `created_at`, `updated_at`) VALUES
(2, NULL, 4, 'glorie', '0710287675', NULL, NULL, NULL, '2026-11-05 14:14:41', '2026-11-05 14:14:41'),
(3, NULL, 4, 'emmy', '0767983236', '2026-12-02', NULL, NULL, '2026-12-07 13:52:21', '2026-12-07 13:52:21');

-- --------------------------------------------------------

--
-- Table structure for table `distributions`
--

CREATE TABLE `distributions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `store_id` bigint(20) UNSIGNED NOT NULL,
  `staff_id` bigint(20) UNSIGNED NOT NULL,
  `issued_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'out',
  `note` text DEFAULT NULL,
  `settled_at` timestamp NULL DEFAULT NULL,
  `settled_by` bigint(20) UNSIGNED DEFAULT NULL,
  `sale_id` bigint(20) UNSIGNED DEFAULT NULL,
  `total_value` decimal(15,2) NOT NULL DEFAULT 0.00,
  `amount_received` decimal(15,2) NOT NULL DEFAULT 0.00,
  `balance` decimal(15,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `distributions`
--

INSERT INTO `distributions` (`id`, `store_id`, `staff_id`, `issued_by`, `status`, `note`, `settled_at`, `settled_by`, `sale_id`, `total_value`, `amount_received`, `balance`, `created_at`, `updated_at`) VALUES
(1, 5, 12, 11, 'settled', NULL, '2026-11-26 10:39:37', 4, NULL, 0.00, 0.00, 0.00, '2026-11-23 15:24:00', '2026-11-26 10:39:37');

-- --------------------------------------------------------

--
-- Table structure for table `distribution_items`
--

CREATE TABLE `distribution_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `distribution_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_name` varchar(255) NOT NULL,
  `quantity_taken` int(11) NOT NULL,
  `quantity_recorded` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `quantity_returned` int(11) NOT NULL DEFAULT 0,
  `price` decimal(15,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `distribution_items`
--

INSERT INTO `distribution_items` (`id`, `distribution_id`, `product_id`, `product_name`, `quantity_taken`, `quantity_recorded`, `quantity_returned`, `price`, `created_at`, `updated_at`) VALUES
(1, 1, 44631, 'NIVEA', 1, 0, 1, 2000.00, '2026-11-23 15:24:00', '2026-11-26 10:39:37');

-- --------------------------------------------------------

--
-- Table structure for table `distribution_payments`
--

CREATE TABLE `distribution_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `distribution_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `received_by` bigint(20) UNSIGNED DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `eventcities`
--

CREATE TABLE `eventcities` (
  `event_city_id` int(10) UNSIGNED NOT NULL,
  `country_id` int(10) UNSIGNED NOT NULL,
  `event_city` varchar(255) NOT NULL,
  `event_place` varchar(255) NOT NULL,
  `event_address` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `eventdates`
--

CREATE TABLE `eventdates` (
  `event_date_id` int(10) UNSIGNED NOT NULL,
  `event_id` int(10) UNSIGNED NOT NULL,
  `from_date` varchar(255) NOT NULL,
  `from_time` varchar(255) NOT NULL,
  `to_date` varchar(255) NOT NULL,
  `to_time` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `event_id` int(10) UNSIGNED NOT NULL,
  `event_title` varchar(255) NOT NULL,
  `event_type` int(10) UNSIGNED NOT NULL,
  `event_city_id` int(10) UNSIGNED NOT NULL,
  `address` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  `country_id` int(10) UNSIGNED NOT NULL,
  `contact_no` varchar(255) NOT NULL,
  `representor` varchar(255) NOT NULL,
  `geo_lat` varchar(255) NOT NULL,
  `geo_long` varchar(255) NOT NULL,
  `event_image` varchar(255) NOT NULL,
  `event_video` varchar(255) NOT NULL,
  `email_id` varchar(255) NOT NULL,
  `event_youtube_url` varchar(255) NOT NULL,
  `meta_title` varchar(255) NOT NULL,
  `meta_keyword` varchar(255) NOT NULL,
  `meta_description` varchar(255) NOT NULL,
  `event_detail` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(10) UNSIGNED NOT NULL,
  `updated_by` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `client_reference` varchar(64) DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `created_by_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by_type` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `staff_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `note` text DEFAULT NULL,
  `receipt` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `expenses`
--

INSERT INTO `expenses` (`id`, `client_reference`, `shop_id`, `created_by_id`, `created_by_type`, `user_id`, `staff_id`, `title`, `amount`, `note`, `receipt`, `created_at`, `updated_at`) VALUES
(2, NULL, 4, NULL, NULL, NULL, 12, 'hela ya ulinzi', 3000.00, '27/11/2026', NULL, '2026-11-28 05:47:40', '2026-11-28 05:47:40'),
(3, NULL, 4, NULL, NULL, NULL, 12, 'hela ya ulinzi', 3000.00, '27/11/2026', NULL, '2026-11-28 05:47:41', '2026-11-28 05:47:41'),
(4, NULL, 4, NULL, NULL, NULL, 12, 'fundi peter', 30000.00, 'walikuwa wanachota maji yaliyokuwa yanaingia kwenye baraza', NULL, '2026-12-08 11:54:48', '2026-12-08 11:54:48'),
(5, NULL, 4, NULL, NULL, NULL, 12, 'bill ya taka ya mwez nov', 5000.00, NULL, NULL, '2026-12-08 11:55:21', '2026-12-08 11:55:21'),
(6, NULL, 4, NULL, NULL, NULL, 12, 'delivery ya sururu kutoka makumbusho', 3000.00, NULL, NULL, '2026-12-08 11:55:53', '2026-12-08 11:55:53'),
(7, NULL, 4, NULL, NULL, NULL, 12, 'bill ya maji mwez oct na nov', 3500.00, NULL, NULL, '2026-12-08 11:57:07', '2026-12-08 11:57:07');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `staff_id`, `shop_id`, `type`, `message`, `status`, `created_at`, `updated_at`) VALUES
(2, 12, 4, 'stock', 'there is problem', 'resolved', '2026-11-21 14:47:24', '2026-11-23 15:11:01');

-- --------------------------------------------------------

--
-- Table structure for table `financial_years`
--

CREATE TABLE `financial_years` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(50) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `financial_years`
--

INSERT INTO `financial_years` (`id`, `name`, `start_date`, `end_date`, `is_current`, `created_at`, `updated_at`) VALUES
(1, 'FY 2026', '2026-01-01', '2026-12-31', 1, '2026-11-20 11:57:29', '2026-11-20 11:57:29');

-- --------------------------------------------------------

--
-- Table structure for table `fixed_expenses`
--

CREATE TABLE `fixed_expenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_100000_create_password_resets_table', 1),
(2, '2018_05_09_101001_create_pages_table', 1),
(3, '2018_05_15_085925_create_blogs_table', 1),
(4, '2018_05_16_115905_create_categories_table', 1),
(5, '2018_05_30_063412_create_attributes_table', 1),
(6, '2018_06_04_095319_create_productimages_table', 1),
(7, '2018_06_04_095516_create_productprices_table', 1),
(8, '2018_06_04_100053_create_productassociates_table', 1),
(9, '2018_06_07_060133_create_eventcities_table', 1),
(10, '2018_06_07_060215_create_events_table', 1),
(11, '2018_06_07_060302_create_eventdates_table', 1),
(12, '2018_06_17_180822_create_teams_table', 1),
(13, '2026_01_28_154213_create_users_table_clean', 1),
(14, '2026_01_29_085650_create_roles_table', 1),
(15, '2026_01_29_132212_create_shops_table', 1),
(16, '2026_01_29_132645_create_transactions_table', 1),
(17, '2026_01_29_145602_create_staff_table', 1),
(18, '2026_01_30_063416_add_role_id_to_staff_table', 1),
(19, '2026_01_30_114533_add_description_to_roles_table', 1),
(20, '2026_02_04_085731_create_units_table', 1),
(21, '2026_02_04_090018_add_deleted_at_to_units_table', 1),
(22, '2026_02_04_092249_create_product_categories_table', 1),
(23, '2026_02_04_110243_create_products_table', 1),
(24, '2026_02_09_120000_create_customers_table', 1),
(25, '2026_02_09_121007_create_carts_table', 1),
(26, '2026_02_09_121025_create_sales_table', 1),
(27, '2026_02_09_121040_create_sale_items_table', 1),
(28, '2026_02_10_061549_add_shipping_to_sales_table', 1),
(29, '2026_02_10_115716_fix_sales_staff_relation', 1),
(30, '2026_02_11_091401_add_payment_details_to_sales_table', 1),
(31, '2026_02_11_123813_create_expenses_table', 1),
(32, '2026_02_13_114912_add_receipt_to_expenses_table', 1),
(33, '2026_02_13_124426_add_created_by_to_expenses_table', 1),
(34, '2026_02_13_140449_create_fixed_expenses_table', 1),
(35, '2026_02_14_103820_create_suppliers_table', 2),
(37, '2026_02_17_061203_add_shop_id_to_customers_table', 3),
(38, '2026_02_18_132232_add_shop_id_to_sales_table', 3),
(39, '2026_02_18_132831_make_shop_id_not_null_in_sales', 4),
(40, '2026_02_19_100140_add_fine_amount_to_sales_table', 4),
(41, '2026_03_11_175005_add_sale_type_to_products_table', 4),
(43, '2026_03_17_085129_create_sale_returns_table', 4),
(47, '2026_03_24_040749_create_purchase_invoices_table', 4),
(48, '2026_03_24_041511_add_payment_fields_to_purchase_invoices', 4),
(49, '2026_03_24_044043_create_purchase_items_table', 4),
(50, '2026_03_24_044139_create_credit_payments_table', 4),
(51, '2026_03_24_054126_add_payment_type_to_purchase_invoices_table', 4),
(52, '2026_03_24_072853_create_orders_table', 4),
(53, '2026_03_24_072901_create_order_items_table', 4),
(54, '2026_03_26_043929_create_feedback_table', 4),
(55, '2026_03_26_064351_create_product_trash_table', 4),
(56, '2026_04_10_210606_update_sale_returns_foreign_key', 4),
(57, '2026_04_10_212045_rename_staff_id_to_processed_by_in_sale_returns_table', 4),
(58, '2026_04_10_212552_add_processed_by_to_sale_returns_table', 5),
(59, '2026_04_14_071514_add_sale_type_to_sale_items_table', 5),
(60, '2026_02_14_103836_create_purchases_table', 6),
(61, '2026_03_17_083544_add_sale_type_to_purchases_table', 6),
(62, '2026_03_19_091000_add_payment_and_credit_columns_to_purchases_table', 6),
(63, '2026_03_19_130516_add_amount_paid_to_purchases_table', 6),
(64, '2026_03_19_133423_add_total_amount_to_purchases_table', 6),
(65, '2026_07_21_181818_add_wholesale_price_to_products_table', 7),
(66, '2026_07_21_181929_add_wholesale_price_to_product_trash_table', 7),
(67, '2026_07_21_183243_remove_sale_type_from_products_table', 8),
(68, '2026_07_21_183244_remove_sale_type_from_product_trash_table', 8),
(69, '2026_07_26_120000_remove_sale_type_from_purchase_items_table', 9),
(70, '2026_08_04_000000_create_purchase_returns_table', 10),
(71, '2026_09_08_000000_add_shop_foreign_key_to_products_table', 11),
(72, '2026_09_18_000000_allow_admin_sales', 12),
(73, '2026_10_15_000000_add_profile_image_to_users_table', 12),
(74, '2026_10_15_000000_add_status_to_shops_table', 12),
(75, '2026_10_15_100000_create_notifications_table', 12),
(76, '2026_10_15_100100_create_role_permissions_table', 12),
(77, '2026_10_15_100200_add_review_fields_to_orders_table', 12),
(78, '2026_10_16_000000_create_stock_transfers_table', 12),
(79, '2026_10_16_100000_create_brands_table', 12),
(80, '2026_10_16_200000_grant_panel_permissions_to_manager', 12),
(81, '2026_10_19_000000_add_stores_and_distributions', 12),
(82, '2026_10_19_100000_grant_store_permissions_to_manager', 12),
(83, '2026_10_19_200000_add_multiples_to_units_table', 12),
(84, '2026_10_19_300000_create_supplier_products_table', 12),
(85, '2026_10_19_400000_create_sms_logs_table', 12),
(86, '2026_10_21_000000_add_receiving_to_purchases', 13),
(87, '2019_12_14_000001_create_personal_access_tokens_table', 14),
(88, '2026_11_17_000000_merge_staff_into_users', 14),
(89, '2026_11_17_100000_add_date_of_birth_to_customers_table', 14),
(90, '2026_11_18_000000_add_client_reference_to_sales_table', 14),
(91, '2026_11_19_000000_create_settings_table', 14),
(92, '2026_11_19_000100_create_payment_methods_table', 14),
(93, '2026_11_19_000200_create_financial_years_table', 14),
(94, '2026_11_20_000000_add_client_reference_to_customers_and_expenses', 14),
(95, '2026_11_23_000000_add_expire_date_to_purchase_items_table', 15),
(96, '2026_11_24_000000_add_distributor_pos_sales', 16),
(97, '2026_11_26_000000_create_distributor_role', 17),
(98, '2026_12_08_000000_add_shop_access_to_users', 18);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `type`, `notifiable_type`, `notifiable_id`, `data`, `read_at`, `created_at`, `updated_at`) VALUES
('2ce35be6-c5a6-4d18-b636-71c1f6381fe0', 'App\\Notifications\\IssueResolved', 'App\\Models\\Users', 12, '{\"title\":\"Your issue was resolved\",\"message\":\"there is problem\",\"issue_id\":2,\"url\":\"https:\\/\\/mauzo.doublehcosmetics.co.tz\\/dashboard\\/staff\\/report-issue\"}', '2026-11-26 07:32:43', '2026-11-23 15:11:02', '2026-11-26 07:32:43'),
('95332c20-2747-42c4-979f-f9a3c8f58ebf', 'App\\Notifications\\IssueReported', 'App\\Models\\Users', 4, '{\"title\":\"Issue reported: Stock\",\"message\":\"GLORY ALOICE (Sinza kumekucha): there is problem\",\"issue_id\":2,\"url\":\"https:\\/\\/mauzo.doublehcosmetics.co.tz\\/dashboard\\/admin\\/issues\"}', NULL, '2026-11-21 14:47:24', '2026-11-21 14:47:24'),
('b4ee8620-f34f-400f-870a-90dea9a9127a', 'App\\Notifications\\IssueReported', 'App\\Models\\Users', 5, '{\"title\":\"Issue reported: Stock\",\"message\":\"GLORY ALOICE (Sinza kumekucha): there is problem\",\"issue_id\":2,\"url\":\"https:\\/\\/mauzo.doublehcosmetics.co.tz\\/dashboard\\/admin\\/issues\"}', NULL, '2026-11-21 14:47:24', '2026-11-21 14:47:24'),
('db3b70d3-d816-45bb-853b-243d6cacf450', 'App\\Notifications\\IssueReported', 'App\\Models\\Users', 11, '{\"title\":\"Issue reported: Stock\",\"message\":\"GLORY ALOICE (Sinza kumekucha): there is problem\",\"issue_id\":2,\"url\":\"https:\\/\\/mauzo.doublehcosmetics.co.tz\\/dashboard\\/admin\\/issues\"}', '2026-11-23 15:10:25', '2026-11-21 14:47:24', '2026-11-23 15:10:25');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `staff_id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `total_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` enum('pending','approved','rejected','purchased') NOT NULL DEFAULT 'pending',
  `note` text DEFAULT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `admin_note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `price` decimal(15,2) NOT NULL,
  `total` decimal(15,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `page_id` int(10) UNSIGNED NOT NULL,
  `page_name` varchar(255) NOT NULL,
  `page_title` varchar(255) NOT NULL,
  `page_detail` varchar(255) NOT NULL,
  `meta_title` varchar(255) NOT NULL,
  `meta_keyword` varchar(255) NOT NULL,
  `meta_description` varchar(255) NOT NULL,
  `is_active` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_methods`
--

CREATE TABLE `payment_methods` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `category` varchar(20) NOT NULL,
  `account_name` varchar(150) DEFAULT NULL,
  `account_number` varchar(100) DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_methods`
--

INSERT INTO `payment_methods` (`id`, `name`, `category`, `account_name`, `account_number`, `notes`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'Cash', 'cash', NULL, NULL, NULL, 1, 10, '2026-11-20 11:57:29', '2026-11-20 11:57:29'),
(2, 'M-Pesa', 'mobile', NULL, NULL, NULL, 1, 20, '2026-11-20 11:57:29', '2026-11-20 11:57:29'),
(3, 'Mixx by Yas', 'mobile', NULL, NULL, NULL, 1, 30, '2026-11-20 11:57:29', '2026-11-20 11:57:29'),
(4, 'Airtel Money', 'mobile', NULL, NULL, NULL, 1, 40, '2026-11-20 11:57:29', '2026-11-20 11:57:29'),
(5, 'HaloPesa', 'mobile', NULL, NULL, NULL, 1, 50, '2026-11-20 11:57:29', '2026-11-20 11:57:29'),
(6, 'CRDB', 'bank', NULL, NULL, NULL, 1, 60, '2026-11-20 11:57:29', '2026-11-20 11:57:29'),
(7, 'NMB', 'bank', NULL, NULL, NULL, 1, 70, '2026-11-20 11:57:29', '2026-11-20 11:57:29'),
(8, 'NBC', 'bank', NULL, NULL, NULL, 1, 80, '2026-11-20 11:57:29', '2026-11-20 11:57:29'),
(9, 'Equity', 'bank', NULL, NULL, NULL, 1, 90, '2026-11-20 11:57:29', '2026-11-20 11:57:29'),
(10, 'Credit', 'credit', NULL, NULL, NULL, 1, 100, '2026-11-20 11:57:29', '2026-11-20 11:57:29');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\Users', 4, 'mobile', '4fc50aff6549e68c07d293be8748b701404cec2bbec2e68dc5e0edb648ad60db', '[\"admin\"]', '2026-11-20 12:05:03', '2026-11-27 12:02:16', '2026-11-20 12:02:16', '2026-11-20 12:05:03'),
(2, 'App\\Models\\Users', 4, 'mobile', '31611e90b539635822c6aa68523b84e1743166ee7bc50e1eda01da3e95a87c82', '[\"admin\"]', '2026-11-20 12:13:34', '2026-11-27 12:10:03', '2026-11-20 12:10:03', '2026-11-20 12:13:34'),
(3, 'App\\Models\\Users', 4, 'mobile', '92567398e5539f4294b56e81bdbee32801ed1e935fe43fc8d59b3aa03b22f041', '[\"admin\"]', '2026-11-20 12:28:26', '2026-11-27 12:28:23', '2026-11-20 12:28:23', '2026-11-20 12:28:26'),
(4, 'App\\Models\\Users', 12, 'mobile', 'e9d4bd911e1dafc0229d0282428d462b09f95878fdc8be25b47c9c909a5666a2', '[\"staff\"]', '2026-11-21 14:19:46', '2026-11-28 12:39:28', '2026-11-21 12:39:28', '2026-11-21 14:19:46'),
(5, 'App\\Models\\Users', 12, 'mobile', '01b74cbd9fc9baaa283c5989f60204cff2106904a9c75b4ea717ca75e35e3cca', '[\"staff\"]', '2026-11-28 08:55:32', '2026-11-28 14:26:42', '2026-11-21 14:26:42', '2026-11-28 08:55:32'),
(6, 'App\\Models\\Users', 11, 'mobile', '4594a4430726756bff0dd75972adfdc05858c9833ac85a6a69d246686aa6dde1', '[\"admin\"]', '2026-12-07 12:05:30', '2026-12-11 13:15:38', '2026-12-04 13:15:38', '2026-12-07 12:05:30');

-- --------------------------------------------------------

--
-- Table structure for table `productassociates`
--

CREATE TABLE `productassociates` (
  `associates_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `product_associates_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `productimages`
--

CREATE TABLE `productimages` (
  `product_image_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `image_type` int(10) UNSIGNED NOT NULL,
  `product_image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `productprices`
--

CREATE TABLE `productprices` (
  `product_price_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `quantity` varchar(255) NOT NULL,
  `price` varchar(255) NOT NULL,
  `special_price` varchar(255) NOT NULL,
  `price_from_date` varchar(255) NOT NULL,
  `price_to_date` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `item_code` varchar(255) DEFAULT NULL,
  `barcode` varchar(255) DEFAULT NULL,
  `barcode_symbology` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `discount_type` varchar(255) DEFAULT NULL,
  `discount_value` varchar(255) DEFAULT NULL,
  `product_type` int(11) NOT NULL DEFAULT 0,
  `brand` varchar(255) DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `subcategory_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED NOT NULL,
  `min_quantity` int(11) NOT NULL DEFAULT 0,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `purchase_price` decimal(15,2) NOT NULL DEFAULT 0.00,
  `selling_price` decimal(15,2) NOT NULL DEFAULT 0.00,
  `wholesale_price` decimal(15,2) NOT NULL DEFAULT 0.00,
  `invoice_number` varchar(255) DEFAULT NULL,
  `expire_date` date DEFAULT NULL,
  `size` varchar(255) DEFAULT NULL,
  `color` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `store_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `admin_id` bigint(20) UNSIGNED NOT NULL,
  `selling_type` varchar(255) DEFAULT NULL,
  `sync_status` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `item_code`, `barcode`, `barcode_symbology`, `description`, `discount_type`, `discount_value`, `product_type`, `brand`, `category_id`, `subcategory_id`, `unit_id`, `min_quantity`, `quantity`, `purchase_price`, `selling_price`, `wholesale_price`, `invoice_number`, `expire_date`, `size`, `color`, `image`, `store_id`, `shop_id`, `admin_id`, `selling_type`, `sync_status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(43853, 'Coconut Body Oil', 'CBO-450', '123456789', NULL, 'Coconut oil for dry skin', NULL, NULL, 0, 'Palmers', 113, 114, 833, 2, 10, 3000.00, 4000.00, 3500.00, NULL, '2026-12-31', '450ml', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43854, 'UV WHITENING TAMARIND', NULL, '8850722040813', NULL, 'FACE&BODYFOR ALL SKIN TYPE', NULL, NULL, 0, 'VELVET', 115, 116, 833, 2, 2, 5500.00, 7500.00, 9000.00, NULL, '2028-03-01', '400G', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43855, 'COCOA BUTTER', NULL, '45836001005', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HOLLYWOOD', 134, 156, 833, 2, 2, 13000.00, 2000.00, 15000.00, NULL, '2028-03-01', '2113G', 'WHITE & BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:58', NULL),
(43856, 'HARLEENM BODYBUTTER 250HM', NULL, '6203051180101', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HARLEENM', 115, 117, 833, 2, 8, 11000.00, 20000.00, 13000.00, NULL, '2028-12-20', '250ML', 'WHITE&MAROON', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-09 08:44:12', NULL),
(43857, 'COCOA BUTTER&SHEA BUTTER', NULL, '34285558086', NULL, 'MOISTURIZING DRY SKIN', NULL, NULL, 0, 'ULTIMATE ORIGINALS', 115, 116, 833, 2, 1, 14200.00, 20000.00, 16500.00, NULL, '2029-03-01', '227G', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43858, 'PARLEY GOLDIE', NULL, '1645701897017', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PARLEY', 131, 132, 833, 2, 1, 10000.00, 15000.00, 12500.00, NULL, '2030-02-01', '30G', 'BLACK$BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-09 09:20:17', NULL),
(43859, 'BELLE COCO', NULL, '6043000029132', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'BELLE', 115, 116, 833, 2, 3, 17250.00, 30000.00, 20000.00, NULL, '2027-08-01', '1KG', 'CREAM&BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43860, 'COCOA HEAVEN', NULL, '600965583401', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'BRAMLEY', 115, 117, 833, 2, 1, 10000.00, 15000.00, 11500.00, NULL, '2027-11-01', '250ML', 'BROWN& PEACH', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43861, 'MAGNOLIA', NULL, '69655834118', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'BRAMLEY', 115, 117, 833, 2, 2, 10000.00, 15000.00, 11500.00, NULL, '2027-12-01', '250ML', 'PEACH', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43862, 'MENA PAPAYA', NULL, '8859070622016', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MENA', 134, 147, 833, 2, 4, 2800.00, 5000.00, 4000.00, NULL, '2030-01-01', '150G', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-09 14:29:50', NULL),
(43863, 'SOFTY CARROT', NULL, '620301593029', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'TRIDEA', 115, 116, 833, 2, 2, 1950.00, 3500.00, 2000.00, NULL, '2027-06-01', '200ML', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43864, 'CLERE COCOA BUTTER', NULL, '616762137481', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AMKA', 115, 116, 833, 2, 3, 2500.00, 3000.00, 2000.00, NULL, '2027-11-01', '125ML', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43865, 'TURMERIC SUPER WHITEING', NULL, '6925262023076', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VEET GOLD', 134, 147, 833, 2, 5, 8000.00, 12000.00, 9000.00, NULL, '2028-11-01', '250G', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-09 14:05:22', NULL),
(43866, 'ASTRAL ORIGINAL', NULL, '5011784080701', NULL, NULL, NULL, NULL, 0, 'ASTRAL', 120, 123, 833, 2, 2, 23000.00, 24500.00, 25000.00, NULL, NULL, '200ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-09 07:19:47', NULL),
(43867, 'UV WHITENING CARROT', NULL, '8850722047577', NULL, 'FOR ALL SKIN TYPES', NULL, NULL, 0, 'VELVET', 124, 125, 833, 2, 4, 6000.00, 8000.00, 7000.00, NULL, '2027-06-01', '400GM', 'CARROT', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43868, 'TAB O BUTTER', NULL, '34285925123', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RED FOX', 126, 127, 833, 2, 1, 16000.00, 18000.00, 17000.00, NULL, '2027-05-01', '341G', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43869, 'RICH NOURISHING', NULL, '4005900552396', NULL, 'DRY TO DRY SKIN', NULL, NULL, 0, 'NIVEA', 115, 128, 833, 2, 1, 7000.00, 9000.00, 8500.00, NULL, '2027-09-01', '200ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-07 18:35:54', NULL),
(43870, 'EXTRA CLAIR LEMON', NULL, '6203005355272', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CARRIBEAN LEMON', 115, 116, 833, 2, 1, 7000.00, 9000.00, 8000.00, NULL, '2028-12-01', '300ML', 'YELLOW&GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43871, 'EXTRA CLAIR CARROT', NULL, '8199263001588', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CREAM DE BEAUTE', 115, 116, 833, 2, 2, 7000.00, 9000.00, 8000.00, NULL, '2028-12-01', '300ML', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43872, 'COCOPULP', NULL, '9501101371705', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ANGEL COSMETIC', 115, 116, 833, 2, 3, 8000.00, 10000.00, 9000.00, NULL, '2027-12-01', '300ML', 'PITCH', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-07 14:04:40', NULL),
(43873, 'CT+  CLEAR THERAPY', NULL, '6181100533293', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DREAM COSMETICS', 134, 147, 833, 2, 3, 4000.00, 10000.00, 5500.00, NULL, '2028-08-01', '175G', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:58', NULL),
(43874, 'WHITE SECRET', NULL, '6028050090257', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'WHITE SECRET', 115, 116, 833, 2, 2, 6000.00, 8000.00, 7000.00, NULL, '2027-12-01', '140ML', 'WHITE & RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43875, 'GLUTA WHITE', NULL, '6182000128763', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'GANDOUR', 134, 147, 833, 2, 2, 3500.00, 8000.00, 5000.00, NULL, '2028-03-01', '110G', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:58', NULL),
(43876, 'B.B CLEAR', NULL, '6028050090912', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'B B CLEAR', 115, 116, 833, 2, 5, 16000.00, 18000.00, 17000.00, NULL, '2027-06-01', '14OML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43877, '3 DAYS', NULL, '6043000027770', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'GANDOUR', 115, 116, 833, 2, 4, 7000.00, 10000.00, 8000.00, NULL, '2027-12-01', '150GM', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-07 14:00:33', NULL),
(43878, 'ELIXIR LIGHT 400ML', NULL, '6028050108518', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'GLUTATHION', 115, 116, 833, 2, 2, 2600.00, 28000.00, 27000.00, NULL, '2027-06-01', '400ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-07 14:03:15', NULL),
(43879, 'BEAUTION', NULL, '8791820091720', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVER', 115, 116, 833, 2, 3, 7000.00, 10000.00, 8000.00, NULL, '2027-03-01', '330ML', 'RED&WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43880, 'CLAIR MEN', NULL, '9501101370173', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ANGEL COSMETIC', 115, 116, 833, 2, 4, 3000.00, 5000.00, 4000.00, NULL, '2027-07-01', '120ML', 'DARK BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-07 13:59:11', NULL),
(43881, 'REVELATION', NULL, '6043000029712', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'GANDOUR', 115, 116, 833, 2, 1, 12000.00, 15000.00, 13000.00, NULL, '2027-02-01', '350GM', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43882, 'CAROTONE', NULL, '6182000104309', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'GANDOUR', 115, 116, 833, 2, 1, 3000.00, 5000.00, 4000.00, NULL, '2027-09-01', '30ML', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43883, 'NIVEA IRRESISTIBLY SMOOTH', NULL, '6001051005949', NULL, 'DRY SKIN', NULL, NULL, 0, 'NIVEA', 115, 128, 833, 2, 3, 11000.00, 14000.00, 13000.00, NULL, '2028-01-01', '400ML', 'BABY PURPLE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-07 17:59:34', NULL),
(43884, 'RADIANT& BEAUTY', NULL, '4005800317101', NULL, 'DRY SKIN', NULL, NULL, 0, 'NIVEA', 115, 128, 833, 2, 2, 12000.00, 16000.00, 13500.00, NULL, '2027-08-01', '200ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43885, 'DARK SPOT CORRECTING AHA&VITAMIN C', NULL, '075609215339', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'OLAY', 115, 128, 833, 2, 3, 73000.00, 75000.00, 74000.00, NULL, NULL, '502ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-07 17:55:52', NULL),
(43886, 'OLAY RETIONAL24', NULL, '075609208348', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'OLAY', 115, 128, 833, 2, 1, 73000.00, 75000.00, 74000.00, NULL, NULL, '502ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-07 17:53:14', NULL),
(43887, 'VITAMIN C', NULL, '75609201059', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'OLAY', 115, 128, 833, 2, 1, 73000.00, 75000.00, 74000.00, NULL, NULL, '502ML', 'PURPLE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43888, 'EASY GLOW', NULL, '6923257700279', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LUCY\'S 05', 115, 128, 833, 2, 4, 58000.00, 60000.00, 59000.00, NULL, NULL, '538ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43889, 'GOLDEN GLOW HALF CAST 500ML', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'C/M', 115, 128, 833, 2, 1, 63000.00, 65000.00, 64000.00, NULL, '2029-06-01', '500ML', 'CARROT', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-09 07:05:41', NULL),
(43890, 'ORGINAL FORMULA', NULL, '6001374037764', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'REVLON', 115, 128, 833, 2, 1, 10000.00, 12000.00, 11000.00, NULL, '2028-08-01', '600ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-26 14:58:15', NULL),
(43891, 'GRACE ALOE VERA 250ML', NULL, '6204000176008', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'GRACE', 134, 167, 833, 2, 1, 1300.00, 2000.00, 1500.00, NULL, '2027-07-01', '250ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-06 12:49:48', NULL),
(43892, 'RINJU', NULL, '697896010000', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'R&R COSMETICS', 115, 128, 833, 2, 3, 14000.00, 16000.00, 15000.00, NULL, '2029-04-01', '453GM', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43893, 'RAZAC', NULL, '046915412347', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RAZAC', 115, 128, 833, 2, 3, 16000.00, 18000.00, 17000.00, NULL, '2028-09-01', '474ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-07 18:03:50', NULL),
(43894, 'THE  DON', NULL, '8027881505211', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'THE DON', 115, 128, 833, 2, 1, 75000.00, 80000.00, 77000.00, NULL, '2030-02-01', '400ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:57', NULL),
(43895, 'F&W MISS WHITE MEDIUM SKIN', NULL, '877917004502', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MISS WHITE', 115, 128, 833, 2, 2, 27000.00, 30000.00, 28000.00, NULL, '2029-03-01', '500ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-07 17:49:35', NULL),
(43896, 'UB MACHO STAR', NULL, '850005408062', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PARIS COLLECTION', 115, 128, 833, 2, 3, 16000.00, 20000.00, 17500.00, NULL, '2029-09-01', '473ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-23 15:09:16', NULL),
(43897, 'BRONZE TONE', NULL, '6181100248371', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'GANDOUR', 134, 147, 833, 2, 3, 5000.00, 7000.00, 6500.00, NULL, NULL, '190G', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-11 08:34:58', NULL),
(43898, 'VASELINE COCOA RADIANT', NULL, '6161115174032', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 115, 128, 833, 2, 2, 10000.00, 12000.00, 11000.00, NULL, '2028-09-01', '400ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-12-07 18:26:05', NULL),
(43899, 'DAILY BRIGHTENING', NULL, '365874261583', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 134, 144, 833, 2, 2, 15000.00, 25000.00, 16500.00, NULL, '2028-06-01', '1L', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:46', '2026-11-27 10:24:12', NULL),
(43900, 'VASELINE INTENSIVE ADVANCED REPAIR', NULL, '8901030913006', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 115, 128, 833, 2, 1, 28000.00, 30000.00, 29000.00, NULL, NULL, '725ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-07 18:19:12', NULL),
(43901, 'VASELINE ALOE VERA HYDRATION', NULL, '065656915245', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 115, 128, 833, 2, 2, 28000.00, 30000.00, 29000.00, NULL, '2029-04-01', '600ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-07 18:17:45', NULL),
(43902, 'BODY LOVE CARE & VISIBLE GLOW', NULL, '8710447340691', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 115, 128, 833, 2, 4, 13000.00, 15000.00, 14500.00, NULL, '2029-01-01', '400ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-01 16:07:13', NULL),
(43903, 'PALMER\'S COCOA BUTTER', NULL, '10181045653', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'E.T.BROWNE DRUG', 115, 128, 833, 2, 1, 28000.00, 30000.00, 29000.00, NULL, '2033-07-01', '400ML', 'GREY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43904, 'KOJIC', NULL, '6921199103065', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ROUSHUN', 115, 128, 833, 2, 2, 13000.00, 15000.00, 14000.00, NULL, '2029-10-01', '500ML', 'BACK & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43905, 'RINJU BEAUTE REELLE', NULL, '6978960030367', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'R&R COSMETICS', 115, 128, 833, 2, 4, 3500.00, 5000.00, 4000.00, NULL, '2028-09-01', '118ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43906, 'MEN COOLING HYDRATION', NULL, '6161115175251', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 115, 128, 833, 2, 2, 10000.00, 12000.00, 11000.00, NULL, '2028-05-01', '400ML', 'BLACK BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43907, 'VASELINE MEN COOLING', NULL, '6164004675559', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 134, 156, 833, 2, 1, 6000.00, 8000.00, 7500.00, NULL, '2028-12-01', '240ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-07 18:33:01', NULL),
(43908, 'ALOE SOOTHE', NULL, '6161115174018', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 115, 128, 833, 2, 4, 10000.00, 12000.00, 11000.00, NULL, '2028-10-01', '400ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-03 16:12:22', NULL),
(43909, 'DHIIN DHIIN 300ML', NULL, '5280270040219', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'KUSH SECRET', 115, 128, 833, 2, 2, 18000.00, 20000.00, 19000.00, NULL, '2028-07-01', '300ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 08:28:33', NULL),
(43910, 'COCONUT MOISTURIZING LOTION', NULL, '6161100045545', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AMARA', 115, 128, 833, 2, 5, 4500.00, 6000.00, 5000.00, NULL, '2028-10-01', '200ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-07 18:09:25', NULL),
(43911, 'REJUVANATING ALOE', NULL, '6161100043640', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AMARA', 115, 128, 833, 2, 1, 5000.00, 7000.00, 5500.00, NULL, '2028-03-01', '400ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-28 11:51:33', NULL),
(43912, 'FOR MEN MOISTURIZING', NULL, '6161100049680', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AMARA', 115, 128, 833, 2, 0, 9000.00, 10000.00, 9500.00, NULL, '2029-09-01', '600ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-26 16:02:41', NULL),
(43913, 'HARLEENM MOISTURISING LOTION 400ML', NULL, '6203051180163', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HARLEENM', 129, 130, 833, 2, 10, 10000.00, 25000.00, 15000.00, NULL, '2027-07-01', '400ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 08:38:56', NULL),
(43914, 'PORTIAM BABY LOTION 500ML', NULL, '6009712460021', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PORTIAM', 129, 130, 833, 2, 11, 13954.00, 20000.00, 17500.00, NULL, '2027-07-01', '400ML', 'WHITE&YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 09:09:19', NULL),
(43915, 'HYDRATING BODY MOISTURE', NULL, '81751301601', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CANTU', 115, 128, 833, 2, 3, 22000.00, 25000.00, 23500.00, NULL, NULL, '473ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43916, 'EGG YOLK LOTION', NULL, '8852350650013', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SIAM COSMETIC', 115, 128, 833, 2, 2, 15000.00, 25000.00, 16500.00, NULL, '2027-04-01', '500ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43917, 'NIVEA MEN REVITALISING 400ML', NULL, '4005808776269', NULL, 'NORMAL SKIN', NULL, NULL, 0, 'NIVEA', 115, 128, 833, 2, 2, 11000.00, 14000.00, 12500.00, NULL, '2027-10-01', '400ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 07:06:58', NULL),
(43918, 'VASELINE MEN FAST ABSORBING', NULL, '6164004675573', NULL, 'NORMAL TO DRY SKIN', NULL, NULL, 0, 'VASELINE', 115, 128, 833, 2, 3, 8000.00, 10000.00, 9500.00, NULL, '2027-11-01', '400ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-07 18:29:17', NULL),
(43919, 'PAPAYA CLEAR', NULL, '6043000039667', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'UNIPARCO', 115, 128, 833, 2, 2, 10000.00, 15000.00, 11500.00, NULL, '2027-09-01', '300ML', 'CARROT', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43920, 'REVITALISING FOR MEN', NULL, '6201100033446', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SCALA', 115, 128, 833, 2, 3, 2500.00, 5000.00, 3500.00, NULL, '2027-09-01', '400ML', 'GREY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-03 16:05:37', NULL),
(43921, 'BODY MILK MOISTURIZING', NULL, '6161100043664', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AMARA', 115, 128, 833, 2, 6, 4500.00, 7000.00, 5500.00, NULL, '2027-09-01', '400ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43922, 'RUBEE BEAUTY MAGIC', NULL, '697896828292', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'R & R COSMETICS', 115, 128, 833, 2, 2, 12000.00, 14000.00, 13500.00, NULL, '2027-05-01', '473ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43923, 'VIERA AGELESS CREM 50ML', NULL, '6972312460718', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VIERA', 131, 132, 833, 2, 2, 20000.00, 40000.00, 25000.00, NULL, '2029-11-01', '50ML', 'WHITE&GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 09:18:19', NULL),
(43924, 'SMOOTH GOLD SKIN 50G', NULL, '6974065988211', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FOSTER', 131, 132, 833, 2, 2, 30000.00, 40000.00, 33000.00, NULL, '2029-05-01', '50ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 09:10:50', NULL),
(43925, 'ROYAL SECRET INTENSIVE GLOW 50G', NULL, '8858790803071', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RORAL SECRET', 131, 132, 833, 2, 2, 28000.00, 40000.00, 33000.00, NULL, '2029-03-01', '50ML', 'WHITE&GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 09:12:42', NULL),
(43926, 'VITAMIN C SKIN REVITALIZING', NULL, '6294015113808', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'COSMO', 131, 132, 833, 2, 1, 5000.00, 10000.00, 7000.00, NULL, '2027-08-01', '250ML', 'WHITE&ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43927, 'YOUNG FRESH BEAUTY CREAM', NULL, '580706398088', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'YOUNG FRESH', 131, 132, 833, 2, 11, 8000.00, 15000.00, 11500.00, NULL, '2028-09-01', '30ML', 'WHITE&RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43928, 'PEARL ESSENCE', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PEARL', 131, 132, 833, 2, 3, 30000.00, 40000.00, 33000.00, NULL, '2028-12-01', '100G', 'GOLD&BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43929, 'MUSCLE ACTIVATING ENEGY', NULL, '6941221511880', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'OZZIESU', 131, 132, 833, 2, 1, 40000.00, 55000.00, 43000.00, NULL, '2028-04-01', '30G', 'WHITE&GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43930, 'FOCUSING ON', NULL, '6976535395222', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'OZZIESU', 131, 132, 833, 2, 1, 40000.00, 55000.00, 43000.00, NULL, '2028-06-01', '50G', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43931, 'OMNI GOLD', NULL, '8964002132812', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'OMNI', 131, 132, 833, 2, 2, 6142.00, 15000.00, 7500.00, NULL, '2028-02-01', '30G', 'WHITE&PAPO', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43932, 'HI GLOW', NULL, '8964542187969', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HI', 131, 132, 833, 2, 0, 8000.00, 15000.00, 9000.00, NULL, NULL, '30G', 'BLACK $BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-19 13:57:23', NULL),
(43933, 'CHANDRI WHITENING', NULL, '102196013014', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, NULL, 131, 132, 833, 2, 2, 7000.00, 15000.00, 9000.00, NULL, '2028-06-01', '30G', 'WHITE&MAROON', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43934, 'EVEN WHITE', NULL, '8964002132546', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PSS', 131, 132, 833, 2, 2, 10000.00, 15000.00, 11500.00, NULL, '2028-03-01', '30G', 'WHITE & PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43935, 'MIRRACLE GLOW', NULL, '109108481954', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'I.R.P', 131, 132, 833, 2, 3, 20000.00, 30000.00, 21500.00, NULL, '2030-12-01', '35G', 'WHITE & PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43936, 'ARENA GOLD', NULL, '7451787506392', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PSS', 131, 132, 833, 2, 1, 7500.00, 15000.00, 10000.00, NULL, '2027-02-01', '10G', 'RED&GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43937, 'LEMONVATE', NULL, '7451787506842', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRENCH COSMETICS', 131, 132, 833, 2, 1, 7500.00, 15000.00, 10000.00, NULL, '2027-12-01', '10G', 'GREEN & YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-26 16:02:41', NULL),
(43938, 'ORBI 20', NULL, '8964002132164', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'WHITEGOLD', 131, 132, 833, 2, 5, 7500.00, 15000.00, 10000.00, NULL, '2027-05-01', '10G', 'WHTE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-07 17:17:18', NULL),
(43939, 'BALANCE VITAMIN C  SERUM 30ML', NULL, '5012368040746', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'BALANCE ACTIVE FORMULA', 131, 133, 833, 2, 3, 18000.00, 35000.00, 19500.00, NULL, NULL, '30ML', 'ORANGE & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 07:49:47', NULL),
(43940, 'BALANCE VITAMIN C 5% SERUM 30ML', NULL, '5015833332865', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'BALANCE ACTIVE FORMU MOISTURIZER SERUM', NULL, NULL, 833, 2, 2, 18000.00, 35000.00, 19500.00, NULL, NULL, '30ML', 'ORANGE & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 07:48:06', NULL),
(43941, 'WIX ADVANCED BRIGHTEN 50ML', NULL, '6976797592827', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'WIX', 131, 133, 833, 2, 3, 20000.00, 30000.00, 21500.00, NULL, '2029-05-01', '50ML', 'MAROON & GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 07:41:56', NULL),
(43942, 'DR RASHEL VITAMIN C BRIGHENING 50ML', NULL, '6971764150130', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DR RASHEL', 131, 133, 833, 2, 3, 8000.00, 20000.00, 9500.00, NULL, '2028-04-01', '50ML', 'WHITE & ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 07:50:58', NULL),
(43943, 'HUDA BEAUTY 99% VTC VITAMIN C', NULL, '6971857373804', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HUDABEAUTY', 131, 133, 833, 2, 5, 3000.00, 10000.00, 4500.00, NULL, '2028-07-01', '30ML', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 07:41:23', NULL),
(43944, 'SIMPLE 10% VITAMIN C+E+F30ML', NULL, '8720181157110', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SIMPLE', 131, 133, 833, 2, 1, 10000.00, 18000.00, 11500.00, NULL, NULL, '30ML', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 07:40:04', NULL),
(43945, '3% HYALURONIC ACID', NULL, '872018115712727', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SIMPLE', 131, 133, 833, 2, 0, 10000.00, 18000.00, 11500.00, NULL, NULL, '30ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-26 11:19:19', NULL),
(43946, 'DR DAVET LICORICE ROOT200ML', NULL, '6921199129263', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DR.DAVEY', 2, 139, 833, 2, 1, 8500.00, 18000.00, 9500.00, NULL, '2030-05-01', '200ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 18:54:33', NULL),
(43947, 'COLLAGEN VITAMIN C', NULL, '6956481655359', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PROFFESSIONAL CAREMOISTURIZER', NULL, NULL, 833, 2, 1, 13500.00, 18000.00, 15000.00, NULL, '2028-12-01', '40ML', 'BLACK & GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43948, 'PORTIAM REJUVENATE SERUM', NULL, '6009712460809', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PORTIAM', 131, 133, 833, 2, 20, 22151.00, 35000.00, 23500.00, NULL, '2027-06-01', '50ML', 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-07 17:31:58', NULL),
(43949, 'MARULA SKIN OIL', NULL, '6009880883011', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PORTIAM', 131, 133, 833, 2, 2, 21000.00, 40000.00, 23000.00, NULL, '2026-11-01', '50ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-07 17:40:05', NULL),
(43950, 'PORTIAM VITA GLOW SERUM', NULL, '6009712460779', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PORTIAM', 131, 133, 833, 2, 21, 21900.00, 35000.00, 23000.00, NULL, '2027-07-01', '50ML', 'WHITE & GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-07 17:34:39', NULL),
(43951, 'PORTIAM HYARULA GLOW SERUM', NULL, '6009712460830', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PORTIAM', 131, 133, 833, 2, 19, 22580.00, 35000.00, 23500.00, NULL, '2027-05-01', '50ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-07 17:33:45', NULL),
(43952, 'BEAUTY SKIN GEL', NULL, '6976535390685', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'OZZIESU', 131, 133, 833, 2, 2, 15000.00, 25000.00, 16500.00, NULL, '2026-08-01', '30G', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43953, 'ACTIVATING LIQUID', NULL, '6976535391835', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'OZZIESU', 131, 133, 833, 2, 1, 15000.00, 25000.00, 16500.00, NULL, '2028-08-01', '30G', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43954, 'MARULA SKIN TONER', NULL, '6009900242712', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PORTIAM', 134, 135, 833, 2, 3, 15000.00, 20000.00, 16500.00, NULL, '2027-09-01', '200ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43955, 'CREIGHTONS SALICYLIC ACID 200ML', NULL, '5015833327823', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CREIGHTON', 134, 135, 833, 2, 1, 15000.00, 30000.00, 16500.00, NULL, NULL, '200ML', 'WHITE & BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 07:29:27', NULL),
(43956, 'SOOTHING', NULL, '6203051180040', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HARLEENM', 134, 135, 833, 2, 4, 16200.00, 18000.00, 17000.00, NULL, '2027-01-01', '200ML', 'GREEN & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43957, 'SIMPLE SOOTHING FACIAL 200ML', NULL, '5011451103856', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SIMPLE', 134, 135, 833, 2, 2, 10000.00, 20000.00, 11500.00, NULL, NULL, '200ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 07:32:37', NULL),
(43958, 'DELICATE AND SMOOTH', NULL, '6941221514522', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'OZZIESU', 134, 135, 833, 2, 2, 15000.00, 25000.00, 16500.00, NULL, '2028-09-01', '100ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43959, 'SKIN BEAUTIFYING SPRAY', NULL, '6976535390692', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'OZZIESU', 134, 135, 833, 2, 1, 22500.00, 25000.00, 23500.00, NULL, '2028-08-01', '50ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43960, 'ST. Ives BLEMISH CARE 200ML', NULL, '8801619051832', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ST IVES', 136, 137, 833, 2, 2, 22500.00, 25000.00, 23500.00, NULL, NULL, '200ML', 'GREEN & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 07:31:12', NULL),
(43961, 'NEUTROGENA CLEAR AND RADIANT 200ML', NULL, '3574660569759', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NEUTROGENA', 136, 137, 833, 2, 1, 17000.00, 25000.00, 18500.00, NULL, NULL, '200ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 07:28:20', NULL),
(43962, 'NEUTROGENA CLEAR AND SOOTHE 200ML', NULL, '3574661529240', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NEUTROGENA', 136, 137, 833, 2, 3, 17000.00, 25000.00, 18500.00, NULL, NULL, '200ML', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 07:27:46', NULL),
(43963, 'SA SMOOTHING', NULL, '33378756841118', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CERAVE', 136, 137, 833, 2, 0, 30000.00, 45000.00, 31500.00, NULL, NULL, '236ML', 'BLUE & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-28 12:14:02', NULL),
(43964, 'HYDRATING & CLEANSER', NULL, '3337875597180', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CERAVE', 136, 137, 833, 2, 3, 50000.00, 55000.00, 51500.00, NULL, NULL, '236ML', 'GREEN & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-23 15:09:16', NULL),
(43965, 'MOISTURISING FACIAL', NULL, '5011451103870', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SIMPLE', 136, 137, 833, 2, 2, 13000.00, 25000.00, 15500.00, NULL, NULL, '150ML', 'GREEN & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-01 16:27:04', NULL),
(43966, 'SUPER GLOW', NULL, '6974065984695', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SKIN LUXY', 2, 138, 833, 2, 2, 25000.00, 40000.00, 26500.00, NULL, '2028-03-01', '100ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 04:45:54', NULL),
(43967, 'FRESH & GLOW', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRESH & GLOW', 2, 138, 833, 2, 1, 15000.00, 30000.00, 16500.00, NULL, '2029-09-01', '100G', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-13 05:03:03', NULL),
(43968, 'ANT AGING', NULL, '219328837', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DR. RASHEL', 2, 138, 833, 2, 3, 8000.00, 20000.00, 9500.00, NULL, NULL, '60G', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43969, 'PORTIA BABY OIL 200ML', NULL, '6009712460618', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PORTIAM', 2, 139, 833, 2, 1, 9282.00, 20000.00, 10500.00, NULL, '2027-06-01', '200ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 09:09:48', NULL),
(43970, 'GOLDEN HOUR GLOW', NULL, '305210049130', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 2, 139, 833, 2, 0, 20000.00, 30000.00, 21500.00, NULL, '2028-12-01', '200ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-19 08:35:32', NULL),
(43971, 'SKIN THERAPY OIL', NULL, '10181041532', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PALMER\'S', 2, 139, 833, 2, 2, 21000.00, 43000.00, 22500.00, NULL, NULL, '150ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43972, 'VASELINEVITAMIN B3 BODY OIL 200ML', NULL, '8901030021268', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 2, 139, 833, 2, 5, 21000.00, 35000.00, 22500.00, NULL, '2030-06-01', '200ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 08:56:10', NULL),
(43973, 'VASELINE COCOA RADIANT OIL 200ML', NULL, '8712561485579', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 2, 139, 833, 2, 3, 18000.00, 30000.00, 19500.00, NULL, NULL, '200ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 08:55:31', NULL),
(43974, 'ADVANCED', NULL, '6978864101130', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'WIX', 2, 139, 833, 2, 0, 30000.00, 40000.00, 31500.00, NULL, '2029-09-01', '200ML', 'GOLD & MAROON', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-01 14:44:26', NULL),
(43975, 'MISSFIAN ORGANIC 7 DAYS VITAMIN C', NULL, '8859288135056', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MISSFIAH', 2, 139, 833, 2, 3, 25000.00, 35000.00, 26500.00, NULL, '2029-10-01', '300ML', 'ORANGE & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 09:40:29', NULL),
(43976, 'DR DAVEY VITAMIN C GLOWING 200ML', NULL, '6921199144693', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DR.DAVEY', 2, 139, 833, 2, 2, 8000.00, 15000.00, 9500.00, NULL, '2031-06-01', '200ML', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 08:53:41', NULL),
(43977, 'ORBI 20 FACE AND BODY OIL', NULL, '8964002132584', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ORBI20', 2, 139, 833, 2, 3, 10000.00, 20000.00, 11500.00, NULL, '2029-04-01', '200ML', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 09:39:06', NULL),
(43978, 'MOROCAN ORGAN OIL', NULL, '6925799518830', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MISS WENDY', 2, 139, 833, 2, 1, 10000.00, 15000.00, 11500.00, NULL, '2028-05-01', '200ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43979, 'HARLEENM TAMANU SKIN CARE', NULL, '6203051180002', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HARLEENM', 2, 139, 833, 2, 17, 10000.00, 25000.00, 11500.00, NULL, '2027-05-01', '200ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 19:00:36', NULL),
(43980, 'HARLEENM POMEGRANATE SEED OIL 200ML', NULL, '6203051180026', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HARLEENM', 2, 139, 833, 2, 7, 10972.00, 28000.00, 11500.00, NULL, '2027-05-01', '200ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 08:53:04', NULL),
(43981, 'CLEAR THERAPY', NULL, '9501101379596', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CT+', 2, 139, 833, 2, 5, 10000.00, 15000.00, 11500.00, NULL, '2029-04-01', '200ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43982, 'BODY PAPAYA WHITENING', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RANEE INT.', 2, 139, 833, 2, 3, 12000.00, 25000.00, 13500.00, NULL, '2028-12-01', '200ML', 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43983, 'BIO-OIL SKIN CARE', NULL, '6001159111665', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'JD PHAMARCY', 2, 139, 833, 2, 2, 30000.00, 40000.00, 31500.00, NULL, '2030-08-01', '200ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43984, 'VASELINE CERA GLOW OIL200ML', NULL, '6001087399302', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 2, 139, 833, 2, 3, 30000.00, 40000.00, 33000.00, NULL, '2028-05-18', '200ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 09:04:55', NULL),
(43985, 'NARANJA ORANGE VC', NULL, '6925267306822', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DR.MEINAIER ACEITE', 2, 139, 833, 2, 4, 12000.00, 25000.00, 13500.00, NULL, '2030-07-01', '500ML', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43986, 'ULTIMATE MOISTURIZING BODY GLOSS 355ML', NULL, '034285559083', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ULTIMATE ORIGINAL', 2, 139, 833, 2, 1, 17200.00, 22000.00, 19000.00, NULL, '2027-12-01', '355ML', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 08:47:38', NULL),
(43987, 'MASSAGE OIL', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LAVENDER', 140, 141, 833, 2, 2, 6500.00, 12000.00, 8000.00, NULL, NULL, '120ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-03 05:36:44', NULL),
(43988, 'OLIVE B.P', NULL, '8410269911788', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'WELL\'S', 140, 141, 833, 2, 0, 4000.00, 7000.00, 5500.00, NULL, '2027-07-01', '70ML', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-26 15:36:35', NULL),
(43989, 'COCONUT OIL', NULL, '6203033940969', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SOFTY', 2, 139, 833, 2, 6, 2000.00, 3500.00, 2500.00, NULL, '2029-04-01', '150ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-27 16:19:03', NULL),
(43990, 'STRONG THICK COCONUT', NULL, '6201100039820', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HASWA OIL', 2, 139, 833, 2, 3, 1500.00, 2500.00, 2000.00, NULL, '2028-12-01', '150ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-26 12:55:44', NULL),
(43991, 'EXTRA VIRGIN', NULL, '6203029280055', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ACTIVE MAMA', 2, 139, 833, 2, 2, 11200.00, 14000.00, 12000.00, NULL, '2029-05-01', '250ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43992, 'ANIMATE VIDONGE VITAMIN', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ANIMATE', 2, 142, 833, 2, 4, 2500.00, 4500.00, 400.00, NULL, '2027-08-01', '70 cap', 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-07 17:41:38', NULL),
(43993, 'PARACHUTE COCONUT', NULL, '8901088747363', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'EXPORT NEW PACK', 2, 139, 833, 2, 4, 10000.00, 12000.00, 11500.00, NULL, '2027-04-01', '450ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-28 11:51:33', NULL),
(43994, 'DETTOL', NULL, '6161100950139', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SCITRA', 2, 143, 833, 2, 1, 1000.00, 2000.00, 1500.00, NULL, '2027-09-01', '50ML', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(43995, 'DOVE GLOWING RITUAL BODY WASH', NULL, '8710908881121', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 2, 5700.00, 15000.00, 8500.00, NULL, '2028-08-01', '500ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:45:33', NULL),
(43996, 'PURELY PAMPERING', NULL, '871256609647', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 1, 5700.00, 15000.00, 8000.00, NULL, '2028-10-01', '500ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-23 10:22:38', NULL),
(43997, 'DOVE PAMPERING', NULL, '8720181151187', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 1, 5700.00, 15000.00, 8000.00, NULL, '2027-05-01', '500ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:49:07', NULL),
(43998, 'RELAXING', NULL, '8720181151224', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 0, 5700.00, 15000.00, 8000.00, NULL, '2028-08-01', '500ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-26 11:19:19', NULL),
(43999, 'DOVE PURIFYING', NULL, '8717163684825', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 2, 9000.00, 15000.00, 11000.00, NULL, '2028-10-01', '500ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:40:31', NULL),
(44000, 'GENTLE', NULL, '87125616152442', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 2, 5700.00, 15000.00, 7500.00, NULL, '2028-10-01', '500ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(44001, 'GENTLE ELSATYS', NULL, '3700066713636', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'REYANE TRADITION', 134, 153, 833, 2, 3, 35000.00, 60000.00, 38000.00, NULL, '2028-08-01', '100ML', 'BLACK & BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 10:59:10', NULL),
(44002, 'DOVE REVIVING REVIVING', NULL, '8712561655163', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 1, 8000.00, 15000.00, 9500.00, NULL, '2028-08-01', '500ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:50:07', NULL),
(44003, 'DOVE REFRESHING', NULL, '8712561611145', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 4, 9000.00, 15000.00, 11000.00, NULL, '2028-10-01', '500ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:47:09', NULL),
(44004, 'DOVE SENSITIVE SKIN', NULL, '8901030857409', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 2, 18500.00, 25000.00, 20500.00, NULL, NULL, '1L', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:52:39', NULL),
(44005, 'DOVE RELAXIN REPRESHING', NULL, '8901030857508', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 2, 18500.00, 25000.00, 20500.00, NULL, NULL, '1L', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:53:38', NULL),
(44006, 'DOVE DEEPLY NOURISHING', NULL, '8886467020346', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 1, 15000.00, 25000.00, 17500.00, NULL, '2027-06-01', '1L', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:54:34', NULL),
(44007, 'DOVE GO FRESH', NULL, '8901030846236', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 1, 15000.00, 25000.00, 17500.00, NULL, '2027-10-01', '1L', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:54:09', NULL),
(44008, 'ROSE SOOTHING', NULL, '8901030857393', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 1, 15000.00, 25000.00, 17500.00, NULL, NULL, '1L', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(44009, 'DOVE SAKURA BLOSSOM', NULL, '8901030857423', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 1, 16000.00, 25000.00, 18500.00, NULL, NULL, '1L', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:52:13', NULL),
(44010, 'MEN+ CARE', NULL, '6902088934007', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 0, 20000.00, 30000.00, 21500.00, NULL, '2028-02-01', '1L', 'GREY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-17 08:30:34', NULL),
(44011, 'NAOMITUMERIC', NULL, '8964003800406', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NAOMI', 134, 145, 833, 2, 3, 10000.00, 20000.00, 21500.00, NULL, '2027-10-01', '1000ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:26:35', NULL),
(44012, 'NAOMI CHARCOAL', NULL, '8964003696535', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NAOMI', 134, 145, 833, 2, 3, 10000.00, 20000.00, 21500.00, NULL, '2027-10-01', '1000ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:19:28', NULL),
(44013, 'HORMONIE', NULL, '8964003696429', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NAOMI', 134, 145, 833, 2, 3, 10000.00, 20000.00, 21500.00, NULL, '2027-11-01', '1000ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(44014, 'EXFOLIATING', NULL, '8964003696467', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NAOMI', 134, 145, 833, 2, 4, 10000.00, 20000.00, 21500.00, NULL, '2027-11-01', '1000ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:18:08', NULL),
(44015, 'COSMO MISS BEAUTY', NULL, '6294015196528', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'COSMO', 134, 145, 833, 2, 1, 15000.00, 25000.00, 16500.00, NULL, '2029-06-01', '1OOOML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:17:31', NULL),
(44016, 'OH CARROT', NULL, '6294015196511', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'COSMO', 134, 145, 833, 2, 2, 15000.00, 25000.00, 16500.00, NULL, '2029-06-01', '1000ML', 'CARROT', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(44017, 'GLUTA PAPAYA', NULL, '6294015196504', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'COSMO', 134, 145, 833, 2, 1, 15000.00, 25000.00, 16500.00, NULL, '2029-06-01', '1000ML', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(44018, 'HARLEENM TAMANU BODY WASH 500ML', NULL, '6203051180217', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HARLEENM', 134, 145, 833, 2, 13, 17000.00, 25000.00, 19500.00, NULL, '2027-06-01', '500ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 08:37:37', NULL),
(44019, 'INTENSIVE CARE COCOA', NULL, '365874261620', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 134, 144, 833, 2, 2, 15000.00, 25000.00, 16500.00, NULL, '2028-08-01', '1L', 'BWONM', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(44020, 'HOBBY FRESH CARE POMEGRANATE', NULL, '8690937010283', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HOBBY', 134, 144, 833, 2, 2, 15000.00, 20000.00, 16500.00, NULL, '2028-08-01', '1OOOML', 'MAROON & GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:25:15', NULL),
(44021, 'MARSH MALLOW', NULL, '8690937011600', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HOBBY', 134, 144, 833, 2, 0, 15000.00, 20000.00, 16500.00, NULL, '2028-08-01', '100ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-26 14:56:10', NULL),
(44022, 'FRESH CARE PURE ORCHID', NULL, '8690937011563', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HOBBY', 134, 144, 833, 2, 1, 15000.00, 20000.00, 16500.00, NULL, '2028-09-01', '1OOOML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(44023, 'NATURE BALANCE', NULL, '6001374042584', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SATISKIN', 134, 144, 833, 2, 1, 13000.00, 17000.00, 14500.00, NULL, '2028-10-01', '1L', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(44024, 'ROSE & WATER', NULL, '841074100606', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'IMAN', 134, 144, 833, 2, 1, 15000.00, 25000.00, 16500.00, NULL, NULL, '2000ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(44025, 'ADDIDAS AFTER SPORT', NULL, '3616303458904', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ADIDAS', 134, 144, 833, 2, 1, 11500.00, 15000.00, 13000.00, NULL, NULL, '400ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:35:35', NULL),
(44026, 'ADIDAS AROMATIC & CITRUS SCENT', NULL, '3616304693830', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ADIDAS', 134, 144, 833, 2, 2, 11500.00, 16000.00, 13500.00, NULL, NULL, '400ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:36:19', NULL),
(44027, 'NOURISHING COCOA', NULL, '6001374042669', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SATISKIN', 134, 144, 833, 2, 1, 12000.00, 17000.00, 13500.00, NULL, NULL, '1L', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:57', NULL),
(44028, 'STAY FRESH', NULL, '6001374065163', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SHOWET TO SHOWER', 134, 144, 833, 2, 1, 8500.00, 12000.00, 9500.00, NULL, '2028-08-31', '500ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-26 14:56:10', NULL),
(44029, 'STAY  FRESH POWDER', NULL, '6001374065125', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SHOWET TO SHOWER', 134, 144, 833, 2, 1, 8500.00, 12000.00, 9500.00, NULL, '2028-11-01', '500ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-06 12:59:01', NULL),
(44030, 'SEA MINERALS', NULL, '8690529011032', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DALAN', 134, 144, 833, 2, 1, 5000.00, 10000.00, 6500.00, NULL, '2028-03-01', '450ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44031, 'FRESH ALOE VERA', NULL, '8690529011056', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DALAN', 134, 144, 833, 2, 0, 5000.00, 10000.00, 6500.00, NULL, '2029-03-01', '450ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:28:44', NULL),
(44032, 'UMINA GOLDNOURISHING & SOOTHING', NULL, '659859113678', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LUMINA', 134, 144, 833, 2, 2, 9000.00, 15000.00, 10500.00, NULL, '2027-11-01', '900ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:18:45', NULL),
(44033, 'NOURISHING CARROT', NULL, '659859145358', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LUMINA', 134, 144, 833, 2, 1, 9000.00, 15000.00, 10500.00, NULL, '2027-11-01', '900ML', 'CARROT', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44034, 'SHEA BUTTER', NULL, '8631608223514', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VOI', 134, 144, 833, 2, 2, 10000.00, 15000.00, 11500.00, NULL, '2027-06-01', '750ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44035, 'VOI LAVENDER EXTRACT', NULL, '8681608223521', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VOI', 134, 144, 833, 2, 1, 10000.00, 15000.00, 11500.00, NULL, '2027-07-01', '750ML', 'PURLE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 13:34:49', NULL),
(44036, 'VIRGIN HAIR FERTILIZER 200G', NULL, '5296849392214', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VOI', 134, 144, 833, 2, 3, 1000.00, 15000.00, 11500.00, NULL, '2027-06-01', '750ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-06 08:42:19', NULL);
INSERT INTO `products` (`id`, `name`, `item_code`, `barcode`, `barcode_symbology`, `description`, `discount_type`, `discount_value`, `product_type`, `brand`, `category_id`, `subcategory_id`, `unit_id`, `min_quantity`, `quantity`, `purchase_price`, `selling_price`, `wholesale_price`, `invoice_number`, `expire_date`, `size`, `color`, `image`, `store_id`, `shop_id`, `admin_id`, `selling_type`, `sync_status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(44037, 'SEA SALT& PACIFIC KELP', NULL, '77043001776', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ST. IVES', 134, 144, 833, 2, 1, 13000.00, 20000.00, 14500.00, NULL, NULL, '650ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44038, 'COCONUT WATER& ORCHID', NULL, '77043002131', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ST. IVES', 134, 144, 833, 2, 0, 13000.00, 20000.00, 14500.00, NULL, NULL, '650ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-08 10:35:45', NULL),
(44039, 'MIK HONEY', NULL, '8692730510038', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'BELUX', 134, 144, 833, 2, 2, 8000.00, 12000.00, 9000.00, NULL, '2028-08-18', '600ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-25 15:13:48', NULL),
(44040, 'ROSE & ROSE', NULL, '8692730510984', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'BELUX', 134, 144, 833, 2, 1, 5000.00, 10000.00, 6500.00, NULL, NULL, '600ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44041, 'THE ONE FOR MEN', NULL, '86927330510267', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'BELUX', 134, 144, 833, 2, 1, 5000.00, 10000.00, 6500.00, NULL, '2028-03-01', '6000ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44042, 'ORCHID FLOWER', NULL, '8690937011716', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HOBBY', 134, 146, 833, 2, 1, 4000.00, 6000.00, 4500.00, NULL, '2028-10-01', '400ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44043, 'LOTUS FLOWER', NULL, '8690937011693', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HOBBY', 134, 146, 833, 2, 1, 4000.00, 6000.00, 4500.00, NULL, NULL, '400ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44044, 'ROSE', NULL, '8901162005174', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ODEN', 134, 144, 833, 2, 2, 12000.00, 16000.00, 13500.00, NULL, '2028-12-01', '1000ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44045, 'ZOAZOA', NULL, '6204000176091', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'GRACE', 134, 147, 833, 2, 4, 1166.00, 2000.00, 1700.00, NULL, '2029-01-01', '100G', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44046, 'DETTOL SKIN CARE175G', NULL, '6001106226046', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DETTOL', 134, 147, 833, 2, 10, 2250.00, 5000.00, 3000.00, NULL, '2027-04-01', '175G', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 14:43:13', NULL),
(44047, 'PAPAYA & HONEY', NULL, '8855753000034', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ASANTEE', 134, 147, 833, 2, 7, 2500.00, 3500.00, 2800.00, NULL, '2030-01-01', '125G', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 14:21:24', NULL),
(44048, 'DOVE PINK', NULL, '7501056349288', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 147, 833, 2, 7, 3388.00, 5000.00, 4000.00, NULL, NULL, '135G', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 14:06:51', NULL),
(44049, 'DETTOL JUNIORS BABY', NULL, '6161100950412', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DETTOL', 134, 147, 833, 2, 12, 1500.00, 5000.00, 3000.00, NULL, '2029-06-01', '100G', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 14:36:32', NULL),
(44050, 'VASELINE HEALTHY BRIGHT', NULL, '8886467036989', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 134, 147, 833, 2, 2, 1500.00, 3000.00, 1700.00, NULL, NULL, '75G', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 14:37:26', NULL),
(44051, 'MENA LEMON', NULL, '8859070622078', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MENA', 134, 147, 833, 2, 3, 3500.00, 5000.00, 4500.00, NULL, '2031-03-01', '150G', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 14:31:49', NULL),
(44052, 'BLACK SOAP', NULL, '6156000043821', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DUDU OSUN', 134, 147, 833, 2, 11, 4000.00, 6000.00, 5500.00, NULL, '2028-06-01', '150G', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 14:33:16', NULL),
(44053, 'PAWPAW', NULL, '6181100536522', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ANGEL COSMETIC', 134, 147, 833, 2, 3, 5000.00, 10000.00, 6500.00, NULL, '2028-02-01', '180G', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44054, 'DEEP CLEAN', NULL, '8718951697980', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PROTEX', 134, 147, 833, 2, 6, 3000.00, 5000.00, 4500.00, NULL, '2029-01-01', '175G', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-26 15:06:17', NULL),
(44055, 'PYARY', NULL, '8908000105010', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PYARY', 134, 147, 833, 2, 6, 2250.00, 3500.00, 2800.00, NULL, '2027-09-01', '75G', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-26 15:36:35', NULL),
(44056, 'KOJIC RICE MILK', NULL, '8859288001337', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NANO D-ne', 134, 147, 833, 2, 1, 3500.00, 7000.00, 4500.00, NULL, '2031-01-01', '160G', 'WHITE&GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-06 05:47:39', NULL),
(44057, 'PAPAYA KOJIC GLUTA', NULL, '8859288000897', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NANO D-ne', 134, 147, 833, 2, 2, 3500.00, 6000.00, 4500.00, NULL, '2030-06-01', '160G', 'WHITE&ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-05 15:34:10', NULL),
(44058, 'PAPAYA CARROT GLUTA', NULL, '8858831001190', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NANO D-ne', 134, 147, 833, 2, 3, 3500.00, 6000.00, 4500.00, NULL, '2028-04-01', '160G', 'BLACK& ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44059, 'HARLEENM MOISTURIZING SOAP 125GM', NULL, '6203051180125', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HARLEENM', 134, 147, 833, 2, 33, 5524.00, 10000.00, 7000.00, NULL, '2029-12-01', '125G', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 19:06:01', NULL),
(44060, 'CHANDNI WHITENING', NULL, '102196013021', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CHANDNI', 134, 147, 833, 2, 4, 3500.00, 5000.00, 4500.00, NULL, '2028-08-01', NULL, 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44061, 'TAMARIND', NULL, '8856680001019', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LEGANO', 124, 148, 833, 2, 0, 7000.00, 10000.00, 85000.00, NULL, '2027-01-01', '750ML', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-26 11:27:20', NULL),
(44062, 'TAMARIND& GOAT MILK', NULL, '885575300126', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ASANTEE', 134, 147, 833, 2, 3, 2334.00, 3500.00, 3000.00, NULL, '2030-04-01', '125G', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-26 11:19:19', NULL),
(44063, 'IMPERIAL LEATHER CLASSIC', NULL, '8850169047024', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CUSSONS', 134, 147, 833, 2, 2, 2166.00, 3500.00, 3000.00, NULL, '2028-02-01', '200G', 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44064, 'MINT EXTRACTS', NULL, '8901030024023', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PEARS', 134, 147, 833, 2, 3, 2883.00, 5000.00, 4000.00, NULL, NULL, '125G', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44065, 'PEARS LEMON FLOWER EXCTRACTS', NULL, '8901030005176', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PEARS', 134, 147, 833, 2, 5, 2883.00, 5000.00, 4000.00, NULL, NULL, '125G', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 14:32:16', NULL),
(44066, 'PEARS NATURAL OIL', NULL, '5017306008321', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PEARS', 134, 147, 833, 2, 4, 2883.00, 5000.00, 4000.00, NULL, NULL, '125G', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 14:22:35', NULL),
(44067, 'ARENA GOLD WHITE GKOW', NULL, '7451787508372', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ARENA GOLD', 134, 147, 833, 2, 1, 5000.00, 8000.00, 6500.00, NULL, '2028-01-01', NULL, 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 15:20:55', NULL),
(44068, 'ACNE SOAP', NULL, '8858854600783', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SKIN DOCTOR', 134, 147, 833, 2, 6, 2785.00, 5000.00, 3500.00, NULL, '2027-03-01', '90G', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 14:05:49', NULL),
(44069, 'KOPACABANA', NULL, '8853502010280', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ARGEVILLE', 134, 147, 833, 2, 5, 3700.00, 4500.00, 4000.00, NULL, '2028-11-01', '120G', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-26 16:02:41', NULL),
(44070, '7 MIRACLES', NULL, '6009697001455', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CHINIKA', 134, 147, 833, 2, 1, 1500.00, 3000.00, 2000.00, NULL, NULL, '80G', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44071, 'CARAMBOLA', NULL, '8853502009994', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ARGEVILLE', 134, 147, 833, 2, 8, 3700.00, 4500.00, 4000.00, NULL, '2028-11-01', '120G', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-19 14:32:25', NULL),
(44072, 'JOHNSONS BABY SOAP', NULL, '6001011832325', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'JOHNSON\'S', 134, 147, 833, 2, 3, 3166.00, 5000.00, 4000.00, NULL, '2028-12-01', '100G', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 14:33:58', NULL),
(44073, 'VASELINE SOY PROTEIN', NULL, '8886467036996', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 134, 147, 833, 2, 1, 1500.00, 3500.00, 3000.00, NULL, NULL, '75G', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 14:32:41', NULL),
(44074, 'HERBAL HYGIENE', NULL, '6001106123864', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DETTOL', 134, 147, 833, 2, 1, 2238.00, 5000.00, 4000.00, NULL, '2027-11-01', '175G', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 18:54:33', NULL),
(44075, 'ORIGINAL', NULL, '67238891190', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 147, 833, 2, 5, 3500.00, 5000.00, 4500.00, NULL, '2028-03-01', '135G', 'WHITE& BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-26 11:19:19', NULL),
(44076, 'BAMBOO CHARCOAL SOAp', NULL, '6972312460800', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'WIX', 134, 147, 833, 2, 5, 3500.00, 7000.00, 6000.00, NULL, '2029-02-01', '100G', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 14:12:43', NULL),
(44077, 'TETMOSOL', NULL, '8904026637313', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PIRAMAL', 134, 147, 833, 2, 5, 1834.00, 4000.00, 2500.00, NULL, '2030-06-01', '100G', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-01 14:46:48', NULL),
(44078, 'RHOME', NULL, '8850560003100', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RHOME', 134, 147, 833, 2, 0, 3500.00, 5000.00, 4000.00, NULL, '2030-10-01', '150G', 'PICH', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-28 12:14:02', NULL),
(44079, 'FLORAE', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FLORAE', 134, 147, 833, 2, 2, 7000.00, 10000.00, 8500.00, NULL, NULL, '120G', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44080, 'SKIN DR WHITENING SCRUB', NULL, '8052086408142', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SKIN DOCTOR', 124, 148, 833, 2, 6, 8000.00, 12000.00, 9000.00, NULL, '2030-04-01', '500ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 15:18:00', NULL),
(44081, 'APRICOT SCRUB', NULL, '6001374039201', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CLERE', 124, 148, 833, 2, 5, 8000.00, 12000.00, 9500.00, NULL, '2028-06-01', '500ML', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44082, 'FACE AND BODY SCRUB', NULL, '644216726790', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SKIN DOCTOR', 124, 148, 833, 2, 1, 13000.00, 17000.00, 14500.00, NULL, '2028-11-01', '1000ML', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44083, 'HONEY AND COLLAGEN', NULL, '8858741900699', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ASANTEE', 149, 150, 833, 2, 1, 7000.00, 10000.00, 85000.00, NULL, '2028-05-01', '700ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44084, 'HARLEENM FOARMING SCRUB 250GM', NULL, '6203051180149', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HARLEENM', 124, 148, 833, 2, 7, 9500.00, 15000.00, 11000.00, NULL, '2027-01-01', '250G', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 08:34:12', NULL),
(44085, 'DOUBLE DOSE ULTRA MOLATO SOAP', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOUBLE DOSE', 124, 151, 833, 2, 1, 25000.00, 35000.00, 26500.00, NULL, '2028-07-01', '500G', 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 15:16:50', NULL),
(44086, 'EXFOLIATING BODY POLISH', NULL, '11111016958', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 149, 150, 833, 2, 1, 20000.00, 25000.00, 21500.00, NULL, NULL, '298G', 'YELLOW & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44087, 'GLOBAL MAN', NULL, '6152000302333', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CREATIONS AROMAT', 134, 152, 833, 2, 2, 7500.00, 10000.00, 9500.00, NULL, '2030-06-01', '100ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44088, 'LAMSAT HARIR', NULL, '6300020152982', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ARABIYAT', 134, 152, 833, 2, 1, 4500.00, 7000.00, 6500.00, NULL, '2030-01-01', '200ML', 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44089, 'EMOTION POUR HOMME', NULL, '614514060087', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RASASI', 134, 152, 833, 2, 1, 5500.00, 7000.00, 6500.00, NULL, '2027-02-01', '200ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44090, 'ROYALE BLUE', NULL, '61451413503', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RASASI', 134, 153, 833, 2, 3, 20000.00, 40000.00, 23000.00, NULL, '2030-09-01', '100ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44091, 'CHASTITY', NULL, '614514060049', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RASASI', 134, 152, 833, 2, 5, 5500.00, 7000.00, 6500.00, NULL, '2027-05-01', '200ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44092, 'RELATION', NULL, '614514060308', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RASASI', 134, 152, 833, 2, 1, 5500.00, 7000.00, 6500.00, NULL, '2028-05-01', '200ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44093, 'BLUE FOR MEN', NULL, '614514060025', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RASASI', 134, 152, 833, 2, 2, 5500.00, 7000.00, 6500.00, NULL, '2030-04-01', '200ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44094, 'ADORABLE POUR HOMME', NULL, '614514060278', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RASASI', 134, 152, 833, 2, 1, 5500.00, 7000.00, 6500.00, NULL, '2027-05-01', '200ML', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44095, 'SMART BLACK & GOLD', NULL, '698724139269', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SMART COLLECTION', 134, 152, 833, 2, 2, 4000.00, 7000.00, 5500.00, NULL, NULL, '200ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44096, 'ENCRYPT', NULL, '6291108325148', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 152, 833, 2, 2, 4000.00, 7000.00, 5500.00, NULL, '2027-08-01', '200ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 12:01:10', NULL),
(44097, 'DREAMZ', NULL, '6291100177417', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CHRIS ADAMS', 134, 152, 833, 2, 3, 4000.00, 7000.00, 5500.00, NULL, '2028-08-01', '200ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 11:58:43', NULL),
(44098, 'MARYAM', NULL, '1234567890001', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MARYAM', 134, 153, 833, 2, 1, 2000.00, 4500.00, 3500.00, NULL, '2028-08-01', '6ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44099, 'NASAEM', NULL, '6291100176151', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NABEER', 134, 152, 833, 2, 0, 7000.00, 9000.00, 8500.00, NULL, '2028-09-01', '150ML', 'MAROON', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-23 06:42:19', NULL),
(44100, 'NABEER', NULL, '6291100179077', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NABEER', 134, 152, 833, 2, 5, 7000.00, 9000.00, 8500.00, NULL, '2028-08-01', '150ML', 'PITCH', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44101, 'BONANZA COOL', NULL, '6991104352055', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'BONANZA', 134, 152, 833, 2, 2, 5000.00, 7000.00, 6500.00, NULL, '2027-10-01', '200ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 12:17:27', NULL),
(44102, 'BONANZA DARE', NULL, '9691104352068', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'BONANZA', 134, 152, 833, 2, 1, 4500.00, 7000.00, 5500.00, NULL, '2027-10-01', '200ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 12:15:53', NULL),
(44103, 'LEGEND', NULL, '6291108322840', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'INVICTO', 134, 152, 833, 2, 1, 4500.00, 7000.00, 5500.00, NULL, '2027-09-01', '200ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44104, 'INTENSE', NULL, '6291108323359', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'INVICTO', 134, 152, 833, 2, 0, 4000.00, 7000.00, 5500.00, NULL, '2027-08-01', '200ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-28 13:39:10', NULL),
(44105, 'FIERO  BLEU MAN', NULL, '629110832120', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 152, 833, 2, 0, 4000.00, 7000.00, 5500.00, NULL, '2028-10-01', '200ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-03 07:17:22', NULL),
(44106, 'ACTIVE MAN', NULL, '6291100171255', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CHRIS ADAMS', 134, 152, 833, 2, 3, 4000.00, 7000.00, 5500.00, NULL, '2027-12-01', '200ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44107, 'MAYAR', NULL, '6291108732496', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 1, 42000.00, 50000.00, 45000.00, NULL, '2029-06-01', '100ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44108, 'MOUSUF', NULL, '6290362344513', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 1, 22000.00, 35000.00, 25000.00, NULL, '2030-05-01', '100ML', 'KAKI', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44109, 'MOUSUF WARDI', NULL, '6290362344582', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ARD AL ZAAFARAN', 134, 152, 833, 2, 3, 4500.00, 7000.00, 5500.00, NULL, '2030-01-01', '200ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44110, 'INTENSE MAN', NULL, '6291106484847', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 152, 833, 2, 1, 4500.00, 7000.00, 5500.00, NULL, '2027-08-01', '200ML', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44111, 'MONACO', NULL, '6291103664907', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'EMPER', 134, 153, 833, 2, 3, 20000.00, 35000.00, 2300.00, NULL, '2029-03-01', '100ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44112, 'ACTIVE WOMAN', NULL, '6291100171323', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CHRIS ADAMS', 134, 152, 833, 2, 2, 4333.00, 7000.00, 5500.00, NULL, '2029-03-01', '200ML', 'PURLE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44113, 'OPHYLIA', NULL, '6291106488210', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 152, 833, 2, 1, 4500.00, 7000.00, 5500.00, NULL, '2028-01-01', '200ML', 'PITCH', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44114, 'AMEER AL OUD', NULL, '6291108320143', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 20000.00, 40000.00, 23000.00, NULL, '2027-12-01', '80ML', 'PITCH &BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44115, 'REBELLION', NULL, '6291100172733', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CHRIS ADAMS', 134, 152, 833, 2, 2, 4000.00, 7000.00, 5500.00, NULL, '2027-02-01', '200ML', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-28 12:00:37', NULL),
(44116, 'LA VIDA ES BELLA', NULL, '6291106483901', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 152, 833, 2, 6, 4500.00, 7000.00, 5500.00, NULL, '2030-04-01', '200ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44117, 'BARACKART ROUGE 540', NULL, '6246717622560', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PENDORA SCENTS', 134, 152, 833, 2, 5, 4500.00, 7000.00, 5500.00, NULL, '2029-02-01', '200ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44118, 'BARAKKAT ROUGE 540', NULL, '6291108326428', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 0, 20000.00, 45000.00, 23000.00, NULL, '2030-11-01', '100ML', 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-28 15:50:59', NULL),
(44119, 'FW LUOMO', NULL, '6291108322819', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 152, 833, 2, 2, 4000.00, 7000.00, 5500.00, NULL, '2027-05-01', '200ML', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44120, 'BUSHRA', NULL, '6295253028985', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AL NASEEM', 134, 152, 833, 2, 2, 5000.00, 7000.00, 6500.00, NULL, '2028-11-01', '200ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44121, 'EXPLORE', NULL, '8745879256814', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HOUSE OF SMART', 134, 152, 833, 2, 1, 4500.00, 7000.00, 6500.00, NULL, '2027-06-01', '200ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44122, 'DOLBY SPORT', NULL, '6291100178933', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CHRIS ADAMS', 134, 152, 833, 2, 1, 4500.00, 7000.00, 5500.00, NULL, '2029-10-01', '200ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44123, 'DOLBY', NULL, '6291100171262', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CHRIS ADAMS', 134, 152, 833, 2, 6, 4500.00, 7000.00, 5500.00, NULL, '2030-05-01', '200ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 12:18:10', NULL),
(44124, 'PURE BLACK', NULL, '5414666002288', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CREATION LAMIS', 134, 153, 833, 2, 3, 15000.00, 20000.00, 18000.00, NULL, '2028-08-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44125, 'EVERY ONE 200ml', NULL, '5414666008839', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CREATION LAMIS', 134, 152, 833, 2, 1, 4500.00, 7000.00, 5500.00, NULL, '2029-03-01', '200ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 12:13:43', NULL),
(44126, 'ACCELERATE 175ml', NULL, '8992832602908', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'BELLAGIO', 134, 152, 833, 2, 5, 8000.00, 10000.00, 9500.00, NULL, '2029-03-01', '175ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 12:13:20', NULL),
(44127, 'STAMINA', NULL, '8992832602892', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'BELLAGIO', 134, 152, 833, 2, 4, 8000.00, 10000.00, 9500.00, NULL, '2028-01-01', '175ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-06 07:06:18', NULL),
(44128, 'RAVE CULTURE 175ml', NULL, '8992832602922', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'BELLAGIO', 134, 152, 833, 2, 5, 8000.00, 10000.00, 9500.00, NULL, '2029-03-01', '175ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-09 12:12:27', NULL),
(44129, 'FOGG EXTREME', NULL, '8904238301941', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VINI COSMETICS', 134, 152, 833, 2, 4, 8000.00, 12000.00, 9500.00, NULL, '2030-10-01', '150ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-20 14:33:31', NULL),
(44130, 'FOGG ABSOLUTE', NULL, '8904238301934', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VINI COSMETICS', 134, 152, 833, 2, 0, 8000.00, 12000.00, 9500.00, NULL, '2029-05-01', '150ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 10:49:58', NULL),
(44131, 'SOLITUDE', NULL, '6246717621358', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PENDORA SCENTS', 134, 152, 833, 2, 1, 4500.00, 7000.00, 5500.00, NULL, '2028-01-01', '200ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-12-04 14:51:50', NULL),
(44132, 'LUSH CHERRY', NULL, '6291108325131', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 152, 833, 2, 2, 4500.00, 7000.00, 5500.00, NULL, '2028-01-01', '200ML', 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:47', '2026-11-11 08:34:58', NULL),
(44133, 'MAAHIR 200ml', NULL, '6291108734896', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 152, 833, 2, 1, 4500.00, 7000.00, 5500.00, NULL, '2029-04-01', '200ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:07:55', NULL),
(44134, 'BADEE AL OUD', NULL, '6291107458328', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 3, 45000.00, 80000.00, 50000.00, NULL, '2029-03-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44135, 'BRAVO', NULL, '698724139122', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 152, 833, 2, 2, 4375.00, 7000.00, 5500.00, NULL, '2028-03-01', '200ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:04:25', NULL),
(44136, 'RAMZ LATTAFA', NULL, '6291106066715', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 2, 25000.00, 45000.00, 28000.00, NULL, '2029-09-01', '100ML', 'BROWN&GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44137, 'CATWALK', NULL, '6291108520277', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LE CHAMEAU', 134, 152, 833, 2, 2, 5000.00, 7000.00, 6500.00, NULL, '2030-08-01', '200ML', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44138, 'ICE CHILL', NULL, '6001087379267', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AXE', 134, 152, 833, 2, 1, 5000.00, 7000.00, 6500.00, NULL, '2027-03-01', '150ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-28 09:42:47', NULL),
(44139, 'FIGHTING TEMPTATION', NULL, '614514120019', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RASASI', 134, 153, 833, 2, 2, 20000.00, 35000.00, 23000.00, NULL, '2028-09-01', '100ML', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 11:11:03', NULL),
(44140, 'ONIRO', NULL, '6291108321713', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 152, 833, 2, 2, 6000.00, 10000.00, 7500.00, NULL, '2027-04-01', '250ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:19:03', NULL),
(44141, 'JAVA MAN', NULL, '6203044720277', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CREATIONS AROMAT', 134, 152, 833, 2, 6, 6000.00, 10000.00, 7500.00, NULL, '2027-06-01', '100ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:28:52', NULL),
(44142, 'THE DREAM FORVER FAR AWAY', NULL, '6156000085173', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'THE DREAM', 134, 152, 833, 2, 2, 6000.00, 10000.00, 7500.00, NULL, '2027-07-01', '100ML', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:20:11', NULL),
(44143, 'NEBRAS', NULL, '6291108738276', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 4, 60000.00, 120000.00, 65000.00, NULL, '2029-07-01', '100ML', 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44144, 'KHAMRAH', NULL, '6291108737194', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 2, 55000.00, 110000.00, 60000.00, NULL, '2029-07-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44145, 'BADEE ALOUD AMETHYST', NULL, '6291108733875', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 1, 45000.00, 80000.00, 50000.00, NULL, '2029-03-01', '100ML', 'PURLE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44146, 'BINT HOORAN', NULL, '6423080608517', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ARD AL ZAAFARAN', 134, 153, 833, 2, 2, 25000.00, 60000.00, 30000.00, NULL, '2029-05-01', '100ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44147, 'QISSA DELICIOUS', NULL, '6298463856423', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PARIS CORNER', 134, 153, 833, 2, 1, 40000.00, 75000.00, 50000.00, NULL, '2029-07-01', '100ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44148, 'ASAD BLACK', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 3, 40000.00, 75000.00, 45000.00, NULL, '2030-03-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 11:19:28', NULL),
(44149, 'THE KING CROWN', NULL, '6295199790366', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'TAJ AL MALIK', 134, 153, 833, 2, 1, 28000.00, 40000.00, 31000.00, NULL, '2029-10-01', '100ML', 'BACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44150, 'EXOTIC PARADISE', NULL, '6290171074014', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RUE BROCA', 134, 153, 833, 2, 1, 35000.00, 55000.00, 38000.00, NULL, '2029-10-01', '100ML', 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44151, 'JUST ASWAD BLACK', NULL, '6290360375861', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 20000.00, 40000.00, 23000.00, NULL, '2029-07-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 11:27:30', NULL),
(44152, 'JUST WARDI PINK', NULL, '6290360375878', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 2, 25000.00, 40000.00, 28000.00, NULL, '2029-06-01', '100ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 11:27:01', NULL),
(44153, 'HAYAATI', NULL, '6291107450193', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 2, 20000.00, 45000.00, 23000.00, NULL, '2030-05-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44154, 'HAYAATI BEAU', NULL, '6290360375342', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 20000.00, 45000.00, 23000.00, NULL, '2029-08-01', '100ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44155, 'NOBLE POUR HOMME RED', NULL, '6290360372914', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 23000.00, 40000.00, 26000.00, NULL, '2029-08-01', '100ML', 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44156, 'NOW WOMEN', NULL, '6290360593685', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RAVE', 134, 153, 833, 2, 1, 35000.00, 55000.00, 38000.00, NULL, '2030-04-01', '100ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44157, 'EXTREMELY UNIQUE PISTA', NULL, '6290360376066', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 2, 20000.00, 40000.00, 23000.00, NULL, '2030-01-01', '100ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44158, 'EXTREMELY UNIQUE', NULL, '6291108320044', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 3, 20000.00, 40000.00, 23000.00, NULL, '2030-01-01', '100ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44159, 'ROSE SEDUCTION OBSESSION', NULL, '6297708389368', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 20000.00, 40000.00, 23000.00, NULL, '2030-01-01', '100ML', 'PURLE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 11:17:15', NULL),
(44160, 'ROSE SEDUCTION', NULL, '6291106488104', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 20000.00, 40000.00, 23000.00, NULL, '2030-01-01', '100ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 11:16:52', NULL),
(44161, 'SCANDANT BELLE WOMEN', NULL, '6291108322161', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 20000.00, 40000.00, 23000.00, NULL, '2029-01-01', '100ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 11:15:51', NULL),
(44162, 'KRONOS', NULL, '6291108326206', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 3, 20000.00, 40000.00, 23000.00, NULL, '2029-01-01', '100ML', 'DARK BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44163, 'ANLIMETED QAED AL FURSAN', NULL, '6291108739020', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 1, 25000.00, 55000.00, 28000.00, NULL, '2028-12-01', '90ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44164, 'QAED AL FURSAN', NULL, '6291107455365', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 2, 25000.00, 55000.00, 28000.00, NULL, '2029-09-01', '90ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44165, 'OUD 24 HOURS', NULL, '6423080594773', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ARD AL ZAAFARAN', 134, 153, 833, 2, 1, 22000.00, 55000.00, 25000.00, NULL, '2028-07-01', '100ML', 'GOLD & BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44166, 'LA VITA BELLA', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MAISON ALHAMBRA', 134, 153, 833, 2, 1, 20000.00, 45000.00, 23000.00, NULL, '2028-12-01', '100ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 11:21:56', NULL),
(44167, 'G. BLACK INTENSE OVERDOSE', NULL, '8434266234565', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PARIS CORNER', 134, 153, 833, 2, 1, 22000.00, 35000.00, 25000.00, NULL, '2029-08-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44168, 'RAMZE SILVER', NULL, '6936664359489', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 2, 30000.00, 45000.00, 33000.00, NULL, '2031-03-01', '100ML', 'BLACK & SILVER', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44169, 'DESSERT SULTAN', NULL, '6435074242713', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ARD AL ZAAFARAN', 134, 153, 833, 2, 4, 24500.00, 45000.00, 26500.00, NULL, '2029-08-01', '100ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44170, 'SUAVE', NULL, '6291106486315', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 2, 22000.00, 40000.00, 25000.00, NULL, '2029-11-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44171, 'IAM THE KING', NULL, '6266515361799', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ARD AL ZAAFARAN', 134, 153, 833, 2, 2, 25000.00, 45000.00, 28000.00, NULL, '2027-06-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44172, 'PROUD OF YOU AMBER', NULL, '6290360377117', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 20000.00, 45000.00, 23000.00, NULL, '2030-04-01', '100ML', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44173, 'DOLORES', NULL, '6291106484656', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 20000.00, 40000.00, 23000.00, NULL, '2029-09-01', '100ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44174, 'MAJESTIC KURT', NULL, '6291109844914', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LE FALCONE', 134, 153, 833, 2, 2, 25000.00, 35000.00, 28000.00, NULL, NULL, '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44175, 'MAJESTIC', NULL, '6291107920320', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LE FALCONE', 134, 153, 833, 2, 2, 25000.00, 35000.00, 28000.00, NULL, NULL, '100ML', 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44176, 'CLUB DE NUIT', NULL, '6085010044712', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'STERLING', 134, 153, 833, 2, 3, 100000.00, 170000.00, 103000.00, NULL, '2031-01-01', '105ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-06 12:56:10', NULL),
(44177, 'HARRIER', NULL, '6298633302125', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PENDORA SCENTS', 134, 153, 833, 2, 2, 22000.00, 45000.00, 25000.00, NULL, '2029-06-01', '100ML', 'BLACK & GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 11:08:23', NULL),
(44178, 'SULTAN AL SHABAB', NULL, '6290362343141', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ARD AL ZAAFARAN', 134, 153, 833, 2, 2, 23000.00, 40000.00, 26000.00, NULL, '2029-08-01', '100ML', 'BLACK & SILVER', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44179, 'CRAFT ORO', NULL, '6291107453859', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 0, 30000.00, 65000.00, 33000.00, NULL, '2029-07-01', '100ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-30 05:07:26', NULL),
(44180, 'CRAFT NOIRE', NULL, '6291107453842', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 1, 3000.00, 65000.00, 33000.00, NULL, '2029-06-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 05:26:01', NULL),
(44181, 'TASKEEN CARAMEL CASCADE', NULL, '6292021552253', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PARIS CORNER', 134, 153, 833, 2, 2, 35000.00, 50000.00, 38000.00, NULL, '2029-12-01', '100ML', 'PITCH', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-08 12:39:43', NULL),
(44182, 'SAUVAGE LA DIOR', NULL, '3363804861657', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PARIS FRAGRANCE', 134, 153, 833, 2, 3, 20000.00, 45000.00, 23000.00, NULL, '2030-05-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44183, 'BARCODE AUTOGRAPH', NULL, '629814198749', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PARIS CORNER', 134, 153, 833, 2, 3, 22000.00, 40000.00, 25000.00, NULL, '2030-07-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44184, 'MY WAY', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'GIORGIO ARMANI', 134, 153, 833, 2, 2, 13000.00, 35000.00, 16000.00, NULL, '2028-09-01', '90ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44185, 'BARCODE SIGNATURE', NULL, '3037266238035', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PARIS CORNER', 134, 153, 833, 2, 0, 22000.00, 40000.00, 25000.00, NULL, '2030-11-01', '100ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-28 12:14:02', NULL),
(44186, 'BOSS ORANGE', NULL, '6152457053419', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SMART COLLECTION', 134, 153, 833, 2, 1, 11000.00, 30000.00, 13000.00, NULL, '2029-10-01', '100ML', 'BROWN & ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44187, 'PRIDE POUR HOMME', NULL, '6290171010166', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RUE BROCA', 134, 153, 833, 2, 3, 35000.00, 65000.00, 38000.00, NULL, '2030-02-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44188, 'GIORGIO PINK', NULL, '6291108325575', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 0, 23000.00, 40000.00, 26000.00, NULL, '2029-04-01', '100ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 10:33:58', NULL),
(44189, 'OLFACTORY', NULL, '6290360376059', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 2, 23000.00, 40000.00, 26000.00, NULL, '2029-05-01', '100ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44190, 'HUNTED BY NIGHT', NULL, '6290360375571', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 20000.00, 40000.00, 23000.00, NULL, '2030-02-01', '100ML', 'GOLD & BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44191, 'HUNTED AZZURE', NULL, '6291108326398', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 20000.00, 40000.00, 23000.00, NULL, '2030-01-01', '100ML', 'GRAY & GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44192, 'MILANO EMPRESS', NULL, '6423080725948', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PENDORA SCENTS', 134, 153, 833, 2, 1, 22000.00, 40000.00, 25000.00, NULL, '2029-07-01', '100ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44193, 'MY SOULMATE', NULL, '6291106482737', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 21000.00, 40000.00, 24000.00, NULL, '2030-06-01', '100ML', 'PITCH', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-26 16:12:01', NULL),
(44194, 'UR WAY INTENSE', NULL, '6290360371283', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 23000.00, 40000.00, 26000.00, NULL, '2029-02-01', '100ML', 'PITCH', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44195, 'LAUNO', NULL, '6290360370170', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 20000.00, 35000.00, 23000.00, NULL, '2029-07-01', '100ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44196, 'MARQUIS', NULL, '3700082500067', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'REMY MAQUIS', 134, 153, 833, 2, 1, 20000.00, 50000.00, 23000.00, NULL, NULL, '100ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44197, 'ICON POUR HOMME', NULL, '6291106486421', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 20000.00, 40000.00, 23000.00, NULL, '2029-02-01', '100ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44198, 'VERSUS OCEAN BLEU', NULL, '6291108324509', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 0, 20000.00, 40000.00, 23000.00, NULL, '2028-07-01', '100ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-26 11:08:33', NULL),
(44199, 'CANALE DI BLUE', NULL, '6291108321492', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 19000.00, 40000.00, 21000.00, NULL, '2028-01-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44200, 'LORIGINE VALIANCE', NULL, '6291106485790', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 2, 21500.00, 40000.00, 24000.00, NULL, '2029-05-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44201, 'YARA', NULL, '6291108730515', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 0, 35000.00, 50000.00, 38000.00, NULL, '2029-07-01', '100ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-01 15:40:03', NULL),
(44202, 'PROHIBIT', NULL, '6291108324981', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 20000.00, 38000.00, 23000.00, NULL, '2027-07-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44203, 'ISSEY MIYAKE', NULL, '6291207008669', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SMART COLLECTION', 134, 153, 833, 2, 3, 12000.00, 30000.00, 15000.00, NULL, '2029-01-01', '100ML', 'GRAY & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44204, 'MAS MAX MAN', NULL, '3760048650052', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PARIS DELICE', 134, 153, 833, 2, 2, 28000.00, 40000.00, 31000.00, NULL, '2028-05-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44205, 'WILD ON WOOD', NULL, '614514238011', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RASASI', 134, 153, 833, 2, 2, 22000.00, 50000.00, 25000.00, NULL, '2027-08-01', '60ml', 'SILVER', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44206, 'DARK FEVER', NULL, '5414666010054', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CREATION LAMIS', 134, 153, 833, 2, 2, 13000.00, 25000.00, 16000.00, NULL, '2027-06-01', '100ML', 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 10:04:58', NULL),
(44207, 'PACO RABANNE 1 MILLION', NULL, '3349666007921', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PUIG FRANCE', 134, 153, 833, 2, 1, 12000.00, 25000.00, 16000.00, NULL, NULL, '1OOM', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44208, 'JOHN GUSTAV HOMME', NULL, '6291108325636', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 19000.00, 30000.00, 22000.00, NULL, '2027-03-01', '100ML', 'BLACK & BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44209, 'CASABLANCA BLACK', NULL, '8992832113015', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRISKILA', 134, 153, 833, 2, 1, 6000.00, 10000.00, 9000.00, NULL, '2028-06-01', '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 11:39:54', NULL),
(44210, 'LE FLEUR NARCOTIQUE', NULL, '6291106485530', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 19000.00, 25000.00, 21000.00, NULL, '2027-03-01', '100ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44211, 'PACO RABANNE', NULL, '3349668515660', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'INVICTUS', 134, 153, 833, 2, 1, 12000.00, 25000.00, 15000.00, NULL, '2028-09-01', '100ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 11:23:11', '2026-12-09 11:23:11'),
(44212, 'NETWORK', NULL, '37361002008', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LOMAN PARIS', 134, 153, 833, 2, 1, 15000.00, 25000.00, 18000.00, NULL, NULL, '100ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44213, 'CREED AVENTUS', NULL, '3508441104662', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 12000.00, 25000.00, 15000.00, NULL, NULL, '100ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44214, 'M2 WOMAN', NULL, '3700082500227', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'REMY MAQUIS', 134, 153, 833, 2, 1, 20000.00, 25000.00, 23000.00, NULL, NULL, '100ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44215, 'DIRHAM', NULL, '6294355452612', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ARD AL ZAAFARAN', 134, 153, 833, 2, 1, 20000.00, 28000.00, 23000.00, NULL, NULL, '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44216, 'CLASSIC POUR HOMME', NULL, '6291100178766', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CHRIS ADAMS', 134, 153, 833, 2, 2, 14500.00, 25000.00, 19000.00, NULL, '2028-01-01', '100ML', 'KAKI', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44217, 'BLACK ORCHID', NULL, '888066000079', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'TOM FORD', 134, 153, 833, 2, 1, 12000.00, 25000.00, 15000.00, NULL, NULL, '100ML', 'GOLD & BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44218, 'FABERGE BRUT', NULL, '7073002360', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'EAU DE TOILETTE', 134, 153, 833, 2, 0, 15000.00, 25000.00, 18000.00, NULL, NULL, '100ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-28 14:23:24', NULL),
(44219, 'BONDACE', NULL, '025929213423', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'EAU DE TOILETTE', 134, 153, 833, 2, 4, 12000.00, 18000.00, 15000.00, NULL, NULL, '50ML', 'BLACK RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:22:57', NULL),
(44220, 'MAXWELL WOMEN', NULL, '3365550025796', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 12000.00, 25000.00, 15000.00, NULL, NULL, '100ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44221, 'OUD MOOD', NULL, '6423080607268', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ARD AL ZAAFARAN', 134, 153, 833, 2, 1, 5000.00, 7000.00, 6500.00, NULL, NULL, '50ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44222, 'LORD', NULL, '6281110003097', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AL REEHAB', 134, 153, 833, 2, 1, 5000.00, 7000.00, 6500.00, NULL, '2029-02-01', '50ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL);
INSERT INTO `products` (`id`, `name`, `item_code`, `barcode`, `barcode_symbology`, `description`, `discount_type`, `discount_value`, `product_type`, `brand`, `category_id`, `subcategory_id`, `unit_id`, `min_quantity`, `quantity`, `purchase_price`, `selling_price`, `wholesale_price`, `invoice_number`, `expire_date`, `size`, `color`, `image`, `store_id`, `shop_id`, `admin_id`, `selling_type`, `sync_status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(44223, 'U2 MAN', NULL, '6291110016119', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AL REEHAB', 134, 153, 833, 2, 0, 5000.00, 7000.00, 6500.00, NULL, '2030-03-01', '50ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-01 16:28:59', NULL),
(44224, 'SUPER MAN', NULL, '6291110004703', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AL REEHAB', 134, 153, 833, 2, 2, 5000.00, 7000.00, 6500.00, NULL, '2029-03-01', '50ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44225, 'SILVER', NULL, '6291110003539', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AL REEHAB', 134, 153, 833, 2, 1, 5000.00, 7000.00, 6500.00, NULL, '2027-04-01', '50ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44226, 'ABEER', NULL, '8901360564121', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MALAKI', 134, 153, 833, 2, 1, 4000.00, 6000.00, 5500.00, NULL, '2027-02-01', '50ML', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44227, 'SHAIKHAH', NULL, '6291110004086', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AL REEHAB', 134, 153, 833, 2, 1, 2000.00, 4500.00, 3500.00, NULL, NULL, '6ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44228, 'AROOSAH', NULL, '6291110004222', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AL REEHAB', 134, 153, 833, 2, 1, 2000.00, 4500.00, 3500.00, NULL, NULL, '6ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44229, 'MALIKAT AL ARAB', NULL, '8439627636606', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AL FAKHR', 134, 153, 833, 2, 1, 5000.00, 7000.00, 6500.00, NULL, '2029-09-01', '50ML', 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44230, 'PINK FAME', NULL, '6290360371061', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 1, 20000.00, 35000.00, 23000.00, NULL, '2029-02-01', '80ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44231, 'AMBITION SET', NULL, '614514640029', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RASASI', 134, 153, 833, 2, 3, 40000.00, 50000.00, 43000.00, NULL, '2027-06-01', '70ML', 'BROWN & SILVER', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:21:17', NULL),
(44232, 'UDV FOR MEN', NULL, '3326240045470', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ULRIC DE VARENS', 134, 153, 833, 2, 1, 23000.00, 40000.00, 26000.00, NULL, NULL, '200ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 11:32:59', NULL),
(44233, 'AJWAA', NULL, '6290360592176', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 1, 75000.00, 110000.00, 78000.00, NULL, '2029-06-01', '100ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 11:35:03', NULL),
(44234, 'ROYAL MIRAGE', NULL, '502010505013', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ROYAL MIRAGE', 134, 153, 833, 2, 2, 24000.00, 35000.00, 27000.00, NULL, '2029-01-01', '150ML', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-26 14:56:10', NULL),
(44235, 'AMANI', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NASEEM', 134, 153, 833, 2, 3, 12000.00, 15000.00, 15000.00, NULL, NULL, '100ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44236, 'FEELING', NULL, '614514122013', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RASASI', 134, 153, 833, 2, 1, 20000.00, 30000.00, 23000.00, NULL, NULL, '60ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 10:15:34', NULL),
(44237, 'TOOL BOX', NULL, '6291103666895', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'EMPER', 134, 153, 833, 2, 1, 30000.00, 42000.00, 33000.00, NULL, NULL, '80%VOL', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44238, 'SHALIS MAN BLUE', NULL, '3700082500401', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'REMY MAQUIS', 134, 153, 833, 2, 2, 30000.00, 40000.00, 33000.00, NULL, '2029-06-01', '80%VOL', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 11:36:01', NULL),
(44239, 'PARONAMA', NULL, '6291103669131', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRIVE', 134, 154, 833, 2, 1, 7250.00, 10000.00, 8500.00, NULL, '2028-08-01', '250ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 13:24:35', NULL),
(44240, 'FLOWE BUNCH', NULL, '6291108523155', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRIVE', 134, 154, 833, 2, 1, 6000.00, 12000.00, 7500.00, NULL, '2029-08-01', '250ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44241, 'THURSDAY BODY MIST', NULL, '5060315053264', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MY DEAR BODY', 134, 154, 833, 2, 1, 6875.00, 10000.00, 7500.00, NULL, '2027-07-01', '250ML', 'WHITE & GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44242, 'HUNTER POUR HOMME', NULL, '6291108520871', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRIVE', 134, 154, 833, 2, 3, 7000.00, 10000.00, 8500.00, NULL, '2028-08-01', '250ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44243, 'MODA POUR FEMME', NULL, '6291103669124', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRIVE', 134, 154, 833, 2, 2, 7000.00, 10000.00, 8500.00, NULL, '2029-08-01', '250ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44244, 'CORAL POUR FEMME', NULL, '6291103669155', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRIVE', 134, 154, 833, 2, 2, 7000.00, 10000.00, 8500.00, NULL, '2029-08-01', '250ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-30 16:05:24', NULL),
(44245, 'ETHOS POUR HOMMIE', NULL, '6291108520888', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRIVE', 134, 154, 833, 2, 4, 7000.00, 10000.00, 8500.00, NULL, '2029-08-01', '250ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 11:54:40', NULL),
(44246, 'OLYMPUS BLOSSOM', NULL, '6291108523131', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRIVE', 134, 154, 833, 2, 3, 7000.00, 12000.00, 9000.00, NULL, '2029-08-01', '250ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44247, 'TRUE FLOWER B.G', NULL, '6291108523049', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRIVE', 134, 154, 833, 3, 3, 7000.00, 10000.00, 8500.00, NULL, '2028-08-01', '250ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44248, 'SUNDAY BODY MIST', NULL, '5060315053295', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DEAR BODY', 134, 154, 833, 2, 0, 6875.00, 10000.00, 8500.00, NULL, '2027-09-01', '250ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-03 04:20:34', NULL),
(44249, 'KISS OF LOVE CLASSIC', NULL, '6203044720055', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'JAVA SERIES', 134, 154, 833, 2, 1, 9000.00, 10000.00, 9500.00, NULL, '2029-04-01', '250ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44250, 'BORDEUX POUR FEMME', NULL, '6291103669148', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRIVE', 134, 154, 833, 2, 0, 7500.00, 10000.00, 8500.00, NULL, '2029-08-01', '250ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-05 15:34:10', NULL),
(44251, 'KISS OF LOVE', NULL, '6203044720031', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'JAVA SERIES', 134, 154, 833, 2, 1, 9000.00, 10000.00, 9500.00, NULL, '2028-10-01', '236ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44252, 'EYE CANDY PARI', NULL, '6291108522929', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRIVE', 134, 154, 833, 2, 1, 7000.00, 10000.00, 8500.00, NULL, '2029-08-01', '250ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44253, 'KISS OF LOVE EVOGUE', NULL, '6203044720383', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'JAVA SERIES', 134, 154, 833, 2, 3, 9000.00, 12000.00, 10500.00, NULL, '2027-12-01', '236ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44254, 'CRAZY GIRL', NULL, '6291108523100', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRIVE', 134, 154, 833, 2, 1, 7000.00, 10000.00, 8500.00, NULL, '2029-08-01', '250ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44255, 'KISS OF LOVE FANTASY', NULL, '6203044720017', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'JAVA SERIES', 134, 154, 833, 2, 6, 9000.00, 12000.00, 10500.00, NULL, '2028-09-01', '236ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44256, 'KISS OF LOVE ROMANCE', NULL, '6203044720048', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'JAVA SERIES', 134, 154, 833, 2, 1, 9000.00, 12000.00, 10000.00, NULL, '2007-12-01', '236ML', 'SILVER', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44257, 'MISS SENO POUR FEMME', NULL, '6291108520000', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRIVE', 134, 154, 833, 2, 1, 7000.00, 10000.00, 8500.00, NULL, '2029-08-01', '250ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44258, 'SHOW MUST GO ON', NULL, '6181100539639', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DREAMY', 134, 154, 833, 2, 1, 9000.00, 10000.00, 10000.00, NULL, '2028-05-01', '220ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44259, 'SLAM', NULL, '6181100539721', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'EAU DE PARFUM', 134, 154, 833, 2, 1, 3500.00, 5000.00, 4500.00, NULL, '2029-01-01', '50ML', 'GREEN & GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44260, 'SHOWER TO SHOWER SPRING R', NULL, '6001374035784', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AMKA PRODUCTS', 134, 155, 833, 2, 8, 3000.00, 4000.00, 3500.00, NULL, '2027-08-01', '50ML', 'PURPLE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:37:20', NULL),
(44261, 'SHOWER TO SHOWER MEN', NULL, '6001374074076000', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AMKA PRODUCTS', 134, 155, 833, 2, 6, 2500.00, 4000.00, 3500.00, NULL, '2028-06-01', '50ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44262, 'SHOWER TO SHOWER STAY DRY', NULL, '6001374061486', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AMKA PRODUCTS', 134, 155, 833, 2, 6, 2666.00, 4000.00, 3000.00, NULL, '2027-01-01', '50ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44263, 'VANILLA ESSENCE', NULL, '50647521', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'XAVIER LAURENT', 134, 155, 833, 2, 3, 3750.00, 5000.00, 4500.00, NULL, '2028-02-01', '100ML', 'GREEN & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44264, 'SHOWER TO SHOWER EVEN TONE', NULL, '6001374079689', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AMKA PRODUCTS', 134, 155, 833, 2, 5, 3000.00, 5000.00, 4500.00, NULL, '2028-04-01', '50ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44265, 'SHOWER TO SHOWER CONFIDENT ME', NULL, '6001374035401', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AMKA PRODUCTS', 134, 155, 833, 2, 7, 3000.00, 5000.00, 4500.00, NULL, '2027-11-01', '50ML', 'GREEN & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44266, 'SHOWER TO SHOWER FRESH DOWN', NULL, '6001374035708', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AMKA PRODUCTS', 134, 155, 833, 2, 8, 2538.00, 4500.00, 3000.00, NULL, '2029-05-01', '50ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:35:48', NULL),
(44267, 'SHOWER TO SHOWER MUSK ALIVE', NULL, '6001374035746', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AMKA PRODUCTS', 134, 155, 833, 2, 3, 3000.00, 4500.00, 3500.00, NULL, '2028-03-01', '50ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44268, 'AMARA FOR MEN ORIGINAL', NULL, '6161100040397', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HACO', 134, 155, 833, 2, 6, 4000.00, 6000.00, 5500.00, NULL, '2028-07-01', '50ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44269, 'BELLAGIO HOMME STAMINA', NULL, '8992832602991', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRISKILA', 134, 155, 833, 2, 2, 5000.00, 7000.00, 6500.00, NULL, '2028-07-01', '50ML', 'DARK BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:47:48', NULL),
(44270, 'BELLAGIO HOMME ACCELERATE', NULL, '8992832602977', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRISKILA', 134, 155, 833, 2, 2, 4625.00, 7000.00, 5500.00, NULL, '2027-10-01', '50ML', 'DARK BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:47:19', NULL),
(44271, 'BELLAGIO HOME BOLD', NULL, '8992832603646', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRISKILA', 134, 155, 833, 2, 1, 5000.00, 7000.00, 6500.00, NULL, '2027-10-01', '50ML', 'DARK BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44272, 'BELLAGIO HOME VENTURA', NULL, '8992832603004', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRISKILA', 134, 155, 833, 2, 2, 5000.00, 7000.00, 6000.00, NULL, '2029-10-01', '50ML', 'DARK BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:49:52', NULL),
(44273, 'AMARA FOR MEN COOL ACTIVE', NULL, '6161100040427', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HACO', 134, 155, 833, 2, 6, 5000.00, 8000.00, 6500.00, NULL, '2028-08-01', '50ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:56:41', NULL),
(44274, 'AMARA SENSITIVE CARE', NULL, '6161100040373', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HACO', 134, 155, 833, 2, 5, 4976.00, 7000.00, 6500.00, NULL, '2027-11-01', '50ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44275, 'AMARA PARADISE BLOSSOM', NULL, '616110004040366', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HACO', 134, 155, 833, 2, 1, 4000.00, 6000.00, 5500.00, NULL, '2029-02-01', '50ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:57:33', NULL),
(44276, 'FA MEN SPORT RECHARGE', NULL, '6281031256589', NULL, 'DRY SKIN', NULL, NULL, 0, 'FA.COM', 134, 155, 833, 2, 9, 3000.00, 5000.00, 4500.00, NULL, NULL, '50ML', 'WHITE & BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:51:00', NULL),
(44277, 'FA PINK PASSION', NULL, '4015000519977', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FA.COM', 134, 155, 833, 2, 6, 3000.00, 4000.00, 3500.00, NULL, NULL, '50ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44278, 'FA MEN FRESHLY FREE', NULL, '6281031270080', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FA.COM', 134, 155, 833, 2, 2, 3000.00, 5000.00, 4500.00, NULL, '2027-05-01', '50ML', 'BLAK & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44279, 'FA FLORAL & PROTECT', NULL, '4015000982641', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FA.COM', 134, 155, 833, 2, 5, 3000.00, 5000.00, 4500.00, NULL, '2028-07-01', '50ML', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44280, 'FA AQUA', NULL, '4015000280235', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FA.COM', 134, 155, 833, 2, 5, 2500.00, 5000.00, 3500.00, NULL, '2028-06-01', '50ML', 'BLACK & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44281, 'NIVEA MEN DRY IMACT', NULL, '4005900088413', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NIVEA', 134, 155, 833, 2, 3, 4500.00, 6000.00, 5500.00, NULL, '2028-08-01', '50ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:46:38', NULL),
(44282, 'NIVEA MEN DEEP EXTREME', NULL, '42449553', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NIVEA', 134, 155, 833, 2, 0, 4500.00, 6000.00, 5500.00, NULL, '2028-04-01', '50ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 10:49:58', NULL),
(44283, 'NIVEA MEN DEEP DARKWOOD', NULL, '4005900663863', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NIVEA', 134, 155, 833, 2, 6, 4500.00, 6000.00, 5500.00, NULL, '2028-04-01', '50ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-06 12:56:10', NULL),
(44284, 'NIVEA FRESH NATURAL', NULL, '4005900088031', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NIVEA', 134, 155, 833, 2, 1, 4500.00, 6000.00, 5500.00, NULL, '2027-09-01', '50ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-03 04:20:34', NULL),
(44285, 'NIVEA PEARLY & BEAUTY FINE FRAGRANCE', NULL, '42299929', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NIVEA', 134, 155, 833, 2, 9, 4500.00, 6000.00, 5500.00, NULL, '2028-01-01', '50ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 18:54:33', NULL),
(44286, 'NIVEA BLACK & WHITE INVISIBLE', NULL, '42389163', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NIVEA', 134, 155, 833, 2, 0, 4700.00, 6000.00, 5500.00, NULL, '2027-11-01', '50ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-26 14:38:03', NULL),
(44287, 'FA CARRIBEAN WAVE', NULL, '4015000280211', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FA.COM', 134, 155, 833, 2, 6, 3000.00, 4000.00, 4500.00, NULL, '2028-06-01', '50ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44288, 'NIVEA BLACK & WHITE INVISIBLE ORIGINAL', NULL, '42299882', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NIVEA', 134, 155, 833, 2, 0, 4500.00, 6000.00, 5500.00, NULL, '2027-07-01', '50ML', 'PINK & BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-26 13:03:10', NULL),
(44289, 'NIVEA DOUBLE EFFECT', NULL, '42299943', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NIVEA', 134, 155, 833, 2, 2, 4500.00, 6000.00, 5500.00, NULL, '2027-11-01', '50ML', 'PURPLE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44290, 'NIVEA DRY COMFORT', NULL, '8850029816111', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NIVEA', 134, 155, 833, 2, 4, 4000.00, 6000.00, 5500.00, NULL, '2028-06-01', '50ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:43:27', NULL),
(44291, 'NIVEA MEN COOL KICK', NULL, '8999777004484', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NIVEA', 134, 155, 833, 2, 0, 4500.00, 6000.00, 5500.00, NULL, '2028-06-01', '50ML', 'BLACKBLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-20 14:12:22', NULL),
(44292, 'NIVEA DRY COMFORT DUAL PROTECT', NULL, '4005900088383', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NIVEA', 134, 155, 833, 2, 6, 4475.00, 6000.00, 5500.00, NULL, '2027-11-01', '50ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:42:21', NULL),
(44293, 'DOVE MEN + CARE EXTRA FRESH', NULL, '4800888222770', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 155, 833, 2, 3, 8500.00, 10000.00, 9500.00, NULL, NULL, '50G', 'GREY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44294, 'MEN REXONA MOTION', NULL, '96125694', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'UNILEVER', 134, 155, 833, 2, 1, 6500.00, 10000.00, 7500.00, NULL, NULL, '50ML', 'GREY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44295, 'GILLETTE SPORT HIGH PERFOMANCE', NULL, '047400098985', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'GILLETTE', 134, 155, 833, 2, 1, 20000.00, 25000.00, 21500.00, NULL, '2027-12-01', '107G', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:55:30', NULL),
(44296, 'GILLETTE CLEAR GEL TRANSPARENT', NULL, '047400668270', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'GILLETTE', 134, 155, 833, 2, 1, 20000.00, 25000.00, 21500.00, NULL, '2027-02-01', '108G', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 12:55:45', NULL),
(44297, 'COSMO WHITENING PINK BLOSSOM', NULL, '6294015175202', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'COSMO', 134, 155, 833, 2, 1, 15000.00, 20000.00, 16500.00, NULL, '2027-09-01', '50ML', 'WHITE & RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44298, 'COSMO PURE ELEGANCE', NULL, '6294015175233', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'COSMO', 134, 155, 833, 2, 1, 15000.00, 20000.00, 16500.00, NULL, '2027-09-01', '50ML', 'ORANGE & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44299, 'COSMO ACTIVE SPORT', NULL, '6294015175219', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'COSMO', 134, 155, 833, 2, 1, 15000.00, 20000.00, 16500.00, NULL, '2027-09-01', '50ML', 'ORANGE & WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44300, 'FOGG ULTIMATE', NULL, '6291012244115', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VINNI COSMETIC', 134, 155, 833, 2, 2, 6000.00, 8000.00, 7500.00, NULL, '2026-12-01', '50ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44301, 'SHOWER TO SHOWER HAPPY DAYS', NULL, '6001374040146', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AMKA PRODUCTS', 134, 155, 833, 2, 3, 2666.00, 4000.00, 3500.00, NULL, '2027-01-01', '50ML', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44302, 'FA INVICIBLE POWER', NULL, '6281031256565', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FA.COM', 134, 155, 833, 2, 3, 3000.00, 5000.00, 4500.00, NULL, '2027-03-01', '50ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44303, 'FA SENSITIVE', NULL, '6281031276693', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FA.COM', 134, 155, 833, 2, 2, 3000.00, 5000.00, 4500.00, NULL, '2027-01-01', '50ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44304, 'FA BRIGHTENING & CARE', NULL, '6281031255421', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FA.COM', 134, 155, 833, 2, 6, 3500.00, 5000.00, 4500.00, NULL, '2027-03-01', '50ML', 'WHITE & PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-18 15:31:09', NULL),
(44305, 'PORTIAM PETROLEUM JELLY UNSCENTE500MLD', NULL, '6009712460151', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PORTIA M', 134, 156, 833, 2, 12, 8998.00, 20000.00, 10500.00, NULL, '2027-07-01', '500ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 09:01:37', NULL),
(44306, 'JOHNSON PETROLEUM JELLY SCENTED 100ML', NULL, '60052377', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'JOHNSON\'S', 134, 156, 833, 2, 3, 4000.00, 6000.00, 5500.00, NULL, '2029-04-01', '100ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-09 08:58:44', NULL),
(44307, 'ARGAN', NULL, '8904344619046', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MORE UP', 134, 156, 833, 2, 1, 5000.00, 8000.00, 6500.00, NULL, NULL, '605ML', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44308, 'HERBAL JELLY', NULL, '6164000613210', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MOVIT', 134, 156, 833, 2, 1, 10000.00, 12000.00, 11500.00, NULL, '2027-01-01', '425G', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44309, 'BABY CARE', NULL, '6203005140045', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CARESONS', 134, 156, 833, 2, 4, 4100.00, 7000.00, 5000.00, NULL, '2029-04-01', '500G', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:58', NULL),
(44310, 'BLUE SEAL  ALOE VERA', NULL, '6164215', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 134, 156, 833, 2, 3, 2500.00, 3500.00, 3000.00, NULL, '2029-06-01', '95ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-07 18:09:25', NULL),
(44311, 'BLUE SEAL ORGINAL', NULL, '61600973', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 134, 156, 833, 2, 10, 750.00, 1500.00, 1000.00, NULL, '2029-01-01', '25ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:59', NULL),
(44312, 'PERSONAL LUBRICANT', NULL, '6928590123012', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'XUN Z LAN', 134, 156, 833, 2, 4, 8000.00, 10000.00, 9000.00, NULL, '2029-06-01', '200ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-08 12:57:29', NULL),
(44313, 'PLAY STRAWBERRY LUBE', NULL, '5038483869178', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DUREX', 134, 156, 833, 2, 1, 14000.00, 28000.00, 16500.00, NULL, '2027-04-01', '100ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:59', NULL),
(44314, 'TINGLE STIMULATING LUBE', NULL, '5020535015466', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FUN TIME', 134, 156, 833, 2, 2, 13000.00, 22000.00, 14500.00, NULL, '2027-01-01', '75ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:59', NULL),
(44315, 'HAIR POMADE SULPHUR', NULL, '6161107224721', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MOVIT', 134, 156, 833, 2, 1, 3000.00, 4500.00, 4000.00, NULL, '2028-12-01', '100G', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-02 05:59:49', NULL),
(44316, 'HAIR FOOD AVOCADO OIL', NULL, '6161107224448', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MOVIT', 134, 156, 833, 2, 10, 3500.00, 5000.00, 4000.00, NULL, '2029-01-01', '100G', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-05 13:29:08', NULL),
(44317, 'SULFUR8 MEDICATED', NULL, '075610432107', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'STRICK LAND', 134, 156, 833, 2, 2, 8000.00, 15000.00, 10000.00, NULL, NULL, '205G', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-06 08:39:23', NULL),
(44318, 'HAIR FERTILIZER', NULL, '529684932214', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VIRGIN', 134, 156, 833, 2, 3, 10000.00, 15000.00, 11500.00, NULL, NULL, '200G', 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-11-11 08:34:59', NULL),
(44319, 'SOUL MATE 80G', NULL, '6156000033846', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SOUL MATE', 134, 156, 833, 2, 5, 2000.00, 6000.00, 5000.00, NULL, '2028-06-01', '80G', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:48', '2026-12-06 08:28:56', NULL),
(44320, 'AFRICA\'S BEST SUPER GRO', NULL, '034285502041', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AFRICAN HERBAL', 134, 156, 833, 2, 2, 13000.00, 18000.00, 15000.00, NULL, '2028-03-01', '174ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 08:34:52', NULL),
(44321, 'IC HERBAL GRO', NULL, '011313021507', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FANTASIA', 134, 156, 833, 2, 1, 15000.00, 18000.00, 16500.00, NULL, NULL, '142G', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 14:01:58', NULL),
(44322, 'KUZA 226G', NULL, '748677703369', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'INDIAN HEMP', 134, 156, 833, 2, 2, 10000.00, 16000.00, 11500.00, NULL, NULL, '226G', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 08:21:45', NULL),
(44323, 'BLUE MAGIC WHEAT GERM OIL', NULL, '7561015310', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'STRICK LAND', 134, 156, 833, 2, 0, 9000.00, 13000.00, 10500.00, NULL, NULL, '340G', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-26 15:20:31', NULL),
(44324, 'BLUE MAGIC BERGAMOT GREEN 340G', NULL, '75610161106', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'STRICK LAND', 134, 156, 833, 2, 2, 9000.00, 15000.00, 10500.00, NULL, NULL, '340G', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 08:27:45', NULL),
(44325, 'BLUE MAGIC', NULL, '75610157109', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'STRICK LAND', 134, 156, 833, 2, 2, 9000.00, 13000.00, 10500.00, NULL, NULL, '340G', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 08:27:58', '2026-12-06 08:27:58'),
(44326, 'BREARD GROWTH', NULL, '6932511215656', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AICHUN BEAUTY', 134, 157, 833, 2, 1, 5500.00, 10000.00, 7000.00, NULL, '2028-05-01', '30ML', 'BLACK & GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44327, 'VIRGIN', NULL, '6156000003801', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ADEFOLORUNSHO', 134, 158, 833, 2, 2, 6600.00, 8000.00, 7000.00, NULL, '2028-07-01', '125G', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44328, 'ALL SUN ULTRA AQUA HAIR WAX', NULL, '8697440091518', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ALESSAKOZMETIK', 134, 159, 833, 2, 6, 13750.00, 18000.00, 15500.00, NULL, '2029-12-01', '500ML', 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44329, 'AUNT JACKIES DON\'T SHRINK', NULL, '034285692155', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AUNT JACKIE\'S', 27, 159, 833, 2, 2, 14000.00, 18000.00, 15500.00, NULL, NULL, '426G', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 08:53:21', NULL),
(44330, 'STYLIN DREDZ 125ML', NULL, '60019660', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MOULDIN GEL WAX', 134, 159, 833, 2, 4, 5000.00, 8000.00, 6500.00, NULL, '2029-11-01', '125ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 08:45:17', NULL),
(44331, 'CURL ACTIVATOR', NULL, '6201100035068', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SKALA', 134, 159, 833, 2, 1, 1000.00, 2000.00, 1500.00, NULL, '2027-04-01', '200G', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44332, 'MOULDIN GEL WAX 500ML', NULL, '6001374011184', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'STYLIN DREDZ', 134, 159, 833, 2, 2, 7500.00, 15000.00, 9000.00, NULL, '2027-04-01', '500ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-09 13:10:44', NULL),
(44333, 'OTTENTIC GEL', NULL, '6203044720369', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'JAVA SERIES', 134, 159, 833, 2, 1, 3500.00, 6500.00, 4000.00, NULL, '2027-08-01', '150ML', 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44334, 'EDGE CONTROL STYLING GEL', NULL, '6006323807108', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PORTIA M', 134, 159, 833, 2, 3, 7000.00, 10000.00, 8500.00, NULL, NULL, '125ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44335, 'SOFRIFREE STYLING GEL 250ML', NULL, '5017857070297', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'M & M PRODUCT', 27, 159, 833, 2, 3, 5750.00, 8000.00, 6500.00, NULL, '2030-03-31', '250ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 08:51:38', NULL),
(44336, 'WAVE & FADES 98G', NULL, '014529110140', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DUKE', 26, 159, 833, 2, 2, 6500.00, 8000.00, 7500.00, NULL, NULL, '98G', 'BLUE & GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 08:48:13', NULL),
(44337, '99.9 % ALOE VERA 270G', NULL, '6970418870844', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LANMENGSHI', 134, 159, 833, 2, 3, 6600.00, 10000.00, 8000.00, NULL, '2029-04-01', '270G', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-09 09:10:18', NULL),
(44338, 'DAX KOCATAH 397G', NULL, '077315003040', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DAX', 134, 159, 833, 2, 3, 15000.00, 18000.00, 16500.00, NULL, NULL, '397G', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 08:50:28', NULL),
(44339, 'AFRO GEL 170GM', NULL, '6161101572545', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'TRESSA', 134, 159, 833, 2, 2, 1500.00, 2500.00, 2200.00, NULL, '2029-01-01', '170G', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-09 19:09:04', NULL),
(44340, 'OLIVE OIL', NULL, '632169111077', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ORS', 134, 161, 833, 2, 0, 7000.00, 10000.00, 8500.00, NULL, '2031-08-08', '207ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-28 12:00:37', NULL),
(44341, 'BODY LUXE 50ML', NULL, '6201100030193', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'TPPL', 134, 159, 833, 2, 4, 500.00, 1000.00, 700.00, NULL, '2029-06-01', '50ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 08:59:41', NULL),
(44342, 'BOBDY LUXE', NULL, '6201100030209', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'TPPL', 134, 159, 833, 2, 7, 1000.00, 2000.00, 1300.00, NULL, '2027-06-01', '100ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-01 14:52:34', NULL),
(44343, 'ALMOND 200ML', NULL, '6291069651072', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VATIKA', 30, 157, 833, 2, 4, 6500.00, 10000.00, 7500.00, NULL, '2028-08-01', '200ML', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:03:39', NULL),
(44344, 'GARLIC 200ML', NULL, '6291069704051', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VATIKA', 134, 157, 833, 2, 2, 6000.00, 10000.00, 7500.00, NULL, '2028-01-01', '200ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:01:34', NULL),
(44345, 'HAIR SERUM 207ML', NULL, '792671136392', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'OLIVE', 30, 157, 833, 2, 2, 6000.00, 12000.00, 7500.00, NULL, '2029-09-01', '207ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:00:53', NULL),
(44346, 'PINK OIL 250ML', NULL, '6204000276289', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SHINE & LOVELY', 29, 160, 833, 2, 3, 5000.00, 7000.00, 6500.00, NULL, NULL, '250ML', 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:02:54', NULL),
(44347, 'SOFRIFREE GEL ACTIVATOR', NULL, '5017857070457', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'M & M PRODUCT', 61, 159, 833, 2, 1, 8000.00, 13000.00, 9500.00, NULL, '2028-07-01', '350ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:06:26', NULL),
(44348, 'ROUSHUN MOUSSE 207ML', NULL, '6921199117871', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ROUSHUN', 61, 161, 833, 2, 5, 5000.00, 10000.00, 6500.00, NULL, '2029-11-01', '207ML', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-09 15:25:47', NULL),
(44349, 'CASTOR OIL 120ML', NULL, '6203018740065', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AFR NATURAL', 134, 157, 833, 2, 2, 3500.00, 6000.00, 4500.00, NULL, '2028-04-01', '120ML', 'BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:02:05', NULL),
(44350, 'LOTTA BODY', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'REVLON RELIASTIC', 27, 162, 833, 2, 4, 5000.00, 10000.00, 6500.00, NULL, '2029-06-01', '450ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:04:48', NULL),
(44351, 'LUODAIS MIX', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LUODAIS', 134, 163, 833, 2, 0, 5625.00, 8000.00, 6500.00, NULL, '2028-09-01', '200ML', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-09 08:41:25', NULL),
(44352, 'EASY WAVES', NULL, '6005088000489', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'M & M PRODUCT', 31, 164, 833, 2, 1, 7500.00, 9000.00, 8000.00, NULL, '2028-03-01', '450ML', 'MAROON', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:09:30', NULL),
(44353, 'REVLON CONDITIONING 226G', NULL, '616762037118', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'REVLON RELIASTIC', 31, 164, 833, 2, 4, 6000.00, 8000.00, 7500.00, NULL, '2028-08-01', '226G', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:12:36', NULL),
(44354, 'BLOW OUT 125ML', NULL, '60075574', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'STA SOF FRO', 31, 164, 833, 2, 4, 2500.00, 4000.00, 3500.00, NULL, '2028-02-01', '125ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:11:16', NULL),
(44355, 'TCB NATURAL 425g', NULL, '6161100884281', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'TCB', 31, 164, 833, 2, 2, 8500.00, 10000.00, 9000.00, NULL, '2030-03-01', '425G', 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:31:25', NULL),
(44356, 'SOFRIFREE 125ml', NULL, '616762143635', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SOFRIFREE', 31, 164, 833, 2, 1, 3250.00, 3500.00, 3200.00, NULL, '2027-09-01', '125ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:26:16', NULL),
(44357, 'RADIANT 250g', NULL, '6161107223113', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MOVIT', 31, 164, 833, 1, 2, 5500.00, 7000.00, 6000.00, NULL, '2027-04-01', '250G', 'CARROT', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:27:58', NULL),
(44358, '1 TOUCH-UP SUPER', NULL, '6161100880030', NULL, 'STRONG SILKY HAIR', NULL, NULL, 0, 'MEGA GROWTH', 31, 165, 833, 2, 11, 7000.00, 12000.00, 8500.00, NULL, '2029-07-01', NULL, 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:50:40', NULL),
(44359, 'OLIVE  OIL EXTRA STRENGTH', NULL, '6223012452443', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ORS', 134, 165, 833, 2, 5, 13000.00, 17000.00, 14500.00, NULL, '2029-04-01', NULL, 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44360, 'OLIVE OIL NORMAL', NULL, '632169110988', NULL, 'SMOOTHER,SILK,SOFTER HAIR', NULL, NULL, 0, 'ORS', 134, 165, 833, 2, 1, 11000.00, 15000.00, 12500.00, NULL, '2027-06-01', NULL, 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44361, 'DARK&LOVELYSUPERIOR MOISTURE PLUS SUPER', NULL, '6006174000277', NULL, 'COARSE HAIR', NULL, NULL, 0, 'DARK & LOVELY', 134, 165, 833, 2, 2, 15000.00, 17000.00, 16500.00, NULL, '2027-11-01', NULL, 'PURPLE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-09 13:03:54', NULL),
(44362, 'COCONUT CURLING CREAM 340g', NULL, '817513010033', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CANTU', 134, 164, 833, 2, 1, 20000.00, 30000.00, 21500.00, NULL, NULL, '340G', 'CARROT', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:30:32', NULL),
(44363, 'LORYS', NULL, '6164003115599', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'STHER', 134, 166, 833, 2, 1, 4000.00, 6000.00, 5500.00, NULL, NULL, '500G', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44364, 'ROUX MENDEX', NULL, '075724072695', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ROUX', 134, 167, 833, 2, 2, 8000.00, 10000.00, 9000.00, NULL, NULL, '450ML', 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:37:37', NULL),
(44365, 'HEAD&SHOULDERS SUB ZERO', NULL, '8006540314210', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HEAD & SHOULDERS', 33, 167, 833, 2, 3, 10000.00, 15000.00, 11500.00, NULL, '2028-11-01', '400ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:46:58', NULL),
(44366, 'HEAD&SHOULDERS CITRUS FRESH', NULL, '5011321361089', NULL, 'A', NULL, NULL, 0, 'HEAD & SHOULDERS', 33, 167, 833, 2, 1, 10000.00, 15000.00, 11500.00, NULL, '2028-11-01', '400ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:48:02', NULL),
(44367, 'HEAD& SHOULDERS SMOOTH & SILKY', NULL, '5011321360990', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HEAD & SHOULDERS', 134, 167, 833, 2, 1, 1000.00, 15000.00, 11500.00, NULL, '2028-11-01', '400ML', 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:43:26', NULL),
(44368, 'HEAD& SHOULDERS DAILY CLEAN', NULL, '5011321360945', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HEAD & SHOULDERS', 33, 167, 833, 2, 1, 10000.00, 15000.00, 11500.00, NULL, '2028-11-01', '400ML', 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-09 18:54:33', NULL),
(44369, 'PANTENE ANTI DANDRUFF', NULL, '8001841596068', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PANTENE', 33, 167, 833, 2, 1, 4000.00, 10000.00, 5500.00, NULL, '2028-07-01', '400ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:46:08', NULL),
(44370, 'PANTENE NATURE FUSION', NULL, '5410076652266', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PANTENE', 134, 167, 833, 2, 1, 4000.00, 10000.00, 5500.00, NULL, '2028-03-01', '400ML', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 14:06:58', NULL),
(44371, 'VATIKA LEMON DANDRUFF GUARD', NULL, '5022496103466', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VATIKA', 33, 167, 833, 2, 2, 10500.00, 15000.00, 12500.00, NULL, '2027-09-01', '400ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:41:03', NULL),
(44372, 'VATIKA ALMOND &HONEY MOISTURE TREATMENT', NULL, '6291069208214', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VATIKA', 134, 167, 833, 2, 2, 10500.00, 15000.00, 12500.00, NULL, '2027-09-01', '400ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:41:39', NULL),
(44373, 'DALAN PEPAIRING OLIVE OIL', NULL, '8690529011629', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DALAN', 33, 167, 833, 2, 3, 8000.00, 10000.00, 9500.00, NULL, '2029-03-01', '450ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:38:22', NULL),
(44374, 'ROUSHUN OLIVE ESSENCE', NULL, '6921199167531', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ROUSHUN', 33, 167, 833, 2, 2, 3500.00, 6000.00, 4500.00, NULL, '2031-01-01', '400ML', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:42:28', NULL),
(44375, 'EGGS SHAMPOO 1000ML', NULL, '6921199161041', NULL, 'NORMAL HAIR', NULL, NULL, 0, 'ROUSHUN', 33, 167, 833, 2, 4, 5000.00, 8000.00, 6500.00, NULL, '2030-01-01', '1000ML', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:34:39', NULL),
(44376, '3Q BEAUTY LIP SERUM', NULL, '6975649920313', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MATTE LIP STICK', 134, 169, 833, 2, 34, 2000.00, 5000.00, 3500.00, NULL, NULL, '12ML', 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 15:37:07', NULL),
(44377, 'DIAMOND BEAUTYMATTE LIPSTICK', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DIAMOND BEAUTY', 134, 170, 833, 5, 31, 1250.00, 3000.00, 2000.00, NULL, '2029-11-01', NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 15:38:43', NULL),
(44378, 'LASTING LIPSTICK', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ROMANTIC MAY', 134, 170, 833, 2, 18, 2000.00, 3500.00, 2200.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44379, 'MATTE LIPGLOSS ROMANTIC MATTE', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ROMANTIC MATTE', 134, 171, 833, 5, 12, 1250.00, 2500.00, 2000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 15:27:48', NULL),
(44380, 'COLOR BALM DODO GIRL', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DODO GIRL', 134, 171, 833, 2, 1, 3000.00, 5000.00, 3500.00, NULL, NULL, NULL, 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-08 10:36:07', NULL),
(44381, 'ROMANTIC BIRD MILK LIPGLOSS SHAKE', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ROMANTIC BIRD', 134, 171, 833, 2, 3, 2500.00, 4500.00, 3000.00, NULL, NULL, NULL, 'ORANGE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 15:08:48', NULL),
(44382, 'FBI LUCK', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FBI', 134, 171, 833, 2, 4, 578.00, 1500.00, 1000.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-27 14:19:25', NULL),
(44383, 'MAGIC GLOSS', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, NULL, 172, 173, 833, 2, 1, 850.00, 2000.00, 1000.00, NULL, NULL, NULL, 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 15:20:55', NULL),
(44384, 'BEAUTY MODEL', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'BEAUTY', 172, 173, 833, 2, 4, 1412.00, 2500.00, 2000.00, NULL, NULL, NULL, 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 15:21:54', NULL),
(44385, 'CHANLEEVI LIP OIL', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CHANLEEVI', 172, 173, 833, 2, 17, 1000.00, 1500.00, 1200.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 15:03:31', NULL),
(44386, 'ALOE VERA 99%', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MEENDA ROSE', 172, 173, 833, 2, 1, 950.00, 2000.00, 1000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44387, 'ROMANTIC MAY MOOD LIPGLOSS', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ROMANTIC MAY', 172, 173, 833, 2, 2, 750.00, 2000.00, 1000.00, NULL, NULL, NULL, 'YELLOW & GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 15:07:40', NULL),
(44388, 'ALOE 99% MAGIC LIP GLOSS', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ALOEVERA', 134, 171, 833, 2, 3, 750.00, 1500.00, 1000.00, NULL, NULL, NULL, 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 15:23:49', NULL),
(44389, 'NIVEA ESSENTIAL CARE', NULL, '4005808369522', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NIVEA', 172, 173, 833, 2, 1, 3500.00, 5000.00, 4000.00, NULL, NULL, NULL, 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 15:00:53', NULL),
(44390, 'LIPSTICK', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LIDANXIU', 134, 170, 833, 2, 16, 1750.00, 3500.00, 2000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44391, 'KISS BEAUTY SUPER GLOSSY WATERPROOF', NULL, NULL, NULL, 'ITS DRY LIP GLOSS', NULL, NULL, 0, 'KISS BEAUTY', 134, 174, 833, 5, 18, 1750.00, 3500.00, 2000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 15:41:48', NULL),
(44392, 'VIBANIO MFUPA MIX', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'VIBANIO', NULL, NULL, 833, 20, 33, 2500.00, 3000.00, 2700.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-09 18:54:33', NULL),
(44393, 'CHUPIO', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'CHUPIO', NULL, NULL, 833, 5, 17, 700.00, 1500.00, 1200.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 13:01:35', NULL),
(44394, 'WEAVING BRUSH NO KIYOO', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 5, 2, 2500.00, 3000.00, 2700.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-03 16:03:16', NULL),
(44395, 'GILLETTE BLUE II PLUS&PRESTO', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'GILLETTE', 134, NULL, 833, 5, 11, 1500.00, 2500.00, 2300.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 11:08:07', NULL),
(44396, 'MAKE UP SPONJI', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 5, 32, 500.00, 1000.00, 700.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44397, 'TOILET BAG PINK SETI', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 3, 15000.00, 30000.00, 25000.00, NULL, NULL, NULL, 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 10:33:04', NULL),
(44398, 'TOILET BAG BLACK', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 2, 5000.00, 10000.00, 7000.00, NULL, NULL, NULL, 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44399, 'TOILET BAG WHITE', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 2, 5000.00, 10000.00, 7000.00, NULL, NULL, NULL, 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44400, 'TOILET BAG TRANSPARENT BKACK&SILVER SET', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 6, 15000.00, 25000.00, 18000.00, NULL, NULL, NULL, 'TRANSPARENT', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 10:41:05', NULL),
(44401, 'TOILET BAG GREEN', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 1, 5000.00, 10000.00, 7000.00, NULL, NULL, NULL, 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44402, 'TOILET  BAG MISTARI BURBERY', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 1, 5000.00, 15000.00, 7000.00, NULL, NULL, NULL, 'SILVER WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 10:40:35', NULL),
(44403, 'TOILET BAG GOLD &SILVER AND PURPLE', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 3, 5000.00, 10000.00, 7000.00, NULL, NULL, NULL, 'GOLD', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 10:43:04', NULL),
(44404, 'VITAULO VIDOGO', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 9, 4500.00, 7000.00, 5000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:57:43', NULL),
(44405, 'SALOON ROLLERS', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 6, 4000.00, 6000.00, 5000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44406, 'FOOT BRUSH', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 3, 900.00, 1500.00, 1000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 10:21:45', NULL),
(44407, 'RANGI ZA KUCHA', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 21, 2500.00, 5000.00, 4000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-05 10:13:28', NULL),
(44408, 'ESKODA', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', 52, NULL, 833, 2, 6, 1500.00, 3000.00, 2000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 10:09:53', NULL),
(44409, 'HAIR BONDING GLUE 60ML', NULL, '7468170431292', NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 12, 4000.00, 8000.00, 5500.00, NULL, NULL, '60ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 10:03:51', NULL),
(44410, 'LACE WIG HAIR REMOVER GLUE', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 12, 2500.00, 3500.00, 3000.00, NULL, NULL, '30ML', 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 10:05:32', NULL);
INSERT INTO `products` (`id`, `name`, `item_code`, `barcode`, `barcode_symbology`, `description`, `discount_type`, `discount_value`, `product_type`, `brand`, `category_id`, `subcategory_id`, `unit_id`, `min_quantity`, `quantity`, `purchase_price`, `selling_price`, `wholesale_price`, `invoice_number`, `expire_date`, `size`, `color`, `image`, `store_id`, `shop_id`, `admin_id`, `selling_type`, `sync_status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(44411, 'FACIAL KIT SET HAIR BIRND', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 3, 7000.00, 10000.00, 8500.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 10:45:18', NULL),
(44412, 'DODOKI SET', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 1, 5000.00, 10000.00, 6500.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-09 04:14:17', NULL),
(44413, 'DODOKI UA', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 3, 6000.00, 10000.00, 7500.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 13:37:01', NULL),
(44414, 'BATHE IN LIFE', NULL, '6933407008260', NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 4, 6000.00, 10000.00, 7500.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 11:12:21', NULL),
(44415, 'IT\'S BATH LIFE', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 2, 5000.00, 10000.00, 6500.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44416, 'LONG HANDLE BATH BRUSH', NULL, '6933407000035', NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 7, 5000.00, 10000.00, 6500.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 13:29:37', NULL),
(44417, 'SALUX', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', 176, NULL, 833, 2, 16, 2500.00, 5000.00, 3500.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 10:44:10', NULL),
(44418, 'BABY CARE KIT', NULL, '788351078199', NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 2, 3600.00, 10000.00, 4500.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44419, 'PEARL MAX', NULL, '6970210062041', NULL, NULL, NULL, NULL, 0, 'UREMBO', 175, NULL, 833, 2, 2, 7000.00, 15000.00, 8500.00, NULL, NULL, NULL, 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-17 08:30:34', NULL),
(44420, 'WETELL 3 BLADES', NULL, '6972518490847', NULL, NULL, NULL, NULL, 0, 'UREMBO', 175, NULL, 833, 2, 3, 3000.00, 6000.00, 4500.00, NULL, NULL, NULL, 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 10:48:59', NULL),
(44421, 'WETELL 2 BLADES', NULL, '6972518493480', NULL, NULL, NULL, NULL, 0, 'UREMBO', 175, NULL, 833, 2, 5, 4000.00, 8000.00, 5500.00, NULL, NULL, NULL, 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44422, 'KAISHENG YOUPIN SETI MSASA MIGUU', NULL, '6936235506731', NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 2, 4500.00, 10000.00, 6000.00, NULL, NULL, NULL, 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 10:46:30', NULL),
(44423, 'KEY HOLDER& NELKATA', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 5, 10, 1500.00, 2500.00, 2000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 10:47:44', NULL),
(44424, 'FACIAL BRUSH', NULL, '6953325306552', NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 3, 3000.00, 5000.00, 4000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 17:09:30', NULL),
(44425, 'ME  MAKE UP BRUSH', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 2, 2500.00, 5000.00, 4000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 11:06:22', NULL),
(44426, 'BABY SKIN BLENDER MIX', NULL, '6973578910375', NULL, NULL, NULL, NULL, 0, 'ANGUOER', 176, NULL, 833, 2, 13, 2500.00, 5000.00, 3000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 10:17:18', NULL),
(44427, 'EYE LASHES', NULL, '20504105810', NULL, NULL, NULL, NULL, 0, 'LA CHARME', 176, NULL, 833, 2, 4, 2000.00, 4000.00, 3500.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44428, 'AIR WOMAN PENCIL MIX', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 5, 8, 500.00, 1500.00, 1000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-03 16:03:16', NULL),
(44429, 'OUDI EYE BLACK&BROWN SINGLE', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 3, 17, 900.00, 2000.00, 1500.00, NULL, NULL, NULL, 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 16:57:06', NULL),
(44430, 'KARITE EYELINER PENCIL', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 2, 4000.00, 6000.00, 5000.00, NULL, NULL, NULL, 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 16:55:35', '2026-12-07 16:55:35'),
(44431, 'EYE LINER PENCIL BROWN& BLACK WHITEMIX', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 13, 750.00, 2000.00, 1500.00, NULL, NULL, NULL, 'BLACK & BROWN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 16:51:50', NULL),
(44432, 'EYE LINER PENCIL', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 4, 500.00, 1000.00, 700.00, NULL, NULL, NULL, 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 16:50:19', '2026-12-07 16:50:19'),
(44433, 'BLACK HENNA', NULL, '8694677100006', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'EAGLE\'S', 177, 178, 833, 2, 4, 1000.00, 2000.00, 1500.00, NULL, '2028-09-01', '10G', 'BLACK WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44434, 'JANCHO HAIR DYE', NULL, '4902806001945', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'JANCHO', 177, 179, 833, 2, 10, 2799.00, 3500.00, 3000.00, NULL, '2028-08-01', '6G', 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 09:56:57', NULL),
(44435, 'MAIRA HEENA CONE', NULL, '8906125542178', NULL, NULL, NULL, NULL, 0, 'MAIRA', 180, NULL, 833, 2, 2, 655.00, 2000.00, 1000.00, NULL, NULL, NULL, 'MAROON', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 17:08:06', NULL),
(44436, 'EYEBROW RAZOR', NULL, '6972644994561', NULL, NULL, NULL, NULL, 0, 'PINK KEY', 181, NULL, 833, 2, 9, 3000.00, 5000.00, 4000.00, NULL, NULL, NULL, 'YELLOW', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-01 13:25:34', NULL),
(44437, 'HUADI PRETTY MAKE UP STYLE', NULL, '6922364090944', NULL, NULL, NULL, NULL, 0, 'HUADI PRETTY', NULL, NULL, 833, 2, 4, 2000.00, 5000.00, 3500.00, NULL, NULL, NULL, 'WHITE & BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 16:44:29', NULL),
(44438, 'HIGH IMPACT CURLIND MASCRA', NULL, '6971533860260', NULL, NULL, NULL, NULL, 0, 'BOBBIE FLOW', 47, NULL, 833, 2, 4, 3333.00, 6000.00, 5000.00, NULL, NULL, NULL, 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44439, 'FFIOMROR', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'FFIOMROR', 182, NULL, 833, 2, 16, 1500.00, 2500.00, 2000.00, NULL, NULL, NULL, 'BLUE PIK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 16:38:10', NULL),
(44440, 'MINI BROW CLASS STIKA WANJA', NULL, '6952386602627', NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 9, 1000.00, 2000.00, 1500.00, NULL, NULL, NULL, 'PINK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 17:06:43', NULL),
(44441, 'KITANA NCHA', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 22, 1000.00, 1500.00, 1200.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 16:12:28', NULL),
(44442, 'EVA SHOWER CAP', NULL, '6918566451874', NULL, NULL, NULL, NULL, 0, 'EVA', NULL, NULL, 833, 2, 13, 500.00, 1000.00, 700.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-09 19:09:53', NULL),
(44443, 'EVOK WIG CAP', NULL, '7453038445603', NULL, NULL, NULL, NULL, 0, 'EVOK', 183, NULL, 833, 5, 20, 583.00, 1000.00, 700.00, NULL, NULL, NULL, 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 08:17:14', NULL),
(44444, 'VITANA SET', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 1, 1300.00, 3500.00, 2000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44445, 'CALVIN SET', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'CALVIN', 184, NULL, 833, 2, 1, 20000.00, 30000.00, 6500.00, NULL, NULL, NULL, 'RED', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 14:47:28', NULL),
(44446, 'CALVIN BIKIN', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'CALVIN', 176, NULL, 833, 2, 3, 3000.00, 5000.00, 4000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44447, 'CHUPI ZA WATOTO', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', 176, NULL, 833, 2, 23, 2000.00, 5000.00, 35000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 14:45:44', NULL),
(44448, 'CHUPI ZA WAKUBWA', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 2, 3000.00, 5000.00, 4000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44449, 'VIBANIO SATINI', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 5, 1, 1000.00, 3000.00, 1500.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 14:26:45', '2026-12-06 14:26:45'),
(44450, 'DENTAL FLOSS', NULL, '6974184075533', NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 3, 5, 833.00, 2500.00, 2000.00, NULL, NULL, NULL, 'BLUE WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-01 14:44:26', NULL),
(44451, 'VIBANIO TAI VIKUBWA', NULL, NULL, NULL, 'RICH NOURISHING', NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 8, 3000.00, 5000.00, 4000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 13:44:52', NULL),
(44452, 'SKAFU / MTANDIO MWEPES', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 7, 6000.00, 10000.00, 7500.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 14:28:18', NULL),
(44453, 'VIBANIO TAI VIDOGO', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 7, 1500.00, 3000.00, 2000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44454, 'WIDE BAND BONET&WIDE SLEEP CAP', NULL, '6958721900830', NULL, NULL, NULL, NULL, 0, 'SATIN EDGE', 185, NULL, 833, 2, 10, 2500.00, 3500.00, 2500.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 05:26:37', NULL),
(44455, 'WIDE BAND SLEEP CAP', NULL, NULL, NULL, NULL, NULL, NULL, 0, '20\"LARGE', NULL, NULL, 833, 2, 4, 3000.00, 5000.00, 4000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 14:59:56', '2026-12-06 14:59:56'),
(44456, 'VIYOO ROUND  & SQUARE', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 5, 3500.00, 6000.00, 4000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-26 11:27:20', NULL),
(44457, 'VIYOO KATOON', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 13, 1666.00, 3500.00, 2400.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 15:25:30', NULL),
(44458, 'HAIR BAND NZITO', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', 186, NULL, 833, 2, 3, 3500.00, 6000.00, 4500.00, NULL, NULL, NULL, 'GRAY', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 13:54:27', NULL),
(44459, 'HAIR BAND', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'SHELY', NULL, NULL, 833, 2, 16, 1700.00, 3500.00, 2200.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 13:40:20', NULL),
(44460, 'HAIR BAND ZA WATOTO', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'NUO YI', NULL, NULL, 833, 2, 8, 1700.00, 3500.00, 2300.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 13:41:40', NULL),
(44461, 'LESSO NYEUPE MIX', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', 187, NULL, 833, 2, 16, 750.00, 1500.00, 1000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-09 19:10:18', NULL),
(44462, 'SOKSI', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 19, 666.00, 1500.00, 1000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 12:49:31', NULL),
(44463, 'TAITI', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 5, 3500.00, 7000.00, 5000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44464, 'VIBANIO RIBON MIX', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 10, 40, 900.00, 1500.00, 1200.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 13:58:15', NULL),
(44465, 'KIDOTI CHA KICHWA KIDOGO NA KIKUBWA', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 13, 500.00, 1500.00, 700.00, NULL, NULL, NULL, 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 13:53:49', NULL),
(44466, 'VEST ZA WATOTO', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', 188, NULL, 833, 2, 64, 2700.00, 3500.00, 3000.00, NULL, NULL, NULL, 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44467, '3R SHIRT', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'YARRISON', 189, NULL, 833, 2, 2, 7000.00, 10000.00, 8500.00, NULL, NULL, 'XL', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 14:40:12', '2026-12-07 14:40:12'),
(44468, 'VEST SUPER VICTAN', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'SUPER VICTAN', 189, NULL, 833, 2, 8, 3333.00, 7000.00, 5000.00, NULL, NULL, 'M', 'WHITE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 14:18:39', NULL),
(44469, 'NIGHT DRESS NZITO SURUAL', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 833, 2, 3, 20000.00, 30000.00, 22000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44470, 'NIGHT DRESS FUPI GAUN&SURUALI TRANS', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'CHENSIYAN', NULL, NULL, 833, 2, 10, 14000.00, 25000.00, 16500.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 14:53:11', NULL),
(44471, 'NIGHT DRESS NDEFU GAUN TRANSPARENT', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 833, 2, 1, 20000.00, 30000.00, 22000.00, NULL, NULL, NULL, 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 14:48:30', NULL),
(44472, 'NIGHT DRESS NZITO GAUN KIKOTI', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 190, NULL, 833, 2, 2, 20000.00, 30000.00, 22000.00, NULL, NULL, NULL, 'BLACK', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 14:49:30', NULL),
(44473, 'NIGHT DRESS PENSI & KIKOTI', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 833, 2, 2, 20000.00, 30000.00, 22000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44474, 'BOXER COTTON', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'JIADIBAO', NULL, NULL, 833, 2, 2, 3230.00, 7000.00, 4000.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-26 16:02:41', NULL),
(44475, 'BOXER WATOTO', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'A99LB', NULL, NULL, 833, 2, 11, 4666.00, 10000.00, 5500.00, NULL, NULL, 'L', 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-06 14:51:52', NULL),
(44476, 'HC PAD NDOGO', NULL, '6971116250549', NULL, NULL, NULL, NULL, 0, 'HUMAN CHERISH', NULL, NULL, 833, 2, 11, 3500.00, 4500.00, 4000.00, NULL, '2029-04-01', '290MM', 'WHT GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 14:12:26', NULL),
(44477, 'SOFT CARE  PAD', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'SOFT CARE', NULL, NULL, 833, 2, 16, 1625.00, 2500.00, 2000.00, NULL, '2028-10-01', NULL, 'PURPLE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-01 14:54:52', NULL),
(44478, 'CATHY PAD', NULL, '6976192900012', NULL, NULL, NULL, NULL, 0, 'CATHY', NULL, NULL, 833, 2, 3, 3500.00, 5000.00, 4000.00, NULL, '2029-05-01', '280MM', 'GREEN', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44479, 'FREESTYLE PAD', NULL, '6932853851109', NULL, NULL, NULL, NULL, 0, 'FREESTYLE', NULL, NULL, 833, 2, 4, 1500.00, 2500.00, 2000.00, NULL, '2027-11-01', NULL, 'BLUE', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-11 08:34:59', NULL),
(44480, 'O.P.I MSASA KUCHA', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'O.P.O.', NULL, NULL, 833, 5, 40, 550.00, 1000.00, 700.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-12-07 17:44:23', NULL),
(44481, 'SHENGFANG BEAUTY', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'F & L', NULL, NULL, 833, 3, 9, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(44482, 'WIX COCOA BUTTER', NULL, '6976797592629', NULL, 'FOR DRY SKINC', NULL, NULL, 0, 'WIX', 115, 117, 833, 0, 1, 12000.00, 20000.00, 15000.00, NULL, '2028-10-10', '120G', 'BROWN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-09 08:23:27', NULL),
(44483, 'WIX COCOA BUTTER 500ML', NULL, '697679592728', NULL, 'FOR DRY SKINC', NULL, NULL, 0, 'WIX', 115, 117, 833, 2, 3, 36000.00, 40000.00, 38500.00, NULL, '2029-08-14', '500ML', 'BROWN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-09 08:26:38', NULL),
(44484, 'PERLAY GOLDIE', NULL, '5280270018874', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PERLAY', 118, 119, 833, 2, 2, 13500.00, 15000.00, 14500.00, NULL, '2028-03-01', '280ML', 'BROW&BLACK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-09 09:30:06', NULL),
(44485, 'COCOA BUTTER', NULL, '45836001500', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'HOLLYWOOD', 120, 121, 833, 2, 1, 13000.00, 20000.00, 15000.00, NULL, NULL, '567G', 'RED&WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44486, 'PAPAYA', NULL, '5280270036946', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LDR', 118, 119, 833, 2, 2, 10000.00, 15000.00, 11500.00, NULL, '2028-02-01', '225GM', 'ORANGE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44487, 'CLERE COCOA BUTTER', NULL, '6001374081033', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CLERE', 115, 117, 833, 0, 5, 5900.00, 10000.00, 6500.00, NULL, '2028-07-01', '500ML', 'ORANGE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44488, 'VEET GOLD TURMERIC SUPER WHITEING500G', NULL, '6925267307904', NULL, 'NORMOL SKIN&DRY SKIN', NULL, NULL, 0, 'VEET GOLD', 115, 116, 833, 2, 1, 15000.00, 22000.00, 17500.00, NULL, NULL, '500G', 'WHITE&ORANGE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-09 09:27:08', NULL),
(44489, 'COCOA BUTTER', NULL, '79896653836', NULL, 'FOR DRY SKINC', NULL, NULL, 0, 'QEEN HELERN', 120, 121, 833, 2, 2, 20000.00, 28000.00, 22500.00, NULL, NULL, '225GM', 'TRANSPARENT', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44490, 'QUEEN ELIZABETH COCOA BUTTER', NULL, '6186000077021', NULL, 'FOR DRY SKIN', NULL, NULL, 0, 'QUEEN ELIZABETH', 118, 122, 833, 2, 1, 10000.00, 15000.00, 13500.00, NULL, '2028-03-01', '250ML', 'TRANSPARENT', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-09 15:35:59', NULL),
(44491, 'COCOA BUTTER', NULL, '618600077014', NULL, 'FOR DRY SKIN', NULL, NULL, 0, 'QUEEN ELIZABETH', 118, 122, 833, 2, 2, 18500.00, 25000.00, 20000.00, NULL, '2027-06-01', '500ML', 'TRANSPARENT', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44492, 'AMERICAN DREAM COCOA BUTTER500ML', NULL, '5035620043798', NULL, 'FOR DRY SKIN', NULL, NULL, 0, 'AMERICAN DREAM', 115, 116, 833, 2, 4, 20250.00, 35000.00, 25000.00, NULL, '2030-03-01', '500ML', 'YELLOW&BROWN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-09 09:29:10', NULL),
(44493, 'RICH NOURISHING', NULL, '4005808780570', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NIVEA', 115, 116, 833, 2, 1, 10000.00, 13000.00, 12000.00, NULL, '2027-08-01', '400ML', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44494, 'COCOA BUTTER', NULL, '6001051000364', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NIVEA', 115, 116, 833, 2, 1, 10000.00, 13000.00, 12000.00, NULL, '2027-05-01', '400ML', 'GOLD', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44495, 'CT+  CLEAR THERAPY', NULL, '9501101375925', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CT+', 115, 116, 833, 2, 1, 10000.00, 12000.00, 11000.00, NULL, '2027-12-01', '200ML', 'HALF WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-23 07:02:17', NULL),
(44496, 'GLUTA WHITE', NULL, '6182000129449', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'GANDOUR', 115, 116, 833, 2, 2, 6000.00, 8000.00, 7000.00, NULL, '2028-03-01', '125ML', 'GOLD', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-07 13:44:35', NULL),
(44497, 'B.B CLEAR', NULL, '6028050091117', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'B B CLEAR', 115, 116, 833, 2, 2, 26000.00, 28000.00, 27000.00, NULL, '2028-04-01', '320ML', 'GREEN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44498, 'ELIXIR LIGHT', NULL, '6028050108419', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'GLUTATHION', 115, 116, 833, 2, 1, 16000.00, 18000.00, 17000.00, NULL, '2027-06-01', '220ML', 'PINK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44499, 'CLAIR MEN', NULL, '9501101370166', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ANGEL COSMETIC', 115, 116, 833, 2, 2, 8000.00, 10000.00, 9000.00, NULL, '2027-09-01', '300ML', 'DARK BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44500, 'RICH NOURISHING', NULL, '4005808236879', NULL, 'DRY SKIN', NULL, NULL, 0, 'NIVEA', 115, 128, 833, 2, 1, 11000.00, 14000.00, 13000.00, NULL, '2028-01-01', '400ML', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-23 06:30:29', NULL),
(44501, 'RADIANT& BEAUTY', NULL, '6001051005161', NULL, 'DRY SKIN', NULL, NULL, 0, 'NIVEA', 115, 128, 833, 2, 4, 23000.00, 25000.00, 24000.00, NULL, '2029-12-01', '400ML', 'GOLD', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44502, 'ALOE VERA', NULL, '6001374037801', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'REVLON', 115, 128, 833, 2, 2, 10000.00, 12000.00, 11000.00, NULL, '2029-06-01', '600ML', 'GREEN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44503, 'BRONZE TONE', NULL, '6182000109724', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'GANDOUR', 115, 128, 833, 2, 1, 13000.00, 15000.00, 14000.00, NULL, NULL, '200ML', 'GOLD', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44504, 'COCOA RADIANT', NULL, '65656917126', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 115, 128, 833, 2, 3, 28000.00, 30000.00, 29000.00, NULL, '2026-04-01', '600ML', 'GOLD', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44505, 'DAILY BRIGHTENING', NULL, '8901030841125', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 115, 128, 833, 2, 2, 28000.00, 30000.00, 29000.00, NULL, '2028-11-01', '725ML', 'PINK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44506, 'VASELINE DAILY BRIGHTENING', NULL, '8901030913013', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 115, 128, 833, 2, 2, 28000.00, 30000.00, 29000.00, NULL, '2028-11-01', '725ML', 'PINK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-07 18:23:28', NULL),
(44507, 'RINJU BEAUTE REELLE', NULL, '697896010185', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'R&R COSMETICS', 115, 128, 833, 2, 3, 15000.00, 17000.00, 16000.00, NULL, '2029-01-01', '473ML', 'GOLD', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-09 18:54:33', NULL),
(44508, 'COCOA RADIANT', NULL, '6161115174049', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 115, 128, 833, 2, 0, 6000.00, 8000.00, 7000.00, NULL, '2028-01-01', '200ML', 'GOLD', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-28 12:14:02', NULL),
(44509, 'MEN COOLING HYDRATION', NULL, '6161115175244', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 115, 128, 833, 2, 3, 6000.00, 8000.00, 7000.00, NULL, '2029-01-01', '200ML', 'BLACK BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44510, 'MEN COOLING', NULL, '6164004675580', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 115, 128, 833, 2, 2, 10000.00, 12000.00, 11000.00, NULL, '2027-11-01', '400ML', 'BLACK BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-07 18:29:43', NULL),
(44511, 'AMARA COCONUT MOISTURIZING LOTION 600ML', NULL, '6161100044715', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AMARA', 115, 128, 833, 2, 1, 8000.00, 10000.00, 9000.00, NULL, '2029-07-01', '600ML', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-09 06:43:49', NULL),
(44512, 'FOR MEN MOISTURIZING', NULL, '6161100043671', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'AMARA', 115, 128, 833, 2, 1, 7200.00, 8000.00, 7500.00, NULL, '2030-03-01', '400ML', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44513, 'TURMERIC SUPER WHITEING', NULL, '600925267750617', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VEET GOLD', 115, 128, 833, 2, 2, 12000.00, 18000.00, 13500.00, NULL, '2027-10-01', '300ML', 'GOLD', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44514, 'MEN COOLING', NULL, '6164675559', NULL, 'NORMAL TO DRY SKIN', NULL, NULL, 0, 'VASELINE', 115, 128, 833, 2, 2, 5136.00, 7000.00, 6000.00, NULL, '2027-07-01', '200ML', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44515, 'MEN COOLING', NULL, '6164675580', NULL, 'NORMAL TO DRY SKIN', NULL, NULL, 0, 'VASELINE', 115, 128, 833, 2, 2, 8500.00, 12000.00, 9500.00, NULL, '2027-11-01', '400ML', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-01 14:46:48', NULL),
(44516, 'TURMERIC SUPER WHITEING', NULL, '6925267306112', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VEET GOLD', 131, 132, 833, 2, 3, 20000.00, 30000.00, 21500.00, NULL, '2028-10-01', '100G', 'WHITE & ORANGE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44517, 'DR DAVEY LICORICE ROOT 30ML', NULL, '6921199117550', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DR. DAVEY', 131, 133, 833, 2, 6, 8000.00, 15000.00, 9500.00, NULL, '2030-01-01', '30ML', 'GREEN & WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-09 07:38:58', NULL),
(44518, 'JOHNSONS BABY OIL 125ML', NULL, '8991111101323', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'JOHNSON\'S', 2, 139, 833, 2, 2, 5375.00, 8000.00, 6500.00, NULL, '2029-01-01', '125ML', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-09 09:05:45', NULL),
(44519, 'JOHNSONS BABY OIL 200ML', NULL, '8991111101330', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'JOHNSON\'S', 2, 139, 833, 2, 2, 8000.00, 10000.00, 9500.00, NULL, '2029-05-01', '200ML', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-09 09:07:21', NULL),
(44520, 'SKIN LUXY VITAMIN C LICORICE ROOT', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SKIN LUXY', 2, 139, 833, 2, 2, 20000.00, 40000.00, 21500.00, NULL, '2028-03-01', '300ML', 'GOLD', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-09 09:37:26', NULL),
(44521, 'TURMERIC SUPER WHITEING', NULL, '69252673058005', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VEET GOLD', 2, 139, 833, 2, 1, 15000.00, 15000.00, 16500.00, NULL, '2030-12-01', 'ML300', 'GOLD', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44522, 'TURMERIC SUPER WHITEING', NULL, '6925267305436', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VEET GOLD', 2, 139, 833, 2, 1, 17500.00, 45000.00, 19000.00, NULL, '2026-12-01', '1000ML', 'GOLD', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44523, 'COCONUT OIL', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MINARA', 2, 139, 833, 2, 8, 1541.00, 2500.00, 2000.00, NULL, '1905-07-20', '150ML', 'GREEN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-26 16:02:41', NULL),
(44524, 'EXTRA VIRGIN', NULL, '6203029280062', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ACTIVE MAMA', 2, 139, 833, 2, 2, 6000.00, 8000.00, 7500.00, NULL, '2029-05-01', '120ML', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-01 11:39:04', NULL),
(44525, 'PARACHUTE COCONUT', NULL, '8901088747356', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'EXPORT NEW PACK', 2, 139, 833, 2, 2, 3500.00, 5000.00, 4000.00, NULL, '2027-04-01', '275ML', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-26 14:56:10', NULL),
(44526, 'DOVE GENTLE SCRUB EXFOLIATING', NULL, '8712561615242', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 2, 9500.00, 15000.00, 12000.00, NULL, '2028-08-01', '500ML', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-09 13:39:48', NULL),
(44527, 'DOVE DEEPLY NOURISHING', NULL, '8999999042479', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 134, 144, 833, 2, 2, 15000.00, 25000.00, 17500.00, NULL, NULL, '1L', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-12-09 13:51:42', NULL),
(44528, 'ALOE VERA', NULL, '8964003696504', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'NAOMI', 134, 145, 833, 2, 2, 10000.00, 20000.00, 21500.00, NULL, '2027-10-01', '1000ML', 'GREEN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44529, 'PAPAYA', NULL, '5280270042718', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DHIN DHIN', 134, 145, 833, 2, 3, 16666.00, 25000.00, 18500.00, NULL, '2028-08-01', '1000ML', 'GOLD', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-11 08:34:57', NULL),
(44530, 'COCOA BUTTER', NULL, '6001374059803', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SATISKIN', 134, 144, 833, 2, 2, 8500.00, 15000.00, 10000.00, NULL, '2029-06-01', '1L', 'BROWN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:57', '2026-11-26 14:56:10', NULL),
(44531, 'ALOE VERA', NULL, '6858475416055', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'COSMO', 134, 144, 833, 2, 0, 14000.00, 18000.00, 15500.00, NULL, '2027-07-01', '1000ML', 'GREEN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-20 15:52:10', NULL),
(44532, 'PAPAYA', NULL, '8901162005167', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ODEON', 134, 144, 833, 2, 0, 12000.00, 16000.00, 13500.00, NULL, '2029-01-01', '100ML', 'GOLD', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-12 12:37:55', NULL),
(44533, 'ASANTEE TAMARIND', NULL, '8855753000010', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ASANTEE', 134, 147, 833, 2, 4, 2500.00, 3500.00, 2800.00, NULL, '2030-11-01', '125G', 'BROWN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-12-09 14:31:05', NULL),
(44534, 'EXFOLIATING BODY POLISH', NULL, '11111022676', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'DOVE', 149, 150, 833, 2, 1, 20000.00, 25000.00, 21500.00, NULL, NULL, '298G', 'PITCH & WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44535, 'ROYALE BLUE', NULL, '614514060193', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RASASI', 134, 152, 833, 2, 3, 4500.00, 7000.00, 6500.00, NULL, '2030-12-01', '200ML', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44536, 'MARYAM', NULL, '4312345677707', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MARYAM', 134, 152, 833, 2, 2, 4500.00, 7000.00, 6500.00, NULL, '2028-09-01', '150ML', 'GRAY', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44537, 'MAYAR 200ml', NULL, '6290360593258', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 152, 833, 2, 5, 4500.00, 7000.00, 5500.00, NULL, '2029-11-01', '200ML', 'PINK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-12-09 12:08:30', NULL),
(44538, 'MOUSUF', NULL, '6295199790137', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ARD AL ZAAFARAN', 134, 152, 833, 2, 5, 4500.00, 7000.00, 5500.00, NULL, '2030-05-01', '200ML', 'BROWN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44539, 'MARYAM', NULL, '6390902023738', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MARYAM', 134, 152, 833, 2, 1, 5000.00, 7000.00, 6500.00, NULL, '2029-07-01', '200ML', 'GRAY', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 10:49:58', NULL),
(44540, 'MONACO', NULL, '6291108521175', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'EMPER', 134, 152, 833, 2, 2, 4500.00, 7000.00, 5500.00, NULL, '2030-10-01', '200ML', 'GOLD', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-12-01 14:46:48', NULL),
(44541, 'AMEER AL OUD', NULL, '6291106488227', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 152, 833, 2, 2, 4500.00, 7000.00, 5500.00, NULL, '2028-08-01', '200ML', 'CREAM&BROWN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44542, 'BARAKKAT ROUGE 540', NULL, '6291108321188', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PENDORA SCENTS', 134, 152, 833, 2, 1, 4500.00, 7000.00, 5500.00, NULL, '2029-10-01', '200ML', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44543, 'PURE BLACK 200ml', NULL, '5414666008822', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CREATION LAMIS', 134, 152, 833, 2, 3, 4500.00, 7000.00, 5500.00, NULL, '2028-01-01', '200ML', 'BLACK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-12-09 12:11:49', NULL),
(44544, 'BADEE AL OUD', NULL, '6291108734865', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 152, 833, 2, 1, 4500.00, 7000.00, 5500.00, NULL, '2029-11-01', '200ML', 'BLACK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44545, 'RAMZ LATTAFA', NULL, '6291108735312', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 152, 833, 2, 3, 4500.00, 7000.00, 5500.00, NULL, '2029-08-01', '200ML', 'BROWN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44546, 'FIGHTING TEMPTATION', NULL, '614514060131', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'RASASI', 134, 152, 833, 2, 1, 5333.00, 7000.00, 6500.00, NULL, '2027-01-01', '200ML', 'BROWN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-12-09 11:10:48', NULL),
(44547, 'BARAKKAT ROUGE 540', NULL, '6291106488203', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'FRAGRANCE WORLD', 134, 153, 833, 2, 3, 20000.00, 45000.00, 23000.00, NULL, '2029-10-01', '100ML', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44548, 'MARYAM', NULL, '3459216555748', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MARYAM', 134, 153, 833, 2, 0, 22400.00, 38000.00, 25000.00, NULL, '2028-08-01', '100ML', 'GRAY', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-12-09 10:22:57', NULL),
(44549, 'MARQUIS', NULL, '3700082500074', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'REMY MAQUIS', 134, 153, 833, 2, 1, 30000.00, 50000.00, 33000.00, NULL, NULL, '60ML', 'RED', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44550, 'GLOBAL MAN', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CARING', 134, 153, 833, 2, 2, 10000.00, 20000.00, 12500.00, NULL, NULL, '100ML', 'GRAY & WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-12-09 12:26:03', NULL),
(44551, 'ISSEY MIYAKE', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'EXPO', 134, 153, 833, 2, 3, 4000.00, 10000.00, 5500.00, NULL, '2028-05-01', '150ML', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44552, 'DARK FEVER', NULL, '5414666010061', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CREATION LAMIS', 134, 153, 833, 2, 1, 13000.00, 25000.00, 16000.00, NULL, '2027-02-01', '100ML', 'BLACK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44553, 'MOUSUF WARDI', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'LATTAFA', 134, 153, 833, 2, 1, 22000.00, 35000.00, 25000.00, NULL, '2029-02-01', '100ML', 'PINK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44554, 'CASABLANCA WHITE&PULPLE', NULL, '8992832183117', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PRISKILA', 134, 153, 833, 2, 2, 6000.00, 10000.00, 9000.00, NULL, '2028-06-01', '100ML', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-12-09 11:39:29', NULL),
(44555, 'PACO RABANNE INVITUS', NULL, '3349668515660', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PUIG FRANCE', 134, 153, 833, 2, 2, 12000.00, 25000.00, 15000.00, NULL, '2028-09-01', '100ML', 'BLACK & GRAY', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-12-09 11:23:18', NULL),
(44556, 'UDV FOR MEN', NULL, '3326240816698', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ULRIC DE VARENS', 134, 153, 833, 2, 2, 18000.00, 28000.00, 21000.00, NULL, NULL, '100ML', 'BLACK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-12-09 11:32:19', NULL),
(44557, 'SHALIS MAN', NULL, '3700082500418', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'REMY MAQUIS', 134, 153, 833, 2, 1, 22000.00, 28000.00, 25000.00, NULL, NULL, '80%VOL', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44558, 'PORTIAM PETROLEUM JELLY UNSCENTE 250MLD', NULL, '6009880883134', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PORTIA M', 134, 156, 833, 2, 11, 6500.00, 15000.00, 9500.00, NULL, '2027-07-01', '250ML', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-12-09 09:00:58', NULL),
(44559, 'PORTIAM PETROLEUM JELLY UNSCENTED', NULL, '6009712460182', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'PORTIA M', 134, 156, 833, 2, 8, 8960.00, 20000.00, 10500.00, NULL, '2027-07-01', '500ML', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-12-09 08:59:09', NULL),
(44560, 'PETROLEUM JELLY', NULL, '6001011321133', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'JOHNSON\'S', 134, 156, 833, 2, 2, 7500.00, 7000.00, 9500.00, NULL, '2029-01-01', '250ML', 'PINK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44561, 'JOHNSON PETROLEUM JELLY UNSCENTED 250ML', NULL, '6001011321126', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'JOHNSON\'S', 134, 156, 833, 2, 2, 7500.00, 7000.00, 9500.00, NULL, '2029-02-01', '250ML', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-12-09 08:57:20', NULL),
(44562, 'JOHNSON PETROLEUM JELLY UNSCENTED  100ML', NULL, '60052360', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'JOHNSON\'S', 134, 156, 833, 2, 3, 4000.00, 6000.00, 5500.00, NULL, '2029-01-01', '100ML', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-12-09 09:00:05', NULL),
(44563, 'COCOA BUTTER', NULL, '6009602764246', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CREZ', 134, 156, 833, 2, 1, 10000.00, 15000.00, 11500.00, NULL, '2028-03-01', '1L', 'BROWN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44564, 'HERBAL JELLY', NULL, '6161107224394', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MOVIT', 134, 156, 833, 2, 1, 2500.00, 3500.00, 4000.00, NULL, '2028-11-01', '100G', 'GREEN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44565, 'BABY CARE', NULL, '6203005140007', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CARESONS', 134, 156, 833, 2, 1, 292.00, 500.00, 300.00, NULL, '2029-05-01', '25G', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44566, 'BABY CARE', NULL, '6203005140014', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CARESONS', 134, 156, 833, 2, 6, 583.00, 1500.00, 650.00, NULL, '2029-01-01', '55G', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44567, 'BLUE SEAL  ALOE VERA', NULL, '6161115174162', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'VASELINE', 134, 156, 833, 2, 2, 6000.00, 8000.00, 7500.00, NULL, '2028-09-01', '240ML', 'GREEN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:58', '2026-11-11 08:34:58', NULL),
(44568, 'HAIR POMADE SULPHUR', NULL, '6161107223434', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MOVIT', 134, 156, 833, 2, 1, 1700.00, 2500.00, 2000.00, NULL, '2028-06-01', '50G', 'YELLOW', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-09 18:54:33', NULL),
(44569, 'HAIR POMADE SULPHUR', NULL, '6161107223441', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MOVIT', 134, 156, 833, 2, 7, 5000.00, 7000.00, 6000.00, NULL, '2028-05-01', '200G', 'YELLOW', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 08:11:56', NULL),
(44570, 'HAIR FOOD AVOCADO OIL', NULL, '6161107223465', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MOVIT', 134, 156, 833, 2, 1, 5000.00, 7000.00, 6000.00, NULL, '2028-04-01', '200G', 'GREEN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 08:14:43', NULL),
(44571, 'SOUL MATE50G', NULL, '6156000033969', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SOUL MATE', 134, 156, 833, 2, 6, 2500.00, 3500.00, 3000.00, NULL, '2028-02-01', '50G', 'BLACK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 08:32:50', NULL),
(44572, 'SOUL MATE', NULL, '6156000033976', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SOUL MATE', 134, 156, 833, 2, 6, 3500.00, 6000.00, 4000.00, NULL, '2028-03-01', '100G', 'BLACK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 08:31:50', NULL),
(44573, 'SOUL MATE 200G', NULL, '6156000033990', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SOUL MATE', 134, 156, 833, 2, 4, 7000.00, 10000.00, 8500.00, NULL, '2027-07-01', '200G', 'BLACK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 08:33:28', NULL),
(44574, 'SOUL MATE155G', NULL, '6156000033860', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SOUL MATE', 134, 156, 833, 2, 5, 2500.00, 7000.00, 3500.00, NULL, '2029-02-01', '155G', 'GREEN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 08:30:34', NULL),
(44575, 'KUZA', NULL, '074867679389', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'INDIAN HEMP', 134, 156, 833, 2, 6, 4700.00, 7000.00, 5000.00, NULL, NULL, '56G', 'BROWN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 08:19:18', NULL),
(44576, 'KUZA 113G', NULL, '74867781075', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'INDIAN HEMP', 6, 156, 833, 2, 4, 7000.00, 9000.00, 8500.00, NULL, NULL, '113G', 'BROWN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 08:21:17', NULL),
(44577, 'VIRGIN', NULL, '6156000003818', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ADEFOLORUNSHO', 134, 158, 833, 2, 4, 3650.00, 4500.00, 4000.00, NULL, '2028-07-01', '55G', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-11-11 08:34:59', NULL),
(44578, 'ALL SUN ULTRA AQUA HAIR WAX', NULL, '8697440091464', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'ALESSAKOZMETIK', 134, 159, 833, 2, 4, 6000.00, 8000.00, 7500.00, NULL, '2031-02-01', '175ML', 'RED', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-11-30 09:11:59', NULL),
(44579, 'CURL ACTIVATOR', NULL, '616107220341', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MOVIT', 134, 159, 833, 2, 1, 3500.00, 5000.00, 4500.00, NULL, '2027-11-01', '360G', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-11-11 08:34:59', NULL),
(44580, 'CURL ACTIVATOR', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SHINE & LOVELY', 134, 159, 833, 2, 1, 5000.00, 10000.00, 6500.00, NULL, '2027-03-01', '500G', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-11-11 08:34:59', NULL),
(44581, 'AFRO GEL 60G', NULL, '6203047232005', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'TRESSA', 134, 159, 833, 2, 4, 1000.00, 2000.00, 1500.00, NULL, '2028-06-01', '60G', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 08:43:03', NULL),
(44582, 'AFRO GEL 115G', NULL, '6203047231992', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'TRESSA', 134, 159, 833, 2, 7, 2000.00, 2500.00, 2300.00, NULL, '2028-07-01', '115G', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 08:43:38', NULL),
(44583, 'OLIVE OIL HAIR OIL 250ML', NULL, '6975208180004', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'OLIVE', 30, 159, 833, 2, 3, 3666.00, 6000.00, 4500.00, NULL, '2031-10-01', '250ML', 'GREEN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 12:49:31', NULL),
(44584, 'SOFRIFREE GEL ACTIVATOR 250ML', NULL, '5017857070860', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'M & M PRODUCT', 27, 159, 833, 2, 2, 5500.00, 8000.00, 6500.00, NULL, '2029-09-01', '250ML', 'GREEN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-07 18:09:25', NULL),
(44585, 'EASY WAVES 250ML', NULL, '6005088000120', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'M & M PRODUCT', 31, 164, 833, 2, 7, 5000.00, 7000.00, 6500.00, NULL, '2028-03-01', '250ML', 'MAROON', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 09:08:48', NULL),
(44586, 'BLOW OUT 250ML', NULL, '616762145820', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'STA SOF FRO', 134, 164, 833, 2, 2, 5000.00, 6000.00, 5000.00, NULL, '2028-08-01', '250ML', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 09:11:38', NULL),
(44587, 'TCB NATURAL 212g', NULL, '6161100884267', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'TCB', 31, 164, 833, 2, 1, 4500.00, 6500.00, 5000.00, NULL, '2030-06-01', '212G', 'GOLD', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 09:29:57', NULL),
(44588, 'SOFRIFREE', NULL, '5017857071461', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'SOFRIFREE', 134, 164, 833, 2, 2, 3500.00, 7000.00, 4000.00, NULL, '2027-01-01', '250ML', 'GREEN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-11-11 08:34:59', NULL),
(44589, 'RADIANT', NULL, '6161107223397', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MOVIT', 134, 164, 833, 2, 0, 3250.00, 5000.00, 4000.00, NULL, '2027-09-01', '150G', 'CARROT', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-11-18 13:12:49', NULL),
(44590, 'LORYS 1000G', NULL, '6164003115452', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'STHER', 35, 166, 833, 2, 4, 6000.00, 9000.00, 7500.00, NULL, NULL, '1000G', 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 09:33:59', NULL),
(44591, 'EGGS SHAMPOO 500ML', NULL, '6921199160761', NULL, 'NORMAL HAIR', NULL, NULL, 0, 'ROUSHUN', 134, 167, 833, 2, 4, 3500.00, 6000.00, 4000.00, NULL, '2029-10-01', '500ML', 'YELLOW', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 09:35:22', NULL),
(44592, '3Q BEAUTY LIPSTICK MATTE', NULL, '6975649929965', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MATTE LIP STICK', 134, 168, 833, 2, 5, 2000.00, 5000.00, 3500.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-07 15:29:56', NULL),
(44593, 'MATTE LIPSTICK IMAN OF NOBLE', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'IMAN OF NOBLE', 134, 170, 833, 2, 3, 1000.00, 2000.00, 1500.00, NULL, NULL, NULL, 'MIX', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-07 15:29:04', NULL),
(44594, 'MATTE LIPGLOSS CONFIDENCE IS KEY', NULL, NULL, NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'CONFIDENCE IS KEY', 134, 171, 833, 2, 1, 1600.00, 2500.00, 2000.00, NULL, NULL, NULL, 'RED', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-07 15:28:33', NULL),
(44595, 'PEARL MAX BLUE &PINK', NULL, '6970210062461', NULL, NULL, NULL, NULL, 0, 'UREMBO', 175, NULL, 833, 2, 8, 3500.00, 7000.00, 5000.00, NULL, NULL, NULL, 'BLUE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-06 10:58:43', NULL),
(44596, 'KARITE EYELINER PENCIL MIX', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 5, 4000.00, 6000.00, 5000.00, NULL, NULL, NULL, 'PINK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-07 16:55:25', NULL),
(44597, 'M,N EYEBROW PENCIL', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'UREMBO', NULL, NULL, 833, 2, 8, 500.00, 1000.00, 700.00, NULL, NULL, NULL, 'BLACK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-07 16:54:34', NULL),
(44598, 'HAIR DYE', NULL, '6161107220761', NULL, 'ALL SKIN TYPE', NULL, NULL, 0, 'MOVIT', 177, 178, 833, 2, 4, 1666.00, 2500.00, 2000.00, NULL, '2028-04-01', '30ML', 'BLACK', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-11-11 08:34:59', NULL),
(44599, 'YARRISON 3R SHIRT', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'YARRISON', 189, NULL, 833, 2, 4, 7000.00, 10000.00, 8500.00, NULL, NULL, 'L', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-07 14:39:59', NULL),
(44600, 'VEST YARRISON', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'YARRISON', 189, NULL, 833, 2, 2, 5000.00, 10000.00, 7500.00, NULL, NULL, 'L', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-07 14:36:03', NULL),
(44601, 'WICTON VEST', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'YARRISON', 189, NULL, 833, 2, 2, 3500.00, 5000.00, 4000.00, NULL, NULL, 'XL', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-07 14:42:03', NULL),
(44602, 'VEST', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'WICTQN', 189, NULL, 833, 2, 2, 2700.00, 6000.00, 3500.00, NULL, NULL, 'M', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-07 14:43:25', '2026-12-07 14:43:25'),
(44603, 'VEST', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'SUPER VICTAN', 189, NULL, 833, 2, 1, 3333.00, 7000.00, 5000.00, NULL, NULL, 'XL', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-07 14:43:34', '2026-12-07 14:43:34'),
(44604, 'VEST', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'SUPER VICTAN', 189, NULL, 833, 2, 1, 3333.00, 7000.00, 5000.00, NULL, NULL, 'L', 'WHITE', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-07 14:19:20', '2026-12-07 14:19:20');
INSERT INTO `products` (`id`, `name`, `item_code`, `barcode`, `barcode_symbology`, `description`, `discount_type`, `discount_value`, `product_type`, `brand`, `category_id`, `subcategory_id`, `unit_id`, `min_quantity`, `quantity`, `purchase_price`, `selling_price`, `wholesale_price`, `invoice_number`, `expire_date`, `size`, `color`, `image`, `store_id`, `shop_id`, `admin_id`, `selling_type`, `sync_status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(44605, 'BOXER SET', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'A99LB', NULL, NULL, 833, 2, 2, 4666.00, 7000.00, 5500.00, NULL, NULL, 'XXL', 'MIX', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-07 18:09:25', NULL),
(44606, 'HC PAD KUBWA', NULL, '6971116250532', NULL, NULL, NULL, NULL, 0, 'HUMAN CHERISH', NULL, NULL, 833, 2, 5, 3693.00, 4500.00, 4000.00, NULL, '2029-04-01', '338MM', 'WHT GREEN', NULL, NULL, 4, 4, NULL, 0, '2026-11-11 08:34:59', '2026-12-07 14:12:48', NULL),
(44607, 'bqtuqer', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 131, NULL, 833, 1, 3, 33000.00, 40000.00, 35000.00, NULL, '2030-05-13', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 12:46:16', '2026-11-23 12:56:03', NULL),
(44608, 'SIMPLE HYDRATING LIGHT MOISTURISER', NULL, '5011451103931', NULL, NULL, NULL, NULL, 0, NULL, 131, NULL, 833, 1, 3, 13000.00, 25000.00, 15000.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 12:46:16', '2026-12-03 14:00:21', NULL),
(44609, 'EGYPTIAN MAGIC WHITENING', NULL, '8858696700278', NULL, NULL, NULL, NULL, 0, NULL, 46, NULL, 833, 1, 3, 7000.00, 15000.00, 9000.00, NULL, '2031-06-10', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 12:46:16', '2026-12-03 05:36:44', NULL),
(44610, 'FIXDERMA SHADOW SPF 50+', NULL, '8906058336523', NULL, NULL, NULL, NULL, 0, NULL, 124, NULL, 833, 1, 4, 20000.00, 35000.00, 24000.00, NULL, '2029-07-11', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 12:46:16', '2026-11-23 12:56:03', NULL),
(44611, 'FRESH$GLOW', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 120, NULL, 833, 1, 2, 15000.00, 30000.00, 18000.00, NULL, '2029-09-01', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:46', '2026-12-01 16:27:04', NULL),
(44612, 'PRO WHITE TURMERIC', NULL, '6009647552341', NULL, NULL, NULL, NULL, 0, NULL, 11, NULL, 833, 1, 2, 18000.00, 25000.00, 20000.00, NULL, '2029-09-26', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:46', '2026-11-23 14:52:30', NULL),
(44613, 'GLOW PLUS', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 11, NULL, 833, 1, 2, 25000.00, 35000.00, 27500.00, NULL, '2030-08-06', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:46', '2026-11-23 14:52:30', NULL),
(44614, 'TURMERIC SUPER WHITENING( 200ML)', NULL, '6925267305399', NULL, NULL, NULL, NULL, 0, NULL, 11, NULL, 833, 1, 1, 7000.00, 10000.00, 8500.00, NULL, '2030-05-25', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:46', '2026-12-09 09:48:29', NULL),
(44615, 'VEET GOLDTURMERIC SUPER WHITENING( 300ML)', NULL, '6925267506109', NULL, NULL, NULL, NULL, 0, NULL, 11, NULL, 833, 1, 4, 11000.00, 15000.00, 12500.00, NULL, '2031-08-09', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-12-09 09:52:14', NULL),
(44616, 'VASELINE MEN EXTRA STRENGTH(200ML)', NULL, '6161115175268', NULL, NULL, NULL, NULL, 0, NULL, 42, NULL, 833, 1, 4, 5500.00, 8000.00, 6500.00, NULL, '2029-03-15', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-11-23 14:52:30', NULL),
(44617, 'VASELINE MEN EXTRA HYDRATION(400ML)', NULL, '6164004675597', NULL, NULL, NULL, NULL, 0, NULL, 42, NULL, 833, 1, 2, 8500.00, 12000.00, 9500.00, NULL, '2027-04-01', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-12-07 18:28:15', NULL),
(44618, 'CERAVE DAILY MOISTURIZING(237ML)', NULL, '3606000537743', NULL, NULL, NULL, NULL, 0, NULL, 42, NULL, 833, 1, 2, 50000.00, 60000.00, 53000.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-11-23 14:52:30', NULL),
(44619, 'FOREVER YOUNG(300ML)', NULL, '9501101377097', NULL, NULL, NULL, NULL, 0, NULL, 115, NULL, 833, 1, 0, 13000.00, 18000.00, 14500.00, NULL, '2028-07-23', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-12-09 04:45:54', NULL),
(44620, 'NIVEA MEN COOL KICK( 400ML)', NULL, '6001051000821', NULL, NULL, NULL, NULL, 0, NULL, 115, NULL, 833, 1, 3, 11000.00, 15000.00, 12000.00, NULL, '2029-04-01', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-11-23 14:52:30', NULL),
(44621, 'VASELINE DRY SKIN REPAIR', NULL, '6161115174056', NULL, NULL, NULL, NULL, 0, NULL, 115, NULL, 833, 1, 4, 8500.00, 13000.00, 9500.00, NULL, '2029-10-20', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-11-23 14:52:30', NULL),
(44622, 'PALMERS COCOA BUTTER MEN (400)', NULL, '010181045653', NULL, NULL, NULL, NULL, 0, NULL, 115, NULL, 833, 1, 4, 18000.00, 35000.00, 20000.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-12-07 18:13:24', NULL),
(44623, 'EGGY SKIN (200)', NULL, '6181100740790', NULL, NULL, NULL, NULL, 0, NULL, 115, NULL, 833, 1, 2, 10000.00, 15000.00, 12500.00, NULL, '2028-08-01', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-11-23 14:52:30', NULL),
(44624, 'SIMPLE REFRESHING FACIAL WASH (150ml)', NULL, '5011451103863', NULL, NULL, NULL, NULL, 0, NULL, 4, NULL, 833, 1, 2, 13000.00, 25000.00, 14500.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-11-23 14:52:30', NULL),
(44625, 'SIMPLE GLOW FACIAL WASH( 150ML)', NULL, '8717163866924', NULL, NULL, NULL, NULL, 0, NULL, 4, NULL, 833, 1, 2, 13000.00, 25000.00, 14500.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-11-23 14:52:30', NULL),
(44626, 'VASELINE BLUESEAL COCOA BUTTER (240ML)', NULL, '6161115171833', NULL, NULL, NULL, NULL, 0, NULL, 115, NULL, 833, 1, 5, 6000.00, 8000.00, 7000.00, NULL, '2029-05-22', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-12-05 13:29:08', NULL),
(44627, 'VASELINE BLUESEAL ORIGINAL(240ML)', NULL, '6161115171857', NULL, NULL, NULL, NULL, 0, NULL, 115, NULL, 833, 1, 6, 6000.00, 8000.00, 7000.00, NULL, '2029-10-13', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-11-23 14:52:30', NULL),
(44628, 'VASELINE BLUESEAL ORIGINAL(95ML)', NULL, '61614185', NULL, NULL, NULL, NULL, 0, NULL, 115, NULL, 833, 1, 6, 2500.00, 4000.00, 3000.00, NULL, '2029-08-19', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-11-23 14:52:30', NULL),
(44629, 'VASELINE BLUESEAL JELLY COCOA (95ML)', NULL, '61614208', NULL, NULL, NULL, NULL, 0, NULL, 115, NULL, 833, 1, 4, 2500.00, 4000.00, 3000.00, NULL, '2029-06-18', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-12-09 18:54:33', NULL),
(44630, 'PROTEX MEN SPORT(150G)', NULL, '6001067104155', NULL, NULL, NULL, NULL, 0, NULL, 1, NULL, 833, 1, 5, 3000.00, 5000.00, 3500.00, NULL, '2028-03-01', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-23 14:37:47', '2026-12-09 18:54:33', NULL),
(44631, 'NIVEA', NULL, NULL, NULL, NULL, NULL, NULL, 0, '20\"LARGE', 189, NULL, 833, 1, 4, 1000.00, 2000.00, 1500.00, NULL, '2026-11-23', NULL, NULL, NULL, NULL, 5, 11, NULL, 0, '2026-11-23 15:22:58', '2026-12-07 14:14:38', '2026-12-07 14:14:38'),
(44632, 'COSMO VITAMIN C', NULL, '6295199809440', NULL, NULL, NULL, NULL, 0, 'COSMO', 83, NULL, 833, 0, 0, 15000.00, 18000.00, 16500.00, NULL, '2028-06-01', '1000ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-28 09:42:47', NULL),
(44633, 'COSMO PASSION FRUIT', NULL, '6295199809426', NULL, NULL, NULL, NULL, 0, 'COSMO', 83, NULL, 833, 0, 0, 15000.00, 18000.00, 16500.00, NULL, '2029-05-05', '1000ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-12-04 14:51:50', NULL),
(44634, 'COSMO TROPICAL PAPAYA', NULL, '6294015121988', NULL, NULL, NULL, NULL, 0, 'COSMO', 83, NULL, 833, 0, 0, 15000.00, 18000.00, 16500.00, NULL, '2029-04-08', '1000ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-30 10:18:31', NULL),
(44635, 'COSMO CHERRY BLOSSOM', NULL, '6294015144819', NULL, NULL, NULL, NULL, 0, 'COSMO', 83, NULL, 833, 0, 0, 15000.00, 18000.00, 16500.00, NULL, '2029-02-26', '1000ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-12-06 12:52:22', NULL),
(44636, 'COSMO COCO VANILLA', NULL, '6295199809433', NULL, NULL, NULL, NULL, 0, 'COSMO', 83, NULL, 833, 0, 0, 15000.00, 18000.00, 16500.00, NULL, '2029-06-05', '1000ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-26 10:58:32', NULL),
(44637, 'SHOWER TO SHOWER FRESH GLOW', NULL, '6001374079702', NULL, NULL, NULL, NULL, 0, 'SHOWET TO SHOWER', 83, NULL, 833, 0, 1, 8500.00, 12000.00, 9500.00, NULL, '2029-03-03', '500ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44638, 'BLUE MAGIC 34OG', NULL, '075610157109', NULL, NULL, NULL, NULL, 0, 'RUE BROCA', 26, NULL, 833, 3, 1, 12000.00, 15000.00, 13000.00, NULL, NULL, '340G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-12-09 18:54:33', NULL),
(44639, 'BLACK SEED 200ML', NULL, '6291069704037', NULL, NULL, NULL, NULL, 0, 'VATIKA', 30, NULL, 833, 2, 2, 6500.00, 10000.00, 7500.00, NULL, '2028-01-01', '200ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-12-06 09:04:03', NULL),
(44640, 'LORYS GARLIC 500G', NULL, '6161112830177', NULL, NULL, NULL, NULL, 0, 'ROUSHUN', 134, NULL, 833, 0, 2, 3500.00, 6000.00, 4500.00, NULL, '2030-10-06', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-12-06 09:33:14', NULL),
(44641, 'MEGA GROWTH TREATMENT', NULL, '6161100880733', NULL, NULL, NULL, NULL, 0, 'MEGA GROWTH', 35, NULL, 833, 2, 3, 8500.00, 12000.00, 9500.00, NULL, NULL, '250G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44642, 'ALLSUN ULTRA AQUA', NULL, '869740091532', NULL, NULL, NULL, NULL, 0, 'ALESSAKOZMETIK', 27, NULL, 833, 2, 0, 3500.00, 5000.00, 4000.00, NULL, '2031-02-11', '50ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-12-06 12:59:01', NULL),
(44643, 'SOFNFREE STYLING GEL 125ML', NULL, '60024855', NULL, NULL, NULL, NULL, 0, 'SOFRIFREE', 27, NULL, 833, 2, 4, 3500.00, 5000.00, 4000.00, NULL, '2030-03-31', '125ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-12-06 12:59:01', NULL),
(44644, 'MOVIT HAIR GEL 150G', NULL, '6161107220242', NULL, NULL, NULL, NULL, 0, 'SOFRIFREE', 27, NULL, 833, 0, 4, 3250.00, 5000.00, 3800.00, NULL, '2028-08-31', '150G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-12-06 08:48:47', NULL),
(44645, 'LEGANO TURMERC', NULL, '8856680001002', NULL, NULL, NULL, NULL, 0, 'LEGANO', 79, NULL, 833, 1, 3, 8000.00, 10000.00, 9000.00, NULL, '2027-01-10', '750ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44646, 'ASANTEE TAMARIND SALT SPA', NULL, '8858741900675', NULL, NULL, NULL, NULL, 0, 'ASANTEE', 79, NULL, 833, 0, 3, 9000.00, 12000.00, 9500.00, NULL, '2031-04-10', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-12-06 06:02:45', NULL),
(44647, 'DOVE INVISIBLE DRY', NULL, '8909106028326', NULL, NULL, NULL, NULL, 0, 'DOVE', 134, NULL, 833, 2, 3, 10000.00, 15000.00, 11000.00, NULL, '2029-06-10', '250ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44648, 'DOVE ADVANCE CARE GO FRESH', NULL, '8909106028333', NULL, NULL, NULL, NULL, 0, 'DOVE', 134, NULL, 833, 250, 0, 10000.00, 15000.00, 11000.00, NULL, '2029-06-11', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-12-03 13:37:46', NULL),
(44649, 'LAROCHE POSAY ANTHELIOS', NULL, '3337875797597', NULL, NULL, NULL, NULL, 0, 'DOVE', 4, NULL, 833, 1, 2, 75000.00, 95000.00, 80000.00, NULL, '2027-08-31', '50ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44650, 'NIVEA Q1O FIRMING 400ML', NULL, '6001051006274', NULL, NULL, NULL, NULL, 0, 'NIVEA', 4, NULL, 833, 1, 1, 32000.00, 38000.00, 33000.00, NULL, '2028-04-30', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-12-09 07:21:50', NULL),
(44651, 'NIVEA CLEAR UP', NULL, '6001051004942', NULL, NULL, NULL, NULL, 0, 'NIVEA', 4, NULL, 833, 1, 3, 22000.00, 28000.00, 23500.00, NULL, '2028-11-30', '150ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44652, 'NIVEA MICELLAR WATER SKIN', NULL, '4006000068428', NULL, NULL, NULL, NULL, 0, 'NIVEA', 4, NULL, 833, 0, 3, 25000.00, 30000.00, 26500.00, NULL, NULL, '400ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44653, 'NIACINAMIDE BRIGHT', NULL, '759649803281', NULL, NULL, NULL, NULL, 0, 'NIVEA', 129, NULL, 833, 1, 2, 30000.00, 38000.00, 33000.00, NULL, '2028-11-30', '500ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44654, 'VASELINE CERA -GLOW BODY CREAM 400ML', NULL, '6001087398947', NULL, NULL, NULL, NULL, 0, 'VASELINE', 115, NULL, 833, 1, 3, 30000.00, 40000.00, 33000.00, NULL, '2027-12-26', '400ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-12-09 07:22:26', NULL),
(44655, 'VASELINE CERA GLOW EVEN TONE', NULL, '6001087399012', NULL, NULL, NULL, NULL, 0, 'VASELINE', 129, NULL, 833, 1, 3, 30000.00, 35000.00, 33000.00, NULL, '2028-09-30', '400ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44656, 'DABUR HERBL CLOVE', NULL, '5022496181501', NULL, NULL, NULL, NULL, 0, 'SCALA', 48, NULL, 833, 1, 12, 4000.00, 8000.00, 5500.00, NULL, '2029-04-30', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44657, 'JOHNSONS SOFT CREAM', NULL, '3574661656014', NULL, NULL, NULL, NULL, 0, 'JOHNSON\'S', 120, NULL, 833, 0, 3, 23000.00, 28000.00, 24500.00, NULL, '2029-01-01', '200ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44658, 'LANSYADE DARK SPOT', NULL, '6925267311406', NULL, NULL, NULL, NULL, 0, 'LANMENGSHI', 120, NULL, 833, 1, 3, 20000.00, 30000.00, 22000.00, NULL, '2028-09-14', '500ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44659, 'ANUA 10+AZELAIC ACID HYALURON', NULL, '8809640737190', NULL, NULL, NULL, NULL, 0, 'LANMENGSHI', 4, NULL, 833, 0, 2, 25000.00, 35000.00, 27500.00, NULL, '2028-12-29', '30ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44660, 'ANUA 10+NIACINAMIDE', NULL, '8809640734526', NULL, NULL, NULL, NULL, 0, 'LANMENGSHI', 4, NULL, 833, 0, 2, 25000.00, 35000.00, 26500.00, NULL, '2029-08-29', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44661, 'ANUA 100+ PDRN+HYALURON', NULL, '8809640736667', NULL, NULL, NULL, NULL, 0, 'LANMENGSHI', 4, NULL, 833, 1, 2, 25000.00, 35000.00, 26500.00, NULL, '2027-12-12', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44662, 'AMLACTIN DAILY', NULL, '316864000187', NULL, NULL, NULL, NULL, 0, 'LANMENGSHI', 4, NULL, 833, 1, 1, 45000.00, 52000.00, 47000.00, NULL, NULL, '225G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-12-06 08:01:07', NULL),
(44663, 'DISAAR SUNSCREEN LOTION', NULL, '6932511226287', NULL, NULL, NULL, NULL, 0, 'LANMENGSHI', 4, NULL, 833, 1, 3, 15000.00, 25000.00, 17000.00, NULL, NULL, '50ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44664, '2%KOJIC  ACID FACE SERUM', NULL, '8906087776604', NULL, NULL, NULL, NULL, 0, 'LANMENGSHI', 4, NULL, 833, 1, 3, 25000.00, 35000.00, 26500.00, NULL, NULL, '30ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44665, 'BELUX CHERRY BLOSSON', NULL, '8692730510014', NULL, NULL, NULL, NULL, 0, 'BELUX', 83, NULL, 833, 0, 1, 8000.00, 12000.00, 9000.00, NULL, '2028-07-17', '600ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44666, 'BELUX OCCEAN BREEZE', NULL, '8692730509995', NULL, NULL, NULL, NULL, 0, 'BELUX', 83, NULL, 833, 0, 1, 8000.00, 12000.00, 9000.00, NULL, '2028-08-14', '600ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-25 15:13:48', NULL),
(44667, 'COSMO BLUEBERRY SHOWER GEL', NULL, '6294015122015', NULL, NULL, NULL, NULL, 0, 'COSMO', 83, NULL, 833, 0, 0, 15000.00, 18000.00, 16500.00, NULL, '2028-01-25', '1000ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:13:03', '2026-11-26 11:37:56', NULL),
(44668, 'PORTIAM MARULA SKIN FACE WASH', NULL, '6009900242705', NULL, NULL, NULL, NULL, 0, 'PORTIA M', 4, NULL, 833, 0, 1, 17500.00, 25000.00, 18500.00, NULL, NULL, '150ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:31:37', '2026-11-25 15:32:57', NULL),
(44669, 'HIMALAYA DARK SPORT CLEARING TURMERIC', NULL, '6291107225999', NULL, NULL, NULL, NULL, 0, 'PORTIAM', 4, NULL, 833, 0, 1, 15000.00, 25000.00, 16500.00, NULL, '2028-09-30', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:31:37', '2026-11-25 15:32:57', NULL),
(44670, 'PORTIAM BABY WASH', NULL, '6009712460014', NULL, NULL, NULL, NULL, 0, 'PORTIAM', 83, NULL, 833, 0, 0, 17500.00, 20000.00, 18500.00, NULL, NULL, '500ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:31:37', '2026-11-26 16:20:54', NULL),
(44671, 'PORTIAM ANTI-BLEMISH MARULAOIL SKIN', NULL, '6009880883035', NULL, NULL, NULL, NULL, 0, 'PORTIAM', 4, NULL, 833, 0, 1, 15500.00, 25001.00, 16500.00, NULL, '2027-07-09', '50ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:31:37', '2026-12-07 17:29:45', NULL),
(44672, 'HIMALAYA SINCE1930 AYDINLATICI', NULL, '8901138834777', NULL, NULL, NULL, NULL, 0, 'PORTIAM', 4, NULL, 833, 0, 1, 15000.00, 20000.00, 16500.00, NULL, '2028-03-31', '50G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-25 15:31:37', '2026-11-25 15:32:57', NULL),
(44673, 'lLISTERINE FRESH CITRUS', NULL, '8991111153261', NULL, NULL, NULL, NULL, 0, 'YOUNG FRESH', 89, NULL, 833, 0, 1, 8000.00, 12000.00, 9000.00, NULL, '2028-09-10', '250ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-11-27 16:02:57', NULL),
(44674, 'LISTERINE ZERO', NULL, '8991111153049', NULL, NULL, NULL, NULL, 0, 'YOUNG FRESH', 89, NULL, 833, 0, 1, 8000.00, 12000.00, 9000.00, NULL, '2028-02-11', '250ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-11-27 16:02:57', NULL),
(44675, 'LISTERINE FRESHBURST', NULL, '8992725910424', NULL, NULL, NULL, NULL, 0, 'YOUNG FRESH', 89, NULL, 833, 0, 0, 8000.00, 12000.00, 9000.00, NULL, '2029-02-24', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-12-06 12:57:25', NULL),
(44676, 'ORS OLIVE OIL', NULL, '6223012452351', NULL, NULL, NULL, NULL, 0, 'ORS', 71, NULL, 833, 0, 6, 3000.00, 6000.00, 4000.00, NULL, '2027-11-28', '80ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-12-09 12:59:35', NULL),
(44677, 'ORS OLIVE OIL NOURISHING', NULL, '6009711291527', NULL, NULL, NULL, NULL, 0, 'ORS', 71, NULL, 833, 0, 1, 3000.00, 6000.00, 4000.00, NULL, '2027-11-30', '85ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-12-06 07:16:47', NULL),
(44678, 'ORS OLIVE OIL SHEEN', NULL, '6223012452375', NULL, NULL, NULL, NULL, 0, 'ORS', 71, NULL, 833, 0, 1, 6000.00, 7500.00, 6500.00, NULL, '2028-08-08', '250ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-11-27 16:02:57', NULL),
(44679, 'ORS OLIVE OIL SHEEN ORIGINAL', NULL, '6291069770391', NULL, NULL, NULL, NULL, 0, 'ORS', 71, NULL, 833, 2, 1, 8000.00, 10000.00, 10000.00, NULL, '2028-04-27', '450ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-12-07 04:51:33', NULL),
(44680, 'FEMFRESH SENSITIVE WASH', NULL, '5010724533673', NULL, NULL, NULL, NULL, 0, 'PEARL', 129, NULL, 833, 0, 3, 13000.00, 17000.00, 15000.00, NULL, '2029-01-07', '250ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-11-27 16:02:57', NULL),
(44681, 'HARLEENM  ANTI BLEMISH CREAM OIL', NULL, '6203051180064', NULL, NULL, NULL, NULL, 0, 'HARLEENM', 4, NULL, 833, 0, 20, 10000.00, 20000.00, 12000.00, NULL, '2027-05-31', '50ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-12-09 19:05:03', NULL),
(44682, 'HARLEENM ANTI BLEMISH CREAM( NORMAL)', NULL, '6203051180071', NULL, NULL, NULL, NULL, 0, 'HARLEENM', 4, NULL, 833, 2, 6, 10000.00, 20000.00, 12000.00, NULL, '2027-05-31', '50ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-12-09 08:33:19', NULL),
(44683, 'HARLEENM RECOVERY NIGHT CREAM', NULL, '6203051180156', NULL, NULL, NULL, NULL, 0, 'HARLEENM', 4, NULL, 833, 1, 5, 10000.00, 20000.00, 12000.00, NULL, '2027-01-31', '50ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-11-27 16:02:57', NULL),
(44684, 'ARENAGOLD SET ANTI MARK RED&WHITE', NULL, '7451787507078', NULL, NULL, NULL, NULL, 0, 'ARENA GOLD', 4, NULL, 833, 0, 3, 22500.00, 25000.00, 23000.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-12-07 17:26:34', NULL),
(44685, 'SENSODYNE EXTRA FRESH', NULL, '018653005365', NULL, NULL, NULL, NULL, 0, 'LUMINA', 48, NULL, 833, 0, 1, 4500.00, 9000.00, 5000.00, NULL, '2028-01-08', '100ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-12-09 14:45:26', NULL),
(44686, 'SENSODYNE GEL', NULL, '5000198209853', NULL, NULL, NULL, NULL, 0, 'LUMINA', 48, NULL, 833, 0, 3, 4500.00, 9000.00, 5000.00, NULL, '2028-04-08', '100ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-12-09 14:44:25', NULL),
(44687, 'SENSODYNE ORIGINAL', NULL, '5000198205756', NULL, NULL, NULL, NULL, 0, 'LUMINA', 48, NULL, 833, 0, 3, 4500.00, 9000.00, 5000.00, NULL, '2028-01-08', '100ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-12-09 14:45:01', NULL),
(44688, 'WHITEDENT FLUORIDE TOOTH PASTE', NULL, '6161101575638', NULL, NULL, NULL, NULL, 0, 'LUMINA', 48, NULL, 833, 0, 3, 5500.00, 9000.00, 6500.00, NULL, '2028-06-27', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-11-27 16:02:57', NULL),
(44689, 'COLGATE CHARCOAL', NULL, '8718951350885', NULL, NULL, NULL, NULL, 0, 'LUMINA', 48, NULL, 833, 0, 3, 4000.00, 6000.00, 4500.00, NULL, '2028-11-27', '120G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-12-08 12:55:18', NULL),
(44690, 'COLGATE CHARCOAL', NULL, '6920354837630', NULL, NULL, NULL, NULL, 0, 'LUMINA', 48, NULL, 833, 0, 2, 6000.00, 10000.00, 7000.00, NULL, '2028-07-31', '210G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-11-27 16:02:57', NULL),
(44691, 'WHITEDENT HRTBAL', NULL, '6161101575881', NULL, NULL, NULL, NULL, 0, 'LUMINA', 48, NULL, 833, 0, 3, 4500.00, 9000.00, 5500.00, NULL, '2028-12-31', '250G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-12-09 15:12:53', NULL),
(44692, 'WHITEDENT HERBAL20G', NULL, '6161101576260', NULL, NULL, NULL, NULL, 0, 'LUMINA', 48, NULL, 833, 0, 3, 700.00, 1000.00, 750.00, NULL, '2028-06-30', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-11-27 16:02:57', NULL),
(44693, 'WHITEDENT HERBAL 40G', NULL, '6161101577762', NULL, NULL, NULL, NULL, 0, 'LUMINA', 48, NULL, 833, 0, 6, 700.00, 1500.00, 800.00, NULL, '2027-12-31', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-12-09 14:47:38', NULL),
(44694, 'COLGATE KIDS 50ML', NULL, '6920354812866', NULL, NULL, NULL, NULL, 0, 'LUMINA', 48, NULL, 833, 0, 6, 3000.00, 4000.00, 3500.00, NULL, '2029-12-31', '50G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-11-27 16:02:57', NULL),
(44695, 'RASYAN HERBAL CLOVE TOOTHPAST', NULL, '8859269005880', NULL, NULL, NULL, NULL, 0, 'LUMINA', 48, NULL, 833, 0, 1, 6000.00, 10000.00, 7500.00, NULL, '2031-04-30', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-11-27 16:01:52', '2026-11-27 16:02:57', NULL),
(44696, 'FAVORBEAUTY LIP THERAPIES', NULL, '6972267400135', NULL, NULL, NULL, NULL, 0, 'BEAUTY', NULL, NULL, 833, 2, 40, 700.00, 1500.00, 900.00, NULL, '2029-12-31', '7G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-01 15:26:51', '2026-12-02 05:38:39', NULL),
(44697, 'KITANA BLACK KIKUBWA AND AO BO', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'BEAUTY', 176, NULL, 833, 2, 13, 1500.00, 3000.00, 2000.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-01 15:26:51', '2026-12-07 16:13:54', NULL),
(44698, 'JIAN SHENG KITANA KIKUBWA PLASTIK', NULL, '6959554900103', NULL, NULL, NULL, NULL, 0, 'BEAUTY', 176, NULL, 833, 0, 22, 500.00, 2500.00, 999.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-01 15:26:51', '2026-12-07 16:00:57', NULL),
(44699, 'NELKATA BOXIN', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'BEAUTY', 176, NULL, 833, 2, 2, 2700.00, 3500.00, 3000.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-01 15:26:51', '2026-12-01 16:33:30', NULL),
(44700, 'NELKA 8868', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'BEAUTY', 176, NULL, 833, 2, 14, 2700.00, 4500.00, 3500.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-01 15:26:51', '2026-12-04 14:51:50', NULL),
(44701, 'CHANUO BROWN', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'BEAUTY', 176, NULL, 833, 2, 3, 800.00, 1500.00, 1000.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-01 15:26:51', '2026-12-02 05:27:56', NULL),
(44702, 'Protex herbal SOAP', NULL, '8718951697904', NULL, NULL, NULL, NULL, 0, 'PROTEX', 1, NULL, 833, 2, 4, 3000.00, 5000.00, 3500.00, NULL, '2029-03-31', '175G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-09 14:19:45', NULL),
(44703, 'Softcare wet wipes', NULL, '6204001516247', NULL, NULL, NULL, NULL, 0, 'SOFT CARE', 134, NULL, 833, 2, 4, 700.00, 1500.00, 850.00, NULL, '2028-04-11', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-03 15:37:55', NULL),
(44704, 'Palmers cocoa butter hand cream', NULL, '010181043550', NULL, NULL, NULL, NULL, 0, 'PALMER\'S', 134, NULL, 833, 1, 1, 18000.00, 25000.00, 19500.00, NULL, NULL, '96g', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-03 15:43:29', NULL),
(44705, 'Mini handheld fan', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'ROUX', 134, NULL, 833, 0, 2, 5000.00, 10000.00, 7000.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-03 15:48:08', NULL),
(44706, 'Turmeric gluta soap scrub', NULL, '8858831001183', NULL, NULL, NULL, NULL, 0, 'GLUTATHION', 134, NULL, 833, 2, 2, 3500.00, 6000.00, 4500.00, NULL, '2028-08-14', '160g', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-03 15:41:58', NULL),
(44707, 'nivea cocoa butter spn 400ml', NULL, '6001051000036', NULL, NULL, NULL, NULL, 0, 'NIVEA', 42, NULL, 833, 1, 0, 11500.00, 14000.00, 12500.00, NULL, NULL, '400g', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-03 15:33:03', NULL),
(44708, 'Nivea men black&WHITE INVISIBLE 50ML', NULL, '4005808606634', NULL, NULL, NULL, NULL, 0, 'NIVEA', 68, NULL, 833, 1, 0, 4700.00, 6000.00, 5000.00, NULL, NULL, 'ML 50', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-03 15:34:29', NULL),
(44709, 'f&l beauty tools', NULL, '1361589877797', NULL, NULL, NULL, NULL, 0, 'NABEER', 134, NULL, 833, 2, 11, 500.00, 1500.00, 800.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-07 17:42:44', NULL),
(44710, 'Pocketpal', NULL, '9421026520531', NULL, NULL, NULL, NULL, 0, 'C/M', 134, NULL, 833, 1, 2, 2000.00, 3000.00, 2500.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-03 15:37:55', NULL),
(44711, 'SUREE MSWAKI MIX NANO/soft silk', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'C/M', 134, NULL, 833, 1, 0, 708.00, 2500.00, 1000.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-08 12:39:43', NULL),
(44712, 'Portia m baby shower gel', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'PORTIA M', 83, NULL, 833, 1, 2, 17500.00, 20000.00, 18500.00, NULL, NULL, '400ml', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-03 15:01:20', NULL),
(44713, 'Sweetrip kids', NULL, '4580614381024', NULL, NULL, NULL, NULL, 0, NULL, 134, NULL, 833, 2, 14, 750.00, 2500.00, 1000.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-03 15:01:20', NULL),
(44714, 'lip gloss long lasting', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 134, NULL, 833, 2, 9, 800.00, 2000.00, 1000.00, NULL, NULL, '12g', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-03 15:01:20', NULL),
(44715, 'MAY FLOWER MSWAKI', NULL, '6931428224591', NULL, NULL, NULL, NULL, 0, NULL, 134, NULL, 833, 0, 10, 1500.00, 3000.00, 1800.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-03 15:01:20', NULL),
(44716, 'SUREE KIDS', NULL, '6934985786885', NULL, NULL, NULL, NULL, 0, NULL, 134, NULL, 833, 2, 5, 1500.00, 2500.00, 1800.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-05 14:13:27', NULL),
(44717, 'MSASA PLASTIKI MGUU', NULL, '6931587040131', NULL, NULL, NULL, NULL, 0, NULL, 134, NULL, 833, 2, 11, 500.00, 1500.00, 800.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-06 09:59:07', NULL),
(44718, 'CHANUO PLASTIK DOGO', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 134, NULL, 833, 2, 4, 200.00, 500.00, 300.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-03 16:03:16', NULL),
(44719, 'CLEAN DR MSWAKI', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'NIVEA', 134, NULL, 833, 0, 0, 1500.00, 3000.00, 1800.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-03 15:00:51', '2026-12-03 15:37:55', NULL),
(44720, 'Jhalak premium pack', NULL, '8654112471184', NULL, NULL, NULL, NULL, 0, NULL, 115, NULL, 833, 1, 2, 10000.00, 20000.00, 15000.00, '003', '2027-11-17', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-06 05:53:37', '2026-12-07 17:04:39', NULL),
(44721, 'VIBANIO NGUO MIX', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 23, NULL, 833, 2, 67, 2000.00, 3500.00, 2500.00, NULL, NULL, NULL, 'black', NULL, NULL, 4, 11, NULL, 0, '2026-12-06 06:59:59', '2026-12-06 14:25:50', NULL),
(44722, 'turmeric fresh mask', NULL, '6903072453849', NULL, NULL, NULL, NULL, 0, NULL, 111, NULL, 833, 2, 8, 4500.00, 5500.00, 4800.00, NULL, '2030-05-06', '30ml', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-06 06:59:59', '2026-12-06 06:59:59', NULL),
(44723, 'chamomile soothing facial mask', NULL, '6942349703898', NULL, NULL, NULL, NULL, 0, 'ASTRAL', 111, NULL, 833, 1, 1, 4500.00, 5500.00, 4800.00, NULL, '2027-04-01', '25g', 'nnjano', NULL, NULL, 4, 11, NULL, 0, '2026-12-06 06:59:59', '2026-12-06 06:59:59', NULL),
(44724, 'mac meiren', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'ASTRAL', 88, NULL, 833, 2, 9, 300.00, 1500.00, 500.00, NULL, NULL, '1.6g', 'black', NULL, NULL, 4, 11, NULL, 0, '2026-12-06 06:59:59', '2026-12-06 06:59:59', NULL),
(44725, 'Ansell cotton wool', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'ASTRAL', 88, NULL, 833, 1, 12, 1350.00, 2000.00, 1500.00, NULL, NULL, NULL, 'baby pink', NULL, NULL, 4, 11, NULL, 0, '2026-12-06 06:59:59', '2026-12-06 06:59:59', NULL),
(44726, 'SAMEIL Gardenia airfreshner', NULL, '6974673270104', NULL, NULL, NULL, NULL, 0, 'ASTRAL', 176, NULL, 833, 1, 1, 5000.00, 10000.00, 7000.00, NULL, '2031-06-01', '200g', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-06 06:59:59', '2026-12-08 12:55:18', NULL),
(44727, 'rolaz nyembamba mawimbi', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'ASTRAL', 176, NULL, 833, 2, 3, 7000.00, 9000.00, 8000.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-06 06:59:59', '2026-12-06 06:59:59', NULL),
(44728, 'MAMA PEGS', NULL, '8901372910244', NULL, NULL, NULL, NULL, 0, 'ASTRAL', 176, NULL, 833, 2, 10, 800.00, 1500.00, 1000.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-06 06:59:59', '2026-12-06 06:59:59', NULL),
(44729, 'COCOPULP NDOGO 125G', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'ASTRAL', 2, NULL, 833, 1, 0, 4500.00, 7000.00, 5000.00, NULL, NULL, '125G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-06 06:59:59', '2026-12-08 12:51:27', NULL),
(44730, 'MEGA PACTEC NDOGO', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'ASTRAL', 6, NULL, 833, 0, 0, 3500.00, 5000.00, 4500.00, NULL, NULL, '10G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-06 06:59:59', '2026-12-08 12:39:43', NULL),
(44731, 'DETTOL MAJI', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'ASTRAL', 6, NULL, 833, 2, 0, 1000.00, 2000.00, 1500.00, NULL, NULL, '95ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-06 06:59:59', '2026-12-08 12:51:27', NULL),
(44732, 'DOVE ADVANCE CARE BESUTY FINISH', NULL, '6001087009775', NULL, NULL, NULL, NULL, 0, 'DOVE', 134, NULL, 833, 0, 1, 8000.00, 10000.00, 9000.00, NULL, NULL, '150ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-06 06:59:59', '2026-12-06 06:59:59', NULL),
(44733, 'FACIAL BRUSH SET BAUTY TOOLS', NULL, '6958167126887', NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 833, 0, 1, 5000.00, 15000.00, 7000.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-06 11:04:51', '2026-12-06 11:04:51', NULL),
(44734, 'BIC', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 833, 1, 4, 1000.00, 3000.00, 1500.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-06 11:10:41', '2026-12-06 11:10:41', NULL),
(44735, 'LESO TAULO NDOGO', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 833, 2, 13, 500.00, 1000.00, 750.00, NULL, NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-06 14:40:49', '2026-12-06 14:40:49', NULL),
(44736, 'BRUSH MBAO TWO IN ONE', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 176, NULL, 833, 0, 1, 3000.00, 5000.00, 4000.00, '004', NULL, NULL, 'MBAO', NULL, NULL, 4, 11, NULL, 0, '2026-12-07 15:56:08', '2026-12-07 15:56:08', NULL),
(44737, 'BRUSH MBAO SINGLE', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 176, NULL, 833, 0, 1, 3000.00, 5000.00, 3500.00, '004', NULL, NULL, 'MBAO', NULL, NULL, 4, 11, NULL, 0, '2026-12-07 15:56:08', '2026-12-07 15:56:08', NULL),
(44738, 'BRUSH WEAVING NDOGO', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 176, NULL, 833, 0, 6, 1000.00, 2500.00, 1500.00, '004', NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-07 15:56:08', '2026-12-07 15:56:08', NULL),
(44739, 'BRUSH WEAVING NDOGO KIYOO', NULL, '6959554908086', NULL, NULL, NULL, NULL, 0, NULL, 176, NULL, 833, 0, 5, 1500.00, 3000.00, 2000.00, '004', NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-07 15:56:08', '2026-12-07 15:56:08', NULL),
(44740, 'VITANA MIX,TAUSI ,WEMBE,TWO IN ONE,NCHA MBILI', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 176, NULL, 833, 0, 32, 700.00, 2000.00, 1500.00, '004', NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-07 16:20:31', '2026-12-07 16:20:31', NULL),
(44741, 'WANJA LULU', NULL, '6903072245857', NULL, NULL, NULL, NULL, 0, NULL, 176, NULL, 833, 0, 2, 4500.00, 10000.00, 5000.00, '004', '2027-10-31', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-07 16:37:05', '2026-12-08 12:51:27', NULL),
(44742, 'VIBANIO MIX COLOR', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 176, NULL, 833, 0, 1, 700.00, 2000.00, 1000.00, '004', NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-07 16:37:05', '2026-12-07 16:37:05', NULL),
(44743, 'GARNIER COLOR 5LIGHT BROWN', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 176, NULL, 833, 0, 1, 7000.00, 15000.00, 8000.00, '004', '2027-09-30', '60G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-07 16:37:05', '2026-12-07 16:37:05', NULL),
(44744, 'GARNIER COLOR NATURALS 3DARKEST BROWN', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 176, NULL, 833, 0, 1, 7000.00, 15000.00, 8000.00, '004', '2027-07-31', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-07 16:37:05', '2026-12-07 16:37:05', NULL),
(44745, 'MAGIC NEW KERATIN CARE', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 176, NULL, 833, 0, 1, 7000.00, 15000.00, 8000.00, '004', '2027-09-19', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-07 16:37:05', '2026-12-07 16:37:05', NULL),
(44746, 'AIR WOMAN BLACK MIX', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 176, NULL, 833, 2, 11, 200.00, 1500.00, 800.00, '004', NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-07 17:03:22', '2026-12-07 17:03:22', NULL),
(44747, 'BLACK &BEAUTY', NULL, '6942644306084', NULL, NULL, NULL, NULL, 0, NULL, 176, NULL, 833, 1, 2, 1000.00, 2500.00, 1500.00, '004', '2027-06-30', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-07 17:15:39', '2026-12-07 17:15:39', NULL),
(44748, 'Tamanu Skincare Oil', NULL, '6203051180002', NULL, NULL, NULL, NULL, 0, 'HARLEENM', 11, NULL, 833, 20, 30, 5432.50, 25000.00, 15000.00, NULL, '2027-05-31', NULL, NULL, NULL, NULL, 5, 14, NULL, 0, '2026-12-09 07:06:44', '2026-12-09 07:06:44', NULL),
(44749, 'Pomegranate Seed Oil', NULL, '6203051180026', NULL, NULL, NULL, NULL, 0, 'HARLEENM', 11, NULL, 833, 20, 323, 5432.50, 28000.00, 12000.00, NULL, '2027-05-31', NULL, NULL, NULL, NULL, 5, 14, NULL, 0, '2026-12-09 07:13:38', '2026-12-09 07:13:38', NULL),
(44750, 'Anti Blemish Cream', NULL, '6203051180071', NULL, NULL, NULL, NULL, 0, 'HARLEENM', 4, NULL, 833, 20, 24, 9275.00, 20000.00, 12000.00, NULL, '2027-05-31', NULL, NULL, NULL, NULL, 5, 14, NULL, 0, '2026-12-09 07:20:55', '2026-12-09 07:20:55', NULL),
(44751, 'Anti Blemish Cream oil skin', NULL, '6203051180064', NULL, NULL, NULL, NULL, 0, 'HARLEENM', 4, NULL, 833, 20, 22, 9275.00, 20000.00, 12000.00, NULL, '2027-05-31', NULL, NULL, NULL, NULL, 5, 14, NULL, 0, '2026-12-09 07:41:19', '2026-12-09 08:32:26', NULL),
(44752, 'AL DIRGHAM AIR FRESHENER', NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, 833, 0, 1, 5000.00, 10000.00, 7500.00, '004', '2030-07-30', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-09 15:34:34', '2026-12-09 15:34:34', NULL),
(44753, 'Body Butter', NULL, '6203051180101', NULL, NULL, NULL, NULL, 0, 'HARLEENM', 126, NULL, 833, 50, 270, 6652.00, 20000.00, 13000.00, NULL, '2028-12-31', NULL, NULL, NULL, NULL, 5, 14, NULL, 0, '2026-12-10 03:35:37', '2026-12-10 03:35:37', NULL),
(44754, 'Soap', NULL, '6203051180125', NULL, NULL, NULL, NULL, 0, 'HARLEENM', 1, NULL, 833, 50, 1860, 3260.00, 10000.00, 5500.00, NULL, '2029-12-31', NULL, NULL, NULL, NULL, 5, 14, NULL, 0, '2026-12-10 03:41:14', '2026-12-10 03:41:14', NULL),
(44755, 'SHOWER TO SHOWER FRESH POWDER', NULL, '6001374035760', NULL, NULL, NULL, NULL, 0, NULL, 43, NULL, 833, 1, 2, 3000.00, 5000.00, 3500.00, '004', '2027-01-10', '50ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44756, 'DHIIN DHIN BODY CREAM 360G', NULL, '5280270039251', NULL, NULL, NULL, NULL, 0, 'DHIN DHIN', 129, NULL, 833, 1, 1, 15000.00, 20000.00, 18000.00, '004', '2028-06-21', '360G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44757, 'LIDANXIU LIPSTICK', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'LIDANXIU', 129, NULL, 833, 1, 16, 2000.00, 3000.00, 2500.00, '004', NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44758, 'MOVIT CURL ACTIVATOR 360G', NULL, '6161107220341', NULL, NULL, NULL, NULL, 0, 'MOVIT', 27, NULL, 833, 1, 2, 3500.00, 5000.00, 4500.00, '004', '2027-11-11', '360G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44759, 'BRAMLEY COCOA HEAVEN BODY BUTTER 250ML', NULL, '6009655834101', NULL, NULL, NULL, NULL, 0, 'BRAMLEY', 134, NULL, 833, 1, 1, 10000.00, 15000.00, 12500.00, '004', '2027-11-11', '250ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44760, 'BRAMLEY MAGNOLIA BODY BUTTER 250ML', NULL, '6009655834118', NULL, NULL, NULL, NULL, 0, 'BRAMLEY', 134, NULL, 833, 1, 2, 10000.00, 15000.00, 12500.00, '004', '2027-12-12', '250ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44761, 'HOLLYWOOD BEAUTY COCOA BUTTER 213G', NULL, '045836001005', NULL, NULL, NULL, NULL, 0, 'HOLLYWOOD', 134, NULL, 833, 1, 2, 15000.00, 20000.00, 18000.00, '004', NULL, '213G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44762, 'ULTIMATE ORIGINALS BODY CREAM 227G', NULL, '034285558086', NULL, NULL, NULL, NULL, 0, 'ULTIMATE ORIGINAL', 134, NULL, 833, 1, 1, 14200.00, 20000.00, 17000.00, '004', '2029-03-03', '227G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44763, 'FOREVER BRIGHT TOOTHGEL 130G', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'TOM FORD', 134, NULL, 833, 1, 1, 15000.00, 20000.00, 18000.00, '004', '2029-07-07', '130G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44764, '25%FREE COCOA BUTTER 567G', NULL, '045836001500', NULL, NULL, NULL, NULL, 0, 'HOLLYWOOD', 126, NULL, 833, 1, 1, 13000.00, 20000.00, 15000.00, '004', NULL, '567G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44765, 'BECKON LEMON VITAMIN C 420ML', NULL, '6932485153176', NULL, NULL, NULL, NULL, 0, 'HOLLYWOOD', 134, NULL, 833, 1, 2, 10000.00, 15000.00, 13500.00, '004', NULL, '420ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44766, 'TAIBAH 20ML', NULL, '8901360138247', NULL, NULL, NULL, NULL, 0, 'LATTAFA', 52, NULL, 833, 1, 1, 4500.00, 6000.00, 5000.00, '004', '2027-03-03', '20ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44767, 'M2  MAN', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'LATTAFA', 52, NULL, 833, 1, 1, 15000.00, 20000.00, 17000.00, '004', NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44768, 'CT+CLEAR THERAPY 75ML', NULL, '6181100533309', NULL, NULL, NULL, NULL, 0, 'CT+', 91, NULL, 833, 1, 3, 6000.00, 10000.00, 8500.00, '004', NULL, '75ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44769, 'LUODAIS OIL', NULL, '6974684754617', NULL, NULL, NULL, NULL, 0, 'LUODAIS', 91, NULL, 833, 1, 1, 6000.00, 10000.00, 8500.00, '004', '2027-08-01', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44770, 'OUD MOOD AIR FRESHER 300ML', NULL, '6291106069327', NULL, NULL, NULL, NULL, 0, 'LATTAFA', 69, NULL, 833, 1, 1, 6000.00, 8000.00, 7500.00, '004', '2029-07-17', '3000ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 05:44:44', '2026-12-10 05:44:44', NULL),
(44771, 'NISA HAIR REMOVAL CREAM  CUCUMBER', NULL, '8964001374275', NULL, NULL, NULL, NULL, 0, 'OMNI', 6, NULL, 833, 1, 1, 40000.00, 10000.00, 6500.00, '004', NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 06:19:26', '2026-12-10 06:19:26', NULL),
(44772, 'NISA HAIR REMOVAL CREAM ROSE', NULL, '8964001374251', NULL, NULL, NULL, NULL, 0, 'OMNI', 6, NULL, 833, 1, 2, 4000.00, 10000.00, 7000.00, '004', NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 06:19:26', '2026-12-10 06:19:26', NULL),
(44773, 'NIVEA MEN COOLKICK QUICK DRY 72H', NULL, '4005808828838', NULL, NULL, NULL, NULL, 0, 'NIVEA', 134, NULL, 833, 1, 1, 7000.00, 10000.00, 8500.00, '004', '2027-12-12', '150ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 06:19:26', '2026-12-10 06:19:26', NULL),
(44774, 'VOI SHEA BUTTER & JASMINE EXTRACT 750ML', NULL, '8681608223514', NULL, NULL, NULL, NULL, 0, 'VOI', 134, NULL, 833, 1, 2, 10000.00, 15000.00, 12000.00, '004', '2027-06-10', '750ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 06:19:26', '2026-12-10 06:19:26', NULL),
(44775, 'BALANCE HYALURONIC INTENSE HYDRATION 30ML', NULL, '5012368040081', NULL, NULL, NULL, NULL, 0, 'BALANCE ACTIVE FORMULA', 134, NULL, 833, 1, 1, 18000.00, 35000.00, 22000.00, '004', NULL, '30ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 06:19:26', '2026-12-10 06:19:26', NULL),
(44776, 'BANNISTER GLYCERINE NDOGO', NULL, '6161101570497', NULL, NULL, NULL, NULL, 0, 'BRAMLEY', 134, NULL, 833, 1, 4, 1000.00, 1500.00, 1200.00, '004', NULL, NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 06:19:26', '2026-12-10 06:19:26', NULL),
(44777, 'SKDERM CREAM 30G', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'BRAMLEY', 134, NULL, 833, 1, 3, 2000.00, 3000.00, 2500.00, '004', '2028-08-08', '30G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 06:19:26', '2026-12-10 06:19:26', NULL),
(44778, 'ESAPHARMA ORANVATE 30G', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'BRAMLEY', 134, NULL, 833, 0, 2, 2200.00, 3000.00, 2700.00, '004', '2027-07-07', '30G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 06:19:26', '2026-12-10 06:19:26', NULL),
(44779, 'EPIDERM CREME 30G', NULL, '0108902292102320', NULL, NULL, NULL, NULL, 0, 'CHANDNI', 134, NULL, 833, 1, 2, 2200.00, 3000.00, 2700.00, '004', '2027-08-08', '30G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 06:19:26', '2026-12-10 06:19:26', NULL),
(44780, 'EPIDERM CREAM 15G', NULL, '0108902292003603', NULL, NULL, NULL, NULL, 0, 'CHANDNI', 134, NULL, 833, 1, 6, 9500.00, 1500.00, 1300.00, '004', '2028-03-03', '15G', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 06:19:26', '2026-12-10 06:19:26', NULL),
(44781, 'PORTIAM ANTI BLEMISH FOR NORMAL SKIN 50ML', NULL, '6009900242736', NULL, NULL, NULL, NULL, 0, 'PORTIAM', 134, NULL, 833, 2, 6, 14400.00, 25000.00, 20000.00, '004', '2027-06-12', '50ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 06:19:26', '2026-12-10 06:19:26', NULL),
(44782, 'DOVE ADVANCED CARE ORIGINAL 150', NULL, NULL, NULL, NULL, NULL, NULL, 0, 'DOVE', 134, NULL, 833, 1, 2, 7000.00, 10000.00, 8500.00, '004', '2028-12-12', '150ML', NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 06:19:26', '2026-12-10 06:19:26', NULL),
(44783, '99% VITAMIN C FOAMING FACE WASH', NULL, '6928001841252', NULL, NULL, NULL, NULL, 0, 'DOVE', 134, NULL, 833, 1, 2, 10000.00, 15000.00, 12500.00, '004', '2027-05-09', NULL, NULL, NULL, NULL, 4, 11, NULL, 0, '2026-12-10 06:19:26', '2026-12-10 06:19:26', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_categories`
--

CREATE TABLE `product_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `admin_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_categories`
--

INSERT INTO `product_categories` (`id`, `name`, `description`, `parent_id`, `shop_id`, `admin_id`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'soap', 'soap', NULL, NULL, 1, '2026-07-20 10:25:25', '2026-07-20 10:25:25', NULL),
(2, 'Skin Care', NULL, NULL, NULL, 1, '2026-07-30 03:29:54', '2026-07-30 03:29:54', NULL),
(3, 'Bath & Body', NULL, NULL, NULL, 1, '2026-07-30 03:30:29', '2026-11-05 10:18:49', '2026-11-05 10:18:49'),
(4, 'Face Care', NULL, NULL, NULL, 1, '2026-07-30 03:30:45', '2026-07-30 03:30:45', NULL),
(5, 'Makeup', NULL, NULL, NULL, 1, '2026-07-30 03:31:01', '2026-07-30 03:31:01', NULL),
(6, 'Hair Care', NULL, NULL, NULL, 1, '2026-07-30 03:31:21', '2026-07-30 03:31:21', NULL),
(7, 'after shave', NULL, NULL, NULL, 10, '2026-09-17 12:55:54', '2026-11-05 10:18:33', '2026-11-05 10:18:33'),
(8, 'air freshner', NULL, NULL, NULL, 10, '2026-09-17 12:55:54', '2026-11-05 10:18:41', '2026-11-05 10:18:41'),
(9, 'Beauty Products', NULL, NULL, NULL, 10, '2026-09-17 12:55:54', '2026-11-05 10:18:53', '2026-11-05 10:18:53'),
(10, 'body cream', NULL, NULL, NULL, 10, '2026-09-17 12:55:54', '2026-11-05 10:19:01', '2026-11-05 10:19:01'),
(11, 'Body Oil', NULL, NULL, NULL, 10, '2026-09-17 12:55:55', '2026-09-17 12:55:55', NULL),
(12, 'Body Shampoo', NULL, NULL, NULL, 10, '2026-09-17 12:55:55', '2026-09-17 12:55:55', NULL),
(13, 'Body Splash', NULL, NULL, NULL, 10, '2026-09-17 12:55:55', '2026-09-17 12:55:55', NULL),
(14, 'body spray', NULL, NULL, NULL, 10, '2026-09-17 12:55:55', '2026-09-17 12:55:55', NULL),
(15, 'after shave', NULL, NULL, NULL, 10, '2026-09-17 12:55:56', '2026-11-05 10:18:37', '2026-11-05 10:18:37'),
(16, 'air freshner', NULL, NULL, NULL, 10, '2026-09-17 12:55:56', '2026-11-05 10:18:45', '2026-11-05 10:18:45'),
(17, 'Beauty Products', NULL, NULL, NULL, 10, '2026-09-17 12:55:56', '2026-11-05 10:18:57', '2026-11-05 10:18:57'),
(18, 'body cream', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-11-05 10:19:11', '2026-11-05 10:19:11'),
(19, 'cleanser', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-09-17 12:55:57', NULL),
(20, 'condoms', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-09-17 12:55:57', NULL),
(21, 'dawa za meno', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-09-17 12:55:57', NULL),
(22, 'Foot care', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-09-17 12:55:57', NULL),
(23, 'Hair Accessories', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-09-17 12:55:57', NULL),
(24, 'hair conditionens', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-09-17 12:55:57', NULL),
(25, 'hair coulor', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-09-17 12:55:57', NULL),
(26, 'hair food', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-09-17 12:55:57', NULL),
(27, 'hair gel', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-09-17 12:55:57', NULL),
(28, 'hair glue', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-09-17 12:55:57', NULL),
(29, 'hair lotion', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-09-17 12:55:57', NULL),
(30, 'Hair Oil', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-09-17 12:55:57', NULL),
(31, 'hair relaxer', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-09-17 12:55:57', NULL),
(32, 'Body Oil', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-09-17 12:55:57', NULL),
(33, 'hair shampoo', NULL, NULL, NULL, 10, '2026-09-17 12:55:57', '2026-09-17 12:55:57', NULL),
(34, 'hair spray', NULL, NULL, NULL, 10, '2026-09-17 12:55:58', '2026-09-17 12:55:58', NULL),
(35, 'hair treatmenty', NULL, NULL, NULL, 10, '2026-09-17 12:55:58', '2026-09-17 12:55:58', NULL),
(36, 'Body Shampoo', NULL, NULL, NULL, 10, '2026-09-17 12:55:58', '2026-09-17 12:55:58', NULL),
(37, 'Body Splash', NULL, NULL, NULL, 10, '2026-09-17 12:55:58', '2026-09-17 12:55:58', NULL),
(38, 'henkanchifu', NULL, NULL, NULL, 10, '2026-09-17 12:55:58', '2026-09-17 12:55:58', NULL),
(39, 'kofia', NULL, NULL, NULL, 10, '2026-09-17 12:55:58', '2026-09-17 12:55:58', NULL),
(40, 'kope', NULL, NULL, NULL, 10, '2026-09-17 12:55:58', '2026-09-17 12:55:58', NULL),
(41, 'lipstick', NULL, NULL, NULL, 10, '2026-09-17 12:55:58', '2026-09-17 12:55:58', NULL),
(42, 'lotion', NULL, NULL, NULL, 10, '2026-09-17 12:55:58', '2026-09-17 12:55:58', NULL),
(43, 'body spray', NULL, NULL, NULL, 10, '2026-09-17 12:55:58', '2026-09-17 12:55:58', NULL),
(44, 'machanuo', NULL, NULL, NULL, 10, '2026-09-17 12:55:58', '2026-09-17 12:55:58', NULL),
(45, 'madodoki', NULL, NULL, NULL, 10, '2026-09-17 12:55:58', '2026-09-17 12:55:58', NULL),
(46, 'maji', NULL, NULL, NULL, 10, '2026-09-17 12:55:58', '2026-09-17 12:55:58', NULL),
(47, 'mascara', NULL, NULL, NULL, 10, '2026-09-17 12:55:59', '2026-09-17 12:55:59', NULL),
(48, 'mouth wash', NULL, NULL, NULL, 10, '2026-09-17 12:55:59', '2026-09-17 12:55:59', NULL),
(49, 'Nail Products', NULL, NULL, NULL, 10, '2026-09-17 12:55:59', '2026-09-17 12:55:59', NULL),
(50, 'oil', NULL, NULL, NULL, 10, '2026-09-17 12:55:59', '2026-09-17 12:55:59', NULL),
(51, 'Pa', NULL, NULL, NULL, 10, '2026-09-17 12:55:59', '2026-09-17 12:55:59', NULL),
(52, 'Perfume', NULL, NULL, NULL, 10, '2026-09-17 12:55:59', '2026-09-17 12:55:59', NULL),
(53, 'cleanser', NULL, NULL, NULL, 10, '2026-09-17 12:55:59', '2026-09-17 12:55:59', NULL),
(54, 'condoms', NULL, NULL, NULL, 10, '2026-09-17 12:55:59', '2026-09-17 12:55:59', NULL),
(55, 'dawa za meno', NULL, NULL, NULL, 10, '2026-09-17 12:55:59', '2026-09-17 12:55:59', NULL),
(56, 'Foot care', NULL, NULL, NULL, 10, '2026-09-17 12:55:59', '2026-09-17 12:55:59', NULL),
(57, 'Hair Accessories', NULL, NULL, NULL, 10, '2026-09-17 12:55:59', '2026-09-17 12:55:59', NULL),
(58, 'hair conditionens', NULL, NULL, NULL, 10, '2026-09-17 12:55:59', '2026-09-17 12:55:59', NULL),
(59, 'hair coulor', NULL, NULL, NULL, 10, '2026-09-17 12:55:59', '2026-09-17 12:55:59', NULL),
(60, 'hair food', NULL, NULL, NULL, 10, '2026-09-17 12:55:59', '2026-09-17 12:55:59', NULL),
(61, 'hair gel', NULL, NULL, NULL, 10, '2026-09-17 12:55:59', '2026-09-17 12:55:59', NULL),
(62, 'hair glue', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(63, 'hair lotion', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(64, 'poweder', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(65, 'Hair Oil', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(66, 'relaxer kits', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(67, 'remover', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(68, 'rollon', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(69, 'hair relaxer', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(70, 'hair shampoo', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(71, 'hair spray', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(72, 'hair treatmenty', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(73, 'henkanchifu', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(74, 'kofia', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(75, 'kope', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(76, 'lipstick', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(77, 'lotion', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(78, 'sales', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(79, 'scrub', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(80, 'Seasonal', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(81, 'shaving cream', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(82, 'shaving gel', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(83, 'Shower Gel', NULL, NULL, NULL, 10, '2026-09-17 12:56:00', '2026-09-17 12:56:00', NULL),
(84, 'machanuo', NULL, NULL, NULL, 10, '2026-09-17 12:56:01', '2026-09-17 12:56:01', NULL),
(85, 'madodoki', NULL, NULL, NULL, 10, '2026-09-17 12:56:01', '2026-09-17 12:56:01', NULL),
(86, 'maji', NULL, NULL, NULL, 10, '2026-09-17 12:56:01', '2026-09-17 12:56:01', NULL),
(87, 'Small Appliance', NULL, NULL, NULL, 10, '2026-09-17 12:56:01', '2026-09-17 12:56:01', NULL),
(88, 'mascara', NULL, NULL, NULL, 10, '2026-09-17 12:56:01', '2026-09-17 12:56:01', NULL),
(89, 'mouth wash', NULL, NULL, NULL, 10, '2026-09-17 12:56:01', '2026-09-17 12:56:01', NULL),
(90, 'Nail Products', NULL, NULL, NULL, 10, '2026-09-17 12:56:01', '2026-09-17 12:56:01', NULL),
(91, 'oil', NULL, NULL, NULL, 10, '2026-09-17 12:56:01', '2026-09-17 12:56:01', NULL),
(92, 'Pa', NULL, NULL, NULL, 10, '2026-09-17 12:56:01', '2026-09-17 12:56:01', NULL),
(93, 'Perfume', NULL, NULL, NULL, 10, '2026-09-17 12:56:01', '2026-09-17 12:56:01', NULL),
(94, 'STICK', NULL, NULL, NULL, 10, '2026-09-17 12:56:01', '2026-09-17 12:56:01', NULL),
(95, 'suppliment', NULL, NULL, NULL, 10, '2026-09-17 12:56:01', '2026-09-17 12:56:01', NULL),
(96, 'tube', NULL, NULL, NULL, 10, '2026-09-17 12:56:01', '2026-09-17 12:56:01', NULL),
(97, 'poweder', NULL, NULL, NULL, 10, '2026-09-17 12:56:02', '2026-09-17 12:56:02', NULL),
(98, 'relaxer kits', NULL, NULL, NULL, 10, '2026-09-17 12:56:02', '2026-09-17 12:56:02', NULL),
(99, 'remover', NULL, NULL, NULL, 10, '2026-09-17 12:56:02', '2026-09-17 12:56:02', NULL),
(100, 'rollon', NULL, NULL, NULL, 10, '2026-09-17 12:56:02', '2026-09-17 12:56:02', NULL),
(101, 'sales', NULL, NULL, NULL, 10, '2026-09-17 12:56:03', '2026-09-17 12:56:03', NULL),
(102, 'scrub', NULL, NULL, NULL, 10, '2026-09-17 12:56:03', '2026-09-17 12:56:03', NULL),
(103, 'Seasonal', NULL, NULL, NULL, 10, '2026-09-17 12:56:03', '2026-09-17 12:56:03', NULL),
(104, 'shaving cream', NULL, NULL, NULL, 10, '2026-09-17 12:56:03', '2026-09-17 12:56:03', NULL),
(105, 'shaving gel', NULL, NULL, NULL, 10, '2026-09-17 12:56:03', '2026-09-17 12:56:03', NULL),
(106, 'Shower Gel', NULL, NULL, NULL, 10, '2026-09-17 12:56:03', '2026-09-17 12:56:03', NULL),
(107, 'Small Appliance', NULL, NULL, NULL, 10, '2026-09-17 12:56:03', '2026-09-17 12:56:03', NULL),
(108, 'STICK', NULL, NULL, NULL, 10, '2026-09-17 12:56:04', '2026-09-17 12:56:04', NULL),
(109, 'suppliment', NULL, NULL, NULL, 10, '2026-09-17 12:56:04', '2026-09-17 12:56:04', NULL),
(110, 'tube', NULL, NULL, NULL, 10, '2026-09-17 12:56:04', '2026-09-17 12:56:04', NULL),
(111, 'General', NULL, NULL, NULL, 10, '2026-09-17 13:18:25', '2026-09-17 13:18:25', NULL),
(112, 'marashi', NULL, NULL, NULL, 10, '2026-09-17 13:18:27', '2026-09-17 13:18:27', NULL),
(113, 'Bath & Body', NULL, NULL, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(114, 'Body Oil', NULL, 113, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(115, 'BODY CARE', NULL, NULL, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(116, 'BODY CREAM', NULL, 115, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(117, 'BODY BUTTER', NULL, 115, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(118, 'HAND&BODY', NULL, NULL, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(119, 'BODY CREAM', NULL, 118, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(120, 'FACE&BODY', NULL, NULL, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(121, 'BODY BUTTER', NULL, 120, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(122, 'BODY BUTTER', NULL, 118, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(123, 'BODY MOISTURISER', NULL, 120, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(124, 'FACE & BODY', NULL, NULL, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(125, 'BODY CREAM', NULL, 124, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(126, 'BODY BUTTER', NULL, NULL, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(127, 'BODY CREAM', NULL, 126, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(128, 'BODY LOTION', NULL, 115, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL),
(129, 'BODYCARE', NULL, NULL, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(130, 'BODY LOTION', NULL, 129, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(131, 'MOISTURIZER', NULL, NULL, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(132, 'FACE CREAM', NULL, 131, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(133, 'SERUM', NULL, 131, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(134, 'PERSONAL CARE', NULL, NULL, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(135, 'TONER', NULL, 134, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(136, 'DAILY FACIAL', NULL, NULL, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(137, 'CLEANSER', NULL, 136, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(138, 'SUNSCREEN', NULL, 2, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(139, 'SKIN OIL', NULL, 2, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(140, 'MASSAGE OIL', NULL, NULL, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(141, 'SKIN OIL', NULL, 140, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(142, 'FACIAL OIL', NULL, 2, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(143, 'ANTI- BACTERIA', NULL, 2, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(144, 'SHOWER GEL', NULL, 134, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(145, 'EXFOLIATING SHOWER GEL', NULL, 134, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(146, 'HAND WASH', NULL, 134, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(147, 'BAR SOAP', NULL, 134, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(148, 'SCRUB', NULL, 124, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(149, 'BODY', NULL, NULL, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(150, 'SCRUB', NULL, 149, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(151, 'SOAP', NULL, 124, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(152, 'BODY SPRAY', NULL, 134, 4, 11, '2026-11-05 13:11:47', '2026-11-05 13:11:47', NULL),
(153, 'PERFUME', NULL, 134, 4, 11, '2026-11-05 13:11:48', '2026-11-05 13:11:48', NULL),
(154, 'BODY SPLASH', NULL, 134, 4, 11, '2026-11-05 13:11:48', '2026-11-05 13:11:48', NULL),
(155, 'DEODORANT', NULL, 134, 4, 11, '2026-11-05 13:11:48', '2026-11-05 13:11:48', NULL),
(156, 'PETROLEUM JELLY', NULL, 134, 4, 11, '2026-11-05 13:11:48', '2026-11-05 13:11:48', NULL),
(157, 'OIL', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(158, 'CREAM TUBE', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(159, 'GEL', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(160, 'LOTION', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(161, 'POVU', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(162, 'LOTTION', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(163, 'SPRAY', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(164, 'RELAXEER', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(165, 'DAWA', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(166, 'HAIR TREATMENT', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(167, 'SHAMPOO', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(168, 'LIP STICK', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(169, 'LIP SERUM', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(170, 'LIPSTICK', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(171, 'LIPGLOSS', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(172, 'ESSENTIAL CARE', NULL, NULL, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(173, 'LIPGLOSS', NULL, 172, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(174, 'LIP GLOSS', NULL, 134, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(175, 'SHAVER', NULL, NULL, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(176, 'UREMBO', NULL, NULL, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(177, 'HAIR DYE', NULL, NULL, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(178, 'PURE BLACK', NULL, 177, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(179, 'NATURAL BLACK', NULL, 177, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(180, 'HEENA', NULL, NULL, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(181, 'FACE SHAVER', NULL, NULL, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(182, 'EYE LINER', NULL, NULL, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(183, 'WIDE BAND', NULL, NULL, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(184, 'BIKIN', NULL, NULL, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(185, 'BONET', NULL, NULL, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(186, 'HAIR BAND', NULL, NULL, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(187, 'NZITO', NULL, NULL, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(188, 'VEST', NULL, NULL, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(189, '3PCS', NULL, NULL, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(190, 'GAUN KOTI', NULL, NULL, 4, 11, '2026-11-05 13:11:49', '2026-11-05 13:11:49', NULL),
(191, 'HAIR CONDITINER', NULL, NULL, NULL, 11, '2026-11-05 13:21:44', '2026-11-05 13:21:44', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_trash`
--

CREATE TABLE `product_trash` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `original_id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `brand` varchar(255) DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `min_quantity` int(11) DEFAULT NULL,
  `purchase_price` decimal(12,2) DEFAULT NULL,
  `selling_price` decimal(12,2) DEFAULT NULL,
  `wholesale_price` decimal(15,2) NOT NULL DEFAULT 0.00,
  `invoice_number` varchar(255) DEFAULT NULL,
  `barcode` varchar(255) DEFAULT NULL,
  `expire_date` date DEFAULT NULL,
  `size` varchar(255) DEFAULT NULL,
  `color` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `admin_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_trash`
--

INSERT INTO `product_trash` (`id`, `original_id`, `shop_id`, `name`, `brand`, `category_id`, `unit_id`, `quantity`, `min_quantity`, `purchase_price`, `selling_price`, `wholesale_price`, `invoice_number`, `barcode`, `expire_date`, `size`, `color`, `image`, `admin_id`, `created_at`, `updated_at`) VALUES
(4, 44325, 4, 'BLUE MAGIC', 'STRICK LAND', 134, 833, 2, 2, 9000.00, 13000.00, 10500.00, NULL, '75610157109', NULL, '340G', 'BLUE', NULL, 11, '2026-12-06 08:27:58', '2026-12-06 08:27:58'),
(5, 44449, 4, 'VIBANIO SATINI', 'UREMBO', NULL, 833, 1, 5, 1000.00, 3000.00, 1500.00, NULL, NULL, NULL, NULL, 'MIX', NULL, 11, '2026-12-06 14:26:45', '2026-12-06 14:26:45'),
(6, 44455, 4, 'WIDE BAND SLEEP CAP', '20\"LARGE', NULL, 833, 4, 2, 3000.00, 5000.00, 4000.00, NULL, NULL, NULL, NULL, 'MIX', NULL, 11, '2026-12-06 14:59:56', '2026-12-06 14:59:56'),
(7, 44631, 5, 'NIVEA', '20\"LARGE', 189, 833, 4, 1, 1000.00, 2000.00, 1500.00, NULL, NULL, '2026-11-23', NULL, NULL, NULL, 11, '2026-12-07 14:14:38', '2026-12-07 14:14:38'),
(8, 44604, 4, 'VEST', 'SUPER VICTAN', 189, 833, 1, 2, 3333.00, 7000.00, 5000.00, NULL, NULL, NULL, 'L', 'WHITE', NULL, 4, '2026-12-07 14:19:20', '2026-12-07 14:19:20'),
(9, 44467, 4, '3R SHIRT', 'YARRISON', 189, 833, 2, 2, 7000.00, 10000.00, 8500.00, NULL, NULL, NULL, 'XL', 'WHITE', NULL, 11, '2026-12-07 14:40:12', '2026-12-07 14:40:12'),
(10, 44602, 4, 'VEST', 'WICTQN', 189, 833, 2, 2, 2700.00, 6000.00, 3500.00, NULL, NULL, NULL, 'M', 'WHITE', NULL, 4, '2026-12-07 14:43:25', '2026-12-07 14:43:25'),
(11, 44603, 4, 'VEST', 'SUPER VICTAN', 189, 833, 1, 2, 3333.00, 7000.00, 5000.00, NULL, NULL, NULL, 'XL', 'WHITE', NULL, 4, '2026-12-07 14:43:34', '2026-12-07 14:43:34'),
(12, 44432, 4, 'EYE LINER PENCIL', 'UREMBO', NULL, 833, 4, 2, 500.00, 1000.00, 700.00, NULL, NULL, NULL, NULL, 'WHITE', NULL, 11, '2026-12-07 16:50:19', '2026-12-07 16:50:19'),
(13, 44430, 4, 'KARITE EYELINER PENCIL', 'UREMBO', NULL, 833, 2, 2, 4000.00, 6000.00, 5000.00, NULL, NULL, NULL, NULL, 'BLACK', NULL, 11, '2026-12-07 16:55:35', '2026-12-07 16:55:35'),
(14, 44211, 4, 'PACO RABANNE', 'INVICTUS', 134, 833, 1, 2, 12000.00, 25000.00, 15000.00, NULL, '3349668515660', '2028-09-01', '100ML', 'GRAY', NULL, 11, '2026-12-09 11:23:11', '2026-12-09 11:23:11');

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `supplier_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `purchase_price` decimal(15,2) NOT NULL,
  `total_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `remaining_credit` decimal(15,2) NOT NULL DEFAULT 0.00,
  `payment_type` enum('cash','credit') NOT NULL DEFAULT 'cash',
  `amount_paid` decimal(15,2) NOT NULL DEFAULT 0.00,
  `sale_type` enum('retail','wholesale','both') NOT NULL DEFAULT 'retail',
  `invoice_number` varchar(255) DEFAULT NULL,
  `purchased_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchase_invoices`
--

CREATE TABLE `purchase_invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `supplier_id` bigint(20) UNSIGNED NOT NULL,
  `invoice_number` varchar(255) DEFAULT NULL,
  `total_amount` decimal(12,2) NOT NULL,
  `amount_paid` decimal(12,2) NOT NULL DEFAULT 0.00,
  `remaining_credit` decimal(15,2) NOT NULL DEFAULT 0.00,
  `remaining_amount` decimal(12,2) NOT NULL,
  `purchased_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `payment_type` varchar(255) NOT NULL DEFAULT 'credit',
  `status` varchar(20) NOT NULL DEFAULT 'received',
  `ordered_at` timestamp NULL DEFAULT NULL,
  `received_at` timestamp NULL DEFAULT NULL,
  `received_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_invoices`
--

INSERT INTO `purchase_invoices` (`id`, `shop_id`, `supplier_id`, `invoice_number`, `total_amount`, `amount_paid`, `remaining_credit`, `remaining_amount`, `purchased_at`, `created_at`, `updated_at`, `payment_type`, `status`, `ordered_at`, `received_at`, `received_by`) VALUES
(2, 4, 1, NULL, 4000.00, 4000.00, 0.00, 0.00, '2026-11-21 14:03:05', '2026-11-21 14:03:05', '2026-11-23 15:09:59', 'cash', 'cancelled', '2026-11-21 14:03:05', NULL, NULL),
(3, 4, 2, '001', 246000.00, 246000.00, 0.00, 0.00, '2026-11-23 12:56:03', '2026-11-23 12:46:16', '2026-11-23 12:56:03', 'cash', 'received', '2026-11-23 12:46:16', '2026-11-23 12:56:03', 11),
(4, 4, 2, '002', 671500.00, 671500.00, 0.00, 0.00, '2026-11-23 14:52:30', '2026-11-23 14:37:47', '2026-11-23 14:52:30', 'cash', 'received', '2026-11-23 14:37:47', '2026-11-23 14:52:30', 11),
(5, 4, 2, '002', 213000.00, 213000.00, 0.00, 0.00, '2026-11-23 15:09:16', '2026-11-23 15:05:49', '2026-11-23 15:09:16', 'cash', 'received', '2026-11-23 15:05:49', '2026-11-23 15:09:16', 11),
(6, 4, 2, '002', 1827000.00, 1827000.00, 0.00, 0.00, '2026-11-25 15:13:48', '2026-11-25 15:13:03', '2026-11-25 15:13:48', 'cash', 'received', '2026-11-25 15:13:03', '2026-11-25 15:13:48', 11),
(7, 4, 2, '001', 80500.00, 80500.00, 0.00, 0.00, '2026-11-25 15:32:57', '2026-11-25 15:31:37', '2026-11-25 15:32:57', 'cash', 'received', '2026-11-25 15:31:37', '2026-11-25 15:32:57', 11),
(8, 4, 2, '003', 644100.00, 644100.00, 0.00, 0.00, '2026-11-27 16:02:57', '2026-11-27 16:01:52', '2026-11-27 16:02:57', 'cash', 'received', '2026-11-27 16:01:52', '2026-11-27 16:02:57', 11),
(9, 4, 5, '004', 104900.00, 104900.00, 0.00, 0.00, '2026-12-01 15:28:14', '2026-12-01 15:26:51', '2026-12-01 15:28:14', 'cash', 'received', '2026-12-01 15:26:51', '2026-12-01 15:28:14', 11),
(10, 4, 2, '004', 253648.00, 253648.00, 0.00, 0.00, '2026-12-03 15:01:20', '2026-12-03 15:00:51', '2026-12-03 15:01:20', 'cash', 'received', '2026-12-03 15:00:51', '2026-12-03 15:01:20', 11),
(11, 4, 2, '004', 22400.00, 22400.00, 0.00, 0.00, '2026-12-06 05:43:39', '2026-12-03 15:05:08', '2026-12-06 05:43:39', 'cash', 'received', '2026-12-03 15:05:08', '2026-12-06 05:43:39', 11);

-- --------------------------------------------------------

--
-- Table structure for table `purchase_items`
--

CREATE TABLE `purchase_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `purchase_invoice_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `ordered_quantity` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `purchase_price` decimal(15,2) NOT NULL,
  `selling_price` decimal(15,2) DEFAULT NULL,
  `wholesale_price` decimal(15,2) DEFAULT NULL,
  `expire_date` date DEFAULT NULL,
  `total` decimal(15,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchase_items`
--

INSERT INTO `purchase_items` (`id`, `purchase_invoice_id`, `product_id`, `ordered_quantity`, `quantity`, `purchase_price`, `selling_price`, `wholesale_price`, `expire_date`, `total`, `created_at`, `updated_at`) VALUES
(2, 2, 44376, 2, 0, 2000.00, 5000.00, 3500.00, NULL, 4000.00, '2026-11-21 14:03:05', '2026-11-21 14:03:05'),
(3, 3, 44607, 3, 3, 33000.00, 40000.00, 35000.00, '2030-05-13', 99000.00, '2026-11-23 12:46:16', '2026-11-23 12:56:03'),
(4, 3, 44608, 3, 3, 13000.00, 20000.00, 15000.00, NULL, 39000.00, '2026-11-23 12:46:16', '2026-11-23 12:56:03'),
(5, 3, 44609, 4, 4, 7000.00, 15000.00, 9000.00, '2031-06-10', 28000.00, '2026-11-23 12:46:16', '2026-11-23 12:56:03'),
(6, 3, 44610, 4, 4, 20000.00, 35000.00, 24000.00, '2029-07-11', 80000.00, '2026-11-23 12:46:16', '2026-11-23 12:56:03'),
(7, 4, 44611, 3, 3, 15000.00, 30000.00, 18000.00, '2029-09-01', 45000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(8, 4, 44612, 2, 2, 18000.00, 25000.00, 20000.00, '2029-09-26', 36000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(9, 4, 44613, 2, 2, 25000.00, 35000.00, 27500.00, '2030-08-06', 50000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(10, 4, 44614, 3, 3, 7000.00, 10000.00, 8500.00, '2030-05-25', 21000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(11, 4, 44615, 3, 3, 11000.00, 15000.00, 12500.00, '2031-08-09', 33000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(12, 4, 44616, 4, 4, 5500.00, 8000.00, 6500.00, '2029-03-15', 22000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(13, 4, 44617, 3, 3, 8500.00, 12000.00, 9500.00, '2027-04-01', 25500.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(14, 4, 44618, 2, 2, 50000.00, 60000.00, 53000.00, NULL, 100000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(15, 4, 44619, 2, 2, 13000.00, 18000.00, 14500.00, '2028-07-23', 26000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(16, 4, 44620, 3, 3, 11000.00, 15000.00, 12000.00, '2029-04-01', 33000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(17, 4, 44621, 4, 4, 8500.00, 13000.00, 9500.00, '2029-10-20', 34000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(18, 4, 44622, 3, 3, 18000.00, 25000.00, 19500.00, NULL, 54000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(19, 4, 44623, 2, 2, 10000.00, 15000.00, 12500.00, '2028-08-01', 20000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(20, 4, 44624, 2, 2, 13000.00, 25000.00, 14500.00, NULL, 26000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(21, 4, 44625, 2, 2, 13000.00, 25000.00, 14500.00, NULL, 26000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(22, 4, 44626, 6, 6, 6000.00, 8000.00, 7000.00, '2029-05-22', 36000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(23, 4, 44627, 6, 6, 6000.00, 8000.00, 7000.00, '2029-10-13', 36000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(24, 4, 44628, 6, 6, 2500.00, 4000.00, 3000.00, '2029-08-19', 15000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(25, 4, 44629, 6, 6, 2500.00, 4000.00, 3000.00, '2029-06-18', 15000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(26, 4, 44630, 6, 6, 3000.00, 5000.00, 3500.00, '2028-03-01', 18000.00, '2026-11-23 14:37:47', '2026-11-23 14:52:30'),
(27, 5, 43896, 3, 3, 16000.00, 20000.00, 17500.00, '2029-09-01', 48000.00, '2026-11-23 15:05:49', '2026-11-23 15:09:16'),
(28, 5, 43965, 2, 2, 13000.00, 25000.00, 15500.00, NULL, 26000.00, '2026-11-23 15:05:49', '2026-11-23 15:09:16'),
(29, 5, 43964, 2, 2, 50000.00, 55000.00, 51500.00, NULL, 100000.00, '2026-11-23 15:05:49', '2026-11-23 15:09:16'),
(30, 5, 43902, 3, 3, 13000.00, 15000.00, 14500.00, '2029-01-06', 39000.00, '2026-11-23 15:05:49', '2026-11-23 15:09:16'),
(31, 6, 44533, 6, 6, 2500.00, 3500.00, 2800.00, '2030-11-01', 15000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(32, 6, 44055, 6, 6, 2250.00, 3500.00, 2800.00, '2027-09-01', 13500.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(33, 6, 44632, 1, 1, 15000.00, 18000.00, 16500.00, '2028-06-01', 15000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(34, 6, 44633, 1, 1, 15000.00, 18000.00, 16500.00, '2029-05-05', 15000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(35, 6, 44634, 1, 1, 15000.00, 18000.00, 16500.00, '2029-04-08', 15000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(36, 6, 44635, 1, 1, 15000.00, 18000.00, 16500.00, '2029-02-26', 15000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(37, 6, 44636, 1, 1, 15000.00, 18000.00, 16500.00, '2029-06-05', 15000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(38, 6, 44029, 1, 1, 8500.00, 12000.00, 9500.00, '2029-03-31', 8500.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(39, 6, 44028, 1, 1, 8500.00, 12000.00, 9500.00, '2028-08-31', 8500.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(40, 6, 44637, 1, 1, 8500.00, 12000.00, 9500.00, '2029-03-03', 8500.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(41, 6, 44638, 2, 2, 12000.00, 13000.00, 15000.00, NULL, 24000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(42, 6, 44343, 3, 3, 6500.00, 10000.00, 7500.00, '2028-08-01', 19500.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(43, 6, 44639, 4, 4, 6500.00, 10000.00, 7500.00, '2028-01-01', 26000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(44, 6, 44340, 4, 4, 7000.00, 10000.00, 8500.00, '2031-08-08', 28000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(45, 6, 44591, 4, 4, 3500.00, 6000.00, 4000.00, '2031-06-22', 14000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(46, 6, 44640, 2, 2, 3500.00, 6000.00, 4500.00, '2030-10-06', 7000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(47, 6, 44641, 3, 3, 8500.00, 12000.00, 9500.00, NULL, 25500.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(48, 6, 44642, 6, 6, 3500.00, 5000.00, 4000.00, '2031-02-11', 21000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(49, 6, 44335, 4, 4, 5750.00, 8000.00, 6500.00, '2030-03-31', 23000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(50, 6, 44643, 6, 6, 3500.00, 5000.00, 4000.00, '2030-03-31', 21000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(51, 6, 44644, 4, 4, 3250.00, 5000.00, 3800.00, '2028-08-31', 13000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(52, 6, 44645, 3, 3, 8000.00, 10000.00, 9000.00, '2027-01-10', 24000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(53, 6, 44646, 3, 3, 9000.00, 12000.00, 9500.00, '2031-04-10', 27000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(54, 6, 44080, 4, 4, 8000.00, 12000.00, 9000.00, '2030-10-15', 32000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(55, 6, 44312, 6, 6, 8000.00, 10000.00, 9000.00, '2029-08-01', 48000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(56, 6, 44647, 3, 3, 10000.00, 15000.00, 11000.00, '2029-06-10', 30000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(57, 6, 44648, 3, 3, 10000.00, 15000.00, 11000.00, '2029-06-11', 30000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(58, 6, 44649, 2, 2, 75000.00, 95000.00, 80000.00, '2027-08-31', 150000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(59, 6, 44650, 2, 2, 32000.00, 38000.00, 33000.00, '2028-04-30', 64000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(60, 6, 44651, 3, 3, 22000.00, 28000.00, 23500.00, '2028-11-30', 66000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(61, 6, 44652, 3, 3, 25000.00, 30000.00, 26500.00, NULL, 75000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(62, 6, 44653, 2, 2, 30000.00, 38000.00, 33000.00, '2028-11-30', 60000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(63, 6, 43984, 3, 3, 30000.00, 40000.00, 33000.00, '2028-05-18', 90000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(64, 6, 44654, 3, 3, 30000.00, 40000.00, 33000.00, '2027-12-26', 90000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(65, 6, 44655, 3, 3, 30000.00, 35000.00, 33000.00, '2028-09-30', 90000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(66, 6, 44656, 12, 12, 4000.00, 8000.00, 5500.00, '2029-04-30', 48000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(67, 6, 44657, 3, 3, 23000.00, 28000.00, 24500.00, '2029-01-01', 69000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(68, 6, 44658, 3, 3, 20000.00, 30000.00, 22000.00, '2028-09-14', 60000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(69, 6, 44659, 2, 2, 25000.00, 35000.00, 27500.00, '2028-12-29', 50000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(70, 6, 44660, 2, 2, 25000.00, 35000.00, 26500.00, '2029-08-29', 50000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(71, 6, 44661, 2, 2, 25000.00, 35000.00, 26500.00, '2027-12-12', 50000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(72, 6, 44662, 2, 2, 45000.00, 46500.00, 52000.00, NULL, 90000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(73, 6, 44663, 3, 3, 15000.00, 25000.00, 17000.00, NULL, 45000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(74, 6, 44664, 3, 3, 25000.00, 35000.00, 26500.00, NULL, 75000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(75, 6, 44039, 1, 1, 8000.00, 12000.00, 9000.00, '2028-08-18', 8000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(76, 6, 44665, 1, 1, 8000.00, 12000.00, 9000.00, '2028-07-17', 8000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(77, 6, 44666, 1, 1, 8000.00, 12000.00, 9000.00, '2028-08-14', 8000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(78, 6, 44578, 4, 4, 6000.00, 8000.00, 7500.00, '2031-02-11', 24000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(79, 6, 44667, 1, 1, 15000.00, 18000.00, 16500.00, '2028-01-25', 15000.00, '2026-11-25 15:13:03', '2026-11-25 15:13:48'),
(80, 7, 44668, 1, 1, 17500.00, 25000.00, 18500.00, NULL, 17500.00, '2026-11-25 15:31:37', '2026-11-25 15:32:57'),
(81, 7, 44669, 1, 1, 15000.00, 25000.00, 16500.00, '2028-09-30', 15000.00, '2026-11-25 15:31:37', '2026-11-25 15:32:57'),
(82, 7, 44670, 1, 1, 17500.00, 20000.00, 18500.00, NULL, 17500.00, '2026-11-25 15:31:37', '2026-11-25 15:32:57'),
(83, 7, 44671, 1, 1, 15500.00, 25001.00, 16500.00, '2027-07-09', 15500.00, '2026-11-25 15:31:37', '2026-11-25 15:32:57'),
(84, 7, 44672, 1, 1, 15000.00, 20000.00, 16500.00, '2028-03-31', 15000.00, '2026-11-25 15:31:37', '2026-11-25 15:32:57'),
(85, 8, 44673, 1, 1, 8000.00, 12000.00, 9000.00, '2028-09-10', 8000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(86, 8, 44674, 1, 1, 8000.00, 12000.00, 9000.00, '2028-02-11', 8000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(87, 8, 44675, 2, 2, 8000.00, 12000.00, 9000.00, '2029-02-24', 16000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(88, 8, 44676, 6, 6, 3000.00, 6000.00, 4000.00, '2027-11-28', 18000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(89, 8, 44677, 1, 1, 3000.00, 6000.00, 4000.00, '2027-11-30', 3000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(90, 8, 44678, 1, 1, 6000.00, 7500.00, 6500.00, '2028-08-08', 6000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(91, 8, 44679, 4, 4, 8000.00, 9000.00, 10000.00, '2028-04-27', 32000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(92, 8, 44680, 3, 3, 13000.00, 17000.00, 15000.00, '2029-01-07', 39000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(93, 8, 44681, 21, 21, 10000.00, 20000.00, 12000.00, '2027-05-31', 210000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(94, 8, 44682, 5, 5, 10000.00, 20000.00, 12000.00, '2027-05-31', 50000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(95, 8, 44683, 5, 5, 10000.00, 20000.00, 12000.00, '2027-01-31', 50000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(96, 8, 44684, 4, 4, 22500.00, 25000.00, 23000.00, NULL, 90000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(97, 8, 44685, 1, 1, 4500.00, 9000.00, 5000.00, '2028-01-08', 4500.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(98, 8, 44686, 2, 2, 4500.00, 9000.00, 5000.00, '2028-04-08', 9000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(99, 8, 44687, 3, 3, 4500.00, 9000.00, 5000.00, '2028-01-08', 13500.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(100, 8, 44688, 3, 3, 5500.00, 9000.00, 6500.00, '2028-06-27', 16500.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(101, 8, 44689, 5, 5, 4000.00, 6000.00, 4500.00, '2028-11-27', 20000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(102, 8, 44690, 2, 2, 6000.00, 10000.00, 7000.00, '2028-07-31', 12000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(103, 8, 44691, 2, 2, 4500.00, 9000.00, 5500.00, '2028-12-31', 9000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(104, 8, 44692, 3, 3, 700.00, 1000.00, 750.00, '2028-06-30', 2100.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(105, 8, 44693, 5, 5, 700.00, 1500.00, 800.00, '2027-12-31', 3500.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(106, 8, 44694, 6, 6, 3000.00, 4000.00, 3500.00, '2029-12-31', 18000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(107, 8, 44695, 1, 1, 6000.00, 10000.00, 7500.00, '2031-04-30', 6000.00, '2026-11-27 16:01:52', '2026-11-27 16:02:57'),
(108, 9, 44696, 42, 42, 700.00, 1500.00, 900.00, '2029-12-31', 29400.00, '2026-12-01 15:26:51', '2026-12-01 15:28:14'),
(109, 9, 44697, 9, 9, 1500.00, 3000.00, 2000.00, NULL, 13500.00, '2026-12-01 15:26:51', '2026-12-01 15:28:14'),
(110, 9, 44698, 15, 15, 500.00, 2500.00, 999.00, NULL, 7500.00, '2026-12-01 15:26:51', '2026-12-01 15:28:14'),
(111, 9, 44699, 3, 3, 2700.00, 3500.00, 3000.00, NULL, 8100.00, '2026-12-01 15:26:51', '2026-12-01 15:28:14'),
(112, 9, 44700, 16, 16, 2700.00, 4500.00, 3500.00, NULL, 43200.00, '2026-12-01 15:26:51', '2026-12-01 15:28:14'),
(113, 9, 44701, 4, 4, 800.00, 1500.00, 1000.00, NULL, 3200.00, '2026-12-01 15:26:51', '2026-12-01 15:28:14'),
(114, 10, 44702, 4, 4, 3000.00, 5000.00, 3500.00, '2029-03-31', 12000.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(115, 10, 44052, 5, 5, 4000.00, 6000.00, 5500.00, '2028-06-01', 20000.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(116, 10, 44703, 5, 5, 700.00, 1500.00, 850.00, '2028-04-11', 3500.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(117, 10, 44704, 2, 2, 18000.00, 25000.00, 19500.00, NULL, 36000.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(118, 10, 44705, 3, 3, 5000.00, 10000.00, 7000.00, NULL, 15000.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(119, 10, 44706, 3, 3, 3500.00, 6000.00, 4500.00, '2028-08-14', 10500.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(120, 10, 44679, 3, 3, 8000.00, 9000.00, 10000.00, '2028-04-27', 24000.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(121, 10, 44707, 1, 1, 11500.00, 14000.00, 12500.00, NULL, 11500.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(122, 10, 44708, 1, 1, 4700.00, 6000.00, 5000.00, NULL, 4700.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(123, 10, 44709, 10, 10, 500.00, 1500.00, 800.00, NULL, 5000.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(124, 10, 44710, 3, 3, 2000.00, 3000.00, 2500.00, NULL, 6000.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(125, 10, 44711, 6, 6, 708.00, 2500.00, 1000.00, NULL, 4248.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(126, 10, 44712, 2, 2, 17500.00, 20000.00, 18500.00, NULL, 35000.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(127, 10, 44713, 14, 14, 750.00, 2500.00, 1000.00, NULL, 10500.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(128, 10, 44714, 9, 9, 800.00, 2000.00, 1000.00, NULL, 7200.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(129, 10, 44715, 10, 10, 1500.00, 3000.00, 1800.00, NULL, 15000.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(130, 10, 44716, 8, 8, 1500.00, 2500.00, 1800.00, NULL, 12000.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(131, 10, 44717, 11, 11, 500.00, 1500.00, 800.00, NULL, 5500.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(132, 10, 44718, 5, 5, 200.00, 500.00, 300.00, NULL, 1000.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(133, 10, 44281, 3, 3, 4500.00, 6000.00, 5500.00, '2028-08-01', 13500.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(134, 10, 44719, 1, 1, 1500.00, 3000.00, 1800.00, NULL, 1500.00, '2026-12-03 15:00:51', '2026-12-03 15:01:20'),
(135, 11, 44548, 1, 1, 22400.00, 38000.00, 25000.00, '2028-08-01', 22400.00, '2026-12-03 15:05:08', '2026-12-06 05:43:39');

-- --------------------------------------------------------

--
-- Table structure for table `purchase_returns`
--

CREATE TABLE `purchase_returns` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `purchase_item_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `processed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `returned_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'Full system access', '2026-07-20 10:01:24', '2026-07-20 10:01:24'),
(2, 'manager', 'Manage operations', '2026-07-20 10:01:24', '2026-07-20 10:01:24'),
(3, 'staff', 'Staff user access', '2026-07-20 10:01:24', '2026-07-20 10:01:24'),
(4, 'cashier', 'Handle sales and payments', '2026-07-20 10:01:26', '2026-07-20 10:01:26'),
(5, 'Distributor', NULL, NULL, NULL),
(6, 'supervisor', NULL, '2026-12-07 12:23:10', '2026-12-07 12:23:10');

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `permission` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_permissions`
--

INSERT INTO `role_permissions` (`id`, `role_id`, `permission`, `created_at`, `updated_at`) VALUES
(1, 2, 'distributions.view', '2026-10-20 07:29:55', '2026-10-20 07:29:55'),
(2, 2, 'distributions.create', '2026-10-20 07:29:55', '2026-10-20 07:29:55'),
(3, 2, 'distributions.settle', '2026-10-20 07:29:55', '2026-10-20 07:29:55'),
(4, 2, 'stores.view', '2026-10-20 07:29:55', '2026-10-20 07:29:55'),
(5, 2, 'stores.create', '2026-10-20 07:29:55', '2026-10-20 07:29:55'),
(6, 2, 'stores.edit', '2026-10-20 07:29:55', '2026-10-20 07:29:55'),
(7, 2, 'stores.delete', '2026-10-20 07:29:55', '2026-10-20 07:29:55'),
(8, 2, 'sms.view', '2026-10-20 07:29:55', '2026-10-20 07:29:55'),
(9, 2, 'sms.send', '2026-10-20 07:29:55', '2026-10-20 07:29:55'),
(10, 3, 'sales.list', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(11, 3, 'sales.export', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(12, 3, 'customers.view', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(13, 3, 'customers.payment', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(14, 3, 'expenses.view', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(15, 3, 'expenses.create', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(16, 3, 'order-requests.view', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(17, 3, 'order-requests.purchased', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(18, 3, 'products.list', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(19, 3, 'prices.view', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(20, 3, 'purchases.create', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(21, 3, 'transfers.view', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(22, 3, 'transfers.create', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(23, 3, 'pos.sell', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(24, 3, 'sales.view', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(25, 3, 'customers.manage', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(26, 3, 'expenses.manage', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(27, 3, 'orders.create', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(28, 3, 'orders.view', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(29, 3, 'products.view', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(30, 3, 'issues.report', '2026-11-05 13:46:17', '2026-11-05 13:46:17'),
(31, 6, 'dashboard.view', '2026-12-07 12:24:34', '2026-12-07 12:24:34'),
(32, 6, 'shops.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(33, 6, 'staff.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(34, 6, 'issues.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(35, 6, 'sales.list', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(36, 6, 'sales.export', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(37, 6, 'sales-returns.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(38, 6, 'sales-returns.create', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(39, 6, 'customers.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(40, 6, 'customers.payment', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(41, 6, 'expenses.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(42, 6, 'expenses.create', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(43, 6, 'fixed-expenses.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(44, 6, 'fixed-expenses.create', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(45, 6, 'order-requests.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(46, 6, 'products.list', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(47, 6, 'catalog.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(48, 6, 'catalog.create', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(49, 6, 'suppliers.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(50, 6, 'suppliers.create', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(51, 6, 'suppliers.products', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(52, 6, 'purchases.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(53, 6, 'purchases.create', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(54, 6, 'purchases.receive', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(55, 6, 'purchase-returns.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(56, 6, 'purchase-returns.create', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(57, 6, 'transfers.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(58, 6, 'transfers.create', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(59, 6, 'pos.sell', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(60, 6, 'sales.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(61, 6, 'customers.manage', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(62, 6, 'expenses.manage', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(63, 6, 'orders.create', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(64, 6, 'orders.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(65, 6, 'products.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(66, 6, 'issues.report', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(67, 6, 'stores.view', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(68, 6, 'stores.create', '2026-12-07 12:56:16', '2026-12-07 12:56:16'),
(69, 6, 'distributions.view', '2026-12-07 12:56:17', '2026-12-07 12:56:17'),
(70, 6, 'distributions.create', '2026-12-07 12:56:17', '2026-12-07 12:56:17'),
(71, 6, 'distributions.settle', '2026-12-07 12:56:17', '2026-12-07 12:56:17'),
(72, 6, 'sms.view', '2026-12-07 12:56:17', '2026-12-07 12:56:17'),
(73, 6, 'sms.send', '2026-12-07 12:56:17', '2026-12-07 12:56:17'),
(74, 6, 'credit.view', '2026-12-07 12:58:23', '2026-12-07 12:58:23'),
(75, 6, 'products.create', '2026-12-08 08:42:56', '2026-12-08 08:42:56');

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `client_reference` varchar(64) DEFAULT NULL,
  `staff_id` bigint(20) UNSIGNED DEFAULT NULL,
  `admin_id` bigint(20) UNSIGNED DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `distribution_id` bigint(20) UNSIGNED DEFAULT NULL,
  `customer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `bill_discount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `shipping` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `payment_method` varchar(255) NOT NULL DEFAULT 'mpesa',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `payment_type` varchar(255) DEFAULT NULL,
  `payment_method_id` bigint(20) UNSIGNED DEFAULT NULL,
  `received_amount` decimal(15,2) DEFAULT NULL,
  `remaining_amount` decimal(15,2) DEFAULT NULL,
  `change_amount` decimal(15,2) DEFAULT NULL,
  `fine_amount` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`id`, `client_reference`, `staff_id`, `admin_id`, `shop_id`, `distribution_id`, `customer_id`, `bill_discount`, `shipping`, `total`, `payment_method`, `created_at`, `updated_at`, `payment_type`, `payment_method_id`, `received_amount`, `remaining_amount`, `change_amount`, `fine_amount`) VALUES
(7, NULL, 12, NULL, 4, NULL, NULL, 5000.00, 0.00, 40000.00, 'cash', '2026-11-05 14:35:46', '2026-11-05 14:35:46', NULL, NULL, 40000.00, 0.00, 0.00, 0.00),
(8, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 2000.00, 'cash', '2026-11-11 07:54:52', '2026-11-11 07:54:52', NULL, NULL, 2000.00, 0.00, 0.00, 0.00),
(9, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 6000.00, 'cash', '2026-11-11 08:38:36', '2026-11-11 08:38:36', NULL, NULL, 6000.00, 0.00, 0.00, 0.00),
(10, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 10000.00, 'cash', '2026-11-11 10:30:27', '2026-11-11 10:30:27', NULL, NULL, 10000.00, 0.00, 0.00, 0.00),
(11, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 36000.00, 'cash', '2026-11-11 10:49:58', '2026-11-11 10:49:58', NULL, NULL, 36000.00, 0.00, 0.00, 0.00),
(12, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 11000.00, 'cash', '2026-11-11 12:06:13', '2026-11-11 12:06:13', NULL, NULL, 11000.00, 0.00, 0.00, 0.00),
(13, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-11-11 12:29:21', '2026-11-11 12:29:21', NULL, NULL, 5000.00, 0.00, 0.00, 0.00),
(14, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 10000.00, 'mobile', '2026-11-11 13:13:44', '2026-11-11 13:13:44', NULL, NULL, 0.00, 0.00, 0.00, 0.00),
(15, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 17000.00, 'bank', '2026-11-11 13:24:35', '2026-11-11 13:24:35', 'NMB', NULL, 0.00, 0.00, 0.00, 0.00),
(16, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 24000.00, 'cash', '2026-11-12 12:37:55', '2026-11-12 12:37:55', NULL, NULL, 24000.00, 0.00, 0.00, 0.00),
(17, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 20000.00, 'cash', '2026-11-13 04:51:19', '2026-11-13 04:51:19', NULL, NULL, 20000.00, 0.00, 0.00, 0.00),
(18, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 25000.00, 'mobile', '2026-11-13 05:00:14', '2026-11-13 05:00:14', 'mpesa', NULL, 0.00, 0.00, 0.00, 0.00),
(19, NULL, 12, NULL, 4, NULL, NULL, 2000.00, 0.00, 28000.00, 'cash', '2026-11-13 05:03:03', '2026-12-01 16:21:25', NULL, NULL, 53000.00, 0.00, 0.00, 0.00),
(20, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-11-13 12:58:04', '2026-11-13 12:58:04', NULL, NULL, 5000.00, 0.00, 0.00, 0.00),
(21, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-13 14:31:17', '2026-12-01 14:26:27', NULL, NULL, 12000.00, 0.00, 0.00, 0.00),
(22, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-13 14:31:17', '2026-12-01 14:27:45', NULL, NULL, 12000.00, 0.00, 0.00, 0.00),
(23, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-11-13 14:57:37', '2026-11-13 14:57:37', NULL, NULL, 5000.00, 0.00, 0.00, 0.00),
(24, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 2000.00, 'cash', '2026-11-16 07:33:38', '2026-11-16 07:33:38', NULL, NULL, 2000.00, 0.00, 0.00, 0.00),
(25, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 14000.00, 'cash', '2026-11-16 11:40:00', '2026-11-16 11:40:00', NULL, NULL, 14000.00, 0.00, 0.00, 0.00),
(26, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 7000.00, 'cash', '2026-11-16 12:06:43', '2026-11-16 12:06:43', NULL, NULL, 7000.00, 0.00, 0.00, 0.00),
(27, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 7000.00, 'cash', '2026-11-16 14:00:53', '2026-11-16 14:00:53', NULL, NULL, 7000.00, 0.00, 0.00, 0.00),
(28, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'mobile', '2026-11-17 05:24:19', '2026-12-01 13:36:25', 'mpesa', NULL, 0.00, 0.00, 0.00, 0.00),
(29, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 1500.00, 'mobile', '2026-11-17 05:24:19', '2026-11-17 05:24:19', 'mpesa', NULL, 0.00, 0.00, 0.00, 0.00),
(30, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 103000.00, 'mobile', '2026-11-17 08:30:34', '2026-11-17 08:30:34', 'mpesa', NULL, 0.00, 0.00, 0.00, 0.00),
(31, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 8000.00, 'cash', '2026-11-18 05:11:15', '2026-11-18 05:11:15', NULL, NULL, 8000.00, 0.00, 0.00, 0.00),
(32, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-18 12:05:03', '2026-12-01 13:34:12', NULL, NULL, 5000.00, 0.00, 0.00, 0.00),
(33, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-11-18 12:05:03', '2026-11-18 12:05:03', NULL, NULL, 5000.00, 0.00, 0.00, 0.00),
(34, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 3000.00, 'cash', '2026-11-18 12:24:45', '2026-11-18 12:24:45', NULL, NULL, 3000.00, 0.00, 0.00, 0.00),
(35, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-18 12:24:45', '2026-12-01 13:35:26', NULL, NULL, 3000.00, 0.00, 0.00, 0.00),
(36, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-11-18 13:12:49', '2026-11-18 13:12:49', NULL, NULL, 5000.00, 0.00, 0.00, 0.00),
(38, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-11-18 15:31:09', '2026-11-18 15:31:09', NULL, NULL, 5000.00, 0.00, 0.00, 0.00),
(39, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 10000.00, 'cash', '2026-11-19 05:22:33', '2026-11-19 05:22:33', NULL, NULL, 10000.00, 0.00, 0.00, 0.00),
(40, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 33500.00, 'cash', '2026-11-19 08:35:32', '2026-11-19 08:35:32', NULL, NULL, 33500.00, 0.00, 0.00, 0.00),
(42, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-19 08:44:23', '2026-12-01 13:22:18', NULL, NULL, 5000.00, 0.00, 0.00, 0.00),
(43, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-11-19 08:44:23', '2026-11-19 08:44:23', NULL, NULL, 5000.00, 0.00, 0.00, 0.00),
(44, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 39000.00, 'cash', '2026-11-19 13:00:26', '2026-11-19 13:00:26', NULL, NULL, 39000.00, 0.00, 0.00, 0.00),
(45, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 15000.00, 'mobile', '2026-11-19 13:57:23', '2026-11-19 13:57:23', 'mpesa', NULL, 0.00, 0.00, 0.00, 0.00),
(46, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 33000.00, 'cash', '2026-11-19 13:58:14', '2026-11-19 13:58:14', NULL, NULL, 33000.00, 0.00, 0.00, 0.00),
(47, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-19 13:58:14', '2026-12-01 13:25:34', NULL, NULL, 33000.00, 0.00, 0.00, 0.00),
(48, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-19 13:58:14', '2026-12-01 13:24:35', NULL, NULL, 33000.00, 0.00, 0.00, 0.00),
(49, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 6000.00, 'cash', '2026-11-19 14:32:25', '2026-11-19 14:32:25', NULL, NULL, 6000.00, 0.00, 0.00, 0.00),
(50, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-20 12:42:18', '2026-12-01 13:20:03', 'Cash', 1, 10000.00, 0.00, 0.00, 0.00),
(51, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-20 12:42:18', '2026-12-01 13:03:53', 'Cash', 1, 10000.00, 0.00, 0.00, 0.00),
(52, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-20 12:43:55', '2026-12-01 12:49:04', 'Cash', 1, 9000.00, 0.00, 0.00, 0.00),
(53, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-20 12:43:55', '2026-12-01 12:49:41', 'Cash', 1, 9000.00, 0.00, 0.00, 0.00),
(54, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 10000.00, 'cash', '2026-11-20 12:45:42', '2026-11-20 12:45:42', 'Cash', 1, 10000.00, 0.00, 0.00, 0.00),
(55, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 6000.00, 'cash', '2026-11-20 14:12:22', '2026-11-20 14:12:22', 'Cash', 1, 6000.00, 0.00, 0.00, 0.00),
(56, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 12000.00, 'cash', '2026-11-20 14:33:31', '2026-11-20 14:33:31', 'Cash', 1, 12000.00, 0.00, 0.00, 0.00),
(57, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 43000.00, 'cash', '2026-11-20 15:52:10', '2026-11-20 15:52:10', 'Cash', 1, 43000.00, 0.00, 0.00, 0.00),
(58, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 16000.00, 'mobile', '2026-11-21 06:22:05', '2026-11-21 06:22:05', 'M-Pesa', 2, 0.00, 0.00, 0.00, 0.00),
(59, '1c7c1050-d127-4fd3-9e15-7fad30f5bb78', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 11000.00, 'mobile', '2026-11-21 12:46:30', '2026-11-21 12:46:30', 'M-Pesa', NULL, 11000.00, 0.00, 0.00, 0.00),
(60, '3af42884-890b-438e-963d-0cf1e1e239e1', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 8000.00, 'cash', '2026-11-21 14:32:05', '2026-11-21 14:32:05', NULL, NULL, 8000.00, 0.00, 0.00, 0.00),
(61, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 14000.00, 'cash', '2026-11-23 06:30:29', '2026-11-23 06:30:29', 'Cash', 1, 14000.00, 0.00, 0.00, 0.00),
(62, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 8000.00, 'cash', '2026-11-23 06:31:14', '2026-11-23 06:31:14', 'Cash', 1, 8000.00, 0.00, 0.00, 0.00),
(63, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 9000.00, 'cash', '2026-11-23 06:42:19', '2026-11-23 06:42:19', 'Cash', 1, 9000.00, 0.00, 0.00, 0.00),
(64, NULL, 12, NULL, 4, NULL, NULL, 2000.00, 0.00, 10000.00, 'cash', '2026-11-23 07:02:17', '2026-11-23 07:02:17', 'Cash', 1, 10000.00, 0.00, 0.00, 0.00),
(65, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-23 07:54:45', '2026-12-01 12:20:18', 'Cash', 1, 10000.00, 0.00, 0.00, 0.00),
(66, NULL, 12, NULL, 4, NULL, NULL, 1000.00, 0.00, 0.00, 'cash', '2026-11-23 08:03:21', '2026-12-01 12:01:52', 'Cash', 1, 6000.00, 0.00, 0.00, 0.00),
(67, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 30000.00, 'cash', '2026-11-23 09:23:09', '2026-11-23 09:23:09', 'Cash', 1, 30000.00, 0.00, 0.00, 0.00),
(68, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 15000.00, 'cash', '2026-11-23 10:22:38', '2026-11-23 10:22:38', 'Cash', 1, 15000.00, 0.00, 0.00, 0.00),
(69, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-23 11:53:08', '2026-12-01 12:00:38', 'Cash', 1, 10000.00, 0.00, 0.00, 0.00),
(70, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-23 11:53:08', '2026-12-01 12:10:57', 'Cash', 1, 10000.00, 0.00, 0.00, 0.00),
(71, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-23 11:53:08', '2026-12-01 12:19:19', 'Cash', 1, 10000.00, 0.00, 0.00, 0.00),
(72, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-23 15:39:04', '2026-12-01 12:22:44', 'Cash', 1, 6000.00, 0.00, 0.00, 0.00),
(73, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-26 10:44:05', '2026-12-01 14:52:34', 'Cash', 1, 2000.00, 0.00, 0.00, 0.00),
(74, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 2000.00, 'cash', '2026-11-26 10:44:05', '2026-11-26 10:44:05', 'Cash', 1, 2000.00, 0.00, 0.00, 0.00),
(75, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-26 10:44:44', '2026-12-01 14:51:45', 'Cash', 1, 2000.00, 0.00, 0.00, 0.00),
(76, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-26 10:47:22', '2026-12-01 14:54:52', 'Cash', 1, 2500.00, 0.00, 0.00, 0.00),
(77, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 32000.00, 'mobile', '2026-11-26 10:58:32', '2026-12-01 14:59:21', 'M-Pesa', 2, 0.00, 0.00, 0.00, 0.00),
(78, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-11-26 10:59:18', '2026-11-26 10:59:18', 'Cash', 1, 5000.00, 0.00, 0.00, 0.00),
(79, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-26 11:05:25', '2026-12-01 14:48:43', 'Cash', 1, 2000.00, 0.00, 0.00, 0.00),
(80, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 8000.00, 'cash', '2026-11-25 11:06:37', '2026-11-26 11:06:37', 'Cash', 1, 8000.00, 0.00, 0.00, 0.00),
(81, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-25 11:06:37', '2026-12-01 11:39:04', 'Cash', 1, 8000.00, 0.00, 0.00, 0.00),
(82, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 40000.00, 'cash', '2026-11-25 11:08:33', '2026-11-26 11:08:33', 'Cash', 1, 40000.00, 0.00, 0.00, 0.00),
(83, NULL, 12, NULL, 4, NULL, NULL, 0.00, 0.00, 83500.00, 'cash', '2026-11-25 11:19:19', '2026-12-01 11:46:09', 'Cash', 1, 86500.00, 0.00, 0.00, 0.00),
(85, '2c554028-e940-4b00-b870-d54fa24de715', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 33500.00, 'cash', '2026-11-24 11:27:20', '2026-11-26 11:27:20', 'Cash', 1, 33500.00, 0.00, 0.00, 0.00),
(86, '92f47b0c-4299-442e-962f-8ddd0c7eb517', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 10000.00, 'cash', '2026-11-23 11:30:55', '2026-11-26 11:30:55', 'Cash', 1, 10000.00, 0.00, 0.00, 0.00),
(87, 'adea201a-a98b-4b48-8c19-fa744648867c', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 18000.00, 'cash', '2026-11-21 11:37:56', '2026-11-26 11:37:56', 'Cash', 1, 18000.00, 0.00, 0.00, 0.00),
(88, 'dd118945-b763-480b-8961-92c47aa0b77d', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 12000.00, 'cash', '2026-11-20 11:48:03', '2026-11-26 11:48:03', 'Cash', 1, 12000.00, 0.00, 0.00, 0.00),
(89, 'd6bfc23f-17d4-4dcb-b413-df7ad80dfff9', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 4700.00, 'cash', '2026-11-13 12:55:44', '2026-11-26 12:55:44', 'Cash', 1, 4700.00, 0.00, 0.00, 0.00),
(90, 'bdb62a7d-0dc0-4e8b-a27b-82b152f63bec', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 6500.00, 'cash', '2026-11-13 12:58:29', '2026-11-26 12:58:29', 'Cash', 1, 6500.00, 0.00, 0.00, 0.00),
(91, '4a05671b-303c-4f1e-b560-274c1003c002', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 15500.00, 'cash', '2026-11-13 13:03:10', '2026-11-26 13:03:10', 'Cash', 1, 15500.00, 0.00, 0.00, 0.00),
(92, '1ced2f23-cde7-4693-8c73-5c01ef66ba14', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 37500.00, 'cash', '2026-11-26 13:21:53', '2026-11-26 13:21:53', 'Cash', 1, 37500.00, 0.00, 0.00, 0.00),
(93, 'd585ecd1-78e9-437d-997f-34bb756833b3', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 10000.00, 'cash', '2026-11-26 13:23:33', '2026-11-26 13:23:33', 'Cash', 1, 10000.00, 0.00, 0.00, 0.00),
(94, '6bf7b34d-90cb-4c1e-a1a8-09eed53f4a8f', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 6000.00, 'cash', '2026-11-11 14:38:02', '2026-11-26 14:38:02', 'Cash', 1, 6000.00, 0.00, 0.00, 0.00),
(95, '25bc0fca-13ec-4878-8c16-b2c0a25b3f5d', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 20000.00, 'cash', '2026-11-11 14:40:04', '2026-11-26 14:40:04', 'Cash', 1, 20000.00, 0.00, 0.00, 0.00),
(96, '7c5f5cc0-55c7-4df3-a2fd-6fd0ff1d9e1b', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 87000.00, 'cash', '2026-11-10 14:56:10', '2026-11-26 14:56:10', 'Cash', 1, 87000.00, 0.00, 0.00, 0.00),
(97, '00abe6a0-f9f0-4507-88fc-02bb383ba762', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 18000.00, 'cash', '2026-11-09 14:58:15', '2026-11-26 14:58:15', 'Cash', 1, 18000.00, 0.00, 0.00, 0.00),
(98, '087885e5-b282-4d05-8276-bcc82bf236cc', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 46000.00, 'cash', '2026-11-07 15:06:17', '2026-11-26 15:06:17', 'Cash', 1, 46000.00, 0.00, 0.00, 0.00),
(99, 'a06545d3-5948-43a8-b65d-c39807166eb6', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 55000.00, 'cash', '2026-11-07 15:20:31', '2026-12-01 14:31:37', 'Cash', 1, 95000.00, 0.00, 0.00, 0.00),
(100, '8129d225-5f08-4abf-b0a4-c5f1a48ae826', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 23000.00, 'cash', '2026-11-06 15:36:35', '2026-11-26 15:36:35', 'Cash', 1, 23000.00, 0.00, 0.00, 0.00),
(101, 'debdc0bf-e135-4345-818f-b9338ee879bc', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 10000.00, 'mobile', '2026-11-26 15:37:22', '2026-11-26 15:37:22', 'M-Pesa', 2, 0.00, 0.00, 0.00, 0.00),
(102, '7eb92464-7820-4baa-a3ab-af671a6ba466', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 168500.00, 'cash', '2026-11-04 16:02:41', '2026-11-26 16:02:41', 'Cash', 1, 168500.00, 0.00, 0.00, 0.00),
(103, 'a25b670e-edf1-4b55-8b3e-491b8c24ee27', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-26 16:06:46', '2026-12-01 14:46:48', 'Cash', 1, 38000.00, 0.00, 0.00, 0.00),
(104, '8031d764-2243-438c-aa0e-1d15b3d72e39', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 38000.00, 'cash', '2026-11-03 16:09:44', '2026-11-26 16:09:44', 'Cash', 1, 38000.00, 0.00, 0.00, 0.00),
(105, 'ca533377-e481-499c-bd1c-3c94f86eb371', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 63000.00, 'cash', '2026-11-02 16:12:01', '2026-11-26 16:12:01', 'Cash', 1, 63000.00, 0.00, 0.00, 0.00),
(106, '47d0c61f-8373-49ae-b2de-1022682ed5e4', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 57500.00, 'cash', '2026-11-02 16:20:54', '2026-11-26 16:20:54', 'Cash', 1, 57500.00, 0.00, 0.00, 0.00),
(107, 'd7767c77-55d0-491b-abbd-9a5d9c647d58', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-11-26 10:12:07', '2026-11-27 10:12:07', 'Cash', 1, 5000.00, 0.00, 0.00, 0.00),
(108, '544aeec4-632c-4861-b752-ffb98766ab38', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 170000.00, 'bank', '2026-11-27 10:24:12', '2026-11-27 10:24:12', 'NMB', 7, 0.00, 0.00, 0.00, 0.00),
(109, '835c11eb-8cf6-4207-8f09-ed930a5a984d', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 2500.00, 'cash', '2026-11-27 14:19:25', '2026-11-27 14:19:25', 'Cash', 1, 2500.00, 0.00, 0.00, 0.00),
(110, 'ee5c34cb-4a52-45fd-adb0-81ac06177bab', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 7000.00, 'mobile', '2026-11-27 16:06:28', '2026-11-27 16:06:28', 'M-Pesa', 2, 0.00, 0.00, 0.00, 0.00),
(111, 'fbbbe603-ae5b-4b1d-95e2-e32e870ad90e', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 3500.00, 'cash', '2026-11-27 16:19:03', '2026-11-27 16:19:03', 'Cash', 1, 3500.00, 0.00, 0.00, 0.00),
(112, 'd4415c12-be6a-49e7-a4ab-7a9587037809', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-11-27 04:42:12', '2026-11-28 04:42:12', 'Cash', 1, 5000.00, 0.00, 0.00, 0.00),
(113, '40fbf732-6d32-4a31-837c-dffbca03213b', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 50000.00, 'cash', '2026-11-28 09:42:47', '2026-11-28 09:42:47', 'Cash', 1, 50000.00, 0.00, 0.00, 0.00),
(114, '750c0884-13d3-4fb3-b293-75e5b65d4a07', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 4500.00, 'cash', '2026-11-28 11:42:23', '2026-11-28 11:42:23', 'Cash', 1, 4500.00, 0.00, 0.00, 0.00),
(115, '50ef98e7-6157-4dcf-8e78-1392b680efbd', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 4500.00, 'cash', '2026-10-28 11:43:37', '2026-11-28 11:43:37', 'Cash', 1, 4500.00, 0.00, 0.00, 0.00),
(116, 'd441d1ef-2db1-44a0-9e74-12af357b6285', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 93000.00, 'cash', '2026-10-29 11:51:33', '2026-11-28 11:51:33', 'Cash', 1, 93000.00, 0.00, 0.00, 0.00),
(117, '327a2182-236d-4a2b-88f0-9971283b04e2', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 53000.00, 'cash', '2026-10-30 12:00:37', '2026-11-28 12:00:37', 'Cash', 1, 53000.00, 0.00, 0.00, 0.00),
(118, '74ae602b-c2fc-4117-95c3-b85b2d9bf364', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 131500.00, 'cash', '2026-10-31 12:14:02', '2026-11-28 12:14:02', 'Cash', 1, 131500.00, 0.00, 0.00, 0.00),
(119, '7f786240-fcc3-4847-b0c8-66c8cfcada97', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 23000.00, 'cash', '2026-11-28 13:39:10', '2026-11-28 13:39:10', 'Cash', 1, 23000.00, 0.00, 0.00, 0.00),
(120, '01148450-5974-4c1c-abf9-5b4b3335506b', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-11-28 13:43:34', '2026-11-28 13:43:34', 'Cash', 1, 5000.00, 0.00, 0.00, 0.00),
(121, 'f8070c29-bbcf-42c8-ba22-70acddc5bcb4', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 25000.00, 'cash', '2026-11-28 14:23:24', '2026-11-28 14:23:24', 'Cash', 1, 25000.00, 0.00, 0.00, 0.00),
(122, '47d4d5aa-1990-4bd8-9001-c144464241fb', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 2500.00, 'cash', '2026-11-28 15:41:02', '2026-11-28 15:41:02', 'Cash', 1, 2500.00, 0.00, 0.00, 0.00),
(123, '3c4d5dde-194e-4d27-9e97-a6be856ae49e', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 45000.00, 'mobile', '2026-11-28 15:50:59', '2026-11-28 15:50:59', 'M-Pesa', 2, 0.00, 0.00, 0.00, 0.00),
(124, 'f13771af-1ec4-49b7-aa15-c912a78ff44d', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 65000.00, 'mobile', '2026-11-30 05:07:26', '2026-11-30 05:07:26', 'M-Pesa', 2, 0.00, 0.00, 0.00, 0.00),
(125, 'b3c18f15-c279-4d01-9993-44bffdc882a1', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 12000.00, 'cash', '2026-11-30 06:55:59', '2026-11-30 06:55:59', 'Cash', 1, 12000.00, 0.00, 0.00, 0.00),
(126, 'b864d0da-6962-45ba-ad28-4c1d4f55ed34', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 8000.00, 'cash', '2026-11-30 09:11:59', '2026-11-30 09:11:59', 'Cash', 1, 8000.00, 0.00, 0.00, 0.00),
(127, 'fae8faca-6535-4ad1-933e-f6ab3c294636', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 18000.00, 'mobile', '2026-11-30 10:18:31', '2026-11-30 10:18:31', 'M-Pesa', 2, 0.00, 0.00, 0.00, 0.00),
(128, '5ab0246c-9edd-4220-80d1-c741d06200c1', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 46500.00, 'cash', '2026-11-30 15:01:31', '2026-11-30 15:01:31', 'Cash', 1, 46500.00, 0.00, 0.00, 0.00),
(129, '0c2a7104-dbf9-43fc-90bd-7112888ffff4', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 10000.00, 'cash', '2026-11-30 16:05:24', '2026-11-30 16:05:24', 'Cash', 1, 10000.00, 0.00, 0.00, 0.00),
(130, '77d7a883-4440-40b9-b897-ba0b3c22720c', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 8000.00, 'cash', '2026-12-01 06:31:09', '2026-12-01 06:31:09', 'Cash', 1, 8000.00, 0.00, 0.00, 0.00),
(131, '3473bb3b-5424-4955-aa61-591e9407c462', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 4000.00, 'cash', '2026-11-25 11:54:39', '2026-12-01 11:54:39', 'Cash', 1, 4000.00, 0.00, 0.00, 0.00),
(132, 'acf2ca7d-5cd7-46d7-8d2c-595d93addd04', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 6000.00, 'cash', '2026-11-23 12:06:47', '2026-12-01 12:06:47', 'Cash', 1, 6000.00, 0.00, 0.00, 0.00),
(133, '5fc03ec8-e081-4a49-a37a-646c9375d83f', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-11-23 12:25:54', '2026-12-01 12:43:37', 'Cash', 1, 7000.00, 0.00, 0.00, 0.00),
(134, '9ec84bee-64a5-4230-b4db-e9e6346d5101', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 6000.00, 'cash', '2026-11-23 12:44:18', '2026-12-01 12:44:18', 'Cash', 1, 6000.00, 0.00, 0.00, 0.00),
(135, '8d4aca32-6f4c-41cf-ada1-633a96a3f777', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 38000.00, 'mobile', '2026-12-01 13:12:53', '2026-12-01 13:12:53', 'M-Pesa', 2, 0.00, 0.00, 0.00, 0.00),
(136, '63726fa2-9476-4a6d-8948-986c85763ed5', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 10000.00, 'cash', '2026-12-01 13:14:14', '2026-12-01 13:14:14', 'Cash', 1, 10000.00, 0.00, 0.00, 0.00),
(137, 'adc91c06-6a45-40e2-9d44-4a2181c79552', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 42500.00, 'mobile', '2026-12-01 14:44:26', '2026-12-01 14:44:26', 'M-Pesa', 2, 0.00, 0.00, 0.00, 0.00),
(138, 'b49f075f-26f9-4b54-af02-1fe7bc54f578', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 11500.00, 'cash', '2026-12-01 15:39:33', '2026-12-01 15:39:33', 'Cash', 1, 11500.00, 0.00, 0.00, 0.00),
(139, '23708e90-4e61-4cf2-b326-f665da0cb59c', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 50000.00, 'mobile', '2026-12-01 15:40:03', '2026-12-01 15:40:03', 'M-Pesa', 2, 0.00, 0.00, 0.00, 0.00),
(140, 'c96b6c92-014e-4ec3-b475-d476de91af8e', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 15000.00, 'cash', '2026-11-04 15:53:02', '2026-12-01 15:53:02', 'Cash', 1, 15000.00, 0.00, 0.00, 0.00),
(141, '8d839e8e-6bc8-402a-b80c-f237936c4a66', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 44000.00, 'cash', '2026-11-07 16:07:13', '2026-12-01 16:07:13', 'Cash', 1, 44000.00, 0.00, 0.00, 0.00),
(142, '088ef3f9-eb32-40c5-b9a2-e2fc5364c97a', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 12000.00, 'cash', '2026-11-11 16:15:32', '2026-12-01 16:15:32', 'Cash', 1, 12000.00, 0.00, 0.00, 0.00),
(143, '904fdb7b-7305-4ec6-a625-883462945398', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 74500.00, 'cash', '2026-11-13 16:27:04', '2026-12-01 16:27:04', 'Cash', 1, 74500.00, 0.00, 0.00, 0.00),
(144, '4bd31a54-4108-4fbd-ae21-b4bef17fdaa8', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 6000.00, 'cash', '2026-11-14 16:28:59', '2026-12-01 16:28:59', 'Cash', 1, 6000.00, 0.00, 0.00, 0.00),
(145, '8c560b66-ce34-45ec-ace6-654a88e8a362', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 25000.00, 'cash', '2026-11-16 16:31:17', '2026-12-01 16:31:17', 'Cash', 1, 25000.00, 0.00, 0.00, 0.00),
(146, '47a85e25-cacc-475c-b113-56f17bb92f43', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 21000.00, 'cash', '2026-11-17 16:33:30', '2026-12-01 16:33:30', 'Cash', 1, 21000.00, 0.00, 0.00, 0.00),
(147, '4fd2a74a-b2e7-4353-9e52-04588c666993', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 26000.00, 'cash', '2026-11-19 16:34:54', '2026-12-01 16:34:54', 'Cash', 1, 26000.00, 0.00, 0.00, 0.00),
(148, '71156c62-f7ff-4b9b-8e8e-3ec093a438a7', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 10500.00, 'cash', '2026-11-20 05:27:56', '2026-12-02 05:27:56', 'Cash', 1, 10500.00, 0.00, 0.00, 0.00),
(149, 'f6a1006f-4ec4-4100-befd-951ce2a966a3', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 18000.00, 'cash', '2026-11-21 05:31:45', '2026-12-02 05:31:45', 'Cash', 1, 18000.00, 0.00, 0.00, 0.00),
(150, 'dde82831-aa7f-463d-b1e6-88c3916da9b5', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 7500.00, 'cash', '2026-11-23 05:38:39', '2026-12-02 05:38:39', 'Cash', 1, 7500.00, 0.00, 0.00, 0.00),
(151, '0ab99b93-ebe9-4487-9189-629619cd1a63', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 6000.00, 'cash', '2026-11-23 05:42:44', '2026-12-02 05:42:44', 'Cash', 1, 6000.00, 0.00, 0.00, 0.00),
(152, '97860238-f8a1-44bc-84c1-19accfb5fdc2', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 4000.00, 'cash', '2026-11-25 05:50:23', '2026-12-02 05:50:23', 'Cash', 1, 4000.00, 0.00, 0.00, 0.00),
(153, '101265e8-6101-4d8b-829f-1304192f5454', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 4500.00, 'cash', '2026-11-26 05:59:49', '2026-12-02 05:59:49', 'Cash', 1, 4500.00, 0.00, 0.00, 0.00),
(154, '3b6fa275-34cc-48a3-9bb0-4de983de2b2d', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-12-02 06:21:59', '2026-12-03 15:16:20', 'Cash', 1, 50000.00, 0.00, 0.00, 0.00),
(155, '38daa499-99bc-4f9c-b2ca-ed621ab6ac2e', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-12-02 07:04:49', '2026-12-02 07:04:49', 'Cash', 1, 5000.00, 0.00, 0.00, 0.00),
(156, '6db7f32c-e26d-4ef1-b691-20acc34b471d', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 60000.00, 'cash', '2026-12-02 07:42:11', '2026-12-02 07:42:11', 'Cash', 1, 60000.00, 0.00, 0.00, 0.00),
(157, 'f9f0a3e5-2141-4a3c-801e-3a4dc4c5086f', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 19000.00, 'cash', '2026-12-02 04:20:34', '2026-12-03 04:20:34', 'Cash', 1, 19000.00, 0.00, 0.00, 0.00),
(158, '4db52445-805d-4d3b-9d44-57a089589f1b', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 27000.00, 'cash', '2026-12-03 05:36:44', '2026-12-03 05:36:44', 'Cash', 1, 27000.00, 0.00, 0.00, 0.00),
(159, 'b8efbc91-aaf7-4e58-abb2-2a73ad23d71d', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 7000.00, 'mobile', '2026-12-03 07:17:22', '2026-12-03 07:17:22', 'M-Pesa', 2, 0.00, 0.00, 0.00, 0.00),
(160, 'a7c31593-cfe4-4617-a15c-a332403c0cd7', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 0.00, 'cash', '2026-12-03 12:39:09', '2026-12-03 13:52:52', 'Cash', 1, 25000.00, 0.00, 0.00, 0.00),
(161, '4526d801-be60-4742-985d-575efbcb9ba4', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 27000.00, 'cash', '2026-12-03 13:37:46', '2026-12-03 13:37:46', 'Cash', 1, 27000.00, 0.00, 0.00, 0.00),
(162, 'c87d4a16-6891-4f10-80c7-878df43e991c', NULL, 11, 4, NULL, NULL, 0.00, 0.00, 3500.00, 'cash', '2026-12-03 13:49:05', '2026-12-03 13:49:05', 'Cash', 1, 3500.00, 0.00, 0.00, 0.00),
(163, '56a9d866-c65d-41be-a073-6440b4825cb6', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 20000.00, 'cash', '2026-11-02 15:33:03', '2026-12-03 15:33:03', 'Cash', 1, 20000.00, 0.00, 0.00, 0.00),
(164, '52499d3a-fff4-45e1-9da3-f83904ddba32', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 6000.00, 'cash', '2026-11-03 15:34:29', '2026-12-03 15:34:29', 'Cash', 1, 6000.00, 0.00, 0.00, 0.00),
(165, '0b030453-f118-4e31-8125-0d8ad4abb2ad', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 14000.00, 'cash', '2026-11-04 15:37:55', '2026-12-03 15:37:55', 'Cash', 1, 14000.00, 0.00, 0.00, 0.00),
(166, 'e5731cc4-5345-4b28-82e8-e0aeeccefca3', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 12500.00, 'cash', '2026-11-07 15:41:58', '2026-12-03 15:41:58', 'Cash', 1, 12500.00, 0.00, 0.00, 0.00),
(167, '50e7b9eb-a7df-47ed-b782-bf68dbf894a9', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 30000.00, 'cash', '2026-11-11 15:43:29', '2026-12-03 15:43:29', 'Cash', 1, 30000.00, 0.00, 0.00, 0.00),
(168, '3ef631fc-09b1-4f28-b05a-08d620a9579b', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 6000.00, 'cash', '2026-11-21 15:46:26', '2026-12-03 15:46:26', 'Cash', 1, 6000.00, 0.00, 0.00, 0.00),
(169, '000abf45-ee80-462e-8237-36e5059fecd1', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 10000.00, 'cash', '2026-11-28 15:48:08', '2026-12-03 15:48:08', 'Cash', 1, 10000.00, 0.00, 0.00, 0.00),
(170, '278df636-7be6-4a2c-9dc0-eea026b6d782', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 28000.00, 'cash', '2026-11-04 16:03:16', '2026-12-03 16:03:16', 'Cash', 1, 28000.00, 0.00, 0.00, 0.00),
(171, 'd38f54ab-bfb5-4761-b5dd-1a8af7aae147', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 4000.00, 'cash', '2026-12-03 16:05:37', '2026-12-03 16:05:37', 'Cash', 1, 4000.00, 0.00, 0.00, 0.00),
(172, '25782062-5fdc-43fe-9b3a-284139fa9a38', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 41000.00, 'cash', '2026-11-07 16:12:22', '2026-12-03 16:12:22', 'Cash', 1, 41000.00, 0.00, 0.00, 0.00),
(173, '3e3d5215-d055-48b0-9929-0012f94d047c', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 14000.00, 'cash', '2026-11-11 16:16:36', '2026-12-03 16:16:36', 'Cash', 1, 14000.00, 0.00, 0.00, 0.00),
(174, 'ddaf13b8-1906-4720-836e-6a808c46a99c', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 22500.00, 'cash', '2026-12-03 06:54:04', '2026-12-04 06:54:04', 'Cash', 1, 22500.00, 0.00, 0.00, 0.00),
(175, '5e8edfd1-ddb1-4a21-970b-60775a891202', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 8000.00, 'cash', '2026-12-04 07:32:16', '2026-12-04 07:32:16', 'Cash', 1, 8000.00, 0.00, 0.00, 0.00),
(176, 'fac6ddd5-edec-4661-b1dc-5762a5a7fcaa', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 1000.00, 'cash', '2026-12-04 10:34:00', '2026-12-04 10:34:00', 'Cash', 1, 1000.00, 0.00, 0.00, 0.00),
(177, '0485d856-c4db-4aff-95bf-0592fc8b4d5b', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 2500.00, 'cash', '2026-12-04 12:22:20', '2026-12-04 12:22:20', 'Cash', 1, 2500.00, 0.00, 0.00, 0.00),
(178, '80acc897-4d50-486b-9e44-c5bf82fdc9f9', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 32500.00, 'cash', '2026-12-04 14:51:50', '2026-12-04 14:51:50', 'Cash', 1, 32500.00, 0.00, 0.00, 0.00),
(179, 'f21587ce-fcce-4264-9f88-c59753e70f74', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 7000.00, 'cash', '2026-12-04 15:06:03', '2026-12-04 15:06:03', 'Cash', 1, 7000.00, 0.00, 0.00, 0.00),
(180, '8a45b70c-89f2-4309-acfd-768621042944', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 16000.00, 'cash', '2026-12-04 16:20:55', '2026-12-04 16:20:55', 'Cash', 1, 16000.00, 0.00, 0.00, 0.00),
(181, 'c996f559-1b65-4c4e-aa21-f45efd75030f', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-12-04 10:13:28', '2026-12-05 10:13:28', 'Cash', 1, 5000.00, 0.00, 0.00, 0.00),
(182, 'b04730e4-df66-4e71-a6ac-60071aa69f63', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 29500.00, 'cash', '2026-12-05 11:12:18', '2026-12-05 11:12:18', 'Cash', 1, 29500.00, 0.00, 0.00, 0.00),
(183, '84d20c75-f526-498c-8153-d361373aa244', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 6000.00, 'cash', '2026-12-05 13:07:38', '2026-12-05 13:07:38', 'Cash', 1, 6000.00, 0.00, 0.00, 0.00),
(184, '8e67bb7a-cde8-4e61-97b7-a4d908e8ba7f', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 13000.00, 'cash', '2026-12-05 13:29:08', '2026-12-05 13:29:08', 'Cash', 1, 13000.00, 0.00, 0.00, 0.00),
(185, 'f584cebd-f485-419f-a60e-9d226bd9c5fa', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-12-05 13:48:44', '2026-12-05 13:48:44', 'Cash', 1, 5000.00, 0.00, 0.00, 0.00),
(186, 'b5e7497f-1f2c-4915-89fb-96c96b61a1af', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 7500.00, 'cash', '2026-12-05 14:13:27', '2026-12-05 14:13:27', 'Cash', 1, 7500.00, 0.00, 0.00, 0.00),
(187, '96c70ada-bf6b-45fa-985f-ac0ea86459f4', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 16000.00, 'cash', '2026-12-05 15:34:10', '2026-12-05 15:34:10', 'Cash', 1, 16000.00, 0.00, 0.00, 0.00),
(188, '94d1d109-e385-46b3-ad24-f337a35351bf', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 1500.00, 'cash', '2026-12-05 15:42:54', '2026-12-05 15:42:54', 'Cash', 1, 1500.00, 0.00, 0.00, 0.00),
(189, 'dbfd06a9-15eb-4dcf-b2d8-f831c7aa809b', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 25000.00, 'cash', '2026-11-16 04:43:51', '2026-12-06 04:43:51', 'Cash', 1, 25000.00, 0.00, 0.00, 0.00),
(190, '46afeece-545d-4f26-b751-17789e8ff264', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 8000.00, 'cash', '2026-12-06 04:53:44', '2026-12-06 04:53:44', 'Cash', 1, 8000.00, 0.00, 0.00, 0.00),
(191, '12c54b43-a883-4685-9653-c86ea6afe42a', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 18000.00, 'cash', '2026-12-06 12:49:31', '2026-12-06 12:49:31', 'Cash', 1, 18000.00, 0.00, 0.00, 0.00),
(192, '56288936-5055-439a-bcf8-1331506024be', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 2000.00, 'cash', '2026-12-06 12:49:48', '2026-12-06 12:49:48', 'Cash', 1, 2000.00, 0.00, 0.00, 0.00),
(193, '92b66ddc-e78e-40e4-a9e0-b4adfca91496', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 61000.00, 'mobile', '2026-12-06 12:52:22', '2026-12-06 12:52:22', 'M-Pesa', 2, 0.00, 0.00, 0.00, 0.00),
(194, '3793010d-21bf-42d4-8765-268df3ad6d1d', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-12-06 12:54:52', '2026-12-06 12:54:52', 'Cash', 1, 5000.00, 0.00, 0.00, 0.00),
(195, 'd27e78e5-a1e9-4ac7-a7c8-8b102caeebcc', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 156000.00, 'mobile', '2026-12-06 12:56:10', '2026-12-06 12:56:10', 'Airtel Money', 4, 0.00, 0.00, 0.00, 0.00),
(196, '776c1690-a00f-4733-bb27-51cf47362025', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 12000.00, 'cash', '2026-12-06 12:57:25', '2026-12-06 12:57:25', 'Cash', 1, 12000.00, 0.00, 0.00, 0.00),
(197, '8a15a2a0-ed68-4c93-9e0a-a906fda8fc55', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 26000.00, 'cash', '2026-12-06 12:59:01', '2026-12-06 12:59:01', 'Cash', 1, 26000.00, 0.00, 0.00, 0.00),
(198, '81fc3262-806f-41c5-b240-3d124166ce5d', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 1500.00, 'cash', '2026-12-06 13:01:35', '2026-12-06 13:01:35', 'Cash', 1, 1500.00, 0.00, 0.00, 0.00),
(199, 'f3975364-a814-4949-95d6-c30beaed6f33', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 6000.00, 'cash', '2026-12-06 15:07:44', '2026-12-06 15:07:44', 'Cash', 1, 6000.00, 0.00, 0.00, 0.00),
(200, '3eeda31e-e9f0-4be9-8e4b-d8e72863c89b', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 46000.00, 'cash', '2026-11-26 04:51:33', '2026-12-07 04:51:33', 'Cash', 1, 46000.00, 0.00, 0.00, 0.00),
(201, 'd5eab4ef-8c91-4973-a8ea-4c4ad0e2a529', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 9500.00, 'cash', '2026-12-07 05:26:37', '2026-12-07 05:26:37', 'Cash', 1, 9500.00, 0.00, 0.00, 0.00),
(202, '4d5951f4-691d-4071-9202-364fb89ab0f1', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 25000.00, 'cash', '2026-12-07 07:39:56', '2026-12-07 07:39:56', 'Cash', 1, 25000.00, 0.00, 0.00, 0.00),
(203, '5fa387ca-b379-4842-bc2e-aa2be9bb2cc6', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 2000.00, 'cash', '2026-12-07 08:17:14', '2026-12-07 08:17:14', 'Cash', 1, 2000.00, 0.00, 0.00, 0.00),
(204, 'ae50344c-1adc-46c4-8b06-ca7c1790f205', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 25000.00, 'cash', '2026-12-07 11:21:35', '2026-12-07 11:21:35', 'Cash', 1, 25000.00, 0.00, 0.00, 0.00),
(205, '65f2ce6f-4a57-426b-b5f5-955ac5965ddc', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 57500.00, 'cash', '2026-12-07 18:09:25', '2026-12-07 18:09:25', 'Cash', 1, 57500.00, 0.00, 0.00, 0.00),
(206, 'edfdc5d1-46e4-4f07-8a52-3bf3a3d178f9', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 84000.00, 'cash', '2026-12-08 10:35:45', '2026-12-08 10:35:45', 'Cash', 1, 84000.00, 0.00, 0.00, 0.00),
(207, '6e191b9e-3244-43d0-bb06-141d78007aea', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 5000.00, 'cash', '2026-12-08 10:36:07', '2026-12-08 10:36:07', 'Cash', 1, 5000.00, 0.00, 0.00, 0.00),
(208, '5830621c-8e03-436d-96f1-04ee5486eec8', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 55000.00, 'cash', '2026-12-01 12:39:43', '2026-12-08 12:39:43', 'Cash', 1, 55000.00, 0.00, 0.00, 0.00),
(209, 'dce70ec7-2b86-4755-a964-8e263ac5709a', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 33000.00, 'cash', '2026-12-03 12:51:27', '2026-12-08 12:51:27', 'Cash', 1, 33000.00, 0.00, 0.00, 0.00),
(210, '94bcaa3b-7444-4876-b019-f85e64077862', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 15000.00, 'cash', '2026-12-04 12:55:18', '2026-12-08 12:55:18', 'Cash', 1, 15000.00, 0.00, 0.00, 0.00),
(211, '3c201284-b8f2-437b-916c-05922c58d4fe', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 10000.00, 'cash', '2026-12-05 12:57:29', '2026-12-08 12:57:29', 'Cash', 1, 10000.00, 0.00, 0.00, 0.00),
(212, '75df5fce-e74d-4b2b-bab5-bcd6a8dcfc84', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 10000.00, 'cash', '2026-12-08 04:14:17', '2026-12-09 04:14:17', 'Cash', 1, 10000.00, 0.00, 0.00, 0.00),
(213, '9cc0b39f-8f28-46ca-84c3-3feaeebd6650', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 54000.00, 'cash', '2026-12-09 04:45:54', '2026-12-09 04:45:54', 'Cash', 1, 54000.00, 0.00, 0.00, 0.00),
(214, '33f67e05-0d1e-45a6-b2c4-ebd5e1fe4db1', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 68500.00, 'cash', '2026-12-09 05:26:01', '2026-12-09 05:26:01', 'Cash', 1, 68500.00, 0.00, 0.00, 0.00),
(215, 'd1307ef2-c6a7-45cc-8287-1cdb3421933b', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 95500.00, 'cash', '2026-12-09 18:54:33', '2026-12-09 18:54:33', 'Cash', 1, 95500.00, 0.00, 0.00, 0.00),
(216, 'ba792285-cc66-4f78-87ca-c17be6ab7e0c', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 25000.00, 'cash', '2026-12-09 19:00:36', '2026-12-09 19:00:36', 'Cash', 1, 25000.00, 0.00, 0.00, 0.00),
(217, '10ec3aa6-64ba-42cc-87d9-3308008537cc', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 15000.00, 'cash', '2026-12-09 19:05:03', '2026-12-09 19:05:03', 'Cash', 1, 15000.00, 0.00, 0.00, 0.00),
(218, '42823341-e461-4637-b85a-1f92349975c4', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 7000.00, 'cash', '2026-12-09 19:06:01', '2026-12-09 19:06:01', 'Cash', 1, 7000.00, 0.00, 0.00, 0.00),
(219, '0b3c7802-8bae-492c-b0ea-fc15dc352d2c', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 2500.00, 'cash', '2026-12-09 19:09:04', '2026-12-09 19:09:04', 'Cash', 1, 2500.00, 0.00, 0.00, 0.00),
(220, '6e347e2d-00d7-43bd-9c9d-2ed264c13d44', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 1000.00, 'cash', '2026-12-09 19:09:53', '2026-12-09 19:09:53', 'Cash', 1, 1000.00, 0.00, 0.00, 0.00),
(221, '4c461c5f-4e8a-457a-a22a-5b957316cf6d', 12, NULL, 4, NULL, NULL, 0.00, 0.00, 1500.00, 'cash', '2026-12-09 19:10:18', '2026-12-09 19:10:18', 'Cash', 1, 1500.00, 0.00, 0.00, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `sale_items`
--

CREATE TABLE `sale_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sale_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `price` decimal(10,2) NOT NULL,
  `discount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `sale_type` varchar(255) NOT NULL DEFAULT 'retail',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sale_items`
--

INSERT INTO `sale_items` (`id`, `sale_id`, `product_id`, `quantity`, `price`, `discount`, `sale_type`, `created_at`, `updated_at`) VALUES
(10, 7, 44172, 1, 45000.00, 0.00, 'retail', '2026-11-05 14:35:46', '2026-11-05 14:35:46'),
(11, 8, 44342, 1, 2000.00, 0.00, 'retail', '2026-11-11 07:54:52', '2026-11-11 07:54:52'),
(12, 9, 44583, 1, 6000.00, 0.00, 'retail', '2026-11-11 08:38:36', '2026-11-11 08:38:36'),
(13, 10, 44340, 1, 10000.00, 0.00, 'retail', '2026-11-11 10:30:27', '2026-11-11 10:30:27'),
(14, 11, 44130, 1, 12000.00, 0.00, 'retail', '2026-11-11 10:49:58', '2026-11-11 10:49:58'),
(15, 11, 44282, 2, 6000.00, 0.00, 'retail', '2026-11-11 10:49:58', '2026-11-11 10:49:58'),
(16, 11, 44380, 1, 5000.00, 0.00, 'retail', '2026-11-11 10:49:58', '2026-11-11 10:49:58'),
(17, 11, 44539, 1, 7000.00, 0.00, 'retail', '2026-11-11 10:49:58', '2026-11-11 10:49:58'),
(18, 12, 44051, 1, 5000.00, 0.00, 'retail', '2026-11-11 12:06:13', '2026-11-11 12:06:13'),
(19, 12, 44275, 1, 6000.00, 0.00, 'retail', '2026-11-11 12:06:13', '2026-11-11 12:06:13'),
(20, 13, 44592, 1, 5000.00, 0.00, 'retail', '2026-11-11 12:29:21', '2026-11-11 12:29:21'),
(21, 14, 44061, 1, 10000.00, 0.00, 'retail', '2026-11-11 13:13:44', '2026-11-11 13:13:44'),
(22, 15, 44239, 1, 10000.00, 0.00, 'retail', '2026-11-11 13:24:35', '2026-11-11 13:24:35'),
(23, 15, 44540, 1, 7000.00, 0.00, 'retail', '2026-11-11 13:24:35', '2026-11-11 13:24:35'),
(24, 16, 44532, 1, 16000.00, 0.00, 'retail', '2026-11-12 12:37:55', '2026-11-12 12:37:55'),
(25, 16, 44578, 1, 8000.00, 0.00, 'retail', '2026-11-12 12:37:55', '2026-11-12 12:37:55'),
(26, 17, 43896, 1, 20000.00, 0.00, 'retail', '2026-11-13 04:51:19', '2026-11-13 04:51:19'),
(27, 18, 43913, 1, 25000.00, 0.00, 'retail', '2026-11-13 05:00:14', '2026-11-13 05:00:14'),
(28, 19, 43965, 0, 25000.00, 0.00, 'retail', '2026-11-13 05:03:03', '2026-12-01 16:21:25'),
(29, 19, 43967, 1, 30000.00, 0.00, 'retail', '2026-11-13 05:03:03', '2026-11-13 05:03:03'),
(30, 20, 44380, 1, 5000.00, 0.00, 'retail', '2026-11-13 12:58:04', '2026-11-13 12:58:04'),
(31, 21, 44281, 0, 6000.00, 0.00, 'retail', '2026-11-13 14:31:17', '2026-12-01 14:26:27'),
(32, 22, 44281, 0, 6000.00, 0.00, 'retail', '2026-11-13 14:31:17', '2026-12-01 14:27:45'),
(33, 23, 44380, 1, 5000.00, 0.00, 'retail', '2026-11-13 14:57:37', '2026-11-13 14:57:37'),
(34, 24, 44442, 2, 1000.00, 0.00, 'retail', '2026-11-16 07:33:38', '2026-11-16 07:33:38'),
(35, 25, 44061, 1, 10000.00, 0.00, 'retail', '2026-11-16 11:40:00', '2026-11-16 11:40:00'),
(36, 25, 44428, 1, 1500.00, 0.00, 'retail', '2026-11-16 11:40:00', '2026-11-16 11:40:00'),
(37, 25, 44477, 1, 2500.00, 0.00, 'retail', '2026-11-16 11:40:00', '2026-11-16 11:40:00'),
(38, 26, 44474, 1, 7000.00, 0.00, 'retail', '2026-11-16 12:06:43', '2026-11-16 12:06:43'),
(39, 27, 44270, 1, 7000.00, 0.00, 'retail', '2026-11-16 14:00:53', '2026-11-16 14:00:53'),
(40, 28, 44464, 0, 1500.00, 0.00, 'retail', '2026-11-17 05:24:19', '2026-12-01 13:36:25'),
(41, 29, 44464, 1, 1500.00, 0.00, 'retail', '2026-11-17 05:24:19', '2026-11-17 05:24:19'),
(42, 30, 43973, 1, 30000.00, 0.00, 'retail', '2026-11-17 08:30:34', '2026-11-17 08:30:34'),
(43, 30, 44010, 1, 30000.00, 0.00, 'retail', '2026-11-17 08:30:34', '2026-11-17 08:30:34'),
(44, 30, 44074, 2, 5000.00, 0.00, 'retail', '2026-11-17 08:30:34', '2026-11-17 08:30:34'),
(45, 30, 44281, 1, 6000.00, 0.00, 'retail', '2026-11-17 08:30:34', '2026-11-17 08:30:34'),
(46, 30, 44283, 1, 6000.00, 0.00, 'retail', '2026-11-17 08:30:34', '2026-11-17 08:30:34'),
(47, 30, 44286, 1, 6000.00, 0.00, 'retail', '2026-11-17 08:30:34', '2026-11-17 08:30:34'),
(48, 30, 44419, 1, 15000.00, 0.00, 'retail', '2026-11-17 08:30:34', '2026-11-17 08:30:34'),
(49, 31, 44375, 1, 8000.00, 0.00, 'retail', '2026-11-18 05:11:15', '2026-11-18 05:11:15'),
(50, 32, 44380, 0, 5000.00, 0.00, 'retail', '2026-11-18 12:05:03', '2026-12-01 13:34:12'),
(51, 33, 44380, 1, 5000.00, 0.00, 'retail', '2026-11-18 12:05:03', '2026-11-18 12:05:03'),
(52, 34, 44408, 1, 3000.00, 0.00, 'retail', '2026-11-18 12:24:45', '2026-11-18 12:24:45'),
(53, 35, 44408, 0, 3000.00, 0.00, 'retail', '2026-11-18 12:24:45', '2026-12-01 13:35:26'),
(54, 36, 44589, 1, 5000.00, 0.00, 'retail', '2026-11-18 13:12:49', '2026-11-18 13:12:49'),
(55, 38, 44304, 1, 5000.00, 0.00, 'retail', '2026-11-18 15:31:09', '2026-11-18 15:31:09'),
(56, 39, 44059, 1, 10000.00, 0.00, 'retail', '2026-11-19 05:22:33', '2026-11-19 05:22:33'),
(57, 40, 43970, 1, 30000.00, 0.00, 'retail', '2026-11-19 08:35:32', '2026-11-19 08:35:32'),
(58, 40, 44047, 1, 5000.00, 1500.00, 'retail', '2026-11-19 08:35:32', '2026-11-19 08:35:32'),
(59, 42, 44376, 0, 5000.00, 0.00, 'retail', '2026-11-19 08:44:23', '2026-12-01 13:22:18'),
(60, 43, 44376, 1, 5000.00, 0.00, 'retail', '2026-11-19 08:44:23', '2026-11-19 08:44:23'),
(61, 44, 44185, 1, 40000.00, 1000.00, 'retail', '2026-11-19 13:00:26', '2026-11-19 13:00:26'),
(62, 45, 43932, 1, 15000.00, 1500.00, 'retail', '2026-11-19 13:57:23', '2026-11-19 13:57:23'),
(63, 45, 44382, 1, 1500.00, 0.00, 'retail', '2026-11-19 13:57:23', '2026-11-19 13:57:23'),
(64, 46, 43980, 1, 28000.00, 0.00, 'retail', '2026-11-19 13:58:14', '2026-11-19 13:58:14'),
(65, 46, 44436, 1, 5000.00, 0.00, 'retail', '2026-11-19 13:58:14', '2026-11-19 13:58:14'),
(66, 47, 43980, 0, 28000.00, 0.00, 'retail', '2026-11-19 13:58:14', '2026-12-01 13:25:34'),
(67, 47, 44436, 0, 5000.00, 0.00, 'retail', '2026-11-19 13:58:14', '2026-12-01 13:25:34'),
(68, 48, 43980, 0, 28000.00, 0.00, 'retail', '2026-11-19 13:58:14', '2026-12-01 13:24:35'),
(69, 48, 44436, 0, 5000.00, 0.00, 'retail', '2026-11-19 13:58:14', '2026-12-01 13:24:35'),
(70, 49, 44071, 2, 4500.00, 3000.00, 'retail', '2026-11-19 14:32:25', '2026-11-19 14:32:25'),
(71, 50, 44573, 0, 10000.00, 0.00, 'retail', '2026-11-20 12:42:18', '2026-12-01 13:20:03'),
(72, 51, 44573, 0, 10000.00, 0.00, 'retail', '2026-11-20 12:42:18', '2026-12-01 13:03:53'),
(73, 52, 43869, 0, 9000.00, 0.00, 'retail', '2026-11-20 12:43:55', '2026-12-01 12:49:04'),
(74, 53, 43869, 0, 9000.00, 0.00, 'retail', '2026-11-20 12:43:55', '2026-12-01 12:49:41'),
(75, 54, 43865, 1, 12000.00, 2000.00, 'retail', '2026-11-20 12:45:42', '2026-11-20 12:45:42'),
(76, 55, 44291, 1, 6000.00, 0.00, 'retail', '2026-11-20 14:12:22', '2026-11-20 14:12:22'),
(77, 56, 44129, 1, 12000.00, 0.00, 'retail', '2026-11-20 14:33:31', '2026-11-20 14:33:31'),
(78, 57, 44218, 1, 25000.00, 0.00, 'retail', '2026-11-20 15:52:10', '2026-11-20 15:52:10'),
(79, 57, 44531, 1, 18000.00, 0.00, 'retail', '2026-11-20 15:52:10', '2026-11-20 15:52:10'),
(80, 58, 44285, 1, 6000.00, 0.00, 'retail', '2026-11-21 06:22:05', '2026-11-21 06:22:05'),
(81, 58, 44412, 1, 10000.00, 0.00, 'retail', '2026-11-21 06:22:05', '2026-11-21 06:22:05'),
(82, 59, 44335, 1, 8000.00, 0.00, 'retail', '2026-11-21 12:46:30', '2026-11-21 12:46:30'),
(83, 59, 44464, 2, 1500.00, 0.00, 'retail', '2026-11-21 12:46:30', '2026-11-21 12:46:30'),
(84, 60, 44054, 1, 5000.00, 0.00, 'retail', '2026-11-21 14:32:05', '2026-11-21 14:32:05'),
(85, 60, 44392, 1, 3000.00, 0.00, 'retail', '2026-11-21 14:32:05', '2026-11-21 14:32:05'),
(86, 61, 44500, 1, 14000.00, 0.00, 'retail', '2026-11-23 06:30:29', '2026-11-23 06:30:29'),
(87, 62, 44351, 1, 8000.00, 0.00, 'retail', '2026-11-23 06:31:14', '2026-11-23 06:31:14'),
(88, 63, 44099, 1, 9000.00, 0.00, 'retail', '2026-11-23 06:42:19', '2026-11-23 06:42:19'),
(89, 64, 44495, 1, 12000.00, 0.00, 'retail', '2026-11-23 07:02:17', '2026-11-23 07:02:17'),
(90, 65, 44059, 0, 10000.00, 0.00, 'retail', '2026-11-23 07:54:45', '2026-12-01 12:20:18'),
(91, 66, 44223, 0, 7000.00, 0.00, 'retail', '2026-11-23 08:03:21', '2026-12-01 12:01:52'),
(92, 67, 43900, 1, 30000.00, 0.00, 'retail', '2026-11-23 09:23:09', '2026-11-23 09:23:09'),
(93, 68, 43996, 1, 15000.00, 0.00, 'retail', '2026-11-23 10:22:38', '2026-11-23 10:22:38'),
(94, 69, 44059, 0, 10000.00, 0.00, 'retail', '2026-11-23 11:53:08', '2026-12-01 12:00:38'),
(95, 70, 44059, 0, 10000.00, 0.00, 'retail', '2026-11-23 11:53:08', '2026-12-01 12:10:57'),
(96, 71, 44059, 0, 10000.00, 0.00, 'retail', '2026-11-23 11:53:08', '2026-12-01 12:19:19'),
(97, 72, 44056, 0, 6000.00, 0.00, 'retail', '2026-11-23 15:39:04', '2026-12-01 12:22:44'),
(98, 73, 44342, 0, 2000.00, 0.00, 'retail', '2026-11-26 10:44:05', '2026-12-01 14:52:34'),
(99, 74, 44342, 1, 2000.00, 0.00, 'retail', '2026-11-26 10:44:05', '2026-11-26 10:44:05'),
(100, 75, 44342, 0, 2000.00, 0.00, 'retail', '2026-11-26 10:44:44', '2026-12-01 14:51:45'),
(101, 76, 44477, 0, 2500.00, 0.00, 'retail', '2026-11-26 10:47:22', '2026-12-01 14:54:52'),
(102, 77, 44548, 0, 35000.00, 0.00, 'retail', '2026-11-26 10:58:32', '2026-12-01 14:59:21'),
(103, 77, 44636, 1, 18000.00, 0.00, 'retail', '2026-11-26 10:58:32', '2026-11-26 10:58:32'),
(104, 77, 44648, 1, 15000.00, 1000.00, 'retail', '2026-11-26 10:58:32', '2026-11-26 10:58:32'),
(105, 78, 44642, 1, 5000.00, 0.00, 'retail', '2026-11-26 10:59:18', '2026-11-26 10:59:18'),
(106, 79, 44342, 0, 2000.00, 0.00, 'retail', '2026-11-26 11:05:25', '2026-12-01 14:48:43'),
(107, 80, 44524, 1, 8000.00, 0.00, 'retail', '2026-11-26 11:06:37', '2026-11-26 11:06:37'),
(108, 81, 44524, 0, 8000.00, 0.00, 'retail', '2026-11-26 11:06:37', '2026-12-01 11:39:04'),
(109, 82, 44198, 1, 40000.00, 0.00, 'retail', '2026-11-26 11:08:33', '2026-11-26 11:08:33'),
(110, 83, 43945, 1, 18000.00, 0.00, 'retail', '2026-11-26 11:19:19', '2026-11-26 11:19:19'),
(111, 83, 43998, 1, 15000.00, 0.00, 'retail', '2026-11-26 11:19:19', '2026-11-26 11:19:19'),
(112, 83, 44021, 1, 20000.00, 0.00, 'retail', '2026-11-26 11:19:19', '2026-11-26 11:19:19'),
(113, 83, 44062, 1, 3500.00, 0.00, 'retail', '2026-11-26 11:19:19', '2026-11-26 11:19:19'),
(114, 83, 44074, 1, 5000.00, 0.00, 'retail', '2026-11-26 11:19:19', '2026-11-26 11:19:19'),
(115, 83, 44075, 1, 5000.00, 0.00, 'retail', '2026-11-26 11:19:19', '2026-11-26 11:19:19'),
(116, 83, 44339, 1, 2500.00, 0.00, 'retail', '2026-11-26 11:19:19', '2026-11-26 11:19:19'),
(117, 83, 44340, 1, 10000.00, 0.00, 'retail', '2026-11-26 11:19:19', '2026-11-26 11:19:19'),
(118, 83, 44342, 1, 2000.00, 0.00, 'retail', '2026-11-26 11:19:19', '2026-11-26 11:19:19'),
(119, 83, 44392, 0, 3000.00, 0.00, 'retail', '2026-11-26 11:19:19', '2026-12-01 11:46:09'),
(120, 83, 44477, 1, 2500.00, 0.00, 'retail', '2026-11-26 11:19:19', '2026-11-26 11:19:19'),
(121, 85, 44061, 1, 10000.00, 0.00, 'retail', '2026-11-26 11:27:20', '2026-11-26 11:27:20'),
(122, 85, 44339, 1, 2500.00, 0.00, 'retail', '2026-11-26 11:27:20', '2026-11-26 11:27:20'),
(123, 85, 44340, 1, 10000.00, 0.00, 'retail', '2026-11-26 11:27:20', '2026-11-26 11:27:20'),
(124, 85, 44456, 1, 6000.00, 0.00, 'retail', '2026-11-26 11:27:20', '2026-11-26 11:27:20'),
(125, 85, 44642, 1, 5000.00, 0.00, 'retail', '2026-11-26 11:27:20', '2026-11-26 11:27:20'),
(126, 86, 44614, 1, 10000.00, 0.00, 'retail', '2026-11-26 11:30:55', '2026-11-26 11:30:55'),
(127, 87, 44667, 1, 18000.00, 0.00, 'retail', '2026-11-26 11:37:56', '2026-11-26 11:37:56'),
(128, 88, 44581, 1, 2000.00, 0.00, 'retail', '2026-11-26 11:48:03', '2026-11-26 11:48:03'),
(129, 88, 44639, 1, 10000.00, 0.00, 'retail', '2026-11-26 11:48:03', '2026-11-26 11:48:03'),
(130, 89, 43990, 2, 2500.00, 300.00, 'retail', '2026-11-26 12:55:44', '2026-11-26 12:55:44'),
(131, 90, 44428, 1, 1500.00, 0.00, 'retail', '2026-11-26 12:58:29', '2026-11-26 12:58:29'),
(132, 90, 44592, 1, 5000.00, 0.00, 'retail', '2026-11-26 12:58:29', '2026-11-26 12:58:29'),
(133, 91, 44288, 2, 6000.00, 0.00, 'retail', '2026-11-26 13:03:10', '2026-11-26 13:03:10'),
(134, 91, 44457, 1, 3500.00, 0.00, 'retail', '2026-11-26 13:03:10', '2026-11-26 13:03:10'),
(135, 92, 44450, 1, 2500.00, 0.00, 'retail', '2026-11-26 13:21:53', '2026-11-26 13:21:53'),
(136, 92, 44474, 3, 7000.00, 0.00, 'retail', '2026-11-26 13:21:53', '2026-11-26 13:21:53'),
(137, 92, 44600, 2, 7000.00, 0.00, 'retail', '2026-11-26 13:21:53', '2026-11-26 13:21:53'),
(138, 93, 44312, 1, 10000.00, 0.00, 'retail', '2026-11-26 13:23:33', '2026-11-26 13:23:33'),
(139, 94, 44286, 1, 6000.00, 0.00, 'retail', '2026-11-26 14:38:03', '2026-11-26 14:38:03'),
(140, 95, 44604, 3, 7000.00, 1000.00, 'retail', '2026-11-26 14:40:04', '2026-11-26 14:40:04'),
(141, 96, 44021, 1, 20000.00, 0.00, 'retail', '2026-11-26 14:56:10', '2026-11-26 14:56:10'),
(142, 96, 44028, 1, 12000.00, 0.00, 'retail', '2026-11-26 14:56:10', '2026-11-26 14:56:10'),
(143, 96, 44234, 1, 35000.00, 0.00, 'retail', '2026-11-26 14:56:10', '2026-11-26 14:56:10'),
(144, 96, 44525, 1, 5000.00, 0.00, 'retail', '2026-11-26 14:56:10', '2026-11-26 14:56:10'),
(145, 96, 44530, 1, 15000.00, 0.00, 'retail', '2026-11-26 14:56:10', '2026-11-26 14:56:10'),
(146, 97, 43890, 1, 12000.00, 0.00, 'retail', '2026-11-26 14:58:15', '2026-11-26 14:58:15'),
(147, 97, 44281, 1, 6000.00, 0.00, 'retail', '2026-11-26 14:58:15', '2026-11-26 14:58:15'),
(148, 98, 43974, 1, 40000.00, 1500.00, 'retail', '2026-11-26 15:06:17', '2026-11-26 15:06:17'),
(149, 98, 44054, 1, 5000.00, 0.00, 'retail', '2026-11-26 15:06:17', '2026-11-26 15:06:17'),
(150, 98, 44339, 1, 2500.00, 0.00, 'retail', '2026-11-26 15:06:17', '2026-11-26 15:06:17'),
(151, 99, 43902, 0, 15000.00, 0.00, 'retail', '2026-11-26 15:20:31', '2026-12-01 14:31:37'),
(152, 99, 44015, 0, 25000.00, 0.00, 'retail', '2026-11-26 15:20:31', '2026-12-01 14:31:37'),
(153, 99, 44076, 1, 7000.00, 0.00, 'retail', '2026-11-26 15:20:31', '2026-11-26 15:20:31'),
(154, 99, 44312, 1, 10000.00, 0.00, 'retail', '2026-11-26 15:20:31', '2026-11-26 15:20:31'),
(155, 99, 44323, 1, 13000.00, 0.00, 'retail', '2026-11-26 15:20:31', '2026-11-26 15:20:31'),
(156, 99, 44380, 1, 5000.00, 0.00, 'retail', '2026-11-26 15:20:31', '2026-11-26 15:20:31'),
(157, 99, 44592, 1, 5000.00, 0.00, 'retail', '2026-11-26 15:20:31', '2026-11-26 15:20:31'),
(158, 99, 44615, 1, 15000.00, 0.00, 'retail', '2026-11-26 15:20:31', '2026-11-26 15:20:31'),
(159, 100, 43988, 1, 7000.00, 0.00, 'retail', '2026-11-26 15:36:35', '2026-11-26 15:36:35'),
(160, 100, 44055, 1, 3500.00, 0.00, 'retail', '2026-11-26 15:36:35', '2026-11-26 15:36:35'),
(161, 100, 44074, 1, 5000.00, 0.00, 'retail', '2026-11-26 15:36:35', '2026-11-26 15:36:35'),
(162, 100, 44461, 1, 1500.00, 0.00, 'retail', '2026-11-26 15:36:35', '2026-11-26 15:36:35'),
(163, 100, 44640, 1, 6000.00, 0.00, 'retail', '2026-11-26 15:36:35', '2026-11-26 15:36:35'),
(164, 101, 44639, 1, 10000.00, 0.00, 'retail', '2026-11-26 15:37:22', '2026-11-26 15:37:22'),
(165, 102, 43912, 1, 10000.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(166, 102, 43937, 1, 15000.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(167, 102, 44018, 2, 25000.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(168, 102, 44036, 1, 15000.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(169, 102, 44048, 1, 5000.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(170, 102, 44056, 1, 6000.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(171, 102, 44069, 1, 4500.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(172, 102, 44073, 1, 3500.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(173, 102, 44084, 1, 15000.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(174, 102, 44349, 1, 6000.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(175, 102, 44461, 1, 1500.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(176, 102, 44474, 1, 7000.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(177, 102, 44477, 1, 2500.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(178, 102, 44510, 1, 12000.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(179, 102, 44523, 1, 2500.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(180, 102, 44570, 1, 7000.00, 1000.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(181, 102, 44605, 1, 7000.00, 0.00, 'retail', '2026-11-26 16:02:41', '2026-11-26 16:02:41'),
(182, 103, 44077, 0, 4000.00, 0.00, 'retail', '2026-11-26 16:06:46', '2026-12-01 14:46:48'),
(183, 103, 44515, 0, 12000.00, 0.00, 'retail', '2026-11-26 16:06:46', '2026-12-01 14:46:48'),
(184, 103, 44517, 0, 15000.00, 0.00, 'retail', '2026-11-26 16:06:46', '2026-12-01 14:46:48'),
(185, 103, 44540, 0, 7000.00, 0.00, 'retail', '2026-11-26 16:06:46', '2026-12-01 14:46:48'),
(186, 104, 44077, 1, 4000.00, 0.00, 'retail', '2026-11-26 16:09:44', '2026-11-26 16:09:44'),
(187, 104, 44515, 1, 12000.00, 0.00, 'retail', '2026-11-26 16:09:44', '2026-11-26 16:09:44'),
(188, 104, 44517, 1, 15000.00, 0.00, 'retail', '2026-11-26 16:09:44', '2026-11-26 16:09:44'),
(189, 104, 44540, 1, 7000.00, 0.00, 'retail', '2026-11-26 16:09:44', '2026-11-26 16:09:44'),
(190, 105, 43913, 1, 25000.00, 0.00, 'retail', '2026-11-26 16:12:01', '2026-11-26 16:12:01'),
(191, 105, 44193, 1, 40000.00, 2000.00, 'retail', '2026-11-26 16:12:01', '2026-11-26 16:12:01'),
(192, 106, 44449, 1, 3000.00, 0.00, 'retail', '2026-11-26 16:20:54', '2026-11-26 16:20:54'),
(193, 106, 44464, 1, 1500.00, 0.00, 'retail', '2026-11-26 16:20:54', '2026-11-26 16:20:54'),
(194, 106, 44559, 1, 20000.00, 0.00, 'retail', '2026-11-26 16:20:54', '2026-11-26 16:20:54'),
(195, 106, 44638, 1, 13000.00, 0.00, 'retail', '2026-11-26 16:20:54', '2026-11-26 16:20:54'),
(196, 106, 44670, 1, 20000.00, 0.00, 'retail', '2026-11-26 16:20:54', '2026-11-26 16:20:54'),
(197, 107, 44417, 1, 5000.00, 0.00, 'retail', '2026-11-27 10:12:07', '2026-11-27 10:12:07'),
(198, 108, 43869, 1, 9000.00, 0.00, 'retail', '2026-11-27 10:24:12', '2026-11-27 10:24:12'),
(199, 108, 43899, 1, 25000.00, 1000.00, 'retail', '2026-11-27 10:24:12', '2026-11-27 10:24:12'),
(200, 108, 44029, 1, 12000.00, 0.00, 'retail', '2026-11-27 10:24:12', '2026-11-27 10:24:12'),
(201, 108, 44160, 2, 40000.00, 0.00, 'retail', '2026-11-27 10:24:12', '2026-11-27 10:24:12'),
(202, 108, 44188, 1, 40000.00, 0.00, 'retail', '2026-11-27 10:24:12', '2026-11-27 10:24:12'),
(203, 108, 44380, 1, 5000.00, 0.00, 'retail', '2026-11-27 10:24:12', '2026-11-27 10:24:12'),
(204, 109, 44341, 1, 1000.00, 0.00, 'retail', '2026-11-27 14:19:25', '2026-11-27 14:19:25'),
(205, 109, 44382, 1, 1500.00, 0.00, 'retail', '2026-11-27 14:19:25', '2026-11-27 14:19:25'),
(206, 110, 44435, 1, 2000.00, 0.00, 'retail', '2026-11-27 16:06:28', '2026-11-27 16:06:28'),
(207, 110, 44592, 1, 5000.00, 0.00, 'retail', '2026-11-27 16:06:28', '2026-11-27 16:06:28'),
(208, 111, 43989, 1, 3500.00, 0.00, 'retail', '2026-11-27 16:19:03', '2026-11-27 16:19:03'),
(209, 112, 44643, 1, 5000.00, 0.00, 'retail', '2026-11-28 04:42:12', '2026-11-28 04:42:12'),
(210, 113, 44138, 1, 7000.00, 0.00, 'retail', '2026-11-28 09:42:47', '2026-11-28 09:42:47'),
(211, 113, 44376, 1, 5000.00, 0.00, 'retail', '2026-11-28 09:42:47', '2026-11-28 09:42:47'),
(212, 113, 44391, 1, 3500.00, 0.00, 'retail', '2026-11-28 09:42:47', '2026-11-28 09:42:47'),
(213, 113, 44428, 1, 1500.00, 0.00, 'retail', '2026-11-28 09:42:47', '2026-11-28 09:42:47'),
(214, 113, 44632, 1, 18000.00, 0.00, 'retail', '2026-11-28 09:42:47', '2026-11-28 09:42:47'),
(215, 113, 44648, 1, 15000.00, 0.00, 'retail', '2026-11-28 09:42:47', '2026-11-28 09:42:47'),
(216, 114, 44266, 1, 4500.00, 0.00, 'retail', '2026-11-28 11:42:23', '2026-11-28 11:42:23'),
(217, 115, 44266, 1, 4500.00, 0.00, 'retail', '2026-11-28 11:43:37', '2026-11-28 11:43:37'),
(218, 116, 43911, 1, 7000.00, 0.00, 'retail', '2026-11-28 11:51:33', '2026-11-28 11:51:33'),
(219, 116, 43993, 1, 12000.00, 2000.00, 'retail', '2026-11-28 11:51:33', '2026-11-28 11:51:33'),
(220, 116, 44059, 2, 10000.00, 0.00, 'retail', '2026-11-28 11:51:33', '2026-11-28 11:51:33'),
(221, 116, 44084, 1, 15000.00, 0.00, 'retail', '2026-11-28 11:51:33', '2026-11-28 11:51:33'),
(222, 116, 44340, 1, 10000.00, 0.00, 'retail', '2026-11-28 11:51:33', '2026-11-28 11:51:33'),
(223, 116, 44527, 1, 25000.00, 0.00, 'retail', '2026-11-28 11:51:33', '2026-11-28 11:51:33'),
(224, 116, 44676, 1, 6000.00, 0.00, 'retail', '2026-11-28 11:51:33', '2026-11-28 11:51:33'),
(225, 117, 44115, 1, 7000.00, 0.00, 'retail', '2026-11-28 12:00:37', '2026-11-28 12:00:37'),
(226, 117, 44340, 1, 10000.00, 0.00, 'retail', '2026-11-28 12:00:37', '2026-11-28 12:00:37'),
(227, 117, 44346, 1, 7000.00, 0.00, 'retail', '2026-11-28 12:00:37', '2026-11-28 12:00:37'),
(228, 117, 44392, 1, 3000.00, 0.00, 'retail', '2026-11-28 12:00:37', '2026-11-28 12:00:37'),
(229, 117, 44443, 1, 1000.00, 0.00, 'retail', '2026-11-28 12:00:37', '2026-11-28 12:00:37'),
(230, 117, 44464, 2, 1500.00, 1000.00, 'retail', '2026-11-28 12:00:37', '2026-11-28 12:00:37'),
(231, 117, 44533, 1, 3500.00, 0.00, 'retail', '2026-11-28 12:00:37', '2026-11-28 12:00:37'),
(232, 117, 44568, 1, 2500.00, 0.00, 'retail', '2026-11-28 12:00:37', '2026-11-28 12:00:37'),
(233, 117, 44569, 1, 7000.00, 0.00, 'retail', '2026-11-28 12:00:37', '2026-11-28 12:00:37'),
(234, 117, 44646, 1, 12000.00, 2000.00, 'retail', '2026-11-28 12:00:37', '2026-11-28 12:00:37'),
(235, 118, 43898, 1, 12000.00, 0.00, 'retail', '2026-11-28 12:14:02', '2026-11-28 12:14:02'),
(236, 118, 43963, 1, 45000.00, 0.00, 'retail', '2026-11-28 12:14:02', '2026-11-28 12:14:02'),
(237, 118, 44078, 1, 5000.00, 0.00, 'retail', '2026-11-28 12:14:02', '2026-11-28 12:14:02'),
(238, 118, 44185, 1, 40000.00, 0.00, 'retail', '2026-11-28 12:14:02', '2026-11-28 12:14:02'),
(239, 118, 44275, 1, 6000.00, 0.00, 'retail', '2026-11-28 12:14:02', '2026-11-28 12:14:02'),
(240, 118, 44344, 1, 10000.00, 0.00, 'retail', '2026-11-28 12:14:02', '2026-11-28 12:14:02'),
(241, 118, 44428, 1, 1500.00, 0.00, 'retail', '2026-11-28 12:14:02', '2026-11-28 12:14:02'),
(242, 118, 44443, 1, 1000.00, 0.00, 'retail', '2026-11-28 12:14:02', '2026-11-28 12:14:02'),
(243, 118, 44459, 1, 3500.00, 500.00, 'retail', '2026-11-28 12:14:02', '2026-11-28 12:14:02'),
(244, 118, 44508, 1, 8000.00, 0.00, 'retail', '2026-11-28 12:14:02', '2026-11-28 12:14:02'),
(245, 119, 44104, 1, 7000.00, 1000.00, 'retail', '2026-11-28 13:39:10', '2026-11-28 13:39:10'),
(246, 119, 44507, 1, 17000.00, 0.00, 'retail', '2026-11-28 13:39:10', '2026-11-28 13:39:10'),
(247, 120, 44642, 1, 5000.00, 0.00, 'retail', '2026-11-28 13:43:34', '2026-11-28 13:43:34'),
(248, 121, 44218, 1, 25000.00, 0.00, 'retail', '2026-11-28 14:23:24', '2026-11-28 14:23:24'),
(249, 122, 44477, 1, 2500.00, 0.00, 'retail', '2026-11-28 15:41:02', '2026-11-28 15:41:02'),
(250, 123, 44118, 1, 45000.00, 0.00, 'retail', '2026-11-28 15:50:59', '2026-11-28 15:50:59'),
(251, 124, 44179, 1, 65000.00, 0.00, 'retail', '2026-11-30 05:07:26', '2026-11-30 05:07:26'),
(252, 125, 44029, 1, 12000.00, 0.00, 'retail', '2026-11-30 06:55:59', '2026-11-30 06:55:59'),
(253, 126, 44578, 1, 8000.00, 0.00, 'retail', '2026-11-30 09:11:59', '2026-11-30 09:11:59'),
(254, 127, 44634, 1, 18000.00, 0.00, 'retail', '2026-11-30 10:18:31', '2026-11-30 10:18:31'),
(255, 128, 44662, 1, 46500.00, 0.00, 'retail', '2026-11-30 15:01:31', '2026-11-30 15:01:31'),
(256, 129, 44244, 1, 10000.00, 0.00, 'retail', '2026-11-30 16:05:24', '2026-11-30 16:05:24'),
(257, 130, 44335, 1, 8000.00, 0.00, 'retail', '2026-12-01 06:31:09', '2026-12-01 06:31:09'),
(258, 131, 44392, 1, 4000.00, 0.00, 'retail', '2026-12-01 11:54:39', '2026-12-01 11:54:39'),
(259, 132, 44677, 1, 6000.00, 0.00, 'retail', '2026-12-01 12:06:47', '2026-12-01 12:06:47'),
(260, 133, 44056, 0, 7000.00, 0.00, 'retail', '2026-12-01 12:25:54', '2026-12-01 12:43:37'),
(261, 134, 44056, 1, 7000.00, 1000.00, 'retail', '2026-12-01 12:44:19', '2026-12-01 12:44:19'),
(262, 135, 44650, 1, 38000.00, 0.00, 'retail', '2026-12-01 13:12:53', '2026-12-01 13:12:53'),
(263, 136, 44348, 1, 10000.00, 0.00, 'retail', '2026-12-01 13:14:14', '2026-12-01 13:14:14'),
(264, 137, 43974, 1, 40000.00, 0.00, 'retail', '2026-12-01 14:44:26', '2026-12-01 14:44:26'),
(265, 137, 44450, 1, 2500.00, 0.00, 'retail', '2026-12-01 14:44:26', '2026-12-01 14:44:26'),
(266, 138, 44413, 1, 10000.00, 0.00, 'retail', '2026-12-01 15:39:33', '2026-12-01 15:39:33'),
(267, 138, 44461, 1, 1500.00, 0.00, 'retail', '2026-12-01 15:39:33', '2026-12-01 15:39:33'),
(268, 139, 44201, 1, 50000.00, 0.00, 'retail', '2026-12-01 15:40:03', '2026-12-01 15:40:03'),
(269, 140, 44689, 2, 6000.00, 0.00, 'retail', '2026-12-01 15:53:02', '2026-12-01 15:53:02'),
(270, 140, 44697, 1, 3000.00, 0.00, 'retail', '2026-12-01 15:53:02', '2026-12-01 15:53:02'),
(271, 141, 43902, 1, 15000.00, 0.00, 'retail', '2026-12-01 16:07:13', '2026-12-01 16:07:13'),
(272, 141, 44015, 1, 25000.00, 5000.00, 'retail', '2026-12-01 16:07:13', '2026-12-01 16:07:13'),
(273, 141, 44685, 1, 9000.00, 0.00, 'retail', '2026-12-01 16:07:13', '2026-12-01 16:07:13'),
(274, 142, 43907, 1, 8000.00, 0.00, 'retail', '2026-12-01 16:15:32', '2026-12-01 16:15:32'),
(275, 142, 44700, 1, 4500.00, 500.00, 'retail', '2026-12-01 16:15:32', '2026-12-01 16:15:32'),
(276, 143, 43965, 1, 25000.00, 2000.00, 'retail', '2026-12-01 16:27:04', '2026-12-01 16:27:04'),
(277, 143, 43969, 1, 20000.00, 0.00, 'retail', '2026-12-01 16:27:04', '2026-12-01 16:27:04'),
(278, 143, 44611, 1, 30000.00, 0.00, 'retail', '2026-12-01 16:27:04', '2026-12-01 16:27:04'),
(279, 143, 44696, 1, 1500.00, 0.00, 'retail', '2026-12-01 16:27:04', '2026-12-01 16:27:04'),
(280, 144, 44223, 1, 7000.00, 1000.00, 'retail', '2026-12-01 16:28:59', '2026-12-01 16:28:59'),
(281, 145, 44684, 1, 25000.00, 0.00, 'retail', '2026-12-01 16:31:17', '2026-12-01 16:31:17'),
(282, 146, 44687, 2, 9000.00, 0.00, 'retail', '2026-12-01 16:33:30', '2026-12-01 16:33:30'),
(283, 146, 44699, 1, 3500.00, 500.00, 'retail', '2026-12-01 16:33:30', '2026-12-01 16:33:30'),
(284, 147, 44682, 1, 20000.00, 0.00, 'retail', '2026-12-01 16:34:54', '2026-12-01 16:34:54'),
(285, 147, 44689, 1, 6000.00, 0.00, 'retail', '2026-12-01 16:34:54', '2026-12-01 16:34:54'),
(286, 148, 44573, 1, 10000.00, 500.00, 'retail', '2026-12-02 05:27:56', '2026-12-02 05:27:56'),
(287, 148, 44701, 1, 1500.00, 500.00, 'retail', '2026-12-02 05:27:56', '2026-12-02 05:27:56'),
(288, 149, 44675, 1, 12000.00, 0.00, 'retail', '2026-12-02 05:31:45', '2026-12-02 05:31:45'),
(289, 149, 44689, 1, 6000.00, 0.00, 'retail', '2026-12-02 05:31:45', '2026-12-02 05:31:45'),
(290, 150, 44676, 1, 6000.00, 0.00, 'retail', '2026-12-02 05:38:39', '2026-12-02 05:38:39'),
(291, 150, 44696, 1, 1500.00, 0.00, 'retail', '2026-12-02 05:38:39', '2026-12-02 05:38:39'),
(292, 151, 44056, 1, 7000.00, 1000.00, 'retail', '2026-12-02 05:42:44', '2026-12-02 05:42:44'),
(293, 152, 44392, 1, 4000.00, 0.00, 'retail', '2026-12-02 05:50:23', '2026-12-02 05:50:23'),
(294, 153, 44315, 1, 4500.00, 0.00, 'retail', '2026-12-02 05:59:49', '2026-12-02 05:59:49'),
(295, 154, 44181, 0, 50000.00, 0.00, 'retail', '2026-12-02 06:21:59', '2026-12-03 15:16:20'),
(296, 155, 44380, 1, 5000.00, 0.00, 'retail', '2026-12-02 07:04:49', '2026-12-02 07:04:49'),
(297, 156, 43914, 1, 20000.00, 0.00, 'retail', '2026-12-02 07:42:11', '2026-12-02 07:42:11'),
(298, 156, 43969, 1, 20000.00, 0.00, 'retail', '2026-12-02 07:42:11', '2026-12-02 07:42:11'),
(299, 156, 44559, 1, 20000.00, 0.00, 'retail', '2026-12-02 07:42:11', '2026-12-02 07:42:11'),
(300, 157, 44248, 1, 10000.00, 0.00, 'retail', '2026-12-03 04:20:34', '2026-12-03 04:20:34'),
(301, 157, 44284, 1, 6000.00, 0.00, 'retail', '2026-12-03 04:20:34', '2026-12-03 04:20:34'),
(302, 157, 44428, 1, 1500.00, 0.00, 'retail', '2026-12-03 04:20:34', '2026-12-03 04:20:34'),
(303, 157, 44441, 1, 1500.00, 0.00, 'retail', '2026-12-03 04:20:34', '2026-12-03 04:20:34'),
(304, 158, 43987, 1, 12000.00, 0.00, 'retail', '2026-12-03 05:36:44', '2026-12-03 05:36:44'),
(305, 158, 44609, 1, 15000.00, 0.00, 'retail', '2026-12-03 05:36:44', '2026-12-03 05:36:44'),
(306, 159, 44105, 1, 7000.00, 0.00, 'retail', '2026-12-03 07:17:22', '2026-12-03 07:17:22'),
(307, 160, 44622, 0, 25000.00, 0.00, 'retail', '2026-12-03 12:39:09', '2026-12-03 13:52:52'),
(308, 161, 44029, 1, 12000.00, 0.00, 'retail', '2026-12-03 13:37:46', '2026-12-03 13:37:46'),
(309, 161, 44648, 1, 15000.00, 0.00, 'retail', '2026-12-03 13:37:46', '2026-12-03 13:37:46'),
(310, 162, 44047, 1, 5000.00, 1500.00, 'retail', '2026-12-03 13:49:05', '2026-12-03 13:49:05'),
(311, 163, 44052, 1, 6000.00, 0.00, 'retail', '2026-12-03 15:33:03', '2026-12-03 15:33:03'),
(312, 163, 44707, 1, 14000.00, 0.00, 'retail', '2026-12-03 15:33:03', '2026-12-03 15:33:03'),
(313, 164, 44708, 1, 6000.00, 0.00, 'retail', '2026-12-03 15:34:29', '2026-12-03 15:34:29'),
(314, 165, 44703, 1, 1500.00, 0.00, 'retail', '2026-12-03 15:37:55', '2026-12-03 15:37:55'),
(315, 165, 44710, 1, 3000.00, 0.00, 'retail', '2026-12-03 15:37:55', '2026-12-03 15:37:55'),
(316, 165, 44711, 2, 2500.00, 0.00, 'retail', '2026-12-03 15:37:55', '2026-12-03 15:37:55'),
(317, 165, 44717, 1, 1500.00, 0.00, 'retail', '2026-12-03 15:37:55', '2026-12-03 15:37:55'),
(318, 165, 44719, 1, 3000.00, 0.00, 'retail', '2026-12-03 15:37:55', '2026-12-03 15:37:55'),
(319, 166, 44702, 1, 5000.00, 0.00, 'retail', '2026-12-03 15:41:58', '2026-12-03 15:41:58'),
(320, 166, 44706, 1, 6000.00, 0.00, 'retail', '2026-12-03 15:41:58', '2026-12-03 15:41:58'),
(321, 166, 44711, 1, 2500.00, 1000.00, 'retail', '2026-12-03 15:41:58', '2026-12-03 15:41:58'),
(322, 167, 44704, 1, 25000.00, 0.00, 'retail', '2026-12-03 15:43:29', '2026-12-03 15:43:29'),
(323, 167, 44711, 2, 2500.00, 0.00, 'retail', '2026-12-03 15:43:29', '2026-12-03 15:43:29'),
(324, 168, 44428, 1, 1500.00, 0.00, 'retail', '2026-12-03 15:46:26', '2026-12-03 15:46:26'),
(325, 168, 44642, 1, 5000.00, 500.00, 'retail', '2026-12-03 15:46:26', '2026-12-03 15:46:26'),
(326, 169, 44705, 1, 10000.00, 0.00, 'retail', '2026-12-03 15:48:08', '2026-12-03 15:48:08'),
(327, 170, 44048, 1, 5000.00, 0.00, 'retail', '2026-12-03 16:03:16', '2026-12-03 16:03:16'),
(328, 170, 44394, 1, 3000.00, 0.00, 'retail', '2026-12-03 16:03:16', '2026-12-03 16:03:16'),
(329, 170, 44428, 1, 1500.00, 500.00, 'retail', '2026-12-03 16:03:16', '2026-12-03 16:03:16'),
(330, 170, 44591, 1, 6000.00, 0.00, 'retail', '2026-12-03 16:03:16', '2026-12-03 16:03:16'),
(331, 170, 44642, 1, 5000.00, 0.00, 'retail', '2026-12-03 16:03:16', '2026-12-03 16:03:16'),
(332, 170, 44689, 1, 6000.00, 0.00, 'retail', '2026-12-03 16:03:16', '2026-12-03 16:03:16'),
(333, 170, 44709, 1, 1500.00, 0.00, 'retail', '2026-12-03 16:03:16', '2026-12-03 16:03:16'),
(334, 170, 44718, 1, 500.00, 0.00, 'retail', '2026-12-03 16:03:16', '2026-12-03 16:03:16'),
(335, 171, 43920, 1, 5000.00, 1000.00, 'retail', '2026-12-03 16:05:37', '2026-12-03 16:05:37'),
(336, 172, 43908, 1, 12000.00, 0.00, 'retail', '2026-12-03 16:12:22', '2026-12-03 16:12:22'),
(337, 172, 44015, 1, 25000.00, 5000.00, 'retail', '2026-12-03 16:12:22', '2026-12-03 16:12:22'),
(338, 172, 44686, 1, 9000.00, 0.00, 'retail', '2026-12-03 16:12:22', '2026-12-03 16:12:22'),
(339, 173, 43883, 1, 14000.00, 0.00, 'retail', '2026-12-03 16:16:36', '2026-12-03 16:16:36'),
(340, 174, 43858, 1, 15000.00, 0.00, 'retail', '2026-12-04 06:54:04', '2026-12-04 06:54:04'),
(341, 174, 44451, 1, 5000.00, 0.00, 'retail', '2026-12-04 06:54:04', '2026-12-04 06:54:04'),
(342, 174, 44716, 1, 2500.00, 0.00, 'retail', '2026-12-04 06:54:04', '2026-12-04 06:54:04'),
(343, 175, 44430, 1, 6000.00, 0.00, 'retail', '2026-12-04 07:32:16', '2026-12-04 07:32:16'),
(344, 175, 44439, 1, 2500.00, 500.00, 'retail', '2026-12-04 07:32:16', '2026-12-04 07:32:16'),
(345, 176, 44442, 1, 1000.00, 0.00, 'retail', '2026-12-04 10:34:00', '2026-12-04 10:34:00'),
(346, 177, 44716, 1, 2500.00, 0.00, 'retail', '2026-12-04 12:22:20', '2026-12-04 12:22:20'),
(347, 178, 44131, 1, 7000.00, 0.00, 'retail', '2026-12-04 14:51:50', '2026-12-04 14:51:50'),
(348, 178, 44408, 1, 3000.00, 0.00, 'retail', '2026-12-04 14:51:50', '2026-12-04 14:51:50'),
(349, 178, 44633, 1, 18000.00, 0.00, 'retail', '2026-12-04 14:51:50', '2026-12-04 14:51:50'),
(350, 178, 44700, 1, 4500.00, 0.00, 'retail', '2026-12-04 14:51:50', '2026-12-04 14:51:50'),
(351, 179, 44585, 1, 7000.00, 0.00, 'retail', '2026-12-04 15:06:03', '2026-12-04 15:06:03'),
(352, 180, 44351, 2, 8000.00, 0.00, 'retail', '2026-12-04 16:20:55', '2026-12-04 16:20:55'),
(353, 181, 44407, 1, 5000.00, 0.00, 'retail', '2026-12-05 10:13:28', '2026-12-05 10:13:28'),
(354, 182, 44351, 1, 8000.00, 0.00, 'retail', '2026-12-05 11:12:18', '2026-12-05 11:12:18'),
(355, 182, 44533, 1, 3500.00, 0.00, 'retail', '2026-12-05 11:12:18', '2026-12-05 11:12:18'),
(356, 182, 44619, 1, 18000.00, 0.00, 'retail', '2026-12-05 11:12:18', '2026-12-05 11:12:18'),
(357, 183, 44283, 1, 6000.00, 0.00, 'retail', '2026-12-05 13:07:38', '2026-12-05 13:07:38'),
(358, 184, 44316, 1, 5000.00, 0.00, 'retail', '2026-12-05 13:29:08', '2026-12-05 13:29:08'),
(359, 184, 44626, 1, 8000.00, 0.00, 'retail', '2026-12-05 13:29:08', '2026-12-05 13:29:08'),
(360, 185, 44417, 1, 5000.00, 0.00, 'retail', '2026-12-05 13:48:44', '2026-12-05 13:48:44'),
(361, 186, 44417, 1, 5000.00, 0.00, 'retail', '2026-12-05 14:13:27', '2026-12-05 14:13:27'),
(362, 186, 44716, 1, 2500.00, 0.00, 'retail', '2026-12-05 14:13:27', '2026-12-05 14:13:27'),
(363, 187, 44057, 1, 6000.00, 0.00, 'retail', '2026-12-05 15:34:10', '2026-12-05 15:34:10'),
(364, 187, 44250, 1, 10000.00, 0.00, 'retail', '2026-12-05 15:34:10', '2026-12-05 15:34:10'),
(365, 188, 44464, 1, 1500.00, 0.00, 'retail', '2026-12-05 15:42:54', '2026-12-05 15:42:54'),
(366, 189, 44684, 1, 25000.00, 0.00, 'retail', '2026-12-06 04:43:51', '2026-12-06 04:43:51'),
(367, 190, 44351, 1, 8000.00, 0.00, 'retail', '2026-12-06 04:53:44', '2026-12-06 04:53:44'),
(368, 191, 43869, 1, 9000.00, 0.00, 'retail', '2026-12-06 12:49:31', '2026-12-06 12:49:31'),
(369, 191, 44462, 2, 1500.00, 0.00, 'retail', '2026-12-06 12:49:31', '2026-12-06 12:49:31'),
(370, 191, 44583, 1, 6000.00, 0.00, 'retail', '2026-12-06 12:49:31', '2026-12-06 12:49:31'),
(371, 192, 43891, 1, 2000.00, 0.00, 'retail', '2026-12-06 12:49:48', '2026-12-06 12:49:48'),
(372, 193, 43969, 1, 20000.00, 2000.00, 'retail', '2026-12-06 12:52:22', '2026-12-06 12:52:22'),
(373, 193, 43995, 1, 15000.00, 0.00, 'retail', '2026-12-06 12:52:22', '2026-12-06 12:52:22'),
(374, 193, 44635, 1, 18000.00, 0.00, 'retail', '2026-12-06 12:52:22', '2026-12-06 12:52:22'),
(375, 193, 44679, 1, 10000.00, 0.00, 'retail', '2026-12-06 12:52:22', '2026-12-06 12:52:22'),
(376, 194, 44592, 1, 5000.00, 0.00, 'retail', '2026-12-06 12:54:52', '2026-12-06 12:54:52'),
(377, 195, 44176, 1, 170000.00, 20000.00, 'retail', '2026-12-06 12:56:10', '2026-12-06 12:56:10'),
(378, 195, 44283, 1, 6000.00, 0.00, 'retail', '2026-12-06 12:56:10', '2026-12-06 12:56:10'),
(379, 196, 44675, 1, 12000.00, 0.00, 'retail', '2026-12-06 12:57:25', '2026-12-06 12:57:25'),
(380, 197, 44029, 1, 12000.00, 0.00, 'retail', '2026-12-06 12:59:01', '2026-12-06 12:59:01'),
(381, 197, 44629, 1, 4000.00, 0.00, 'retail', '2026-12-06 12:59:01', '2026-12-06 12:59:01'),
(382, 197, 44642, 1, 5000.00, 0.00, 'retail', '2026-12-06 12:59:01', '2026-12-06 12:59:01'),
(383, 197, 44643, 1, 5000.00, 0.00, 'retail', '2026-12-06 12:59:01', '2026-12-06 12:59:01'),
(384, 198, 44393, 1, 1500.00, 0.00, 'retail', '2026-12-06 13:01:35', '2026-12-06 13:01:35'),
(385, 199, 44381, 1, 4500.00, 0.00, 'retail', '2026-12-06 15:07:44', '2026-12-06 15:07:44'),
(386, 199, 44387, 1, 2000.00, 500.00, 'retail', '2026-12-06 15:07:44', '2026-12-06 15:07:44'),
(387, 200, 44548, 1, 38000.00, 2000.00, 'retail', '2026-12-07 04:51:33', '2026-12-07 04:51:33'),
(388, 200, 44679, 1, 10000.00, 0.00, 'retail', '2026-12-07 04:51:33', '2026-12-07 04:51:33'),
(389, 201, 44392, 2, 3000.00, 0.00, 'retail', '2026-12-07 05:26:37', '2026-12-07 05:26:37'),
(390, 201, 44454, 1, 3500.00, 0.00, 'retail', '2026-12-07 05:26:37', '2026-12-07 05:26:37'),
(391, 202, 43858, 1, 15000.00, 0.00, 'retail', '2026-12-07 07:39:56', '2026-12-07 07:39:56'),
(392, 202, 44059, 1, 10000.00, 0.00, 'retail', '2026-12-07 07:39:56', '2026-12-07 07:39:56'),
(393, 203, 44443, 2, 1000.00, 0.00, 'retail', '2026-12-07 08:17:14', '2026-12-07 08:17:14'),
(394, 204, 44305, 1, 20000.00, 0.00, 'retail', '2026-12-07 11:21:35', '2026-12-07 11:21:35'),
(395, 204, 44702, 1, 5000.00, 0.00, 'retail', '2026-12-07 11:21:35', '2026-12-07 11:21:35'),
(396, 205, 43910, 2, 6000.00, 0.00, 'retail', '2026-12-07 18:09:25', '2026-12-07 18:09:25'),
(397, 205, 44059, 1, 10000.00, 0.00, 'retail', '2026-12-07 18:09:25', '2026-12-07 18:09:25'),
(398, 205, 44128, 1, 10000.00, 0.00, 'retail', '2026-12-07 18:09:25', '2026-12-07 18:09:25'),
(399, 205, 44310, 1, 3500.00, 0.00, 'retail', '2026-12-07 18:09:25', '2026-12-07 18:09:25'),
(400, 205, 44584, 1, 8000.00, 0.00, 'retail', '2026-12-07 18:09:25', '2026-12-07 18:09:25'),
(401, 205, 44605, 2, 7000.00, 0.00, 'retail', '2026-12-07 18:09:25', '2026-12-07 18:09:25'),
(402, 206, 43986, 2, 22000.00, 0.00, 'retail', '2026-12-08 10:35:45', '2026-12-08 10:35:45'),
(403, 206, 44038, 1, 20000.00, 0.00, 'retail', '2026-12-08 10:35:45', '2026-12-08 10:35:45'),
(404, 206, 44312, 2, 10000.00, 0.00, 'retail', '2026-12-08 10:35:45', '2026-12-08 10:35:45'),
(405, 207, 44380, 1, 5000.00, 0.00, 'retail', '2026-12-08 10:36:07', '2026-12-08 10:36:07'),
(406, 208, 44181, 1, 50000.00, 0.00, 'retail', '2026-12-08 12:39:43', '2026-12-08 12:39:43'),
(407, 208, 44711, 1, 2500.00, 1000.00, 'retail', '2026-12-08 12:39:43', '2026-12-08 12:39:43'),
(408, 208, 44730, 1, 5000.00, 1500.00, 'retail', '2026-12-08 12:39:43', '2026-12-08 12:39:43'),
(409, 209, 44051, 1, 5000.00, 0.00, 'retail', '2026-12-08 12:51:27', '2026-12-08 12:51:27'),
(410, 209, 44348, 1, 10000.00, 0.00, 'retail', '2026-12-08 12:51:27', '2026-12-08 12:51:27'),
(411, 209, 44729, 1, 7000.00, 0.00, 'retail', '2026-12-08 12:51:27', '2026-12-08 12:51:27'),
(412, 209, 44731, 1, 2000.00, 0.00, 'retail', '2026-12-08 12:51:27', '2026-12-08 12:51:27'),
(413, 209, 44741, 1, 10000.00, 1000.00, 'retail', '2026-12-08 12:51:27', '2026-12-08 12:51:27'),
(414, 210, 44689, 1, 6000.00, 1000.00, 'retail', '2026-12-08 12:55:18', '2026-12-08 12:55:18'),
(415, 210, 44726, 1, 10000.00, 0.00, 'retail', '2026-12-08 12:55:18', '2026-12-08 12:55:18'),
(416, 211, 44312, 1, 10000.00, 0.00, 'retail', '2026-12-08 12:57:29', '2026-12-08 12:57:29'),
(417, 212, 44412, 1, 10000.00, 0.00, 'retail', '2026-12-09 04:14:17', '2026-12-09 04:14:17'),
(418, 213, 43966, 1, 40000.00, 4000.00, 'retail', '2026-12-09 04:45:54', '2026-12-09 04:45:54'),
(419, 213, 44619, 1, 18000.00, 0.00, 'retail', '2026-12-09 04:45:54', '2026-12-09 04:45:54'),
(420, 214, 44180, 1, 65000.00, 0.00, 'retail', '2026-12-09 05:26:01', '2026-12-09 05:26:01'),
(421, 214, 44533, 1, 3500.00, 0.00, 'retail', '2026-12-09 05:26:01', '2026-12-09 05:26:01'),
(422, 215, 43946, 1, 18000.00, 0.00, 'retail', '2026-12-09 18:54:33', '2026-12-09 18:54:33'),
(423, 215, 44074, 2, 5000.00, 0.00, 'retail', '2026-12-09 18:54:33', '2026-12-09 18:54:33'),
(424, 215, 44285, 1, 6000.00, 0.00, 'retail', '2026-12-09 18:54:33', '2026-12-09 18:54:33'),
(425, 215, 44368, 1, 15000.00, 0.00, 'retail', '2026-12-09 18:54:33', '2026-12-09 18:54:33'),
(426, 215, 44392, 1, 3000.00, 0.00, 'retail', '2026-12-09 18:54:33', '2026-12-09 18:54:33'),
(427, 215, 44507, 1, 17000.00, 0.00, 'retail', '2026-12-09 18:54:33', '2026-12-09 18:54:33'),
(428, 215, 44568, 1, 2500.00, 0.00, 'retail', '2026-12-09 18:54:33', '2026-12-09 18:54:33'),
(429, 215, 44629, 1, 4000.00, 0.00, 'retail', '2026-12-09 18:54:33', '2026-12-09 18:54:33'),
(430, 215, 44630, 1, 5000.00, 0.00, 'retail', '2026-12-09 18:54:33', '2026-12-09 18:54:33'),
(431, 215, 44638, 1, 15000.00, 0.00, 'retail', '2026-12-09 18:54:33', '2026-12-09 18:54:33'),
(432, 216, 43979, 1, 25000.00, 0.00, 'retail', '2026-12-09 19:00:36', '2026-12-09 19:00:36'),
(433, 217, 44681, 1, 20000.00, 5000.00, 'retail', '2026-12-09 19:05:03', '2026-12-09 19:05:03'),
(434, 218, 44059, 1, 10000.00, 3000.00, 'retail', '2026-12-09 19:06:01', '2026-12-09 19:06:01'),
(435, 219, 44339, 1, 2500.00, 0.00, 'retail', '2026-12-09 19:09:04', '2026-12-09 19:09:04'),
(436, 220, 44442, 1, 1000.00, 0.00, 'retail', '2026-12-09 19:09:53', '2026-12-09 19:09:53'),
(437, 221, 44461, 1, 1500.00, 0.00, 'retail', '2026-12-09 19:10:18', '2026-12-09 19:10:18');

-- --------------------------------------------------------

--
-- Table structure for table `sale_returns`
--

CREATE TABLE `sale_returns` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `sale_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `staff_id` bigint(20) UNSIGNED DEFAULT NULL,
  `processed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `sale_type` enum('retail','wholesale','both') NOT NULL DEFAULT 'retail',
  `reason` varchar(255) DEFAULT NULL,
  `returned_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sale_returns`
--

INSERT INTO `sale_returns` (`id`, `shop_id`, `sale_id`, `product_id`, `staff_id`, `processed_by`, `quantity`, `amount`, `sale_type`, `reason`, `returned_at`, `created_at`, `updated_at`) VALUES
(4, 4, 108, 44524, NULL, 11, 1, 8000.00, 'retail', 'Wrong item', '2026-12-01 11:39:04', '2026-12-01 11:39:04', '2026-12-01 11:39:04'),
(5, 4, 119, 44392, NULL, 11, 1, 3000.00, 'retail', 'Damaged', '2026-12-01 11:46:09', '2026-12-01 11:46:09', '2026-12-01 11:46:09'),
(6, 4, 94, 44059, NULL, 11, 1, 10000.00, 'retail', 'Damaged', '2026-12-01 12:00:38', '2026-12-01 12:00:38', '2026-12-01 12:00:38'),
(7, 4, 91, 44223, NULL, 11, 1, 7000.00, 'retail', 'Wrong item', '2026-12-01 12:01:52', '2026-12-01 12:01:52', '2026-12-01 12:01:52'),
(8, 4, 95, 44059, NULL, 11, 1, 10000.00, 'retail', 'Wrong item', '2026-12-01 12:10:57', '2026-12-01 12:10:57', '2026-12-01 12:10:57'),
(9, 4, 96, 44059, NULL, 11, 1, 10000.00, 'retail', 'Wrong item', '2026-12-01 12:19:19', '2026-12-01 12:19:19', '2026-12-01 12:19:19'),
(10, 4, 90, 44059, NULL, 11, 1, 10000.00, 'retail', 'Wrong item', '2026-12-01 12:20:18', '2026-12-01 12:20:18', '2026-12-01 12:20:18'),
(11, 4, 97, 44056, NULL, 11, 1, 6000.00, 'retail', 'Wrong item', '2026-12-01 12:22:44', '2026-12-01 12:22:44', '2026-12-01 12:22:44'),
(12, 4, 260, 44056, NULL, 11, 1, 7000.00, 'retail', 'Wrong item', '2026-12-01 12:43:37', '2026-12-01 12:43:37', '2026-12-01 12:43:37'),
(13, 4, 73, 43869, NULL, 11, 1, 9000.00, 'retail', 'Wrong item', '2026-12-01 12:49:04', '2026-12-01 12:49:04', '2026-12-01 12:49:04'),
(14, 4, 74, 43869, NULL, 11, 1, 9000.00, 'retail', 'Wrong item', '2026-12-01 12:49:41', '2026-12-01 12:49:41', '2026-12-01 12:49:41'),
(15, 4, 72, 44573, NULL, 11, 1, 10000.00, 'retail', 'Wrong item', '2026-12-01 13:03:53', '2026-12-01 13:03:53', '2026-12-01 13:03:53'),
(16, 4, 71, 44573, NULL, 11, 1, 10000.00, 'retail', 'Damaged', '2026-12-01 13:20:03', '2026-12-01 13:20:03', '2026-12-01 13:20:03'),
(17, 4, 59, 44376, NULL, 11, 1, 5000.00, 'retail', 'Damaged', '2026-12-01 13:22:18', '2026-12-01 13:22:18', '2026-12-01 13:22:18'),
(18, 4, 68, 43980, NULL, 11, 1, 28000.00, 'retail', 'Damaged', '2026-12-01 13:24:35', '2026-12-01 13:24:35', '2026-12-01 13:24:35'),
(19, 4, 69, 44436, NULL, 11, 1, 5000.00, 'retail', 'Damaged', '2026-12-01 13:24:35', '2026-12-01 13:24:35', '2026-12-01 13:24:35'),
(20, 4, 66, 43980, NULL, 11, 1, 28000.00, 'retail', 'Damaged', '2026-12-01 13:25:34', '2026-12-01 13:25:34', '2026-12-01 13:25:34'),
(21, 4, 67, 44436, NULL, 11, 1, 5000.00, 'retail', 'Damaged', '2026-12-01 13:25:34', '2026-12-01 13:25:34', '2026-12-01 13:25:34'),
(22, 4, 50, 44380, NULL, 11, 1, 5000.00, 'retail', 'Wrong item', '2026-12-01 13:34:12', '2026-12-01 13:34:12', '2026-12-01 13:34:12'),
(23, 4, 53, 44408, NULL, 11, 1, 3000.00, 'retail', 'Wrong item', '2026-12-01 13:35:26', '2026-12-01 13:35:26', '2026-12-01 13:35:26'),
(24, 4, 40, 44464, NULL, 11, 1, 1500.00, 'retail', 'Wrong item', '2026-12-01 13:36:25', '2026-12-01 13:36:25', '2026-12-01 13:36:25'),
(25, 4, 31, 44281, NULL, 11, 1, 6000.00, 'retail', 'Wrong item', '2026-12-01 14:08:59', '2026-12-01 14:08:59', '2026-12-01 14:08:59'),
(26, 4, 32, 44281, NULL, 11, 1, 6000.00, 'retail', 'Wrong item', '2026-12-01 14:12:23', '2026-12-01 14:12:23', '2026-12-01 14:12:23'),
(27, 4, 31, 44281, NULL, 11, 1, 6000.00, 'retail', 'Damaged', '2026-12-01 14:26:27', '2026-12-01 14:26:27', '2026-12-01 14:26:27'),
(28, 4, 32, 44281, NULL, 11, 1, 6000.00, 'retail', 'Damaged', '2026-12-01 14:27:45', '2026-12-01 14:27:45', '2026-12-01 14:27:45'),
(29, 4, 151, 43902, NULL, 11, 1, 15000.00, 'retail', 'Wrong item', '2026-12-01 14:31:37', '2026-12-01 14:31:37', '2026-12-01 14:31:37'),
(30, 4, 152, 44015, NULL, 11, 1, 25000.00, 'retail', 'Wrong item', '2026-12-01 14:31:37', '2026-12-01 14:31:37', '2026-12-01 14:31:37'),
(31, 4, 182, 44077, NULL, 11, 1, 4000.00, 'retail', 'Damaged', '2026-12-01 14:46:48', '2026-12-01 14:46:48', '2026-12-01 14:46:48'),
(32, 4, 183, 44515, NULL, 11, 1, 12000.00, 'retail', 'Damaged', '2026-12-01 14:46:48', '2026-12-01 14:46:48', '2026-12-01 14:46:48'),
(33, 4, 184, 44517, NULL, 11, 1, 15000.00, 'retail', 'Damaged', '2026-12-01 14:46:48', '2026-12-01 14:46:48', '2026-12-01 14:46:48'),
(34, 4, 185, 44540, NULL, 11, 1, 7000.00, 'retail', 'Damaged', '2026-12-01 14:46:48', '2026-12-01 14:46:48', '2026-12-01 14:46:48'),
(35, 4, 106, 44342, NULL, 11, 1, 2000.00, 'retail', 'Wrong item', '2026-12-01 14:48:43', '2026-12-01 14:48:43', '2026-12-01 14:48:43'),
(36, 4, 100, 44342, NULL, 11, 1, 2000.00, 'retail', 'Wrong item', '2026-12-01 14:51:45', '2026-12-01 14:51:45', '2026-12-01 14:51:45'),
(37, 4, 98, 44342, NULL, 11, 1, 2000.00, 'retail', 'Wrong item', '2026-12-01 14:52:34', '2026-12-01 14:52:34', '2026-12-01 14:52:34'),
(38, 4, 101, 44477, NULL, 11, 1, 2500.00, 'retail', 'Wrong item', '2026-12-01 14:54:52', '2026-12-01 14:54:52', '2026-12-01 14:54:52'),
(39, 4, 102, 44548, NULL, 11, 1, 35000.00, 'retail', 'Wrong item', '2026-12-01 14:59:21', '2026-12-01 14:59:21', '2026-12-01 14:59:21'),
(40, 4, 28, 43965, NULL, 11, 1, 25000.00, 'retail', 'Wrong item', '2026-12-01 16:21:25', '2026-12-01 16:21:25', '2026-12-01 16:21:25'),
(41, 4, 307, 44622, NULL, 11, 1, 25000.00, 'retail', 'Wrong item', '2026-12-03 13:52:52', '2026-12-03 13:52:52', '2026-12-03 13:52:52'),
(42, 4, 295, 44181, NULL, 11, 1, 50000.00, 'retail', 'Wrong item', '2026-12-03 15:16:20', '2026-12-03 15:16:20', '2026-12-03 15:16:20');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(100) NOT NULL,
  `value` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'business_name', 'Double H Cosmetics', '2026-11-20 11:57:29', '2026-11-20 11:57:29');

-- --------------------------------------------------------

--
-- Table structure for table `shops`
--

CREATE TABLE `shops` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'shop',
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `location` varchar(255) NOT NULL,
  `admin_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `total_wages` decimal(15,2) NOT NULL DEFAULT 0.00,
  `capital` decimal(15,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shops`
--

INSERT INTO `shops` (`id`, `name`, `type`, `status`, `location`, `admin_id`, `user_id`, `total_wages`, `capital`, `created_at`, `updated_at`) VALUES
(4, 'Sinza kumekucha', 'shop', 'active', 'sinza kumekucha', 4, NULL, 0.00, 5000000.00, '2026-11-05 10:17:23', '2026-11-05 10:17:23'),
(5, 'Main Store', 'store', 'active', 'Survei', 11, NULL, 0.00, 0.00, '2026-11-05 13:13:15', '2026-11-05 13:13:15');

-- --------------------------------------------------------

--
-- Table structure for table `shop_user`
--

CREATE TABLE `shop_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shop_user`
--

INSERT INTO `shop_user` (`id`, `user_id`, `shop_id`, `created_at`, `updated_at`) VALUES
(1, 14, 5, '2026-12-08 05:42:10', '2026-12-08 05:42:10'),
(2, 14, 4, '2026-12-08 05:42:10', '2026-12-08 05:42:10');

-- --------------------------------------------------------

--
-- Table structure for table `sms_logs`
--

CREATE TABLE `sms_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `batch` varchar(36) NOT NULL,
  `recipient` varchar(255) NOT NULL,
  `receiver` varchar(255) DEFAULT NULL,
  `type` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `sms_count` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `response` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`response`)),
  `sent_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `staff_legacy`
--

CREATE TABLE `staff_legacy` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `wages` decimal(12,2) NOT NULL DEFAULT 0.00,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `staff_legacy`
--

INSERT INTO `staff_legacy` (`id`, `first_name`, `last_name`, `phone`, `email`, `shop_id`, `role_id`, `wages`, `password`, `created_at`, `updated_at`) VALUES
(4, 'GLORY', 'ALOICE', '0753790790', NULL, 4, 3, 0.00, '$2y$10$Xu8s8ga6JFHgAJ7Lr1gDXeG9YGEL8kwTGyo4Um55qaI60N84zQfau', '2026-11-05 13:33:06', '2026-11-05 13:33:06');

-- --------------------------------------------------------

--
-- Table structure for table `stock_transfers`
--

CREATE TABLE `stock_transfers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `from_shop_id` bigint(20) UNSIGNED NOT NULL,
  `to_shop_id` bigint(20) UNSIGNED NOT NULL,
  `transferred_by` bigint(20) UNSIGNED DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stock_transfer_items`
--

CREATE TABLE `stock_transfer_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `stock_transfer_id` bigint(20) UNSIGNED NOT NULL,
  `from_product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `to_product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_name` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `name`, `phone`, `email`, `address`, `created_at`, `updated_at`) VALUES
(1, 'SHADRACK LEONARD', '0767983236', 'shadrackmussa97@gmail.com', 'kipawa - dar es salaam', '2026-08-01 13:05:14', '2026-08-01 13:05:14'),
(2, 'EMANUELI', '0684696081', NULL, 'KKOO', '2026-11-21 13:39:38', '2026-11-21 13:39:38'),
(3, 'ZIADA /BIBI', '0765830962', NULL, 'KKOO', '2026-11-21 13:40:57', '2026-11-21 13:40:57'),
(4, 'SHEM', '0779526033', NULL, 'DUBAI', '2026-11-21 13:42:03', '2026-11-21 13:42:03'),
(5, 'HALIMA', '0794395565', NULL, 'CHINA', '2026-11-21 13:43:03', '2026-11-21 13:43:03'),
(6, 'HALIMA', '0794395565', NULL, 'CHINA', '2026-11-21 13:43:04', '2026-11-21 13:43:04');

-- --------------------------------------------------------

--
-- Table structure for table `supplier_products`
--

CREATE TABLE `supplier_products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `supplier_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `supplier_price` decimal(15,2) NOT NULL DEFAULT 0.00,
  `assigned_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `supplier_products`
--

INSERT INTO `supplier_products` (`id`, `supplier_id`, `product_id`, `supplier_price`, `assigned_by`, `created_at`, `updated_at`) VALUES
(1, 1, 44376, 2000.00, 11, '2026-11-21 14:01:45', '2026-11-21 14:01:45'),
(2, 2, 44607, 33000.00, 11, '2026-11-23 12:46:16', '2026-11-23 12:46:16'),
(3, 2, 44608, 13000.00, 11, '2026-11-23 12:46:16', '2026-11-23 12:46:16'),
(4, 2, 44609, 7000.00, 11, '2026-11-23 12:46:16', '2026-11-23 12:46:16'),
(5, 2, 44610, 20000.00, 11, '2026-11-23 12:46:16', '2026-11-23 12:46:16'),
(6, 2, 44611, 15000.00, 11, '2026-11-23 14:37:46', '2026-11-23 14:37:46'),
(7, 2, 44612, 18000.00, 11, '2026-11-23 14:37:46', '2026-11-23 14:37:46'),
(8, 2, 44613, 25000.00, 11, '2026-11-23 14:37:46', '2026-11-23 14:37:46'),
(9, 2, 44614, 7000.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(10, 2, 44615, 11000.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(11, 2, 44616, 5500.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(12, 2, 44617, 8500.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(13, 2, 44618, 50000.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(14, 2, 44619, 13000.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(15, 2, 44620, 11000.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(16, 2, 44621, 8500.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(17, 2, 44622, 18000.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(18, 2, 44623, 10000.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(19, 2, 44624, 13000.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(20, 2, 44625, 13000.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(21, 2, 44626, 6000.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(22, 2, 44627, 6000.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(23, 2, 44628, 2500.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(24, 2, 44629, 2500.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(25, 2, 44630, 3000.00, 11, '2026-11-23 14:37:47', '2026-11-23 14:37:47'),
(26, 2, 44533, 2500.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(27, 2, 44055, 2250.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(28, 2, 44632, 15000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(29, 2, 44633, 15000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(30, 2, 44634, 15000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(31, 2, 44635, 15000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(32, 2, 44636, 15000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(33, 2, 44029, 8500.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(34, 2, 44028, 8500.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(35, 2, 44637, 8500.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(36, 2, 44638, 12000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(37, 2, 44343, 6500.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(38, 2, 44639, 6500.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(39, 2, 44340, 7000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(40, 2, 44591, 3500.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(41, 2, 44640, 3500.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(42, 2, 44641, 8500.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(43, 2, 44642, 3500.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(44, 2, 44335, 5750.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(45, 2, 44643, 3500.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(46, 2, 44644, 3250.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(47, 2, 44645, 8000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(48, 2, 44646, 9000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(49, 2, 44080, 8000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(50, 2, 44312, 8000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(51, 2, 44647, 10000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(52, 2, 44648, 10000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(53, 2, 44649, 75000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(54, 2, 44650, 32000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(55, 2, 44651, 22000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(56, 2, 44652, 25000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(57, 2, 44653, 30000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(58, 2, 43984, 30000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(59, 2, 44654, 30000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(60, 2, 44655, 30000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(61, 2, 44656, 4000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(62, 2, 44657, 23000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(63, 2, 44658, 20000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(64, 2, 44659, 25000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(65, 2, 44660, 25000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(66, 2, 44661, 25000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(67, 2, 44662, 45000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(68, 2, 44663, 15000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(69, 2, 44664, 25000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(70, 2, 44039, 8000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(71, 2, 44665, 8000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(72, 2, 44666, 8000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(73, 2, 44578, 6000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(74, 2, 44667, 15000.00, 11, '2026-11-25 15:13:03', '2026-11-25 15:13:03'),
(75, 2, 44668, 17500.00, 11, '2026-11-25 15:31:37', '2026-11-25 15:31:37'),
(76, 2, 44669, 15000.00, 11, '2026-11-25 15:31:37', '2026-11-25 15:31:37'),
(77, 2, 44670, 17500.00, 11, '2026-11-25 15:31:37', '2026-11-25 15:31:37'),
(78, 2, 44671, 15500.00, 11, '2026-11-25 15:31:37', '2026-11-25 15:31:37'),
(79, 2, 44672, 15000.00, 11, '2026-11-25 15:31:37', '2026-11-25 15:31:37'),
(80, 2, 44673, 8000.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(81, 2, 44674, 8000.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(82, 2, 44675, 8000.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(83, 2, 44676, 3000.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(84, 2, 44677, 3000.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(85, 2, 44678, 6000.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(86, 2, 44679, 8000.00, 11, '2026-11-27 16:01:52', '2026-12-03 15:00:51'),
(87, 2, 44680, 13000.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(88, 2, 44681, 10000.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(89, 2, 44682, 10000.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(90, 2, 44683, 10000.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(91, 2, 44684, 22500.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(92, 2, 44685, 4500.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(93, 2, 44686, 4500.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(94, 2, 44687, 4500.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(95, 2, 44688, 5500.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(96, 2, 44689, 4000.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(97, 2, 44690, 6000.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(98, 2, 44691, 4500.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(99, 2, 44692, 700.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(100, 2, 44693, 700.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(101, 2, 44694, 3000.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(102, 2, 44695, 6000.00, 11, '2026-11-27 16:01:52', '2026-11-27 16:01:52'),
(103, 5, 44696, 700.00, 11, '2026-12-01 15:26:51', '2026-12-01 15:26:51'),
(104, 5, 44697, 1500.00, 11, '2026-12-01 15:26:51', '2026-12-01 15:26:51'),
(105, 5, 44698, 500.00, 11, '2026-12-01 15:26:51', '2026-12-01 15:26:51'),
(106, 5, 44699, 2700.00, 11, '2026-12-01 15:26:51', '2026-12-01 15:26:51'),
(107, 5, 44700, 2700.00, 11, '2026-12-01 15:26:51', '2026-12-01 15:26:51'),
(108, 5, 44701, 800.00, 11, '2026-12-01 15:26:51', '2026-12-01 15:26:51'),
(109, 2, 44702, 3000.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(110, 2, 44052, 4000.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(111, 2, 44703, 700.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(112, 2, 44704, 18000.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(113, 2, 44705, 5000.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(114, 2, 44706, 3500.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(115, 2, 44707, 11500.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(116, 2, 44708, 4700.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(117, 2, 44709, 500.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(118, 2, 44710, 2000.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(119, 2, 44711, 708.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(120, 2, 44712, 17500.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(121, 2, 44713, 750.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(122, 2, 44714, 800.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(123, 2, 44715, 1500.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(124, 2, 44716, 1500.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(125, 2, 44717, 500.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(126, 2, 44718, 200.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(127, 2, 44281, 4500.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(128, 2, 44719, 1500.00, 11, '2026-12-03 15:00:51', '2026-12-03 15:00:51'),
(129, 2, 44548, 22400.00, 11, '2026-12-03 15:05:08', '2026-12-03 15:05:08');

-- --------------------------------------------------------

--
-- Table structure for table `teams`
--

CREATE TABLE `teams` (
  `team_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `desigenation` varchar(255) NOT NULL,
  `team_image` varchar(255) NOT NULL,
  `fb_url` varchar(255) NOT NULL,
  `twitter_url` varchar(255) NOT NULL,
  `googleplus_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `total_bill` decimal(18,2) NOT NULL,
  `payment_mode` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `delivery_mode` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `discount_value` decimal(8,2) DEFAULT NULL,
  `discount` decimal(18,2) DEFAULT NULL,
  `tax_percentage` varchar(255) DEFAULT NULL,
  `gst_tax` decimal(18,2) DEFAULT NULL,
  `shipping_value` decimal(8,2) DEFAULT NULL,
  `shipping` decimal(18,2) DEFAULT NULL,
  `due` decimal(18,2) DEFAULT NULL,
  `amount_change` decimal(10,2) DEFAULT NULL,
  `total_payable` decimal(18,2) DEFAULT NULL,
  `sub_total` decimal(18,2) DEFAULT NULL,
  `transaction_id` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `sold_by` bigint(20) UNSIGNED NOT NULL,
  `supplied_by` bigint(20) UNSIGNED DEFAULT NULL,
  `sold_to` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `sync_status` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `units`
--

CREATE TABLE `units` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `short_name` varchar(255) NOT NULL,
  `allow_decimal` tinyint(1) NOT NULL DEFAULT 0,
  `base_unit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `multiplier` int(10) UNSIGNED DEFAULT NULL,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `admin_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `units`
--

INSERT INTO `units` (`id`, `name`, `short_name`, `allow_decimal`, `base_unit_id`, `multiplier`, `shop_id`, `admin_id`, `created_at`, `updated_at`, `deleted_at`) VALUES
(833, 'piece', 'piece', 0, NULL, NULL, 4, 11, '2026-11-05 13:11:46', '2026-11-05 13:11:46', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `middle_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `username` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `verified` tinyint(1) NOT NULL DEFAULT 0,
  `verified_at` timestamp NULL DEFAULT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `wages` decimal(12,2) DEFAULT NULL,
  `legacy_staff_id` bigint(20) UNSIGNED DEFAULT NULL,
  `super_user` tinyint(1) NOT NULL DEFAULT 0,
  `all_shops` tinyint(1) NOT NULL DEFAULT 0,
  `user_type` varchar(255) NOT NULL DEFAULT 'Retailer',
  `login_trials` int(11) NOT NULL DEFAULT 0,
  `password_reset` tinyint(1) NOT NULL DEFAULT 0,
  `code` varchar(255) DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `admin_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sync_status` tinyint(4) NOT NULL DEFAULT 0,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `middle_name`, `last_name`, `name`, `profile_image`, `email`, `username`, `phone`, `password`, `remember_token`, `verified`, `verified_at`, `role_id`, `shop_id`, `wages`, `legacy_staff_id`, `super_user`, `all_shops`, `user_type`, `login_trials`, `password_reset`, `code`, `expires_at`, `admin_id`, `sync_status`, `deleted_at`, `created_at`, `updated_at`) VALUES
(4, 'shadrack', 'musa', 'leonard', 'shadrack leonard', NULL, 'shadrackmussa97@gmail.com', 'shadrackmussa97@gmail.com', '0767983236', '$2y$12$ChAGrDLJm4BxVQH29WTgWuzHvw5hsmv73.QmMezVbd/u7lEEsGQNe', NULL, 1, '2026-09-08 06:58:19', 1, NULL, NULL, NULL, 1, 1, 'Retailer', 0, 0, '897885', '2026-09-08 04:28:11', NULL, 0, NULL, '2026-09-08 03:58:11', '2026-11-20 12:47:04'),
(5, 'shadrack', 'musa', 'leonard', 'shadrack leonard', NULL, 'shadrackmussa@gmail.com', 'shadrackmussa@gmail.com', '0767983237', '$2y$10$L7cVm4Mj1fsnkZhW81jPOe5IxCWkNUnn4Sak0z47BHd3NjLbZYZiO', NULL, 1, '2026-09-16 02:46:18', 1, NULL, NULL, NULL, 0, 1, 'Retailer', 0, 0, '713371', '2026-09-16 03:15:39', NULL, 0, NULL, '2026-09-16 02:45:39', '2026-09-16 02:46:18'),
(6, 'shalemu', 'musa', 'leonard', 'shalemu leonard', NULL, 'shadrackmussa7@gmail.com', 'shadrackmussa7@gmail.com', '0767983238', '$2y$10$mX09ZscahUidwMtvnzVzhusxkHzLUHk5GmpcGMT02dqgnImfsUgtG', NULL, 1, '2026-09-16 05:05:47', 3, NULL, NULL, NULL, 0, 1, 'Retailer', 0, 0, '605810', '2026-09-16 05:35:20', NULL, 0, NULL, '2026-09-16 05:05:20', '2026-09-16 05:05:47'),
(11, 'Pendo', NULL, 'Munisi', 'Pendo Munisi', NULL, 'pendomunisi08@gmail.com', 'pendomunisi08@gmail.com', '0712540305', '$2y$12$twckdVT84ZwqZG/fmqGTF.xiT/0Uo4fOm3aCySjVBnH8Mz5d2BBlW', NULL, 1, '2026-11-05 12:15:59', 1, NULL, NULL, NULL, 0, 1, 'Retailer', 0, 0, '644069', '2026-11-05 12:45:45', NULL, 0, NULL, '2026-11-05 12:15:45', '2026-11-21 10:40:24'),
(12, 'GLORY', NULL, 'ALOICE', 'GLORY ALOICE', NULL, NULL, '0753790790', '0753790790', '$2y$12$BgfoyzAuovflZPE3CREveucHavZWPu7Fl/qN.3w0eRV.eUSs.uIo.', NULL, 1, NULL, 3, 4, 0.00, 4, 0, 0, 'staff', 0, 0, NULL, NULL, NULL, 0, NULL, '2026-11-05 13:33:06', '2026-11-20 12:41:18'),
(13, 'NEEMA', NULL, 'YUSUPHU', 'NEEMA YUSUPHU', NULL, NULL, '0761659255', '0761659255', '$2y$12$m8RCs0LtrWy0/rkvPJaBDuxs8sFeH9xY6WqkSkEBVuO2nqHvy.23m', NULL, 1, NULL, 3, 4, 0.00, NULL, 0, 0, 'staff', 0, 0, NULL, NULL, NULL, 0, NULL, '2026-12-01 11:31:00', '2026-12-07 12:10:26'),
(14, 'Emmy', NULL, 'Ndemkama', 'Emmy Ndemkama', NULL, NULL, '0759460460', '0759460460', '$2y$12$RyZB6S3kTqphhu1lo2lqZuuztwAdrYh.KsfE74L9V8oCTdxrsTKyS', NULL, 1, NULL, 6, 4, 0.00, NULL, 0, 0, 'staff', 0, 0, NULL, NULL, NULL, 0, NULL, '2026-12-07 13:16:28', '2026-12-08 05:42:10');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attributes`
--
ALTER TABLE `attributes`
  ADD PRIMARY KEY (`attribute_id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`blog_id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `brands_name_unique` (`name`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_user_id_foreign` (`user_id`),
  ADD KEY `carts_product_id_foreign` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `credit_payments`
--
ALTER TABLE `credit_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `credit_payments_purchase_invoice_id_foreign` (`purchase_invoice_id`),
  ADD KEY `credit_payments_supplier_id_foreign` (`supplier_id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `customers_email_unique` (`email`),
  ADD UNIQUE KEY `customers_client_reference_unique` (`client_reference`),
  ADD KEY `customers_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `distributions`
--
ALTER TABLE `distributions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `distributions_store_id_foreign` (`store_id`),
  ADD KEY `distributions_issued_by_foreign` (`issued_by`),
  ADD KEY `distributions_settled_by_foreign` (`settled_by`),
  ADD KEY `distributions_sale_id_foreign` (`sale_id`),
  ADD KEY `distributions_staff_id_foreign` (`staff_id`);

--
-- Indexes for table `distribution_items`
--
ALTER TABLE `distribution_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `distribution_items_distribution_id_foreign` (`distribution_id`);

--
-- Indexes for table `distribution_payments`
--
ALTER TABLE `distribution_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `distribution_payments_distribution_id_foreign` (`distribution_id`),
  ADD KEY `distribution_payments_received_by_foreign` (`received_by`);

--
-- Indexes for table `eventcities`
--
ALTER TABLE `eventcities`
  ADD PRIMARY KEY (`event_city_id`);

--
-- Indexes for table `eventdates`
--
ALTER TABLE `eventdates`
  ADD PRIMARY KEY (`event_date_id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`event_id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `expenses_client_reference_unique` (`client_reference`),
  ADD KEY `expenses_shop_id_foreign` (`shop_id`),
  ADD KEY `expenses_user_id_foreign` (`user_id`),
  ADD KEY `expenses_staff_id_foreign` (`staff_id`),
  ADD KEY `expenses_created_by_id_created_by_type_index` (`created_by_id`,`created_by_type`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`),
  ADD KEY `feedback_staff_id_foreign` (`staff_id`),
  ADD KEY `feedback_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `financial_years`
--
ALTER TABLE `financial_years`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `financial_years_name_unique` (`name`),
  ADD KEY `financial_years_is_current_index` (`is_current`);

--
-- Indexes for table `fixed_expenses`
--
ALTER TABLE `fixed_expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fixed_expenses_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_staff_id_foreign` (`staff_id`),
  ADD KEY `orders_shop_id_foreign` (`shop_id`),
  ADD KEY `orders_reviewed_by_foreign` (`reviewed_by`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`page_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_methods_name_unique` (`name`),
  ADD KEY `payment_methods_category_index` (`category`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `productassociates`
--
ALTER TABLE `productassociates`
  ADD PRIMARY KEY (`associates_id`);

--
-- Indexes for table `productimages`
--
ALTER TABLE `productimages`
  ADD PRIMARY KEY (`product_image_id`);

--
-- Indexes for table `productprices`
--
ALTER TABLE `productprices`
  ADD PRIMARY KEY (`product_price_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_trash`
--
ALTER TABLE `product_trash`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchases_product_id_foreign` (`product_id`),
  ADD KEY `purchases_shop_id_foreign` (`shop_id`),
  ADD KEY `purchases_supplier_id_foreign` (`supplier_id`);

--
-- Indexes for table `purchase_invoices`
--
ALTER TABLE `purchase_invoices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_invoices_shop_id_foreign` (`shop_id`),
  ADD KEY `purchase_invoices_supplier_id_foreign` (`supplier_id`),
  ADD KEY `purchase_invoices_status_index` (`status`);

--
-- Indexes for table `purchase_items`
--
ALTER TABLE `purchase_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_items_purchase_invoice_id_foreign` (`purchase_invoice_id`),
  ADD KEY `purchase_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `purchase_returns_shop_id_foreign` (`shop_id`),
  ADD KEY `purchase_returns_purchase_item_id_foreign` (`purchase_item_id`),
  ADD KEY `purchase_returns_product_id_foreign` (`product_id`),
  ADD KEY `purchase_returns_processed_by_foreign` (`processed_by`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_unique` (`name`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role_permissions_role_id_permission_unique` (`role_id`,`permission`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `sales_client_reference_unique` (`client_reference`),
  ADD KEY `sales_customer_id_foreign` (`customer_id`),
  ADD KEY `sales_staff_id_foreign` (`staff_id`),
  ADD KEY `sales_shop_id_foreign` (`shop_id`),
  ADD KEY `sales_admin_id_foreign` (`admin_id`),
  ADD KEY `sales_payment_method_id_foreign` (`payment_method_id`),
  ADD KEY `sales_distribution_id_foreign` (`distribution_id`);

--
-- Indexes for table `sale_items`
--
ALTER TABLE `sale_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_items_sale_id_foreign` (`sale_id`),
  ADD KEY `sale_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `sale_returns`
--
ALTER TABLE `sale_returns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sale_returns_shop_id_foreign` (`shop_id`),
  ADD KEY `sale_returns_product_id_foreign` (`product_id`),
  ADD KEY `sale_returns_staff_id_foreign` (`staff_id`),
  ADD KEY `sale_returns_sale_id_foreign` (`sale_id`),
  ADD KEY `sale_returns_processed_by_foreign` (`processed_by`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_key_unique` (`key`);

--
-- Indexes for table `shops`
--
ALTER TABLE `shops`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shops_admin_id_foreign` (`admin_id`),
  ADD KEY `shops_user_id_foreign` (`user_id`);

--
-- Indexes for table `shop_user`
--
ALTER TABLE `shop_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `shop_user_user_id_shop_id_unique` (`user_id`,`shop_id`),
  ADD KEY `shop_user_shop_id_foreign` (`shop_id`);

--
-- Indexes for table `sms_logs`
--
ALTER TABLE `sms_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sms_logs_sent_by_foreign` (`sent_by`),
  ADD KEY `sms_logs_batch_index` (`batch`);

--
-- Indexes for table `staff_legacy`
--
ALTER TABLE `staff_legacy`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `staff_phone_unique` (`phone`),
  ADD KEY `staff_shop_id_foreign` (`shop_id`),
  ADD KEY `staff_role_id_foreign` (`role_id`);

--
-- Indexes for table `stock_transfers`
--
ALTER TABLE `stock_transfers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stock_transfers_from_shop_id_foreign` (`from_shop_id`),
  ADD KEY `stock_transfers_to_shop_id_foreign` (`to_shop_id`),
  ADD KEY `stock_transfers_transferred_by_foreign` (`transferred_by`);

--
-- Indexes for table `stock_transfer_items`
--
ALTER TABLE `stock_transfer_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stock_transfer_items_stock_transfer_id_foreign` (`stock_transfer_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `supplier_products`
--
ALTER TABLE `supplier_products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `supplier_products_supplier_id_product_id_unique` (`supplier_id`,`product_id`),
  ADD KEY `supplier_products_product_id_foreign` (`product_id`),
  ADD KEY `supplier_products_assigned_by_foreign` (`assigned_by`);

--
-- Indexes for table `teams`
--
ALTER TABLE `teams`
  ADD PRIMARY KEY (`team_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_sold_by_foreign` (`sold_by`),
  ADD KEY `transactions_supplied_by_foreign` (`supplied_by`),
  ADD KEY `transactions_sold_to_foreign` (`sold_to`);

--
-- Indexes for table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`),
  ADD KEY `units_base_unit_id_foreign` (`base_unit_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD UNIQUE KEY `users_phone_user_type_unique` (`phone`,`user_type`),
  ADD UNIQUE KEY `users_email_user_type_unique` (`email`,`user_type`),
  ADD UNIQUE KEY `users_legacy_staff_id_unique` (`legacy_staff_id`),
  ADD KEY `users_shop_id_foreign` (`shop_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attributes`
--
ALTER TABLE `attributes`
  MODIFY `attribute_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `blog_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=313;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `credit_payments`
--
ALTER TABLE `credit_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `distributions`
--
ALTER TABLE `distributions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `distribution_items`
--
ALTER TABLE `distribution_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `distribution_payments`
--
ALTER TABLE `distribution_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `eventcities`
--
ALTER TABLE `eventcities`
  MODIFY `event_city_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `eventdates`
--
ALTER TABLE `eventdates`
  MODIFY `event_date_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `event_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `financial_years`
--
ALTER TABLE `financial_years`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `fixed_expenses`
--
ALTER TABLE `fixed_expenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `page_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payment_methods`
--
ALTER TABLE `payment_methods`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `productassociates`
--
ALTER TABLE `productassociates`
  MODIFY `associates_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `productimages`
--
ALTER TABLE `productimages`
  MODIFY `product_image_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `productprices`
--
ALTER TABLE `productprices`
  MODIFY `product_price_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44784;

--
-- AUTO_INCREMENT for table `product_categories`
--
ALTER TABLE `product_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=192;

--
-- AUTO_INCREMENT for table `product_trash`
--
ALTER TABLE `product_trash`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchase_invoices`
--
ALTER TABLE `purchase_invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `purchase_items`
--
ALTER TABLE `purchase_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=136;

--
-- AUTO_INCREMENT for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `role_permissions`
--
ALTER TABLE `role_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=222;

--
-- AUTO_INCREMENT for table `sale_items`
--
ALTER TABLE `sale_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=438;

--
-- AUTO_INCREMENT for table `sale_returns`
--
ALTER TABLE `sale_returns`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `shops`
--
ALTER TABLE `shops`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `shop_user`
--
ALTER TABLE `shop_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sms_logs`
--
ALTER TABLE `sms_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff_legacy`
--
ALTER TABLE `staff_legacy`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `stock_transfers`
--
ALTER TABLE `stock_transfers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stock_transfer_items`
--
ALTER TABLE `stock_transfer_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `supplier_products`
--
ALTER TABLE `supplier_products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=130;

--
-- AUTO_INCREMENT for table `teams`
--
ALTER TABLE `teams`
  MODIFY `team_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=834;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `credit_payments`
--
ALTER TABLE `credit_payments`
  ADD CONSTRAINT `credit_payments_purchase_invoice_id_foreign` FOREIGN KEY (`purchase_invoice_id`) REFERENCES `purchase_invoices` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `credit_payments_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `customers_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `distributions`
--
ALTER TABLE `distributions`
  ADD CONSTRAINT `distributions_issued_by_foreign` FOREIGN KEY (`issued_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `distributions_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `distributions_settled_by_foreign` FOREIGN KEY (`settled_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `distributions_staff_id_foreign` FOREIGN KEY (`staff_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `distributions_store_id_foreign` FOREIGN KEY (`store_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `distribution_items`
--
ALTER TABLE `distribution_items`
  ADD CONSTRAINT `distribution_items_distribution_id_foreign` FOREIGN KEY (`distribution_id`) REFERENCES `distributions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `distribution_payments`
--
ALTER TABLE `distribution_payments`
  ADD CONSTRAINT `distribution_payments_distribution_id_foreign` FOREIGN KEY (`distribution_id`) REFERENCES `distributions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `distribution_payments_received_by_foreign` FOREIGN KEY (`received_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expenses_staff_id_foreign` FOREIGN KEY (`staff_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `expenses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `feedback_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `feedback_staff_id_foreign` FOREIGN KEY (`staff_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `fixed_expenses`
--
ALTER TABLE `fixed_expenses`
  ADD CONSTRAINT `fixed_expenses_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_staff_id_foreign` FOREIGN KEY (`staff_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchases`
--
ALTER TABLE `purchases`
  ADD CONSTRAINT `purchases_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchases_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchases_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_invoices`
--
ALTER TABLE `purchase_invoices`
  ADD CONSTRAINT `purchase_invoices_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_invoices_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_items`
--
ALTER TABLE `purchase_items`
  ADD CONSTRAINT `purchase_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_items_purchase_invoice_id_foreign` FOREIGN KEY (`purchase_invoice_id`) REFERENCES `purchase_invoices` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_returns`
--
ALTER TABLE `purchase_returns`
  ADD CONSTRAINT `purchase_returns_processed_by_foreign` FOREIGN KEY (`processed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchase_returns_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_returns_purchase_item_id_foreign` FOREIGN KEY (`purchase_item_id`) REFERENCES `purchase_items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `purchase_returns_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `role_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `sales_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sales_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sales_distribution_id_foreign` FOREIGN KEY (`distribution_id`) REFERENCES `distributions` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sales_payment_method_id_foreign` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sales_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sales_staff_id_foreign` FOREIGN KEY (`staff_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `sale_items`
--
ALTER TABLE `sale_items`
  ADD CONSTRAINT `sale_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_items_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sale_returns`
--
ALTER TABLE `sale_returns`
  ADD CONSTRAINT `sale_returns_processed_by_foreign` FOREIGN KEY (`processed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sale_returns_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_returns_sale_id_foreign` FOREIGN KEY (`sale_id`) REFERENCES `sale_items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_returns_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sale_returns_staff_id_foreign` FOREIGN KEY (`staff_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `shops`
--
ALTER TABLE `shops`
  ADD CONSTRAINT `shops_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `shops_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `shop_user`
--
ALTER TABLE `shop_user`
  ADD CONSTRAINT `shop_user_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `shop_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sms_logs`
--
ALTER TABLE `sms_logs`
  ADD CONSTRAINT `sms_logs_sent_by_foreign` FOREIGN KEY (`sent_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `staff_legacy`
--
ALTER TABLE `staff_legacy`
  ADD CONSTRAINT `staff_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `staff_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `stock_transfers`
--
ALTER TABLE `stock_transfers`
  ADD CONSTRAINT `stock_transfers_from_shop_id_foreign` FOREIGN KEY (`from_shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `stock_transfers_to_shop_id_foreign` FOREIGN KEY (`to_shop_id`) REFERENCES `shops` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `stock_transfers_transferred_by_foreign` FOREIGN KEY (`transferred_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `stock_transfer_items`
--
ALTER TABLE `stock_transfer_items`
  ADD CONSTRAINT `stock_transfer_items_stock_transfer_id_foreign` FOREIGN KEY (`stock_transfer_id`) REFERENCES `stock_transfers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `supplier_products`
--
ALTER TABLE `supplier_products`
  ADD CONSTRAINT `supplier_products_assigned_by_foreign` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `supplier_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `supplier_products_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_sold_by_foreign` FOREIGN KEY (`sold_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_sold_to_foreign` FOREIGN KEY (`sold_to`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `transactions_supplied_by_foreign` FOREIGN KEY (`supplied_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `units`
--
ALTER TABLE `units`
  ADD CONSTRAINT `units_base_unit_id_foreign` FOREIGN KEY (`base_unit_id`) REFERENCES `units` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
