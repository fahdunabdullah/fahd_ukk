-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 30, 2026 at 04:15 PM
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
-- Database: `fahd_ukk`
--
CREATE DATABASE IF NOT EXISTS `fahd_ukk` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `fahd_ukk`;

-- --------------------------------------------------------

--
-- Table structure for table `buku`
--

DROP TABLE IF EXISTS `buku`;
CREATE TABLE `buku` (
  `id` int(11) NOT NULL,
  `book_id` varchar(50) DEFAULT NULL,
  `judul` varchar(255) NOT NULL,
  `penulis` varchar(100) DEFAULT NULL,
  `penerbit` varchar(100) DEFAULT NULL,
  `tahun_terbit` year(4) DEFAULT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `gambar` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buku`
--

INSERT INTO `buku` (`id`, `book_id`, `judul`, `penulis`, `penerbit`, `tahun_terbit`, `kategori`, `stok`, `gambar`) VALUES
(1, 'BK-0001', 'Laskar Pelangi', 'Andrea Hirata', 'Bentang Pustaka', '2005', 'Novel', 30, 'Laskarpelangi.jpg'),
(2, 'BK-0002', 'Angkasa', 'Tresia', 'Coconut Books', '2021', 'Novel Remaja', 30, 'angkasa.jpg'),
(3, 'BK-0003', 'Berani Tidak Disukai', 'Ichiro Kishimi & Fumitake Koga', 'Gramedia Pustaka Utama', '2019', 'Psikologi', 30, 'beranitidakdisukai.jpg'),
(4, 'BK-0004', 'Bumi Manusia', 'Pramoedya Ananta Toer', 'Hasta Mitra', '1980', 'Novel', 30, 'bumimanusia.jpg'),
(5, 'BK-0005', 'Cantik Itu Luka', 'Eka Kurniawan', 'Jendela', '2002', 'Novel', 30, 'cantikituLuka.jpg'),
(6, 'BK-0006', 'Cinta di Ujung Sajadah', 'Asma Nadia', 'Lingkar Pena Kreativa', '2008', 'Novel Islami', 30, 'cintadiujungsajadah.jpg'),
(7, 'BK-0007', 'Galaksi Kejora', 'Poppi Pertiwi', 'Coconut Books', '2022', 'Novel Remaja', 30, 'galaksikejora.jpg'),
(8, 'BK-0008', 'Hujan', 'Tere Liye', 'Gramedia Pustaka Utama', '2016', 'Novel', 30, 'hujan.jpg'),
(9, 'BK-0009', 'Laut Bercerita', 'Leila S. Chudori', 'Kepustakaan Populer Gramedia', '2017', 'Novel', 30, 'lautbercerita.jpg'),
(10, 'BK-0010', 'Love', 'Ade Aprilia', 'Gramedia Pustaka Utama', '2018', 'Pengembangan Diri', 30, 'love.jpg'),
(11, 'BK-0011', 'Membaca Pikiran Orang', 'Bayu W.A.', 'Psikologi Corner', '2021', 'Psikologi', 30, 'membacapikiranorang.jpg'),
(12, 'BK-0012', 'Mendaki Tangga yang Salah', 'Eric Barker', 'Gramedia Pustaka Utama', '2019', 'Pengembangan Diri', 30, 'mendakitanggayangsalah.jpg'),
(13, 'BK-0013', 'Milea', 'Pidi Baiq', 'Pastel Books', '2016', 'Novel', 30, 'milea.jpg'),
(14, 'BK-0014', 'Perahu Kertas', 'Dee Lestari', 'Bentang Pustaka', '2009', 'Novel', 30, 'perahukertas.jpg'),
(15, 'BK-0015', 'Pulang Pergi', 'Tere Liye', 'Sabak Grip', '2021', 'Novel', 30, 'pulangpergi.jpg'),
(16, 'BK-0016', 'Sang Pemimpi', 'Andrea Hirata', 'Bentang Pustaka', '2006', 'Novel', 30, 'sangpemimpi.jpg'),
(17, 'BK-0017', 'Sebuah Seni untuk Bersikap Bodo Amat', 'Mark Manson', 'Grasindo', '2018', 'Pengembangan Diri', 30, 'sebuahseniuntukbersikapbodoamat.jpg'),
(18, 'BK-0018', 'Senja', 'Boy Candra', 'Media Kita', '2015', 'Kumpulan Cerita', 30, 'senja.jpg'),
(19, 'BK-0019', 'Smesh', 'Nonier', 'Gramedia Pustaka Utama', '2011', 'Novel Remaja', 30, 'smesh.jpg'),
(20, 'BK-0020', 'Sumur', 'Eka Kurniawan', 'Gramedia Pustaka Utama', '2021', 'Novelet', 30, 'sumur.jpg'),
(21, 'BK-0021', 'Teluk Alaska', 'Eka Aryani', 'Coconut Books', '2019', 'Novel Remaja', 30, 'telukalaska.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `peminjaman_buku`
--

DROP TABLE IF EXISTS `peminjaman_buku`;
CREATE TABLE `peminjaman_buku` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `tanggal_pinjam` date NOT NULL,
  `tanggal_kembali` date NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `denda` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `peminjaman_buku`
--

INSERT INTO `peminjaman_buku` (`id`, `user_id`, `book_id`, `tanggal_pinjam`, `tanggal_kembali`, `status`, `denda`) VALUES
(1, 1, 15, '2026-11-30', '2026-11-30', 1, 0.00),
(2, 1, 2, '2026-11-30', '2026-11-30', 1, 0.00),
(3, 1, 7, '2026-11-30', '2026-11-30', 1, 0.00),
(4, 1, 2, '2026-11-30', '2026-11-30', 1, 0.00),
(5, 1, 3, '2026-11-30', '2026-11-30', 1, 0.00),
(6, 1, 9, '2026-11-30', '2026-11-30', 1, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `ulasan`
--

DROP TABLE IF EXISTS `ulasan`;
CREATE TABLE `ulasan` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `rating` tinyint(4) NOT NULL,
  `komentar` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ulasan`
--

INSERT INTO `ulasan` (`id`, `user_id`, `book_id`, `rating`, `komentar`, `created_at`) VALUES
(1, 1, 2, 100, 'keren', '2026-11-30 14:38:29');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `nama`, `email`, `password`, `role`) VALUES
(1, 'fahdun', 'fahdfauzy@gmail.com', '$2y$10$4QmMf.kL3DVbhDVW6zViy.PI4axQtXX/G3SMKa/UqNzBDQtdZdIIW', 'admin'),
(2, 'Admin', 'admin@perpustakaan.com', '$2y$10$gALxmYdu6Fu09cQCOK74sOWt1jr9Zz.D81Nby1mkYxNe7jzBtFHPW', 'admin'),
(3, 'Petugas', 'petugas@perpustakaan.com', '$2y$10$lYcgSc10zdyZvxcJL/QNYOclbHcIJ98ZGA7kjYJatRhI.X1F5XTfK', 'petugas');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `book_id` (`book_id`);

--
-- Indexes for table `peminjaman_buku`
--
ALTER TABLE `peminjaman_buku`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ulasan`
--
ALTER TABLE `ulasan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `buku`
--
ALTER TABLE `buku`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `peminjaman_buku`
--
ALTER TABLE `peminjaman_buku`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `ulasan`
--
ALTER TABLE `ulasan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
