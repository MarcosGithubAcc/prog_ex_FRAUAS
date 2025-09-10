-- phpMyAdmin SQL Dump
-- version 5.2.1deb1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 14, 2023 at 05:11 PM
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

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `name`, `lastName`, `email`, `userID`) VALUES
(1, 'John', 'Doe', 'john.doe@example.com', 1),
(2, 'Jane', 'Smith', 'jane.smith@example.com', 2),
(3, 'Alice', 'Johnson', 'alice.johnson@example.com', 3),
(4, 'Bob', 'Williams', 'bob.williams@example.com', 4),
(5, 'Eva', 'Brown', 'eva.brown@example.com', 5);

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

--
-- Dumping data for table `logins`
--

INSERT INTO `logins` (`userID`, `userName`, `password`, `createdAt`, `lastLogin`, `enabled`) VALUES
(1, 'FidoFan123', 'SecureDog123', '2023-02-16 09:00:00', '2023-02-16 09:00:00', 1),
(2, 'RegularUser1', 'password', '2023-02-17 10:00:00', '2023-02-17 10:00:00', 1),
(3, 'BarkMaster', 'SafePaw789', '2023-02-18 11:00:00', '2023-02-18 11:00:00', 1),
(4, 'ClassicUser', 'weak123', '2023-02-19 12:00:00', '2023-02-19 12:00:00', 1),
(5, 'PawProtector', 'GuardedPaw567', '2023-02-20 13:00:00', '2023-02-20 13:00:00', 1),
(6, 'PlainJane', 'letmein', '2023-02-21 14:00:00', '2023-02-21 14:00:00', 1),
(7, 'WoofDefender', 'StrongWoof789', '2023-02-22 15:00:00', '2023-02-22 15:00:00', 1),
(8, 'UsernameGuard', 'GuardedName432', '2023-02-23 16:00:00', '2023-02-23 16:00:00', 1),
(9, 'SimpleUser', 'abc123', '2023-02-24 17:00:00', '2023-02-24 17:00:00', 1),
(10, 'LockMaster', 'SafeLock789', '2023-02-25 18:00:00', '2023-02-25 18:00:00', 1),
(11, 'WoofLogin', 'password123', '2023-02-26 19:00:00', '2023-02-26 19:00:00', 1),
(12, 'GuardedAccess', 'Protected456', '2023-02-27 20:00:00', '2023-02-27 20:00:00', 1),
(13, 'OpenSesame', 'letmein789', '2023-02-28 21:00:00', '2023-02-28 21:00:00', 1),
(14, 'DogLover789', 'SecureDog123', '2023-03-01 22:00:00', '2023-03-01 22:00:00', 1),
(15, 'User123', 'qwerty', '2023-03-02 23:00:00', '2023-03-02 23:00:00', 1);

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

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `lastName`, `email`, `street`, `userID`, `plz`, `phone`) VALUES
(1, 'Jana', 'Mustermann', 'jana.mustermann@example.com', 'Musterstraße 1', 6, 60308, '+49 69 1234567'),
(2, 'Maria', 'Schmidt', 'maria.schmidt@example.com', 'Schmidtstraße 2', 7, 60310, '+49 69 2345678'),
(3, 'Felix', 'Schulz', 'felix.schulz@example.com', 'Schulzweg 3', 8, 60318, '+49 69 3456789'),
(4, 'Sophie', 'Wagner', 'sophie.wagner@example.com', 'Wagnerplatz 4', 9, 60320, '+49 69 4567890'),
(5, 'Tom', 'Becker', 'tom.becker@example.com', 'Beckerbahn 5', 10, 60325, '+49 69 5678901'),
(6, 'Laura', 'Richter', 'laura.richter@example.com', 'Richterallee 6', 11, 60326, '+49 69 6789012'),
(7, 'Niko', 'Hoffmann', 'niko.hoffmann@example.com', 'Hoffmannweg 7', 12, 60388, '+49 69 7890123'),
(8, 'Anna', 'Koch', 'anna.koch@example.com', 'Kochgasse 8', 13, 60308, '+49 69 8901234'),
(9, 'Paul', 'Schuster', 'paul.schuster@example.com', 'Schusterstraße 9', 14, 60310, '+49 69 9012345'),
(10, 'Lisa', 'Krause', 'lisa.krause@example.com', 'Krausenweg 10', 15, 60318, '+49 69 0123456');

-- --------------------------------------------------------

--
-- Table structure for table `user_dog_requests`
--

CREATE TABLE `user_dog_requests` (
  `requestID` int(11) NOT NULL,
  `userID` int(11) DEFAULT NULL,
  `dogID` int(11) DEFAULT NULL,
  `requestDate` timestamp NULL DEFAULT current_timestamp(),
  `requestStatus` varchar(50) DEFAULT NULL,
  `requestComment` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_dog_requests`
--

INSERT INTO `user_dog_requests` (`requestID`, `userID`, `dogID`, `requestDate`, `requestStatus`, `requestComment`) VALUES
(1, 1, 1, '2023-01-15 00:00:00', 'Pending', 'Interested in adoption'),
(2, 2, 3, '2023-02-22 00:00:00', 'Approved', 'Excited to bring the dog home'),
(3, 3, 8, '2023-03-10 00:00:00', 'Rejected', 'Not the right fit for the family'),
(4, 4, 9, '2023-04-05 00:00:00', 'Pending', 'Considering adoption'),
(5, 5, 10, '2023-05-18 00:00:00', 'Approved', 'Already have experience with this breed'),
(6, 6, 4, '2023-06-02 00:00:00', 'Pending', 'Need more time to decide'),
(7, 7, 2, '2023-07-14 00:00:00', 'Rejected', 'Looking for a smaller dog'),
(8, 8, 5, '2023-08-29 00:00:00', 'Approved', 'Home has a spacious backyard');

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
  ADD PRIMARY KEY (`requestID`),
  ADD KEY `user_id` (`userID`),
  ADD KEY `dog_id` (`dogID`);

--
-- Indexes for table `zip_codes`
--
ALTER TABLE `zip_codes`
  ADD PRIMARY KEY (`plz`),
  ADD UNIQUE KEY `plz` (`plz`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `color`
--
ALTER TABLE `color`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `logins`
--
ALTER TABLE `logins`
  MODIFY `userID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `user_dog_requests`
--
ALTER TABLE `user_dog_requests`
  MODIFY `requestID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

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
  ADD CONSTRAINT `user_dog_requests_ibfk_1` FOREIGN KEY (`userID`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `user_dog_requests_ibfk_2` FOREIGN KEY (`dogID`) REFERENCES `dog` (`dogID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
