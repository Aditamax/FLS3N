-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 21, 2025 at 11:17 AM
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
-- Database: `c2fls3n`
--

-- --------------------------------------------------------

--
-- Table structure for table `cabang_lomba`
--

CREATE TABLE `cabang_lomba` (
  `ID` int(11) NOT NULL,
  `Bidang_Lomba` enum('Baca Puisi','Gitar Solo','Monolog','Tari Kreasi','Vocal Solo Putra','Vocal Solo Putri','Jurnalistik','Desain Poster','Fotografi','Film Pendek','Kriya','Komik Digital','Cipta Lagu','Cipta Puisi','Cerpen','Musik Tradisional') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cabang_lomba`
--

INSERT INTO `cabang_lomba` (`ID`, `Bidang_Lomba`) VALUES
(1, 'Baca Puisi'),
(2, 'Gitar Solo'),
(3, 'Monolog'),
(4, 'Tari Kreasi'),
(5, 'Vocal Solo Putra'),
(6, 'Vocal Solo Putri'),
(7, 'Jurnalistik'),
(8, 'Musik Tradisional'),
(9, 'Desain Poster'),
(10, 'Fotografi'),
(11, 'Film Pendek'),
(12, 'Kriya'),
(13, 'Komik Digital'),
(14, 'Cipta Lagu'),
(15, 'Cipta Puisi'),
(16, 'Cerpen');

-- --------------------------------------------------------

--
-- Table structure for table `domisilikabupaten`
--

CREATE TABLE `domisilikabupaten` (
  `NISN` varchar(20) NOT NULL,
  `Nama_Peserta` varchar(100) NOT NULL,
  `Nama_Sekolah` varchar(150) NOT NULL,
  `NPSN` varchar(20) DEFAULT NULL,
  `TTL` varchar(100) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Jenis_Kelamin` enum('Laki-laki','Perempuan') NOT NULL,
  `Foto_Peserta` varchar(255) NOT NULL,
  `Karya` varchar(255) NOT NULL,
  `ID_Cabang_Lomba` int(11) DEFAULT NULL,
  `Tanggal_Daftar` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `domisilikabupaten`
--

INSERT INTO `domisilikabupaten` (`NISN`, `Nama_Peserta`, `Nama_Sekolah`, `NPSN`, `TTL`, `Email`, `Jenis_Kelamin`, `Foto_Peserta`, `Karya`, `ID_Cabang_Lomba`, `Tanggal_Daftar`) VALUES
('0082234289', 'GIANNENDRA BHANUATHA', 'SMAN 2 UNGARAN', '20320241', 'KAB SEMARANG, 6 AGUSTUS 2008', 'bhanu.atha06@gmail.com', 'Laki-laki', 'https://drive.google.com/drive/folders/1kf4WVGH8r0YrICMyK_PJmqH0PNwz2X0i', 'https://drive.google.com/drive/folders/1DLUtOv1s7b74_mv0phVfc-X7SB0Kp2lS', 6, '2025-05-19 04:09:46'),
('0083940972', 'KHALISA FARAH FIRDAUZI', 'SMA N 2 UNGARAN ', '20320241', 'SEMARANG, 31 MEI 2008', 'firdauzi3105@gmail.com', 'Perempuan', 'https://drive.google.com/drive/folders/1kf4WVGH8r0YrICMyK_PJmqH0PNwz2X0i', 'https://drive.google.com/drive/folders/1DLUtOv1s7b74_mv0phVfc-X7SB0Kp2lS', 11, '2025-05-19 04:09:43'),
('0084033006', 'ANNISA AURELLA JATI', 'SMAN 1 BERGAS', '20320386', 'KENDAL, 4 DESEMBER 2008', 'annisaatmozvier@gmail.com', 'Perempuan', 'https://drive.google.com/file/d/1CkmPIkY9TxbSNPxctxKuJVZw4lHQ8pjE/view?usp=drivesdk', 'https://youtu.be/OJVO1CA6RBY', 1, '2025-05-20 07:13:43'),
('0091193684', 'RIGEL ANNAFI SUTRIYONO', 'SMA NEGERI 2 UNGARAN', '20320241', 'SEMARANG 21 JANUARI 2009', 'rigelannafi1@gmail.com', 'Laki-laki', 'https://drive.google.com/drive/folders/1kf4WVGH8r0YrICMyK_PJmqH0PNwz2X0i', 'https://drive.google.com/drive/folders/1DLUtOv1s7b74_mv0phVfc-X7SB0Kp2lS', 11, '2025-05-19 04:09:50'),
('1234567890', 'VERA AZZAHRA KHOIRIYAH', 'SMK KAPAL', '20320243', 'SEMARANG, 20 JANUARI 2003', 'Aditamax@gmail.com', 'Perempuan', 'https://youtu.be/Rh8JIgRE3F4?si=QA_wogePbsSdl0Uu', 'https://youtu.be/Rh8JIgRE3F4?si=QA_wogePbsSdl0Uu', 3, '2025-05-20 11:44:25'),
('3078695668', 'EKA RAHMANDANI', 'SMA NEGERI 1 BERGAS', '20320386', 'SEMARANG, 28 SEPTEMBER 2007', 'ekarahmandani94@gmail.com', 'Perempuan', 'https://drive.google.com/file/d/1RWCNO1oTaAJQkDwF5wBAe7dyz2IqpLOk/view?usp=drivesdk', 'https://youtu.be/rQ3i1z37FCA?si=AqKciZBWa1UgvjVr', 1, '2025-05-20 07:14:28');

-- --------------------------------------------------------

--
-- Table structure for table `domisilikota`
--

CREATE TABLE `domisilikota` (
  `NISN` varchar(20) NOT NULL,
  `Nama_Peserta` varchar(100) NOT NULL,
  `Nama_Sekolah` varchar(150) NOT NULL,
  `NPSN` varchar(20) DEFAULT NULL,
  `TTL` varchar(100) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Jenis_Kelamin` enum('Laki-laki','Perempuan') NOT NULL,
  `Foto_Peserta` varchar(255) NOT NULL,
  `Karya` varchar(255) NOT NULL,
  `ID_Cabang_Lomba` int(11) DEFAULT NULL,
  `Tanggal_Daftar` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `domisilikota`
--

INSERT INTO `domisilikota` (`NISN`, `Nama_Peserta`, `Nama_Sekolah`, `NPSN`, `TTL`, `Email`, `Jenis_Kelamin`, `Foto_Peserta`, `Karya`, `ID_Cabang_Lomba`, `Tanggal_Daftar`) VALUES
('0078234640', 'AYESHA HUMAYRA NOER SHIDIK', 'SMA ISLAM HIDAYATULLAH', '20328920', 'SEMARANG, 19 NOVEMBER 2007', 'puji@smaislamhidayatullah.sch.id', 'Perempuan', 'https://drive.google.com/file/d/1ZImMYmd7ZIfGnczwq_Y-q3vdykBwN5TR/view?usp=share_link', 'https://drive.google.com/file/d/1MjxeMiaRSFLCdkoQwuh_-X8JgazdU-WO/view?usp=share_link', 8, '2025-05-20 06:00:39'),
('0079173202', 'ZIDNY NAFISA PUTRI', 'SMA AL USWAH SEMARANG', '20331896', 'KENDAL, 10 NOVEMBER 2007', 'nitanita1003@gmail.com', 'Perempuan', 'https://drive.google.com/file/d/1_tc_nSpNBg4n-55ObT90NfAV_XmpmSXZ/view?usp=drive_link', 'https://drive.google.com/file/d/1FaRtKpKomar9r_kvn3yhAopyb_jC-03K/view?usp=sharing', 6, '2025-05-20 05:20:50'),
('0081052844', 'AZZIZAH RANIA SAFA', 'SMA ISLAM HIDAYATULLAH', '20328920', 'SEMARANG, 18 NOVEMBER 2008', 'puji@smaislamhidayatullah.sch.id', 'Perempuan', 'https://drive.google.com/file/d/1bAxGy3boWY5ybHOd4aSVEAeJ8n7aFcZU/view?usp=share_link', 'https://drive.google.com/file/d/1SDdZ81ik4LnGpqYm_ONrsVxoRWHU7RGf/view?usp=share_link', 16, '2025-05-20 06:14:09'),
('0082292966', 'RAIHANA ANDREA', 'SMA ISLAM HIDAYATULLAH', '20328920', 'JEMBER, 29 NOVEMBER 2008', 'puji@smaislamhidayatullah.sch.id', 'Perempuan', 'https://drive.google.com/file/d/1rQ88r6PFSNHhCbsyR-quNoRfPbsdG0Xi/view?usp=share_link', 'https://drive.google.com/file/d/1kPcFCWtAbUtNnz46bTAPrZqOmiNGa3a9/view?usp=share_link', 16, '2025-05-20 06:20:44'),
('0082324666', 'NEHRO ODANG', 'SMA PL DON BOSKO', '20331899', 'SEMARANG, 20 JULI 2008', 'odangnehro@gmail.com', 'Laki-laki', 'https://drive.google.com/drive/folders/1e1bLNJ0XI7WZ7yGSDxx8TCqGGWvpGaKf', 'https://drive.google.com/drive/folders/1OWGDJf_lqnnMmqqgKoTkOQ_is0bHZA5r', 5, '2025-05-20 07:11:43'),
('0083306826', 'SAIDAH KAILA HAZINAH', 'SMA ISLAM HIDAYATULLAH', '20328920', 'SEMARANG, 6 JANUARI 2008', 'puji@smaislamhidayatullah.sch.id', 'Perempuan', 'https://drive.google.com/file/d/1dP4hRK01pa53yLtgk7ISw7kH5rzHtWXN/view?usp=share_link', 'https://youtu.be/xVZ9EUCloJg?si=Rgyl_QdWW3vhRSqv', 3, '2025-05-20 04:50:02'),
('0089092231', 'ASYIFA ULJANAH ', 'SMA N 1 SEMARANG ', '20328867', 'SEMARANG, 12 JANUARI 2008', 'ssifa2894@gmail.com', 'Perempuan', 'https://drive.google.com/file/d/15o8IowBKh-ZN6Q1NWOgD4nQo-cn2UY_u/view?usp=drivesdk', 'https://drive.google.com/file/d/15tW6t9b68XmBxFUsrCaCy7UfBaKL_-EI/view?usp=drivesdk', 8, '2025-05-20 05:55:16'),
('0091229905', 'KHARISMA RAMADHANI', 'SMA ISLAM HIDAYATULLAH', '20328920', 'KAB. SEMARANG, 9 SEPTEMBER 2009', 'puji@smaislamhidayatullah.sch.id', 'Perempuan', 'https://drive.google.com/file/d/1aNqyfq2G_Sl1efBQIIdZ_6xn8sDz_l4t/view?usp=share_link', 'https://drive.google.com/file/d/11Zmy3G5uduZceiEnqu-mH9aePjF1UZru/view?usp=share_link', 6, '2025-05-20 05:53:09'),
('0096815239', 'DAVINA AIRA CALLYSTA DARMAWAN', 'SMA ISLAM HIDAYATULLAH', '20328920', 'KOTA SEMARANG, 2 OKTOBER 2009', 'puji@smaislamhidayatullah.sch.id', 'Perempuan', 'https://drive.google.com/file/d/1trnBfVEdkK4URc0CRwWJqga9WJJ4VOWc/view?usp=share_link', 'https://youtu.be/9Djb6QSI5E4?si=l1fB21tIzjxUT4sy', 1, '2025-05-20 06:52:59'),
('1234567890', 'ASU', 'SMA NEGERI 1 AMBATUKAM', '123456789', 'JAKARTA, 2 DESEMBER 2007', 'mekimekihitam@gmail.com', 'Laki-laki', 'https://www.google.com/search?sca_esv=75dd18850f6fd0ba&rlz=1C1GCEU_enID1161ID1161&sxsrf=AHTn8zoekr2Mk34xh9Jhjb-zsNrYgbdV2w:1747244618898&q=asu&udm=2&fbs=ABzOT_D36pPhs-0ny74dAQBfx8ukaFLmycjHv0mmyKSKQL-s7ckpWL0Oj6GVUzRBozqM6eN2aLBptyQW2Cnj5GgUhPpVjopp_7kAv0', 'https://www.google.com/search?sca_esv=75dd18850f6fd0ba&rlz=1C1GCEU_enID1161ID1161&sxsrf=AHTn8zoekr2Mk34xh9Jhjb-zsNrYgbdV2w:1747244618898&q=asu&udm=2&fbs=ABzOT_D36pPhs-0ny74dAQBfx8ukaFLmycjHv0mmyKSKQL-s7ckpWL0Oj6GVUzRBozqM6eN2aLBptyQW2Cnj5GgUhPpVjopp_7kAv0', 1, '2025-05-20 14:07:38');

-- --------------------------------------------------------

--
-- Table structure for table `hasil_penilaian`
--

CREATE TABLE `hasil_penilaian` (
  `id` int(11) NOT NULL,
  `id_cabang_lomba` int(11) NOT NULL,
  `nisn_peserta` varchar(20) NOT NULL,
  `domisili` enum('kota','kabupaten') NOT NULL,
  `nilai_akhir` decimal(5,2) NOT NULL,
  `jumlah_juri` int(11) NOT NULL,
  `peringkat` int(11) DEFAULT NULL,
  `tanggal_finalisasi` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penilaian`
--

CREATE TABLE `penilaian` (
  `id` int(11) NOT NULL,
  `id_juri` int(11) NOT NULL,
  `id_cabang_lomba` int(11) NOT NULL,
  `nisn_peserta` varchar(20) NOT NULL,
  `domisili` enum('kota','kabupaten') NOT NULL,
  `nilai_total` decimal(5,2) NOT NULL,
  `catatan` text DEFAULT NULL,
  `tanggal` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penilaian`
--

INSERT INTO `penilaian` (`id`, `id_juri`, `id_cabang_lomba`, `nisn_peserta`, `domisili`, `nilai_total`, `catatan`, `tanggal`) VALUES
(1, 14, 3, '1234567890', 'kabupaten', 70.00, '', '2025-05-20 19:09:32'),
(2, 15, 3, '1234567890', 'kabupaten', 80.60, '', '2025-05-20 19:22:01'),
(3, 17, 11, '0082234289', 'kabupaten', 77.20, '', '2025-05-21 14:54:57'),
(4, 17, 11, '0083940972', 'kabupaten', 73.90, '', '2025-05-21 14:55:05'),
(5, 17, 11, '0091193684', 'kabupaten', 77.20, '', '2025-05-21 14:55:11'),
(6, 18, 11, '0082234289', 'kabupaten', 63.70, '', '2025-05-21 14:56:48'),
(7, 18, 11, '0083940972', 'kabupaten', 59.00, '', '2025-05-21 14:56:57'),
(8, 18, 11, '0091193684', 'kabupaten', 41.40, '', '2025-05-21 14:57:07'),
(9, 19, 6, '0091229905', 'kota', 100.00, '', '2025-05-21 15:05:44'),
(10, 19, 6, '0079173202', 'kota', 50.00, '', '2025-05-21 15:06:12'),
(11, 20, 6, '0091229905', 'kota', 10.00, '', '2025-05-21 15:08:08'),
(12, 20, 6, '0079173202', 'kota', 100.00, '', '2025-05-21 15:08:30'),
(13, 20, 6, '0082234289', 'kabupaten', 85.00, '', '2025-05-21 16:06:00');

-- --------------------------------------------------------

--
-- Table structure for table `penilaian_detail`
--

CREATE TABLE `penilaian_detail` (
  `id` int(11) NOT NULL,
  `id_penilaian` int(11) NOT NULL,
  `aspek` varchar(100) NOT NULL,
  `nilai` decimal(5,2) NOT NULL,
  `bobot` decimal(5,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penilaian_detail`
--

INSERT INTO `penilaian_detail` (`id`, `id_penilaian`, `aspek`, `nilai`, `bobot`) VALUES
(1, 1, 'Naskah monolog', 70.00, 20.00),
(2, 1, 'Karakter peran', 70.00, 50.00),
(3, 1, 'Artistic', 70.00, 10.00),
(4, 1, 'Musik', 70.00, 10.00),
(5, 1, 'Video', 70.00, 10.00),
(6, 2, 'Naskah monolog', 90.00, 20.00),
(7, 2, 'Karakter peran', 75.00, 50.00),
(8, 2, 'Artistic', 100.00, 10.00),
(9, 2, 'Musik', 53.00, 10.00),
(10, 2, 'Video', 98.00, 10.00),
(11, 3, 'Keseuaian dengan tema', 70.00, 30.00),
(12, 3, 'Kreativitas', 88.00, 40.00),
(13, 3, 'Keindahan/estetika karya', 70.00, 30.00),
(14, 4, 'Keseuaian dengan tema', 70.00, 30.00),
(15, 4, 'Kreativitas', 70.00, 40.00),
(16, 4, 'Keindahan/estetika karya', 83.00, 30.00),
(17, 5, 'Keseuaian dengan tema', 70.00, 30.00),
(18, 5, 'Kreativitas', 88.00, 40.00),
(19, 5, 'Keindahan/estetika karya', 70.00, 30.00),
(20, 6, 'Keseuaian dengan tema', 93.00, 30.00),
(21, 6, 'Kreativitas', 70.00, 40.00),
(22, 6, 'Keindahan/estetika karya', 26.00, 30.00),
(23, 7, 'Keseuaian dengan tema', 70.00, 30.00),
(24, 7, 'Kreativitas', 80.00, 40.00),
(25, 7, 'Keindahan/estetika karya', 20.00, 30.00),
(26, 8, 'Keseuaian dengan tema', 92.00, 30.00),
(27, 8, 'Kreativitas', 15.00, 40.00),
(28, 8, 'Keindahan/estetika karya', 26.00, 30.00),
(29, 9, 'Materi Suara', 100.00, 20.00),
(30, 9, 'Teknik Vokal', 100.00, 30.00),
(31, 9, 'Penghayatan', 100.00, 40.00),
(32, 9, 'Penampilan', 100.00, 10.00),
(33, 10, 'Materi Suara', 50.00, 20.00),
(34, 10, 'Teknik Vokal', 50.00, 30.00),
(35, 10, 'Penghayatan', 50.00, 40.00),
(36, 10, 'Penampilan', 50.00, 10.00),
(37, 11, 'Materi Suara', 10.00, 20.00),
(38, 11, 'Teknik Vokal', 10.00, 30.00),
(39, 11, 'Penghayatan', 10.00, 40.00),
(40, 11, 'Penampilan', 10.00, 10.00),
(41, 12, 'Materi Suara', 100.00, 20.00),
(42, 12, 'Teknik Vokal', 100.00, 30.00),
(43, 12, 'Penghayatan', 100.00, 40.00),
(44, 12, 'Penampilan', 100.00, 10.00),
(45, 13, 'Materi Suara', 100.00, 20.00),
(46, 13, 'Teknik Vokal', 100.00, 30.00),
(47, 13, 'Penghayatan', 70.00, 40.00),
(48, 13, 'Penampilan', 70.00, 10.00);

-- --------------------------------------------------------

--
-- Table structure for table `peserta_terdaftar`
--

CREATE TABLE `peserta_terdaftar` (
  `id` int(11) NOT NULL,
  `Nama_Peserta` varchar(255) NOT NULL,
  `domisili` enum('kabupaten','kota') NOT NULL,
  `NPSN` varchar(20) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `peserta_terdaftar`
--

INSERT INTO `peserta_terdaftar` (`id`, `Nama_Peserta`, `domisili`, `NPSN`, `created_at`, `updated_at`) VALUES
(2701, 'ASU', 'kota', '123456789', '2025-05-20 14:06:20', '2025-05-20 14:06:20');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `setting_name` varchar(100) NOT NULL,
  `setting_value` text NOT NULL,
  `description` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`setting_name`, `setting_value`, `description`, `updated_at`) VALUES
('show_results', '1', 'Controls visibility of competition results (0 = hidden, 1 = visible)', '2025-05-21 08:01:15');

-- --------------------------------------------------------

--
-- Table structure for table `status_lomba`
--

CREATE TABLE `status_lomba` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `status` enum('open','closed') NOT NULL DEFAULT 'open',
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `status_lomba`
--

INSERT INTO `status_lomba` (`id`, `name`, `status`, `updated_at`, `updated_by`) VALUES
(1, 'kota_semarang', 'open', '2025-05-16 08:03:44', 1),
(2, 'kabupaten_semarang', 'open', '2025-05-16 08:03:43', 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','juri') NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `id_cabang_lomba` int(11) DEFAULT NULL,
  `domisili` enum('kota','kabupaten') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `nama_lengkap`, `email`, `id_cabang_lomba`, `domisili`, `created_at`) VALUES
(1, 'UNISBANK', '$2y$10$4oYbj5qAf4zkpaKMfew7zOIl9.EYMaun5QNECA2ReW496BoJfbf9u', 'admin', 'Administrator', 'admin@example.com', NULL, NULL, '2025-03-08 09:23:53'),
(12, 'EKA123', '$2y$10$YjTJsTAH5y09ijLv9PilkuuAxKZF23oetyXRBraC/7bxiVVXDnpmG', 'juri', 'eka', 'eka@edu.com', 2, 'kabupaten', '2025-05-19 02:53:33'),
(13, 'AHMAD123', '$2y$10$hLqLEpiepYznxn13w1UMpuyfvz.nwfDOzaPgjqYpIXW.LyVl46.oS', 'juri', 'ahmad', 'ahmad@edu.ac.id', 2, 'kabupaten', '2025-05-19 03:15:16'),
(14, 'JURI', '$2y$10$Isp19G4flqJT/yUbhClPWONTm9y25Tm0q1KOzbpSNKu8bNlCXRbWe', 'juri', 'adit', 'adit@gmail.com', 3, 'kota', '2025-05-19 12:13:48'),
(15, 'JURIFAIK', '$2y$10$o5qZp5gxlY3YRjC/4306wu6/gcL4nHsbNqEjnmhYIo.6YzDIgNazS', 'juri', 'faikhama', 'faikhama@gmail.com', 3, 'kota', '2025-05-20 12:13:06'),
(16, 'ASUK', '$2y$10$0rG2ghlg2x2hEXWFQWY6qeyqdZPKWboasyZI4MaiFDARiLnIPtmE.', 'juri', 'asu', 'mekimekihitam@gmail.com', 1, NULL, '2025-05-20 14:11:21'),
(17, 'KONTOL', '$2y$10$8ek7HI7/9oKB.kb2uB4Hp.HKgq/2jE0NcyG5PSQzKuCxM3Lcv5b0C', 'juri', 'kontol', 'yatimkirix@gmail.com', 11, NULL, '2025-05-21 07:54:16'),
(18, 'HERSA', '$2y$10$GFv/22N0OdqUqZKp0lVo6Oxu3R/NVwQpWERq2rX/sSc8ezpvNuv4q', 'juri', 'hersa', 'hersa@gmail.com', 11, NULL, '2025-05-21 07:56:05'),
(19, 'DESI', '$2y$10$fPoS5lbgNpbULXqkQCIfx.vG9mggjVlfClRMpjo3pelqSMRSbl8gS', 'juri', 'desi', 'desi@idiot.com', 6, NULL, '2025-05-21 08:05:07'),
(20, 'LALA', '$2y$10$oEwG51Y/PxexclRAUZp4WeKK7hn8RxSrI4hTzdktGczyHs76XvU5m', 'juri', 'lala', 'lala@gmail.com', 6, NULL, '2025-05-21 08:07:22');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cabang_lomba`
--
ALTER TABLE `cabang_lomba`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `domisilikabupaten`
--
ALTER TABLE `domisilikabupaten`
  ADD PRIMARY KEY (`NISN`),
  ADD KEY `ID_Cabang_Lomba` (`ID_Cabang_Lomba`);

--
-- Indexes for table `domisilikota`
--
ALTER TABLE `domisilikota`
  ADD PRIMARY KEY (`NISN`),
  ADD KEY `ID_Cabang_Lomba` (`ID_Cabang_Lomba`);

--
-- Indexes for table `hasil_penilaian`
--
ALTER TABLE `hasil_penilaian`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_peserta` (`id_cabang_lomba`,`nisn_peserta`,`domisili`),
  ADD KEY `id_cabang_lomba` (`id_cabang_lomba`),
  ADD KEY `nisn_peserta` (`nisn_peserta`),
  ADD KEY `domisili` (`domisili`);

--
-- Indexes for table `penilaian`
--
ALTER TABLE `penilaian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_juri` (`id_juri`),
  ADD KEY `id_cabang_lomba` (`id_cabang_lomba`),
  ADD KEY `nisn_peserta` (`nisn_peserta`),
  ADD KEY `domisili` (`domisili`);

--
-- Indexes for table `penilaian_detail`
--
ALTER TABLE `penilaian_detail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_penilaian` (`id_penilaian`);

--
-- Indexes for table `peserta_terdaftar`
--
ALTER TABLE `peserta_terdaftar`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_nama_npsn` (`Nama_Peserta`,`NPSN`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`setting_name`);

--
-- Indexes for table `status_lomba`
--
ALTER TABLE `status_lomba`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `id_cabang_lomba` (`id_cabang_lomba`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cabang_lomba`
--
ALTER TABLE `cabang_lomba`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `hasil_penilaian`
--
ALTER TABLE `hasil_penilaian`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penilaian`
--
ALTER TABLE `penilaian`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `penilaian_detail`
--
ALTER TABLE `penilaian_detail`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `peserta_terdaftar`
--
ALTER TABLE `peserta_terdaftar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2702;

--
-- AUTO_INCREMENT for table `status_lomba`
--
ALTER TABLE `status_lomba`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `domisilikabupaten`
--
ALTER TABLE `domisilikabupaten`
  ADD CONSTRAINT `domisilikabupaten_ibfk_1` FOREIGN KEY (`ID_Cabang_Lomba`) REFERENCES `cabang_lomba` (`ID`);

--
-- Constraints for table `domisilikota`
--
ALTER TABLE `domisilikota`
  ADD CONSTRAINT `domisilikota_ibfk_1` FOREIGN KEY (`ID_Cabang_Lomba`) REFERENCES `cabang_lomba` (`ID`);

--
-- Constraints for table `hasil_penilaian`
--
ALTER TABLE `hasil_penilaian`
  ADD CONSTRAINT `hasil_cabang_lomba` FOREIGN KEY (`id_cabang_lomba`) REFERENCES `cabang_lomba` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `penilaian`
--
ALTER TABLE `penilaian`
  ADD CONSTRAINT `penilaian_cabang_lomba` FOREIGN KEY (`id_cabang_lomba`) REFERENCES `cabang_lomba` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `penilaian_detail`
--
ALTER TABLE `penilaian_detail`
  ADD CONSTRAINT `penilaian_detail_penilaian` FOREIGN KEY (`id_penilaian`) REFERENCES `penilaian` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`id_cabang_lomba`) REFERENCES `cabang_lomba` (`ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
