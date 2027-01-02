-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:8889
-- Generation Time: Jan 02, 2027 at 08:16 AM
-- Server version: 8.0.40
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `vancroft`
--

-- --------------------------------------------------------

--
-- Table structure for table `access_page`
--

CREATE TABLE `access_page` (
  `id` int NOT NULL,
  `user_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `menu` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `articles`
--

CREATE TABLE `articles` (
  `id` int NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `category` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `read_time` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `date_label` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `icon` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `assign_table`
--

CREATE TABLE `assign_table` (
  `id` int NOT NULL,
  `report_date` date NOT NULL,
  `report_period` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `private_intelligence_reports` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` enum('Draft','In Review','Published','Archived') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Draft',
  `userid` bigint DEFAULT NULL,
  `department` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `schedule` timestamp NULL DEFAULT NULL,
  `location` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assign_table`
--

INSERT INTO `assign_table` (`id`, `report_date`, `report_period`, `private_intelligence_reports`, `status`, `userid`, `department`, `created_at`, `updated_at`, `schedule`, `location`, `client`) VALUES
(2, '2025-07-01', 'July 2025', 'Daily intelligence report for North region.', 'Draft', 1, 'Security', '2026-07-13 17:08:45', '2026-07-13 17:08:45', '2025-07-15 02:00:00', 'New York', 'ABC Corporation'),
(3, '2025-07-02', 'July 2025', 'Weekly surveillance report for East division.', 'In Review', 1, 'Security', '2026-07-13 17:08:45', '2026-07-13 17:08:45', '2025-07-16 03:00:00', 'Chicago', 'ABC Corporation'),
(4, '2025-07-03', 'July 2025', 'Threat assessment and incident summary.', 'Published', 1, 'Security', '2026-07-13 17:08:45', '2026-07-13 17:08:45', '2025-07-17 04:00:00', 'Los Angeles', 'ABC Corporation'),
(5, '2025-07-04', 'July 2025', 'Regional security operations report.', 'Archived', 1, 'Security', '2026-07-13 17:08:45', '2026-07-13 17:08:45', '2025-07-18 06:30:00', 'Houston', 'ABC Corporation'),
(6, '2025-07-05', 'July 2025', 'Confidential client intelligence briefing.', 'Draft', 1, 'Security', '2026-07-13 17:08:45', '2026-07-13 17:08:45', '2025-07-19 08:00:00', 'Miami', 'ABC Corporation');

-- --------------------------------------------------------

--
-- Table structure for table `chat_list`
--

CREATE TABLE `chat_list` (
  `id` bigint NOT NULL,
  `user_id` bigint DEFAULT NULL,
  `chat_id` bigint DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `last_message` text COLLATE utf8mb4_general_ci,
  `last_message_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `lawyer_id` bigint DEFAULT NULL,
  `client_id` bigint DEFAULT NULL,
  `client_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_general_ci,
  `type_chat` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'text',
  `file_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `lawyer_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `file_url` text COLLATE utf8mb4_general_ci,
  `lawyer_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `client_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `is_online` int DEFAULT NULL,
  `concierge_request_id` int DEFAULT NULL,
  `lawyer_user_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `chat_list`
--

INSERT INTO `chat_list` (`id`, `user_id`, `chat_id`, `title`, `last_message`, `last_message_at`, `created_at`, `updated_at`, `lawyer_id`, `client_id`, `client_name`, `message`, `type_chat`, `file_name`, `lawyer_name`, `file_url`, `lawyer_message`, `client_message`, `is_online`, `concierge_request_id`, `lawyer_user_id`) VALUES
(1, NULL, NULL, NULL, '[\"{text: hi, lawyer_id: 69, lawyer_name: john shelby, client_id: 4, client_name: client my, role: client, isMe: true}\",\"{text: ok, lawyer_id: 69, lawyer_name: john shelby, client_id: 4, client_name: client my, role: client, isMe: true}\",\"{text: yed, lawyer_id: 69, lawyer_name: john shelby, client_id: 4, client_name: , role: lawyer, isMe: true}\",\"{text: ok, lawyer_id: 69, lawyer_name: john shelby, client_id: 4, client_name: , role: lawyer, isMe: true}\",\"{text: new design, lawyer_id: 69, lawyer_name: john shelby, client_id: 4, client_name: client my, role: client, isMe: true}\",{\"fileUrl\":\"/uploads/chat-documents/1/1798877581793_604759222.jpg\",\"type\":\"file\",\"role\":\"lawyer\",\"fileName\":\"Gold-price-outlook.jpg\",\"fileType\":\"image/jpeg\",\"fileSize\":15868}]', '2027-01-02 08:13:01', '2027-01-02 08:05:06', '2027-01-02 08:13:01', 69, 4, 'client my', '[\"{text: hi, lawyer_id: 69, lawyer_name: john shelby, client_id: 4, client_name: client my, role: client, isMe: true}\",\"{text: ok, lawyer_id: 69, lawyer_name: john shelby, client_id: 4, client_name: client my, role: client, isMe: true}\",\"{text: yed, lawyer_id: 69, lawyer_name: john shelby, client_id: 4, client_name: , role: lawyer, isMe: true}\",\"{text: ok, lawyer_id: 69, lawyer_name: john shelby, client_id: 4, client_name: , role: lawyer, isMe: true}\",\"{text: new design, lawyer_id: 69, lawyer_name: john shelby, client_id: 4, client_name: client my, role: client, isMe: true}\",{\"fileUrl\":\"/uploads/chat-documents/1/1798877581793_604759222.jpg\",\"type\":\"file\",\"role\":\"lawyer\",\"fileName\":\"Gold-price-outlook.jpg\",\"fileType\":\"image/jpeg\",\"fileSize\":15868}]', 'text', NULL, 'john shelby', NULL, NULL, '[\"{text: hi, lawyer_id: 69, lawyer_name: john shelby, client_id: 4, client_name: client my, role: client, isMe: true}\",\"{text: ok, lawyer_id: 69, lawyer_name: john shelby, client_id: 4, client_name: client my, role: client, isMe: true}\",\"{text: yed, lawyer_id: 69, lawyer_name: john shelby, client_id: 4, client_name: , role: lawyer, isMe: true}\",\"{text: ok, lawyer_id: 69, lawyer_name: john shelby, client_id: 4, client_name: , role: lawyer, isMe: true}\",\"{text: new design, lawyer_id: 69, lawyer_name: john shelby, client_id: 4, client_name: client my, role: client, isMe: true}\",{\"fileUrl\":\"/uploads/chat-documents/1/1798877581793_604759222.jpg\",\"type\":\"file\",\"role\":\"lawyer\",\"fileName\":\"Gold-price-outlook.jpg\",\"fileType\":\"image/jpeg\",\"fileSize\":15868}]', NULL, NULL, 27);

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` bigint UNSIGNED NOT NULL,
  `client_code` varchar(30) COLLATE utf8mb4_general_ci NOT NULL,
  `first_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `last_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `full_name` varchar(200) COLLATE utf8mb4_general_ci GENERATED ALWAYS AS (concat(`first_name`,_utf8mb4' ',`last_name`)) STORED,
  `gender` enum('Male','Female','Other') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phone` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_general_ci,
  `case_note` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `state` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `postal_code` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `country` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_general_ci,
  `status` enum('Active','Inactive','Archived') COLLATE utf8mb4_general_ci DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `lawyer_code` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `avatar` varchar(191) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `userid` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `concierge_requests`
--

CREATE TABLE `concierge_requests` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `subject` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_general_ci NOT NULL,
  `assigned_to` bigint UNSIGNED DEFAULT NULL,
  `client_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `contact_email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `contact_phone` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `requested_date` date DEFAULT NULL,
  `requested_time` time DEFAULT NULL,
  `case_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `client_id` bigint DEFAULT NULL,
  `lawyer_id` bigint DEFAULT NULL,
  `lawyer_name` varchar(191) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `avatar` varchar(191) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` varchar(191) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `total_cost` bigint DEFAULT NULL,
  `lawyer_price` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `concierge_requests`
--

INSERT INTO `concierge_requests` (`id`, `user_id`, `subject`, `description`, `assigned_to`, `client_name`, `contact_email`, `contact_phone`, `requested_date`, `requested_time`, `case_name`, `created_at`, `updated_at`, `client_id`, `lawyer_id`, `lawyer_name`, `avatar`, `status`, `total_cost`, `lawyer_price`) VALUES
(1, 4, NULL, 'null', NULL, 'client my', NULL, NULL, '2027-01-02', '15:14:00', NULL, '2027-01-02 04:02:06', '2027-01-02 08:14:02', 4, 69, 'john shelby', 'scaled_20.png', 'expired', 2670, 890);

-- --------------------------------------------------------

--
-- Table structure for table `confidential_case_management`
--

CREATE TABLE `confidential_case_management` (
  `id` bigint UNSIGNED NOT NULL,
  `case_number` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `description` text COLLATE utf8mb4_general_ci NOT NULL,
  `client_id` bigint UNSIGNED DEFAULT NULL,
  `assigned_to` bigint UNSIGNED DEFAULT NULL,
  `case_type` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `priority` enum('Low','Medium','High','Critical') COLLATE utf8mb4_general_ci DEFAULT 'Medium',
  `status` enum('Assessment','Planning','Execution','Monitoring','Completed') COLLATE utf8mb4_general_ci DEFAULT 'Assessment',
  `confidentiality_level` enum('Confidential','Highly Confidential','Restricted') COLLATE utf8mb4_general_ci DEFAULT 'Confidential',
  `incident_date` date DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `resolution` text COLLATE utf8mb4_general_ci,
  `internal_notes` text COLLATE utf8mb4_general_ci,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `connect_chat`
--

CREATE TABLE `connect_chat` (
  `id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `chat_id` bigint DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `last_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `last_message_at` timestamp NULL DEFAULT NULL,
  `lawyer_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `lawyer_id` bigint DEFAULT NULL,
  `client_id` bigint DEFAULT NULL,
  `status_payment` varchar(191) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `history`
--

CREATE TABLE `history` (
  `id` int NOT NULL,
  `user_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `menu` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `intelligence_reports`
--

CREATE TABLE `intelligence_reports` (
  `id` int NOT NULL,
  `report_date` date NOT NULL,
  `report_period` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `private_intelligence_reports` text COLLATE utf8mb4_unicode_ci,
  `competitor_analysis` text COLLATE utf8mb4_unicode_ci,
  `status` enum('Draft','In Review','Published','Archived') COLLATE utf8mb4_unicode_ci DEFAULT 'Draft',
  `author` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `department` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `published_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `intelligence_reports`
--

INSERT INTO `intelligence_reports` (`id`, `report_date`, `report_period`, `private_intelligence_reports`, `competitor_analysis`, `status`, `author`, `department`, `created_at`, `updated_at`, `published_at`) VALUES
(1, '2026-06-20', 'Q2 2024', 'Confidential intelligence findings...', 'Competitive landscape analysis...', 'Published', 'John Doe', 'Intelligence', '2026-06-20 03:25:17', '2026-06-20 03:25:17', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `intelligence_reports_history`
--

CREATE TABLE `intelligence_reports_history` (
  `history_id` int NOT NULL,
  `report_id` int NOT NULL,
  `change_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `changed_by` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `change_type` enum('Insert','Update','Delete') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `old_values` json DEFAULT NULL,
  `new_values` json DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `list_lawyer`
--

CREATE TABLE `list_lawyer` (
  `id` int NOT NULL,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `case_counts` bigint DEFAULT NULL,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `role` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `avatar` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `skill` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `price` double DEFAULT NULL,
  `userid` bigint DEFAULT NULL,
  `status_payment` varchar(191) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_general_ci,
  `status_available` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `documents` text COLLATE utf8mb4_general_ci,
  `start` datetime DEFAULT NULL,
  `join_date` date DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `university` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `isOnline` tinyint(1) DEFAULT NULL,
  `isPicked` tinyint(1) DEFAULT NULL,
  `payment_id` bigint DEFAULT NULL,
  `consultation_time` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `list_lawyer`
--

INSERT INTO `list_lawyer` (`id`, `username`, `email`, `case_counts`, `name`, `role`, `created_at`, `avatar`, `skill`, `price`, `userid`, `status_payment`, `address`, `status_available`, `documents`, `start`, `join_date`, `password`, `university`, `isOnline`, `isPicked`, `payment_id`, `consultation_time`) VALUES
(1, 'tes@mail', 'don@mail', 6, 'John Doe', NULL, '2026-07-04 10:46:47', NULL, 'Pencemaran nama baik\r\n  ', 0, 1, 'paid', NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, 2, '15:17:31'),
(3, 'new', 'new@mail', 15, 'Michael Brown', NULL, '2026-07-11 07:05:54', NULL, '\r\n    \"Wanprestasi (utang/piutang)\"', 0, 3, 'paid', NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, 7, '14:30:07'),
(4, 'lawyer018', 'lawyer01_edit@mail.com', 1, 'ok', '', '2026-08-09 09:42:12', NULL, 'Sengketa warisan', 980000, 101, 'paid', NULL, 'available', '[\"/uploads/lawyer-documents/4/documents-1787278557667-195346241.png\",\"/uploads/lawyer-documents/4/documents-1787278557673-298327908.png\",\"/uploads/lawyer-documents/4/documents-1787278557676-353227990.png\",\"/uploads/lawyer-documents/4/documents-1787278557677-798062426.png\",\"/uploads/lawyer-documents/4/documents-1787278594948-945966749.png\",\"/uploads/lawyer-documents/4/documents-1787278594956-318714717.png\"]', NULL, NULL, NULL, '', 0, NULL, NULL, '09:38:03'),
(5, 'lawyer02', 'lawyer02@mail.com', 5, 'Budi Santoso', '', '2026-08-09 09:42:12', NULL, 'Perceraian', 600000, 102, 'paid', NULL, 'available', '[\"/uploads/lawyer-documents/5/documents-1787277016794-514903253.png\",\"/uploads/lawyer-documents/5/documents-1787277016798-404445090.png\",\"/uploads/lawyer-documents/5/documents-1787277016801-869203237.png\",\"/uploads/lawyer-documents/5/documents-1787278572074-815275344.png\",\"/uploads/lawyer-documents/5/documents-1787278572079-2640261.png\",\"/uploads/lawyer-documents/5/documents-1787278572080-749575071.png\",\"/uploads/lawyer-documents/5/documents-1787278572081-442440010.png\"]', NULL, NULL, NULL, '', 0, NULL, NULL, '14:39:54'),
(6, 'lawyer03', 'lawyer03@mail.com', 9, 'Citra Lestari', 'Lawyer', '2026-08-09 09:42:12', NULL, 'Wanprestasi (utang/piutang)', 750000, 103, NULL, NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, NULL, '09:25:21'),
(7, 'lawyer04', 'lawyer04@mail.com', 22, 'Dewi Anggraini', 'Lawyer', '2026-08-09 09:42:12', NULL, 'Perceraian', 800000, 104, 'paid', NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, NULL, '13:07:06'),
(8, 'lawyer05', 'lawyer05@mail.com', 15, 'Eko Wijaya', 'Lawyer', '2026-08-09 09:42:12', NULL, 'Sengketa warisan', 700000, 105, NULL, NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, NULL, '11:19:24'),
(9, 'lawyer06', 'lawyer06@mail.com', 11, 'Fajar Nugroho', 'Lawyer', '2026-08-09 09:42:12', NULL, 'Sengketa tanah', 900000, 106, NULL, NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, NULL, '09:15:44'),
(10, 'lawyer07', 'lawyer07@mail.com', 9, 'Gita Permata', 'Lawyer', '2026-08-09 09:42:12', NULL, 'Sengketa sewa rumah', 450000, 107, 'paid', NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, 10, '13:20:30'),
(11, 'lawyer08', 'lawyer08@mail.com', 15, 'Hendra Saputra', 'Lawyer', '2026-08-09 09:42:12', NULL, 'Pinjaman online bermasalah', 550000, 108, 'paid', NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, NULL, '12:55:17'),
(12, 'lawyer09', 'lawyer09@mail.com', 25, 'Indah Sari', 'Lawyer', '2026-08-09 09:42:12', 'null', 'Pencemaran nama baik', 650000, 109, NULL, NULL, 'available', '[]', NULL, NULL, NULL, '', 0, NULL, NULL, '16:34:55'),
(14, 'lawyer11', 'lawyer11@mail.com', 13, 'Kartika Putri', 'Lawyer', '2026-08-09 09:42:12', NULL, 'Wanprestasi (utang/piutang)', 850000, 111, NULL, NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, NULL, '09:08:43'),
(15, 'lawyer12', 'lawyer12@mail.com', 24, 'Lukman Hakim', 'Lawyer', '2026-08-09 09:42:12', NULL, 'Perceraian', 750000, 112, 'paid', NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, 13, '14:58:53'),
(16, 'lawyer13', 'lawyer13@mail.com', 16, 'Maya Sari', 'Lawyer', '2026-08-09 09:42:12', NULL, 'Sengketa warisan', 800000, 113, NULL, NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, NULL, '12:28:14'),
(17, 'lawyer14', 'lawyer14@mail.com', 10, 'Nanda Wijaya', 'Lawyer', '2026-08-09 09:42:12', NULL, 'Sengketa tanah', 950000, 114, NULL, NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, NULL, '09:24:33'),
(18, 'lawyer15', 'lawyer15@mail.com', 7, 'Olivia Maharani', 'Lawyer', '2026-08-09 09:42:12', NULL, 'Sengketa sewa rumah', 500000, 115, NULL, NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, NULL, '10:38:04'),
(19, 'lawyer16', 'lawyer16@mail.com', 19, 'Putra Ramadhan', 'Lawyer', '2026-08-09 09:42:12', NULL, 'Pinjaman online bermasalah', 600000, 116, NULL, NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, NULL, '16:56:40'),
(20, 'lawyer17', 'lawyer17@mail.com', 24, 'Rina Amelia', 'Lawyer', '2026-08-09 09:42:12', NULL, 'Pencemaran nama baik', 700000, 117, 'paid', NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, 8, '08:49:07'),
(53, 'new lawyer 88', 'newLawyer@mail', 1, 'full', 'lawyer', '2026-08-22 02:35:38', NULL, 'Penipuan Online', 9800, NULL, 'paid', 'jalan hoki', NULL, '[\"/uploads/lawyer-documents/53/documents-1787366138187-363383211.png\",\"/uploads/lawyer-documents/53/documents-1787366138189-71905304.png\",\"/uploads/lawyer-documents/53/documents-1787366138192-949095099.png\",\"/uploads/lawyer-documents/53/documents-1787475007457-25706284.png\",\"/uploads/lawyer-documents/53/documents-1787475007460-959409666.png\"]', NULL, NULL, '$2b$10$6Opt86Ha7HdZTG3SiuzcCuhvTg81c87EsKYMgKgJ3Lps8jJgzQZqG', '', 0, NULL, NULL, '12:15:38'),
(57, 'ok', 'oklawyer@mail.com', 90, 'ok', 'lawyer', '2026-10-11 14:08:52', NULL, 'Pencemaran nama baik', 1000, NULL, NULL, 'ok', NULL, '[\"/uploads/lawyer-documents/57/documents-1791727732352-875961269.png\",\"/uploads/lawyer-documents/57/documents-1791727732364-52541089.png\",\"/uploads/lawyer-documents/57/documents-1791727732381-969419251.png\",\"/uploads/lawyer-documents/57/documents-1791727732419-402124354.png\",\"/uploads/lawyer-documents/57/documents-1791727732441-286728721.png\"]', NULL, NULL, '$2b$10$SxfUXSEhki/mqmY3TdlXn.rfRMkcQEyh0PVihfA3Zx5vIqaeMxp4W', NULL, 0, NULL, NULL, '08:50:47'),
(58, 'ok', 'masterlawyer@mail', 25, '', 'lawyer', '2026-10-11 14:12:03', 'null', 'Penipuan online', 9800, 31, 'paid', 'ok', NULL, '[\"/uploads/lawyer-documents/58/documents-1791727923331-779546607.png\",\"/uploads/lawyer-documents/58/documents-1791727923350-757023371.png\",\"/uploads/lawyer-documents/58/documents-1791727923355-199036384.png\"]', NULL, NULL, '$2b$10$v0OS4GI2NPVOaqUf74KGZegxSZf/.VcvqvvDsrkPP4yQigLYtlz3i', NULL, 0, NULL, 7, '08:27:02'),
(69, 'john shelby', 'lawyer88@mail.com', 19, '', 'lawyer', '2026-10-25 08:16:36', 'scaled_1000806537.jpg', 'Perceraian', 890, 27, 'paid', 'briminghan', NULL, '[]', NULL, NULL, '$2b$10$nYeBewslB2X5I0.JnlovpeLfMkX51YCaUTP6mEuVgaElRQUTbVmKG', NULL, 0, NULL, 1, '16:42:49'),
(88, 'lawyer10', 'lawyer10@mail.com', 18, 'Joko Susanto', 'Lawyer', '2026-08-09 09:42:12', NULL, 'Penipuan online', 700000, 110, 'paid', NULL, 'available', NULL, NULL, NULL, NULL, '', 0, NULL, NULL, '14:13:01');

-- --------------------------------------------------------

--
-- Table structure for table `list_skill`
--

CREATE TABLE `list_skill` (
  `id` int NOT NULL,
  `skill` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `limitPrice` bigint DEFAULT NULL,
  `year` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `list_skill`
--

INSERT INTO `list_skill` (`id`, `skill`, `limitPrice`, `year`) VALUES
(1, 'Penipuan online', 38900, 5),
(5, 'new online', 89000, 2),
(6, 'Pencemaran nama baik', 5000000, 2026),
(7, 'Penipuan online', 3000000, 2026),
(8, 'Wanprestasi (utang/piutang)', 5000000, 2026),
(9, 'Perceraian', 5000000, 2026),
(10, 'Sengketa warisan', 7500000, 2026),
(11, 'Sengketa tanah', 10000000, 2026),
(12, 'Sengketa sewa rumah', 3000000, 2026),
(13, 'Pinjaman online bermasalah', 2500000, 2026);

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `payment_id` int NOT NULL,
  `order_id` int DEFAULT NULL,
  `payment_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `amount` bigint DEFAULT NULL,
  `subtotal` bigint DEFAULT NULL,
  `payment_method` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `payment_status` enum('Pending','Completed','Failed','Refunded') COLLATE utf8mb4_general_ci DEFAULT 'Pending',
  `lawyer_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `client_id` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`payment_id`, `order_id`, `payment_date`, `amount`, `subtotal`, `payment_method`, `payment_status`, `lawyer_id`, `created_at`, `client_id`) VALUES
(1, NULL, '2027-01-02 11:02:06', 890, NULL, 'bca', 'Completed', '69', '2027-01-02 04:02:06', 4),
(2, NULL, '2027-01-02 11:02:21', 890, NULL, 'bca', 'Completed', '69', '2027-01-02 04:02:21', 4),
(3, NULL, '2027-01-02 11:03:35', 890, NULL, 'bca', 'Completed', '69', '2027-01-02 04:03:35', 4),
(4, NULL, '2027-01-02 15:05:57', 890, NULL, 'bca', 'Completed', '69', '2027-01-02 08:05:57', 4),
(5, NULL, '2027-01-02 15:06:15', 890, NULL, 'bca', 'Completed', '69', '2027-01-02 08:06:15', 4),
(6, NULL, '2027-01-02 15:11:55', 890, NULL, 'bca', 'Completed', '69', '2027-01-02 08:11:55', 4);

-- --------------------------------------------------------

--
-- Table structure for table `refresh_tokens`
--

CREATE TABLE `refresh_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `token` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `revoked` tinyint(1) NOT NULL DEFAULT '0',
  `expires_at` datetime NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `refresh_tokens`
--

INSERT INTO `refresh_tokens` (`id`, `user_id`, `token`, `revoked`, `expires_at`, `created_at`) VALUES
(1, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTcyOTYyMzksImV4cCI6MTc5NzkwMTAzOX0.FlmTsFENAXoWHwAwWZLjr4cQS395X1Xx8Xrr29VIRX0', 0, '2026-12-22 07:57:19', '2026-12-15 07:57:19'),
(2, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTcyOTYyOTAsImV4cCI6MTc5NzkwMTA5MH0.HcQs6xcIvtsueYW2XKfLEb3N1W8Ic24MkRqRK6v0c5w', 0, '2026-12-22 07:58:10', '2026-12-15 07:58:10'),
(3, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTcyOTczMDksImV4cCI6MTc5NzkwMjEwOX0.hRFixYlAaRvWPvZsCO1172NAGl_3kTj7oCfclFtjNho', 0, '2026-12-22 08:15:09', '2026-12-15 08:15:09'),
(4, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTcyOTgxMjAsImV4cCI6MTc5NzkwMjkyMH0.nhPJJZCZKbCTq-kA-duQxjm_Z3Uit-Jn1EAO6RlthDw', 0, '2026-12-22 08:28:40', '2026-12-15 08:28:40'),
(5, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTcyOTgyNTcsImV4cCI6MTc5NzkwMzA1N30.8nFyIeAIA5cnz3-ZhI4hwyWLtKN70SBnB2bfQdEv9_E', 0, '2026-12-22 08:30:57', '2026-12-15 08:30:57'),
(6, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTczNDQ2MjUsImV4cCI6MTc5Nzk0OTQyNX0.tWFpjS4MFHLnKpx0ks-UWqoS7mmOV10QTIz_FL7_nMg', 0, '2026-12-22 21:23:45', '2026-12-15 21:23:45'),
(7, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTczNTkxMjQsImV4cCI6MTc5Nzk2MzkyNH0.728adq3mt1yYxYGADsSSSDyV03VpFNt-OCKLzEdPzu0', 0, '2026-12-23 01:25:24', '2026-12-16 01:25:24'),
(8, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTczNjAxMjksImV4cCI6MTc5Nzk2NDkyOX0.zmVoxYdhYwPOZ9JRh3nSGlocs4jkHr9lA-fvuWPx814', 0, '2026-12-23 01:42:09', '2026-12-16 01:42:10'),
(9, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTczODM0NDEsImV4cCI6MTc5Nzk4ODI0MX0.mAREk2lf8u9qiF96h7ceqKqj3KCwJ27Ff4LaDfto1zI', 0, '2026-12-23 08:10:41', '2026-12-16 08:10:41'),
(10, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTczODM0NjAsImV4cCI6MTc5Nzk4ODI2MH0.Tkor-NnBcZPfS8MPKbLeod__hm0SH33y-wsHcN0U6qY', 0, '2026-12-23 08:11:00', '2026-12-16 08:11:00'),
(11, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTczODQzODUsImV4cCI6MTc5Nzk4OTE4NX0.iJ_fslCqHBp2kmZsUYewJC9f9lInsInOK_qfDYMOEAE', 0, '2026-12-23 08:26:25', '2026-12-16 08:26:25'),
(12, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc0MjkwMzMsImV4cCI6MTc5ODAzMzgzM30.wG1wMfB-AAD7pIDDiE8F0MaDkDw0Vnz7MqGbeuzmcnY', 0, '2026-12-23 20:50:33', '2026-12-16 20:50:33'),
(13, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc0MzAxNDgsImV4cCI6MTc5ODAzNDk0OH0.4ElCGVvy20KXZCvDxp79WlIR3ce8kbci-rzTsOaeTTw', 0, '2026-12-23 21:09:08', '2026-12-16 21:09:08'),
(14, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc0MzExODksImV4cCI6MTc5ODAzNTk4OX0.lSn3hZbRvJx7bqaapcxqZBeAzrhgTgms1j9eDsH5s1o', 0, '2026-12-23 21:26:29', '2026-12-16 21:26:29'),
(15, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc0MzgwNTAsImV4cCI6MTc5ODA0Mjg1MH0.CjoOmTCvY3M9F0E6lXtLkcHmJz-Bi7KpQRR0B2GEOJ4', 0, '2026-12-23 23:20:50', '2026-12-16 23:20:50'),
(16, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc0Mzg5ODAsImV4cCI6MTc5ODA0Mzc4MH0.iYJ_jHtjQuX5aEsYLpKpSShvBiUtw5gPV2xojW2l-to', 0, '2026-12-23 23:36:20', '2026-12-16 23:36:20'),
(17, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc0NjAwNDYsImV4cCI6MTc5ODA2NDg0Nn0.BKqtMneSp6ErjzyawAOjnXvWmPqzSsGWYul_Bn67Hkk', 0, '2026-12-24 05:27:26', '2026-12-17 05:27:26'),
(18, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc0NjEwNTYsImV4cCI6MTc5ODA2NTg1Nn0.qtZxh8ggf8HOvx807K-7TNbTBj9wZe1l9VejdEVTxNM', 0, '2026-12-24 05:44:16', '2026-12-17 05:44:16'),
(19, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc0NjIwMjQsImV4cCI6MTc5ODA2NjgyNH0.noiD6armez1pND7FkzNNMJ2aIFeCb398R0FdMkD50G4', 0, '2026-12-24 06:00:24', '2026-12-17 06:00:24'),
(20, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1MjA5NDksImV4cCI6MTc5ODEyNTc0OX0.QArd0edrr9VheA5viL4mAZpViRnyG3yrv2t9r4rWgZs', 0, '2026-12-24 22:22:29', '2026-12-17 22:22:29'),
(21, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1MjIwNjgsImV4cCI6MTc5ODEyNjg2OH0.vQpFxf2f08o5XmljGy0NiZLsvkqKjkLgDwSYH_U3tNQ', 0, '2026-12-24 22:41:08', '2026-12-17 22:41:08'),
(22, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1MjMyODAsImV4cCI6MTc5ODEyODA4MH0.-u84guvmRCnftkzv8pKbUUI5zi_2or-CN4U1glxY_-4', 0, '2026-12-24 23:01:20', '2026-12-17 23:01:20'),
(23, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1NTQxMjEsImV4cCI6MTc5ODE1ODkyMX0.71OQ61XJx595HraaSatymphuaF1ZtFfgDWpAssTh7t8', 0, '2026-12-25 07:35:21', '2026-12-18 07:35:21'),
(24, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1NTQxMzYsImV4cCI6MTc5ODE1ODkzNn0.b9ygJeHwDKc2RqCt56hhWE0I10c28SJ_9b3wRuqGWPM', 0, '2026-12-25 07:35:36', '2026-12-18 07:35:36'),
(25, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1NTUwNzAsImV4cCI6MTc5ODE1OTg3MH0.1Y2OLBfwPMKbRiWzIOOMIl7MSHrRwBBeEAcVMyGdgCY', 0, '2026-12-25 07:51:10', '2026-12-18 07:51:10'),
(26, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1NTYxMTgsImV4cCI6MTc5ODE2MDkxOH0.4E2EuOBlOPKZ1qNibZ5swsOZUSLw_iw2PGEhz5_VAec', 0, '2026-12-25 08:08:38', '2026-12-18 08:08:38'),
(27, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1OTM1NDQsImV4cCI6MTc5ODE5ODM0NH0.4uM_BJs_rsfxsu7kTL0e8pECB2T0i2DDCGIraZnm7vQ', 0, '2026-12-25 18:32:24', '2026-12-18 18:32:24'),
(28, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1OTUyNDAsImV4cCI6MTc5ODIwMDA0MH0.iv9SVPRProNoK6c4PtQMp_X00c3_dsesyf7Wk3MGryM', 0, '2026-12-25 19:00:40', '2026-12-18 19:00:40'),
(29, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1OTY2MzgsImV4cCI6MTc5ODIwMTQzOH0.aEK4h6YfIkkeHbT5BzZS-6mVSOZ6fJG4TmGEF8P7Bdw', 0, '2026-12-25 19:23:58', '2026-12-18 19:23:58'),
(30, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1OTY3ODAsImV4cCI6MTc5ODIwMTU4MH0.gj6KDkZW7LYHU_WJ69pSDS3ih4e7iFGGoXu_XEL5kVA', 0, '2026-12-25 19:26:20', '2026-12-18 19:26:20'),
(31, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1OTc2NzAsImV4cCI6MTc5ODIwMjQ3MH0.vYuVWCEYW6Dn1XWbKXw6EPXd5dQtR9jqt958PHY7XEs', 0, '2026-12-25 19:41:10', '2026-12-18 19:41:10'),
(32, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1OTc4MjEsImV4cCI6MTc5ODIwMjYyMX0.c-hjKgDZEfgD_qegNup5bGwBIuT_PWqC2CnNmNRRQOU', 0, '2026-12-25 19:43:41', '2026-12-18 19:43:41'),
(33, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1OTgyMzcsImV4cCI6MTc5ODIwMzAzN30.UAN_U90uBeizQOeC4_NEOhl7-Dg8r2QZ1pSBUx80D1U', 0, '2026-12-25 19:50:37', '2026-12-18 19:50:37'),
(34, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1OTg5NDMsImV4cCI6MTc5ODIwMzc0M30.UoY67rvRaUe4rCYx-57Yd4QystcNiNNTAOt3xGScUAg', 0, '2026-12-25 20:02:23', '2026-12-18 20:02:23'),
(35, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc1OTk0MTQsImV4cCI6MTc5ODIwNDIxNH0.Avr1CSWassUMm3ORAcLdABkMYIFwp57Tuv2JY7GtGoA', 0, '2026-12-25 20:10:14', '2026-12-18 20:10:14'),
(36, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjEzODk4LCJleHAiOjE3OTgyMTg2OTh9.jRT8w3EYjumAHSUu-gyI0iH7jpyhGVKXiC6lIPf4mE0', 0, '2026-12-26 00:11:38', '2026-12-19 00:11:38'),
(37, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2MTQxOTUsImV4cCI6MTc5ODIxODk5NX0.yekGUheJN7d9BdXCEsztFmwqi0ZzZUvzdUmbMJg9WkQ', 0, '2026-12-26 00:16:35', '2026-12-19 00:16:35'),
(38, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NDAyNDUsImV4cCI6MTc5ODI0NTA0NX0.oMEtyMWDcCJDFu8sEouSAsIu7b0sRh-aEgGqjyiJkwQ', 0, '2026-12-26 07:30:45', '2026-12-19 07:30:45'),
(39, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NDIwODcsImV4cCI6MTc5ODI0Njg4N30.Z4DBzfp_c3mLiWucINtrdD_M8qQdYZmm50ZYhaqgJJQ', 0, '2026-12-26 08:01:27', '2026-12-19 08:01:27'),
(40, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjQyNDc0LCJleHAiOjE3OTgyNDcyNzR9.vkwXCcpW3IDlI9AP_6bwSgvh24EkS1R_WNDkmziDZhU', 0, '2026-12-26 08:07:54', '2026-12-19 08:07:54'),
(41, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NDMyODAsImV4cCI6MTc5ODI0ODA4MH0.ZPZiyMTIRljFkgvD3m_-aga987hqwZ86MaXautrCxk4', 0, '2026-12-26 08:21:20', '2026-12-19 08:21:20'),
(42, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjQ0NjE0LCJleHAiOjE3OTgyNDk0MTR9.T3HOifyTDE3BHCeeDNSyRcQXxotP-kLsj24jfQqGp1U', 0, '2026-12-26 08:43:34', '2026-12-19 08:43:34'),
(43, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NDQ2NTMsImV4cCI6MTc5ODI0OTQ1M30.zwBVIt82uO_ChPY8E60yOuZIpBpHMhyMjrqWGBH3Qj4', 0, '2026-12-26 08:44:13', '2026-12-19 08:44:13'),
(44, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NDQ2ODEsImV4cCI6MTc5ODI0OTQ4MX0.tcaMDIWett85VSv34Lv3wrCfSl7X8WxuFDXUqzNkUh0', 0, '2026-12-26 08:44:41', '2026-12-19 08:44:41'),
(45, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjQ1Njk3LCJleHAiOjE3OTgyNTA0OTd9.1kmRXaMsKtr3-SXde0ivC4vLKzsmHEXNiZRyHSvJMJk', 0, '2026-12-26 09:01:37', '2026-12-19 09:01:37'),
(46, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjQ3MjIwLCJleHAiOjE3OTgyNTIwMjB9.1JaHs-Wb9d_KnKVoIlDX6z31ufDYPCd2xwloYiO24eA', 0, '2026-12-26 09:27:00', '2026-12-19 09:27:00'),
(47, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjQ3MjMzLCJleHAiOjE3OTgyNTIwMzN9.ZQDTSk4V1wCW4UqZNsSDeKHzKoQId4XUMr5E0ZqSzJc', 0, '2026-12-26 09:27:13', '2026-12-19 09:27:13'),
(48, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NDcyNjQsImV4cCI6MTc5ODI1MjA2NH0.-FHFvlNQSIJl36M68m28KFhwz-Q5zw9CXagq5Uq5IJo', 0, '2026-12-26 09:27:44', '2026-12-19 09:27:44'),
(49, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NDgxOTUsImV4cCI6MTc5ODI1Mjk5NX0.sCM7B2eidLgmSjR5ZValGwGwWwIlLiuJG0_lffTn3fw', 0, '2026-12-26 09:43:15', '2026-12-19 09:43:15'),
(50, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NDgyNTQsImV4cCI6MTc5ODI1MzA1NH0.OJ6amkWqk8Qc3-FQ7Nod0xc6S0q8HjEKPpp0c8GaK90', 0, '2026-12-26 09:44:14', '2026-12-19 09:44:14'),
(51, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjQ4Mjg1LCJleHAiOjE3OTgyNTMwODV9.iW-qd-YFkYbQt-_HxAQufz2lnTFKRsTY6Du3Q0tJmh8', 0, '2026-12-26 09:44:45', '2026-12-19 09:44:45'),
(52, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjQ4Njg3LCJleHAiOjE3OTgyNTM0ODd9.chN6qF3Ktd5OQILgSQFWCTjPoM4CMuX1JXFWQzfW8BU', 0, '2539-11-05 11:34:30', '2026-12-19 09:51:27'),
(53, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NDg3MjQsImV4cCI6MTc5ODI1MzUyNH0.NFNHdnArk13imvW11BeXxKhkZR46I26IL6ndiSHAGTw', 0, '2539-11-05 11:40:40', '2026-12-19 09:52:04'),
(54, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjQ5NDc2LCJleHAiOjE3OTgyNTQyNzZ9.uBnHwBeOpdZrkiMbqDJv2K1_n-iQQh-G2djHqwyqWDI', 0, '2539-11-05 13:46:00', '2026-12-19 10:04:36'),
(55, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NDk0OTQsImV4cCI6MTc5ODI1NDI5NH0.w2Prq0Ob61s1UB3k2NywbsN9xpr11A_dfIRxq_ZV_yc', 0, '2539-11-05 13:49:00', '2026-12-19 10:04:54'),
(56, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjQ5NTIyLCJleHAiOjE3OTgyNTQzMjJ9.KSicgPWEE4heKz_4RlWGibyXXL7aYPogFlBfUIDxpjI', 0, '2539-11-05 13:53:40', '2026-12-19 10:05:22'),
(57, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NTAxMzAsImV4cCI6MTc5ODI1NDkzMH0.UHdho3GRTkwgTizD4d9CA3C-vxvhaTgEJWy5m0bzmFE', 0, '2539-11-05 15:35:00', '2026-12-19 10:15:30'),
(58, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjUwMTM4LCJleHAiOjE3OTgyNTQ5Mzh9.TkyqKZWnR9EylDM7A4uad98pkpsGfoYBpXKb7UCVBhU', 0, '2539-11-05 15:36:20', '2026-12-19 10:15:38'),
(59, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjUwNzQzLCJleHAiOjE3OTgyNTU1NDN9.CveZYDt1gCHCODubmPBCvLZ3zGQYDK_ayRhL22QLfJA', 0, '2026-12-26 10:25:43', '2026-12-19 10:25:44'),
(60, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjUwNzQ0LCJleHAiOjE3OTgyNTU1NDR9.KJ1jzKiRTBLpkQeuByiW5nS19z1QTvVf2B47N_DH-_Y', 0, '2026-12-26 10:25:44', '2026-12-19 10:25:44'),
(61, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjUwNzQ0LCJleHAiOjE3OTgyNTU1NDR9.KJ1jzKiRTBLpkQeuByiW5nS19z1QTvVf2B47N_DH-_Y', 0, '2026-12-26 10:25:44', '2026-12-19 10:25:44'),
(62, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NTA3NTIsImV4cCI6MTc5ODI1NTU1Mn0.ldByPIWPktunfxGXzcYRi3VVo3eRGAyc4OnjrSQzUoY', 0, '2026-12-26 10:25:52', '2026-12-19 10:25:52'),
(63, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NTYxOTQsImV4cCI6MTc5ODI2MDk5NH0.Iuw1oOhAKuzAXZTnQb4FM4eYMj3TjV-_mH7ehAJvubM', 0, '2026-12-26 11:56:34', '2026-12-19 11:56:35'),
(64, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NTc0MjMsImV4cCI6MTc5ODI2MjIyM30.v4I8IUNIsi7xoGOdSsm9RgkLwCJQQ_SGp3LSTEc0Crg', 0, '2026-12-26 12:17:03', '2026-12-19 12:17:03'),
(65, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NTg0MzcsImV4cCI6MTc5ODI2MzIzN30.9yOJa4iCXYUhx8Wfl5iSS47iFksNfijdGgxVfiNfzcI', 0, '2026-12-26 12:33:57', '2026-12-19 12:33:57'),
(66, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NTk4NjMsImV4cCI6MTc5ODI2NDY2M30.Fq0GKdfBDvQuQCCUk_8BN2ztVMgIbOkUdBn1EUFZldg', 0, '2026-12-26 12:57:43', '2026-12-19 12:57:43'),
(67, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NTk5MzUsImV4cCI6MTc5ODI2NDczNX0.9ncOzbEAnBOM06ulXWopqPylCNc_FZC2mRa1lE10XCw', 0, '2026-12-26 12:58:55', '2026-12-19 12:58:55'),
(68, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NjA2NzEsImV4cCI6MTc5ODI2NTQ3MX0.aDn2r7132coV_tjlQJQItRNpPsQ959UdQPCAf-C3OZs', 0, '2026-12-26 13:11:11', '2026-12-19 13:11:11'),
(69, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NjEyMDEsImV4cCI6MTc5ODI2NjAwMX0.e_Sz_tVqQUausG8y6QWhmm2jnpZgD1_xWLxhZ7VJn0o', 0, '2026-12-26 13:20:01', '2026-12-19 13:20:01'),
(70, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NjI1NDEsImV4cCI6MTc5ODI2NzM0MX0.7n6Ws-J3aLyJAJg2W-IGpo4MxZfpeXGLLN4o0W_hRVA', 0, '2026-12-26 13:42:21', '2026-12-19 13:42:21'),
(71, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NjM2ODcsImV4cCI6MTc5ODI2ODQ4N30.tUDoaGdWVr4KFKOFEFy6_O4eUu92Wzf_sXnMchJ4LGU', 0, '2026-12-26 14:01:27', '2026-12-19 14:01:27'),
(72, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjY0ODIxLCJleHAiOjE3OTgyNjk2MjF9.nUbRBeeH76At05FUOeZMwx3T_9KPyRzADhpJhRXvD2Y', 0, '2026-12-26 14:20:21', '2026-12-19 14:20:21'),
(73, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NjQ4NjIsImV4cCI6MTc5ODI2OTY2Mn0.AQKmqCN__qncmO4JJeatZEEeHAUnHXt_lhLdB1aDi4U', 0, '2026-12-26 14:21:02', '2026-12-19 14:21:02'),
(74, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NjczNjMsImV4cCI6MTc5ODI3MjE2M30.UQEGe9WKss0ou2ugnMxLVvL0Ru13GsSztTOcq9Uf9EQ', 0, '2026-12-26 15:02:43', '2026-12-19 15:02:43'),
(75, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2Njk5OTksImV4cCI6MTc5ODI3NDc5OX0.Vdc-Y8GxTTsDtpL_N2clBsXGNQJLCSjz7O11PZU3fAE', 0, '2026-12-26 15:46:39', '2026-12-19 15:46:39'),
(76, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NzAwNDAsImV4cCI6MTc5ODI3NDg0MH0.1zS4FS3AEW6MvteDJJ568GsH15AFy3RdhA53Zfjx9vc', 0, '2026-12-26 15:47:20', '2026-12-19 15:47:20'),
(77, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NzAxNDgsImV4cCI6MTc5ODI3NDk0OH0.g9gz4ZLi_x9fqW2uijxmFnhlcC6vFU1ZWa64x5ig06k', 0, '2026-12-26 15:49:08', '2026-12-19 15:49:08'),
(78, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NzA5OTAsImV4cCI6MTc5ODI3NTc5MH0.hv0lhe5PvQ7EtHGVWuumP_phsZTWXIzUK8996BAYHAw', 0, '2026-12-26 16:03:10', '2026-12-19 16:03:10'),
(79, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2NzEwMDQsImV4cCI6MTc5ODI3NTgwNH0.3CLZMygmvoLybfepyplmotM5KH-jKb6mUdSAdOxM7ZY', 0, '2026-12-26 16:03:24', '2026-12-19 16:03:24'),
(80, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjgwNDYzLCJleHAiOjE3OTgyODUyNjN9.DVUN7E7z7kvvOExPZwTnwDKfTB21OkSDQNijI9u42zo', 0, '2026-12-26 18:41:03', '2026-12-19 18:41:03'),
(81, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2ODA0OTEsImV4cCI6MTc5ODI4NTI5MX0.vzWNoUqmVLfkwYc5npxhGm1kwpRH-RaxvyBsHdMhtzM', 0, '2026-12-26 18:41:31', '2026-12-19 18:41:31'),
(82, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2ODA2MzgsImV4cCI6MTc5ODI4NTQzOH0.0UIcw3fjgT00dmzHgN3Qs-kc0ciRBWknc6vKTnv5Zv0', 0, '2026-12-26 18:43:58', '2026-12-19 18:43:58'),
(83, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjgwNjk3LCJleHAiOjE3OTgyODU0OTd9.oEVhYhbJpDdZT5jcCxkLVnvlu_ldXc9pgt9Mz5FZg4Q', 0, '2026-12-26 18:44:57', '2026-12-19 18:44:57'),
(84, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTc2ODE2MDksImV4cCI6MTc5ODI4NjQwOX0.1ADC5IZnakQr8Y90sK2ajxv1V5Ungh7f_-rRGtQ819c', 0, '2026-12-26 19:00:09', '2026-12-19 19:00:09'),
(85, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjgxNjM5LCJleHAiOjE3OTgyODY0Mzl9.clxduvwgQuYlfJsNRl62rGkawgRDJE98VQ-4JuOYtrI', 0, '2026-12-26 19:00:39', '2026-12-19 19:00:39'),
(86, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk3NjgxNjYwLCJleHAiOjE3OTgyODY0NjB9.-LKxN7bMKLlukR_dw2Zv7spFJgOIdSKNwgyjpKg4ClE', 0, '2026-12-26 19:01:00', '2026-12-19 19:01:00'),
(87, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4MDM5MDgwLCJleHAiOjE3OTg2NDM4ODB9.APeoh0KgM6uiwEEyWmjzL06q85aAlyXnqoWfbKf8_b8', 0, '2026-12-30 22:18:00', '2026-12-23 22:18:00'),
(88, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4MDM5MDk0LCJleHAiOjE3OTg2NDM4OTR9.U3ejHQYwaS1uNK8HlRlFB0MH_mPTxpunuEXW4ab_GC4', 0, '2026-12-30 22:18:14', '2026-12-23 22:18:14'),
(89, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgwMzkxMTEsImV4cCI6MTc5ODY0MzkxMX0.cc80kEICT3VLaTqG1a24Og7h_kV6hJOUApVkSXp9lEI', 0, '2026-12-30 22:18:31', '2026-12-23 22:18:31'),
(90, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgwMzk0ODgsImV4cCI6MTc5ODY0NDI4OH0.ZGPrnPCIqmzKBZrQpaBfFDwNOKHfW3ROXjvg29gbCx4', 0, '2026-12-30 22:24:48', '2026-12-23 22:24:48'),
(91, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgwMzk1MjQsImV4cCI6MTc5ODY0NDMyNH0.b6twi7xEz8BXpqtFd0ZlM_XsZMuGo6tFHY2RP-sGGlA', 0, '2026-12-30 22:25:24', '2026-12-23 22:25:24'),
(92, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgwMzk2MTgsImV4cCI6MTc5ODY0NDQxOH0.PQ3gvUv9q0B1cvbxk18SClFxAZ3fBcMmHBdoIoLxKRw', 0, '2026-12-30 22:26:58', '2026-12-23 22:26:58'),
(93, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgwMzk4NTgsImV4cCI6MTc5ODY0NDY1OH0.gGOutZzXq9DDl77l0hmR4JG7tVDUk5QC4aMk_UfWWAw', 0, '2026-12-30 22:30:58', '2026-12-23 22:30:58'),
(94, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4MDM5OTAzLCJleHAiOjE3OTg2NDQ3MDN9.M0XjWeFZdTnJOWHr_NQqNsLqBtbmlMBKPDwLTpAOh6w', 0, '2026-12-30 22:31:43', '2026-12-23 22:31:43'),
(95, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgwMzk5MjUsImV4cCI6MTc5ODY0NDcyNX0.kE37g30jcsZB6ZbXKwJjYexkQe6Ou-lt7IBa0leBkuQ', 0, '2026-12-30 22:32:05', '2026-12-23 22:32:05'),
(96, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgwNDA1MjgsImV4cCI6MTc5ODY0NTMyOH0.9yGyIL2SufIJa43k1qeQ_IHiIPVx9_M2vwPjA256kG4', 0, '2026-12-30 22:42:08', '2026-12-23 22:42:08'),
(97, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4MDQwNTU4LCJleHAiOjE3OTg2NDUzNTh9.Zf91QcpEoN5ZeQZuwIsoMhUH1waqYxogKmH7v0sRCY0', 0, '2026-12-30 22:42:38', '2026-12-23 22:42:38'),
(98, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgwNDE0NjMsImV4cCI6MTc5ODY0NjI2M30.W2ya4dj_N4PHkPzI32dpr77k0AMwp7iwQOGjn7eQk_s', 0, '2026-12-30 22:57:43', '2026-12-23 22:57:43'),
(99, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4MDQxNTI5LCJleHAiOjE3OTg2NDYzMjl9.-rzsudEomb0C6IPY88inapm1Ztb8oMUpzeFfonnIUVc', 0, '2026-12-30 22:58:49', '2026-12-23 22:58:49'),
(100, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgwNDE1NDgsImV4cCI6MTc5ODY0NjM0OH0.CpvL80PV-xTtvUwlAD2uapoIfonV-T89BdnNCXgiBII', 0, '2026-12-30 22:59:08', '2026-12-23 22:59:08'),
(101, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4MDQxNTcyLCJleHAiOjE3OTg2NDYzNzJ9.XB55A-ojSdQ4Lwm6fdkWLQIRK5Ynf7Yh1eoP3dIPJ58', 0, '2026-12-30 22:59:32', '2026-12-23 22:59:32'),
(102, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgwNDE3MTUsImV4cCI6MTc5ODY0NjUxNX0.wtdu2takQXl94bKqS42H1oFwMJd2m_VPfGgkWXVw5E0', 0, '2026-12-30 23:01:55', '2026-12-23 23:01:55'),
(103, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4MDQzOTEyLCJleHAiOjE3OTg2NDg3MTJ9.rlkw3Cs4i3sWFPnTPndFbDa3ySAf1si_-R3rhhDv63U', 0, '2026-12-30 23:38:32', '2026-12-23 23:38:32'),
(104, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgwNDM5MjQsImV4cCI6MTc5ODY0ODcyNH0.bLs3mtdPgbVKSF1KFYPRguNVb6RZ8rQEngQ15Njk5qs', 0, '2026-12-30 23:38:44', '2026-12-23 23:38:44'),
(105, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgwNDM5MzUsImV4cCI6MTc5ODY0ODczNX0.0IvgeUkLngVcevdM5EUqKT136ls8B1naztL8B2Qahik', 0, '2026-12-30 23:38:55', '2026-12-23 23:38:55'),
(106, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4MDQzOTgzLCJleHAiOjE3OTg2NDg3ODN9.MyoZTu6s7ouoS_7b8k9-QtJU97qadTPLOAbfoyUzGsM', 0, '2026-12-30 23:39:43', '2026-12-23 23:39:43'),
(107, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgzNTU5NjMsImV4cCI6MTc5ODk2MDc2M30.96_sVUXQ8_y-tgVet6Ht7rt562Dl-A4H7Lm79-X9gX8', 0, '2027-01-03 14:19:23', '2026-12-27 14:19:23'),
(108, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4MzU2MDU5LCJleHAiOjE3OTg5NjA4NTl9.6EqMsqDIF4-YUo-RmoROJLpHeozB44m0-xR3DkTDip8', 0, '2027-01-03 14:20:59', '2026-12-27 14:20:59'),
(109, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgzNTYwNzQsImV4cCI6MTc5ODk2MDg3NH0.cWs97S2DMGCHDxsTUhavcShdsEEy5FvuhIwhfQw1GXc', 0, '2027-01-03 14:21:14', '2026-12-27 14:21:14'),
(110, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgzNTgwNzAsImV4cCI6MTc5ODk2Mjg3MH0.pAM8PQkRiDKxjNfR8D05RCGl6Cg4EfukggyuE8RV75o', 0, '2027-01-03 14:54:30', '2026-12-27 14:54:30'),
(111, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgzNTkxODIsImV4cCI6MTc5ODk2Mzk4Mn0.ussyFrO-bRgFRtkNBTi6n_8lvWlSmzoj6zwD1_-isGQ', 0, '2027-01-03 15:13:02', '2026-12-27 15:13:02'),
(112, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgzNjAyNTYsImV4cCI6MTc5ODk2NTA1Nn0.pn-7vx9KnoBUmgtMuzVMY7vLr76DS2D0gJxSNNSdIpQ', 0, '2027-01-03 15:30:56', '2026-12-27 15:30:56'),
(113, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgzNjE1NTUsImV4cCI6MTc5ODk2NjM1NX0.lQXdmI5YjkJHQixljFsrLLpPsYxXojw1iSaIsxe6cMc', 0, '2027-01-03 15:52:35', '2026-12-27 15:52:35'),
(114, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgzNjU0NzUsImV4cCI6MTc5ODk3MDI3NX0.udDaW5n2eXA5NWmzGenWy8xP3IKwFDWhFtG3tdqNpQg', 0, '2027-01-03 16:57:55', '2026-12-27 16:57:55'),
(115, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4MzY2NzEzLCJleHAiOjE3OTg5NzE1MTN9.nrHPCueTEcJosrKIBA_MsHWsfBnRdd6C5QLwt1Fxldo', 0, '2027-01-03 17:18:33', '2026-12-27 17:18:33'),
(116, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgzNjY3MzksImV4cCI6MTc5ODk3MTUzOX0.G2lvNiLjbEglmOQN-kFmjrgswtg26lQNLx5ocn1kdzg', 0, '2027-01-03 17:18:59', '2026-12-27 17:18:59'),
(117, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgzNzQwMTQsImV4cCI6MTc5ODk3ODgxNH0.nUjQPONoE2zw8gl4oEaslbZtaKoHU22BagyTvJN9V1k', 0, '2027-01-03 19:20:14', '2026-12-27 19:20:14'),
(118, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4Mzk5MDYzLCJleHAiOjE3OTkwMDM4NjN9.VzDd0mGZsmJ2hbkpojUQ9J5scaAkwRJmHzShfl52R0A', 0, '2027-01-04 02:17:43', '2026-12-28 02:17:43'),
(119, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4Mzk5MDc1LCJleHAiOjE3OTkwMDM4NzV9.w6qO8V1IehjO3WPo9j7L8KEc_mG0RsxwqL4S8u4rPHE', 0, '2027-01-04 02:17:55', '2026-12-28 02:17:55'),
(120, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTgzOTkxMDQsImV4cCI6MTc5OTAwMzkwNH0.3TgXBSJjBhf2S0wFPdlFyLy6CB_I2XAeEL_IwZenKQg', 0, '2027-01-04 02:18:24', '2026-12-28 02:18:24'),
(121, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg0NDUwOTUsImV4cCI6MTc5OTA0OTg5NX0.ywBxtLT3vgeaZzuyRPqi_eo9zW6swmUd7gLKX8PKvFI', 0, '2027-01-04 15:04:55', '2026-12-28 15:04:55'),
(122, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NDQ1MTA4LCJleHAiOjE3OTkwNDk5MDh9.-iC10YF6g6X7JmXK64mwNJSd-jYjzcqK1zuPYN7sJvE', 0, '2027-01-04 15:05:08', '2026-12-28 15:05:08'),
(123, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg0NDYwMDksImV4cCI6MTc5OTA1MDgwOX0.K3OpwD0U2SgZBT9Q_92JmSV3pVSFgs2VX6oMFbljpRs', 0, '2027-01-04 15:20:09', '2026-12-28 15:20:09'),
(124, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg0NDk0MDIsImV4cCI6MTc5OTA1NDIwMn0.i03i65VMq-gfesLdlWYBKDRdZCuyPYxVQoMcx94dhOc', 0, '2027-01-04 16:16:42', '2026-12-28 16:16:42'),
(125, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg0NjYwMDgsImV4cCI6MTc5OTA3MDgwOH0.CkLh9N1kl1GM5A4eS3JXUxQinhgqIJ3eH7jMA63I5cU', 0, '2027-01-04 20:53:28', '2026-12-28 20:53:28'),
(126, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg0NjYwMDgsImV4cCI6MTc5OTA3MDgwOH0.CkLh9N1kl1GM5A4eS3JXUxQinhgqIJ3eH7jMA63I5cU', 0, '2027-01-04 20:53:28', '2026-12-28 20:53:28'),
(127, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NDY2NTc3LCJleHAiOjE3OTkwNzEzNzd9.vsczNlakh2fvbMVGrHn2t_Kn2VcYoeWa1U5N3d_a7ow', 0, '2027-01-04 21:02:57', '2026-12-28 21:02:57'),
(128, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NTI2NzgzLCJleHAiOjE3OTkxMzE1ODN9.v1HCohzrjP-IW84G_tSefgpALfQhBxciP_IHQE-F98A', 0, '2027-01-05 13:46:23', '2026-12-29 13:46:23'),
(129, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg1MjY4MjAsImV4cCI6MTc5OTEzMTYyMH0.PTiHWHjZIZYtlcIYKO9-tSuGSxbNb1Jhrwp4ZGAL-aY', 0, '2027-01-05 13:47:00', '2026-12-29 13:47:00'),
(130, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg1Mjg1NjQsImV4cCI6MTc5OTEzMzM2NH0.aGF5Ef4E9ZGzIymkalEpmLWzhCRsZJDovCaUpIClRn4', 0, '2027-01-05 14:16:04', '2026-12-29 14:16:04'),
(131, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg1Mjg1NzgsImV4cCI6MTc5OTEzMzM3OH0.ZFlO0sLMspQAlqw50j7U8QhliGx16cn3-7eM9R156Js', 0, '2027-01-05 14:16:18', '2026-12-29 14:16:18'),
(132, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NTI4NjM5LCJleHAiOjE3OTkxMzM0Mzl9.Gs-GqPn5Pd-WcR7xtSmOB7__Gf2Qbd2LqpPPimheX5Q', 0, '2027-01-05 14:17:19', '2026-12-29 14:17:19'),
(133, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NTMwNTEzLCJleHAiOjE3OTkxMzUzMTN9.W-NpfxxKW_NvGN8RqgChFKr8vudwnxk5ynfj9Zmx0wg', 0, '2027-01-05 14:48:33', '2026-12-29 14:48:33'),
(134, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg1MzA1NDQsImV4cCI6MTc5OTEzNTM0NH0.o7kKJ9FosfujSZQvIzz_DnO27rev6SGpNTq43ik_kF4', 0, '2027-01-05 14:49:04', '2026-12-29 14:49:04'),
(135, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg1MzIyNDAsImV4cCI6MTc5OTEzNzA0MH0.XVC-fO4TVRksziWM-UEHyizKZV5W0D7BCYOAXm7U0hU', 0, '2027-01-05 15:17:20', '2026-12-29 15:17:20'),
(136, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg1MzMyOTMsImV4cCI6MTc5OTEzODA5M30.xuu_urE5p0WGjeEBRh51RaLIcXKTT2bFXZQGhklYOxw', 0, '2027-01-05 15:34:53', '2026-12-29 15:34:53'),
(137, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg1Mzc0MDksImV4cCI6MTc5OTE0MjIwOX0.dcxZll-C63MaNaRmjhwSKKIAo0A6KXta4jVJa5edWoo', 0, '2027-01-05 16:43:29', '2026-12-29 16:43:29'),
(138, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NTM3ODI0LCJleHAiOjE3OTkxNDI2MjR9.vS07tw7NT-wibcOL4ifOFESqxV1E28sVRPZA2OiAskE', 0, '2027-01-05 16:50:24', '2026-12-29 16:50:24'),
(139, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg1NjAwMDQsImV4cCI6MTc5OTE2NDgwNH0.yu1bWIxruZf_9VTJxLYJmCuyM0lug5qqhmKLB3lkQSM', 0, '2027-01-05 23:00:04', '2026-12-29 23:00:05'),
(140, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg1NjAwMDQsImV4cCI6MTc5OTE2NDgwNH0.yu1bWIxruZf_9VTJxLYJmCuyM0lug5qqhmKLB3lkQSM', 0, '2027-01-05 23:00:04', '2026-12-29 23:00:05'),
(141, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg1NjAwMzUsImV4cCI6MTc5OTE2NDgzNX0.ELvHWAsnmBmHdMPJBDQFvFvM9am0KtQArdrRFX8pnjs', 0, '2027-01-05 23:00:35', '2026-12-29 23:00:35'),
(142, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NTYwMDk0LCJleHAiOjE3OTkxNjQ4OTR9.pmtfKvoZZOp0BOK5ue9-gcfWZTpPdJU4dTC4pzxzJRY', 0, '2027-01-05 23:01:34', '2026-12-29 23:01:34'),
(143, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjExMzA1LCJleHAiOjE3OTkyMTYxMDV9.2alxN3VKt-lMQM1TL1jWrqSqNXFn0w127J8feQduJlI', 0, '2027-01-06 13:15:05', '2026-12-30 13:15:05'),
(144, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2MTEzOTMsImV4cCI6MTc5OTIxNjE5M30.Qm11O_4npLk35mb-vdEbpvuRy8A_4N-q-WrOV6hn2DM', 0, '2027-01-06 13:16:33', '2026-12-30 13:16:33'),
(145, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2MTM3MTMsImV4cCI6MTc5OTIxODUxM30.9PlOlwwcLJNvQkA8RA9g8iKmUjjYrlVcGoep4lvGZII', 0, '2027-01-06 13:55:13', '2026-12-30 13:55:13'),
(146, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjEzNzYyLCJleHAiOjE3OTkyMTg1NjJ9.VYIIQepOk22PlMe1iVc6WxGB3KXU7580SuuJoWyP6H8', 0, '2027-01-06 13:56:02', '2026-12-30 13:56:02'),
(147, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjE2NjcxLCJleHAiOjE3OTkyMjE0NzF9.9ThHSIF3RImu8BFZ4pJG5bovk2sJnMoKVA3_VNWMrzs', 0, '2027-01-06 14:44:31', '2026-12-30 14:44:31'),
(148, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2MTY2ODgsImV4cCI6MTc5OTIyMTQ4OH0.JkAbRPDUkZ1cqHYKRZJRdSVAYO6XOW5tPR5lB58tDw0', 0, '2027-01-06 14:44:48', '2026-12-30 14:44:48'),
(149, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2MTg0MzksImV4cCI6MTc5OTIyMzIzOX0.7tbE0LyUMIyG1kRb9GdrNTRI9saSjGzB7nkzShiqLVE', 0, '2027-01-06 15:13:59', '2026-12-30 15:13:59'),
(150, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjE4NDU0LCJleHAiOjE3OTkyMjMyNTR9.COHZlywBw84oKkHzubdXlrgQNX7Hm82ARVytBnqTfGA', 0, '2027-01-06 15:14:14', '2026-12-30 15:14:14'),
(151, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2MjE3OTUsImV4cCI6MTc5OTIyNjU5NX0.gSD7BG0cOmj5gjTNYzBPz9m44NleJ66jtaVnJqV11Lk', 0, '2027-01-06 16:09:55', '2026-12-30 16:09:55'),
(152, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjIxODE1LCJleHAiOjE3OTkyMjY2MTV9.qVm863FoyetCHOvzYh23L4rgFS1kcJxRDBUFur4FPCA', 0, '2027-01-06 16:10:15', '2026-12-30 16:10:15'),
(153, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2MjI3NzIsImV4cCI6MTc5OTIyNzU3Mn0.3bMyzIG0_NU10SIDTzxwvy4pehi-UYrRQdIagNQaRmk', 0, '2027-01-06 16:26:12', '2026-12-30 16:26:12'),
(154, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjIyNzk4LCJleHAiOjE3OTkyMjc1OTh9.nVIv2x-DQ8WdD98_PrfrCOJzFnVkDMB2YvZBweSJ0YA', 0, '2027-01-06 16:26:38', '2026-12-30 16:26:38'),
(155, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2MjM0NTAsImV4cCI6MTc5OTIyODI1MH0.O5m3Fm4Di_2QQaOFm-T3XVJNp2dhuzIiLNLTJj9cHFo', 0, '2027-01-06 16:37:30', '2026-12-30 16:37:30'),
(156, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2MjM5MTMsImV4cCI6MTc5OTIyODcxM30.XfCmH6UxkVxZagPvSt4QpZoFAv58T6sfcBZtlQsap5k', 0, '2027-01-06 16:45:13', '2026-12-30 16:45:13'),
(157, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjI0ODM5LCJleHAiOjE3OTkyMjk2Mzl9.goyli-6JkI03HjDjQIcVOpa5m8HxRRAouCi8xsRdcOA', 0, '2027-01-06 17:00:39', '2026-12-30 17:00:39'),
(158, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2MjQ5MDMsImV4cCI6MTc5OTIyOTcwM30.yHyoo4pc6D0RGDERizmnvSp-fE3K3lDmRfjFxJvSXlc', 0, '2027-01-06 17:01:43', '2026-12-30 17:01:43'),
(159, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjI0OTE2LCJleHAiOjE3OTkyMjk3MTZ9.ZY9h216k2GmYp53yUl_CwmArOxmkbEobWMoJkKyRjZ0', 0, '2027-01-06 17:01:56', '2026-12-30 17:01:56'),
(160, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjI1NDI5LCJleHAiOjE3OTkyMzAyMjl9.YRl3Fav8cyNe2HNAcATRA0cxEOdJ7LwGKUKTw0DlCec', 0, '2027-01-06 17:10:29', '2026-12-30 17:10:29'),
(161, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjI1NDgyLCJleHAiOjE3OTkyMzAyODJ9.Q6RjGSd0qD8zo_Hxvz7V-vlwNEzXI1s1Yqscnx0hpQ4', 0, '2027-01-06 17:11:22', '2026-12-30 17:11:22'),
(162, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjI2NjExLCJleHAiOjE3OTkyMzE0MTF9.tqCpoacRcbzIIU8i6CQgUJfAvSYqr0pJg-ygx7TgNpk', 0, '2027-01-06 17:30:11', '2026-12-30 17:30:11'),
(163, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2MjY5MTgsImV4cCI6MTc5OTIzMTcxOH0.8wBpto6C2LwueQ4Zou0s5uk2_A-OE9KMCH90jzDh54k', 0, '2027-01-06 17:35:18', '2026-12-30 17:35:18'),
(164, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjQwMjk3LCJleHAiOjE3OTkyNDUwOTd9.Z8R_2K1twCGAq6x5ImhFhBYbuapCtbJ8rEtC0zO_alQ', 0, '2027-01-06 21:18:17', '2026-12-30 21:18:17'),
(165, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2NDA0NjYsImV4cCI6MTc5OTI0NTI2Nn0.6m1Aeu5EMxrw-mmT1rccz1MIcvGXEK-va2GitJp9aB8', 0, '2027-01-06 21:21:06', '2026-12-30 21:21:06'),
(166, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjQxMzM0LCJleHAiOjE3OTkyNDYxMzR9.58np3YGHbYHnDeiuo8MVk3evv8nwTkRwut2s44fTE8s', 0, '2027-01-06 21:35:34', '2026-12-30 21:35:34'),
(167, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjU1NjI2LCJleHAiOjE3OTkyNjA0MjZ9.3CJOwta1QIzKEn5tSp7C8KL8i6JbQ7t6o4YSd0gcktE', 0, '2027-01-07 01:33:46', '2026-12-31 01:33:46'),
(168, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjU1NjI2LCJleHAiOjE3OTkyNjA0MjZ9.3CJOwta1QIzKEn5tSp7C8KL8i6JbQ7t6o4YSd0gcktE', 0, '2027-01-07 01:33:46', '2026-12-31 01:33:46'),
(169, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjU1NjI2LCJleHAiOjE3OTkyNjA0MjZ9.3CJOwta1QIzKEn5tSp7C8KL8i6JbQ7t6o4YSd0gcktE', 0, '2027-01-07 01:33:46', '2026-12-31 01:33:46'),
(170, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2NTU3OTksImV4cCI6MTc5OTI2MDU5OX0.7PpIOs7oNCj1QWYOWCgsTqOkb3mXErufF4lqaMCMxJ8', 0, '2027-01-07 01:36:39', '2026-12-31 01:36:39'),
(171, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjU2MTk5LCJleHAiOjE3OTkyNjA5OTl9.jW6rEDb-Pd_TP8zFfW7Giyr86FhMEXI3pAvDXk7xNaY', 0, '2027-01-07 01:43:19', '2026-12-31 01:43:19'),
(172, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjU2NDk1LCJleHAiOjE3OTkyNjEyOTV9.xRGjdw27GAGhK_G8vMS2VtpRKUH0PudwC4xi0oBnXdA', 0, '2027-01-07 01:48:15', '2026-12-31 01:48:15'),
(173, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjU2NDk1LCJleHAiOjE3OTkyNjEyOTV9.xRGjdw27GAGhK_G8vMS2VtpRKUH0PudwC4xi0oBnXdA', 0, '2027-01-07 01:48:15', '2026-12-31 01:48:15'),
(174, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2NTY3OTEsImV4cCI6MTc5OTI2MTU5MX0.GgTBvsvfYR-I9f8ehgce8aeiKB4BYHlFHM4vYyfEdfI', 0, '2027-01-07 01:53:11', '2026-12-31 01:53:11'),
(175, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NjU3MzQ1LCJleHAiOjE3OTkyNjIxNDV9.9dxZuyFKmCWuVb8WUxf9467qJzHwwPDygY-EbmWf0nM', 0, '2027-01-07 02:02:25', '2026-12-31 02:02:25'),
(176, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2ODY5MzQsImV4cCI6MTc5OTI5MTczNH0.3On3aQNBRVpq7vTE4EJXCr1Rl2IYHpyGVHOQ6XuGAp0', 0, '2027-01-07 10:15:34', '2026-12-31 10:15:34'),
(177, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4Njg2OTUwLCJleHAiOjE3OTkyOTE3NTB9.4b7nonNcuWpPrF_e7YcaWuteaLFPRzIAIWW1G47mEG8', 0, '2027-01-07 10:15:50', '2026-12-31 10:15:50'),
(178, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2ODg0NDcsImV4cCI6MTc5OTI5MzI0N30.yJkjsq9ppoVI18Rx_OkeXF65A_HSlCiV82RBTVxbveI', 0, '2027-01-07 10:40:47', '2026-12-31 10:40:47'),
(179, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4Njg4NDYwLCJleHAiOjE3OTkyOTMyNjB9.A2EPDqEhic-75Ne2RP7-4vX8-5-Ct2K-jp3biBLsxQA', 0, '2027-01-07 10:41:00', '2026-12-31 10:41:00'),
(180, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg2OTgxNDksImV4cCI6MTc5OTMwMjk0OX0.CD_BOyE2L177VOZ4fQhAUATxZvdOPudhwWOAbQs3eDo', 0, '2027-01-07 13:22:29', '2026-12-31 13:22:29'),
(181, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4Njk4MzAzLCJleHAiOjE3OTkzMDMxMDN9.POt1kzVRG8ljrt6q4e2jMjyIN-CHxfmEDnV7B9wZ6lc', 0, '2027-01-07 13:25:03', '2026-12-31 13:25:03'),
(182, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg3MDcwMTcsImV4cCI6MTc5OTMxMTgxN30.pWSed5aGlB6Wb4yc9jeymeAkeZOdD9dz3W073Hz4SNw', 0, '2027-01-07 15:50:17', '2026-12-31 15:50:17'),
(183, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg3MDc5ODMsImV4cCI6MTc5OTMxMjc4M30.U-zOcaAUCBPIfjrcaCWo53Yitx_wpdh8PLaNTEeZvnM', 0, '2027-01-07 16:06:23', '2026-12-31 16:06:23'),
(184, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg3MDkxNDUsImV4cCI6MTc5OTMxMzk0NX0.JxSNP_HfUBl_PvZ0KfOASYaJiIyNmYqr2rjQWj9Qs-U', 0, '2027-01-07 16:25:45', '2026-12-31 16:25:45'),
(185, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg3MTAzNjYsImV4cCI6MTc5OTMxNTE2Nn0.K2N_qacqiZNgQxVOm7WBZAbWJjM_TUAY7992WmHApvY', 0, '2027-01-07 16:46:06', '2026-12-31 16:46:06'),
(186, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg3MTEwNDAsImV4cCI6MTc5OTMxNTg0MH0.sMw0ibFXMofZCEIV619fDWH2RMEsMuohlx5wK9Na7GA', 0, '2027-01-07 16:57:20', '2026-12-31 16:57:20'),
(187, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NzExMDU2LCJleHAiOjE3OTkzMTU4NTZ9.XYN2hrCnGwqW6_HLEhugtaBKI0RxhmT3F9cN-VQGu4I', 0, '2027-01-07 16:57:36', '2026-12-31 16:57:36'),
(188, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg3MTEyODIsImV4cCI6MTc5OTMxNjA4Mn0.gK8ffKpYSX78G7u5Oz2SMNAMUhjFuI3Htac1ft7o-ZI', 0, '2027-01-07 17:01:22', '2026-12-31 17:01:22'),
(189, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg3MTI0MDQsImV4cCI6MTc5OTMxNzIwNH0.EQwfHx_OxvYUfD1CW2coSN7fKbfOTw7Vxr25XcnsQso', 0, '2027-01-07 17:20:04', '2026-12-31 17:20:04'),
(190, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NzEyNjk5LCJleHAiOjE3OTkzMTc0OTl9.TQtZxcDvgxLj71AYSaqj9EPUq0yx56OBhp80tGjOm_k', 0, '2027-01-07 17:24:59', '2026-12-31 17:24:59'),
(191, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg3OTI2NTksImV4cCI6MTc5OTM5NzQ1OX0.HXM6dQRWw7YfIWWSXl_noo8CX7mNtzHRkYElzAlJj6Q', 0, '2027-01-08 15:37:39', '2027-01-01 15:37:39'),
(192, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4NzkyNzA3LCJleHAiOjE3OTkzOTc1MDd9.HbBJeXb625sOh56MzZ440eYyB0rs1_Ml60EK3K-4RjM', 0, '2027-01-08 15:38:27', '2027-01-01 15:38:27'),
(193, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg3OTM2MzIsImV4cCI6MTc5OTM5ODQzMn0.mpHmL_Gp-goFMYqndAENnHG9GbgvD3dr2uopF0b6wn8', 0, '2027-01-08 15:53:52', '2027-01-01 15:53:52'),
(194, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg3OTUyNjAsImV4cCI6MTc5OTQwMDA2MH0.4dtur0qF08OPvycdebr8uYP7U6FU2bASR50rkn8oPCw', 0, '2027-01-08 16:21:00', '2027-01-01 16:21:00'),
(195, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4Nzk1NDg3LCJleHAiOjE3OTk0MDAyODd9.wC_DKFQyyQvNf7L8HUdoUmSdhX7NmYqgXEklo81nKBE', 0, '2027-01-08 16:24:47', '2027-01-01 16:24:47'),
(196, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg3OTcwMDAsImV4cCI6MTc5OTQwMTgwMH0.UTWR3l157jrdrX6Bkan1hQaWeO8b0gIcHBEmDo7MeyU', 0, '2027-01-08 16:50:00', '2027-01-01 16:50:00'),
(197, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg3OTcwMTQsImV4cCI6MTc5OTQwMTgxNH0.scnJH02HN5634fdBBaO_8JBrYS0vI7mpApwx0eIlIjs', 0, '2027-01-08 16:50:14', '2027-01-01 16:50:14'),
(198, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg4MDI2ODUsImV4cCI6MTc5OTQwNzQ4NX0.SFPJOHF9_S7aYtJdw6D4Evc0yc11PynxTGJBfJGLKms', 0, '2027-01-08 18:24:45', '2027-01-01 18:24:45'),
(199, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg4MDM2OTksImV4cCI6MTc5OTQwODQ5OX0.EJsoRNqQGRBtOXUtkU7OKUG2oUCR2ZBNSUs8S5Vii7I', 0, '2027-01-08 18:41:39', '2027-01-01 18:41:39'),
(200, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg4MDQ2NDgsImV4cCI6MTc5OTQwOTQ0OH0.dZwTwpxVHywx4QKSiu1uIxjKbv7p7PhDabzIzh0s4PM', 0, '2027-01-08 18:57:28', '2027-01-01 18:57:28'),
(201, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg4MDcxNDMsImV4cCI6MTc5OTQxMTk0M30.tYZr_EYnKs1T69B5PUTb89kwUyQc7OIOLyrE786JH7A', 0, '2027-01-08 19:39:03', '2027-01-01 19:39:03'),
(202, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg4MjM2MzksImV4cCI6MTc5OTQyODQzOX0.e3Pbee9_Zanlua84G-SZdcDjBOOUtX61Cvc-2IZ0JlE', 0, '2027-01-09 00:13:59', '2027-01-02 00:13:59'),
(203, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg4MjQ2MTYsImV4cCI6MTc5OTQyOTQxNn0.bvwI8XeM6kDCLrD1IoUl0L2C0cT3QhRepp9CFZD5Sw0', 0, '2027-01-09 00:30:16', '2027-01-02 00:30:16'),
(204, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4ODI3NTY2LCJleHAiOjE3OTk0MzIzNjZ9.QePp_K13-Q6ahQcjfvx4L2RX1oqOh8iKpVQulbwPME0', 0, '2027-01-09 01:19:26', '2027-01-02 01:19:26'),
(205, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg4Mjc1ODQsImV4cCI6MTc5OTQzMjM4NH0.Xtnt5F-mO32u6wQaUvtlyis5CPD1qSVwBLVpXsu4Lic', 0, '2027-01-09 01:19:44', '2027-01-02 01:19:44'),
(206, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg4Mjg4NTAsImV4cCI6MTc5OTQzMzY1MH0.PqJmQnZC95hWQy_ABR7L3avJN-jNkXXqLzfTHhSKbac', 0, '2027-01-09 01:40:50', '2027-01-02 01:40:50'),
(207, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4ODI4OTA1LCJleHAiOjE3OTk0MzM3MDV9.Eq3QUf-oonxaYwUg1q4BAUBtLTTA9O3prnqXm1SYklM', 0, '2027-01-09 01:41:45', '2027-01-02 01:41:45'),
(208, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg4NjEyMjAsImV4cCI6MTc5OTQ2NjAyMH0.r59YkthW_ohX-kbR2ZAK85zGayKdc_EUcfYjOaB9dYk', 0, '2027-01-09 10:40:20', '2027-01-02 10:40:20'),
(209, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg4NjIzNDMsImV4cCI6MTc5OTQ2NzE0M30.Nv9szqxV6QuWZOZlzIrRn_iHyob_I8kqgPzfZk501TU', 0, '2027-01-09 10:59:03', '2027-01-02 10:59:03'),
(210, 27, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6MjcsInR5cGUiOiJyZWZyZXNoIiwiaWF0IjoxNzk4ODc2OTc1LCJleHAiOjE3OTk0ODE3NzV9.2jcHeDvDKmnbzEvi-cTA8KWYXEmUIOSGxPlNEZt_MIY', 0, '2027-01-09 15:02:55', '2027-01-02 15:02:55'),
(211, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6NCwidHlwZSI6InJlZnJlc2giLCJpYXQiOjE3OTg4NzcxMDEsImV4cCI6MTc5OTQ4MTkwMX0.JEfHWPxQrhnGvc89bCszjaz7xKBO7HP-9yjdhS4v4gI', 0, '2027-01-09 15:05:01', '2027-01-02 15:05:01');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint NOT NULL,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `case_counts` int DEFAULT NULL,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `role` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `avatar` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `skill` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `price` double DEFAULT NULL,
  `lawyer_id` bigint DEFAULT NULL,
  `is_online` tinyint(1) NOT NULL DEFAULT '0',
  `last_seen` datetime DEFAULT NULL,
  `saldo` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `case_counts`, `name`, `role`, `created_at`, `avatar`, `skill`, `price`, `lawyer_id`, `is_online`, `last_seen`, `saldo`) VALUES
(1, 'tes@mail', 'don@mail', 'master', NULL, 'John Doe', NULL, '2026-07-04 10:46:47', NULL, '', 0, 0, 0, NULL, NULL),
(2, 'ok', 'jos@mail', '$2b$10$jLHRx7urlnpSRN4TLNoTe.Mm0jUSyU8OgeAe/wVDoI9JQ3s/Pqgka', NULL, 'Jane Smith', NULL, '2026-07-06 15:56:42', NULL, '', 0, 0, 0, NULL, NULL),
(4, 'client my', 'client@mail.com', '$2b$10$2Ic1kK/Wp3hTQ7nkLsYyCeYPlxjT6QidAqzwIL.dLgjQDDuKqSEwO', NULL, 'Michael Brown', 'client', '2026-07-11 07:05:54', 'scaled_20.png', '', 0, 0, 1, '2027-01-02 11:10:41', NULL),
(5, 'ok', 'client2@mail', '$2b$10$jLHRx7urlnpSRN4TLNoTe.Mm0jUSyU8OgeAe/wVDoI9JQ3s/Pqgka', NULL, 'Jane Smith', 'client', '2026-07-06 15:56:42', NULL, '', 0, 0, 0, NULL, NULL),
(6, 'new', 'lawyer@mail.com', '$2b$10$2Ic1kK/Wp3hTQ7nkLsYyCeYPlxjT6QidAqzwIL.dLgjQDDuKqSEwO', NULL, 'peters', 'lawyer', '2026-07-11 07:05:54', NULL, '', 0, 0, 0, '2026-11-18 20:40:12', NULL),
(7, 'new', 'admin@mail', '$2b$10$2Ic1kK/Wp3hTQ7nkLsYyCeYPlxjT6QidAqzwIL.dLgjQDDuKqSEwO', NULL, 'peters', 'admin', '2026-07-11 07:05:54', NULL, '', 0, 0, 0, NULL, NULL),
(8, 'new lawyer', 'newLawyer@mail', '$2b$10$A6/lfC7.ylMJomWLNU6jN.xb5HYLVkAEFb6g0ALp6xXVk5YeIew/W', NULL, NULL, NULL, '2026-08-22 14:28:50', NULL, NULL, NULL, 0, 0, NULL, NULL),
(9, 'hi', 'xos@mail', '$2b$10$cUUtP5.h1igbGSdjFtczwexNCa7he1bkUoqgv8kafKlT1AbV35XnS', NULL, NULL, 'lawyer', '2026-08-22 14:37:24', NULL, NULL, NULL, 0, 0, NULL, NULL),
(10, 'client888@mail', 'client888@mail', 'master', NULL, NULL, 'client', '2026-08-22 14:42:40', NULL, NULL, NULL, 0, 0, NULL, NULL),
(11, 'john', 'lawyer38@mail', '$2b$10$qzhLB8HKkQ8iTjRPwPgmduy.zukzwl50ZXh9Y4tHXZZ2yud4T9MlS', NULL, NULL, 'lawyer', '2026-08-26 13:33:47', NULL, NULL, NULL, 0, 0, NULL, NULL),
(14, 'jax', 'jx@mail', '$2b$10$3cfapDoJ1cBOgmNU2GD5k.A4VmdmP9xkkghDqE0foriZGX51J3cYG', NULL, NULL, 'client', '2026-08-26 13:45:42', NULL, NULL, NULL, 0, 0, NULL, NULL),
(15, 'edbert', 'sukasuka@gmail', '$2b$10$lZIx72nAhD5OA0FGUJ/OPeKisrek7d0amu5CZKyUd/eC41kkpyMfC', NULL, NULL, 'client', '2026-08-26 13:47:18', NULL, NULL, NULL, 0, 0, NULL, NULL),
(16, 'jon', 'master88@mail.com', '$2b$10$8cVofHlA2ZD4CbxF7ecuV.SY1mhhocPD08lKND66Q16u46i60qRt2', NULL, NULL, 'client', '2026-09-05 01:47:44', NULL, NULL, NULL, 0, 0, NULL, NULL),
(18, 'ok', 'oklawyer@mail.com', '$2b$10$8YnJuQbR5lZPqStY2qFRf.iO2q15aM6fXc/3gzcS1vqbPLbThxbDm', NULL, NULL, 'lawyer', '2026-10-11 14:09:50', NULL, NULL, NULL, 0, 0, NULL, NULL),
(27, 'john shelby', 'lawyer88@mail.com', '$2b$10$nYeBewslB2X5I0.JnlovpeLfMkX51YCaUTP6mEuVgaElRQUTbVmKG', NULL, NULL, 'lawyer', '2026-10-25 08:24:33', 'scaled_1000806537.jpg', NULL, NULL, 69, 1, '2027-01-02 15:12:21', NULL),
(31, 'ok', 'masterlawyer@mail', '$2b$10$v0OS4GI2NPVOaqUf74KGZegxSZf/.VcvqvvDsrkPP4yQigLYtlz3i', NULL, NULL, 'lawyer', '2026-11-16 01:21:11', NULL, NULL, NULL, NULL, 0, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `access_page`
--
ALTER TABLE `access_page`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `articles`
--
ALTER TABLE `articles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `assign_table`
--
ALTER TABLE `assign_table`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_report_date` (`report_date`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_department` (`department`),
  ADD KEY `idx_assign_table_id` (`id`);

--
-- Indexes for table `chat_list`
--
ALTER TABLE `chat_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_last_message_at` (`last_message_at`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `concierge_requests`
--
ALTER TABLE `concierge_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- Indexes for table `confidential_case_management`
--
ALTER TABLE `confidential_case_management`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `case_number` (`case_number`),
  ADD KEY `idx_case_number` (`case_number`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_priority` (`priority`),
  ADD KEY `idx_client` (`client_id`),
  ADD KEY `idx_assigned` (`assigned_to`);

--
-- Indexes for table `connect_chat`
--
ALTER TABLE `connect_chat`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_last_message_at` (`last_message_at`);

--
-- Indexes for table `history`
--
ALTER TABLE `history`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `intelligence_reports`
--
ALTER TABLE `intelligence_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_report_date` (`report_date`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_department` (`department`);
ALTER TABLE `intelligence_reports` ADD FULLTEXT KEY `ft_search` (`private_intelligence_reports`,`competitor_analysis`);

--
-- Indexes for table `intelligence_reports_history`
--
ALTER TABLE `intelligence_reports_history`
  ADD PRIMARY KEY (`history_id`),
  ADD KEY `idx_report_id` (`report_id`),
  ADD KEY `idx_change_date` (`change_date`);

--
-- Indexes for table `list_lawyer`
--
ALTER TABLE `list_lawyer`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `list_skill`
--
ALTER TABLE `list_skill`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`payment_id`);

--
-- Indexes for table `refresh_tokens`
--
ALTER TABLE `refresh_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_revoked` (`revoked`),
  ADD KEY `idx_expires` (`expires_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `access_page`
--
ALTER TABLE `access_page`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `articles`
--
ALTER TABLE `articles`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `assign_table`
--
ALTER TABLE `assign_table`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `chat_list`
--
ALTER TABLE `chat_list`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `concierge_requests`
--
ALTER TABLE `concierge_requests`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `confidential_case_management`
--
ALTER TABLE `confidential_case_management`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `connect_chat`
--
ALTER TABLE `connect_chat`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `history`
--
ALTER TABLE `history`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `intelligence_reports`
--
ALTER TABLE `intelligence_reports`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `intelligence_reports_history`
--
ALTER TABLE `intelligence_reports_history`
  MODIFY `history_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `list_lawyer`
--
ALTER TABLE `list_lawyer`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=89;

--
-- AUTO_INCREMENT for table `list_skill`
--
ALTER TABLE `list_skill`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `payment_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `refresh_tokens`
--
ALTER TABLE `refresh_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=212;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `intelligence_reports_history`
--
ALTER TABLE `intelligence_reports_history`
  ADD CONSTRAINT `intelligence_reports_history_ibfk_1` FOREIGN KEY (`report_id`) REFERENCES `intelligence_reports` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
