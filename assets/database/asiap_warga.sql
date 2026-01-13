-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 12, 2026 at 06:59 AM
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
-- Database: `asiap_warga`
--

-- --------------------------------------------------------

--
-- Table structure for table `data_keluarga`
--

CREATE TABLE `data_keluarga` (
  `id_keluarga` int(11) NOT NULL,
  `nik_kepala` varchar(16) NOT NULL,
  `no_kk` varchar(16) NOT NULL,
  `nik_anggota` varchar(16) NOT NULL,
  `nama_anggota` varchar(100) NOT NULL,
  `hubungan_keluarga` enum('Kepala Keluarga','Istri','Suami','Anak','Menantu','Cucu','Orang Tua','Mertua','Famili Lain','Pembantu') NOT NULL,
  `tempat_lahir` varchar(50) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') NOT NULL,
  `agama` enum('Islam','Kristen','Katolik','Hindu','Buddha','Konghucu') NOT NULL,
  `pekerjaan` varchar(100) DEFAULT NULL,
  `pendidikan` varchar(50) DEFAULT NULL,
  `status_perkawinan` enum('Belum Kawin','Kawin','Cerai Hidup','Cerai Mati') DEFAULT 'Belum Kawin',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_keluarga`
--

INSERT INTO `data_keluarga` (`id_keluarga`, `nik_kepala`, `no_kk`, `nik_anggota`, `nama_anggota`, `hubungan_keluarga`, `tempat_lahir`, `tanggal_lahir`, `jenis_kelamin`, `agama`, `pekerjaan`, `pendidikan`, `status_perkawinan`, `created_at`, `updated_at`) VALUES
(4, '1234567891009876', '1234567891009876', '1232341525142313', 'uchiha asep', '', 'tanah longsor', '2000-10-10', 'Laki-laki', 'Konghucu', NULL, NULL, 'Belum Kawin', '2026-01-11 06:32:16', '2026-01-11 06:32:16'),
(5, '1234567891009876', '1234567891009876', '1232341525142315', 'kink tama', 'Suami', 'planet vermelion', '2000-02-10', 'Laki-laki', 'Konghucu', NULL, NULL, 'Belum Kawin', '2026-01-11 06:34:07', '2026-01-11 06:34:07');

-- --------------------------------------------------------

--
-- Table structure for table `data_pribadi`
--

CREATE TABLE `data_pribadi` (
  `id_pribadi` int(11) NOT NULL,
  `nik` varchar(16) NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `tempat_lahir` varchar(50) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') NOT NULL,
  `agama` enum('Islam','Kristen','Katolik','Hindu','Buddha','Konghucu') NOT NULL,
  `status_perkawinan` enum('Belum Kawin','Kawin','Cerai Hidup','Cerai Mati') DEFAULT 'Belum Kawin',
  `pekerjaan` varchar(100) DEFAULT NULL,
  `pendidikan_terakhir` varchar(50) DEFAULT NULL,
  `kewarganegaraan` varchar(20) DEFAULT 'WNI',
  `golongan_darah` enum('A','B','AB','O','-') DEFAULT '-',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `foto` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `data_pribadi`
--

INSERT INTO `data_pribadi` (`id_pribadi`, `nik`, `nama_lengkap`, `tempat_lahir`, `tanggal_lahir`, `jenis_kelamin`, `agama`, `status_perkawinan`, `pekerjaan`, `pendidikan_terakhir`, `kewarganegaraan`, `golongan_darah`, `created_at`, `updated_at`, `foto`) VALUES
(2, '1234567891009876', '', NULL, '0000-00-00', '', 'Islam', 'Belum Kawin', 'developer', NULL, 'WNI', '-', '2026-01-12 05:58:30', '2026-01-12 05:58:30', '');

-- --------------------------------------------------------

--
-- Table structure for table `ketua_rt_rw`
--

CREATE TABLE `ketua_rt_rw` (
  `id_ketua` int(11) NOT NULL,
  `nik` varchar(16) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `jabatan` enum('Ketua RT','Sekretaris RT','Bendahara RT','Ketua RW','Sekretaris RW','Bendahara RW') NOT NULL,
  `rt` varchar(5) DEFAULT NULL,
  `rw` varchar(5) DEFAULT NULL,
  `alamat` varchar(200) NOT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `periode_mulai` date DEFAULT NULL,
  `periode_selesai` date DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laporan_rekap_data`
--

CREATE TABLE `laporan_rekap_data` (
  `id_laporan` int(11) NOT NULL,
  `periode` varchar(20) NOT NULL,
  `jumlah_warga` int(11) DEFAULT 0,
  `jumlah_kk` int(11) DEFAULT 0,
  `jumlah_pengajuan` int(11) DEFAULT 0,
  `keterangan` text DEFAULT NULL,
  `dibuat_oleh` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengajuan_keluarga`
--

CREATE TABLE `pengajuan_keluarga` (
  `id_pengajuan` int(11) NOT NULL,
  `nik_kepala` varchar(16) NOT NULL,
  `nama_anggota` varchar(100) NOT NULL,
  `nik_anggota` varchar(16) DEFAULT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') NOT NULL,
  `hubungan_keluarga` varchar(30) NOT NULL,
  `agama` varchar(20) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengajuan_keluarga`
--

INSERT INTO `pengajuan_keluarga` (`id_pengajuan`, `nik_kepala`, `nama_anggota`, `nik_anggota`, `tempat_lahir`, `tanggal_lahir`, `jenis_kelamin`, `hubungan_keluarga`, `agama`, `status`, `created_at`) VALUES
(11, '1234567891009876', 'uchiha asep', '1232341525142313', 'tanah longsor', '2000-10-10', 'Laki-laki', 'Saudara', 'Konghucu', 'approved', '2026-01-11 06:31:57'),
(12, '1234567891009876', 'kink tama', '1232341525142315', 'planet vermelion', '2000-02-10', 'Laki-laki', 'Suami', 'Konghucu', 'approved', '2026-01-11 06:33:59');

-- --------------------------------------------------------

--
-- Table structure for table `pengajuan_surat`
--

CREATE TABLE `pengajuan_surat` (
  `id_pengajuan` int(11) NOT NULL,
  `nik` varchar(16) NOT NULL,
  `jenis_surat` enum('surat domisili','surat kelahiran','surat kematian') NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `tanggal_pengajuan` timestamp NOT NULL DEFAULT current_timestamp(),
  `tanggal_proses` timestamp NULL DEFAULT NULL,
  `tanggal_selesai` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_administrasi`
--

CREATE TABLE `riwayat_administrasi` (
  `id_riwayat` int(11) NOT NULL,
  `nik` varchar(16) NOT NULL,
  `jenis_kegiatan` varchar(100) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `tanggal_kegiatan` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `warga`
--

CREATE TABLE `warga` (
  `id_user` int(11) NOT NULL,
  `nik` varchar(16) NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `agama` varchar(100) DEFAULT NULL,
  `jenis_kelamin` varchar(100) DEFAULT NULL,
  `alamat` varchar(200) NOT NULL,
  `rt_rw` varchar(22) NOT NULL,
  `umur` int(11) DEFAULT 0,
  `role` enum('admin','warga') NOT NULL DEFAULT 'warga',
  `status` enum('active','inactive','pending') NOT NULL DEFAULT 'pending',
  `foto_profil` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `warga`
--

INSERT INTO `warga` (`id_user`, `nik`, `username`, `password`, `agama`, `jenis_kelamin`, `alamat`, `rt_rw`, `umur`, `role`, `status`, `foto_profil`, `created_at`, `updated_at`) VALUES
(1, '1234567890123456', 'Admin', '$2y$10$Wxs.R7cWvKQSI37HUq0Q1uYTzTE5IT5wAUktR.7/.UmP1r0Pz.fF2', NULL, NULL, 'Kantor RT/RW', '', 30, 'admin', 'active', 'admin_1768117401.png', '2026-01-09 16:02:20', '2026-01-11 07:43:21'),
(9, '1234567891009876', 'Muhammad Haekal Sakti', '$2y$10$68JpqViqCTx120VwUXGhvOJAItdZUGdSUd1lGHBukqsv.4EzCeGLW', 'Islam', '', 'indonesia', '', 0, 'warga', 'active', NULL, '2026-01-11 06:08:54', '2026-01-12 05:58:30');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `data_keluarga`
--
ALTER TABLE `data_keluarga`
  ADD PRIMARY KEY (`id_keluarga`),
  ADD UNIQUE KEY `uk_keluarga` (`nik_kepala`,`nik_anggota`),
  ADD KEY `idx_kk` (`no_kk`),
  ADD KEY `idx_kepala` (`nik_kepala`),
  ADD KEY `idx_anggota` (`nik_anggota`);

--
-- Indexes for table `data_pribadi`
--
ALTER TABLE `data_pribadi`
  ADD PRIMARY KEY (`id_pribadi`),
  ADD UNIQUE KEY `uk_pribadi_nik` (`nik`);

--
-- Indexes for table `ketua_rt_rw`
--
ALTER TABLE `ketua_rt_rw`
  ADD PRIMARY KEY (`id_ketua`),
  ADD UNIQUE KEY `uk_ketua_nik` (`nik`);

--
-- Indexes for table `laporan_rekap_data`
--
ALTER TABLE `laporan_rekap_data`
  ADD PRIMARY KEY (`id_laporan`),
  ADD KEY `fk_laporan_admin` (`dibuat_oleh`);

--
-- Indexes for table `pengajuan_keluarga`
--
ALTER TABLE `pengajuan_keluarga`
  ADD PRIMARY KEY (`id_pengajuan`);

--
-- Indexes for table `pengajuan_surat`
--
ALTER TABLE `pengajuan_surat`
  ADD PRIMARY KEY (`id_pengajuan`),
  ADD KEY `idx_nik` (`nik`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_jenis` (`jenis_surat`);

--
-- Indexes for table `riwayat_administrasi`
--
ALTER TABLE `riwayat_administrasi`
  ADD PRIMARY KEY (`id_riwayat`),
  ADD KEY `idx_nik` (`nik`);

--
-- Indexes for table `warga`
--
ALTER TABLE `warga`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `uk_warga_nik` (`nik`),
  ADD KEY `idx_role` (`role`),
  ADD KEY `idx_status` (`status`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `data_keluarga`
--
ALTER TABLE `data_keluarga`
  MODIFY `id_keluarga` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `data_pribadi`
--
ALTER TABLE `data_pribadi`
  MODIFY `id_pribadi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `ketua_rt_rw`
--
ALTER TABLE `ketua_rt_rw`
  MODIFY `id_ketua` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `laporan_rekap_data`
--
ALTER TABLE `laporan_rekap_data`
  MODIFY `id_laporan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pengajuan_keluarga`
--
ALTER TABLE `pengajuan_keluarga`
  MODIFY `id_pengajuan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `pengajuan_surat`
--
ALTER TABLE `pengajuan_surat`
  MODIFY `id_pengajuan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `riwayat_administrasi`
--
ALTER TABLE `riwayat_administrasi`
  MODIFY `id_riwayat` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `warga`
--
ALTER TABLE `warga`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `data_keluarga`
--
ALTER TABLE `data_keluarga`
  ADD CONSTRAINT `fk_keluarga_kepala` FOREIGN KEY (`nik_kepala`) REFERENCES `warga` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `data_pribadi`
--
ALTER TABLE `data_pribadi`
  ADD CONSTRAINT `fk_dp_warga` FOREIGN KEY (`nik`) REFERENCES `warga` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ketua_rt_rw`
--
ALTER TABLE `ketua_rt_rw`
  ADD CONSTRAINT `fk_ketua_warga` FOREIGN KEY (`nik`) REFERENCES `warga` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `laporan_rekap_data`
--
ALTER TABLE `laporan_rekap_data`
  ADD CONSTRAINT `fk_laporan_admin` FOREIGN KEY (`dibuat_oleh`) REFERENCES `warga` (`id_user`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `pengajuan_surat`
--
ALTER TABLE `pengajuan_surat`
  ADD CONSTRAINT `fk_pengajuan_warga` FOREIGN KEY (`nik`) REFERENCES `warga` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `riwayat_administrasi`
--
ALTER TABLE `riwayat_administrasi`
  ADD CONSTRAINT `fk_ra_warga` FOREIGN KEY (`nik`) REFERENCES `warga` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
