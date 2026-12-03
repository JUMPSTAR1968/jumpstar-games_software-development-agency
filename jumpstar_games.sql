-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 10:10 AM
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
-- Database: `jumpstar_games`
--
CREATE DATABASE IF NOT EXISTS `jumpstar_games` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `jumpstar_games`;

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `client_id` int(11) NOT NULL,
  `company_name` varchar(100) NOT NULL,
  `client_type` enum('Publisher','Game Studio','External Business') NOT NULL,
  `country` varchar(50) DEFAULT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`client_id`, `company_name`, `client_type`, `country`, `contact_person`, `email`) VALUES
(1, 'Horizon Interactive', 'Publisher', 'Japan', NULL, NULL),
(2, 'Pixelworks Studio', 'Game Studio', 'Philippines', NULL, NULL),
(3, 'Nova Technologies', 'External Business', 'USA', NULL, NULL),
(4, 'Arcade Entertainment', 'Publisher', 'Japan', NULL, NULL),
(5, 'Vertex Digital', 'Game Studio', 'Singapore', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `financial_categories`
--

CREATE TABLE `financial_categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(50) NOT NULL,
  `transaction_type` enum('Revenue','Expense') NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `financial_categories`
--

INSERT INTO `financial_categories` (`category_id`, `category_name`, `transaction_type`, `description`) VALUES
(1, 'Commissioned Development Fees', 'Revenue', NULL),
(2, 'Game Sales', 'Revenue', NULL),
(3, 'Tool and Software Sales', 'Revenue', NULL),
(4, 'Royalties and Licensing', 'Revenue', NULL),
(5, 'Other Service Revenue', 'Revenue', NULL),
(6, 'Other Income', 'Revenue', NULL),
(7, 'Personnel Costs', 'Expense', NULL),
(8, 'Software Licenses', 'Expense', NULL),
(9, 'Hardware and Equipment', 'Expense', NULL),
(10, 'Outsourcing Costs', 'Expense', NULL),
(11, 'Marketing and Promotion', 'Expense', NULL),
(12, 'Operating Expenses', 'Expense', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `financial_transactions`
--

CREATE TABLE `financial_transactions` (
  `transaction_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `project_id` int(11) DEFAULT NULL,
  `transaction_date` date NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL
) ;

--
-- Dumping data for table `financial_transactions`
--

INSERT INTO `financial_transactions` (`transaction_id`, `category_id`, `project_id`, `transaction_date`, `description`, `amount`) VALUES
(1, 1, 2, '2026-09-25', 'Development payment', 9500000.00),
(2, 1, 5, '2026-08-20', 'Software development payment', 3500000.00),
(3, 3, 3, '2026-10-01', 'Tool sales', 2000000.00),
(4, 4, 2, '2026-11-01', 'Licensing revenue', 1000000.00),
(5, 7, 1, '2026-06-30', 'Personnel expenses', 2500000.00),
(6, 7, 2, '2026-09-20', 'Personnel expenses', 4000000.00),
(7, 8, 3, '2026-05-01', 'Software licenses', 300000.00),
(8, 9, NULL, '2026-01-20', 'Studio equipment', 800000.00),
(9, 10, 4, '2026-08-15', 'External development', 1200000.00),
(10, 11, 2, '2026-09-15', 'Marketing campaign', 500000.00),
(11, 12, NULL, '2026-11-30', 'Operating expenses', 700000.00);

-- --------------------------------------------------------

--
-- Table structure for table `people`
--

CREATE TABLE `people` (
  `person_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `employment_type` enum('Full-time','Part-time','Contractor') NOT NULL,
  `employment_status` enum('Active','Inactive') DEFAULT 'Active',
  `date_joined` date NOT NULL,
  `date_left` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `people`
--

INSERT INTO `people` (`person_id`, `first_name`, `last_name`, `email`, `employment_type`, `employment_status`, `date_joined`, `date_left`) VALUES
(1, 'Alex', 'Reyes', NULL, 'Full-time', 'Active', '2026-01-05', NULL),
(2, 'Daniel', 'Cruz', NULL, 'Full-time', 'Active', '2026-01-05', NULL),
(3, 'Maria', 'Santos', NULL, 'Full-time', 'Active', '2026-01-12', NULL),
(4, 'James', 'Garcia', NULL, 'Full-time', 'Active', '2026-02-01', NULL),
(5, 'Hana', 'Tanaka', NULL, 'Contractor', 'Active', '2026-02-15', NULL),
(6, 'Michael', 'Lim', NULL, 'Full-time', 'Active', '2026-03-01', NULL),
(7, 'Sarah', 'Mendoza', NULL, 'Part-time', 'Active', '2026-03-10', NULL),
(8, 'Kenji', 'Sato', NULL, 'Contractor', 'Active', '2026-04-01', NULL),
(9, 'Angela', 'Torres', NULL, 'Full-time', 'Active', '2026-04-15', NULL),
(10, 'David', 'Ramos', NULL, 'Full-time', 'Active', '2026-05-01', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `project_id` int(11) NOT NULL,
  `project_name` varchar(100) NOT NULL,
  `type_id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `development_model` enum('Original','Commissioned','Collaborative') NOT NULL,
  `project_status` enum('Proposed','Planned','In Progress','On Hold','Completed','Cancelled') DEFAULT 'Proposed',
  `description` text DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `target_completion` date DEFAULT NULL,
  `closed_date` date DEFAULT NULL,
  `budget` decimal(15,2) DEFAULT 0.00
) ;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`project_id`, `project_name`, `type_id`, `client_id`, `development_model`, `project_status`, `description`, `start_date`, `target_completion`, `closed_date`, `budget`) VALUES
(1, 'Project Walsh', 1, NULL, 'Original', 'In Progress', NULL, '2026-01-10', '2027-06-30', NULL, 5000000.00),
(2, 'Project Horizon', 1, 1, 'Commissioned', 'Completed', NULL, '2026-01-15', '2026-09-30', '2026-09-25', 8000000.00),
(3, 'JUMPSTAR Level Editor', 2, NULL, 'Original', 'Completed', NULL, '2026-02-01', '2026-07-30', '2026-07-25', 1500000.00),
(4, 'Project Vertex', 1, 5, 'Collaborative', 'In Progress', NULL, '2026-03-01', '2027-03-30', NULL, 4000000.00),
(5, 'Interactive Training System', 3, 3, 'Commissioned', 'Completed', NULL, '2026-02-15', '2026-08-30', '2026-08-20', 2500000.00),
(6, 'Multiplayer Framework', 2, NULL, 'Original', 'Proposed', NULL, NULL, NULL, NULL, 1000000.00),
(7, 'Project Arcade', 1, 4, 'Commissioned', 'Cancelled', NULL, '2026-04-01', '2027-01-30', '2026-10-01', 3000000.00),
(8, 'Asset Management Tool', 2, 2, 'Commissioned', 'On Hold', NULL, '2026-05-01', '2027-02-28', NULL, 1200000.00);

-- --------------------------------------------------------

--
-- Table structure for table `project_assignments`
--

CREATE TABLE `project_assignments` (
  `assignment_id` int(11) NOT NULL,
  `person_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `assigned_date` date NOT NULL,
  `end_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project_assignments`
--

INSERT INTO `project_assignments` (`assignment_id`, `person_id`, `project_id`, `role_id`, `assigned_date`, `end_date`) VALUES
(1, 1, 1, 1, '2026-01-10', NULL),
(2, 1, 3, 3, '2026-02-01', '2026-07-25'),
(3, 2, 1, 4, '2026-01-10', NULL),
(4, 3, 1, 3, '2026-01-12', NULL),
(5, 4, 2, 2, '2026-02-01', '2026-09-25'),
(6, 5, 2, 5, '2026-02-15', '2026-09-25'),
(7, 6, 3, 4, '2026-03-01', '2026-07-25'),
(8, 7, 4, 10, '2026-03-10', NULL),
(9, 8, 4, 9, '2026-04-01', NULL),
(10, 9, 5, 12, '2026-04-15', '2026-08-20'),
(11, 10, 8, 14, '2026-05-01', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `project_types`
--

CREATE TABLE `project_types` (
  `type_id` int(11) NOT NULL,
  `type_name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project_types`
--

INSERT INTO `project_types` (`type_id`, `type_name`, `description`) VALUES
(1, 'Game', 'Video game development'),
(2, 'Tool', 'Game development tools and utilities'),
(3, 'Software', 'Interactive software and applications');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL,
  `functional_group` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`role_id`, `role_name`, `functional_group`, `description`) VALUES
(1, 'Director', 'Production', 'Oversees creative vision'),
(2, 'Producer', 'Production', 'Manages production resources'),
(3, 'Planner', 'Production', 'Designs gameplay and systems'),
(4, 'Programmer', 'Programming', 'Develops software and systems'),
(5, 'Modeling Artist', 'Art', 'Creates 3D models'),
(6, 'Graphic Artist', 'Art', 'Creates visual assets'),
(7, 'Animator', 'Art', 'Creates animations'),
(8, 'Effect Designer', 'Art', 'Develops visual effects'),
(9, 'Sound Designer', 'Audio', 'Develops audio assets'),
(10, 'UI/UX Designer', 'Design', 'Designs user experiences'),
(11, 'Technical Operations', 'Technology', 'Maintains infrastructure'),
(12, 'Manager', 'Management', 'Coordinates business operations'),
(13, 'Play Tester', 'Quality Assurance', 'Evaluates gameplay'),
(14, 'Bug Tester', 'Quality Assurance', 'Identifies technical issues'),
(15, 'Footage Specialist', 'Communications', 'Produces promotional footage'),
(16, 'Public Relations', 'Communications', 'Manages public communications'),
(17, 'Sales', 'Business', 'Manages commercial opportunities');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`client_id`);

--
-- Indexes for table `financial_categories`
--
ALTER TABLE `financial_categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `category_name` (`category_name`);

--
-- Indexes for table `financial_transactions`
--
ALTER TABLE `financial_transactions`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `project_id` (`project_id`);

--
-- Indexes for table `people`
--
ALTER TABLE `people`
  ADD PRIMARY KEY (`person_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`project_id`),
  ADD KEY `type_id` (`type_id`),
  ADD KEY `client_id` (`client_id`);

--
-- Indexes for table `project_assignments`
--
ALTER TABLE `project_assignments`
  ADD PRIMARY KEY (`assignment_id`),
  ADD UNIQUE KEY `person_id` (`person_id`,`project_id`,`role_id`,`assigned_date`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `role_id` (`role_id`);

--
-- Indexes for table `project_types`
--
ALTER TABLE `project_types`
  ADD PRIMARY KEY (`type_id`),
  ADD UNIQUE KEY `type_name` (`type_name`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`),
  ADD UNIQUE KEY `role_name` (`role_name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `client_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `financial_categories`
--
ALTER TABLE `financial_categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `financial_transactions`
--
ALTER TABLE `financial_transactions`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `people`
--
ALTER TABLE `people`
  MODIFY `person_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `project_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `project_assignments`
--
ALTER TABLE `project_assignments`
  MODIFY `assignment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `project_types`
--
ALTER TABLE `project_types`
  MODIFY `type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `financial_transactions`
--
ALTER TABLE `financial_transactions`
  ADD CONSTRAINT `financial_transactions_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `financial_categories` (`category_id`),
  ADD CONSTRAINT `financial_transactions_ibfk_2` FOREIGN KEY (`project_id`) REFERENCES `projects` (`project_id`);

--
-- Constraints for table `projects`
--
ALTER TABLE `projects`
  ADD CONSTRAINT `projects_ibfk_1` FOREIGN KEY (`type_id`) REFERENCES `project_types` (`type_id`),
  ADD CONSTRAINT `projects_ibfk_2` FOREIGN KEY (`client_id`) REFERENCES `clients` (`client_id`);

--
-- Constraints for table `project_assignments`
--
ALTER TABLE `project_assignments`
  ADD CONSTRAINT `project_assignments_ibfk_1` FOREIGN KEY (`person_id`) REFERENCES `people` (`person_id`),
  ADD CONSTRAINT `project_assignments_ibfk_2` FOREIGN KEY (`project_id`) REFERENCES `projects` (`project_id`),
  ADD CONSTRAINT `project_assignments_ibfk_3` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
