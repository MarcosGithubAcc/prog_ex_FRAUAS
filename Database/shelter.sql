-- phpMyAdmin SQL Dump
-- version 5.2.1deb1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 14, 2023 at 01:46 PM
-- Server version: 10.11.4-MariaDB-1~deb12u1
-- PHP Version: 8.2.7

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `shelter`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `lastName` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `userID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `breed`
--

CREATE TABLE `breed` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `breed`
--

INSERT INTO `breed` (`id`, `name`) VALUES
(1, 'Golden Retriever'),
(2, 'Dachshund'),
(3, 'Boxer'),
(4, 'Beagle'),
(5, 'Labrador Retriever'),
(6, 'Poodle'),
(7, 'German Shepherd'),
(8, 'Shih Tzu'),
(9, 'Bulldog'),
(10, 'Dalmatian');

-- --------------------------------------------------------

--
-- Table structure for table `color`
--

CREATE TABLE `color` (
  `id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `color`
--

INSERT INTO `color` (`id`, `name`) VALUES
(1, 'white'),
(2, 'yellow'),
(3, 'brown'),
(4, 'black');

-- --------------------------------------------------------

--
-- Table structure for table `dog`
--

CREATE TABLE `dog` (
  `dogID` int(11) NOT NULL,
  `name` text NOT NULL,
  `breedID` int(11) NOT NULL,
  `birthDate` date NOT NULL,
  `colorID` int(11) NOT NULL,
  `height` text NOT NULL,
  `weight` text NOT NULL,
  `chipNr` int(11) NOT NULL,
  `shelterID` int(11) NOT NULL,
  `information` longtext NOT NULL,
  `sexID` int(11) NOT NULL,
  `statusID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dog`
--

INSERT INTO `dog` (`dogID`, `name`, `breedID`, `birthDate`, `colorID`, `height`, `weight`, `chipNr`, `shelterID`, `information`, `sexID`, `statusID`) VALUES
(1, 'Stella', 1, '2020-10-20', 2, '22', '72', 123456789, 1, 'Friendly and playful', 1, 1),
(2, 'Dobby', 2, '2021-05-15', 3, '9', '15', 987654321, 1, 'Good with kids and other dogs', 2, 1),
(3, 'Cooper', 3, '2018-03-12', 2, '23.5', '75', 555111333, 1, 'Energetic and loyal', 2, 2),
(4, 'Daisy', 4, '2022-08-05', 3, '14', '23', 777888999, 1, 'Playful and affectionate', 1, 1),
(5, 'Piper', 5, '2019-06-30', 2, '22', '68', 333222111, 1, 'Obedient and loves water', 2, 3),
(6, 'Frederico', 6, '2017-12-18', 4, '12', '13', 444999666, 1, 'Well-behaved and hypoallergenic', 2, 4),
(7, 'Frank', 7, '2021-08-14', 2, '26', '60', 888777666, 1, 'Protective and intelligent', 2, 1),
(8, 'Princess', 8, '2022-11-29', 3, '10', '14', 222333444, 1, 'Sweet and good for apartments', 1, 3),
(9, 'Buster', 9, '2018-12-03', 3, '15.5', '45', 666555444, 1, 'Relaxed and friendly', 2, 1),
(10, 'Phoebe', 10, '2020-07-11', 1, '19', '56', 999888777, 1, 'Energetic and loves to run', 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `logins`
--

CREATE TABLE `logins` (
  `userID` int(11) NOT NULL,
  `userName` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `createdAt` timestamp NULL DEFAULT current_timestamp(),
  `lastLogin` timestamp NULL DEFAULT NULL,
  `enabled` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sex`
--

CREATE TABLE `sex` (
  `id` int(11) NOT NULL,
  `name` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sex`
--

INSERT INTO `sex` (`id`, `name`) VALUES
(1, 'female'),
(2, 'male');

-- --------------------------------------------------------

--
-- Table structure for table `shelter`
--

CREATE TABLE `shelter` (
  `id` int(11) NOT NULL,
  `city` varchar(25) NOT NULL,
  `adminID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shelter`
--

INSERT INTO `shelter` (`id`, `city`, `adminID`) VALUES
(1, 'Frankfurt am Main', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `status`
--

CREATE TABLE `status` (
  `id` int(11) NOT NULL,
  `status` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `status`
--

INSERT INTO `status` (`id`, `status`) VALUES
(1, 'active'),
(2, 'in progress'),
(3, 'inactive'),
(4, 'conveyed');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `lastName` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `street` varchar(100) NOT NULL,
  `userID` int(11) DEFAULT NULL,
  `plz` int(11) DEFAULT NULL,
  `phone` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_dog_requests`
--

CREATE TABLE `user_dog_requests` (
  `request_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `dog_id` int(11) DEFAULT NULL,
  `request_date` timestamp NULL DEFAULT current_timestamp(),
  `request_status` varchar(50) DEFAULT NULL,
  `request_comment` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `zip_codes`
--

CREATE TABLE `zip_codes` (
  `plz` int(11) NOT NULL,
  `city` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `zip_codes`
--

INSERT INTO `zip_codes` (`plz`, `city`) VALUES
(10115, 'Berlin'),
(20095, 'Hamburg'),
(60306, 'Frankfurt am Main'),
(60308, 'Frankfurt am Main'),
(60310, 'Frankfurt am Main'),
(60311, 'Frankfurt'),
(60313, 'Frankfurt am Main'),
(60314, 'Frankfurt am Main'),
(60316, 'Frankfurt am Main'),
(60318, 'Frankfurt am Main'),
(60320, 'Frankfurt am Main'),
(60322, 'Frankfurt am Main'),
(60323, 'Frankfurt am Main'),
(60325, 'Frankfurt am Main'),
(60326, 'Frankfurt am Main'),
(60327, 'Frankfurt am Main'),
(60329, 'Frankfurt am Main'),
(60385, 'Frankfurt am Main'),
(60386, 'Frankfurt am Main'),
(60388, 'Frankfurt am Main'),
(60389, 'Frankfurt am Main');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD KEY `UserID` (`userID`);

--
-- Indexes for table `breed`
--
ALTER TABLE `breed`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `color`
--
ALTER TABLE `color`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dog`
--
ALTER TABLE `dog`
  ADD PRIMARY KEY (`dogID`),
  ADD UNIQUE KEY `dogID` (`dogID`),
  ADD KEY `fk_color_id` (`colorID`),
  ADD KEY `fk_status_id` (`statusID`),
  ADD KEY `fk_shelter_id` (`shelterID`),
  ADD KEY `fk_sex_id` (`sexID`),
  ADD KEY `fk_breed_id` (`breedID`);

--
-- Indexes for table `logins`
--
ALTER TABLE `logins`
  ADD PRIMARY KEY (`userID`);

--
-- Indexes for table `sex`
--
ALTER TABLE `sex`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `shelter`
--
ALTER TABLE `shelter`
  ADD UNIQUE KEY `PK` (`id`),
  ADD KEY `fk_new_admin_id` (`adminID`);

--
-- Indexes for table `status`
--
ALTER TABLE `status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `UserID` (`userID`),
  ADD KEY `PLZ` (`plz`);

--
-- Indexes for table `user_dog_requests`
--
ALTER TABLE `user_dog_requests`
  ADD PRIMARY KEY (`request_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `dog_id` (`dog_id`);

--
-- Indexes for table `zip_codes`
--
ALTER TABLE `zip_codes`
  ADD PRIMARY KEY (`plz`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `color`
--
ALTER TABLE `color`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `logins`
--
ALTER TABLE `logins`
  MODIFY `userID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_dog_requests`
--
ALTER TABLE `user_dog_requests`
  MODIFY `request_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin`
--
ALTER TABLE `admin`
  ADD CONSTRAINT `admin_ibfk_1` FOREIGN KEY (`userID`) REFERENCES `logins` (`userID`);

--
-- Constraints for table `dog`
--
ALTER TABLE `dog`
  ADD CONSTRAINT `fk_breed_id` FOREIGN KEY (`breedID`) REFERENCES `breed` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_color_id` FOREIGN KEY (`colorID`) REFERENCES `color` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_sex_id` FOREIGN KEY (`sexID`) REFERENCES `sex` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_shelter_id` FOREIGN KEY (`shelterID`) REFERENCES `shelter` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_status_id` FOREIGN KEY (`statusID`) REFERENCES `status` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `shelter`
--
ALTER TABLE `shelter`
  ADD CONSTRAINT `fk_new_admin_id` FOREIGN KEY (`adminID`) REFERENCES `admin` (`id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`userID`) REFERENCES `logins` (`userID`),
  ADD CONSTRAINT `users_ibfk_2` FOREIGN KEY (`plz`) REFERENCES `zip_codes` (`plz`);

--
-- Constraints for table `user_dog_requests`
--
ALTER TABLE `user_dog_requests`
  ADD CONSTRAINT `user_dog_requests_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `user_dog_requests_ibfk_2` FOREIGN KEY (`dog_id`) REFERENCES `dog` (`dogID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
