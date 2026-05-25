-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 23 Bulan Mei 2026 pada 12.46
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
-- Database: `bantumogok`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `bantuan`
--

CREATE TABLE `bantuan` (
  `id_bantuan` int(11) NOT NULL,
  `id_pelanggan` int(11) NOT NULL,
  `alamat` text DEFAULT NULL,
  `id_montir` int(11) DEFAULT NULL,
  `jenis_kendaraan` varchar(50) DEFAULT NULL,
  `tipe_kendaraan` varchar(50) DEFAULT NULL,
  `kendala` text NOT NULL,
  `foto_bukti` varchar(255) DEFAULT NULL,
  `video_bukti` varchar(255) DEFAULT NULL,
  `lokasi_lat` decimal(10,8) DEFAULT NULL,
  `lokasi_long` decimal(11,8) DEFAULT NULL,
  `estimasi_tarif` decimal(10,2) DEFAULT NULL,
  `status` enum('menunggu','menuju_lokasi','sedang_diperbaiki','selesai','dibatalkan') DEFAULT 'menunggu',
  `tanggal_bantuan` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `bantuan`
--

INSERT INTO `bantuan` (`id_bantuan`, `id_pelanggan`, `alamat`, `id_montir`, `jenis_kendaraan`, `tipe_kendaraan`, `kendala`, `foto_bukti`, `video_bukti`, `lokasi_lat`, `lokasi_long`, `estimasi_tarif`, `status`, `tanggal_bantuan`) VALUES
(15, 1, 'Vila Melati Mas', 2, 'Mobil', 'F1\nF1', 'Butuh Mobil Derek - Abis kecelakaan', 'bukti_1779468189.jpg', NULL, NULL, NULL, 250000.00, 'selesai', '2026-05-22 16:43:09'),
(16, 1, 'adalah', 2, 'motor', 'mio karbu', 'Mogok Mesin - mesin mogok leku', 'bukti_1779469060.jpg', NULL, NULL, NULL, 100000.00, 'selesai', '2026-05-22 16:57:40'),
(18, 1, 'Alam Sutera', NULL, 'Mobil', 'Civic', 'Bensin Habis - Mobil habis bensin', 'bukti_1779530867.jpg', NULL, NULL, NULL, 25000.00, 'dibatalkan', '2026-05-23 10:07:47'),
(21, 12, 'Gading Serpong', 11, 'Mobil', 'Mclaren', 'Ban Bocor - ban betus dan bocor', 'bukti_1779532855.jpg', NULL, NULL, NULL, 30000.00, 'selesai', '2026-05-23 10:40:55');

-- --------------------------------------------------------

--
-- Struktur dari tabel `history_bantuan`
--

CREATE TABLE `history_bantuan` (
  `id_history` int(11) NOT NULL,
  `id_bantuan` int(11) NOT NULL,
  `waktu_mulai` timestamp NOT NULL DEFAULT current_timestamp(),
  `waktu_selesai` timestamp NULL DEFAULT NULL,
  `total_bayar` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `rating`
--

CREATE TABLE `rating` (
  `id_rating` int(11) NOT NULL,
  `id_bantuan` int(11) NOT NULL,
  `pemberi_rating` int(11) NOT NULL,
  `penerima_rating` int(11) NOT NULL,
  `bintang` int(11) DEFAULT NULL CHECK (`bintang` >= 1 and `bintang` <= 5),
  `komentar` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `rating`
--

INSERT INTO `rating` (`id_rating`, `id_bantuan`, `pemberi_rating`, `penerima_rating`, `bintang`, `komentar`, `created_at`) VALUES
(5, 15, 1, 2, 5, 'Amanah Montirnya', '2026-05-22 16:44:42'),
(6, 16, 1, 2, 3, 'Montir lama datengnya', '2026-05-22 17:06:57'),
(7, 21, 12, 11, 5, 'Montir baik hati dan pengerjaan cepat', '2026-05-23 10:42:45');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `foto_profil` varchar(255) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `role` enum('pelanggan','penolong') NOT NULL,
  `saldo` decimal(10,2) DEFAULT 0.00,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id_user`, `nama`, `email`, `telepon`, `password`, `foto_profil`, `tanggal_lahir`, `alamat`, `role`, `saldo`, `latitude`, `longitude`, `created_at`) VALUES
(1, 'Reiner', 'reiner@gmail.com', '086769697667', '123456', 'profile_1_1779468152.jpg', NULL, NULL, 'pelanggan', 50000.00, NULL, NULL, '2026-05-21 12:07:16'),
(2, 'Budi Montir', 'montir@gmail.com', '08135764913144', '123456', 'profile_2_1779468990.jpg', NULL, NULL, 'penolong', 0.00, NULL, NULL, '2026-05-21 12:07:16'),
(11, 'Rezha', 'rezha@gmail.com', '085770331080', '12345', 'profile_11_1779531843.jpg', NULL, NULL, 'penolong', 0.00, 0.00000000, 0.00000000, '2026-05-23 10:23:21'),
(12, 'Andrew', 'andrew@gmail.com', '081275869584', '1234567', NULL, NULL, NULL, 'pelanggan', 0.00, 0.00000000, 0.00000000, '2026-05-23 10:39:24');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `bantuan`
--
ALTER TABLE `bantuan`
  ADD PRIMARY KEY (`id_bantuan`),
  ADD KEY `id_pelanggan` (`id_pelanggan`),
  ADD KEY `id_montir` (`id_montir`);

--
-- Indeks untuk tabel `history_bantuan`
--
ALTER TABLE `history_bantuan`
  ADD PRIMARY KEY (`id_history`),
  ADD KEY `id_bantuan` (`id_bantuan`);

--
-- Indeks untuk tabel `rating`
--
ALTER TABLE `rating`
  ADD PRIMARY KEY (`id_rating`),
  ADD KEY `id_bantuan` (`id_bantuan`),
  ADD KEY `pemberi_rating` (`pemberi_rating`),
  ADD KEY `penerima_rating` (`penerima_rating`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `bantuan`
--
ALTER TABLE `bantuan`
  MODIFY `id_bantuan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT untuk tabel `history_bantuan`
--
ALTER TABLE `history_bantuan`
  MODIFY `id_history` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `rating`
--
ALTER TABLE `rating`
  MODIFY `id_rating` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `bantuan`
--
ALTER TABLE `bantuan`
  ADD CONSTRAINT `bantuan_ibfk_1` FOREIGN KEY (`id_pelanggan`) REFERENCES `users` (`id_user`),
  ADD CONSTRAINT `bantuan_ibfk_2` FOREIGN KEY (`id_montir`) REFERENCES `users` (`id_user`);

--
-- Ketidakleluasaan untuk tabel `history_bantuan`
--
ALTER TABLE `history_bantuan`
  ADD CONSTRAINT `history_bantuan_ibfk_1` FOREIGN KEY (`id_bantuan`) REFERENCES `bantuan` (`id_bantuan`);

--
-- Ketidakleluasaan untuk tabel `rating`
--
ALTER TABLE `rating`
  ADD CONSTRAINT `rating_ibfk_1` FOREIGN KEY (`id_bantuan`) REFERENCES `bantuan` (`id_bantuan`),
  ADD CONSTRAINT `rating_ibfk_2` FOREIGN KEY (`pemberi_rating`) REFERENCES `users` (`id_user`),
  ADD CONSTRAINT `rating_ibfk_3` FOREIGN KEY (`penerima_rating`) REFERENCES `users` (`id_user`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
