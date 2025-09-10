-- phpMyAdmin SQL Dump
-- version 5.2.1deb1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Erstellungszeit: 10. Jan 2024 um 22:45
-- Server-Version: 10.11.4-MariaDB-1~deb12u1
-- PHP-Version: 8.2.7

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Datenbank: `shelter`
--

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `lastName` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `userID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `admin`
--

INSERT INTO `admin` (`id`, `name`, `lastName`, `email`, `userID`) VALUES
(1, 'John', 'Doe', 'john.doe@wuffifreun.de', 1),
(2, 'Jane', 'Smith', 'jane.smith@example.com', 2),
(3, 'Alice', 'Johnson', 'alice.johnson@example.com', 3),
(4, 'Bob', 'Williams', 'bob.williams@example.com', 4),
(5, 'Eva', 'Brown', 'eva.brown@example.com', 5);

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `archive`
--

CREATE TABLE `archive` (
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
-- Daten für Tabelle `archive`
--

INSERT INTO `archive` (`dogID`, `name`, `breedID`, `birthDate`, `colorID`, `height`, `weight`, `chipNr`, `shelterID`, `information`, `sexID`, `statusID`) VALUES
(12, 'Lola', 1, '2000-09-04', 1, '5.0', '7.0', 44335522, 1, 'Good girl', 1, 1),
(13, 'Lila', 1, '2000-12-12', 13, '35.0', '55.0', 44554422, 1, 'youlouuu', 2, 1);

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `breed`
--

CREATE TABLE `breed` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `breed`
--

INSERT INTO `breed` (`id`, `name`) VALUES
(1, 'Golden Retriever'),
(2, 'Dackel'),
(3, 'Boxer'),
(4, 'Beagle'),
(5, 'Labrador Retriever'),
(6, 'Pudel'),
(7, 'Schäferhund'),
(8, 'Shih Tzu'),
(9, 'Bulldogge'),
(10, 'Dalmatiner');

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `color`
--

CREATE TABLE `color` (
  `id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `color`
--

INSERT INTO `color` (`id`, `name`) VALUES
(1, 'weiss'),
(2, 'gelb'),
(3, 'braun'),
(4, 'schwarz'),
(5, 'Grau'),
(6, 'Beige'),
(7, 'Gestromt'),
(8, 'Gefleckt'),
(9, 'Rot'),
(10, 'Creme'),
(11, 'Gold'),
(12, 'Silber'),
(13, 'Blau'),
(14, 'Lohfarben');

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `dog`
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
-- Daten für Tabelle `dog`
--

INSERT INTO `dog` (`dogID`, `name`, `breedID`, `birthDate`, `colorID`, `height`, `weight`, `chipNr`, `shelterID`, `information`, `sexID`, `statusID`) VALUES
(1, 'Lola', 1, '2000-07-05', 2, '22', '5', 99976636, 1, 'Booba, unser bezaubernder 3-jähriger Golden Retriever, ist bereit, Ihr Herz zu erobern! Mit seinem goldenen Fell und seinem freundlichen Wesen ist er nicht nur eine Augenweide, sondern auch ein treuer Begleiter. Booba liebt es zu spielen und genießt ausgiebige Streicheleinheiten. Seine fröhliche Art bringt Freude in jeden Tag. Wenn Sie einem intelligenten und liebevollen Vierbeiner ein Zuhause bieten möchten, könnte Booba die perfekte Wahl sein.', 1, 1),
(2, 'Dobby', 2, '2021-05-15', 3, '9', '15', 987654321, 1, 'Dobby, unser quirliger 3-jähriger Dackel, ist auf der Suche nach einer Familie, die seine lebhafte Persönlichkeit schätzt. Mit seinem braunen Fell und seinen treuen Augen stiehlt er jedem sofort das Herz. Dobby ist nicht nur bezaubernd, sondern auch kinder- und hundefreundlich. Er liebt es, im Freien zu spielen und ist bereit für spannende Abenteuer. Wenn Sie einem verspielten Gefährten ein liebevolles Zuhause schenken möchten, ist Dobby die perfekte Wahl!', 2, 3),
(3, 'Cooper', 3, '2018-03-12', 2, '23.5', '75', 555111333, 1, 'Cooper ist ein treuer Begleiter mit viel Energie und Loyalität. Mit seinem gestromten Fell und seinem charmanten Wesen hat er bereits viele Herzen erobert. Er ist auf der Suche nach einem ruhigen Zuhause, in dem er sich wohl und geborgen fühlen kann. Seine aufgeschlossene Art macht ihn zu einem großartigen Gefährten. Wenn Sie einem Boxer mit viel Liebe und Verständnis ein neues Zuhause schenken möchten, könnte Cooper genau der richtige Freund für Sie sein.', 2, 1),
(4, 'Daisy', 4, '2022-08-05', 3, '14', '23', 777888999, 1, 'Triff Daisy, unsere liebenswerte 1-jährige Beagle-Dame. Daisy ist verspielt, voller Energie und bereit, Ihr Herz zu erobern. Mit ihrem charmanten Tricolor-Mantel und ihrer neugierigen Persönlichkeit bringt Daisy Freude in jeden Raum. Sie ist gut erzogen, genießt es, draußen zu spielen, und ist bereit für endlose Streicheleinheiten. Daisy ist geimpft, gechippt und sehnt sich nach einer Familie, die ihre lebhafte Natur schätzt. Machen Sie Daisy zu Ihrem neuen besten Freund und erleben Sie die Freude eines treuen Begleiters!', 1, 1),
(5, 'Piper', 5, '2019-06-30', 2, '22', '68', 333222111, 1, 'Piper, unser lebhafter 4-jähriger Labrador Retriever, ist auf der Suche nach einer Familie, die seine Liebe zum Spiel und Wasser teilt. Mit seinem glänzenden gelben Fell und seiner gehorsamen Natur ist Piper ein perfekter Begleiter für Aktivitäten im Freien. Seine freundliche Art und sein treues Wesen machen ihn zu einem wahren Glücksfall für jede Familie. Wenn Sie einem loyalen Vierbeiner ein Zuhause bieten möchten, dann ist Piper genau der Richtige!', 2, 3),
(6, 'Frederico', 6, '2017-12-18', 4, '12', '13', 444999666, 1, 'Frederico, unser eleganter 5-jähriger Pudel, strahlt nicht nur vor Schönheit, sondern auch vor Charakter. Mit seinem schwarzen Fell und seinem liebevollen Wesen wird er schnell zum Mittelpunkt Ihrer Familie. Frederico ist gut erzogen, hypoallergen und bereit, sein Herz zu verschenken. Er liebt es, mit seinen Menschen zu kuscheln und freut sich auf tägliche Spaziergänge. Wenn Sie einem treuen Begleiter ein Zuhause bieten möchten, könnte Frederico die perfekte Wahl sein!', 2, 4),
(7, 'Frank', 7, '2021-08-14', 2, '26', '60', 888777666, 1, 'Frank ist ein intelligenter und schützender Begleiter, der auf der Suche nach einem liebevollen Zuhause ist. Mit seinem charmanten Wesen und seiner treuen Natur wäre er die perfekte Ergänzung für aktive Familien oder Einzelpersonen. Frank liebt es, draußen zu sein und neue Abenteuer zu erleben. Wenn Sie einem jungen Schäferhund eine Chance geben möchten, das Herz Ihres Zuhauses zu sein, könnte Frank genau der richtige Vierbeiner für Sie sein.', 2, 1),
(8, 'Princess', 8, '2022-11-29', 3, '10', '14', 222333444, 1, 'Princess, unsere entzückende 2-jährige Shih Tzu-Dame, ist auf der Suche nach einem liebevollen Zuhause. Mit ihrem schicken schachbrettartigen braunen Fell und ihrer liebenswerten Art bringt sie Freude in jedes Herz. Diese kleine Prinzessin eignet sich besonders gut für Apartmentleben und verbreitet süße Magie, wo immer sie geht. Wenn Sie einem königlichen Begleiter ein Zuhause schenken möchten, dann ist Princess die perfekte Wahl!', 1, 3),
(9, 'Buster', 9, '2018-12-03', 3, '15.5', '45', 666555444, 1, 'Mit seinen 3 Jahren ist Buster in der Blüte seines Lebens und bereit, Liebe und Freude in Ihr Zuhause zu bringen. Sein sanftmütiges Wesen und seine freundliche Art machen ihn zu einem idealen Begleiter für Familien und Einzelpersonen gleichermaßen. Buster ist nicht nur entspannt, sondern auch bestens darauf vorbereitet, Ihr Herz zu erobern. Wenn Sie einem charmanten Bulldoggenfreund ein liebevolles Zuhause bieten möchten, dann könnte Buster der perfekte Wegbegleiter für Sie sein.', 2, 1),
(10, 'Phoebe', 10, '2020-07-11', 1, '19', '56', 999888777, 1, 'Phoebe, unsere quirlige 3-jährige Dalmatiner-Dame, ist bereit, Ihr Herz mit ihrer lebhaften Persönlichkeit zu erobern. Mit ihrem makellosen schwarz-weißen Fell und ihrer Energie wird sie Ihr Zuhause in einen Ort der Freude verwandeln. Phoebe liebt es, zu rennen und zu spielen, und sie bringt eine unendliche Liebe für Abenteuer mit sich. Wenn Sie nach einem lebendigen Begleiter suchen, der Ihr Leben mit Spaß und Liebe bereichert, dann ist Phoebe die perfekte Wahl!', 1, 2),
(11, 'Lassi', 2, '2004-11-12', 2, '12.0', '23.0', 987654321, 1, 'Unser 4-jähriger Dackel Lassi ist ein wahres Energiebündel! Mit seinem treuen Blick und seinem fröhlichen Wesen bringt er Schwung in jeden Raum. Lassi liebt ausgedehnte Spaziergänge und ist bereit, all seine Zuneigung seiner neuen Familie zu schenken. Sein kurzes Fell und seine kompakte Größe machen ihn nicht nur zu einem charmanten Begleiter, sondern auch zu einem perfekten Kuschelpartner. Wenn Sie auf der Suche nach einem quirligen Gefährten sind, der Ihr Leben mit Freude füllt, könnte Lassi die perfekte Ergänzung für Ihr Zuhause sein!', 1, 1);

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `logins`
--

CREATE TABLE `logins` (
  `userID` int(11) NOT NULL,
  `userName` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `createdAt` timestamp NULL DEFAULT current_timestamp(),
  `lastLogin` timestamp NULL DEFAULT NULL,
  `enabled` tinyint(1) DEFAULT 1,
  `passwordHash` varchar(64) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `logins`
--

INSERT INTO `logins` (`userID`, `userName`, `password`, `createdAt`, `lastLogin`, `enabled`, `passwordHash`) VALUES
(1, 'FidoFan123', 'SecureDog123', '2023-02-16 09:00:00', '2023-02-16 09:00:00', 1, 'f805e97473aa1313a619c4a8ba78cf2968f7e1e864444dc84b61db830113e708'),
(2, 'RegularUser1', 'password', '2023-02-17 10:00:00', '2023-02-17 10:00:00', 1, '5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8'),
(3, 'BarkMaster', 'SafePaw789', '2023-02-18 11:00:00', '2023-02-18 11:00:00', 1, 'ac0f894e59c9e094987ac12af110e969f452c68cad6690c226303fdf53a26088'),
(4, 'ClassicUser', 'weak123', '2023-02-19 12:00:00', '2023-02-19 12:00:00', 1, '73e129055aefb7b07215796c5751cb6d001477d92a211393a99e99ccac6e044d'),
(5, 'PawProtector', 'GuardedPaw567', '2023-02-20 13:00:00', '2023-02-20 13:00:00', 1, '9c17b2b1cadf8f956bdbe408200ebb1b1a05cb19a1b7fb28b8543984e1b14f7d');

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `sex`
--

CREATE TABLE `sex` (
  `id` int(11) NOT NULL,
  `name` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `sex`
--

INSERT INTO `sex` (`id`, `name`) VALUES
(1, 'weiblich'),
(2, 'männlich');

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `shelter`
--

CREATE TABLE `shelter` (
  `id` int(11) NOT NULL,
  `city` varchar(25) NOT NULL,
  `adminID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `shelter`
--

INSERT INTO `shelter` (`id`, `city`, `adminID`) VALUES
(1, 'Frankfurt am Main', 1);

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `status`
--

CREATE TABLE `status` (
  `id` int(11) NOT NULL,
  `status` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `status`
--

INSERT INTO `status` (`id`, `status`) VALUES
(1, 'aktiv'),
(2, 'in Bearbeitung'),
(3, 'inaktiv'),
(4, 'vermittelt');

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `lastName` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `street` varchar(100) NOT NULL,
  `plz` int(11) DEFAULT NULL,
  `phone` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `users`
--

INSERT INTO `users` (`id`, `name`, `lastName`, `email`, `street`, `plz`, `phone`) VALUES
(1, 'Jana', 'Mustermann', 'jana.mustermann@example.com', 'Musterstraße 1', 60308, '+49 69 1234567'),
(2, 'Maria', 'Schmidt', 'maria.schmidt@example.com', 'Schmidtstraße 2', 60310, '+49 69 2345678'),
(3, 'Felix', 'Schulz', 'felix.schulz@example.com', 'Schulzweg 3', 60318, '+49 69 3456789'),
(4, 'Sophie', 'Wagner', 'sophie.wagner@example.com', 'Wagnerplatz 4', 60320, '+49 69 4567890'),
(5, 'Tom', 'Becker', 'tom.becker@example.com', 'Beckerbahn 5', 60325, '+49 69 5678901'),
(6, 'Laura', 'Richter', 'laura.richter@example.com', 'Richterallee 6', 60326, '+49 69 6789012'),
(7, 'Niko', 'Hoffmann', 'niko.hoffmann@example.com', 'Hoffmannweg 7', 60388, '+49 69 7890123'),
(8, 'Anna', 'Koch', 'anna.koch@example.com', 'Kochgasse 8', 60308, '+49 69 8901234'),
(9, 'Paul', 'Schuster', 'paul.schuster@example.com', 'Schusterstraße 9', 60310, '+49 69 9012345'),
(10, 'Lisa', 'Krause', 'lisa.krause@example.com', 'Krausenweg 10', 60318, '+49 69 0123456');

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `user_dog_requests`
--

CREATE TABLE `user_dog_requests` (
  `requestID` int(11) NOT NULL,
  `dogID` int(11) DEFAULT NULL,
  `name` varchar(30) NOT NULL,
  `tel` varchar(20) NOT NULL,
  `email` varchar(30) NOT NULL,
  `information` varchar(500) DEFAULT NULL,
  `requestDate` timestamp NULL DEFAULT current_timestamp(),
  `requestStatus` varchar(50) DEFAULT 'Eingegangen',
  `requestComment` text DEFAULT NULL,
  `isactive` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `user_dog_requests`
--

INSERT INTO `user_dog_requests` (`requestID`, `dogID`, `name`, `tel`, `email`, `information`, `requestDate`, `requestStatus`, `requestComment`, `isactive`) VALUES
(1, 3, 'Max Petersen', '069-12345678', 'Max.Mustermann@gmx.de', 'Verheiratet zwei Kinder. Wohnen in einem Einfamilienhaus mit großem Garten.', '2023-12-06 12:00:00', 'Wird bearbeitet', 'Puh, ist schwierig', 1),
(2, 8, 'Maria Elsner', '069-23456789', 'Maria.Musterfrau@gmx.de', 'Alleinerziehend ein Kind. Leben in einer Stadtwohnung.', '2023-12-07 12:00:00', 'Eingegangen', NULL, 1),
(3, 1, 'Thomas Müller', '069-34567890', 'Thomas.Mueller@gmx.de', 'Verheiratet keine Kinder. Wohnen in einer Eigentumswohnung.', '2023-12-08 12:00:00', 'Eingegangen', NULL, 1),
(4, 7, 'Laura Schmidt', '069-45678901', 'Laura.Schmidt@gmx.de', 'Ledig lebt mit Eltern. Leben auf einem Bauernhof.', '2023-12-09 12:00:00', 'Eingegangen', NULL, 1),
(5, 6, 'Hans Meier', '069-56789012', 'Hans.Meier@gmx.de', 'Verwitwet keine Kinder. Wohnen in einem Reihenhaus.', '2023-12-10 12:00:00', 'Eingegangen', NULL, 1),
(6, 4, 'Sabine Schneider', '069-67890123', 'Sabine.Schneider@gmx.de', 'Geschieden zwei Kinder. Wohnen in einer Doppelhaushälfte.', '2023-12-11 12:00:00', 'Eingegangen', NULL, 1),
(7, 2, 'Andreas Fischer', '069-78901234', 'Andreas.Fischer@gmx.de', 'Verheiratet ein Kind. Wohnen in einem Mehrfamilienhaus.', '2023-12-12 12:00:00', 'Eingegangen', NULL, 1),
(8, 9, 'Petra Weber', '069-89012345', 'Petra.Weber@gmx.de', 'Alleinerziehend zwei Kinder. Leben in einer Wohnung mit Balkon.', '2023-12-13 12:00:00', 'Eingegangen', NULL, 1),
(9, 10, 'Julia Wagner', '069-90123456', 'Julia.Wagner@gmx.de', 'Verheiratet drei Kinder. Wohnen in einem Landhaus mit großem Grundstück.', '2023-12-14 12:00:00', 'Eingegangen', NULL, 1),
(10, 2, 'Markus Schmitt', '069-01234567', 'Markus.Schmitt@gmx.de', 'Ledig lebt mit Partner. Wohnen in einer Loftwohnung.', '2023-12-15 12:00:00', 'Eingegangen', NULL, 1),
(11, 3, 'Lisa Klein', '069-98765432', 'Lisa.Klein@gmx.de', 'Verheiratet ein Kind. Leben in einem Einfamilienhaus.', '2023-12-16 12:00:00', 'Eingegangen', NULL, 1),
(12, 9, 'Christiane Sommer', '069-7863342', 'Christiane.Sommer@web.de', 'Wir wohnen mit unseren 2 Töchtern in einem Einfamilienhaus mit Mainblick, 1000 m Freilauf inclusive', '2024-01-08 11:32:16', 'Eingegangen', NULL, 1);

-- --------------------------------------------------------

--
-- Tabellenstruktur für Tabelle `zip_codes`
--

CREATE TABLE `zip_codes` (
  `plz` int(11) NOT NULL,
  `city` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Daten für Tabelle `zip_codes`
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
-- Indizes der exportierten Tabellen
--

--
-- Indizes für die Tabelle `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD KEY `UserID` (`userID`);

--
-- Indizes für die Tabelle `archive`
--
ALTER TABLE `archive`
  ADD PRIMARY KEY (`dogID`),
  ADD UNIQUE KEY `dogID` (`dogID`),
  ADD KEY `fk_color_id` (`colorID`),
  ADD KEY `fk_status_id` (`statusID`),
  ADD KEY `fk_shelter_id` (`shelterID`),
  ADD KEY `fk_sex_id` (`sexID`),
  ADD KEY `fk_breed_id` (`breedID`);

--
-- Indizes für die Tabelle `breed`
--
ALTER TABLE `breed`
  ADD PRIMARY KEY (`id`);

--
-- Indizes für die Tabelle `color`
--
ALTER TABLE `color`
  ADD PRIMARY KEY (`id`);

--
-- Indizes für die Tabelle `dog`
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
-- Indizes für die Tabelle `logins`
--
ALTER TABLE `logins`
  ADD PRIMARY KEY (`userID`);

--
-- Indizes für die Tabelle `sex`
--
ALTER TABLE `sex`
  ADD PRIMARY KEY (`id`);

--
-- Indizes für die Tabelle `shelter`
--
ALTER TABLE `shelter`
  ADD UNIQUE KEY `PK` (`id`),
  ADD KEY `fk_new_admin_id` (`adminID`);

--
-- Indizes für die Tabelle `status`
--
ALTER TABLE `status`
  ADD PRIMARY KEY (`id`);

--
-- Indizes für die Tabelle `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `PLZ` (`plz`);

--
-- Indizes für die Tabelle `user_dog_requests`
--
ALTER TABLE `user_dog_requests`
  ADD PRIMARY KEY (`requestID`),
  ADD KEY `fk_dogID` (`dogID`);

--
-- Indizes für die Tabelle `zip_codes`
--
ALTER TABLE `zip_codes`
  ADD PRIMARY KEY (`plz`),
  ADD UNIQUE KEY `plz` (`plz`);

--
-- AUTO_INCREMENT für exportierte Tabellen
--

--
-- AUTO_INCREMENT für Tabelle `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT für Tabelle `color`
--
ALTER TABLE `color`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT für Tabelle `logins`
--
ALTER TABLE `logins`
  MODIFY `userID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT für Tabelle `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT für Tabelle `user_dog_requests`
--
ALTER TABLE `user_dog_requests`
  MODIFY `requestID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints der exportierten Tabellen
--

--
-- Constraints der Tabelle `admin`
--
ALTER TABLE `admin`
  ADD CONSTRAINT `admin_ibfk_1` FOREIGN KEY (`userID`) REFERENCES `logins` (`userID`);

--
-- Constraints der Tabelle `dog`
--
ALTER TABLE `dog`
  ADD CONSTRAINT `fk_breed_id` FOREIGN KEY (`breedID`) REFERENCES `breed` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_color_id` FOREIGN KEY (`colorID`) REFERENCES `color` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_sex_id` FOREIGN KEY (`sexID`) REFERENCES `sex` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_shelter_id` FOREIGN KEY (`shelterID`) REFERENCES `shelter` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_status_id` FOREIGN KEY (`statusID`) REFERENCES `status` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints der Tabelle `shelter`
--
ALTER TABLE `shelter`
  ADD CONSTRAINT `fk_new_admin_id` FOREIGN KEY (`adminID`) REFERENCES `admin` (`id`);

--
-- Constraints der Tabelle `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_2` FOREIGN KEY (`plz`) REFERENCES `zip_codes` (`plz`);

--
-- Constraints der Tabelle `user_dog_requests`
--
ALTER TABLE `user_dog_requests`
  ADD CONSTRAINT `fk_dogID` FOREIGN KEY (`dogID`) REFERENCES `dog` (`dogID`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_dog_requests_ibfk_2` FOREIGN KEY (`dogID`) REFERENCES `dog` (`dogID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
