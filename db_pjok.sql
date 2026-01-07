-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 01 Jan 2026 pada 10.01
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_pjok`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `admin`
--

CREATE TABLE `admin` (
  `user_id` char(36) NOT NULL,
  `nama` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `admin`
--

INSERT INTO `admin` (`user_id`, `nama`) VALUES
('user1', 'admin utama');

-- --------------------------------------------------------

--
-- Struktur dari tabel `guru`
--

CREATE TABLE `guru` (
  `user_id` char(36) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `nip` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `guru`
--

INSERT INTO `guru` (`user_id`, `nama`, `nip`) VALUES
('user2', 'Sophian Andhika Sardi, S.pd', 'G1234');

-- --------------------------------------------------------

--
-- Struktur dari tabel `hasil_tes`
--

CREATE TABLE `hasil_tes` (
  `id` char(36) NOT NULL,
  `nilai` float NOT NULL,
  `skor_imt` float NOT NULL,
  `catatan` text DEFAULT NULL,
  `siswa_id` char(36) NOT NULL,
  `tes_id` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `hasil_tes`
--

INSERT INTO `hasil_tes` (`id`, `nilai`, `skor_imt`, `catatan`, `siswa_id`, `tes_id`) VALUES
('hasil1', 90, 20, 'sangat baik stamina bagus', 'user3', 'T123'),
('hasil2', 95, 25, 'sangat baik stamina bagus', 'user4', 'T123'),
('hasil3', 85, 15, 'baik stamina lumayan', 'user5', 'T234'),
('hasil4', 80, 15, 'baik stamina lumayan', 'user6', 'T234'),
('hasil5', 75, 10, 'cukup stamina cukup bagus', 'user7', 'T345'),
('hasil6', 70, 10, 'cukup stamina cukup bagus', 'user8', 'T345');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kelas`
--

CREATE TABLE `kelas` (
  `id` char(36) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `kode` varchar(50) NOT NULL,
  `guru_id` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kelas`
--

INSERT INTO `kelas` (`id`, `nama`, `kode`, `guru_id`) VALUES
('kelas A', 'kelas kebugaran A', 'KBA', 'user2'),
('kelas B', 'kelas kebugaran B', 'KBB', 'user2'),
('kelas C', 'kelas kebugaran C', 'KBC', 'user2');

-- --------------------------------------------------------

--
-- Struktur dari tabel `materi`
--

CREATE TABLE `materi` (
  `id` char(36) NOT NULL,
  `judul` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `file_url` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `kelas_id` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `materi`
--

INSERT INTO `materi` (`id`, `judul`, `deskripsi`, `file_url`, `created_at`, `kelas_id`) VALUES
('m123', 'Pengenalan Kebugaran Jasmani', 'Materi dasar tentang kebugaran jasmani', 'file/materi1.pdf', '2025-11-02 20:53:00', 'kelas A'),
('m234', 'Latihan Kardiovaskular', 'Latihan untuk menjaga daya tahan tubuh', 'file/materi2.pdf', '2025-11-02 20:53:00', 'kelas B'),
('m345', 'Mengembangkan Potensi', 'Membantu pertumbuhan dan perkembangan jasmani, rohani, dan sosial', 'file/materi3.pdf', '2025-11-02 20:53:00', 'kelas C');

-- --------------------------------------------------------

--
-- Struktur dari tabel `siswa`
--

CREATE TABLE `siswa` (
  `user_id` char(36) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `nis` varchar(50) NOT NULL,
  `nisn` varchar(50) NOT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') NOT NULL,
  `kelas_id` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `siswa`
--

INSERT INTO `siswa` (`user_id`, `nama`, `nis`, `nisn`, `jenis_kelamin`, `kelas_id`) VALUES
('user3', 'Nada', 's123', '9876', 'Perempuan', 'kelas A'),
('user4', 'Zahra', 's234', '8765', 'Perempuan', 'kelas A'),
('user5', 'Nizar', 's345', '7654', 'Laki-laki', 'kelas B'),
('user6', 'Daffa', 's456', '6543', 'Laki-laki', 'kelas B'),
('user7', 'Zakwan', 's567', '5432', 'Laki-laki', 'kelas C'),
('user8', 'Anita', 's678', '4321', 'Perempuan', 'kelas C');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tes_kebugaran`
--

CREATE TABLE `tes_kebugaran` (
  `id` char(36) NOT NULL,
  `jenis` varchar(100) NOT NULL,
  `tanggal` date NOT NULL,
  `parameter` text DEFAULT NULL,
  `kelas_id` char(36) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tes_kebugaran`
--

INSERT INTO `tes_kebugaran` (`id`, `jenis`, `tanggal`, `parameter`, `kelas_id`) VALUES
('T123', 'Lari 12 Menit', '2025-10-05', 'Jarak tempuh 12 menit', 'kelas A'),
('T234', 'Push UP', '2025-10-05', 'Jumlash push up dalam 1 menit', 'kelas B'),
('T345', 'Sit UP', '2025-10-05', 'Jumlah sit up dalam 1 menit', 'kelas C');

-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `id` char(36) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(100) NOT NULL,
  `role` enum('admin','guru','siswa') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `user`
--

INSERT INTO `user` (`id`, `email`, `password_hash`, `role`) VALUES
('user1', 'admin1@gmail.com', 'admin123', 'admin'),
('user2', 'guru@gmail.com', 'guru123', 'guru'),
('user3', 'siswa1@gmail.com', 'siswa123', 'siswa'),
('user4', 'siswa2@gmail.com', 'siswa234', 'siswa'),
('user5', 'siswa3@gmail.com', 'siswa345', 'siswa'),
('user6', 'siswa4@gmail.com', 'siswa456', 'siswa'),
('user7', 'siswa5@gmail.com', 'siswa567', 'siswa'),
('user8', 'siswa6@gmail.com', 'siswa678', 'siswa');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`user_id`);

--
-- Indeks untuk tabel `guru`
--
ALTER TABLE `guru`
  ADD PRIMARY KEY (`user_id`);

--
-- Indeks untuk tabel `hasil_tes`
--
ALTER TABLE `hasil_tes`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `materi`
--
ALTER TABLE `materi`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`user_id`);

--
-- Indeks untuk tabel `tes_kebugaran`
--
ALTER TABLE `tes_kebugaran`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
