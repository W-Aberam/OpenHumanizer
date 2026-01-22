-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 22, 2026 at 08:17 AM
-- Server version: 11.4.9-MariaDB-cll-lve
-- PHP Version: 8.3.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `opennzti_ai_humanizer`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_settings`
--

CREATE TABLE `admin_settings` (
  `id` int(11) NOT NULL,
  `setting_name` varchar(100) DEFAULT NULL,
  `setting_value` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_settings`
--

INSERT INTO `admin_settings` (`id`, `setting_name`, `setting_value`, `updated_at`) VALUES
(1, 'daily_limit', '1000', '2025-12-15 11:38:56'),
(2, 'tool_enabled', '1', '2025-12-15 07:37:50'),
(3, 'admin_username', 'admin', '2025-12-15 07:37:50'),
(4, 'admin_password', '$2y$10$QUhnI.cIkwy8DRD4NLdhSeVEZDX4k6/qhQPt9ff6wO.ZfC2kFdB46', '2025-12-15 15:37:49'),
(5, 'humanization_strength', 'medium', '2025-12-15 09:22:56'),
(6, 'enable_sentence_mixing', '1', '2025-12-15 09:22:56'),
(7, 'enable_idioms', '1', '2025-12-15 09:22:56'),
(8, 'enable_colloquialisms', '1', '2025-12-15 09:22:56'),
(9, 'random_variation', '15', '2025-12-15 09:22:56');

-- --------------------------------------------------------

--
-- Table structure for table `ai_patterns`
--

CREATE TABLE `ai_patterns` (
  `id` int(11) NOT NULL,
  `ai_pattern` varchar(500) DEFAULT NULL,
  `human_variations` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`human_variations`)),
  `pattern_type` enum('phrase','sentence','structure') DEFAULT NULL,
  `tone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ai_patterns`
--

INSERT INTO `ai_patterns` (`id`, `ai_pattern`, `human_variations`, `pattern_type`, `tone`) VALUES
(1, 'In conclusion,', '[\"To wrap things up,\", \"All in all,\", \"When all is said and done,\", \"At the end of the day,\", \"So what does all this mean?\"]', 'phrase', 'academic'),
(2, 'This essay will', '[\"Let me start by\", \"I want to talk about\", \"Today, I\'ll explore\", \"We\'re going to look at\", \"My focus here is on\"]', 'phrase', 'academic'),
(3, 'It is important to note that', '[\"Keep in mind that\", \"Remember that\", \"One thing to notice is\", \"What\'s key here is\", \"Don\'t forget that\"]', 'phrase', 'all'),
(4, 'First and foremost', '[\"First up\", \"To begin with\", \"Right off the bat\", \"Kicking things off\", \"Let\'s start with\"]', 'phrase', 'casual'),
(5, 'In today\'s society', '[\"Nowadays\", \"These days\", \"In our world today\", \"In the world we live in\", \"In modern times\"]', 'phrase', 'all'),
(6, 'As an AI language model', '[\"From my perspective\", \"In my view\", \"I believe that\", \"It seems to me that\", \"What I think is\"]', 'phrase', 'all'),
(7, 'The data suggests that', '[\"The numbers show\", \"From what we can see\", \"Looking at the facts\", \"Based on what we know\", \"Evidence points to\"]', 'phrase', 'professional'),
(8, 'To summarize the above points', '[\"So to recap\", \"In a nutshell\", \"The main takeaway is\", \"If I had to put it simply\", \"Long story short\"]', 'phrase', 'all');

-- --------------------------------------------------------

--
-- Table structure for table `homepage_content`
--

CREATE TABLE `homepage_content` (
  `id` int(11) NOT NULL,
  `section_name` varchar(100) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `homepage_content`
--

INSERT INTO `homepage_content` (`id`, `section_name`, `content`, `updated_at`) VALUES
(1, 'hero_title', 'AI Humanizer Tool', '2025-12-15 07:37:50'),
(2, 'hero_description', 'Make your AI-generated text sound more human, natural, and authentic. Perfect for students and writers!', '2025-12-15 11:06:49'),
(3, 'features', '{\"free\": \"100% Free Forever\", \"no_login\": \"No Registration Required\", \"privacy\": \"Privacy First\", \"mobile\": \"Mobile Optimized\"}', '2025-12-15 07:37:50');

-- --------------------------------------------------------

--
-- Table structure for table `usage_logs`
--

CREATE TABLE `usage_logs` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `usage_date` date DEFAULT NULL,
  `usage_count` int(11) DEFAULT 1,
  `last_used` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usage_logs`
--

INSERT INTO `usage_logs` (`id`, `ip_address`, `usage_date`, `usage_count`, `last_used`) VALUES
(1, '::1', '2025-12-15', 45, '2025-12-15 11:47:45'),
(46, '112.134.202.164', '2025-12-15', 7, '2025-12-15 17:27:13'),
(48, '188.166.253.71', '2025-12-15', 1, '2025-12-15 15:54:39'),
(49, '112.134.184.11', '2025-12-15', 3, '2025-12-15 16:12:32'),
(55, '194.233.87.167', '2025-12-15', 1, '2025-12-15 16:18:46'),
(56, '123.231.86.250', '2025-12-15', 1, '2025-12-15 16:48:51'),
(59, '212.104.231.46', '2025-12-15', 1, '2025-12-15 21:36:47'),
(60, '112.134.202.164', '2025-12-16', 12, '2025-12-16 15:29:40'),
(72, '112.134.202.164', '2025-12-17', 1, '2025-12-17 03:49:31'),
(73, '112.134.190.246', '2025-12-17', 7, '2025-12-17 15:55:59'),
(80, '178.128.25.251', '2025-12-18', 3, '2025-12-18 05:55:06'),
(83, '181.214.218.193', '2025-12-22', 1, '2025-12-22 17:57:21'),
(84, '112.134.186.129', '2025-12-22', 1, '2025-12-22 18:11:14'),
(85, '112.134.203.5', '2025-12-22', 1, '2025-12-22 19:25:48'),
(86, '78.138.99.180', '2026-01-01', 1, '2026-01-01 02:59:58'),
(87, '175.157.115.54', '2026-01-01', 3, '2026-01-01 11:39:29'),
(90, '2.51.120.39', '2026-01-02', 3, '2026-01-02 06:39:59'),
(93, '181.214.218.150', '2026-01-04', 1, '2026-01-04 07:48:07'),
(94, '146.70.123.153', '2026-01-06', 1, '2026-01-06 00:45:31'),
(95, '111.223.180.200', '2026-01-13', 2, '2026-01-13 09:39:28'),
(97, '37.19.223.110', '2026-01-16', 1, '2026-01-16 01:23:22'),
(98, '31.171.155.12', '2026-01-16', 1, '2026-01-16 09:35:06'),
(99, '112.134.206.48', '2026-01-20', 1, '2026-01-20 17:33:51'),
(100, '175.157.95.226', '2026-01-20', 3, '2026-01-20 19:37:18'),
(103, '112.134.206.48', '2026-01-21', 5, '2026-01-21 08:41:49'),
(108, '145.140.0.74', '2026-01-21', 1, '2026-01-21 10:27:54'),
(109, '103.188.86.247', '2026-01-21', 2, '2026-01-21 12:53:53'),
(111, '2.51.107.32', '2026-01-21', 1, '2026-01-21 13:18:20'),
(112, '74.218.205.116', '2026-01-21', 1, '2026-01-21 14:33:40'),
(113, '70.27.202.74', '2026-01-21', 2, '2026-01-21 15:00:02'),
(115, '77.119.216.53', '2026-01-21', 1, '2026-01-21 16:36:30'),
(116, '31.37.173.213', '2026-01-21', 1, '2026-01-21 18:18:02'),
(117, '192.248.2.10', '2026-01-21', 5, '2026-01-21 19:04:28'),
(122, '186.70.54.86', '2026-01-21', 1, '2026-01-21 22:39:53'),
(123, '73.210.146.63', '2026-01-22', 2, '2026-01-22 00:45:56'),
(125, '67.177.141.135', '2026-01-22', 7, '2026-01-22 02:03:06'),
(132, '189.173.127.123', '2026-01-22', 1, '2026-01-22 02:07:24'),
(133, '112.134.206.48', '2026-01-22', 9, '2026-01-22 04:46:40'),
(142, '104.28.34.126', '2026-01-22', 1, '2026-01-22 05:44:13'),
(143, '154.161.138.227', '2026-01-22', 1, '2026-01-22 06:46:14'),
(144, '185.97.204.102', '2026-01-22', 1, '2026-01-22 07:32:48'),
(145, '145.140.0.74', '2026-01-22', 2, '2026-01-22 09:20:38'),
(147, '41.204.44.76', '2026-01-22', 2, '2026-01-22 11:15:47'),
(149, '106.216.247.102', '2026-01-22', 1, '2026-01-22 11:43:19');

-- --------------------------------------------------------

--
-- Table structure for table `vocabulary_library`
--

CREATE TABLE `vocabulary_library` (
  `id` int(11) NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `formal_word` varchar(100) DEFAULT NULL,
  `human_synonyms` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`human_synonyms`)),
  `frequency_score` float DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vocabulary_library`
--

INSERT INTO `vocabulary_library` (`id`, `category`, `formal_word`, `human_synonyms`, `frequency_score`, `created_at`) VALUES
(1, 'transition', 'Furthermore', '[\"Also\", \"What\'s more\", \"On top of that\", \"Besides that\", \"Not only that\"]', 0.8, '2025-12-15 09:22:56'),
(2, 'transition', 'Therefore', '[\"So\", \"Because of this\", \"For this reason\", \"As a result\", \"That\'s why\"]', 0.9, '2025-12-15 09:22:56'),
(3, 'transition', 'Consequently', '[\"As a result\", \"So\", \"Because of that\", \"Which means\", \"This leads to\"]', 0.7, '2025-12-15 09:22:56'),
(4, 'adjective', 'important', '[\"key\", \"crucial\", \"vital\", \"significant\", \"big\", \"major\"]', 1, '2025-12-15 09:22:56'),
(5, 'adjective', 'numerous', '[\"many\", \"lots of\", \"a bunch of\", \"several\", \"various\"]', 0.8, '2025-12-15 09:22:56'),
(6, 'verb', 'demonstrate', '[\"show\", \"prove\", \"highlight\", \"point to\", \"make clear\"]', 0.9, '2025-12-15 09:22:56'),
(7, 'verb', 'utilize', '[\"use\", \"make use of\", \"take advantage of\", \"work with\", \"employ\"]', 0.7, '2025-12-15 09:22:56'),
(8, 'adverb', 'significantly', '[\"a lot\", \"much\", \"considerably\", \"greatly\", \"big-time\"]', 0.8, '2025-12-15 09:22:56'),
(9, 'adverb', 'subsequently', '[\"after that\", \"next\", \"later\", \"then\", \"afterwards\"]', 0.6, '2025-12-15 09:22:56'),
(10, 'noun', 'individual', '[\"person\", \"someone\", \"human\", \"guy\", \"woman\", \"man\"]', 0.9, '2025-12-15 09:22:56'),
(11, 'noun', 'methodology', '[\"method\", \"approach\", \"way\", \"technique\", \"process\"]', 0.7, '2025-12-15 09:22:56'),
(12, 'academic', 'in conclusion', '[\"To wrap up\", \"All in all\", \"To sum it up\", \"In short\", \"Ultimately\"]', 0.8, '2025-12-15 09:22:56'),
(13, 'academic', 'it is evident that', '[\"Clearly\", \"Obviously\", \"It\'s clear that\", \"You can see that\", \"No doubt\"]', 0.7, '2025-12-15 09:22:56');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_settings`
--
ALTER TABLE `admin_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_name` (`setting_name`);

--
-- Indexes for table `ai_patterns`
--
ALTER TABLE `ai_patterns`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `homepage_content`
--
ALTER TABLE `homepage_content`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `usage_logs`
--
ALTER TABLE `usage_logs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_ip_date` (`ip_address`,`usage_date`);

--
-- Indexes for table `vocabulary_library`
--
ALTER TABLE `vocabulary_library`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_settings`
--
ALTER TABLE `admin_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `ai_patterns`
--
ALTER TABLE `ai_patterns`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `homepage_content`
--
ALTER TABLE `homepage_content`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `usage_logs`
--
ALTER TABLE `usage_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=150;

--
-- AUTO_INCREMENT for table `vocabulary_library`
--
ALTER TABLE `vocabulary_library`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
