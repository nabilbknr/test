-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Oct 06, 2025 at 12:26 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_absen:-D`
--

-- --------------------------------------------------------

--
-- Table structure for table `tb_attendence`
--

CREATE TABLE `tb_attendence` (
  `att_id` int(11) NOT NULL,
  `att_datetime` datetime NOT NULL,
  `att_token` varchar(100) NOT NULL,
  `att_type_id` int(11) NOT NULL,
  `att_user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_attendence`
--

INSERT INTO `tb_attendence` (`att_id`, `att_datetime`, `att_token`, `att_type_id`, `att_user_id`) VALUES
(1, '2025-10-05 22:59:33', '37915402', 1, 2),
(2, '2025-10-05 22:59:56', '37915402', 1, 2),
(3, '2025-10-05 23:04:07', '37915402', 1, 2),
(4, '2025-10-05 23:04:33', '37915402', 1, 2),
(5, '2025-10-05 23:06:30', '37915402', 1, 2),
(6, '2025-10-05 23:07:55', '37915402', 1, 2),
(7, '2025-10-05 23:08:15', '37915402', 1, 2),
(8, '2025-10-05 23:08:36', '37915402', 1, 2),
(9, '2025-10-05 22:59:33', '37915402', 1, 2),
(10, '2025-10-05 22:59:56', '37915402', 1, 2),
(11, '2025-10-05 23:04:07', '37915402', 1, 2),
(12, '2025-10-05 23:04:33', '37915402', 1, 2),
(13, '2025-10-05 23:06:30', '37915402', 1, 2),
(14, '2025-10-05 23:07:55', '37915402', 1, 2),
(15, '2025-10-05 23:08:15', '37915402', 1, 2),
(16, '2025-10-05 23:08:36', '37915402', 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `tb_attendence_type`
--

CREATE TABLE `tb_attendence_type` (
  `att_type_id` int(11) NOT NULL,
  `att_type_name` varchar(50) NOT NULL,
  `att_type_indicator` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_attendence_type`
--

INSERT INTO `tb_attendence_type` (`att_type_id`, `att_type_name`, `att_type_indicator`) VALUES
(1, 'Absen Masuk', 'success'),
(2, 'Absen Pulang', 'danger');

-- --------------------------------------------------------

--
-- Table structure for table `tb_level`
--

CREATE TABLE `tb_level` (
  `level_id` int(11) NOT NULL,
  `level_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_level`
--

INSERT INTO `tb_level` (`level_id`, `level_name`) VALUES
(1, 'Pegawai');

-- --------------------------------------------------------

--
-- Table structure for table `tb_role`
--

CREATE TABLE `tb_role` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_role`
--

INSERT INTO `tb_role` (`role_id`, `role_name`) VALUES
(1, 'Sys Admin'),
(2, 'User');

-- --------------------------------------------------------

--
-- Table structure for table `tb_token`
--

CREATE TABLE `tb_token` (
  `token_id` int(11) NOT NULL,
  `token` varchar(20) NOT NULL,
  `token_code` varchar(100) NOT NULL,
  `token_is_used` int(11) NOT NULL DEFAULT 0,
  `token_creator_user_id` int(11) NOT NULL,
  `token_created_date` datetime NOT NULL,
  `token_expired_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_token`
--

INSERT INTO `tb_token` (`token_id`, `token`, `token_code`, `token_is_used`, `token_creator_user_id`, `token_created_date`, `token_expired_date`) VALUES
(2, '37915402', '739345f2c382219af0b7a8f0dfc0f790', 1, 2, '2025-10-05 22:22:05', '2025-10-05 22:32:05'),
(9, '01546739', '3da6def862b0e40b1fd328195550931c', 0, 2, '2025-10-05 23:59:44', '2025-10-06 00:00:44');

-- --------------------------------------------------------

--
-- Table structure for table `tb_user`
--

CREATE TABLE `tb_user` (
  `user_id` int(11) NOT NULL,
  `user_name` varchar(100) NOT NULL,
  `user_level_id` int(11) NOT NULL,
  `user_role_id` int(11) NOT NULL,
  `user_username` varchar(100) NOT NULL,
  `user_password` varchar(100) NOT NULL,
  `user_is_deleted` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_user`
--

INSERT INTO `tb_user` (`user_id`, `user_name`, `user_level_id`, `user_role_id`, `user_username`, `user_password`, `user_is_deleted`) VALUES
(1, 'Bagas', 1, 1, 'bagas', 'b9d3ad70dc5eeb4cb858fedb7bb048c9', 0),
(2, 'Nabil', 1, 2, 'nabil', 'b9d3ad70dc5eeb4cb858fedb7bb048c9', 0),
(3, '33', 0, 2, '33', '182be0c5cdcd5072bb1864cdee4d3d6e', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tb_attendence`
--
ALTER TABLE `tb_attendence`
  ADD PRIMARY KEY (`att_id`);

--
-- Indexes for table `tb_attendence_type`
--
ALTER TABLE `tb_attendence_type`
  ADD PRIMARY KEY (`att_type_id`);

--
-- Indexes for table `tb_level`
--
ALTER TABLE `tb_level`
  ADD PRIMARY KEY (`level_id`);

--
-- Indexes for table `tb_role`
--
ALTER TABLE `tb_role`
  ADD PRIMARY KEY (`role_id`);

--
-- Indexes for table `tb_token`
--
ALTER TABLE `tb_token`
  ADD PRIMARY KEY (`token_id`);

--
-- Indexes for table `tb_user`
--
ALTER TABLE `tb_user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tb_attendence`
--
ALTER TABLE `tb_attendence`
  MODIFY `att_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `tb_attendence_type`
--
ALTER TABLE `tb_attendence_type`
  MODIFY `att_type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tb_level`
--
ALTER TABLE `tb_level`
  MODIFY `level_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tb_role`
--
ALTER TABLE `tb_role`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tb_token`
--
ALTER TABLE `tb_token`
  MODIFY `token_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tb_user`
--
ALTER TABLE `tb_user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
