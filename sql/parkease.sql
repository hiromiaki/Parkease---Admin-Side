-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 04, 2025 at 01:48 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `parkease`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int(11) NOT NULL,
  `staff_id` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `activity` varchar(50) NOT NULL,
  `timestamp` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `staff_id`, `Name`, `activity`, `timestamp`) VALUES
(23, 32, 'Neil Agnes Pimentel', 'login', '2024-07-04 09:43:12'),
(24, 34, 'Joannah Marie P. San Agustin', 'login', '2024-07-04 12:09:56');

-- --------------------------------------------------------

--
-- Table structure for table `admininfo`
--

CREATE TABLE `admininfo` (
  `id` int(100) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Username` varchar(50) NOT NULL,
  `Password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admininfo`
--

INSERT INTO `admininfo` (`id`, `Name`, `Username`, `Password`) VALUES
(1, 'Pia Paula Guillen', 'admin', 'admin'),
(5, 'Joannah Marie San Agustin', 'Joannah', 'admin2');

-- --------------------------------------------------------

--
-- Table structure for table `staff_table`
--

CREATE TABLE `staff_table` (
  `staff_ID` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Gender` varchar(50) NOT NULL,
  `ContactNo` bigint(10) NOT NULL,
  `Position` varchar(100) NOT NULL,
  `Username` varchar(100) NOT NULL,
  `Password` varchar(50) NOT NULL,
  `DateCreated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff_table`
--

INSERT INTO `staff_table` (`staff_ID`, `Name`, `Gender`, `ContactNo`, `Position`, `Username`, `Password`, `DateCreated`) VALUES
(31, 'Angel Marsha Demeterial', 'Female', 9894756484, 'Sales Representative', 'salesRep', 'staff2', '2024-07-03 22:45:31'),
(32, 'Neil Agnes Pimentel', 'Female', 9894756484, 'Assistant Manager', 'asstMngr', 'staff3', '2024-07-03 22:46:05'),
(33, 'Andrea Minerva', 'Female', 9894756484, 'Manager', 'manager', 'staff4', '2024-07-03 22:46:53'),
(34, 'Joannah Marie P. San Agustin', 'Female', 9897865435, 'Assistant Manager', 'Joannah', 'marie', '2024-07-04 04:09:39');

-- --------------------------------------------------------

--
-- Table structure for table `ticket_info`
--

CREATE TABLE `ticket_info` (
  `id` int(11) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `Price` int(100) NOT NULL,
  `Description` varchar(500) NOT NULL,
  `Quantity` int(200) NOT NULL,
  `Img` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ticket_info`
--

INSERT INTO `ticket_info` (`id`, `Name`, `Price`, `Description`, `Quantity`, `Img`) VALUES
(1, 'Regular Day Pass', 800, 'A regular admission ticket to our park, priced at 500 PHP, grants single-day access to visitors aged 12 and above, offering unlimited enjoyment of all standard attractions, rides, shows, and exhibits during operational hours. ', 530, 0x526567756c61722e706e67),
(2, 'VIP Day Pass', 1000, 'A VIP Day Pass at our park, priced at 800 PHP, provides an exclusive experience with priority access to all attractions, rides, shows, and exhibits, along with access to VIP lounges and reserved seating at select shows. ', 700, 0x5649502e706e67),
(3, 'Senior / PWD Day Pass', 400, 'A Senior/PWD Day Pass at our park, priced at 400 PHP, offers a full day of enjoyment with unlimited access to all standard attractions, rides, shows, and exhibits. This pass is available to guests aged 60 and above.', 500, 0x53656e696f725077642e706e67);

-- --------------------------------------------------------

--
-- Table structure for table `vendors_table`
--

CREATE TABLE `vendors_table` (
  `StoreID` int(100) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `StoreName` varchar(100) NOT NULL,
  `Email` varchar(50) NOT NULL,
  `MonthlyRent` int(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vendors_table`
--

INSERT INTO `vendors_table` (`StoreID`, `Name`, `StoreName`, `Email`, `MonthlyRent`) VALUES
(6, 'Neil Agnes Pimentel', 'Tender Juicy Hatdog', 'joannah.sanagustin@gmail.com', 5000),
(7, 'Angel Marsha Demeterial', 'Teddy Wackie', 'jamesbue04@gmail.com', 6000);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `staff_id` (`staff_id`);

--
-- Indexes for table `admininfo`
--
ALTER TABLE `admininfo`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `staff_table`
--
ALTER TABLE `staff_table`
  ADD PRIMARY KEY (`staff_ID`);

--
-- Indexes for table `ticket_info`
--
ALTER TABLE `ticket_info`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vendors_table`
--
ALTER TABLE `vendors_table`
  ADD PRIMARY KEY (`StoreID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `admininfo`
--
ALTER TABLE `admininfo`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `staff_table`
--
ALTER TABLE `staff_table`
  MODIFY `staff_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `ticket_info`
--
ALTER TABLE `ticket_info`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `vendors_table`
--
ALTER TABLE `vendors_table`
  MODIFY `StoreID` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff_table` (`staff_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
