-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 25, 2026 at 05:02 AM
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
-- Database: `register`
--

-- --------------------------------------------------------

--
-- Table structure for table `course`
--

CREATE TABLE `course` (
  `course_ID` varchar(50) NOT NULL,
  `program_ID` varchar(50) NOT NULL,
  `course_name` varchar(50) NOT NULL,
  `course_credit` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `course`
--

INSERT INTO `course` (`course_ID`, `program_ID`, `course_name`, `course_credit`) VALUES
('7151101', 'P01', 'Introduction to Algorithm', 3),
('7152214', 'P01', 'Introduction to Software Engineering', 3),
('7152403', 'P01', 'Statistical and Empirical Methods for Computer', 3),
('7153107', 'P01', 'Database Administration and Management', 3),
('7153210', 'P01', 'Web Services Technology', 3),
('7153314', 'P01', 'Component-Based Software Development', 3);

-- --------------------------------------------------------

--
-- Table structure for table `program`
--

CREATE TABLE `program` (
  `program_ID` varchar(50) NOT NULL,
  `program_Name` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `program`
--

INSERT INTO `program` (`program_ID`, `program_Name`) VALUES
('P01', 'วิศวกรรมซอฟต์แวร์');

-- --------------------------------------------------------

--
-- Table structure for table `register`
--

CREATE TABLE `register` (
  `regis_ID` varchar(50) NOT NULL,
  `student_ID` varchar(40) NOT NULL,
  `regis_dateTime` date NOT NULL,
  `term` char(50) NOT NULL,
  `years` char(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `register`
--

INSERT INTO `register` (`regis_ID`, `student_ID`, `regis_dateTime`, `term`, `years`) VALUES
('1', 'S01', '2026-03-07', '1', '2564');

-- --------------------------------------------------------

--
-- Table structure for table `register_detail`
--

CREATE TABLE `register_detail` (
  `regis_ID` varchar(50) NOT NULL,
  `course_ID` varchar(50) NOT NULL,
  `Grade` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `register_detail`
--

INSERT INTO `register_detail` (`regis_ID`, `course_ID`, `Grade`) VALUES
('1', '7152403', 'D+'),
('1', '7153107', 'A'),
('1', '7153210', 'D'),
('1', '7153314', 'C+');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `student_ID` varchar(40) NOT NULL,
  `student__Fname` varchar(40) NOT NULL,
  `student_Lname` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`student_ID`, `student__Fname`, `student_Lname`) VALUES
('S01', 'สมศักดิ์', 'ชื่นชม');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`course_ID`),
  ADD KEY `program_ID` (`program_ID`);

--
-- Indexes for table `program`
--
ALTER TABLE `program`
  ADD PRIMARY KEY (`program_ID`);

--
-- Indexes for table `register`
--
ALTER TABLE `register`
  ADD PRIMARY KEY (`regis_ID`),
  ADD KEY `student_ID` (`student_ID`);

--
-- Indexes for table `register_detail`
--
ALTER TABLE `register_detail`
  ADD PRIMARY KEY (`regis_ID`,`course_ID`),
  ADD KEY `course_ID` (`course_ID`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`student_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `course`
--
ALTER TABLE `course`
  ADD CONSTRAINT `course_ibfk_1` FOREIGN KEY (`program_ID`) REFERENCES `program` (`program_ID`);

--
-- Constraints for table `register`
--
ALTER TABLE `register`
  ADD CONSTRAINT `register_ibfk_1` FOREIGN KEY (`student_ID`) REFERENCES `student` (`student_ID`);

--
-- Constraints for table `register_detail`
--
ALTER TABLE `register_detail`
  ADD CONSTRAINT `register_detail_ibfk_1` FOREIGN KEY (`regis_ID`) REFERENCES `register` (`regis_ID`),
  ADD CONSTRAINT `register_detail_ibfk_2` FOREIGN KEY (`course_ID`) REFERENCES `course` (`course_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
