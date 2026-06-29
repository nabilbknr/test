-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Waktu pembuatan: 03 Nov 2025 pada 17.01
-- Versi server: 10.4.27-MariaDB
-- Versi PHP: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_absensi`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_attendence`
--

CREATE TABLE `tb_attendence` (
  `att_id` int(11) NOT NULL,
  `att_datetime` datetime NOT NULL,
  `att_token` varchar(100) NOT NULL,
  `att_type_id` int(11) NOT NULL,
  `att_user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_attendence`
--

INSERT INTO `tb_attendence` (`att_id`, `att_datetime`, `att_token`, `att_type_id`, `att_user_id`) VALUES
(89, '2025-10-31 14:28:43', '13890645', 1, 22),
(90, '2025-10-31 14:28:50', '95816273', 2, 22),
(91, '2025-10-31 15:44:21', '31287940', 1, 23),
(92, '2025-10-31 15:44:32', '36904782', 2, 23);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_attendence_type`
--

CREATE TABLE `tb_attendence_type` (
  `att_type_id` int(11) NOT NULL,
  `att_type_name` varchar(50) NOT NULL,
  `att_type_indicator` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_attendence_type`
--

INSERT INTO `tb_attendence_type` (`att_type_id`, `att_type_name`, `att_type_indicator`) VALUES
(1, 'Absen Masuk', 'success'),
(2, 'Absen Pulang', 'danger');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_level`
--

CREATE TABLE `tb_level` (
  `level_id` int(11) NOT NULL,
  `level_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_level`
--

INSERT INTO `tb_level` (`level_id`, `level_name`) VALUES
(1, 'Admin'),
(2, 'Pegawai');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_role`
--

CREATE TABLE `tb_role` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_role`
--

INSERT INTO `tb_role` (`role_id`, `role_name`) VALUES
(1, 'Sys Admin'),
(2, 'User');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_token`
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
-- Dumping data untuk tabel `tb_token`
--

INSERT INTO `tb_token` (`token_id`, `token`, `token_code`, `token_is_used`, `token_creator_user_id`, `token_created_date`, `token_expired_date`) VALUES
(2, '37915402', '739345f2c382219af0b7a8f0dfc0f790', 1, 2, '2025-10-05 22:22:05', '2025-10-05 22:32:05'),
(10, '20918437', '3ebef9e0242eaaaf614782924ffb4f5a', 1, 4, '2025-10-06 03:50:00', '2025-10-06 04:00:00'),
(11, '68904253', '9c26d8e65e8f5d8572cec90b94556be4', 1, 4, '2025-10-06 03:59:07', '2025-10-06 04:09:07'),
(12, '50231479', '54b541cf31e69d6c2ca46baafebebd5a', 1, 4, '2025-10-06 04:04:22', '2025-10-06 04:14:22'),
(13, '43270618', '47de60f93ef30f65f9de7f03a4493919', 1, 4, '2025-10-06 04:05:01', '2025-10-06 04:15:01'),
(19, '15976230', 'f62b70d48c172cd13e6c469967ae39fa', 1, 5, '2025-10-06 05:52:46', '2025-10-06 06:02:46'),
(20, '93264071', '9bcfe7599335b6ecdc778592a57d0b26', 1, 5, '2025-10-06 05:54:12', '2025-10-06 06:04:12'),
(21, '48975213', '3f3857f39ead2f4b450886a456f73079', 1, 5, '2025-10-06 05:54:32', '2025-10-06 06:04:32'),
(22, '69374852', '1108e2187edc3629fe98c779e26bf650', 1, 5, '2025-10-06 08:49:04', '2025-10-06 08:59:04'),
(23, '02763854', '75e01ee848cbb068f8d76644b1e57cc9', 1, 5, '2025-10-06 08:52:20', '2025-10-06 09:02:20'),
(25, '90346521', '9889781dc088ad79ffb5631960aa7966', 1, 1, '2025-10-06 18:38:52', '2025-10-06 18:43:52'),
(26, '24659837', '3e2c25bd696dca8bc6ad5c35c883aa82', 1, 4, '2025-10-06 18:40:33', '2025-10-06 18:45:33'),
(27, '23950816', '60b45840aebb1111aa755c546169cc54', 1, 4, '2025-10-06 18:41:26', '2025-10-06 18:46:26'),
(28, '02497865', '53942a4e01d66de96ec2ee73443bfe66', 1, 5, '2025-10-06 18:42:48', '2025-10-06 18:47:48'),
(29, '65721394', '5d1119d3393aec243b296313d308c83b', 1, 5, '2025-10-06 18:45:42', '2025-10-06 18:50:42'),
(31, '32796015', '78146f12f5ccf1c4d9d57405b9d01e01', 1, 4, '2025-10-06 18:49:20', '2025-10-06 18:54:20'),
(32, '79315268', 'c311a8448015dba498ed880646ac990c', 1, 4, '2025-10-06 18:52:03', '2025-10-06 18:57:03'),
(33, '12658903', '28779b836936e9e09549a5e44569207a', 1, 5, '2025-10-07 03:35:21', '2025-10-07 03:40:21'),
(34, '81605329', 'a4d0ca0c9e6e3aa5e1884a13d33f9f52', 1, 5, '2025-10-07 03:35:48', '2025-10-07 03:40:48'),
(41, '45309267', '0d498b1b4a7cbe62b9c8afbf123b5c4c', 1, 4, '2025-10-07 15:22:25', '2025-10-07 15:22:40'),
(42, '21754086', '932ffcce7bae9c77af646fe0f542d29c', 1, 4, '2025-10-07 15:22:55', '2025-10-07 15:27:55'),
(43, '67293148', '433df0d4160122241eb653088e2394e7', 1, 4, '2025-10-07 15:23:16', '2025-10-07 15:28:16'),
(44, '15370642', 'b4b0ff293323b8f25cf23c9d87c34862', 1, 5, '2025-10-07 15:38:02', '2025-10-07 15:38:32'),
(45, '97013562', '392614423145c62b742b9745a9083fe3', 1, 5, '2025-10-07 15:38:22', '2025-10-07 15:38:52'),
(46, '87903265', '8d062b409a018c886916227256a34a28', 1, 5, '2025-10-07 15:38:45', '2025-10-07 15:39:15'),
(47, '87643902', 'b9396e83dbbc59d4fcb5cf816e4acfe1', 1, 5, '2025-10-07 15:39:00', '2025-10-07 15:39:30'),
(63, '80791635', 'b62fffe68ad9a8b09ab5046a85cd1039', 1, 5, '2025-10-08 10:39:36', '2025-10-08 10:40:06'),
(64, '87314290', '5d7fc87835bd024c8395761ce3831cba', 1, 5, '2025-10-08 10:39:55', '2025-10-08 10:40:25'),
(79, '25346891', 'fb61c5ab2253edd5e69d2864131781ac', 1, 4, '2025-10-08 14:28:56', '2025-10-08 14:29:26'),
(80, '16853274', 'cd102acbf2da0934cb63eb0430302590', 1, 4, '2025-10-08 14:29:23', '2025-10-08 14:29:53'),
(81, '17534098', '86b76c625af6dd229a6ae402603a110d', 1, 4, '2025-10-08 15:00:46', '2025-10-08 15:01:16'),
(82, '78209531', '81399c9d8c53602025490a26253f85be', 1, 4, '2025-10-08 15:01:27', '2025-10-08 15:01:57'),
(83, '14398650', 'be94cd81b664204b723e41b8380866a4', 1, 5, '2025-10-09 09:58:43', '2025-10-09 09:59:13'),
(84, '42395710', '2e9d6117071e17c523fc80016e9a40e2', 1, 5, '2025-10-09 09:58:53', '2025-10-09 09:59:23'),
(85, '45637912', 'bee49f8100afc0900426566abdd559ee', 1, 4, '2025-10-09 14:06:45', '2025-10-09 14:07:15'),
(86, '89621547', 'fbb0cd066e45bee8b1e1d85946a571a8', 1, 4, '2025-10-09 14:07:27', '2025-10-09 14:07:57'),
(89, '47025893', 'd03e41a1bc6330112ca54b0aa4e11e44', 1, 5, '2025-10-12 00:27:43', '2025-10-12 00:27:58'),
(90, '75318964', 'bdb78d963df33a91a6b1150d189bea76', 1, 5, '2025-10-13 15:21:58', '2025-10-13 15:22:13'),
(91, '30594681', '7b21fd897837e0b9dfb6034b155ea0c5', 1, 5, '2025-10-13 15:22:57', '2025-10-13 15:23:12'),
(92, '02948361', '989ac6f3be74c0ffc18e67f6899a7fe3', 1, 5, '2025-10-13 15:23:20', '2025-10-13 15:23:35'),
(93, '29176803', '476eadca560f09084dab0986f782d22e', 0, 4, '2025-10-14 10:38:25', '2025-10-14 10:38:40'),
(95, '89467320', '14e93f03b597a355048d6ce6a4732f7d', 1, 2, '2025-10-17 11:28:37', '2025-10-17 11:28:52'),
(96, '59710286', '765d73ba9b6431c9f94afdd803e16b43', 1, 2, '2025-10-17 11:29:06', '2025-10-17 11:29:21'),
(97, '07842135', '46cf83ba88a7d4f1449f57c731f3c10f', 1, 2, '2025-10-18 19:52:04', '2025-10-18 19:52:19'),
(98, '97482305', 'cf60d11b2b4b017b748dfcbc311bc614', 1, 2, '2025-10-18 19:52:25', '2025-10-18 19:52:40'),
(99, '84051932', '7a93784aa8c0f24d1c84c851775725c6', 1, 5, '2025-10-18 19:55:10', '2025-10-18 19:55:25'),
(100, '62835140', 'c6e394986ee34d84fe027d4770ff10f5', 1, 5, '2025-10-18 19:55:32', '2025-10-18 19:55:47'),
(101, '54823901', '09a43a14a88ace2984ce3c0e5455f950', 1, 5, '2025-10-18 19:58:42', '2025-10-18 19:58:57'),
(102, '39254071', '0850202cdf532e3d214a1901bf8c09e8', 1, 5, '2025-10-18 19:59:04', '2025-10-18 19:59:19'),
(103, '60837921', '60fd9685c5603e27cbbb7533db3713ff', 1, 2, '2025-10-18 20:02:30', '2025-10-18 20:02:45'),
(104, '21836950', '83e4d4395f36607394583dc0099e4f8e', 1, 2, '2025-10-18 20:03:40', '2025-10-18 20:03:55'),
(105, '48357102', '682ebfc44fbc6faa4deea28a448f95c2', 1, 2, '2025-10-18 20:04:16', '2025-10-18 20:04:31'),
(106, '08732194', '2763e0fd43beebf33a0f6cd74ee4da39', 1, 2, '2025-10-18 21:51:32', '2025-10-18 21:51:47'),
(107, '78690214', '3bc8d1a31a3ec31cae08459936cc6ff2', 1, 2, '2025-10-18 21:52:00', '2025-10-18 21:52:15'),
(108, '34796805', 'c89177e1466ff45abae2fcafa6066e0f', 1, 2, '2025-10-18 21:52:12', '2025-10-18 21:52:27'),
(109, '47951302', '1e198bf2f90d52a7d1563099fbaace0d', 1, 2, '2025-10-18 21:53:09', '2025-10-18 21:53:24'),
(112, '53178942', '9de6ad6df0b51a490f23933fd1dc26cd', 1, 2, '2025-10-18 22:49:06', '2025-10-18 22:49:21'),
(122, '02674835', '40774ae6f82283c9194ad948176ad5e1', 1, 2, '2025-10-19 01:12:34', '2025-10-19 01:12:49'),
(123, '06892415', '83278c7b603c7eabfbdbf6002d4139c7', 1, 2, '2025-10-19 01:12:44', '2025-10-19 01:12:59'),
(124, '47269350', '48e860e94272f433337a245df7b7f74a', 1, 2, '2025-10-19 01:14:21', '2025-10-19 01:14:36'),
(125, '47681950', 'de5ed951a2607ebe6f465b67eed1f49c', 1, 2, '2025-10-19 01:14:30', '2025-10-19 01:14:45'),
(126, '71325089', '211b5c4315d2f3f0318e35827352a27e', 1, 2, '2025-10-19 01:15:25', '2025-10-19 01:15:40'),
(127, '68274053', '557f37f7914b73f0b991b52813d8c4f1', 1, 2, '2025-10-19 01:15:34', '2025-10-19 01:15:49'),
(128, '64758912', '5495e55f126507268ea66ef43d71e549', 1, 2, '2025-10-19 01:16:26', '2025-10-19 01:16:41'),
(129, '86951723', 'dcce03fcf42e12631cf4ffdba7c2593d', 1, 2, '2025-10-19 01:16:36', '2025-10-19 01:16:51'),
(130, '56428301', 'cfe277fd4b8ebe6e2659b74690ca131b', 1, 2, '2025-10-19 01:17:32', '2025-10-19 01:17:47'),
(131, '12745836', '3994ada096741c222c8f1a56e1be5358', 1, 2, '2025-10-19 01:17:41', '2025-10-19 01:17:56'),
(132, '58271304', 'fbab59ccf073e6f8c9644a7c5389efa2', 1, 2, '2025-10-19 01:18:45', '2025-10-19 01:19:00'),
(133, '29807136', '10776915185496af3f4cab8e5895edce', 1, 2, '2025-10-19 01:18:53', '2025-10-19 01:19:08'),
(134, '37285104', '2a1dc7fd98b8867adb84b129b170d643', 0, 5, '2025-10-30 09:21:41', '2025-10-30 09:21:56'),
(135, '38125940', '95922c7b7d4340a58c9db2eb24144a48', 1, 22, '2025-10-31 14:13:15', '2025-10-31 14:13:30'),
(136, '28765413', '0e7cfe3693a06505eb9fb00685dfd00a', 1, 22, '2025-10-31 14:13:31', '2025-10-31 14:13:46'),
(137, '13890645', '404ffb411bac267c3a5563360d2a6098', 1, 22, '2025-10-31 14:28:40', '2025-10-31 14:28:55'),
(138, '95816273', '486dfcdca7d54e4791a1a6d57a65bd98', 1, 22, '2025-10-31 14:28:48', '2025-10-31 14:29:03'),
(139, '31287940', 'a4925f86bb8bf3434e38bc969e312c67', 1, 23, '2025-10-31 15:44:18', '2025-10-31 15:44:33'),
(140, '36904782', 'e9a82141439aee278f8af1514b7cf838', 1, 23, '2025-10-31 15:44:29', '2025-10-31 15:44:44');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_user`
--

CREATE TABLE `tb_user` (
  `user_id` int(11) NOT NULL,
  `user_name` varchar(100) NOT NULL,
  `user_level_id` int(11) NOT NULL,
  `user_role_id` int(11) NOT NULL,
  `user_username` varchar(100) NOT NULL,
  `user_password` varchar(100) NOT NULL,
  `device_id` varchar(255) DEFAULT NULL,
  `user_is_deleted` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_user`
--

INSERT INTO `tb_user` (`user_id`, `user_name`, `user_level_id`, `user_role_id`, `user_username`, `user_password`, `device_id`, `user_is_deleted`) VALUES
(1, 'Bagas', 1, 1, 'bagas', 'b9d3ad70dc5eeb4cb858fedb7bb048c9', '373aaff8fd33e8fafaec401b83db9112', 0),
(2, 'Nabil', 1, 1, 'nabil', '202cb962ac59075b964b07152d234b70', NULL, 0),
(22, 'Agi', 2, 2, 'agi', '202cb962ac59075b964b07152d234b70', NULL, 0),
(23, 'Nanda', 2, 2, 'nanda', '202cb962ac59075b964b07152d234b70', NULL, 0);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `tb_attendence`
--
ALTER TABLE `tb_attendence`
  ADD PRIMARY KEY (`att_id`);

--
-- Indeks untuk tabel `tb_attendence_type`
--
ALTER TABLE `tb_attendence_type`
  ADD PRIMARY KEY (`att_type_id`);

--
-- Indeks untuk tabel `tb_level`
--
ALTER TABLE `tb_level`
  ADD PRIMARY KEY (`level_id`);

--
-- Indeks untuk tabel `tb_role`
--
ALTER TABLE `tb_role`
  ADD PRIMARY KEY (`role_id`);

--
-- Indeks untuk tabel `tb_token`
--
ALTER TABLE `tb_token`
  ADD PRIMARY KEY (`token_id`);

--
-- Indeks untuk tabel `tb_user`
--
ALTER TABLE `tb_user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `tb_attendence`
--
ALTER TABLE `tb_attendence`
  MODIFY `att_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=93;

--
-- AUTO_INCREMENT untuk tabel `tb_attendence_type`
--
ALTER TABLE `tb_attendence_type`
  MODIFY `att_type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `tb_level`
--
ALTER TABLE `tb_level`
  MODIFY `level_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `tb_role`
--
ALTER TABLE `tb_role`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `tb_token`
--
ALTER TABLE `tb_token`
  MODIFY `token_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=141;

--
-- AUTO_INCREMENT untuk tabel `tb_user`
--
ALTER TABLE `tb_user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
