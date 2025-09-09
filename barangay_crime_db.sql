-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 09, 2025 at 07:32 PM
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
-- Database: `barangay_crime_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `admin_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `position` varchar(100) NOT NULL,
  `role` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0: regular admin, 1: super admin',
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`admin_id`, `first_name`, `last_name`, `email`, `contact_number`, `position`, `role`, `password_hash`, `created_at`, `updated_at`) VALUES
(1, 'Juan', 'Dela Cruz', 'admin@barangaysmisabela.ph', '+639123456789', 'Barangay Captain', 1, '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', '2025-08-26 17:31:08', '2025-08-26 17:31:08'),
(2, 'rj', 'blg', 'rj@gmail.com', '123', 'none', 0, '$2y$10$PQPjYgBz5Dv5YqiAEu9iX.QXT07Lhb23ws4SP.RZLCk0B2fpvMxji', '2025-09-03 18:15:44', '2025-09-03 18:15:44');

-- --------------------------------------------------------

--
-- Table structure for table `incidents`
--

CREATE TABLE `incidents` (
  `incident_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `report` text NOT NULL,
  `incident_type` varchar(100) NOT NULL,
  `remarks` enum('pending','ongoing','dismissed') DEFAULT 'pending',
  `date` datetime NOT NULL,
  `location` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `incidents`
--

INSERT INTO `incidents` (`incident_id`, `user_id`, `report`, `incident_type`, `remarks`, `date`, `location`, `image_path`, `created_at`, `updated_at`) VALUES
(1, 1, 'a man was robbed', 'theft', 'dismissed', '0000-00-00 00:00:00', 'DS SMI', NULL, '2025-08-29 09:52:00', '2025-09-07 16:59:50'),
(2, 2, 'someone is here killed', 'murder', 'ongoing', '2025-08-29 11:53:24', 'VM SMI', NULL, '2025-08-29 10:12:23', '2025-08-29 10:51:20'),
(6, 1, 'Test robbery', 'theft', 'pending', '2025-08-30 00:17:43', 'SM Bauang', NULL, '2025-08-29 16:17:43', '2025-08-29 16:17:43'),
(7, 1, 'bro got robbed! ', 'theft', 'pending', '2025-08-30 00:22:56', 'here at SM', NULL, '2025-08-29 16:22:56', '2025-08-29 16:22:56'),
(8, 5, 'bro robbed me', 'theft', 'ongoing', '2025-08-30 00:37:34', 'house1', NULL, '2025-08-29 16:37:34', '2025-09-06 21:03:14'),
(40, 1, 'robbed! ', 'robbery', 'pending', '2025-08-31 18:49:00', 'heren', NULL, '2025-08-31 10:49:00', '2025-08-31 10:49:00'),
(41, 5, 'i got attacked! ', 'assault', 'pending', '2025-08-31 18:51:20', 'here at house! ', NULL, '2025-08-31 10:51:20', '2025-08-31 10:51:20'),
(42, 1, 'dead', 'other', 'pending', '2025-08-31 23:12:36', 'there', NULL, '2025-08-31 15:12:36', '2025-08-31 15:12:36'),
(43, 7, 'what assaulted', 'assault', 'pending', '2025-08-31 23:46:58', 'heree', NULL, '2025-08-31 15:46:58', '2025-08-31 15:46:58'),
(44, 1, 'theft', 'theft', 'pending', '2025-09-01 01:19:30', 'here', NULL, '2025-08-31 17:19:30', '2025-08-31 17:19:30'),
(57, 1, 'doner', 'theft', 'pending', '2025-09-02 01:21:04', 'hem', NULL, '2025-09-01 17:21:04', '2025-09-01 17:21:04'),
(58, 1, 'jsksk', 'theft', 'pending', '2025-09-02 04:41:01', 'ksidj', NULL, '2025-09-01 20:41:01', '2025-09-01 20:41:01'),
(59, 1, 'hrjdk', 'theft', 'pending', '2025-09-06 16:47:54', 'jdjsk', NULL, '2025-09-06 08:47:54', '2025-09-06 08:47:54'),
(60, 1, 'namsn', 'theft', 'pending', '2025-09-06 22:21:07', 'jaheh', NULL, '2025-09-06 14:21:07', '2025-09-06 14:21:07'),
(61, 1, 'jelsk', 'assault', 'pending', '2025-09-08 03:04:10', 'jekekd', NULL, '2025-09-07 19:04:10', '2025-09-07 19:04:10'),
(62, 1, 'jsjsj', 'theft', 'pending', '2025-09-08 03:19:13', 'jakekj', NULL, '2025-09-07 19:19:13', '2025-09-07 19:19:13'),
(63, 1, 'jsjsj', 'theft', 'pending', '2025-09-08 03:23:00', 'jakekj', NULL, '2025-09-07 19:23:00', '2025-09-07 19:23:00'),
(64, 1, 'bsnsksh', 'robbery', 'pending', '2025-09-08 03:29:17', 'hejskk', NULL, '2025-09-07 19:29:17', '2025-09-07 19:29:17'),
(65, 1, 'jdksk', 'theft', 'pending', '2025-09-08 03:32:07', 'jekek', NULL, '2025-09-07 19:32:07', '2025-09-07 19:32:07'),
(66, 1, 'jdksjj', 'theft', 'pending', '2025-09-08 03:34:31', 'hejek', NULL, '2025-09-07 19:34:31', '2025-09-07 19:34:31'),
(67, 1, 'jdksjj', 'theft', 'pending', '2025-09-08 03:40:31', 'hejek', NULL, '2025-09-07 19:40:31', '2025-09-07 19:40:31'),
(68, 1, 'jsksk', 'robbery', 'pending', '2025-09-08 03:56:59', 'jskdj', NULL, '2025-09-07 19:56:59', '2025-09-07 19:56:59'),
(69, 1, 'jsksl', 'theft', 'pending', '2025-09-08 05:06:21', 'keksk', NULL, '2025-09-07 21:06:21', '2025-09-07 21:06:21'),
(70, 1, 'dmsksj', 'theft', 'pending', '2025-09-08 05:09:20', 'jekekj', NULL, '2025-09-07 21:09:20', '2025-09-07 21:09:20'),
(71, 1, 'ndmsj', 'theft', 'pending', '2025-09-08 16:28:55', 'jejwkk', NULL, '2025-09-08 08:28:55', '2025-09-08 08:28:55'),
(72, 1, 'hdjssjh', 'assault', 'pending', '2025-09-08 16:48:17', 'krlelen', NULL, '2025-09-08 08:48:17', '2025-09-08 08:48:17'),
(73, 9, 'skelly got robbed!', 'Robbery', 'ongoing', '2025-09-09 20:40:31', 'SKELELAND', NULL, '2025-09-09 12:40:31', '2025-09-09 15:21:29'),
(74, 1, 'nakakks', 'Scams', 'pending', '2025-09-10 00:52:16', 'cjakks', NULL, '2025-09-09 16:52:16', '2025-09-09 16:52:16');

-- --------------------------------------------------------

--
-- Table structure for table `person_involve`
--

CREATE TABLE `person_involve` (
  `person_involve_id` int(11) NOT NULL,
  `incident_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `characteristic` varchar(100) DEFAULT NULL COMMENT 'criminal, victim, witness, etc.',
  `image_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `person_involve`
--

INSERT INTO `person_involve` (`person_involve_id`, `incident_id`, `first_name`, `last_name`, `contact_number`, `address`, `characteristic`, `image_url`, `created_at`, `updated_at`, `is_active`) VALUES
(1, 1, 'anon', 'anon', '0922', 'BG1 SMI', 'criminal', 'imeji', '2025-08-29 10:22:17', '2025-08-29 10:22:17', 1),
(2, 2, 'anon', 'anon', '122334', 'DS SMI', 'criminal', 'urlss', '2025-08-29 10:40:29', '2025-08-29 10:40:29', 1),
(3, 2, 'anon', 'anon', '098983478', 'DS SMI', 'victim', 'url2', '2025-08-29 10:45:38', '2025-08-29 10:45:38', 1),
(4, 1, 'rag', 'sj', 'jdjs', 'sskk', 'Criminal', 'zkjdj', '2025-08-31 21:07:46', '2025-08-31 21:07:46', 1),
(9, 1, 'nih', 'bru', '938', 'jan', 'Witness', 'url', '2025-09-01 17:36:42', '2025-09-01 17:36:42', 1),
(10, 1, 'nih', 'bru', '938', 'jan', 'Criminal', 'url', '2025-09-01 17:36:48', '2025-09-01 17:36:48', 1),
(13, 1, 'add', 'kekdj', 'jajdj', 'kakdj', 'Criminal', 'jwjd', '2025-09-01 21:17:45', '2025-09-01 21:17:45', 1),
(14, 8, 'rj', 'rj', 'rj', 'rj', 'Witness', 'rj', '2025-09-04 17:29:53', '2025-09-04 17:29:53', 1),
(15, 8, 'boj', 'bkd', 'brk', 'bdo', 'Witness', 'nekd', '2025-09-04 17:30:12', '2025-09-04 17:30:12', 1),
(16, 8, 'aj', 'aj', 'aj', 'aj', 'Criminal', 'ah', '2025-09-04 17:32:04', '2025-09-04 17:32:04', 1),
(17, 42, 'r', 'r', 'r', 'r', 'Victim', 'r', '2025-09-04 17:33:29', '2025-09-04 17:33:29', 1),
(18, 43, 'j', 'jsk', 'hsh', 'usi', 'Criminal', 'jdk', '2025-09-04 18:05:01', '2025-09-04 18:05:01', 1),
(19, 44, 'jdj', 'idkd', 'jdj', 'jdkd', 'Witness', 'jej', '2025-09-04 18:19:01', '2025-09-04 18:19:01', 1),
(20, 8, 'me', 'me', 'me', 'me', 'Witness', 'me', '2025-09-04 19:38:40', '2025-09-04 19:38:40', 1),
(21, 1, 'bsak', 'jdjdj', 'jeksk', 'jdudi', 'Criminal', 'jsjl', '2025-09-06 19:44:38', '2025-09-07 16:59:29', 0),
(22, 44, '', '', '', '', 'Witness', '', '2025-09-06 21:04:50', '2025-09-06 21:04:50', 1),
(23, 44, 'akowous', 'gwhwj', 'jwiei', '', 'Witness', '', '2025-09-06 21:12:40', '2025-09-06 21:12:40', 1),
(24, 44, 'bsnsk', 'jkekej', 'jejej', 'jejej', 'Witness', '', '2025-09-06 21:15:07', '2025-09-06 21:15:07', 1),
(25, 1, 'jdjssh', 'jejesjh', 'hejkwhe', 'heiskei', 'Witness', NULL, '2025-09-08 09:23:30', '2025-09-08 09:23:30', 1),
(26, 73, 'SKELE', 'MEN', 'DUG', 'ONG', 'Witness', NULL, '2025-09-09 12:41:54', '2025-09-09 12:41:54', 1),
(27, 73, 'hdksk', 'jeksl', '92938', 'jakakdn', 'Witness', NULL, '2025-09-09 16:12:21', '2025-09-09 16:12:21', 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `first_name`, `last_name`, `email`, `password_hash`, `address`, `contact_number`, `created_at`, `updated_at`, `is_active`) VALUES
(1, 'Rafael', 'Ablog', 'rj@gmail.com', '$2y$10$rMAr9g/cM.nWblczqxhvm.7CH9G1Q2yPh2IdrKLTqutMYvIXOQnb6', 'DS SMI', '09205885609', '2025-08-29 09:43:52', '2025-08-29 09:43:52', 1),
(2, 'RJ', 'Ablog', 'ablografael@gmail.com', '$2y$10$rS6VY4IbudXah9oIacrB3OdadvFDv6e8WwHhUbEKuZmhol2Ah7xUK', 'DS SMI', '09205885609', '2025-08-29 10:11:13', '2025-08-29 10:11:13', 1),
(4, 'raf', 'abl', 'raf@gmail.com', '$2y$10$OkeeXfvTIwHid3q6HYDeeufnHhzfcikfdnH0/5BZLPVqUmjFAo8re', '', '', '2025-08-29 12:43:11', '2025-08-29 12:43:11', 1),
(5, 'aj', 'flor', 'ajf@gmail.com', '$2y$10$08xRRnOOa4maHd6uDrygT.eCMAc3tnRKJYRendAS4ersVJ7EsiWGq', '', '', '2025-08-29 13:07:38', '2025-09-09 16:42:53', 0),
(6, 'Rap', 'Blg', 'r@gmail.com', '$2y$10$YZVpwUNolKhWlVB9yKIo.ukI3Ude8WX5bT9aPqu2T4DGckRkLscsi', '', '', '2025-08-31 15:38:14', '2025-09-05 20:32:30', 1),
(7, 'jex', 'ell', 'j', '$2y$10$BMGa3k.JFhoGIshyIDmgMOxf9Jkqy7wG2DKkEbc7bXlWiruF84She', 'elyu', '0927', '2025-08-31 15:45:45', '2025-08-31 15:45:45', 1),
(8, 'jix', 'jix', 'jix', '$2y$10$WmzhLT1QE/nSLCFk67S7DekDRd6RkZquXAsH2U4/avB9IWhgXCpa2', 'jix', 'jix', '2025-09-05 20:48:57', '2025-09-07 17:00:47', 1),
(9, 'SKELEMEN', 'DUGONG', 'skel@gmail.com', '$2y$10$SHXr2IUFg2m068.5PV00Z.TZhxcAwEF8WM4MQKxyeDDikncarxyTC', 'skelly', 'mendu', '2025-09-09 12:33:17', '2025-09-09 12:33:17', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `incidents`
--
ALTER TABLE `incidents`
  ADD PRIMARY KEY (`incident_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `person_involve`
--
ALTER TABLE `person_involve`
  ADD PRIMARY KEY (`person_involve_id`),
  ADD KEY `incident_id` (`incident_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `incidents`
--
ALTER TABLE `incidents`
  MODIFY `incident_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- AUTO_INCREMENT for table `person_involve`
--
ALTER TABLE `person_involve`
  MODIFY `person_involve_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `incidents`
--
ALTER TABLE `incidents`
  ADD CONSTRAINT `incidents_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `person_involve`
--
ALTER TABLE `person_involve`
  ADD CONSTRAINT `person_involve_ibfk_1` FOREIGN KEY (`incident_id`) REFERENCES `incidents` (`incident_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
