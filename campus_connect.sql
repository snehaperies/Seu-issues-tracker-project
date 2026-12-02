-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Aug 02, 2025 at 05:32 PM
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
-- Database: `campus_connect`
--

-- --------------------------------------------------------

--
-- Table structure for table `activities`
--

CREATE TABLE `activities` (
  `id` int(11) NOT NULL,
  `type` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activities`
--

INSERT INTO `activities` (`id`, `type`, `description`, `created_at`) VALUES
(7, 'user', 'New user registered: Shkeerdhana (21ps082@seu.ac.lk)', '2025-08-02 15:16:11'),
(8, 'report', 'New report submitted by User ID 5 at Library', '2025-08-02 15:21:10'),
(9, 'user', 'New user registered: Annesneka (21ps071@seu.ac.lk)', '2025-08-02 15:22:56'),
(10, 'report', 'New report submitted by User ID 6 at Auditorium', '2025-08-02 15:23:50'),
(11, 'user', 'New user registered: Dasurthika (21ps098@seu.ac.lk)', '2025-08-02 15:25:43'),
(12, 'report', 'New report submitted by User ID 7 at Lecture theatre', '2025-08-02 15:27:03');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `ID` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `date` date NOT NULL,
  `location` varchar(200) NOT NULL,
  `Status` enum('Active','Upcoming') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`ID`, `title`, `date`, `location`, `Status`) VALUES
(4, 'SHA Function', '2025-08-08', 'Main Hall', 'Upcoming'),
(5, 'SPL', '2025-08-08', 'Main Ground', 'Active'),
(6, 'Farewell', '2025-08-07', 'Auditorium', 'Upcoming');

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `ID` int(11) NOT NULL,
  `User_ID` int(11) NOT NULL,
  `Location` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `type` varchar(50) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `issue_address_date` date DEFAULT NULL,
  `submitted_date` date NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `Status` enum('Pending','Resolved') NOT NULL DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reports`
--

INSERT INTO `reports` (`ID`, `User_ID`, `Location`, `description`, `type`, `image`, `issue_address_date`, `submitted_date`, `phone`, `Status`) VALUES
(4, 5, 'Library', 'Door brok', 'Other', 'uploads/reports/report_688e2ce690b5c5.63006532.png', '2025-08-09', '2025-08-02', '0779589789', 'Pending'),
(5, 6, 'Auditorium', 'Light Not Work', 'Facility', 'uploads/reports/report_688e2d86d44a91.69837061.png', '2025-08-22', '2025-08-02', '0779589789', 'Resolved'),
(6, 7, 'Lecture theatre', 'Charis Not Enough', 'Academic', 'uploads/reports/report_688e2e47bb4271.32132714.png', '2025-08-28', '2025-08-02', '0779589789', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `User_ID` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `role` enum('Student','Admin') NOT NULL DEFAULT 'Student',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `register_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`User_ID`, `Name`, `Email`, `Password`, `role`, `is_active`, `register_date`) VALUES
(1, 'Admin', 'admin@seu.ac.lk', '$2y$10$LWGNL75BNEQa4vOtpBL8Oex8me9ZVF3dD1UEEulWZ4YBCN7KVmvuS', 'Admin', 1, '2025-07-15'),
(5, 'Shkeerdhana', '21ps082@seu.ac.lk', '$2y$10$zAhv8YWBEUbLqDaYJ7JzbOo9VIhJbew7/VMS8FE94M4d6xEBeE.Nu', 'Student', 1, '2025-08-02'),
(6, 'Annesneka', '21ps071@seu.ac.lk', '$2y$10$t3nAm2ajcvS7eVjbNe01fO.tYbSUR4n7UP2hv6x10dzgg.Ch5Luqq', 'Student', 1, '2025-08-02'),
(7, 'Dasurthika', '21ps098@seu.ac.lk', '$2y$10$4Z5udWQHbLalxM2x7DYohezBpeAIF2wRdUuo6ABo3uJmf0igITLXK', 'Student', 1, '2025-08-02');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`User_ID`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activities`
--
ALTER TABLE `activities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `User_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`User_ID`) REFERENCES `users` (`User_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
