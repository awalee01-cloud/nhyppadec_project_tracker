-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 05, 2026 at 07:25 PM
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
-- Database: `project_tracker`
--

-- --------------------------------------------------------

--
-- Table structure for table `active_timers`
--

CREATE TABLE `active_timers` (
  `id` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `start_time` datetime NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(50) NOT NULL,
  `entity_type` varchar(50) DEFAULT NULL,
  `entity_id` int(11) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `entity_type`, `entity_id`, `details`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, NULL, 'login_failed', 'user', NULL, 'Email: admin@cpt.gov.ng', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-04 21:45:53'),
(2, NULL, 'login_failed', 'user', NULL, 'Email: admin@cpt.gov.ng', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-04 21:51:14'),
(3, NULL, 'login_failed', 'user', NULL, 'Email: admin@projecttracker.gov', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-04 21:55:12'),
(4, NULL, 'login_failed', 'user', NULL, 'Email: admin@projecttracker.gov', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-04 21:55:25'),
(5, NULL, 'login_failed', 'user', NULL, 'Email: admin@projecttracker.gov', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-04 21:55:34'),
(6, NULL, 'login_failed', 'user', NULL, 'Email: admin@projecttracker.gov', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-04 21:55:44'),
(7, NULL, 'login_failed', 'user', NULL, 'Email: admin@projecttracker.gov', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-04 21:55:53'),
(8, NULL, 'login_failed', 'user', NULL, 'Email: dmin@projecttracker.com', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-04 22:07:08'),
(9, 1, 'login_success', NULL, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-04 22:07:22'),
(10, NULL, 'login_failed', 'user', NULL, 'Email: fieldofficer@projecttracker.com', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-05 18:15:47'),
(11, 1, 'login_success', NULL, NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', '2026-03-05 18:16:12');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `comment` text NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contractors`
--

CREATE TABLE `contractors` (
  `id` int(11) NOT NULL,
  `company_name` varchar(200) NOT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `specialization` varchar(200) DEFAULT NULL,
  `profile_image` varchar(500) DEFAULT NULL,
  `rating` decimal(3,2) DEFAULT 0.00,
  `status` enum('active','inactive','blacklisted') DEFAULT 'active',
  `notes` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contractors`
--

INSERT INTO `contractors` (`id`, `company_name`, `contact_person`, `email`, `phone`, `address`, `specialization`, `profile_image`, `rating`, `status`, `notes`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'XYZ COMPANY NIGERIA LTD', 'AHMAD SAIFULLAHI TIJJANI', 'xyz@projecttracker.com', '08062833581', 'Abuja Nigeria', 'Roads and Water Supply', NULL, 0.00, 'active', 'Top best construction company', 1, '2026-03-05 00:09:58', '2026-03-05 00:09:58');

-- --------------------------------------------------------

--
-- Table structure for table `contractor_documents`
--

CREATE TABLE `contractor_documents` (
  `id` int(11) NOT NULL,
  `contractor_id` int(11) NOT NULL,
  `document_type` varchar(100) NOT NULL,
  `document_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_size` int(11) DEFAULT 0,
  `mime_type` varchar(100) DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `uploaded_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contractor_documents`
--

INSERT INTO `contractor_documents` (`id`, `contractor_id`, `document_type`, `document_name`, `file_path`, `file_size`, `mime_type`, `expiry_date`, `uploaded_by`, `created_at`) VALUES
(1, 1, 'company_registration', 'Company Registration', 'uploads/contractors/documents/doc_1_1772698860_0df313ec.jpg', 20430, 'image/jpeg', '0000-00-00', 1, '2026-03-05 09:21:00'),
(2, 1, 'company_registration', 'Company Registration', 'uploads/contractors/documents/doc_1_1772734183_a0e754e3.jpg', 44087, 'image/jpeg', '0000-00-00', 1, '2026-03-05 19:09:43'),
(3, 1, 'tax_clearance', 'Tax Clearance', 'uploads/contractors/documents/doc_1_1772734201_0774c3e6.jpg', 33819, 'image/jpeg', '0000-00-00', 1, '2026-03-05 19:10:01');

-- --------------------------------------------------------

--
-- Table structure for table `contractor_ratings`
--

CREATE TABLE `contractor_ratings` (
  `id` int(11) NOT NULL,
  `contractor_name` varchar(200) NOT NULL,
  `project_id` int(11) NOT NULL,
  `rating` decimal(3,2) NOT NULL,
  `quality_score` decimal(5,2) DEFAULT NULL,
  `timeliness_score` decimal(5,2) DEFAULT NULL,
  `budget_adherence_score` decimal(5,2) DEFAULT NULL,
  `feedback` text DEFAULT NULL,
  `rated_by` int(11) DEFAULT NULL,
  `rated_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

CREATE TABLE `documents` (
  `id` int(11) NOT NULL,
  `folder_id` int(11) DEFAULT NULL,
  `project_id` int(11) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_size` bigint(20) DEFAULT 0,
  `mime_type` varchar(100) DEFAULT NULL,
  `version` int(11) DEFAULT 1,
  `is_latest` tinyint(1) DEFAULT 1,
  `uploaded_by` int(11) DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_folders`
--

CREATE TABLE `document_folders` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `project_id` int(11) DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `document_versions`
--

CREATE TABLE `document_versions` (
  `id` int(11) NOT NULL,
  `document_id` int(11) NOT NULL,
  `version` int(11) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_size` bigint(20) DEFAULT 0,
  `uploaded_by` int(11) DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `geopolitical_zones`
--

CREATE TABLE `geopolitical_zones` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `geopolitical_zones`
--

INSERT INTO `geopolitical_zones` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'North Central', 'North Central Zone', '2026-03-05 09:15:18'),
(2, 'North East', 'North East Zone', '2026-03-05 09:15:19'),
(3, 'North West', 'North West Zone', '2026-03-05 09:15:19');

-- --------------------------------------------------------

--
-- Table structure for table `local_governments`
--

CREATE TABLE `local_governments` (
  `id` int(11) NOT NULL,
  `state_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `local_governments`
--

INSERT INTO `local_governments` (`id`, `state_id`, `name`, `created_at`) VALUES
(1, 1, 'Apa', '2026-03-05 09:15:19'),
(2, 1, 'Ado', '2026-03-05 09:15:19'),
(3, 1, 'Agatu', '2026-03-05 09:15:21'),
(4, 1, 'Buruku', '2026-03-05 09:15:21'),
(5, 1, 'Gboko', '2026-03-05 09:15:22'),
(6, 1, 'Guma', '2026-03-05 09:15:22'),
(7, 1, 'Gwer East', '2026-03-05 09:15:22'),
(8, 1, 'Gwer West', '2026-03-05 09:15:22'),
(9, 1, 'Katsina-Ala', '2026-03-05 09:15:22'),
(10, 1, 'Konshisha', '2026-03-05 09:15:22'),
(11, 1, 'Kwande', '2026-03-05 09:15:23'),
(12, 1, 'Logo', '2026-03-05 09:15:23'),
(13, 1, 'Makurdi', '2026-03-05 09:15:23'),
(14, 1, 'Obi', '2026-03-05 09:15:23'),
(15, 1, 'Ogbadibo', '2026-03-05 09:15:23'),
(16, 1, 'Oju', '2026-03-05 09:15:23'),
(17, 1, 'Okpokwu', '2026-03-05 09:15:24'),
(18, 1, 'Otukpo', '2026-03-05 09:15:24'),
(19, 1, 'Tarka', '2026-03-05 09:15:24'),
(20, 1, 'Ukum', '2026-03-05 09:15:24'),
(21, 1, 'Ushongo', '2026-03-05 09:15:24'),
(22, 1, 'Vandeikya', '2026-03-05 09:15:24'),
(23, 2, 'Adavi', '2026-03-05 09:15:25'),
(24, 2, 'Ajaokuta', '2026-03-05 09:15:25'),
(25, 2, 'Ankpa', '2026-03-05 09:15:25'),
(26, 2, 'Bassa', '2026-03-05 09:15:27'),
(27, 2, 'Dekina', '2026-03-05 09:15:27'),
(28, 2, 'Ibaji', '2026-03-05 09:15:27'),
(29, 2, 'Idah', '2026-03-05 09:15:27'),
(30, 2, 'Igalamela-Odolu', '2026-03-05 09:15:27'),
(31, 2, 'Ijumu', '2026-03-05 09:15:28'),
(32, 2, 'Kabba/Bunu', '2026-03-05 09:15:28'),
(33, 2, 'Lokoja', '2026-03-05 09:15:28'),
(34, 2, 'Mopa Muro', '2026-03-05 09:15:28'),
(35, 2, 'Ofu', '2026-03-05 09:15:28'),
(36, 2, 'Ogori/Magongo', '2026-03-05 09:15:29'),
(37, 2, 'Okehi', '2026-03-05 09:15:29'),
(38, 2, 'Okene', '2026-03-05 09:15:29'),
(39, 2, 'Olamaboro', '2026-03-05 09:15:29'),
(40, 2, 'Omala', '2026-03-05 09:15:29'),
(41, 2, 'Yagba East', '2026-03-05 09:15:29'),
(42, 2, 'Yagba West', '2026-03-05 09:15:29'),
(43, 3, 'Asa', '2026-03-05 09:15:30'),
(44, 3, 'Baruten', '2026-03-05 09:15:30'),
(45, 3, 'Edu', '2026-03-05 09:15:30'),
(46, 3, 'Ekiti', '2026-03-05 09:15:30'),
(47, 3, 'Ifelodun', '2026-03-05 09:15:30'),
(48, 3, 'Ilorin East', '2026-03-05 09:15:31'),
(49, 3, 'Ilorin South', '2026-03-05 09:15:31'),
(50, 3, 'Ilorin West', '2026-03-05 09:15:31'),
(51, 3, 'Irepodun', '2026-03-05 09:15:32'),
(52, 3, 'Isin', '2026-03-05 09:15:32'),
(53, 3, 'Kaiama', '2026-03-05 09:15:32'),
(54, 3, 'Moro', '2026-03-05 09:15:32'),
(55, 3, 'Offa', '2026-03-05 09:15:32'),
(56, 3, 'Oke Ero', '2026-03-05 09:15:32'),
(57, 3, 'Oyun', '2026-03-05 09:15:32'),
(58, 3, 'Pategi', '2026-03-05 09:15:33'),
(59, 4, 'Awe', '2026-03-05 09:15:33'),
(60, 4, 'Doma', '2026-03-05 09:15:33'),
(61, 4, 'Karu', '2026-03-05 09:15:33'),
(62, 4, 'Keana', '2026-03-05 09:15:34'),
(63, 4, 'Keffi', '2026-03-05 09:15:34'),
(64, 4, 'Kokona', '2026-03-05 09:15:34'),
(65, 4, 'Lafia', '2026-03-05 09:15:34'),
(66, 4, 'Nasarawa', '2026-03-05 09:15:34'),
(67, 4, 'Nasarawa Egon', '2026-03-05 09:15:35'),
(68, 4, 'Obi', '2026-03-05 09:15:35'),
(69, 4, 'Toto', '2026-03-05 09:15:35'),
(70, 4, 'Wamba', '2026-03-05 09:15:35'),
(71, 5, 'Agaie', '2026-03-05 09:15:35'),
(72, 5, 'Agwara', '2026-03-05 09:15:35'),
(73, 5, 'Bida', '2026-03-05 09:15:36'),
(74, 5, 'Borgu', '2026-03-05 09:15:36'),
(75, 5, 'Bosso', '2026-03-05 09:15:36'),
(76, 5, 'Chanchaga', '2026-03-05 09:15:36'),
(77, 5, 'Edati', '2026-03-05 09:15:36'),
(78, 5, 'Gbako', '2026-03-05 09:15:36'),
(79, 5, 'Gurara', '2026-03-05 09:15:36'),
(80, 5, 'Katcha', '2026-03-05 09:15:36'),
(81, 5, 'Kontagora', '2026-03-05 09:15:37'),
(82, 5, 'Lapai', '2026-03-05 09:15:37'),
(83, 5, 'Lavun', '2026-03-05 09:15:38'),
(84, 5, 'Magama', '2026-03-05 09:15:38'),
(85, 5, 'Mariga', '2026-03-05 09:15:38'),
(86, 5, 'Mashegu', '2026-03-05 09:15:38'),
(87, 5, 'Mokwa', '2026-03-05 09:15:38'),
(88, 5, 'Moya', '2026-03-05 09:15:38'),
(89, 5, 'Paikoro', '2026-03-05 09:15:39'),
(90, 5, 'Rafi', '2026-03-05 09:15:39'),
(91, 5, 'Rijau', '2026-03-05 09:15:39'),
(92, 5, 'Shiroro', '2026-03-05 09:15:40'),
(93, 5, 'Suleja', '2026-03-05 09:15:40'),
(94, 5, 'Tafa', '2026-03-05 09:15:40'),
(95, 5, 'Wushishi', '2026-03-05 09:15:40'),
(96, 6, 'Barkin Ladi', '2026-03-05 09:15:41'),
(97, 6, 'Bokkos', '2026-03-05 09:15:41'),
(98, 6, 'Bassa', '2026-03-05 09:15:41'),
(99, 6, 'Jos East', '2026-03-05 09:15:41'),
(100, 6, 'Jos North', '2026-03-05 09:15:42'),
(101, 6, 'Jos South', '2026-03-05 09:15:42'),
(102, 6, 'Kanam', '2026-03-05 09:15:42'),
(103, 6, 'Kanke', '2026-03-05 09:15:42'),
(104, 6, 'Langtang North', '2026-03-05 09:15:42'),
(105, 6, 'Langtang South', '2026-03-05 09:15:42'),
(106, 6, 'Mangu', '2026-03-05 09:15:42'),
(107, 6, 'Mikang', '2026-03-05 09:15:43'),
(108, 6, 'Pankshin', '2026-03-05 09:15:43'),
(109, 6, 'Qua\'an Pan', '2026-03-05 09:15:44'),
(110, 6, 'Riyom', '2026-03-05 09:15:44'),
(111, 6, 'Shendam', '2026-03-05 09:15:44'),
(112, 6, 'Wase', '2026-03-05 09:15:44'),
(113, 7, 'Abaji', '2026-03-05 09:15:45'),
(114, 7, 'Bwari', '2026-03-05 09:15:45'),
(115, 7, 'Gwagwalada', '2026-03-05 09:15:45'),
(116, 7, 'Kuje', '2026-03-05 09:15:45'),
(117, 7, 'Kwali', '2026-03-05 09:15:46'),
(118, 7, 'Municipal Area Council', '2026-03-05 09:15:46'),
(119, 8, 'Demsa', '2026-03-05 09:15:46'),
(120, 8, 'Fufore', '2026-03-05 09:15:46'),
(121, 8, 'Ganye', '2026-03-05 09:15:47'),
(122, 8, 'Gayuk', '2026-03-05 09:15:47'),
(123, 8, 'Gombi', '2026-03-05 09:15:47'),
(124, 8, 'Grie', '2026-03-05 09:15:47'),
(125, 8, 'Hong', '2026-03-05 09:15:47'),
(126, 8, 'Jada', '2026-03-05 09:15:47'),
(127, 8, 'Lamurde', '2026-03-05 09:15:48'),
(128, 8, 'Maiha', '2026-03-05 09:15:48'),
(129, 8, 'Michika', '2026-03-05 09:15:48'),
(130, 8, 'Mubi North', '2026-03-05 09:15:48'),
(131, 8, 'Mubi South', '2026-03-05 09:15:48'),
(132, 8, 'Numan', '2026-03-05 09:15:48'),
(133, 8, 'Shelleng', '2026-03-05 09:15:49'),
(134, 8, 'Song', '2026-03-05 09:15:49'),
(135, 8, 'Toungo', '2026-03-05 09:15:49'),
(136, 8, 'Yola North', '2026-03-05 09:15:49'),
(137, 8, 'Yola South', '2026-03-05 09:15:50'),
(138, 9, 'Alkaleri', '2026-03-05 09:15:50'),
(139, 9, 'Bauchi', '2026-03-05 09:15:50'),
(140, 9, 'Bogoro', '2026-03-05 09:15:50'),
(141, 9, 'Damban', '2026-03-05 09:15:51'),
(142, 9, 'Dass', '2026-03-05 09:15:51'),
(143, 9, 'Gamawa', '2026-03-05 09:15:51'),
(144, 9, 'Ganjuwa', '2026-03-05 09:15:52'),
(145, 9, 'Giade', '2026-03-05 09:15:52'),
(146, 9, 'Itas/Gadau', '2026-03-05 09:15:52'),
(147, 9, 'Jama\'are', '2026-03-05 09:15:52'),
(148, 9, 'Katagum', '2026-03-05 09:15:53'),
(149, 9, 'Kirfi', '2026-03-05 09:15:53'),
(150, 9, 'Misau', '2026-03-05 09:15:53'),
(151, 9, 'Ningi', '2026-03-05 09:15:53'),
(152, 9, 'Shira', '2026-03-05 09:15:53'),
(153, 9, 'Tafawa Balewa', '2026-03-05 09:15:54'),
(154, 9, 'Toro', '2026-03-05 09:15:54'),
(155, 9, 'Warji', '2026-03-05 09:15:54'),
(156, 9, 'Zaki', '2026-03-05 09:15:54'),
(157, 10, 'Abadam', '2026-03-05 09:15:55'),
(158, 10, 'Askira/Uba', '2026-03-05 09:15:56'),
(159, 10, 'Bama', '2026-03-05 09:15:56'),
(160, 10, 'Bayo', '2026-03-05 09:15:56'),
(161, 10, 'Biu', '2026-03-05 09:15:57'),
(162, 10, 'Chibok', '2026-03-05 09:15:57'),
(163, 10, 'Damboa', '2026-03-05 09:15:57'),
(164, 10, 'Dikwa', '2026-03-05 09:15:58'),
(165, 10, 'Gubio', '2026-03-05 09:15:58'),
(166, 10, 'Guzamala', '2026-03-05 09:15:58'),
(167, 10, 'Gwoza', '2026-03-05 09:15:59'),
(168, 10, 'Hawul', '2026-03-05 09:15:59'),
(169, 10, 'Jere', '2026-03-05 09:16:00'),
(170, 10, 'Kaga', '2026-03-05 09:16:00'),
(171, 10, 'Kala/Balge', '2026-03-05 09:16:00'),
(172, 10, 'Konduga', '2026-03-05 09:16:00'),
(173, 10, 'Kukawa', '2026-03-05 09:16:01'),
(174, 10, 'Kwaya Kusar', '2026-03-05 09:16:01'),
(175, 10, 'Mafa', '2026-03-05 09:16:01'),
(176, 10, 'Magumeri', '2026-03-05 09:16:01'),
(177, 10, 'Maiduguri', '2026-03-05 09:16:01'),
(178, 10, 'Marte', '2026-03-05 09:16:02'),
(179, 10, 'Mobbar', '2026-03-05 09:16:02'),
(180, 10, 'Monguno', '2026-03-05 09:16:02'),
(181, 10, 'Ngala', '2026-03-05 09:16:02'),
(182, 10, 'Nganzai', '2026-03-05 09:16:02'),
(183, 10, 'Shani', '2026-03-05 09:16:03'),
(184, 11, 'Akko', '2026-03-05 09:16:03'),
(185, 11, 'Balanga', '2026-03-05 09:16:03'),
(186, 11, 'Billiri', '2026-03-05 09:16:04'),
(187, 11, 'Dukku', '2026-03-05 09:16:05'),
(188, 11, 'Funakaye', '2026-03-05 09:16:05'),
(189, 11, 'Gombe', '2026-03-05 09:16:05'),
(190, 11, 'Kaltungo', '2026-03-05 09:16:05'),
(191, 11, 'Kwami', '2026-03-05 09:16:06'),
(192, 11, 'Nafada', '2026-03-05 09:16:06'),
(193, 11, 'Shongom', '2026-03-05 09:16:06'),
(194, 11, 'Yamaltu/Deba', '2026-03-05 09:16:07'),
(195, 12, 'Ardo Kola', '2026-03-05 09:16:07'),
(196, 12, 'Bali', '2026-03-05 09:16:08'),
(197, 12, 'Donga', '2026-03-05 09:16:08'),
(198, 12, 'Gashaka', '2026-03-05 09:16:09'),
(199, 12, 'Gassol', '2026-03-05 09:16:09'),
(200, 12, 'Ibi', '2026-03-05 09:16:09'),
(201, 12, 'Jalingo', '2026-03-05 09:16:09'),
(202, 12, 'Karim Lamido', '2026-03-05 09:16:10'),
(203, 12, 'Kurmi', '2026-03-05 09:16:10'),
(204, 12, 'Lau', '2026-03-05 09:16:10'),
(205, 12, 'Sardauna', '2026-03-05 09:16:10'),
(206, 12, 'Takum', '2026-03-05 09:16:10'),
(207, 12, 'Ussa', '2026-03-05 09:16:11'),
(208, 12, 'Wukari', '2026-03-05 09:16:11'),
(209, 12, 'Yorro', '2026-03-05 09:16:11'),
(210, 12, 'Zing', '2026-03-05 09:16:11'),
(211, 13, 'Bade', '2026-03-05 09:16:12'),
(212, 13, 'Bursari', '2026-03-05 09:16:12'),
(213, 13, 'Damaturu', '2026-03-05 09:16:12'),
(214, 13, 'Fika', '2026-03-05 09:16:13'),
(215, 13, 'Fune', '2026-03-05 09:16:13'),
(216, 13, 'Geidam', '2026-03-05 09:16:14'),
(217, 13, 'Gujba', '2026-03-05 09:16:14'),
(218, 13, 'Gulani', '2026-03-05 09:16:14'),
(219, 13, 'Jakusko', '2026-03-05 09:16:15'),
(220, 13, 'Karasuwa', '2026-03-05 09:16:15'),
(221, 13, 'Machina', '2026-03-05 09:16:15'),
(222, 13, 'Nangere', '2026-03-05 09:16:16'),
(223, 13, 'Nguru', '2026-03-05 09:16:16'),
(224, 13, 'Potiskum', '2026-03-05 09:16:17'),
(225, 13, 'Tarmuwa', '2026-03-05 09:16:17'),
(226, 13, 'Yunusari', '2026-03-05 09:16:17'),
(227, 13, 'Yusufari', '2026-03-05 09:16:18'),
(228, 14, 'Auyo', '2026-03-05 09:16:18'),
(229, 14, 'Babura', '2026-03-05 09:16:18'),
(230, 14, 'Birniwa', '2026-03-05 09:16:18'),
(231, 14, 'Birnin Kudu', '2026-03-05 09:16:19'),
(232, 14, 'Buji', '2026-03-05 09:16:19'),
(233, 14, 'Dutse', '2026-03-05 09:16:19'),
(234, 14, 'Gagarawa', '2026-03-05 09:16:20'),
(235, 14, 'Garki', '2026-03-05 09:16:20'),
(236, 14, 'Gumel', '2026-03-05 09:16:20'),
(237, 14, 'Guri', '2026-03-05 09:16:20'),
(238, 14, 'Gwaram', '2026-03-05 09:16:21'),
(239, 14, 'Gwiwa', '2026-03-05 09:16:21'),
(240, 14, 'Hadejia', '2026-03-05 09:16:21'),
(241, 14, 'Jahun', '2026-03-05 09:16:22'),
(242, 14, 'Kafin Hausa', '2026-03-05 09:16:22'),
(243, 14, 'Kaugama', '2026-03-05 09:16:22'),
(244, 14, 'Kazaure', '2026-03-05 09:16:23'),
(245, 14, 'Kiri Kasamma', '2026-03-05 09:16:23'),
(246, 14, 'Kiyawa', '2026-03-05 09:16:23'),
(247, 14, 'Maigatari', '2026-03-05 09:16:23'),
(248, 14, 'Malam Madori', '2026-03-05 09:16:24'),
(249, 14, 'Miga', '2026-03-05 09:16:24'),
(250, 14, 'Ringim', '2026-03-05 09:16:24'),
(251, 14, 'Roni', '2026-03-05 09:16:25'),
(252, 14, 'Sule Tankarkar', '2026-03-05 09:16:25'),
(253, 14, 'Taura', '2026-03-05 09:16:25'),
(254, 14, 'Yankwashi', '2026-03-05 09:16:25'),
(255, 15, 'Birnin Gwari', '2026-03-05 09:16:26'),
(256, 15, 'Chikun', '2026-03-05 09:16:26'),
(257, 15, 'Giwa', '2026-03-05 09:16:26'),
(258, 15, 'Igabi', '2026-03-05 09:16:27'),
(259, 15, 'Ikara', '2026-03-05 09:16:27'),
(260, 15, 'Jaba', '2026-03-05 09:16:27'),
(261, 15, 'Jema\'a', '2026-03-05 09:16:28'),
(262, 15, 'Kachia', '2026-03-05 09:16:28'),
(263, 15, 'Kaduna North', '2026-03-05 09:16:28'),
(264, 15, 'Kaduna South', '2026-03-05 09:16:28'),
(265, 15, 'Kagarko', '2026-03-05 09:16:29'),
(266, 15, 'Kajuru', '2026-03-05 09:16:29'),
(267, 15, 'Kaura', '2026-03-05 09:16:29'),
(268, 15, 'Kauru', '2026-03-05 09:16:29'),
(269, 15, 'Kubau', '2026-03-05 09:16:30'),
(270, 15, 'Kudan', '2026-03-05 09:16:30'),
(271, 15, 'Lere', '2026-03-05 09:16:30'),
(272, 15, 'Makarfi', '2026-03-05 09:16:31'),
(273, 15, 'Sabon Gari', '2026-03-05 09:16:31'),
(274, 15, 'Sanga', '2026-03-05 09:16:31'),
(275, 15, 'Soba', '2026-03-05 09:16:32'),
(276, 15, 'Zangon Kataf', '2026-03-05 09:16:32'),
(277, 15, 'Zaria', '2026-03-05 09:16:32'),
(278, 16, 'Albasu', '2026-03-05 09:16:33'),
(279, 16, 'Bagwai', '2026-03-05 09:16:33'),
(280, 16, 'Bebeji', '2026-03-05 09:16:34'),
(281, 16, 'Bichi', '2026-03-05 09:16:34'),
(282, 16, 'Bunkure', '2026-03-05 09:16:34'),
(283, 16, 'Dala', '2026-03-05 09:16:34'),
(284, 16, 'Dambatta', '2026-03-05 09:16:35'),
(285, 16, 'Dawakin Kudu', '2026-03-05 09:16:36'),
(286, 16, 'Dawakin Tofa', '2026-03-05 09:16:36'),
(287, 16, 'Doguwa', '2026-03-05 09:16:36'),
(288, 16, 'Fagge', '2026-03-05 09:16:37'),
(289, 16, 'Gabasawa', '2026-03-05 09:16:37'),
(290, 16, 'Garko', '2026-03-05 09:16:37'),
(291, 16, 'Garun Mallam', '2026-03-05 09:16:37'),
(292, 16, 'Gaya', '2026-03-05 09:16:38'),
(293, 16, 'Gezawa', '2026-03-05 09:16:39'),
(294, 16, 'Gwale', '2026-03-05 09:16:39'),
(295, 16, 'Gwarzo', '2026-03-05 09:16:39'),
(296, 16, 'Kabo', '2026-03-05 09:16:40'),
(297, 16, 'Kano Municipal', '2026-03-05 09:16:41'),
(298, 16, 'Karaye', '2026-03-05 09:16:41'),
(299, 16, 'Kibiya', '2026-03-05 09:16:41'),
(300, 16, 'Kiru', '2026-03-05 09:16:42'),
(301, 16, 'Kumbotso', '2026-03-05 09:16:42'),
(302, 16, 'Kunchi', '2026-03-05 09:16:42'),
(303, 16, 'Kura', '2026-03-05 09:16:43'),
(304, 16, 'Madobi', '2026-03-05 09:16:43'),
(305, 16, 'Makoda', '2026-03-05 09:16:43'),
(306, 16, 'Minjibir', '2026-03-05 09:16:43'),
(307, 16, 'Nasarawa', '2026-03-05 09:16:44'),
(308, 16, 'Rano', '2026-03-05 09:16:44'),
(309, 16, 'Rimin Gado', '2026-03-05 09:16:45'),
(310, 16, 'Rogo', '2026-03-05 09:16:45'),
(311, 16, 'Shanono', '2026-03-05 09:16:45'),
(312, 16, 'Sumaila', '2026-03-05 09:16:45'),
(313, 16, 'Takai', '2026-03-05 09:16:46'),
(314, 16, 'Tarauni', '2026-03-05 09:16:46'),
(315, 16, 'Tofa', '2026-03-05 09:16:46'),
(316, 16, 'Tsanyawa', '2026-03-05 09:16:47'),
(317, 16, 'Tudun Wada', '2026-03-05 09:16:47'),
(318, 16, 'Ungogo', '2026-03-05 09:16:47'),
(319, 16, 'Warawa', '2026-03-05 09:16:48'),
(320, 16, 'Wudil', '2026-03-05 09:16:49'),
(321, 17, 'Bakori', '2026-03-05 09:16:49'),
(322, 17, 'Batagarawa', '2026-03-05 09:16:49'),
(323, 17, 'Batsari', '2026-03-05 09:16:50'),
(324, 17, 'Baure', '2026-03-05 09:16:50'),
(325, 17, 'Bindawa', '2026-03-05 09:16:50'),
(326, 17, 'Charanchi', '2026-03-05 09:16:51'),
(327, 17, 'Dandume', '2026-03-05 09:16:51'),
(328, 17, 'Danja', '2026-03-05 09:16:51'),
(329, 17, 'Dan Musa', '2026-03-05 09:16:51'),
(330, 17, 'Daura', '2026-03-05 09:16:51'),
(331, 17, 'Dutsi', '2026-03-05 09:16:51'),
(332, 17, 'Dutsin Ma', '2026-03-05 09:16:52'),
(333, 17, 'Faskari', '2026-03-05 09:16:53'),
(334, 17, 'Funtua', '2026-03-05 09:16:53'),
(335, 17, 'Ingawa', '2026-03-05 09:16:54'),
(336, 17, 'Jibia', '2026-03-05 09:16:55'),
(337, 17, 'Kafur', '2026-03-05 09:16:55'),
(338, 17, 'Kaita', '2026-03-05 09:16:55'),
(339, 17, 'Kankara', '2026-03-05 09:16:55'),
(340, 17, 'Kankia', '2026-03-05 09:16:56'),
(341, 17, 'Katsina', '2026-03-05 09:16:56'),
(342, 17, 'Kurfi', '2026-03-05 09:16:57'),
(343, 17, 'Kusada', '2026-03-05 09:16:57'),
(344, 17, 'Mai\'adua', '2026-03-05 09:16:57'),
(345, 17, 'Malumfashi', '2026-03-05 09:16:57'),
(346, 17, 'Mani', '2026-03-05 09:16:58'),
(347, 17, 'Mashi', '2026-03-05 09:16:58'),
(348, 17, 'Matazu', '2026-03-05 09:16:58'),
(349, 17, 'Musawa', '2026-03-05 09:16:58'),
(350, 17, 'Rimi', '2026-03-05 09:16:59'),
(351, 17, 'Sabuwa', '2026-03-05 09:16:59'),
(352, 17, 'Safana', '2026-03-05 09:16:59'),
(353, 17, 'Sandamu', '2026-03-05 09:16:59'),
(354, 17, 'Zango', '2026-03-05 09:17:00'),
(355, 18, 'Aleiro', '2026-03-05 09:17:01'),
(356, 18, 'Arewa Dandi', '2026-03-05 09:17:01'),
(357, 18, 'Argungu', '2026-03-05 09:17:01'),
(358, 18, 'Augie', '2026-03-05 09:17:02'),
(359, 18, 'Bagudo', '2026-03-05 09:17:02'),
(360, 18, 'Birnin Kebbi', '2026-03-05 09:17:02'),
(361, 18, 'Bunza', '2026-03-05 09:17:03'),
(362, 18, 'Dandi', '2026-03-05 09:17:03'),
(363, 18, 'Fakai', '2026-03-05 09:17:03'),
(364, 18, 'Gwandu', '2026-03-05 09:17:03'),
(365, 18, 'Jega', '2026-03-05 09:17:03'),
(366, 18, 'Kalgo', '2026-03-05 09:17:05'),
(367, 18, 'Koko/Besse', '2026-03-05 09:17:05'),
(368, 18, 'Maiyama', '2026-03-05 09:17:05'),
(369, 18, 'Ngaski', '2026-03-05 09:17:06'),
(370, 18, 'Sakaba', '2026-03-05 09:17:06'),
(371, 18, 'Shanga', '2026-03-05 09:17:07'),
(372, 18, 'Suru', '2026-03-05 09:17:07'),
(373, 18, 'Wasagu/Danko', '2026-03-05 09:17:07'),
(374, 18, 'Yauri', '2026-03-05 09:17:08'),
(375, 18, 'Zuru', '2026-03-05 09:17:08'),
(376, 19, 'Binji', '2026-03-05 09:17:09'),
(377, 19, 'Bodinga', '2026-03-05 09:17:09'),
(378, 19, 'Dange-Shuni', '2026-03-05 09:17:09'),
(379, 19, 'Gada', '2026-03-05 09:17:10'),
(380, 19, 'Goronyo', '2026-03-05 09:17:10'),
(381, 19, 'Gwadabawa', '2026-03-05 09:17:10'),
(382, 19, 'Illela', '2026-03-05 09:17:11'),
(383, 19, 'Isa', '2026-03-05 09:17:11'),
(384, 19, 'Kebbe', '2026-03-05 09:17:11'),
(385, 19, 'Kware', '2026-03-05 09:17:12'),
(386, 19, 'Rabah', '2026-03-05 09:17:12'),
(387, 19, 'Sabon Birni', '2026-03-05 09:17:12'),
(388, 19, 'Shagari', '2026-03-05 09:17:13'),
(389, 19, 'Sokoto North', '2026-03-05 09:17:13'),
(390, 19, 'Sokoto South', '2026-03-05 09:17:14'),
(391, 19, 'Tambuwal', '2026-03-05 09:17:14'),
(392, 19, 'Tangaza', '2026-03-05 09:17:15'),
(393, 19, 'Tureta', '2026-03-05 09:17:15'),
(394, 19, 'Wamako', '2026-03-05 09:17:15'),
(395, 19, 'Wurno', '2026-03-05 09:17:15'),
(396, 19, 'Yabo', '2026-03-05 09:17:16'),
(397, 19, 'Silame', '2026-03-05 09:17:16'),
(398, 19, 'Dansadau', '2026-03-05 09:17:16'),
(399, 20, 'Anka', '2026-03-05 09:17:17'),
(400, 20, 'Bakura', '2026-03-05 09:17:17'),
(401, 20, 'Birnin Magaji/Kiyaw', '2026-03-05 09:17:17'),
(402, 20, 'Bukkuyum', '2026-03-05 09:17:17'),
(403, 20, 'Chafe', '2026-03-05 09:17:18'),
(404, 20, 'Gummi', '2026-03-05 09:17:18'),
(405, 20, 'Gusau', '2026-03-05 09:17:19'),
(406, 20, 'Kaura Namoda', '2026-03-05 09:17:19'),
(407, 20, 'Kiyawa', '2026-03-05 09:17:19'),
(408, 20, 'Maradun', '2026-03-05 09:17:19'),
(409, 20, 'Maru', '2026-03-05 09:17:20'),
(410, 20, 'Shinkafi', '2026-03-05 09:17:20'),
(411, 20, 'Talata Mafara', '2026-03-05 09:17:21'),
(412, 20, 'Zurmi', '2026-03-05 09:17:21');

-- --------------------------------------------------------

--
-- Table structure for table `me_data_collection`
--

CREATE TABLE `me_data_collection` (
  `id` int(11) NOT NULL,
  `indicator_id` int(11) NOT NULL,
  `collected_by` int(11) NOT NULL,
  `value` decimal(12,2) NOT NULL,
  `collection_date` date NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `me_evaluations`
--

CREATE TABLE `me_evaluations` (
  `id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `evaluation_type` enum('baseline','midterm','endline','quarterly','annual') NOT NULL,
  `evaluation_date` date NOT NULL,
  `conducted_by` int(11) NOT NULL,
  `summary` text DEFAULT NULL,
  `findings` text DEFAULT NULL,
  `recommendations` text DEFAULT NULL,
  `status` enum('planned','in_progress','completed') DEFAULT 'planned',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `me_evaluation_findings`
--

CREATE TABLE `me_evaluation_findings` (
  `id` int(11) NOT NULL,
  `evaluation_id` int(11) NOT NULL,
  `indicator_id` int(11) NOT NULL,
  `target_value` decimal(12,2) DEFAULT NULL,
  `actual_value` decimal(12,2) DEFAULT NULL,
  `variance` decimal(12,2) DEFAULT NULL,
  `achievement_percentage` decimal(5,2) DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `me_indicators`
--

CREATE TABLE `me_indicators` (
  `id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `baseline_value` decimal(12,2) DEFAULT 0.00,
  `target_value` decimal(12,2) DEFAULT 0.00,
  `indicator_type` enum('output','outcome','impact') DEFAULT 'output',
  `data_type` enum('number','percentage','currency','text') DEFAULT 'number',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `me_targets`
--

CREATE TABLE `me_targets` (
  `id` int(11) NOT NULL,
  `indicator_id` int(11) NOT NULL,
  `period` enum('quarter_1','quarter_2','quarter_3','quarter_4','annual') NOT NULL,
  `year` int(11) NOT NULL,
  `target_value` decimal(12,2) NOT NULL,
  `actual_value` decimal(12,2) DEFAULT 0.00,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `message` text DEFAULT NULL,
  `type` enum('info','warning','success','danger') DEFAULT 'info',
  `is_read` enum('yes','no') DEFAULT 'no',
  `link` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_policies`
--

CREATE TABLE `password_policies` (
  `id` int(11) NOT NULL,
  `min_length` int(11) DEFAULT 8,
  `require_uppercase` tinyint(1) DEFAULT 1,
  `require_lowercase` tinyint(1) DEFAULT 1,
  `require_numbers` tinyint(1) DEFAULT 1,
  `require_special` tinyint(1) DEFAULT 1,
  `history_count` int(11) DEFAULT 5,
  `expiry_days` int(11) DEFAULT 90,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `password_policies`
--

INSERT INTO `password_policies` (`id`, `min_length`, `require_uppercase`, `require_lowercase`, `require_numbers`, `require_special`, `history_count`, `expiry_days`, `created_at`) VALUES
(1, 8, 1, 1, 1, 1, 5, 90, '2026-03-04 18:41:12');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `description`, `category`, `created_at`) VALUES
(1, 'projects.view', 'View projects', 'projects', '2026-03-04 18:39:24'),
(2, 'projects.create', 'Create projects', 'projects', '2026-03-04 18:39:24'),
(3, 'projects.edit', 'Edit projects', 'projects', '2026-03-04 18:39:24'),
(4, 'projects.delete', 'Delete projects', 'projects', '2026-03-04 18:39:24'),
(5, 'projects.view_all', 'View all projects regardless of assignment', 'projects', '2026-03-04 18:39:24'),
(6, 'tasks.view', 'View tasks', 'tasks', '2026-03-04 18:39:24'),
(7, 'tasks.create', 'Create tasks', 'tasks', '2026-03-04 18:39:24'),
(8, 'tasks.edit', 'Edit tasks', 'tasks', '2026-03-04 18:39:24'),
(9, 'tasks.delete', 'Delete tasks', 'tasks', '2026-03-04 18:39:24'),
(10, 'tasks.assign', 'Assign tasks to users', 'tasks', '2026-03-04 18:39:24'),
(11, 'users.view', 'View users', 'users', '2026-03-04 18:39:24'),
(12, 'users.create', 'Create users', 'users', '2026-03-04 18:39:24'),
(13, 'users.edit', 'Edit users', 'users', '2026-03-04 18:39:24'),
(14, 'users.delete', 'Delete users', 'users', '2026-03-04 18:39:24'),
(15, 'reports.view', 'View reports', 'reports', '2026-03-04 18:39:24'),
(16, 'reports.export', 'Export reports', 'reports', '2026-03-04 18:39:24'),
(17, 'settings.view', 'View settings', 'settings', '2026-03-04 18:39:24'),
(18, 'settings.edit', 'Edit settings', 'settings', '2026-03-04 18:39:24'),
(19, 'settings.security', 'Manage security settings', 'settings', '2026-03-04 18:39:24'),
(20, 'time.view', 'View time logs', 'time', '2026-03-04 18:39:24'),
(21, 'time.create', 'Log time', 'time', '2026-03-04 18:39:24'),
(22, 'me.view', 'View M&E data', 'me', '2026-03-04 18:39:24'),
(23, 'me.edit', 'Edit M&E data', 'me', '2026-03-04 18:39:24'),
(24, 'me.reports', 'View M&E reports', 'me', '2026-03-04 18:39:24');

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `owner_id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('planning','active','on_hold','completed','cancelled') DEFAULT 'planning',
  `zone_id` int(11) DEFAULT NULL,
  `state_id` int(11) DEFAULT NULL,
  `lga_id` int(11) DEFAULT NULL,
  `ward_id` int(11) DEFAULT NULL,
  `location_address` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `progress` int(11) DEFAULT 0,
  `budget` decimal(15,2) DEFAULT 0.00,
  `original_budget` decimal(15,2) DEFAULT 0.00,
  `current_expenditure` decimal(15,2) DEFAULT 0.00,
  `remaining_budget` decimal(15,2) DEFAULT 0.00,
  `variance` decimal(15,2) DEFAULT 0.00,
  `budget_utilization` decimal(5,2) DEFAULT 0.00,
  `expenditure` decimal(15,2) DEFAULT 0.00,
  `map_marker_color` varchar(20) DEFAULT '#3388ff',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `health_status` enum('green','yellow','red') DEFAULT 'green',
  `contractor_name` varchar(200) DEFAULT NULL,
  `contractor_rating` decimal(3,2) DEFAULT NULL,
  `contractor_id` int(11) DEFAULT NULL,
  `completion_percentage` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_budgets`
--

CREATE TABLE `project_budgets` (
  `id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `total_budget` decimal(15,2) DEFAULT 0.00,
  `labor_budget` decimal(15,2) DEFAULT 0.00,
  `material_budget` decimal(15,2) DEFAULT 0.00,
  `other_budget` decimal(15,2) DEFAULT 0.00,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_categories`
--

CREATE TABLE `project_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `icon` varchar(50) DEFAULT NULL,
  `color` varchar(20) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project_categories`
--

INSERT INTO `project_categories` (`id`, `name`, `description`, `icon`, `color`, `created_at`) VALUES
(1, 'Infrastructure', 'Roads, bridges, buildings construction', 'bi-building', '#17a2b8', '2026-03-04 19:05:16'),
(2, 'Education', 'Schools, training centers, educational programs', 'bi-book', '#28a745', '2026-03-04 19:05:16'),
(3, 'Health', 'Hospitals, clinics, health programs', 'bi-heart-pulse', '#dc3545', '2026-03-04 19:05:16'),
(4, 'Water', 'Water supply, boreholes, sanitation', 'bi-droplet', '#007bff', '2026-03-04 19:05:16');

-- --------------------------------------------------------

--
-- Table structure for table `project_images`
--

CREATE TABLE `project_images` (
  `id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `filename` varchar(255) NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_size` int(11) NOT NULL,
  `mime_type` varchar(100) DEFAULT NULL,
  `caption` varchar(255) DEFAULT NULL,
  `uploaded_by` int(11) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_members`
--

CREATE TABLE `project_members` (
  `id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `joined_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `project_milestones`
--

CREATE TABLE `project_milestones` (
  `id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `completed_date` date DEFAULT NULL,
  `status` enum('pending','in_progress','completed','delayed') DEFAULT 'pending',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `report_templates`
--

CREATE TABLE `report_templates` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `metrics` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`metrics`)),
  `filters` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`filters`)),
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `role` varchar(20) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `role_permissions`
--

INSERT INTO `role_permissions` (`role`, `permission_id`) VALUES
('admin', 1),
('admin', 2),
('admin', 3),
('admin', 4),
('admin', 5),
('admin', 6),
('admin', 7),
('admin', 8),
('admin', 9),
('admin', 10),
('admin', 11),
('admin', 12),
('admin', 13),
('admin', 14),
('admin', 15),
('admin', 16),
('admin', 17),
('admin', 18),
('admin', 19),
('admin', 20),
('admin', 21),
('admin', 22),
('admin', 23),
('admin', 24),
('manager', 1),
('manager', 2),
('manager', 3),
('manager', 4),
('manager', 5),
('manager', 6),
('manager', 7),
('manager', 8),
('manager', 9),
('manager', 10),
('manager', 11),
('manager', 12),
('manager', 13),
('manager', 15),
('manager', 16),
('manager', 17),
('manager', 18),
('manager', 20),
('manager', 21),
('manager', 22),
('manager', 23),
('manager', 24),
('member', 1),
('member', 6),
('member', 7),
('member', 8),
('member', 15),
('member', 20),
('member', 21),
('member', 22),
('team_lead', 1),
('team_lead', 2),
('team_lead', 3),
('team_lead', 6),
('team_lead', 7),
('team_lead', 8),
('team_lead', 10),
('team_lead', 11),
('team_lead', 15),
('team_lead', 16),
('team_lead', 20),
('team_lead', 21),
('team_lead', 22),
('team_lead', 24);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(128) NOT NULL,
  `user_id` int(11) NOT NULL,
  `expires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `states`
--

CREATE TABLE `states` (
  `id` int(11) NOT NULL,
  `zone_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `capital` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `states`
--

INSERT INTO `states` (`id`, `zone_id`, `name`, `capital`, `created_at`) VALUES
(1, 1, 'Benue', 'Makurdi', '2026-03-05 09:15:19'),
(2, 1, 'Kogi', 'Lokoja', '2026-03-05 09:15:25'),
(3, 1, 'Kwara', 'Ilorin', '2026-03-05 09:15:29'),
(4, 1, 'Nasarawa', 'Lafia', '2026-03-05 09:15:33'),
(5, 1, 'Niger', 'Minna', '2026-03-05 09:15:35'),
(6, 1, 'Plateau', 'Jos', '2026-03-05 09:15:41'),
(7, 1, 'Federal Capital Territory', 'Abuja', '2026-03-05 09:15:45'),
(8, 2, 'Adamawa', 'Yola', '2026-03-05 09:15:46'),
(9, 2, 'Bauchi', 'Bauchi', '2026-03-05 09:15:50'),
(10, 2, 'Borno', 'Maiduguri', '2026-03-05 09:15:55'),
(11, 2, 'Gombe', 'Gombe', '2026-03-05 09:16:03'),
(12, 2, 'Taraba', 'Jalingo', '2026-03-05 09:16:07'),
(13, 2, 'Yobe', 'Damaturu', '2026-03-05 09:16:11'),
(14, 3, 'Jigawa', 'Dutse', '2026-03-05 09:16:18'),
(15, 3, 'Kaduna', 'Kaduna', '2026-03-05 09:16:25'),
(16, 3, 'Kano', 'Kano', '2026-03-05 09:16:33'),
(17, 3, 'Katsina', 'Katsina', '2026-03-05 09:16:49'),
(18, 3, 'Kebbi', 'Birnin Kebbi', '2026-03-05 09:17:01'),
(19, 3, 'Sokoto', 'Sokoto', '2026-03-05 09:17:09'),
(20, 3, 'Zamfara', 'Gusau', '2026-03-05 09:17:16');

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `priority` enum('low','medium','high','urgent') DEFAULT 'medium',
  `status` enum('todo','in_progress','review','completed') DEFAULT 'todo',
  `assigned_to` int(11) DEFAULT NULL,
  `created_by` int(11) NOT NULL,
  `start_date` date DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `depends_on` int(11) DEFAULT NULL,
  `dependency_type` enum('FS','SS','FF') DEFAULT 'FS',
  `lag_days` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_dependencies`
--

CREATE TABLE `task_dependencies` (
  `id` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `depends_on_task_id` int(11) NOT NULL,
  `dependency_type` enum('FS','SS','FF') DEFAULT 'FS',
  `lag_days` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `time_logs`
--

CREATE TABLE `time_logs` (
  `id` int(11) NOT NULL,
  `task_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `hours` decimal(5,2) NOT NULL,
  `description` text DEFAULT NULL,
  `logged_date` date NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `role` enum('admin','manager','team_lead','member') DEFAULT 'member',
  `avatar` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `two_factor_enabled` tinyint(1) DEFAULT 0,
  `two_factor_secret` varchar(255) DEFAULT NULL,
  `two_factor_method` enum('totp','sms','email') DEFAULT 'totp',
  `phone` varchar(20) DEFAULT NULL,
  `backup_codes` text DEFAULT NULL,
  `password_changed_at` datetime DEFAULT NULL,
  `password_history` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `full_name`, `role`, `avatar`, `status`, `created_at`, `updated_at`, `two_factor_enabled`, `two_factor_secret`, `two_factor_method`, `phone`, `backup_codes`, `password_changed_at`, `password_history`) VALUES
(1, 'admin', 'admin@projecttracker.com', '$2y$10$N8BkOE//FxCZympu1z5VtuCd8XKG.kdlFvMEGObzrhYEP213fe3Xe', 'System Administrator', 'admin', NULL, 'active', '2026-03-04 19:05:17', '2026-03-04 19:05:17', 0, NULL, 'totp', NULL, NULL, NULL, NULL),
(2, 'manager1', 'manager@projecttracker.com', '$2y$10$N8BkOE//FxCZympu1z5VtuCd8XKG.kdlFvMEGObzrhYEP213fe3Xe', 'John Manager', 'manager', NULL, 'active', '2026-03-04 19:05:17', '2026-03-04 19:05:17', 0, NULL, 'totp', NULL, NULL, NULL, NULL),
(3, 'teamlead1', 'teamlead@projecttracker.com', '$2y$10$N8BkOE//FxCZympu1z5VtuCd8XKG.kdlFvMEGObzrhYEP213fe3Xe', 'Sarah Team Lead', 'team_lead', NULL, 'active', '2026-03-04 19:05:17', '2026-03-04 19:05:17', 0, NULL, 'totp', NULL, NULL, NULL, NULL),
(4, 'member1', 'member@projecttracker.com', '$2y$10$N8BkOE//FxCZympu1z5VtuCd8XKG.kdlFvMEGObzrhYEP213fe3Xe', 'Mike Member', 'member', NULL, 'active', '2026-03-04 19:05:17', '2026-03-04 19:05:17', 0, NULL, 'totp', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_preferences`
--

CREATE TABLE `user_preferences` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `dashboard_prefs` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_rates`
--

CREATE TABLE `user_rates` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `hourly_rate` decimal(10,2) DEFAULT 0.00,
  `currency` varchar(10) DEFAULT 'NGN',
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_rates`
--

INSERT INTO `user_rates` (`id`, `user_id`, `hourly_rate`, `currency`, `updated_at`) VALUES
(1, 1, 5000.00, 'NGN', '2026-03-04 19:05:17'),
(2, 2, 3500.00, 'NGN', '2026-03-04 19:05:17'),
(3, 3, 2500.00, 'NGN', '2026-03-04 19:05:17'),
(4, 4, 1500.00, 'NGN', '2026-03-04 19:05:17');

-- --------------------------------------------------------

--
-- Table structure for table `user_resource_permissions`
--

CREATE TABLE `user_resource_permissions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `resource_type` varchar(50) NOT NULL,
  `resource_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  `granted_by` int(11) DEFAULT NULL,
  `granted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wards`
--

CREATE TABLE `wards` (
  `id` int(11) NOT NULL,
  `lga_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wards`
--

INSERT INTO `wards` (`id`, `lga_id`, `name`, `created_at`) VALUES
(1, 1, 'Apa', '2026-03-05 09:15:19'),
(2, 1, 'Agila', '2026-03-05 09:15:19'),
(3, 1, 'Ikpono', '2026-03-05 09:15:19'),
(4, 1, 'Oiji', '2026-03-05 09:15:19'),
(5, 1, 'Ougbabo', '2026-03-05 09:15:19'),
(6, 2, 'Ado', '2026-03-05 09:15:19'),
(7, 2, 'Agila', '2026-03-05 09:15:19'),
(8, 2, 'Apah', '2026-03-05 09:15:20'),
(9, 2, 'Igumale', '2026-03-05 09:15:20'),
(10, 2, 'Ulayi', '2026-03-05 09:15:20'),
(11, 2, 'Yelwa', '2026-03-05 09:15:20'),
(12, 3, 'Agatu', '2026-03-05 09:15:21'),
(13, 3, 'Aila', '2026-03-05 09:15:21'),
(14, 3, 'Obagaji', '2026-03-05 09:15:21'),
(15, 3, 'Ogbangede', '2026-03-05 09:15:21'),
(16, 3, 'Oshigbudu', '2026-03-05 09:15:21'),
(17, 4, 'Buruku', '2026-03-05 09:15:21'),
(18, 4, 'Mbatyough', '2026-03-05 09:15:21'),
(19, 4, 'Mbayongo', '2026-03-05 09:15:21'),
(20, 4, 'Tiortyu', '2026-03-05 09:15:21'),
(21, 4, 'Tse-Agberagba', '2026-03-05 09:15:22'),
(22, 5, 'Gboko', '2026-03-05 09:15:22'),
(23, 5, 'Gwer East', '2026-03-05 09:15:22'),
(24, 5, 'Gwer West', '2026-03-05 09:15:22'),
(25, 5, 'Makurdi', '2026-03-05 09:15:22'),
(26, 5, 'Tarka', '2026-03-05 09:15:22'),
(27, 5, 'Turkwanye', '2026-03-05 09:15:22'),
(28, 6, 'Guma', '2026-03-05 09:15:22'),
(29, 6, 'Gbajimba', '2026-03-05 09:15:22'),
(30, 6, 'Ngie', '2026-03-05 09:15:22'),
(31, 6, 'Uvir', '2026-03-05 09:15:22'),
(32, 7, 'Aliade', '2026-03-05 09:15:22'),
(33, 7, 'Gwer East', '2026-03-05 09:15:22'),
(34, 7, 'Mbalagh', '2026-03-05 09:15:22'),
(35, 7, 'Njilgvim', '2026-03-05 09:15:22'),
(36, 7, 'Tongov', '2026-03-05 09:15:22'),
(37, 8, 'Gwer West', '2026-03-05 09:15:22'),
(38, 8, 'Naka', '2026-03-05 09:15:22'),
(39, 8, 'Nagi', '2026-03-05 09:15:22'),
(40, 8, 'Tse-Kyoor', '2026-03-05 09:15:22'),
(41, 9, 'Katsina-Ala', '2026-03-05 09:15:22'),
(42, 9, 'Mbatyula', '2026-03-05 09:15:22'),
(43, 9, 'Mbayongo', '2026-03-05 09:15:22'),
(44, 9, 'Yooyo', '2026-03-05 09:15:22'),
(45, 10, 'Konshisha', '2026-03-05 09:15:22'),
(46, 10, 'Tse-Agberagba', '2026-03-05 09:15:22'),
(47, 10, 'Vandeikya', '2026-03-05 09:15:22'),
(48, 11, 'Kwande', '2026-03-05 09:15:23'),
(49, 11, 'Adikpo', '2026-03-05 09:15:23'),
(50, 11, 'Ikyurav', '2026-03-05 09:15:23'),
(51, 11, 'Mbagbera', '2026-03-05 09:15:23'),
(52, 12, 'Logo', '2026-03-05 09:15:23'),
(53, 12, 'Ugba', '2026-03-05 09:15:23'),
(54, 12, 'Yelwata', '2026-03-05 09:15:23'),
(55, 13, 'Makurdi', '2026-03-05 09:15:23'),
(56, 13, 'North Bank', '2026-03-05 09:15:23'),
(57, 13, 'Wadata', '2026-03-05 09:15:23'),
(58, 13, 'Wurukum', '2026-03-05 09:15:23'),
(59, 14, 'Obi', '2026-03-05 09:15:23'),
(60, 14, 'Obarike-Ito', '2026-03-05 09:15:23'),
(61, 14, 'Ochapa', '2026-03-05 09:15:23'),
(62, 15, 'Ogbadibo', '2026-03-05 09:15:23'),
(63, 15, 'Orokam', '2026-03-05 09:15:23'),
(64, 15, 'Owukpa', '2026-03-05 09:15:23'),
(65, 15, 'Ugbokolo', '2026-03-05 09:15:23'),
(66, 16, 'Oju', '2026-03-05 09:15:23'),
(67, 16, 'Adoka', '2026-03-05 09:15:24'),
(68, 16, 'Ito', '2026-03-05 09:15:24'),
(69, 16, 'Obi', '2026-03-05 09:15:24'),
(70, 17, 'Okpokwu', '2026-03-05 09:15:24'),
(71, 17, 'Adoka', '2026-03-05 09:15:24'),
(72, 17, 'Igumale', '2026-03-05 09:15:24'),
(73, 17, 'Ogbadibo', '2026-03-05 09:15:24'),
(74, 18, 'Otukpo', '2026-03-05 09:15:24'),
(75, 18, 'Adoka', '2026-03-05 09:15:24'),
(76, 18, 'Eke', '2026-03-05 09:15:24'),
(77, 18, 'Igumale', '2026-03-05 09:15:24'),
(78, 19, 'Tarka', '2026-03-05 09:15:24'),
(79, 19, 'Gbor', '2026-03-05 09:15:24'),
(80, 19, 'Wannune', '2026-03-05 09:15:24'),
(81, 20, 'Ukum', '2026-03-05 09:15:24'),
(82, 20, 'Sati', '2026-03-05 09:15:24'),
(83, 20, 'Tse-Kucha', '2026-03-05 09:15:24'),
(84, 20, 'Zaki-Biam', '2026-03-05 09:15:24'),
(85, 21, 'Ushongo', '2026-03-05 09:15:24'),
(86, 21, 'Mbagbera', '2026-03-05 09:15:24'),
(87, 21, 'Tse-Kucha', '2026-03-05 09:15:24'),
(88, 22, 'Vandeikya', '2026-03-05 09:15:24'),
(89, 22, 'Mbagbera', '2026-03-05 09:15:24'),
(90, 22, 'Tsambe', '2026-03-05 09:15:24'),
(91, 23, 'Adavi', '2026-03-05 09:15:25'),
(92, 23, 'Eba', '2026-03-05 09:15:25'),
(93, 23, 'Ekinrin-Adde', '2026-03-05 09:15:25'),
(94, 23, 'Kuroko', '2026-03-05 09:15:25'),
(95, 23, 'Ogaminana', '2026-03-05 09:15:25'),
(96, 24, 'Ajaokuta', '2026-03-05 09:15:25'),
(97, 24, 'Ebiya', '2026-03-05 09:15:25'),
(98, 24, 'Geregu', '2026-03-05 09:15:25'),
(99, 24, 'Upake', '2026-03-05 09:15:25'),
(100, 25, 'Ankpa', '2026-03-05 09:15:25'),
(101, 25, 'Abocho', '2026-03-05 09:15:25'),
(102, 25, 'Abejukolo', '2026-03-05 09:15:26'),
(103, 25, 'Emonyaku', '2026-03-05 09:15:27'),
(104, 25, 'Ojapo', '2026-03-05 09:15:27'),
(105, 26, 'Bassa', '2026-03-05 09:15:27'),
(106, 26, 'Ajaokuta', '2026-03-05 09:15:27'),
(107, 26, 'Gboloko', '2026-03-05 09:15:27'),
(108, 26, 'Kpata', '2026-03-05 09:15:27'),
(109, 27, 'Dekina', '2026-03-05 09:15:27'),
(110, 27, 'Abocho', '2026-03-05 09:15:27'),
(111, 27, 'Dekina', '2026-03-05 09:15:27'),
(112, 27, 'Ogbabede', '2026-03-05 09:15:27'),
(113, 28, 'Ibaji', '2026-03-05 09:15:27'),
(114, 28, 'Abejukolo', '2026-03-05 09:15:27'),
(115, 28, 'Onyedega', '2026-03-05 09:15:27'),
(116, 28, 'Unale', '2026-03-05 09:15:27'),
(117, 29, 'Idah', '2026-03-05 09:15:27'),
(118, 29, 'Ajaokuta', '2026-03-05 09:15:27'),
(119, 29, 'Igalamela', '2026-03-05 09:15:27'),
(120, 29, 'Odolu', '2026-03-05 09:15:27'),
(121, 30, 'Igalamela-Odolu', '2026-03-05 09:15:27'),
(122, 30, 'Ajaka', '2026-03-05 09:15:27'),
(123, 30, 'Ochadamu', '2026-03-05 09:15:28'),
(124, 31, 'Ijumu', '2026-03-05 09:15:28'),
(125, 31, 'Aiyetoro-Gbedde', '2026-03-05 09:15:28'),
(126, 31, 'Iyara', '2026-03-05 09:15:28'),
(127, 31, 'Okeagi', '2026-03-05 09:15:28'),
(128, 32, 'Kabba', '2026-03-05 09:15:28'),
(129, 32, 'Bunu', '2026-03-05 09:15:28'),
(130, 32, 'Kakun', '2026-03-05 09:15:28'),
(131, 32, 'Oke', '2026-03-05 09:15:28'),
(132, 33, 'Lokoja', '2026-03-05 09:15:28'),
(133, 33, 'Adankolo', '2026-03-05 09:15:28'),
(134, 33, 'Ganaja', '2026-03-05 09:15:28'),
(135, 33, 'Kpata', '2026-03-05 09:15:28'),
(136, 34, 'Mopa', '2026-03-05 09:15:28'),
(137, 34, 'Muro', '2026-03-05 09:15:28'),
(138, 34, 'Ode-Aye', '2026-03-05 09:15:28'),
(139, 35, 'Ofu', '2026-03-05 09:15:28'),
(140, 35, 'Ajaokuta', '2026-03-05 09:15:28'),
(141, 35, 'Ojapo', '2026-03-05 09:15:28'),
(142, 35, 'Olamaboro', '2026-03-05 09:15:28'),
(143, 36, 'Ogori', '2026-03-05 09:15:29'),
(144, 36, 'Magongo', '2026-03-05 09:15:29'),
(145, 37, 'Okehi', '2026-03-05 09:15:29'),
(146, 37, 'Eika', '2026-03-05 09:15:29'),
(147, 37, 'Ihima', '2026-03-05 09:15:29'),
(148, 37, 'Obangede', '2026-03-05 09:15:29'),
(149, 38, 'Okene', '2026-03-05 09:15:29'),
(150, 38, 'Eika', '2026-03-05 09:15:29'),
(151, 38, 'Ihima', '2026-03-05 09:15:29'),
(152, 39, 'Olamaboro', '2026-03-05 09:15:29'),
(153, 39, 'Ajaokuta', '2026-03-05 09:15:29'),
(154, 39, 'Okpo', '2026-03-05 09:15:29'),
(155, 39, 'Olamaboro', '2026-03-05 09:15:29'),
(156, 40, 'Omala', '2026-03-05 09:15:29'),
(157, 40, 'Abejukolo', '2026-03-05 09:15:29'),
(158, 40, 'Bagaji', '2026-03-05 09:15:29'),
(159, 40, 'Ojapo', '2026-03-05 09:15:29'),
(160, 41, 'Yagba East', '2026-03-05 09:15:29'),
(161, 41, 'Isanlu', '2026-03-05 09:15:29'),
(162, 41, 'Mopa', '2026-03-05 09:15:29'),
(163, 41, 'Ode', '2026-03-05 09:15:29'),
(164, 42, 'Yagba West', '2026-03-05 09:15:29'),
(165, 42, 'Egbe', '2026-03-05 09:15:29'),
(166, 42, 'Odo-Ere', '2026-03-05 09:15:29'),
(167, 42, 'Oke', '2026-03-05 09:15:29'),
(168, 43, 'Asa', '2026-03-05 09:15:30'),
(169, 43, 'Afon', '2026-03-05 09:15:30'),
(170, 43, 'Ballah', '2026-03-05 09:15:30'),
(171, 43, 'Ogbondoroko', '2026-03-05 09:15:30'),
(172, 43, 'Pampo', '2026-03-05 09:15:30'),
(173, 44, 'Baruten', '2026-03-05 09:15:30'),
(174, 44, 'Gwanara', '2026-03-05 09:15:30'),
(175, 44, 'Kaiama', '2026-03-05 09:15:30'),
(176, 44, 'Kosubosu', '2026-03-05 09:15:30'),
(177, 45, 'Edu', '2026-03-05 09:15:30'),
(178, 45, 'Lafiagi', '2026-03-05 09:15:30'),
(179, 45, 'Patigi', '2026-03-05 09:15:30'),
(180, 45, 'Tsaragi', '2026-03-05 09:15:30'),
(181, 46, 'Ekiti', '2026-03-05 09:15:30'),
(182, 46, 'Arandun', '2026-03-05 09:15:30'),
(183, 46, 'Ilorin', '2026-03-05 09:15:30'),
(184, 46, 'Omu-Aran', '2026-03-05 09:15:30'),
(185, 46, 'Oke-Onigbin', '2026-03-05 09:15:30'),
(186, 47, 'Ifelodun', '2026-03-05 09:15:30'),
(187, 47, 'Igbaja', '2026-03-05 09:15:30'),
(188, 47, 'Oke-Ode', '2026-03-05 09:15:30'),
(189, 47, 'Share', '2026-03-05 09:15:31'),
(190, 48, 'Ilorin East', '2026-03-05 09:15:31'),
(191, 48, 'Ilorin', '2026-03-05 09:15:31'),
(192, 48, 'Oke-Oyi', '2026-03-05 09:15:31'),
(193, 48, 'Sango', '2026-03-05 09:15:31'),
(194, 49, 'Ilorin South', '2026-03-05 09:15:31'),
(195, 49, 'Fufu', '2026-03-05 09:15:31'),
(196, 49, 'Ilorin', '2026-03-05 09:15:31'),
(197, 49, 'Oke-Fomo', '2026-03-05 09:15:31'),
(198, 50, 'Ilorin West', '2026-03-05 09:15:31'),
(199, 50, 'Adewole', '2026-03-05 09:15:31'),
(200, 50, 'Badari', '2026-03-05 09:15:31'),
(201, 50, 'Ilorin', '2026-03-05 09:15:31'),
(202, 50, 'Oloje', '2026-03-05 09:15:31'),
(203, 51, 'Irepodun', '2026-03-05 09:15:32'),
(204, 51, 'Ajase-Ipo', '2026-03-05 09:15:32'),
(205, 51, 'Omu-Aran', '2026-03-05 09:15:32'),
(206, 51, 'Owode', '2026-03-05 09:15:32'),
(207, 52, 'Isin', '2026-03-05 09:15:32'),
(208, 52, 'Iji', '2026-03-05 09:15:32'),
(209, 52, 'Isanlu-Isin', '2026-03-05 09:15:32'),
(210, 52, 'Oke-Abi', '2026-03-05 09:15:32'),
(211, 53, 'Kaiama', '2026-03-05 09:15:32'),
(212, 53, 'Gwanara', '2026-03-05 09:15:32'),
(213, 53, 'Kaiama', '2026-03-05 09:15:32'),
(214, 53, 'Kenu', '2026-03-05 09:15:32'),
(215, 54, 'Moro', '2026-03-05 09:15:32'),
(216, 54, 'Jebba', '2026-03-05 09:15:32'),
(217, 54, 'Olooru', '2026-03-05 09:15:32'),
(218, 54, 'Shao', '2026-03-05 09:15:32'),
(219, 55, 'Offa', '2026-03-05 09:15:32'),
(220, 55, 'Irra', '2026-03-05 09:15:32'),
(221, 55, 'Offa', '2026-03-05 09:15:32'),
(222, 55, 'Ojoku', '2026-03-05 09:15:32'),
(223, 56, 'Oke Ero', '2026-03-05 09:15:32'),
(224, 56, 'Ilofa', '2026-03-05 09:15:32'),
(225, 56, 'Kanra', '2026-03-05 09:15:32'),
(226, 56, 'Oke-Ero', '2026-03-05 09:15:32'),
(227, 57, 'Oyun', '2026-03-05 09:15:32'),
(228, 57, 'Igbaja', '2026-03-05 09:15:32'),
(229, 57, 'Ilemona', '2026-03-05 09:15:32'),
(230, 57, 'Ojoku', '2026-03-05 09:15:32'),
(231, 58, 'Pategi', '2026-03-05 09:15:33'),
(232, 58, 'Kpada', '2026-03-05 09:15:33'),
(233, 58, 'Pategi', '2026-03-05 09:15:33'),
(234, 58, 'Woro', '2026-03-05 09:15:33'),
(235, 59, 'Awe', '2026-03-05 09:15:33'),
(236, 59, 'Awe Main', '2026-03-05 09:15:33'),
(237, 59, 'Kekura', '2026-03-05 09:15:33'),
(238, 59, 'Wuse', '2026-03-05 09:15:33'),
(239, 60, 'Doma', '2026-03-05 09:15:33'),
(240, 60, 'Alagye', '2026-03-05 09:15:33'),
(241, 60, 'Doma', '2026-03-05 09:15:33'),
(242, 60, 'Obi', '2026-03-05 09:15:33'),
(243, 61, 'Karu', '2026-03-05 09:15:33'),
(244, 61, 'Adoka', '2026-03-05 09:15:33'),
(245, 61, 'Karu', '2026-03-05 09:15:33'),
(246, 61, 'New Karu', '2026-03-05 09:15:33'),
(247, 62, 'Keana', '2026-03-05 09:15:34'),
(248, 62, 'Agaza', '2026-03-05 09:15:34'),
(249, 62, 'Keana', '2026-03-05 09:15:34'),
(250, 62, 'Sarkin Noma', '2026-03-05 09:15:34'),
(251, 63, 'Keffi', '2026-03-05 09:15:34'),
(252, 63, 'Keffi', '2026-03-05 09:15:34'),
(253, 63, 'Keffi East', '2026-03-05 09:15:34'),
(254, 63, 'Keffi West', '2026-03-05 09:15:34'),
(255, 64, 'Kokona', '2026-03-05 09:15:34'),
(256, 64, 'Garaku', '2026-03-05 09:15:34'),
(257, 64, 'Kokona', '2026-03-05 09:15:34'),
(258, 64, 'Sabo Wuse', '2026-03-05 09:15:34'),
(259, 65, 'Lafia', '2026-03-05 09:15:34'),
(260, 65, 'Agyaragu', '2026-03-05 09:15:34'),
(261, 65, 'Lafia', '2026-03-05 09:15:34'),
(262, 65, 'Shendam Road', '2026-03-05 09:15:34'),
(263, 66, 'Nasarawa', '2026-03-05 09:15:34'),
(264, 66, 'Nasarawa', '2026-03-05 09:15:35'),
(265, 66, 'Toto', '2026-03-05 09:15:35'),
(266, 66, 'Udege', '2026-03-05 09:15:35'),
(267, 67, 'Nasarawa Egon', '2026-03-05 09:15:35'),
(268, 67, 'Awe', '2026-03-05 09:15:35'),
(269, 67, 'Nasarawa Egon', '2026-03-05 09:15:35'),
(270, 67, 'Wamba', '2026-03-05 09:15:35'),
(271, 68, 'Obi', '2026-03-05 09:15:35'),
(272, 68, 'Awe', '2026-03-05 09:15:35'),
(273, 68, 'Doma', '2026-03-05 09:15:35'),
(274, 68, 'Obi', '2026-03-05 09:15:35'),
(275, 69, 'Toto', '2026-03-05 09:15:35'),
(276, 69, 'Gadabuke', '2026-03-05 09:15:35'),
(277, 69, 'Toto', '2026-03-05 09:15:35'),
(278, 69, 'Umaisha', '2026-03-05 09:15:35'),
(279, 70, 'Wamba', '2026-03-05 09:15:35'),
(280, 70, 'Awe', '2026-03-05 09:15:35'),
(281, 70, 'Gidan Waya', '2026-03-05 09:15:35'),
(282, 70, 'Wamba', '2026-03-05 09:15:35'),
(283, 71, 'Agaie', '2026-03-05 09:15:35'),
(284, 71, 'Agaie North', '2026-03-05 09:15:35'),
(285, 71, 'Agaie South', '2026-03-05 09:15:35'),
(286, 71, 'Katcha', '2026-03-05 09:15:35'),
(287, 72, 'Agwara', '2026-03-05 09:15:35'),
(288, 72, 'Agwara', '2026-03-05 09:15:35'),
(289, 72, 'Borgu', '2026-03-05 09:15:35'),
(290, 72, 'Mokwa', '2026-03-05 09:15:36'),
(291, 73, 'Bida', '2026-03-05 09:15:36'),
(292, 73, 'Bida North', '2026-03-05 09:15:36'),
(293, 73, 'Bida South', '2026-03-05 09:15:36'),
(294, 73, 'Ndako', '2026-03-05 09:15:36'),
(295, 74, 'Borgu', '2026-03-05 09:15:36'),
(296, 74, 'Borgu East', '2026-03-05 09:15:36'),
(297, 74, 'Borgu West', '2026-03-05 09:15:36'),
(298, 74, 'New Bussa', '2026-03-05 09:15:36'),
(299, 75, 'Bosso', '2026-03-05 09:15:36'),
(300, 75, 'Beji', '2026-03-05 09:15:36'),
(301, 75, 'Bosso', '2026-03-05 09:15:36'),
(302, 75, 'Maikunkele', '2026-03-05 09:15:36'),
(303, 76, 'Chanchaga', '2026-03-05 09:15:36'),
(304, 76, 'Chanchaga', '2026-03-05 09:15:36'),
(305, 76, 'Minna', '2026-03-05 09:15:36'),
(306, 76, 'Tudun Wada', '2026-03-05 09:15:36'),
(307, 77, 'Edati', '2026-03-05 09:15:36'),
(308, 77, 'Edati', '2026-03-05 09:15:36'),
(309, 77, 'Kuta', '2026-03-05 09:15:36'),
(310, 77, 'Nasko', '2026-03-05 09:15:36'),
(311, 78, 'Gbako', '2026-03-05 09:15:36'),
(312, 78, 'Doko', '2026-03-05 09:15:36'),
(313, 78, 'Gbako', '2026-03-05 09:15:36'),
(314, 78, 'Kuta', '2026-03-05 09:15:36'),
(315, 79, 'Gurara', '2026-03-05 09:15:36'),
(316, 79, 'Gurara', '2026-03-05 09:15:36'),
(317, 79, 'Izom', '2026-03-05 09:15:36'),
(318, 79, 'Lambata', '2026-03-05 09:15:36'),
(319, 80, 'Katcha', '2026-03-05 09:15:37'),
(320, 80, 'Katcha', '2026-03-05 09:15:37'),
(321, 80, 'Katcha East', '2026-03-05 09:15:37'),
(322, 80, 'Katcha West', '2026-03-05 09:15:37'),
(323, 81, 'Kontagora', '2026-03-05 09:15:37'),
(324, 81, 'Kontagora East', '2026-03-05 09:15:37'),
(325, 81, 'Kontagora West', '2026-03-05 09:15:37'),
(326, 81, 'Masuga', '2026-03-05 09:15:37'),
(327, 82, 'Lapai', '2026-03-05 09:15:37'),
(328, 82, 'Lapai', '2026-03-05 09:15:37'),
(329, 82, 'Muye', '2026-03-05 09:15:37'),
(330, 82, 'Tegina', '2026-03-05 09:15:37'),
(331, 83, 'Lavun', '2026-03-05 09:15:38'),
(332, 83, 'Kuta', '2026-03-05 09:15:38'),
(333, 83, 'Lavun', '2026-03-05 09:15:38'),
(334, 83, 'Mokwa', '2026-03-05 09:15:38'),
(335, 84, 'Magama', '2026-03-05 09:15:38'),
(336, 84, 'Ibbo', '2026-03-05 09:15:38'),
(337, 84, 'Magama', '2026-03-05 09:15:38'),
(338, 84, 'Nasko', '2026-03-05 09:15:38'),
(339, 85, 'Mariga', '2026-03-05 09:15:38'),
(340, 85, 'Bangi', '2026-03-05 09:15:38'),
(341, 85, 'Mariga', '2026-03-05 09:15:38'),
(342, 85, 'Tegina', '2026-03-05 09:15:38'),
(343, 86, 'Mashegu', '2026-03-05 09:15:38'),
(344, 86, 'Kontagora', '2026-03-05 09:15:38'),
(345, 86, 'Mashegu', '2026-03-05 09:15:38'),
(346, 86, 'Mokwa', '2026-03-05 09:15:38'),
(347, 87, 'Mokwa', '2026-03-05 09:15:38'),
(348, 87, 'Jebba', '2026-03-05 09:15:38'),
(349, 87, 'Mokwa', '2026-03-05 09:15:38'),
(350, 87, 'Mokwa South', '2026-03-05 09:15:38'),
(351, 88, 'Moya', '2026-03-05 09:15:39'),
(352, 88, 'Kuta', '2026-03-05 09:15:39'),
(353, 88, 'Moya', '2026-03-05 09:15:39'),
(354, 88, 'Nasko', '2026-03-05 09:15:39'),
(355, 89, 'Paikoro', '2026-03-05 09:15:39'),
(356, 89, 'Kuta', '2026-03-05 09:15:39'),
(357, 89, 'Paikoro', '2026-03-05 09:15:39'),
(358, 89, 'Tudun Wada', '2026-03-05 09:15:39'),
(359, 90, 'Rafi', '2026-03-05 09:15:39'),
(360, 90, 'Kagara', '2026-03-05 09:15:39'),
(361, 90, 'Rafi', '2026-03-05 09:15:39'),
(362, 90, 'Tegina', '2026-03-05 09:15:39'),
(363, 91, 'Rijau', '2026-03-05 09:15:40'),
(364, 91, 'Rijau', '2026-03-05 09:15:40'),
(365, 91, 'Sabon Gari', '2026-03-05 09:15:40'),
(366, 91, 'Tegina', '2026-03-05 09:15:40'),
(367, 92, 'Shiroro', '2026-03-05 09:15:40'),
(368, 92, 'Gurara', '2026-03-05 09:15:40'),
(369, 92, 'Kuta', '2026-03-05 09:15:40'),
(370, 92, 'Shiroro', '2026-03-05 09:15:40'),
(371, 93, 'Suleja', '2026-03-05 09:15:40'),
(372, 93, 'Madalla', '2026-03-05 09:15:40'),
(373, 93, 'Suleja', '2026-03-05 09:15:40'),
(374, 93, 'Zuma', '2026-03-05 09:15:40'),
(375, 94, 'Tafa', '2026-03-05 09:15:40'),
(376, 94, 'Garam', '2026-03-05 09:15:40'),
(377, 94, 'New Bwari', '2026-03-05 09:15:40'),
(378, 94, 'Tafa', '2026-03-05 09:15:40'),
(379, 95, 'Wushishi', '2026-03-05 09:15:40'),
(380, 95, 'Kontagora', '2026-03-05 09:15:40'),
(381, 95, 'Mokwa', '2026-03-05 09:15:40'),
(382, 95, 'Wushishi', '2026-03-05 09:15:41'),
(383, 96, 'Barkin Ladi', '2026-03-05 09:15:41'),
(384, 96, 'Barkin Ladi', '2026-03-05 09:15:41'),
(385, 96, 'Gana Ropp', '2026-03-05 09:15:41'),
(386, 96, 'Heipang', '2026-03-05 09:15:41'),
(387, 97, 'Bokkos', '2026-03-05 09:15:41'),
(388, 97, 'Bokkos', '2026-03-05 09:15:41'),
(389, 97, 'Daffo', '2026-03-05 09:15:41'),
(390, 97, 'Mushere', '2026-03-05 09:15:41'),
(391, 98, 'Bassa', '2026-03-05 09:15:41'),
(392, 98, 'Bassa', '2026-03-05 09:15:41'),
(393, 98, 'Jebu', '2026-03-05 09:15:41'),
(394, 98, 'Miango', '2026-03-05 09:15:41'),
(395, 99, 'Jos East', '2026-03-05 09:15:41'),
(396, 99, 'Fobur', '2026-03-05 09:15:41'),
(397, 99, 'Jos East', '2026-03-05 09:15:42'),
(398, 99, 'Maigemu', '2026-03-05 09:15:42'),
(399, 100, 'Jos North', '2026-03-05 09:15:42'),
(400, 100, 'Angwan Rogo', '2026-03-05 09:15:42'),
(401, 100, 'Dutse Uku', '2026-03-05 09:15:42'),
(402, 100, 'Tudun Wada', '2026-03-05 09:15:42'),
(403, 101, 'Jos South', '2026-03-05 09:15:42'),
(404, 101, 'Bukuru', '2026-03-05 09:15:42'),
(405, 101, 'Du', '2026-03-05 09:15:42'),
(406, 101, 'Rayfield', '2026-03-05 09:15:42'),
(407, 102, 'Kanam', '2026-03-05 09:15:42'),
(408, 102, 'Dengi', '2026-03-05 09:15:42'),
(409, 102, 'Kanam', '2026-03-05 09:15:42'),
(410, 102, 'Wase', '2026-03-05 09:15:42'),
(411, 103, 'Kanke', '2026-03-05 09:15:42'),
(412, 103, 'Amper', '2026-03-05 09:15:42'),
(413, 103, 'Kanke', '2026-03-05 09:15:42'),
(414, 103, 'Kwam', '2026-03-05 09:15:42'),
(415, 104, 'Langtang North', '2026-03-05 09:15:42'),
(416, 104, 'Langtang', '2026-03-05 09:15:42'),
(417, 104, 'Mabudi', '2026-03-05 09:15:42'),
(418, 104, 'Zamko', '2026-03-05 09:15:42'),
(419, 105, 'Langtang South', '2026-03-05 09:15:42'),
(420, 105, 'Mabudi', '2026-03-05 09:15:42'),
(421, 105, 'Mikang', '2026-03-05 09:15:42'),
(422, 105, 'Piapung', '2026-03-05 09:15:42'),
(423, 106, 'Mangu', '2026-03-05 09:15:42'),
(424, 106, 'Chakfem', '2026-03-05 09:15:42'),
(425, 106, 'Mangu', '2026-03-05 09:15:42'),
(426, 106, 'Panyam', '2026-03-05 09:15:43'),
(427, 107, 'Mikang', '2026-03-05 09:15:43'),
(428, 107, 'Garkawa', '2026-03-05 09:15:43'),
(429, 107, 'Mikang', '2026-03-05 09:15:43'),
(430, 107, 'Tunkus', '2026-03-05 09:15:43'),
(431, 108, 'Pankshin', '2026-03-05 09:15:43'),
(432, 108, 'Amper', '2026-03-05 09:15:44'),
(433, 108, 'Kombun', '2026-03-05 09:15:44'),
(434, 108, 'Pankshin', '2026-03-05 09:15:44'),
(435, 109, 'Qua\'an Pan', '2026-03-05 09:15:44'),
(436, 109, 'Kwall', '2026-03-05 09:15:44'),
(437, 109, 'Namso', '2026-03-05 09:15:44'),
(438, 109, 'Qua\'an Pan', '2026-03-05 09:15:44'),
(439, 110, 'Riyom', '2026-03-05 09:15:44'),
(440, 110, 'Bachit', '2026-03-05 09:15:44'),
(441, 110, 'Gana Ropp', '2026-03-05 09:15:44'),
(442, 110, 'Riyom', '2026-03-05 09:15:44'),
(443, 111, 'Shendam', '2026-03-05 09:15:44'),
(444, 111, 'Dokan Tofa', '2026-03-05 09:15:44'),
(445, 111, 'Shendam', '2026-03-05 09:15:44'),
(446, 111, 'Yelwa', '2026-03-05 09:15:44'),
(447, 112, 'Wase', '2026-03-05 09:15:44'),
(448, 112, 'Kanam', '2026-03-05 09:15:44'),
(449, 112, 'Lamde', '2026-03-05 09:15:44'),
(450, 112, 'Wase', '2026-03-05 09:15:45'),
(451, 113, 'Abaji', '2026-03-05 09:15:45'),
(452, 113, 'Abaji Central', '2026-03-05 09:15:45'),
(453, 113, 'Gurdi', '2026-03-05 09:15:45'),
(454, 113, 'Yaba', '2026-03-05 09:15:45'),
(455, 114, 'Bwari', '2026-03-05 09:15:45'),
(456, 114, 'Bwari Central', '2026-03-05 09:15:45'),
(457, 114, 'Dutse', '2026-03-05 09:15:45'),
(458, 114, 'Ushafa', '2026-03-05 09:15:45'),
(459, 115, 'Gwagwalada', '2026-03-05 09:15:45'),
(460, 115, 'Dobi', '2026-03-05 09:15:45'),
(461, 115, 'Gwagwalada', '2026-03-05 09:15:45'),
(462, 115, 'Iku', '2026-03-05 09:15:45'),
(463, 116, 'Kuje', '2026-03-05 09:15:45'),
(464, 116, 'Chibiri', '2026-03-05 09:15:45'),
(465, 116, 'Gbaupe', '2026-03-05 09:15:45'),
(466, 116, 'Kuje', '2026-03-05 09:15:45'),
(467, 117, 'Kwali', '2026-03-05 09:15:46'),
(468, 117, 'Kilankwa', '2026-03-05 09:15:46'),
(469, 117, 'Kwali', '2026-03-05 09:15:46'),
(470, 117, 'Yangoji', '2026-03-05 09:15:46'),
(471, 118, 'City Center', '2026-03-05 09:15:46'),
(472, 118, 'Garki', '2026-03-05 09:15:46'),
(473, 118, 'Maitama', '2026-03-05 09:15:46'),
(474, 118, 'Wuse', '2026-03-05 09:15:46'),
(475, 119, 'Demsa', '2026-03-05 09:15:46'),
(476, 119, 'Dilli', '2026-03-05 09:15:46'),
(477, 119, 'Gwamba', '2026-03-05 09:15:46'),
(478, 119, 'Numan', '2026-03-05 09:15:46'),
(479, 120, 'Fufore', '2026-03-05 09:15:47'),
(480, 120, 'Gurin', '2026-03-05 09:15:47'),
(481, 120, 'Malabu', '2026-03-05 09:15:47'),
(482, 120, 'Parmati', '2026-03-05 09:15:47'),
(483, 121, 'Ganye', '2026-03-05 09:15:47'),
(484, 121, 'Jaggu', '2026-03-05 09:15:47'),
(485, 121, 'Sugu', '2026-03-05 09:15:47'),
(486, 121, 'Toungo', '2026-03-05 09:15:47'),
(487, 122, 'Gayuk', '2026-03-05 09:15:47'),
(488, 122, 'Ganye', '2026-03-05 09:15:47'),
(489, 122, 'Gurin', '2026-03-05 09:15:47'),
(490, 122, 'Toungo', '2026-03-05 09:15:47'),
(491, 123, 'Gombi', '2026-03-05 09:15:47'),
(492, 123, 'Garkida', '2026-03-05 09:15:47'),
(493, 123, 'Gombi', '2026-03-05 09:15:47'),
(494, 123, 'Hong', '2026-03-05 09:15:47'),
(495, 124, 'Grie', '2026-03-05 09:15:47'),
(496, 124, 'Grie', '2026-03-05 09:15:47'),
(497, 124, 'Kwajiri', '2026-03-05 09:15:47'),
(498, 124, 'Shelleng', '2026-03-05 09:15:47'),
(499, 125, 'Hong', '2026-03-05 09:15:47'),
(500, 125, 'Garkida', '2026-03-05 09:15:47'),
(501, 125, 'Hong', '2026-03-05 09:15:47'),
(502, 125, 'Uba', '2026-03-05 09:15:47'),
(503, 126, 'Jada', '2026-03-05 09:15:47'),
(504, 126, 'Ganye', '2026-03-05 09:15:48'),
(505, 126, 'Jada', '2026-03-05 09:15:48'),
(506, 126, 'Toungo', '2026-03-05 09:15:48'),
(507, 127, 'Lamurde', '2026-03-05 09:15:48'),
(508, 127, 'Lamurde', '2026-03-05 09:15:48'),
(509, 127, 'Numan', '2026-03-05 09:15:48'),
(510, 127, 'Shelleng', '2026-03-05 09:15:48'),
(511, 128, 'Maiha', '2026-03-05 09:15:48'),
(512, 128, 'Maiha', '2026-03-05 09:15:48'),
(513, 128, 'Sorau', '2026-03-05 09:15:48'),
(514, 128, 'Yolde Pate', '2026-03-05 09:15:48'),
(515, 129, 'Michika', '2026-03-05 09:15:48'),
(516, 129, 'Bazza', '2026-03-05 09:15:48'),
(517, 129, 'Michika', '2026-03-05 09:15:48'),
(518, 129, 'Uba', '2026-03-05 09:15:48'),
(519, 130, 'Mubi North', '2026-03-05 09:15:48'),
(520, 130, 'Mubi', '2026-03-05 09:15:48'),
(521, 130, 'Mubi North', '2026-03-05 09:15:48'),
(522, 130, 'Yelwa', '2026-03-05 09:15:48'),
(523, 131, 'Mubi South', '2026-03-05 09:15:48'),
(524, 131, 'Mubi', '2026-03-05 09:15:48'),
(525, 131, 'Mubi South', '2026-03-05 09:15:48'),
(526, 131, 'Yelwa', '2026-03-05 09:15:48'),
(527, 132, 'Numan', '2026-03-05 09:15:48'),
(528, 132, 'Demsa', '2026-03-05 09:15:48'),
(529, 132, 'Lamurde', '2026-03-05 09:15:48'),
(530, 132, 'Numan', '2026-03-05 09:15:49'),
(531, 133, 'Shelleng', '2026-03-05 09:15:49'),
(532, 133, 'Grie', '2026-03-05 09:15:49'),
(533, 133, 'Lamurde', '2026-03-05 09:15:49'),
(534, 133, 'Shelleng', '2026-03-05 09:15:49'),
(535, 134, 'Song', '2026-03-05 09:15:49'),
(536, 134, 'Gombi', '2026-03-05 09:15:49'),
(537, 134, 'Song', '2026-03-05 09:15:49'),
(538, 134, 'Yolde Pate', '2026-03-05 09:15:49'),
(539, 135, 'Toungo', '2026-03-05 09:15:49'),
(540, 135, 'Ganye', '2026-03-05 09:15:49'),
(541, 135, 'Jada', '2026-03-05 09:15:49'),
(542, 135, 'Toungo', '2026-03-05 09:15:49'),
(543, 136, 'Yola North', '2026-03-05 09:15:49'),
(544, 136, 'Yola', '2026-03-05 09:15:49'),
(545, 136, 'Yola North', '2026-03-05 09:15:50'),
(546, 136, 'Yolde Pate', '2026-03-05 09:15:50'),
(547, 137, 'Yola South', '2026-03-05 09:15:50'),
(548, 137, 'Yola', '2026-03-05 09:15:50'),
(549, 137, 'Yola South', '2026-03-05 09:15:50'),
(550, 137, 'Yolde Pate', '2026-03-05 09:15:50'),
(551, 138, 'Alkaleri', '2026-03-05 09:15:50'),
(552, 138, 'Alkaleri', '2026-03-05 09:15:50'),
(553, 138, 'Duguri', '2026-03-05 09:15:50'),
(554, 138, 'Yalo', '2026-03-05 09:15:50'),
(555, 139, 'Bauchi', '2026-03-05 09:15:50'),
(556, 139, 'Bauchi', '2026-03-05 09:15:50'),
(557, 139, 'Dass', '2026-03-05 09:15:50'),
(558, 139, 'Toro', '2026-03-05 09:15:50'),
(559, 140, 'Bogoro', '2026-03-05 09:15:51'),
(560, 140, 'Bogoro', '2026-03-05 09:15:51'),
(561, 140, 'Dass', '2026-03-05 09:15:51'),
(562, 140, 'Toro', '2026-03-05 09:15:51'),
(563, 141, 'Damban', '2026-03-05 09:15:51'),
(564, 141, 'Damban', '2026-03-05 09:15:51'),
(565, 141, 'Giade', '2026-03-05 09:15:51'),
(566, 141, 'Katagum', '2026-03-05 09:15:51'),
(567, 142, 'Dass', '2026-03-05 09:15:51'),
(568, 142, 'Bauchi', '2026-03-05 09:15:51'),
(569, 142, 'Dass', '2026-03-05 09:15:51'),
(570, 142, 'Toro', '2026-03-05 09:15:51'),
(571, 143, 'Gamawa', '2026-03-05 09:15:51'),
(572, 143, 'Gamawa', '2026-03-05 09:15:52'),
(573, 143, 'Katagum', '2026-03-05 09:15:52'),
(574, 143, 'Zaki', '2026-03-05 09:15:52'),
(575, 144, 'Ganjuwa', '2026-03-05 09:15:52'),
(576, 144, 'Bauchi', '2026-03-05 09:15:52'),
(577, 144, 'Ganjuwa', '2026-03-05 09:15:52'),
(578, 144, 'Toro', '2026-03-05 09:15:52'),
(579, 145, 'Giade', '2026-03-05 09:15:52'),
(580, 145, 'Giade', '2026-03-05 09:15:52'),
(581, 145, 'Katagum', '2026-03-05 09:15:52'),
(582, 145, 'Zaki', '2026-03-05 09:15:52'),
(583, 146, 'Itas', '2026-03-05 09:15:52'),
(584, 146, 'Gadau', '2026-03-05 09:15:52'),
(585, 146, 'Itas/Gadau', '2026-03-05 09:15:52'),
(586, 146, 'Katagum', '2026-03-05 09:15:52'),
(587, 147, 'Jama\'are', '2026-03-05 09:15:52'),
(588, 147, 'Jama\'are', '2026-03-05 09:15:52'),
(589, 147, 'Katagum', '2026-03-05 09:15:53'),
(590, 147, 'Misau', '2026-03-05 09:15:53'),
(591, 148, 'Katagum', '2026-03-05 09:15:53'),
(592, 148, 'Azare', '2026-03-05 09:15:53'),
(593, 148, 'Katagum', '2026-03-05 09:15:53'),
(594, 148, 'Zaki', '2026-03-05 09:15:53'),
(595, 149, 'Kirfi', '2026-03-05 09:15:53'),
(596, 149, 'Bauchi', '2026-03-05 09:15:53'),
(597, 149, 'Kirfi', '2026-03-05 09:15:53'),
(598, 149, 'Toro', '2026-03-05 09:15:53'),
(599, 150, 'Misau', '2026-03-05 09:15:53'),
(600, 150, 'Jama\'are', '2026-03-05 09:15:53'),
(601, 150, 'Misau', '2026-03-05 09:15:53'),
(602, 150, 'Shira', '2026-03-05 09:15:53'),
(603, 151, 'Ningi', '2026-03-05 09:15:53'),
(604, 151, 'Bauchi', '2026-03-05 09:15:53'),
(605, 151, 'Ningi', '2026-03-05 09:15:53'),
(606, 151, 'Toro', '2026-03-05 09:15:53'),
(607, 152, 'Shira', '2026-03-05 09:15:53'),
(608, 152, 'Misau', '2026-03-05 09:15:53'),
(609, 152, 'Shira', '2026-03-05 09:15:54'),
(610, 152, 'Toro', '2026-03-05 09:15:54'),
(611, 153, 'Tafawa Balewa', '2026-03-05 09:15:54'),
(612, 153, 'Bogoro', '2026-03-05 09:15:54'),
(613, 153, 'Dass', '2026-03-05 09:15:54'),
(614, 153, 'Toro', '2026-03-05 09:15:54'),
(615, 154, 'Toro', '2026-03-05 09:15:54'),
(616, 154, 'Bauchi', '2026-03-05 09:15:54'),
(617, 154, 'Dass', '2026-03-05 09:15:54'),
(618, 154, 'Toro', '2026-03-05 09:15:54'),
(619, 155, 'Warji', '2026-03-05 09:15:54'),
(620, 155, 'Bauchi', '2026-03-05 09:15:54'),
(621, 155, 'Ganjuwa', '2026-03-05 09:15:54'),
(622, 155, 'Toro', '2026-03-05 09:15:54'),
(623, 156, 'Zaki', '2026-03-05 09:15:54'),
(624, 156, 'Gamawa', '2026-03-05 09:15:55'),
(625, 156, 'Katagum', '2026-03-05 09:15:55'),
(626, 156, 'Zaki', '2026-03-05 09:15:55'),
(627, 157, 'Abadam', '2026-03-05 09:15:56'),
(628, 157, 'Baga', '2026-03-05 09:15:56'),
(629, 157, 'Monguno', '2026-03-05 09:15:56'),
(630, 158, 'Askira', '2026-03-05 09:15:56'),
(631, 158, 'Uba', '2026-03-05 09:15:56'),
(632, 158, 'Askira/Uba', '2026-03-05 09:15:56'),
(633, 159, 'Bama', '2026-03-05 09:15:56'),
(634, 159, 'Bama', '2026-03-05 09:15:56'),
(635, 159, 'Gwoza', '2026-03-05 09:15:56'),
(636, 159, 'Konduga', '2026-03-05 09:15:56'),
(637, 160, 'Bayo', '2026-03-05 09:15:56'),
(638, 160, 'Bayo', '2026-03-05 09:15:56'),
(639, 160, 'Biwi', '2026-03-05 09:15:56'),
(640, 160, 'Kwaya Kusar', '2026-03-05 09:15:57'),
(641, 161, 'Biu', '2026-03-05 09:15:57'),
(642, 161, 'Biu', '2026-03-05 09:15:57'),
(643, 161, 'Kwaya Kusar', '2026-03-05 09:15:57'),
(644, 161, 'Shani', '2026-03-05 09:15:57'),
(645, 162, 'Chibok', '2026-03-05 09:15:57'),
(646, 162, 'Chibok', '2026-03-05 09:15:57'),
(647, 162, 'Damboa', '2026-03-05 09:15:57'),
(648, 162, 'Gwoza', '2026-03-05 09:15:57'),
(649, 163, 'Damboa', '2026-03-05 09:15:57'),
(650, 163, 'Chibok', '2026-03-05 09:15:58'),
(651, 163, 'Damboa', '2026-03-05 09:15:58'),
(652, 163, 'Konduga', '2026-03-05 09:15:58'),
(653, 164, 'Dikwa', '2026-03-05 09:15:58'),
(654, 164, 'Dikwa', '2026-03-05 09:15:58'),
(655, 164, 'Mafa', '2026-03-05 09:15:58'),
(656, 164, 'Ngala', '2026-03-05 09:15:58'),
(657, 165, 'Gubio', '2026-03-05 09:15:58'),
(658, 165, 'Gubio', '2026-03-05 09:15:58'),
(659, 165, 'Monguno', '2026-03-05 09:15:58'),
(660, 165, 'Nganzai', '2026-03-05 09:15:58'),
(661, 166, 'Guzamala', '2026-03-05 09:15:58'),
(662, 166, 'Gubio', '2026-03-05 09:15:58'),
(663, 166, 'Monguno', '2026-03-05 09:15:59'),
(664, 167, 'Gwoza', '2026-03-05 09:15:59'),
(665, 167, 'Bama', '2026-03-05 09:15:59'),
(666, 167, 'Chibok', '2026-03-05 09:15:59'),
(667, 167, 'Gwoza', '2026-03-05 09:15:59'),
(668, 168, 'Hawul', '2026-03-05 09:15:59'),
(669, 168, 'Biu', '2026-03-05 09:16:00'),
(670, 168, 'Hawul', '2026-03-05 09:16:00'),
(671, 168, 'Shani', '2026-03-05 09:16:00'),
(672, 169, 'Jere', '2026-03-05 09:16:00'),
(673, 169, 'Konduga', '2026-03-05 09:16:00'),
(674, 169, 'Maiduguri', '2026-03-05 09:16:00'),
(675, 170, 'Kaga', '2026-03-05 09:16:00'),
(676, 170, 'Bama', '2026-03-05 09:16:00'),
(677, 170, 'Damboa', '2026-03-05 09:16:00'),
(678, 170, 'Konduga', '2026-03-05 09:16:00'),
(679, 171, 'Kala', '2026-03-05 09:16:00'),
(680, 171, 'Balge', '2026-03-05 09:16:00'),
(681, 171, 'Mafa', '2026-03-05 09:16:00'),
(682, 171, 'Ngala', '2026-03-05 09:16:00'),
(683, 172, 'Konduga', '2026-03-05 09:16:00'),
(684, 172, 'Bama', '2026-03-05 09:16:01'),
(685, 172, 'Damboa', '2026-03-05 09:16:01'),
(686, 172, 'Maiduguri', '2026-03-05 09:16:01'),
(687, 173, 'Kukawa', '2026-03-05 09:16:01'),
(688, 173, 'Baga', '2026-03-05 09:16:01'),
(689, 173, 'Monguno', '2026-03-05 09:16:01'),
(690, 174, 'Kwaya Kusar', '2026-03-05 09:16:01'),
(691, 174, 'Biu', '2026-03-05 09:16:01'),
(692, 174, 'Bayo', '2026-03-05 09:16:01'),
(693, 174, 'Shani', '2026-03-05 09:16:01'),
(694, 175, 'Mafa', '2026-03-05 09:16:01'),
(695, 175, 'Dikwa', '2026-03-05 09:16:01'),
(696, 175, 'Konduga', '2026-03-05 09:16:01'),
(697, 175, 'Maiduguri', '2026-03-05 09:16:01'),
(698, 176, 'Magumeri', '2026-03-05 09:16:01'),
(699, 176, 'Gubio', '2026-03-05 09:16:01'),
(700, 176, 'Maiduguri', '2026-03-05 09:16:01'),
(701, 176, 'Monguno', '2026-03-05 09:16:01'),
(702, 177, 'Maiduguri', '2026-03-05 09:16:01'),
(703, 177, 'Jere', '2026-03-05 09:16:02'),
(704, 177, 'Konduga', '2026-03-05 09:16:02'),
(705, 177, 'Mafa', '2026-03-05 09:16:02'),
(706, 178, 'Marte', '2026-03-05 09:16:02'),
(707, 178, 'Baga', '2026-03-05 09:16:02'),
(708, 178, 'Monguno', '2026-03-05 09:16:02'),
(709, 179, 'Mobbar', '2026-03-05 09:16:02'),
(710, 179, 'Baga', '2026-03-05 09:16:02'),
(711, 179, 'Monguno', '2026-03-05 09:16:02'),
(712, 180, 'Monguno', '2026-03-05 09:16:02'),
(713, 180, 'Baga', '2026-03-05 09:16:02'),
(714, 180, 'Gubio', '2026-03-05 09:16:02'),
(715, 180, 'Marte', '2026-03-05 09:16:02'),
(716, 181, 'Ngala', '2026-03-05 09:16:02'),
(717, 181, 'Dikwa', '2026-03-05 09:16:02'),
(718, 181, 'Kala/Balge', '2026-03-05 09:16:02'),
(719, 181, 'Mafa', '2026-03-05 09:16:02'),
(720, 182, 'Nganzai', '2026-03-05 09:16:02'),
(721, 182, 'Gubio', '2026-03-05 09:16:02'),
(722, 182, 'Maiduguri', '2026-03-05 09:16:02'),
(723, 182, 'Monguno', '2026-03-05 09:16:02'),
(724, 183, 'Shani', '2026-03-05 09:16:03'),
(725, 183, 'Biu', '2026-03-05 09:16:03'),
(726, 183, 'Hawul', '2026-03-05 09:16:03'),
(727, 183, 'Kwaya Kusar', '2026-03-05 09:16:03'),
(728, 184, 'Akko', '2026-03-05 09:16:03'),
(729, 184, 'Akko', '2026-03-05 09:16:03'),
(730, 184, 'Gombe', '2026-03-05 09:16:03'),
(731, 184, 'Kaltungo', '2026-03-05 09:16:03'),
(732, 185, 'Balanga', '2026-03-05 09:16:03'),
(733, 185, 'Balanga', '2026-03-05 09:16:03'),
(734, 185, 'Kaltungo', '2026-03-05 09:16:03'),
(735, 185, 'Shongom', '2026-03-05 09:16:04'),
(736, 186, 'Billiri', '2026-03-05 09:16:04'),
(737, 186, 'Billiri', '2026-03-05 09:16:04'),
(738, 186, 'Kaltungo', '2026-03-05 09:16:04'),
(739, 186, 'Shongom', '2026-03-05 09:16:04'),
(740, 187, 'Dukku', '2026-03-05 09:16:05'),
(741, 187, 'Dukku', '2026-03-05 09:16:05'),
(742, 187, 'Funakaye', '2026-03-05 09:16:05'),
(743, 187, 'Nafada', '2026-03-05 09:16:05'),
(744, 188, 'Funakaye', '2026-03-05 09:16:05'),
(745, 188, 'Dukku', '2026-03-05 09:16:05'),
(746, 188, 'Funakaye', '2026-03-05 09:16:05'),
(747, 188, 'Nafada', '2026-03-05 09:16:05'),
(748, 189, 'Gombe', '2026-03-05 09:16:05'),
(749, 189, 'Akko', '2026-03-05 09:16:05'),
(750, 189, 'Gombe', '2026-03-05 09:16:05'),
(751, 189, 'Kaltungo', '2026-03-05 09:16:05'),
(752, 190, 'Kaltungo', '2026-03-05 09:16:05'),
(753, 190, 'Akko', '2026-03-05 09:16:06'),
(754, 190, 'Balanga', '2026-03-05 09:16:06'),
(755, 190, 'Billiri', '2026-03-05 09:16:06'),
(756, 191, 'Kwami', '2026-03-05 09:16:06'),
(757, 191, 'Dukku', '2026-03-05 09:16:06'),
(758, 191, 'Funakaye', '2026-03-05 09:16:06'),
(759, 191, 'Gombe', '2026-03-05 09:16:06'),
(760, 192, 'Nafada', '2026-03-05 09:16:06'),
(761, 192, 'Dukku', '2026-03-05 09:16:06'),
(762, 192, 'Funakaye', '2026-03-05 09:16:06'),
(763, 192, 'Nafada', '2026-03-05 09:16:06'),
(764, 193, 'Shongom', '2026-03-05 09:16:06'),
(765, 193, 'Balanga', '2026-03-05 09:16:06'),
(766, 193, 'Billiri', '2026-03-05 09:16:07'),
(767, 193, 'Kaltungo', '2026-03-05 09:16:07'),
(768, 194, 'Yamaltu', '2026-03-05 09:16:07'),
(769, 194, 'Deba', '2026-03-05 09:16:07'),
(770, 194, 'Funakaye', '2026-03-05 09:16:07'),
(771, 194, 'Gombe', '2026-03-05 09:16:07'),
(772, 195, 'Ardo Kola', '2026-03-05 09:16:08'),
(773, 195, 'Ardo Kola', '2026-03-05 09:16:08'),
(774, 195, 'Jalingo', '2026-03-05 09:16:08'),
(775, 195, 'Lau', '2026-03-05 09:16:08'),
(776, 196, 'Bali', '2026-03-05 09:16:08'),
(777, 196, 'Bali', '2026-03-05 09:16:08'),
(778, 196, 'Gashaka', '2026-03-05 09:16:08'),
(779, 196, 'Sardauna', '2026-03-05 09:16:08'),
(780, 197, 'Donga', '2026-03-05 09:16:08'),
(781, 197, 'Donga', '2026-03-05 09:16:08'),
(782, 197, 'Takum', '2026-03-05 09:16:08'),
(783, 197, 'Wukari', '2026-03-05 09:16:08'),
(784, 198, 'Gashaka', '2026-03-05 09:16:09'),
(785, 198, 'Bali', '2026-03-05 09:16:09'),
(786, 198, 'Gashaka', '2026-03-05 09:16:09'),
(787, 198, 'Sardauna', '2026-03-05 09:16:09'),
(788, 199, 'Gassol', '2026-03-05 09:16:09'),
(789, 199, 'Bali', '2026-03-05 09:16:09'),
(790, 199, 'Gashaka', '2026-03-05 09:16:09'),
(791, 199, 'Jalingo', '2026-03-05 09:16:09'),
(792, 200, 'Ibi', '2026-03-05 09:16:09'),
(793, 200, 'Ibi', '2026-03-05 09:16:09'),
(794, 200, 'Wukari', '2026-03-05 09:16:09'),
(795, 200, 'Takum', '2026-03-05 09:16:09'),
(796, 201, 'Jalingo', '2026-03-05 09:16:09'),
(797, 201, 'Ardo Kola', '2026-03-05 09:16:09'),
(798, 201, 'Jalingo', '2026-03-05 09:16:10'),
(799, 201, 'Lau', '2026-03-05 09:16:10'),
(800, 202, 'Karim Lamido', '2026-03-05 09:16:10'),
(801, 202, 'Lau', '2026-03-05 09:16:10'),
(802, 202, 'Wukari', '2026-03-05 09:16:10'),
(803, 203, 'Kurmi', '2026-03-05 09:16:10'),
(804, 203, 'Bali', '2026-03-05 09:16:10'),
(805, 203, 'Sardauna', '2026-03-05 09:16:10'),
(806, 203, 'Takum', '2026-03-05 09:16:10'),
(807, 204, 'Lau', '2026-03-05 09:16:10'),
(808, 204, 'Ardo Kola', '2026-03-05 09:16:10'),
(809, 204, 'Jalingo', '2026-03-05 09:16:10'),
(810, 204, 'Karim Lamido', '2026-03-05 09:16:10'),
(811, 205, 'Sardauna', '2026-03-05 09:16:10'),
(812, 205, 'Bali', '2026-03-05 09:16:10'),
(813, 205, 'Gashaka', '2026-03-05 09:16:10'),
(814, 205, 'Kurmi', '2026-03-05 09:16:10'),
(815, 206, 'Takum', '2026-03-05 09:16:11'),
(816, 206, 'Donga', '2026-03-05 09:16:11'),
(817, 206, 'Ibi', '2026-03-05 09:16:11'),
(818, 206, 'Ussa', '2026-03-05 09:16:11'),
(819, 206, 'Wukari', '2026-03-05 09:16:11'),
(820, 207, 'Ussa', '2026-03-05 09:16:11'),
(821, 207, 'Takum', '2026-03-05 09:16:11'),
(822, 207, 'Wukari', '2026-03-05 09:16:11'),
(823, 208, 'Wukari', '2026-03-05 09:16:11'),
(824, 208, 'Donga', '2026-03-05 09:16:11'),
(825, 208, 'Ibi', '2026-03-05 09:16:11'),
(826, 208, 'Takum', '2026-03-05 09:16:11'),
(827, 209, 'Yorro', '2026-03-05 09:16:11'),
(828, 209, 'Jalingo', '2026-03-05 09:16:11'),
(829, 209, 'Lau', '2026-03-05 09:16:11'),
(830, 210, 'Zing', '2026-03-05 09:16:11'),
(831, 210, 'Jalingo', '2026-03-05 09:16:11'),
(832, 210, 'Yorro', '2026-03-05 09:16:11'),
(833, 211, 'Bade', '2026-03-05 09:16:12'),
(834, 211, 'Bade', '2026-03-05 09:16:12'),
(835, 211, 'Jakusko', '2026-03-05 09:16:12'),
(836, 211, 'Nguru', '2026-03-05 09:16:12'),
(837, 212, 'Bursari', '2026-03-05 09:16:12'),
(838, 212, 'Bursari', '2026-03-05 09:16:12'),
(839, 212, 'Damaturu', '2026-03-05 09:16:12'),
(840, 212, 'Gujba', '2026-03-05 09:16:12'),
(841, 213, 'Damaturu', '2026-03-05 09:16:12'),
(842, 213, 'Bursari', '2026-03-05 09:16:13'),
(843, 213, 'Damaturu', '2026-03-05 09:16:13'),
(844, 213, 'Gujba', '2026-03-05 09:16:13'),
(845, 214, 'Fika', '2026-03-05 09:16:13'),
(846, 214, 'Fika', '2026-03-05 09:16:13'),
(847, 214, 'Fune', '2026-03-05 09:16:13'),
(848, 214, 'Potiskum', '2026-03-05 09:16:13'),
(849, 215, 'Fune', '2026-03-05 09:16:13'),
(850, 215, 'Damaturu', '2026-03-05 09:16:13'),
(851, 215, 'Fika', '2026-03-05 09:16:14'),
(852, 215, 'Potiskum', '2026-03-05 09:16:14'),
(853, 216, 'Geidam', '2026-03-05 09:16:14'),
(854, 216, 'Bursari', '2026-03-05 09:16:14'),
(855, 216, 'Damaturu', '2026-03-05 09:16:14'),
(856, 216, 'Yunusari', '2026-03-05 09:16:14'),
(857, 217, 'Gujba', '2026-03-05 09:16:14'),
(858, 217, 'Bursari', '2026-03-05 09:16:14'),
(859, 217, 'Damaturu', '2026-03-05 09:16:14'),
(860, 217, 'Gulani', '2026-03-05 09:16:14'),
(861, 218, 'Gulani', '2026-03-05 09:16:14'),
(862, 218, 'Gujba', '2026-03-05 09:16:14'),
(863, 218, 'Tarmuwa', '2026-03-05 09:16:14'),
(864, 218, 'Yunusari', '2026-03-05 09:16:14'),
(865, 219, 'Jakusko', '2026-03-05 09:16:15'),
(866, 219, 'Bade', '2026-03-05 09:16:15'),
(867, 219, 'Nguru', '2026-03-05 09:16:15'),
(868, 220, 'Karasuwa', '2026-03-05 09:16:15'),
(869, 220, 'Bade', '2026-03-05 09:16:15'),
(870, 220, 'Machina', '2026-03-05 09:16:15'),
(871, 220, 'Nguru', '2026-03-05 09:16:15'),
(872, 221, 'Machina', '2026-03-05 09:16:16'),
(873, 221, 'Karasuwa', '2026-03-05 09:16:16'),
(874, 221, 'Nguru', '2026-03-05 09:16:16'),
(875, 222, 'Nangere', '2026-03-05 09:16:16'),
(876, 222, 'Damaturu', '2026-03-05 09:16:16'),
(877, 222, 'Fune', '2026-03-05 09:16:16'),
(878, 222, 'Potiskum', '2026-03-05 09:16:16'),
(879, 223, 'Nguru', '2026-03-05 09:16:16'),
(880, 223, 'Bade', '2026-03-05 09:16:17'),
(881, 223, 'Jakusko', '2026-03-05 09:16:17'),
(882, 223, 'Karasuwa', '2026-03-05 09:16:17'),
(883, 223, 'Machina', '2026-03-05 09:16:17'),
(884, 224, 'Potiskum', '2026-03-05 09:16:17'),
(885, 224, 'Fika', '2026-03-05 09:16:17'),
(886, 224, 'Fune', '2026-03-05 09:16:17'),
(887, 224, 'Nangere', '2026-03-05 09:16:17'),
(888, 225, 'Tarmuwa', '2026-03-05 09:16:17'),
(889, 225, 'Damaturu', '2026-03-05 09:16:17'),
(890, 225, 'Gulani', '2026-03-05 09:16:17'),
(891, 225, 'Yunusari', '2026-03-05 09:16:17'),
(892, 226, 'Yunusari', '2026-03-05 09:16:17'),
(893, 226, 'Geidam', '2026-03-05 09:16:17'),
(894, 226, 'Gulani', '2026-03-05 09:16:18'),
(895, 226, 'Tarmuwa', '2026-03-05 09:16:18'),
(896, 227, 'Yusufari', '2026-03-05 09:16:18'),
(897, 227, 'Geidam', '2026-03-05 09:16:18'),
(898, 227, 'Yunusari', '2026-03-05 09:16:18'),
(899, 228, 'Auyo', '2026-03-05 09:16:18'),
(900, 228, 'Auyo', '2026-03-05 09:16:18'),
(901, 228, 'Hadejia', '2026-03-05 09:16:18'),
(902, 228, 'Kaugama', '2026-03-05 09:16:18'),
(903, 229, 'Babura', '2026-03-05 09:16:18'),
(904, 229, 'Babura', '2026-03-05 09:16:18'),
(905, 229, 'Kazaure', '2026-03-05 09:16:18'),
(906, 229, 'Maigatari', '2026-03-05 09:16:18'),
(907, 230, 'Birniwa', '2026-03-05 09:16:18'),
(908, 230, 'Birniwa', '2026-03-05 09:16:18'),
(909, 230, 'Hadejia', '2026-03-05 09:16:19'),
(910, 230, 'Kiri Kasamma', '2026-03-05 09:16:19'),
(911, 231, 'Birnin Kudu', '2026-03-05 09:16:19'),
(912, 231, 'Birnin Kudu', '2026-03-05 09:16:19'),
(913, 231, 'Dutse', '2026-03-05 09:16:19'),
(914, 231, 'Gwaram', '2026-03-05 09:16:19'),
(915, 232, 'Buji', '2026-03-05 09:16:19'),
(916, 232, 'Buji', '2026-03-05 09:16:19'),
(917, 232, 'Dutse', '2026-03-05 09:16:19'),
(918, 232, 'Gwaram', '2026-03-05 09:16:19'),
(919, 233, 'Dutse', '2026-03-05 09:16:20'),
(920, 233, 'Birnin Kudu', '2026-03-05 09:16:20'),
(921, 233, 'Buji', '2026-03-05 09:16:20'),
(922, 233, 'Gwaram', '2026-03-05 09:16:20'),
(923, 234, 'Gagarawa', '2026-03-05 09:16:20'),
(924, 234, 'Gagarawa', '2026-03-05 09:16:20'),
(925, 234, 'Dutse', '2026-03-05 09:16:20'),
(926, 234, 'Maigatari', '2026-03-05 09:16:20'),
(927, 235, 'Garki', '2026-03-05 09:16:20'),
(928, 235, 'Garki', '2026-03-05 09:16:20'),
(929, 235, 'Dutse', '2026-03-05 09:16:20'),
(930, 235, 'Kazaure', '2026-03-05 09:16:20'),
(931, 236, 'Gumel', '2026-03-05 09:16:20'),
(932, 236, 'Gumel', '2026-03-05 09:16:20'),
(933, 236, 'Maigatari', '2026-03-05 09:16:20'),
(934, 236, 'Sule Tankarkar', '2026-03-05 09:16:20'),
(935, 237, 'Guri', '2026-03-05 09:16:20'),
(936, 237, 'Guri', '2026-03-05 09:16:21'),
(937, 237, 'Hadejia', '2026-03-05 09:16:21'),
(938, 237, 'Kiri Kasamma', '2026-03-05 09:16:21'),
(939, 238, 'Gwaram', '2026-03-05 09:16:21'),
(940, 238, 'Birnin Kudu', '2026-03-05 09:16:21'),
(941, 238, 'Buji', '2026-03-05 09:16:21'),
(942, 238, 'Dutse', '2026-03-05 09:16:21'),
(943, 239, 'Gwiwa', '2026-03-05 09:16:21'),
(944, 239, 'Gwiwa', '2026-03-05 09:16:21'),
(945, 239, 'Kazaure', '2026-03-05 09:16:21'),
(946, 239, 'Roni', '2026-03-05 09:16:21'),
(947, 240, 'Hadejia', '2026-03-05 09:16:21'),
(948, 240, 'Auyo', '2026-03-05 09:16:21'),
(949, 240, 'Birniwa', '2026-03-05 09:16:22'),
(950, 240, 'Guri', '2026-03-05 09:16:22'),
(951, 240, 'Kiri Kasamma', '2026-03-05 09:16:22'),
(952, 241, 'Jahun', '2026-03-05 09:16:22'),
(953, 241, 'Jahun', '2026-03-05 09:16:22'),
(954, 241, 'Dutse', '2026-03-05 09:16:22'),
(955, 241, 'Miga', '2026-03-05 09:16:22'),
(956, 242, 'Kafin Hausa', '2026-03-05 09:16:22'),
(957, 242, 'Kafin Hausa', '2026-03-05 09:16:22'),
(958, 242, 'Hadejia', '2026-03-05 09:16:22'),
(959, 242, 'Jahun', '2026-03-05 09:16:22'),
(960, 243, 'Kaugama', '2026-03-05 09:16:22'),
(961, 243, 'Auyo', '2026-03-05 09:16:23'),
(962, 243, 'Hadejia', '2026-03-05 09:16:23'),
(963, 243, 'Kiri Kasamma', '2026-03-05 09:16:23'),
(964, 244, 'Kazaure', '2026-03-05 09:16:23'),
(965, 244, 'Babura', '2026-03-05 09:16:23'),
(966, 244, 'Garki', '2026-03-05 09:16:23'),
(967, 244, 'Gwiwa', '2026-03-05 09:16:23'),
(968, 244, 'Roni', '2026-03-05 09:16:23'),
(969, 245, 'Kiri Kasamma', '2026-03-05 09:16:23'),
(970, 245, 'Birniwa', '2026-03-05 09:16:23'),
(971, 245, 'Guri', '2026-03-05 09:16:23'),
(972, 245, 'Hadejia', '2026-03-05 09:16:23'),
(973, 246, 'Kiyawa', '2026-03-05 09:16:23'),
(974, 246, 'Kiyawa', '2026-03-05 09:16:23'),
(975, 246, 'Birnin Kudu', '2026-03-05 09:16:23'),
(976, 246, 'Dutse', '2026-03-05 09:16:23'),
(977, 247, 'Maigatari', '2026-03-05 09:16:23'),
(978, 247, 'Babura', '2026-03-05 09:16:23'),
(979, 247, 'Gagarawa', '2026-03-05 09:16:23'),
(980, 247, 'Gumel', '2026-03-05 09:16:24'),
(981, 248, 'Malam Madori', '2026-03-05 09:16:24'),
(982, 248, 'Hadejia', '2026-03-05 09:16:24'),
(983, 248, 'Kaugama', '2026-03-05 09:16:24'),
(984, 248, 'Kiri Kasamma', '2026-03-05 09:16:24'),
(985, 249, 'Miga', '2026-03-05 09:16:24'),
(986, 249, 'Jahun', '2026-03-05 09:16:24'),
(987, 249, 'Dutse', '2026-03-05 09:16:24'),
(988, 249, 'Kazaure', '2026-03-05 09:16:24'),
(989, 250, 'Ringim', '2026-03-05 09:16:24'),
(990, 250, 'Ringim', '2026-03-05 09:16:24'),
(991, 250, 'Jahun', '2026-03-05 09:16:24'),
(992, 250, 'Taura', '2026-03-05 09:16:25'),
(993, 251, 'Roni', '2026-03-05 09:16:25'),
(994, 251, 'Gwiwa', '2026-03-05 09:16:25'),
(995, 251, 'Kazaure', '2026-03-05 09:16:25'),
(996, 251, 'Roni', '2026-03-05 09:16:25'),
(997, 252, 'Sule Tankarkar', '2026-03-05 09:16:25'),
(998, 252, 'Gumel', '2026-03-05 09:16:25'),
(999, 252, 'Maigatari', '2026-03-05 09:16:25'),
(1000, 253, 'Taura', '2026-03-05 09:16:25'),
(1001, 253, 'Jahun', '2026-03-05 09:16:25'),
(1002, 253, 'Ringim', '2026-03-05 09:16:25'),
(1003, 254, 'Yankwashi', '2026-03-05 09:16:25'),
(1004, 254, 'Gwiwa', '2026-03-05 09:16:25'),
(1005, 254, 'Kazaure', '2026-03-05 09:16:25'),
(1006, 254, 'Roni', '2026-03-05 09:16:25'),
(1007, 255, 'Birnin Gwari', '2026-03-05 09:16:26'),
(1008, 255, 'Birnin Gwari', '2026-03-05 09:16:26'),
(1009, 255, 'Chikun', '2026-03-05 09:16:26'),
(1010, 255, 'Giwa', '2026-03-05 09:16:26'),
(1011, 256, 'Chikun', '2026-03-05 09:16:26'),
(1012, 256, 'Birnin Gwari', '2026-03-05 09:16:26'),
(1013, 256, 'Chikun', '2026-03-05 09:16:26'),
(1014, 256, 'Kaduna South', '2026-03-05 09:16:26'),
(1015, 257, 'Giwa', '2026-03-05 09:16:26'),
(1016, 257, 'Birnin Gwari', '2026-03-05 09:16:26'),
(1017, 257, 'Igabi', '2026-03-05 09:16:26'),
(1018, 257, 'Kaduna North', '2026-03-05 09:16:27'),
(1019, 258, 'Igabi', '2026-03-05 09:16:27'),
(1020, 258, 'Giwa', '2026-03-05 09:16:27'),
(1021, 258, 'Igabi', '2026-03-05 09:16:27'),
(1022, 258, 'Kaduna North', '2026-03-05 09:16:27'),
(1023, 259, 'Ikara', '2026-03-05 09:16:27'),
(1024, 259, 'Ikara', '2026-03-05 09:16:27'),
(1025, 259, 'Kubau', '2026-03-05 09:16:27'),
(1026, 259, 'Zaria', '2026-03-05 09:16:27'),
(1027, 260, 'Jaba', '2026-03-05 09:16:27'),
(1028, 260, 'Jaba', '2026-03-05 09:16:27'),
(1029, 260, 'Kachia', '2026-03-05 09:16:27'),
(1030, 260, 'Kagarko', '2026-03-05 09:16:28'),
(1031, 261, 'Jema\'a', '2026-03-05 09:16:28'),
(1032, 261, 'Jema\'a', '2026-03-05 09:16:28'),
(1033, 261, 'Kachia', '2026-03-05 09:16:28'),
(1034, 261, 'Kaura', '2026-03-05 09:16:28'),
(1035, 262, 'Kachia', '2026-03-05 09:16:28'),
(1036, 262, 'Jaba', '2026-03-05 09:16:28'),
(1037, 262, 'Kachia', '2026-03-05 09:16:28'),
(1038, 262, 'Kagarko', '2026-03-05 09:16:28'),
(1039, 263, 'Kaduna North', '2026-03-05 09:16:28'),
(1040, 263, 'Giwa', '2026-03-05 09:16:28'),
(1041, 263, 'Igabi', '2026-03-05 09:16:28'),
(1042, 263, 'Kaduna North', '2026-03-05 09:16:28'),
(1043, 264, 'Kaduna South', '2026-03-05 09:16:28'),
(1044, 264, 'Chikun', '2026-03-05 09:16:28'),
(1045, 264, 'Kaduna South', '2026-03-05 09:16:28'),
(1046, 265, 'Kagarko', '2026-03-05 09:16:29'),
(1047, 265, 'Jaba', '2026-03-05 09:16:29'),
(1048, 265, 'Kachia', '2026-03-05 09:16:29'),
(1049, 265, 'Kagarko', '2026-03-05 09:16:29'),
(1050, 266, 'Kajuru', '2026-03-05 09:16:29'),
(1051, 266, 'Chikun', '2026-03-05 09:16:29'),
(1052, 266, 'Kajuru', '2026-03-05 09:16:29'),
(1053, 266, 'Kaduna South', '2026-03-05 09:16:29'),
(1054, 267, 'Kaura', '2026-03-05 09:16:29'),
(1055, 267, 'Jema\'a', '2026-03-05 09:16:29'),
(1056, 267, 'Kachia', '2026-03-05 09:16:29'),
(1057, 267, 'Kaura', '2026-03-05 09:16:29'),
(1058, 268, 'Kauru', '2026-03-05 09:16:29'),
(1059, 268, 'Kauru', '2026-03-05 09:16:29'),
(1060, 268, 'Kubau', '2026-03-05 09:16:30'),
(1061, 268, 'Zaria', '2026-03-05 09:16:30'),
(1062, 269, 'Kubau', '2026-03-05 09:16:30'),
(1063, 269, 'Ikara', '2026-03-05 09:16:30'),
(1064, 269, 'Kubau', '2026-03-05 09:16:30'),
(1065, 269, 'Zaria', '2026-03-05 09:16:30'),
(1066, 270, 'Kudan', '2026-03-05 09:16:30'),
(1067, 270, 'Giwa', '2026-03-05 09:16:30'),
(1068, 270, 'Ikara', '2026-03-05 09:16:30'),
(1069, 270, 'Zaria', '2026-03-05 09:16:30'),
(1070, 271, 'Lere', '2026-03-05 09:16:30'),
(1071, 271, 'Lere', '2026-03-05 09:16:31'),
(1072, 271, 'Kubau', '2026-03-05 09:16:31'),
(1073, 271, 'Zaria', '2026-03-05 09:16:31'),
(1074, 272, 'Makarfi', '2026-03-05 09:16:31'),
(1075, 272, 'Ikara', '2026-03-05 09:16:31'),
(1076, 272, 'Kubau', '2026-03-05 09:16:31'),
(1077, 272, 'Zaria', '2026-03-05 09:16:31'),
(1078, 273, 'Sabon Gari', '2026-03-05 09:16:31'),
(1079, 273, 'Giwa', '2026-03-05 09:16:31'),
(1080, 273, 'Igabi', '2026-03-05 09:16:31'),
(1081, 273, 'Zaria', '2026-03-05 09:16:31'),
(1082, 274, 'Sanga', '2026-03-05 09:16:32'),
(1083, 274, 'Jaba', '2026-03-05 09:16:32'),
(1084, 274, 'Kachia', '2026-03-05 09:16:32'),
(1085, 274, 'Kagarko', '2026-03-05 09:16:32'),
(1086, 275, 'Soba', '2026-03-05 09:16:32'),
(1087, 275, 'Ikara', '2026-03-05 09:16:32'),
(1088, 275, 'Kubau', '2026-03-05 09:16:32'),
(1089, 275, 'Zaria', '2026-03-05 09:16:32'),
(1090, 276, 'Zangon Kataf', '2026-03-05 09:16:32'),
(1091, 276, 'Jema\'a', '2026-03-05 09:16:32'),
(1092, 276, 'Kachia', '2026-03-05 09:16:32'),
(1093, 276, 'Kaura', '2026-03-05 09:16:32'),
(1094, 277, 'Zaria', '2026-03-05 09:16:33'),
(1095, 277, 'Giwa', '2026-03-05 09:16:33'),
(1096, 277, 'Igabi', '2026-03-05 09:16:33'),
(1097, 277, 'Sabon Gari', '2026-03-05 09:16:33'),
(1098, 277, 'Zaria', '2026-03-05 09:16:33'),
(1099, 278, 'Albasu', '2026-03-05 09:16:33'),
(1100, 278, 'Albasu', '2026-03-05 09:16:33'),
(1101, 278, 'Gaya', '2026-03-05 09:16:33'),
(1102, 278, 'Takai', '2026-03-05 09:16:33'),
(1103, 279, 'Bagwai', '2026-03-05 09:16:33'),
(1104, 279, 'Bagwai', '2026-03-05 09:16:33'),
(1105, 279, 'Bichi', '2026-03-05 09:16:33'),
(1106, 279, 'Kunchi', '2026-03-05 09:16:33'),
(1107, 280, 'Bebeji', '2026-03-05 09:16:34'),
(1108, 280, 'Bebeji', '2026-03-05 09:16:34'),
(1109, 280, 'Kiru', '2026-03-05 09:16:34'),
(1110, 280, 'Rano', '2026-03-05 09:16:34'),
(1111, 281, 'Bichi', '2026-03-05 09:16:34'),
(1112, 281, 'Bagwai', '2026-03-05 09:16:34'),
(1113, 281, 'Bichi', '2026-03-05 09:16:34'),
(1114, 281, 'Kunchi', '2026-03-05 09:16:34'),
(1115, 282, 'Bunkure', '2026-03-05 09:16:34'),
(1116, 282, 'Bunkure', '2026-03-05 09:16:34'),
(1117, 282, 'Kura', '2026-03-05 09:16:34'),
(1118, 282, 'Rano', '2026-03-05 09:16:34'),
(1119, 283, 'Dala', '2026-03-05 09:16:35'),
(1120, 283, 'Dala', '2026-03-05 09:16:35'),
(1121, 283, 'Fagge', '2026-03-05 09:16:35'),
(1122, 283, 'Gwale', '2026-03-05 09:16:35'),
(1123, 284, 'Dambatta', '2026-03-05 09:16:36'),
(1124, 284, 'Dambatta', '2026-03-05 09:16:36'),
(1125, 284, 'Makoda', '2026-03-05 09:16:36'),
(1126, 284, 'Minjibir', '2026-03-05 09:16:36'),
(1127, 285, 'Dawakin Kudu', '2026-03-05 09:16:36'),
(1128, 285, 'Dawakin Kudu', '2026-03-05 09:16:36'),
(1129, 285, 'Gwarzo', '2026-03-05 09:16:36'),
(1130, 285, 'Tofa', '2026-03-05 09:16:36'),
(1131, 286, 'Dawakin Tofa', '2026-03-05 09:16:36'),
(1132, 286, 'Dawakin Tofa', '2026-03-05 09:16:36'),
(1133, 286, 'Gwarzo', '2026-03-05 09:16:36'),
(1134, 286, 'Tofa', '2026-03-05 09:16:36'),
(1135, 287, 'Doguwa', '2026-03-05 09:16:36'),
(1136, 287, 'Doguwa', '2026-03-05 09:16:36'),
(1137, 287, 'Kiru', '2026-03-05 09:16:37'),
(1138, 287, 'Rano', '2026-03-05 09:16:37'),
(1139, 288, 'Fagge', '2026-03-05 09:16:37'),
(1140, 288, 'Dala', '2026-03-05 09:16:37'),
(1141, 288, 'Fagge', '2026-03-05 09:16:37'),
(1142, 288, 'Gwale', '2026-03-05 09:16:37'),
(1143, 289, 'Gabasawa', '2026-03-05 09:16:37'),
(1144, 289, 'Gabasawa', '2026-03-05 09:16:37'),
(1145, 289, 'Gaya', '2026-03-05 09:16:37'),
(1146, 289, 'Takai', '2026-03-05 09:16:37'),
(1147, 290, 'Garko', '2026-03-05 09:16:37'),
(1148, 290, 'Garko', '2026-03-05 09:16:37'),
(1149, 290, 'Gaya', '2026-03-05 09:16:37'),
(1150, 290, 'Takai', '2026-03-05 09:16:37'),
(1151, 291, 'Garun Mallam', '2026-03-05 09:16:37'),
(1152, 291, 'Garun Mallam', '2026-03-05 09:16:37'),
(1153, 291, 'Kura', '2026-03-05 09:16:38'),
(1154, 291, 'Rano', '2026-03-05 09:16:38'),
(1155, 292, 'Gaya', '2026-03-05 09:16:38'),
(1156, 292, 'Albasu', '2026-03-05 09:16:38'),
(1157, 292, 'Gabasawa', '2026-03-05 09:16:38'),
(1158, 292, 'Garko', '2026-03-05 09:16:38'),
(1159, 292, 'Takai', '2026-03-05 09:16:38'),
(1160, 293, 'Gezawa', '2026-03-05 09:16:39'),
(1161, 293, 'Gezawa', '2026-03-05 09:16:39'),
(1162, 293, 'Dambatta', '2026-03-05 09:16:39'),
(1163, 293, 'Minjibir', '2026-03-05 09:16:39');
INSERT INTO `wards` (`id`, `lga_id`, `name`, `created_at`) VALUES
(1164, 294, 'Gwale', '2026-03-05 09:16:39'),
(1165, 294, 'Dala', '2026-03-05 09:16:39'),
(1166, 294, 'Fagge', '2026-03-05 09:16:39'),
(1167, 294, 'Gwale', '2026-03-05 09:16:39'),
(1168, 295, 'Gwarzo', '2026-03-05 09:16:39'),
(1169, 295, 'Dawakin Kudu', '2026-03-05 09:16:40'),
(1170, 295, 'Dawakin Tofa', '2026-03-05 09:16:40'),
(1171, 295, 'Gwarzo', '2026-03-05 09:16:40'),
(1172, 295, 'Tofa', '2026-03-05 09:16:40'),
(1173, 296, 'Kabo', '2026-03-05 09:16:41'),
(1174, 296, 'Kabo', '2026-03-05 09:16:41'),
(1175, 296, 'Kiru', '2026-03-05 09:16:41'),
(1176, 296, 'Rano', '2026-03-05 09:16:41'),
(1177, 297, 'Kano Municipal', '2026-03-05 09:16:41'),
(1178, 297, 'Dala', '2026-03-05 09:16:41'),
(1179, 297, 'Fagge', '2026-03-05 09:16:41'),
(1180, 297, 'Gwale', '2026-03-05 09:16:41'),
(1181, 297, 'Tarauni', '2026-03-05 09:16:41'),
(1182, 298, 'Karaye', '2026-03-05 09:16:41'),
(1183, 298, 'Karaye', '2026-03-05 09:16:41'),
(1184, 298, 'Kiru', '2026-03-05 09:16:41'),
(1185, 298, 'Rano', '2026-03-05 09:16:41'),
(1186, 299, 'Kibiya', '2026-03-05 09:16:42'),
(1187, 299, 'Kibiya', '2026-03-05 09:16:42'),
(1188, 299, 'Bunkure', '2026-03-05 09:16:42'),
(1189, 299, 'Kura', '2026-03-05 09:16:42'),
(1190, 299, 'Rano', '2026-03-05 09:16:42'),
(1191, 300, 'Kiru', '2026-03-05 09:16:42'),
(1192, 300, 'Bebeji', '2026-03-05 09:16:42'),
(1193, 300, 'Doguwa', '2026-03-05 09:16:42'),
(1194, 300, 'Kabo', '2026-03-05 09:16:42'),
(1195, 300, 'Karaye', '2026-03-05 09:16:42'),
(1196, 300, 'Kiru', '2026-03-05 09:16:42'),
(1197, 300, 'Rano', '2026-03-05 09:16:42'),
(1198, 301, 'Kumbotso', '2026-03-05 09:16:42'),
(1199, 301, 'Kumbotso', '2026-03-05 09:16:42'),
(1200, 301, 'Ungogo', '2026-03-05 09:16:42'),
(1201, 301, 'Warawa', '2026-03-05 09:16:42'),
(1202, 302, 'Kunchi', '2026-03-05 09:16:42'),
(1203, 302, 'Bagwai', '2026-03-05 09:16:42'),
(1204, 302, 'Bichi', '2026-03-05 09:16:42'),
(1205, 302, 'Kunchi', '2026-03-05 09:16:43'),
(1206, 303, 'Kura', '2026-03-05 09:16:43'),
(1207, 303, 'Bunkure', '2026-03-05 09:16:43'),
(1208, 303, 'Garun Mallam', '2026-03-05 09:16:43'),
(1209, 303, 'Kibiya', '2026-03-05 09:16:43'),
(1210, 303, 'Kura', '2026-03-05 09:16:43'),
(1211, 303, 'Rano', '2026-03-05 09:16:43'),
(1212, 304, 'Madobi', '2026-03-05 09:16:43'),
(1213, 304, 'Madobi', '2026-03-05 09:16:43'),
(1214, 304, 'Kura', '2026-03-05 09:16:43'),
(1215, 304, 'Rano', '2026-03-05 09:16:43'),
(1216, 305, 'Makoda', '2026-03-05 09:16:43'),
(1217, 305, 'Dambatta', '2026-03-05 09:16:43'),
(1218, 305, 'Makoda', '2026-03-05 09:16:43'),
(1219, 305, 'Minjibir', '2026-03-05 09:16:43'),
(1220, 306, 'Minjibir', '2026-03-05 09:16:43'),
(1221, 306, 'Dambatta', '2026-03-05 09:16:43'),
(1222, 306, 'Gezawa', '2026-03-05 09:16:43'),
(1223, 306, 'Makoda', '2026-03-05 09:16:43'),
(1224, 306, 'Minjibir', '2026-03-05 09:16:43'),
(1225, 307, 'Nasarawa', '2026-03-05 09:16:44'),
(1226, 307, 'Nasarawa', '2026-03-05 09:16:44'),
(1227, 307, 'Tarauni', '2026-03-05 09:16:44'),
(1228, 307, 'Ungogo', '2026-03-05 09:16:44'),
(1229, 308, 'Rano', '2026-03-05 09:16:44'),
(1230, 308, 'Bebeji', '2026-03-05 09:16:44'),
(1231, 308, 'Bunkure', '2026-03-05 09:16:44'),
(1232, 308, 'Doguwa', '2026-03-05 09:16:44'),
(1233, 308, 'Kabo', '2026-03-05 09:16:44'),
(1234, 308, 'Karaye', '2026-03-05 09:16:44'),
(1235, 308, 'Kiru', '2026-03-05 09:16:44'),
(1236, 308, 'Kura', '2026-03-05 09:16:44'),
(1237, 308, 'Madobi', '2026-03-05 09:16:44'),
(1238, 308, 'Rano', '2026-03-05 09:16:45'),
(1239, 309, 'Rimin Gado', '2026-03-05 09:16:45'),
(1240, 309, 'Rimin Gado', '2026-03-05 09:16:45'),
(1241, 309, 'Tofa', '2026-03-05 09:16:45'),
(1242, 310, 'Rogo', '2026-03-05 09:16:45'),
(1243, 310, 'Rogo', '2026-03-05 09:16:45'),
(1244, 310, 'Kiru', '2026-03-05 09:16:45'),
(1245, 310, 'Rano', '2026-03-05 09:16:45'),
(1246, 311, 'Shanono', '2026-03-05 09:16:45'),
(1247, 311, 'Shanono', '2026-03-05 09:16:45'),
(1248, 311, 'Gwarzo', '2026-03-05 09:16:45'),
(1249, 311, 'Tofa', '2026-03-05 09:16:45'),
(1250, 312, 'Sumaila', '2026-03-05 09:16:46'),
(1251, 312, 'Sumaila', '2026-03-05 09:16:46'),
(1252, 312, 'Gaya', '2026-03-05 09:16:46'),
(1253, 312, 'Takai', '2026-03-05 09:16:46'),
(1254, 313, 'Takai', '2026-03-05 09:16:46'),
(1255, 313, 'Albasu', '2026-03-05 09:16:46'),
(1256, 313, 'Gabasawa', '2026-03-05 09:16:46'),
(1257, 313, 'Garko', '2026-03-05 09:16:46'),
(1258, 313, 'Gaya', '2026-03-05 09:16:46'),
(1259, 313, 'Sumaila', '2026-03-05 09:16:46'),
(1260, 313, 'Takai', '2026-03-05 09:16:46'),
(1261, 314, 'Tarauni', '2026-03-05 09:16:46'),
(1262, 314, 'Kano Municipal', '2026-03-05 09:16:46'),
(1263, 314, 'Nasarawa', '2026-03-05 09:16:46'),
(1264, 314, 'Tarauni', '2026-03-05 09:16:46'),
(1265, 314, 'Ungogo', '2026-03-05 09:16:46'),
(1266, 315, 'Tofa', '2026-03-05 09:16:46'),
(1267, 315, 'Dawakin Kudu', '2026-03-05 09:16:46'),
(1268, 315, 'Dawakin Tofa', '2026-03-05 09:16:47'),
(1269, 315, 'Gwarzo', '2026-03-05 09:16:47'),
(1270, 315, 'Rimin Gado', '2026-03-05 09:16:47'),
(1271, 315, 'Shanono', '2026-03-05 09:16:47'),
(1272, 315, 'Tofa', '2026-03-05 09:16:47'),
(1273, 316, 'Tsanyawa', '2026-03-05 09:16:47'),
(1274, 316, 'Tsanyawa', '2026-03-05 09:16:47'),
(1275, 316, 'Bichi', '2026-03-05 09:16:47'),
(1276, 316, 'Kunchi', '2026-03-05 09:16:47'),
(1277, 317, 'Tudun Wada', '2026-03-05 09:16:47'),
(1278, 317, 'Tudun Wada', '2026-03-05 09:16:47'),
(1279, 317, 'Kiru', '2026-03-05 09:16:47'),
(1280, 317, 'Rano', '2026-03-05 09:16:47'),
(1281, 318, 'Ungogo', '2026-03-05 09:16:48'),
(1282, 318, 'Kumbotso', '2026-03-05 09:16:48'),
(1283, 318, 'Nasarawa', '2026-03-05 09:16:48'),
(1284, 318, 'Tarauni', '2026-03-05 09:16:48'),
(1285, 318, 'Ungogo', '2026-03-05 09:16:48'),
(1286, 318, 'Warawa', '2026-03-05 09:16:48'),
(1287, 319, 'Warawa', '2026-03-05 09:16:48'),
(1288, 319, 'Kumbotso', '2026-03-05 09:16:48'),
(1289, 319, 'Ungogo', '2026-03-05 09:16:48'),
(1290, 319, 'Warawa', '2026-03-05 09:16:48'),
(1291, 320, 'Wudil', '2026-03-05 09:16:49'),
(1292, 320, 'Wudil', '2026-03-05 09:16:49'),
(1293, 320, 'Gaya', '2026-03-05 09:16:49'),
(1294, 320, 'Takai', '2026-03-05 09:16:49'),
(1295, 321, 'Bakori', '2026-03-05 09:16:49'),
(1296, 321, 'Bakori', '2026-03-05 09:16:49'),
(1297, 321, 'Danja', '2026-03-05 09:16:49'),
(1298, 321, 'Funtua', '2026-03-05 09:16:49'),
(1299, 321, 'Kankara', '2026-03-05 09:16:49'),
(1300, 322, 'Batagarawa', '2026-03-05 09:16:49'),
(1301, 322, 'Batagarawa', '2026-03-05 09:16:49'),
(1302, 322, 'Dutsin Ma', '2026-03-05 09:16:50'),
(1303, 322, 'Katsina', '2026-03-05 09:16:50'),
(1304, 323, 'Batsari', '2026-03-05 09:16:50'),
(1305, 323, 'Batsari', '2026-03-05 09:16:50'),
(1306, 323, 'Jibia', '2026-03-05 09:16:50'),
(1307, 323, 'Katsina', '2026-03-05 09:16:50'),
(1308, 324, 'Baure', '2026-03-05 09:16:50'),
(1309, 324, 'Baure', '2026-03-05 09:16:50'),
(1310, 324, 'Daura', '2026-03-05 09:16:50'),
(1311, 324, 'Zango', '2026-03-05 09:16:50'),
(1312, 325, 'Bindawa', '2026-03-05 09:16:50'),
(1313, 325, 'Bindawa', '2026-03-05 09:16:50'),
(1314, 325, 'Dutsin Ma', '2026-03-05 09:16:50'),
(1315, 325, 'Katsina', '2026-03-05 09:16:50'),
(1316, 326, 'Charanchi', '2026-03-05 09:16:51'),
(1317, 326, 'Charanchi', '2026-03-05 09:16:51'),
(1318, 326, 'Dutsin Ma', '2026-03-05 09:16:51'),
(1319, 326, 'Katsina', '2026-03-05 09:16:51'),
(1320, 327, 'Dandume', '2026-03-05 09:16:51'),
(1321, 327, 'Dandume', '2026-03-05 09:16:51'),
(1322, 327, 'Funtua', '2026-03-05 09:16:51'),
(1323, 327, 'Kankara', '2026-03-05 09:16:51'),
(1324, 328, 'Danja', '2026-03-05 09:16:51'),
(1325, 328, 'Bakori', '2026-03-05 09:16:51'),
(1326, 328, 'Danja', '2026-03-05 09:16:51'),
(1327, 328, 'Funtua', '2026-03-05 09:16:51'),
(1328, 328, 'Kankara', '2026-03-05 09:16:51'),
(1329, 329, 'Dan Musa', '2026-03-05 09:16:51'),
(1330, 329, 'Dan Musa', '2026-03-05 09:16:51'),
(1331, 329, 'Dutsin Ma', '2026-03-05 09:16:51'),
(1332, 329, 'Katsina', '2026-03-05 09:16:51'),
(1333, 330, 'Daura', '2026-03-05 09:16:51'),
(1334, 330, 'Baure', '2026-03-05 09:16:51'),
(1335, 330, 'Daura', '2026-03-05 09:16:51'),
(1336, 330, 'Zango', '2026-03-05 09:16:51'),
(1337, 331, 'Dutsi', '2026-03-05 09:16:51'),
(1338, 331, 'Dutsi', '2026-03-05 09:16:51'),
(1339, 331, 'Dutsin Ma', '2026-03-05 09:16:52'),
(1340, 331, 'Katsina', '2026-03-05 09:16:52'),
(1341, 332, 'Dutsin Ma', '2026-03-05 09:16:52'),
(1342, 332, 'Batagarawa', '2026-03-05 09:16:53'),
(1343, 332, 'Bindawa', '2026-03-05 09:16:53'),
(1344, 332, 'Charanchi', '2026-03-05 09:16:53'),
(1345, 332, 'Dan Musa', '2026-03-05 09:16:53'),
(1346, 332, 'Dutsi', '2026-03-05 09:16:53'),
(1347, 332, 'Dutsin Ma', '2026-03-05 09:16:53'),
(1348, 332, 'Katsina', '2026-03-05 09:16:53'),
(1349, 333, 'Faskari', '2026-03-05 09:16:53'),
(1350, 333, 'Faskari', '2026-03-05 09:16:53'),
(1351, 333, 'Funtua', '2026-03-05 09:16:53'),
(1352, 333, 'Sabuwa', '2026-03-05 09:16:53'),
(1353, 334, 'Funtua', '2026-03-05 09:16:54'),
(1354, 334, 'Bakori', '2026-03-05 09:16:54'),
(1355, 334, 'Danja', '2026-03-05 09:16:54'),
(1356, 334, 'Dandume', '2026-03-05 09:16:54'),
(1357, 334, 'Faskari', '2026-03-05 09:16:54'),
(1358, 334, 'Funtua', '2026-03-05 09:16:54'),
(1359, 334, 'Kankara', '2026-03-05 09:16:54'),
(1360, 334, 'Sabuwa', '2026-03-05 09:16:54'),
(1361, 335, 'Ingawa', '2026-03-05 09:16:54'),
(1362, 335, 'Ingawa', '2026-03-05 09:16:54'),
(1363, 335, 'Kankia', '2026-03-05 09:16:54'),
(1364, 335, 'Kusada', '2026-03-05 09:16:55'),
(1365, 336, 'Jibia', '2026-03-05 09:16:55'),
(1366, 336, 'Batsari', '2026-03-05 09:16:55'),
(1367, 336, 'Jibia', '2026-03-05 09:16:55'),
(1368, 336, 'Katsina', '2026-03-05 09:16:55'),
(1369, 337, 'Kafur', '2026-03-05 09:16:55'),
(1370, 337, 'Kafur', '2026-03-05 09:16:55'),
(1371, 337, 'Dutsin Ma', '2026-03-05 09:16:55'),
(1372, 337, 'Katsina', '2026-03-05 09:16:55'),
(1373, 338, 'Kaita', '2026-03-05 09:16:55'),
(1374, 338, 'Kaita', '2026-03-05 09:16:55'),
(1375, 338, 'Katsina', '2026-03-05 09:16:55'),
(1376, 339, 'Kankara', '2026-03-05 09:16:56'),
(1377, 339, 'Bakori', '2026-03-05 09:16:56'),
(1378, 339, 'Danja', '2026-03-05 09:16:56'),
(1379, 339, 'Dandume', '2026-03-05 09:16:56'),
(1380, 339, 'Funtua', '2026-03-05 09:16:56'),
(1381, 339, 'Kankara', '2026-03-05 09:16:56'),
(1382, 339, 'Sabuwa', '2026-03-05 09:16:56'),
(1383, 340, 'Kankia', '2026-03-05 09:16:56'),
(1384, 340, 'Ingawa', '2026-03-05 09:16:56'),
(1385, 340, 'Kankia', '2026-03-05 09:16:56'),
(1386, 340, 'Kusada', '2026-03-05 09:16:56'),
(1387, 341, 'Katsina', '2026-03-05 09:16:56'),
(1388, 341, 'Batagarawa', '2026-03-05 09:16:56'),
(1389, 341, 'Batsari', '2026-03-05 09:16:56'),
(1390, 341, 'Bindawa', '2026-03-05 09:16:56'),
(1391, 341, 'Charanchi', '2026-03-05 09:16:56'),
(1392, 341, 'Dan Musa', '2026-03-05 09:16:56'),
(1393, 341, 'Dutsin Ma', '2026-03-05 09:16:56'),
(1394, 341, 'Jibia', '2026-03-05 09:16:57'),
(1395, 341, 'Kafur', '2026-03-05 09:16:57'),
(1396, 341, 'Kaita', '2026-03-05 09:16:57'),
(1397, 341, 'Katsina', '2026-03-05 09:16:57'),
(1398, 341, 'Mani', '2026-03-05 09:16:57'),
(1399, 341, 'Rimi', '2026-03-05 09:16:57'),
(1400, 342, 'Kurfi', '2026-03-05 09:16:57'),
(1401, 342, 'Kurfi', '2026-03-05 09:16:57'),
(1402, 342, 'Dutsin Ma', '2026-03-05 09:16:57'),
(1403, 342, 'Katsina', '2026-03-05 09:16:57'),
(1404, 343, 'Kusada', '2026-03-05 09:16:57'),
(1405, 343, 'Ingawa', '2026-03-05 09:16:57'),
(1406, 343, 'Kankia', '2026-03-05 09:16:57'),
(1407, 343, 'Kusada', '2026-03-05 09:16:57'),
(1408, 344, 'Mai\'adua', '2026-03-05 09:16:57'),
(1409, 344, 'Mai\'adua', '2026-03-05 09:16:57'),
(1410, 344, 'Daura', '2026-03-05 09:16:57'),
(1411, 344, 'Zango', '2026-03-05 09:16:57'),
(1412, 345, 'Malumfashi', '2026-03-05 09:16:58'),
(1413, 345, 'Malumfashi', '2026-03-05 09:16:58'),
(1414, 345, 'Funtua', '2026-03-05 09:16:58'),
(1415, 345, 'Kankara', '2026-03-05 09:16:58'),
(1416, 346, 'Mani', '2026-03-05 09:16:58'),
(1417, 346, 'Katsina', '2026-03-05 09:16:58'),
(1418, 346, 'Mani', '2026-03-05 09:16:58'),
(1419, 346, 'Rimi', '2026-03-05 09:16:58'),
(1420, 347, 'Mashi', '2026-03-05 09:16:58'),
(1421, 347, 'Mashi', '2026-03-05 09:16:58'),
(1422, 347, 'Daura', '2026-03-05 09:16:58'),
(1423, 347, 'Zango', '2026-03-05 09:16:58'),
(1424, 348, 'Matazu', '2026-03-05 09:16:58'),
(1425, 348, 'Matazu', '2026-03-05 09:16:58'),
(1426, 348, 'Dutsin Ma', '2026-03-05 09:16:58'),
(1427, 348, 'Katsina', '2026-03-05 09:16:58'),
(1428, 349, 'Musawa', '2026-03-05 09:16:59'),
(1429, 349, 'Musawa', '2026-03-05 09:16:59'),
(1430, 349, 'Dutsin Ma', '2026-03-05 09:16:59'),
(1431, 349, 'Katsina', '2026-03-05 09:16:59'),
(1432, 350, 'Rimi', '2026-03-05 09:16:59'),
(1433, 350, 'Katsina', '2026-03-05 09:16:59'),
(1434, 350, 'Mani', '2026-03-05 09:16:59'),
(1435, 350, 'Rimi', '2026-03-05 09:16:59'),
(1436, 351, 'Sabuwa', '2026-03-05 09:16:59'),
(1437, 351, 'Dandume', '2026-03-05 09:16:59'),
(1438, 351, 'Faskari', '2026-03-05 09:16:59'),
(1439, 351, 'Funtua', '2026-03-05 09:16:59'),
(1440, 351, 'Kankara', '2026-03-05 09:16:59'),
(1441, 351, 'Sabuwa', '2026-03-05 09:16:59'),
(1442, 352, 'Safana', '2026-03-05 09:16:59'),
(1443, 352, 'Safana', '2026-03-05 09:16:59'),
(1444, 352, 'Dutsin Ma', '2026-03-05 09:16:59'),
(1445, 352, 'Katsina', '2026-03-05 09:16:59'),
(1446, 353, 'Sandamu', '2026-03-05 09:16:59'),
(1447, 353, 'Sandamu', '2026-03-05 09:17:00'),
(1448, 353, 'Daura', '2026-03-05 09:17:00'),
(1449, 353, 'Zango', '2026-03-05 09:17:00'),
(1450, 354, 'Zango', '2026-03-05 09:17:00'),
(1451, 354, 'Baure', '2026-03-05 09:17:00'),
(1452, 354, 'Daura', '2026-03-05 09:17:01'),
(1453, 354, 'Mai\'adua', '2026-03-05 09:17:01'),
(1454, 354, 'Mashi', '2026-03-05 09:17:01'),
(1455, 354, 'Sandamu', '2026-03-05 09:17:01'),
(1456, 354, 'Zango', '2026-03-05 09:17:01'),
(1457, 355, 'Aleiro', '2026-03-05 09:17:01'),
(1458, 355, 'Aleiro', '2026-03-05 09:17:01'),
(1459, 355, 'Birnin Kebbi', '2026-03-05 09:17:01'),
(1460, 355, 'Gwandu', '2026-03-05 09:17:01'),
(1461, 356, 'Arewa Dandi', '2026-03-05 09:17:01'),
(1462, 356, 'Arewa Dandi', '2026-03-05 09:17:01'),
(1463, 356, 'Bagudo', '2026-03-05 09:17:01'),
(1464, 356, 'Birnin Kebbi', '2026-03-05 09:17:01'),
(1465, 357, 'Argungu', '2026-03-05 09:17:02'),
(1466, 357, 'Argungu', '2026-03-05 09:17:02'),
(1467, 357, 'Augie', '2026-03-05 09:17:02'),
(1468, 357, 'Birnin Kebbi', '2026-03-05 09:17:02'),
(1469, 358, 'Augie', '2026-03-05 09:17:02'),
(1470, 358, 'Argungu', '2026-03-05 09:17:02'),
(1471, 358, 'Augie', '2026-03-05 09:17:02'),
(1472, 358, 'Birnin Kebbi', '2026-03-05 09:17:02'),
(1473, 359, 'Bagudo', '2026-03-05 09:17:02'),
(1474, 359, 'Arewa Dandi', '2026-03-05 09:17:02'),
(1475, 359, 'Bagudo', '2026-03-05 09:17:02'),
(1476, 359, 'Birnin Kebbi', '2026-03-05 09:17:02'),
(1477, 360, 'Birnin Kebbi', '2026-03-05 09:17:02'),
(1478, 360, 'Aleiro', '2026-03-05 09:17:02'),
(1479, 360, 'Arewa Dandi', '2026-03-05 09:17:02'),
(1480, 360, 'Argungu', '2026-03-05 09:17:03'),
(1481, 360, 'Augie', '2026-03-05 09:17:03'),
(1482, 360, 'Bagudo', '2026-03-05 09:17:03'),
(1483, 360, 'Birnin Kebbi', '2026-03-05 09:17:03'),
(1484, 360, 'Gwandu', '2026-03-05 09:17:03'),
(1485, 360, 'Jega', '2026-03-05 09:17:03'),
(1486, 360, 'Kalgo', '2026-03-05 09:17:03'),
(1487, 361, 'Bunza', '2026-03-05 09:17:03'),
(1488, 361, 'Bunza', '2026-03-05 09:17:03'),
(1489, 361, 'Kalgo', '2026-03-05 09:17:03'),
(1490, 361, 'Wasagu/Danko', '2026-03-05 09:17:03'),
(1491, 362, 'Dandi', '2026-03-05 09:17:03'),
(1492, 362, 'Dandi', '2026-03-05 09:17:03'),
(1493, 362, 'Bagudo', '2026-03-05 09:17:03'),
(1494, 362, 'Birnin Kebbi', '2026-03-05 09:17:03'),
(1495, 363, 'Fakai', '2026-03-05 09:17:03'),
(1496, 363, 'Fakai', '2026-03-05 09:17:03'),
(1497, 363, 'Sakaba', '2026-03-05 09:17:03'),
(1498, 363, 'Wasagu/Danko', '2026-03-05 09:17:03'),
(1499, 363, 'Zuru', '2026-03-05 09:17:03'),
(1500, 364, 'Gwandu', '2026-03-05 09:17:03'),
(1501, 364, 'Aleiro', '2026-03-05 09:17:03'),
(1502, 364, 'Birnin Kebbi', '2026-03-05 09:17:03'),
(1503, 364, 'Gwandu', '2026-03-05 09:17:03'),
(1504, 364, 'Jega', '2026-03-05 09:17:03'),
(1505, 365, 'Jega', '2026-03-05 09:17:04'),
(1506, 365, 'Birnin Kebbi', '2026-03-05 09:17:04'),
(1507, 365, 'Gwandu', '2026-03-05 09:17:04'),
(1508, 365, 'Jega', '2026-03-05 09:17:04'),
(1509, 365, 'Kalgo', '2026-03-05 09:17:04'),
(1510, 366, 'Kalgo', '2026-03-05 09:17:05'),
(1511, 366, 'Birnin Kebbi', '2026-03-05 09:17:05'),
(1512, 366, 'Bunza', '2026-03-05 09:17:05'),
(1513, 366, 'Jega', '2026-03-05 09:17:05'),
(1514, 366, 'Kalgo', '2026-03-05 09:17:05'),
(1515, 366, 'Wasagu/Danko', '2026-03-05 09:17:05'),
(1516, 367, 'Koko/Besse', '2026-03-05 09:17:05'),
(1517, 367, 'Koko/Besse', '2026-03-05 09:17:05'),
(1518, 367, 'Maiyama', '2026-03-05 09:17:05'),
(1519, 367, 'Birnin Kebbi', '2026-03-05 09:17:05'),
(1520, 368, 'Maiyama', '2026-03-05 09:17:06'),
(1521, 368, 'Koko/Besse', '2026-03-05 09:17:06'),
(1522, 368, 'Maiyama', '2026-03-05 09:17:06'),
(1523, 368, 'Birnin Kebbi', '2026-03-05 09:17:06'),
(1524, 369, 'Ngaski', '2026-03-05 09:17:06'),
(1525, 369, 'Ngaski', '2026-03-05 09:17:06'),
(1526, 369, 'Sakaba', '2026-03-05 09:17:06'),
(1527, 369, 'Wasagu/Danko', '2026-03-05 09:17:06'),
(1528, 369, 'Yauri', '2026-03-05 09:17:06'),
(1529, 369, 'Zuru', '2026-03-05 09:17:06'),
(1530, 370, 'Sakaba', '2026-03-05 09:17:06'),
(1531, 370, 'Fakai', '2026-03-05 09:17:06'),
(1532, 370, 'Ngaski', '2026-03-05 09:17:06'),
(1533, 370, 'Sakaba', '2026-03-05 09:17:06'),
(1534, 370, 'Wasagu/Danko', '2026-03-05 09:17:06'),
(1535, 370, 'Zuru', '2026-03-05 09:17:07'),
(1536, 371, 'Shanga', '2026-03-05 09:17:07'),
(1537, 371, 'Shanga', '2026-03-05 09:17:07'),
(1538, 371, 'Yauri', '2026-03-05 09:17:07'),
(1539, 372, 'Suru', '2026-03-05 09:17:07'),
(1540, 372, 'Suru', '2026-03-05 09:17:07'),
(1541, 372, 'Bunza', '2026-03-05 09:17:07'),
(1542, 372, 'Wasagu/Danko', '2026-03-05 09:17:07'),
(1543, 373, 'Wasagu/Danko', '2026-03-05 09:17:08'),
(1544, 373, 'Bunza', '2026-03-05 09:17:08'),
(1545, 373, 'Fakai', '2026-03-05 09:17:08'),
(1546, 373, 'Kalgo', '2026-03-05 09:17:08'),
(1547, 373, 'Sakaba', '2026-03-05 09:17:08'),
(1548, 373, 'Suru', '2026-03-05 09:17:08'),
(1549, 373, 'Wasagu/Danko', '2026-03-05 09:17:08'),
(1550, 373, 'Zuru', '2026-03-05 09:17:08'),
(1551, 374, 'Yauri', '2026-03-05 09:17:08'),
(1552, 374, 'Ngaski', '2026-03-05 09:17:08'),
(1553, 374, 'Shanga', '2026-03-05 09:17:08'),
(1554, 374, 'Yauri', '2026-03-05 09:17:08'),
(1555, 375, 'Zuru', '2026-03-05 09:17:08'),
(1556, 375, 'Fakai', '2026-03-05 09:17:08'),
(1557, 375, 'Ngaski', '2026-03-05 09:17:09'),
(1558, 375, 'Sakaba', '2026-03-05 09:17:09'),
(1559, 375, 'Wasagu/Danko', '2026-03-05 09:17:09'),
(1560, 375, 'Zuru', '2026-03-05 09:17:09'),
(1561, 376, 'Binji', '2026-03-05 09:17:09'),
(1562, 376, 'Binji', '2026-03-05 09:17:09'),
(1563, 376, 'Sokoto North', '2026-03-05 09:17:09'),
(1564, 376, 'Sokoto South', '2026-03-05 09:17:09'),
(1565, 376, 'Wamako', '2026-03-05 09:17:09'),
(1566, 377, 'Bodinga', '2026-03-05 09:17:09'),
(1567, 377, 'Bodinga', '2026-03-05 09:17:09'),
(1568, 377, 'Dange-Shuni', '2026-03-05 09:17:09'),
(1569, 377, 'Shagari', '2026-03-05 09:17:09'),
(1570, 377, 'Wamako', '2026-03-05 09:17:09'),
(1571, 378, 'Dange-Shuni', '2026-03-05 09:17:10'),
(1572, 378, 'Bodinga', '2026-03-05 09:17:10'),
(1573, 378, 'Dange-Shuni', '2026-03-05 09:17:10'),
(1574, 378, 'Shagari', '2026-03-05 09:17:10'),
(1575, 378, 'Wamako', '2026-03-05 09:17:10'),
(1576, 379, 'Gada', '2026-03-05 09:17:10'),
(1577, 379, 'Gada', '2026-03-05 09:17:10'),
(1578, 379, 'Goronyo', '2026-03-05 09:17:10'),
(1579, 379, 'Sabon Birni', '2026-03-05 09:17:10'),
(1580, 379, 'Wurno', '2026-03-05 09:17:10'),
(1581, 380, 'Goronyo', '2026-03-05 09:17:10'),
(1582, 380, 'Gada', '2026-03-05 09:17:10'),
(1583, 380, 'Goronyo', '2026-03-05 09:17:10'),
(1584, 380, 'Sabon Birni', '2026-03-05 09:17:10'),
(1585, 380, 'Wurno', '2026-03-05 09:17:10'),
(1586, 381, 'Gwadabawa', '2026-03-05 09:17:11'),
(1587, 381, 'Gwadabawa', '2026-03-05 09:17:11'),
(1588, 381, 'Illela', '2026-03-05 09:17:11'),
(1589, 381, 'Kware', '2026-03-05 09:17:11'),
(1590, 381, 'Sokoto North', '2026-03-05 09:17:11'),
(1591, 382, 'Illela', '2026-03-05 09:17:11'),
(1592, 382, 'Gwadabawa', '2026-03-05 09:17:11'),
(1593, 382, 'Illela', '2026-03-05 09:17:11'),
(1594, 382, 'Kware', '2026-03-05 09:17:11'),
(1595, 383, 'Isa', '2026-03-05 09:17:11'),
(1596, 383, 'Isa', '2026-03-05 09:17:11'),
(1597, 383, 'Sabon Birni', '2026-03-05 09:17:11'),
(1598, 383, 'Wurno', '2026-03-05 09:17:11'),
(1599, 384, 'Kebbe', '2026-03-05 09:17:11'),
(1600, 384, 'Kebbe', '2026-03-05 09:17:11'),
(1601, 384, 'Shagari', '2026-03-05 09:17:11'),
(1602, 384, 'Tambuwal', '2026-03-05 09:17:12'),
(1603, 384, 'Yabo', '2026-03-05 09:17:12'),
(1604, 385, 'Kware', '2026-03-05 09:17:12'),
(1605, 385, 'Gwadabawa', '2026-03-05 09:17:12'),
(1606, 385, 'Illela', '2026-03-05 09:17:12'),
(1607, 385, 'Kware', '2026-03-05 09:17:12'),
(1608, 385, 'Sokoto North', '2026-03-05 09:17:12'),
(1609, 386, 'Rabah', '2026-03-05 09:17:12'),
(1610, 386, 'Rabah', '2026-03-05 09:17:12'),
(1611, 386, 'Sabon Birni', '2026-03-05 09:17:12'),
(1612, 386, 'Wurno', '2026-03-05 09:17:12'),
(1613, 387, 'Sabon Birni', '2026-03-05 09:17:12'),
(1614, 387, 'Gada', '2026-03-05 09:17:12'),
(1615, 387, 'Goronyo', '2026-03-05 09:17:12'),
(1616, 387, 'Isa', '2026-03-05 09:17:12'),
(1617, 387, 'Rabah', '2026-03-05 09:17:13'),
(1618, 387, 'Sabon Birni', '2026-03-05 09:17:13'),
(1619, 387, 'Wurno', '2026-03-05 09:17:13'),
(1620, 388, 'Shagari', '2026-03-05 09:17:13'),
(1621, 388, 'Bodinga', '2026-03-05 09:17:13'),
(1622, 388, 'Dange-Shuni', '2026-03-05 09:17:13'),
(1623, 388, 'Kebbe', '2026-03-05 09:17:13'),
(1624, 388, 'Shagari', '2026-03-05 09:17:13'),
(1625, 388, 'Tambuwal', '2026-03-05 09:17:13'),
(1626, 388, 'Wamako', '2026-03-05 09:17:13'),
(1627, 388, 'Yabo', '2026-03-05 09:17:13'),
(1628, 389, 'Sokoto North', '2026-03-05 09:17:13'),
(1629, 389, 'Binji', '2026-03-05 09:17:13'),
(1630, 389, 'Gwadabawa', '2026-03-05 09:17:13'),
(1631, 389, 'Kware', '2026-03-05 09:17:14'),
(1632, 389, 'Sokoto North', '2026-03-05 09:17:14'),
(1633, 389, 'Sokoto South', '2026-03-05 09:17:14'),
(1634, 389, 'Wamako', '2026-03-05 09:17:14'),
(1635, 390, 'Sokoto South', '2026-03-05 09:17:14'),
(1636, 390, 'Binji', '2026-03-05 09:17:14'),
(1637, 390, 'Sokoto North', '2026-03-05 09:17:14'),
(1638, 390, 'Sokoto South', '2026-03-05 09:17:14'),
(1639, 390, 'Wamako', '2026-03-05 09:17:14'),
(1640, 391, 'Tambuwal', '2026-03-05 09:17:14'),
(1641, 391, 'Kebbe', '2026-03-05 09:17:14'),
(1642, 391, 'Shagari', '2026-03-05 09:17:14'),
(1643, 391, 'Tambuwal', '2026-03-05 09:17:14'),
(1644, 391, 'Tureta', '2026-03-05 09:17:14'),
(1645, 391, 'Yabo', '2026-03-05 09:17:15'),
(1646, 392, 'Tangaza', '2026-03-05 09:17:15'),
(1647, 392, 'Tangaza', '2026-03-05 09:17:15'),
(1648, 392, 'Gwadabawa', '2026-03-05 09:17:15'),
(1649, 392, 'Illela', '2026-03-05 09:17:15'),
(1650, 393, 'Tureta', '2026-03-05 09:17:15'),
(1651, 393, 'Tureta', '2026-03-05 09:17:15'),
(1652, 393, 'Tambuwal', '2026-03-05 09:17:15'),
(1653, 393, 'Yabo', '2026-03-05 09:17:15'),
(1654, 394, 'Wamako', '2026-03-05 09:17:15'),
(1655, 394, 'Binji', '2026-03-05 09:17:15'),
(1656, 394, 'Bodinga', '2026-03-05 09:17:15'),
(1657, 394, 'Dange-Shuni', '2026-03-05 09:17:15'),
(1658, 394, 'Shagari', '2026-03-05 09:17:15'),
(1659, 394, 'Sokoto North', '2026-03-05 09:17:15'),
(1660, 394, 'Sokoto South', '2026-03-05 09:17:15'),
(1661, 394, 'Wamako', '2026-03-05 09:17:15'),
(1662, 395, 'Wurno', '2026-03-05 09:17:15'),
(1663, 395, 'Gada', '2026-03-05 09:17:16'),
(1664, 395, 'Goronyo', '2026-03-05 09:17:16'),
(1665, 395, 'Isa', '2026-03-05 09:17:16'),
(1666, 395, 'Rabah', '2026-03-05 09:17:16'),
(1667, 395, 'Sabon Birni', '2026-03-05 09:17:16'),
(1668, 395, 'Wurno', '2026-03-05 09:17:16'),
(1669, 396, 'Yabo', '2026-03-05 09:17:16'),
(1670, 396, 'Kebbe', '2026-03-05 09:17:16'),
(1671, 396, 'Shagari', '2026-03-05 09:17:16'),
(1672, 396, 'Tambuwal', '2026-03-05 09:17:16'),
(1673, 396, 'Tureta', '2026-03-05 09:17:16'),
(1674, 396, 'Yabo', '2026-03-05 09:17:16'),
(1675, 397, 'Silame', '2026-03-05 09:17:16'),
(1676, 397, 'Silame', '2026-03-05 09:17:16'),
(1677, 397, 'Wamako', '2026-03-05 09:17:16'),
(1678, 398, 'Dansadau', '2026-03-05 09:17:16'),
(1679, 398, 'Dansadau', '2026-03-05 09:17:16'),
(1680, 398, 'Tangaza', '2026-03-05 09:17:16'),
(1681, 399, 'Anka', '2026-03-05 09:17:17'),
(1682, 399, 'Anka', '2026-03-05 09:17:17'),
(1683, 399, 'Bukkuyum', '2026-03-05 09:17:17'),
(1684, 399, 'Gummi', '2026-03-05 09:17:17'),
(1685, 399, 'Maru', '2026-03-05 09:17:17'),
(1686, 400, 'Bakura', '2026-03-05 09:17:17'),
(1687, 400, 'Bakura', '2026-03-05 09:17:17'),
(1688, 400, 'Maradun', '2026-03-05 09:17:17'),
(1689, 400, 'Maru', '2026-03-05 09:17:17'),
(1690, 400, 'Talata Mafara', '2026-03-05 09:17:17'),
(1691, 401, 'Birnin Magaji', '2026-03-05 09:17:17'),
(1692, 401, 'Kiyaw', '2026-03-05 09:17:17'),
(1693, 401, 'Birnin Magaji/Kiyaw', '2026-03-05 09:17:17'),
(1694, 401, 'Gusau', '2026-03-05 09:17:17'),
(1695, 401, 'Zurmi', '2026-03-05 09:17:17'),
(1696, 402, 'Bukkuyum', '2026-03-05 09:17:17'),
(1697, 402, 'Anka', '2026-03-05 09:17:18'),
(1698, 402, 'Bukkuyum', '2026-03-05 09:17:18'),
(1699, 402, 'Gummi', '2026-03-05 09:17:18'),
(1700, 402, 'Maru', '2026-03-05 09:17:18'),
(1701, 403, 'Chafe', '2026-03-05 09:17:18'),
(1702, 403, 'Chafe', '2026-03-05 09:17:18'),
(1703, 403, 'Gummi', '2026-03-05 09:17:18'),
(1704, 403, 'Maru', '2026-03-05 09:17:18'),
(1705, 403, 'Talata Mafara', '2026-03-05 09:17:18'),
(1706, 404, 'Gummi', '2026-03-05 09:17:18'),
(1707, 404, 'Anka', '2026-03-05 09:17:18'),
(1708, 404, 'Bukkuyum', '2026-03-05 09:17:18'),
(1709, 404, 'Chafe', '2026-03-05 09:17:18'),
(1710, 404, 'Gummi', '2026-03-05 09:17:18'),
(1711, 404, 'Maru', '2026-03-05 09:17:18'),
(1712, 405, 'Gusau', '2026-03-05 09:17:19'),
(1713, 405, 'Birnin Magaji/Kiyaw', '2026-03-05 09:17:19'),
(1714, 405, 'Gusau', '2026-03-05 09:17:19'),
(1715, 405, 'Kaura Namoda', '2026-03-05 09:17:19'),
(1716, 405, 'Maru', '2026-03-05 09:17:19'),
(1717, 405, 'Tsafe', '2026-03-05 09:17:19'),
(1718, 405, 'Zurmi', '2026-03-05 09:17:19'),
(1719, 406, 'Kaura Namoda', '2026-03-05 09:17:19'),
(1720, 406, 'Gusau', '2026-03-05 09:17:19'),
(1721, 406, 'Kaura Namoda', '2026-03-05 09:17:19'),
(1722, 406, 'Shinkafi', '2026-03-05 09:17:19'),
(1723, 406, 'Zurmi', '2026-03-05 09:17:19'),
(1724, 407, 'Kiyawa', '2026-03-05 09:17:19'),
(1725, 407, 'Kiyawa', '2026-03-05 09:17:19'),
(1726, 407, 'Birnin Magaji/Kiyaw', '2026-03-05 09:17:19'),
(1727, 407, 'Gusau', '2026-03-05 09:17:19'),
(1728, 408, 'Maradun', '2026-03-05 09:17:19'),
(1729, 408, 'Bakura', '2026-03-05 09:17:19'),
(1730, 408, 'Maradun', '2026-03-05 09:17:20'),
(1731, 408, 'Maru', '2026-03-05 09:17:20'),
(1732, 408, 'Talata Mafara', '2026-03-05 09:17:20'),
(1733, 409, 'Maru', '2026-03-05 09:17:20'),
(1734, 409, 'Anka', '2026-03-05 09:17:20'),
(1735, 409, 'Bakura', '2026-03-05 09:17:20'),
(1736, 409, 'Bukkuyum', '2026-03-05 09:17:20'),
(1737, 409, 'Chafe', '2026-03-05 09:17:20'),
(1738, 409, 'Gummi', '2026-03-05 09:17:20'),
(1739, 409, 'Gusau', '2026-03-05 09:17:20'),
(1740, 409, 'Maradun', '2026-03-05 09:17:20'),
(1741, 409, 'Maru', '2026-03-05 09:17:20'),
(1742, 409, 'Talata Mafara', '2026-03-05 09:17:20'),
(1743, 409, 'Tsafe', '2026-03-05 09:17:20'),
(1744, 410, 'Shinkafi', '2026-03-05 09:17:20'),
(1745, 410, 'Kaura Namoda', '2026-03-05 09:17:20'),
(1746, 410, 'Shinkafi', '2026-03-05 09:17:21'),
(1747, 410, 'Zurmi', '2026-03-05 09:17:21'),
(1748, 411, 'Talata Mafara', '2026-03-05 09:17:21'),
(1749, 411, 'Bakura', '2026-03-05 09:17:21'),
(1750, 411, 'Chafe', '2026-03-05 09:17:21'),
(1751, 411, 'Maradun', '2026-03-05 09:17:21'),
(1752, 411, 'Maru', '2026-03-05 09:17:21'),
(1753, 411, 'Talata Mafara', '2026-03-05 09:17:21'),
(1754, 411, 'Tsafe', '2026-03-05 09:17:21'),
(1755, 412, 'Zurmi', '2026-03-05 09:17:21'),
(1756, 412, 'Birnin Magaji/Kiyaw', '2026-03-05 09:17:21'),
(1757, 412, 'Gusau', '2026-03-05 09:17:22'),
(1758, 412, 'Kaura Namoda', '2026-03-05 09:17:22'),
(1759, 412, 'Shinkafi', '2026-03-05 09:17:22'),
(1760, 412, 'Zurmi', '2026-03-05 09:17:22');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `active_timers`
--
ALTER TABLE `active_timers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_timer` (`task_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_action` (`action`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_id` (`task_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `contractors`
--
ALTER TABLE `contractors`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_contractors_company` (`company_name`),
  ADD KEY `idx_contractors_status` (`status`);

--
-- Indexes for table `contractor_documents`
--
ALTER TABLE `contractor_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `uploaded_by` (`uploaded_by`),
  ADD KEY `idx_contractor_docs` (`contractor_id`);

--
-- Indexes for table `contractor_ratings`
--
ALTER TABLE `contractor_ratings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `rated_by` (`rated_by`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `uploaded_by` (`uploaded_by`),
  ADD KEY `idx_folder_id` (`folder_id`),
  ADD KEY `idx_project_id` (`project_id`);

--
-- Indexes for table `document_folders`
--
ALTER TABLE `document_folders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `idx_parent_id` (`parent_id`),
  ADD KEY `idx_project_id` (`project_id`);

--
-- Indexes for table `document_versions`
--
ALTER TABLE `document_versions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `document_id` (`document_id`),
  ADD KEY `uploaded_by` (`uploaded_by`);

--
-- Indexes for table `geopolitical_zones`
--
ALTER TABLE `geopolitical_zones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `local_governments`
--
ALTER TABLE `local_governments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `state_id` (`state_id`);

--
-- Indexes for table `me_data_collection`
--
ALTER TABLE `me_data_collection`
  ADD PRIMARY KEY (`id`),
  ADD KEY `indicator_id` (`indicator_id`),
  ADD KEY `collected_by` (`collected_by`);

--
-- Indexes for table `me_evaluations`
--
ALTER TABLE `me_evaluations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `conducted_by` (`conducted_by`);

--
-- Indexes for table `me_evaluation_findings`
--
ALTER TABLE `me_evaluation_findings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `evaluation_id` (`evaluation_id`),
  ADD KEY `indicator_id` (`indicator_id`);

--
-- Indexes for table `me_indicators`
--
ALTER TABLE `me_indicators`
  ADD PRIMARY KEY (`id`),
  ADD KEY `project_id` (`project_id`);

--
-- Indexes for table `me_targets`
--
ALTER TABLE `me_targets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_target` (`indicator_id`,`period`,`year`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `password_policies`
--
ALTER TABLE `password_policies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `owner_id` (`owner_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `zone_id` (`zone_id`),
  ADD KEY `state_id` (`state_id`),
  ADD KEY `lga_id` (`lga_id`),
  ADD KEY `ward_id` (`ward_id`),
  ADD KEY `idx_health_status` (`health_status`),
  ADD KEY `idx_contractor_name` (`contractor_name`),
  ADD KEY `idx_completion_percentage` (`completion_percentage`),
  ADD KEY `contractor_id` (`contractor_id`);

--
-- Indexes for table `project_budgets`
--
ALTER TABLE `project_budgets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `project_id` (`project_id`);

--
-- Indexes for table `project_categories`
--
ALTER TABLE `project_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `project_images`
--
ALTER TABLE `project_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `uploaded_by` (`uploaded_by`);

--
-- Indexes for table `project_members`
--
ALTER TABLE `project_members`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_member` (`project_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `project_milestones`
--
ALTER TABLE `project_milestones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `project_id` (`project_id`);

--
-- Indexes for table `report_templates`
--
ALTER TABLE `report_templates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`role`,`permission_id`),
  ADD KEY `permission_id` (`permission_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `states`
--
ALTER TABLE `states`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zone_id` (`zone_id`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `assigned_to` (`assigned_to`);

--
-- Indexes for table `task_dependencies`
--
ALTER TABLE `task_dependencies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_task_dependency` (`task_id`,`depends_on_task_id`),
  ADD KEY `idx_task_id` (`task_id`),
  ADD KEY `idx_depends_on` (`depends_on_task_id`);

--
-- Indexes for table `time_logs`
--
ALTER TABLE `time_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_id` (`task_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_preferences`
--
ALTER TABLE `user_preferences`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `user_rates`
--
ALTER TABLE `user_rates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `user_resource_permissions`
--
ALTER TABLE `user_resource_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_resource_perm` (`user_id`,`resource_type`,`resource_id`,`permission_id`),
  ADD KEY `permission_id` (`permission_id`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- Indexes for table `wards`
--
ALTER TABLE `wards`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lga_id` (`lga_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `active_timers`
--
ALTER TABLE `active_timers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contractors`
--
ALTER TABLE `contractors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `contractor_documents`
--
ALTER TABLE `contractor_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `contractor_ratings`
--
ALTER TABLE `contractor_ratings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `documents`
--
ALTER TABLE `documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `document_folders`
--
ALTER TABLE `document_folders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `document_versions`
--
ALTER TABLE `document_versions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `geopolitical_zones`
--
ALTER TABLE `geopolitical_zones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `local_governments`
--
ALTER TABLE `local_governments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=413;

--
-- AUTO_INCREMENT for table `me_data_collection`
--
ALTER TABLE `me_data_collection`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `me_evaluations`
--
ALTER TABLE `me_evaluations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `me_evaluation_findings`
--
ALTER TABLE `me_evaluation_findings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `me_indicators`
--
ALTER TABLE `me_indicators`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `me_targets`
--
ALTER TABLE `me_targets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `password_policies`
--
ALTER TABLE `password_policies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `project_budgets`
--
ALTER TABLE `project_budgets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `project_categories`
--
ALTER TABLE `project_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `project_images`
--
ALTER TABLE `project_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `project_members`
--
ALTER TABLE `project_members`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `project_milestones`
--
ALTER TABLE `project_milestones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `report_templates`
--
ALTER TABLE `report_templates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `states`
--
ALTER TABLE `states`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `task_dependencies`
--
ALTER TABLE `task_dependencies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `time_logs`
--
ALTER TABLE `time_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user_preferences`
--
ALTER TABLE `user_preferences`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_rates`
--
ALTER TABLE `user_rates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user_resource_permissions`
--
ALTER TABLE `user_resource_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wards`
--
ALTER TABLE `wards`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1761;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `active_timers`
--
ALTER TABLE `active_timers`
  ADD CONSTRAINT `active_timers_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `active_timers_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `contractors`
--
ALTER TABLE `contractors`
  ADD CONSTRAINT `contractors_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `contractor_documents`
--
ALTER TABLE `contractor_documents`
  ADD CONSTRAINT `contractor_documents_ibfk_1` FOREIGN KEY (`contractor_id`) REFERENCES `contractors` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `contractor_documents_ibfk_2` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `contractor_ratings`
--
ALTER TABLE `contractor_ratings`
  ADD CONSTRAINT `contractor_ratings_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `contractor_ratings_ibfk_2` FOREIGN KEY (`rated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `documents_ibfk_1` FOREIGN KEY (`folder_id`) REFERENCES `document_folders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `documents_ibfk_2` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `documents_ibfk_3` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `document_folders`
--
ALTER TABLE `document_folders`
  ADD CONSTRAINT `document_folders_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `document_folders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `document_folders_ibfk_2` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `document_folders_ibfk_3` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `document_versions`
--
ALTER TABLE `document_versions`
  ADD CONSTRAINT `document_versions_ibfk_1` FOREIGN KEY (`document_id`) REFERENCES `documents` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `document_versions_ibfk_2` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `local_governments`
--
ALTER TABLE `local_governments`
  ADD CONSTRAINT `local_governments_ibfk_1` FOREIGN KEY (`state_id`) REFERENCES `states` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `me_data_collection`
--
ALTER TABLE `me_data_collection`
  ADD CONSTRAINT `me_data_collection_ibfk_1` FOREIGN KEY (`indicator_id`) REFERENCES `me_indicators` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `me_data_collection_ibfk_2` FOREIGN KEY (`collected_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `me_evaluations`
--
ALTER TABLE `me_evaluations`
  ADD CONSTRAINT `me_evaluations_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `me_evaluations_ibfk_2` FOREIGN KEY (`conducted_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `me_evaluation_findings`
--
ALTER TABLE `me_evaluation_findings`
  ADD CONSTRAINT `me_evaluation_findings_ibfk_1` FOREIGN KEY (`evaluation_id`) REFERENCES `me_evaluations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `me_evaluation_findings_ibfk_2` FOREIGN KEY (`indicator_id`) REFERENCES `me_indicators` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `me_indicators`
--
ALTER TABLE `me_indicators`
  ADD CONSTRAINT `me_indicators_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `me_targets`
--
ALTER TABLE `me_targets`
  ADD CONSTRAINT `me_targets_ibfk_1` FOREIGN KEY (`indicator_id`) REFERENCES `me_indicators` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `projects`
--
ALTER TABLE `projects`
  ADD CONSTRAINT `projects_ibfk_1` FOREIGN KEY (`owner_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `projects_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `project_categories` (`id`),
  ADD CONSTRAINT `projects_ibfk_3` FOREIGN KEY (`zone_id`) REFERENCES `geopolitical_zones` (`id`),
  ADD CONSTRAINT `projects_ibfk_4` FOREIGN KEY (`state_id`) REFERENCES `states` (`id`),
  ADD CONSTRAINT `projects_ibfk_5` FOREIGN KEY (`lga_id`) REFERENCES `local_governments` (`id`),
  ADD CONSTRAINT `projects_ibfk_6` FOREIGN KEY (`ward_id`) REFERENCES `wards` (`id`),
  ADD CONSTRAINT `projects_ibfk_7` FOREIGN KEY (`contractor_id`) REFERENCES `contractors` (`id`);

--
-- Constraints for table `project_budgets`
--
ALTER TABLE `project_budgets`
  ADD CONSTRAINT `project_budgets_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `project_images`
--
ALTER TABLE `project_images`
  ADD CONSTRAINT `project_images_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `project_images_ibfk_2` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `project_members`
--
ALTER TABLE `project_members`
  ADD CONSTRAINT `project_members_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `project_members_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `project_milestones`
--
ALTER TABLE `project_milestones`
  ADD CONSTRAINT `project_milestones_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `report_templates`
--
ALTER TABLE `report_templates`
  ADD CONSTRAINT `report_templates_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `role_permissions_ibfk_1` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`);

--
-- Constraints for table `sessions`
--
ALTER TABLE `sessions`
  ADD CONSTRAINT `sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `states`
--
ALTER TABLE `states`
  ADD CONSTRAINT `states_ibfk_1` FOREIGN KEY (`zone_id`) REFERENCES `geopolitical_zones` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tasks`
--
ALTER TABLE `tasks`
  ADD CONSTRAINT `tasks_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tasks_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `tasks_ibfk_3` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `task_dependencies`
--
ALTER TABLE `task_dependencies`
  ADD CONSTRAINT `task_dependencies_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_dependencies_ibfk_2` FOREIGN KEY (`depends_on_task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `time_logs`
--
ALTER TABLE `time_logs`
  ADD CONSTRAINT `time_logs_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `time_logs_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `user_preferences`
--
ALTER TABLE `user_preferences`
  ADD CONSTRAINT `user_preferences_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_rates`
--
ALTER TABLE `user_rates`
  ADD CONSTRAINT `user_rates_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_resource_permissions`
--
ALTER TABLE `user_resource_permissions`
  ADD CONSTRAINT `user_resource_permissions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `user_resource_permissions_ibfk_2` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`);

--
-- Constraints for table `wards`
--
ALTER TABLE `wards`
  ADD CONSTRAINT `wards_ibfk_1` FOREIGN KEY (`lga_id`) REFERENCES `local_governments` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
