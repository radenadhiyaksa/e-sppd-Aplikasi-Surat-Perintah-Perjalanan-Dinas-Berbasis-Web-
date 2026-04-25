-- phpMyAdmin SQL Dump
-- version 4.5.1
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Generation Time: Nov 21, 2019 at 06:42 AM
-- Server version: 10.1.19-MariaDB
-- PHP Version: 5.6.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `project_esppd`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(5) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(50) NOT NULL,
  `level` varchar(50) NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `email`, `password`, `level`) VALUES
(1, 'admin', 'a.bp3ap2kb@yahoo.com', 'admin5', 'operator'),
(2, 'kabag', 'kabagbp3ap2kb@gmail.com', 'kabag2', 'kabag');

-- --------------------------------------------------------

--
-- Table structure for table `biaya`
--

CREATE TABLE `biaya` (
  `id_biaya` int(5) NOT NULL,
  `id_tujuan` int(5) NOT NULL,
  `harian` double NOT NULL,
  `penginapan` double NOT NULL,
  `transportasi` double NOT NULL,
  `lumpsum` double NOT NULL,
  `id_jabatan` int(5) NOT NULL,
  `id_pangkat` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `biaya`
--

INSERT INTO `biaya` (`id_biaya`, `id_tujuan`, `harian`, `penginapan`, `transportasi`, `lumpsum`, `id_jabatan`, `id_pangkat`) VALUES
(1, 21, 2000000, 2000000, 4000000, 1000000, 37, 14),
(2, 18, 2000000, 2000000, 4000000, 1000000, 37, 14),
(3, 18, 2000000, 2000000, 4000000, 1000000, 36, 11),
(4, 21, 2000000, 2000000, 4000000, 1000000, 33, 10);

-- --------------------------------------------------------

--
-- Table structure for table `detail_nppt`
--

CREATE TABLE `detail_nppt` (
  `id_detail` int(11) NOT NULL,
  `id_nppt` int(11) NOT NULL,
  `id_pegawai` int(11) NOT NULL,
  `status_perintah` enum('Perintah','Pengikut') NOT NULL DEFAULT 'Pengikut'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `detail_nppt`
--

INSERT INTO `detail_nppt` (`id_detail`, `id_nppt`, `id_pegawai`, `status_perintah`) VALUES
(1, 1, 149, 'Perintah'),
(2, 2, 131, 'Perintah'),
(3, 3, 91, 'Perintah'),
(4, 3, 147, 'Pengikut'),
(5, 3, 159, 'Pengikut'),
(6, 4, 87, 'Perintah'),
(7, 4, 88, 'Pengikut'),
(8, 4, 151, 'Pengikut'),
(9, 4, 155, 'Pengikut');

-- --------------------------------------------------------

--
-- Table structure for table `golongan`
--

CREATE TABLE `golongan` (
  `id_golongan` int(10) NOT NULL,
  `golongan` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `golongan`
--

INSERT INTO `golongan` (`id_golongan`, `golongan`) VALUES
(4, 'Golongan IV'),
(5, 'Golongan III'),
(6, 'Golongan II'),
(7, 'Golongan I ');

-- --------------------------------------------------------

--
-- Table structure for table `jabatan`
--

CREATE TABLE `jabatan` (
  `id_jabatan` int(5) NOT NULL,
  `jabatan` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `jabatan`
--

INSERT INTO `jabatan` (`id_jabatan`, `jabatan`) VALUES
(26, 'KETUA KPU'),
(27, 'DIVISI HUKUM dan PENGAWASAN'),
(28, 'DIVISI TEKNIS PENYELENGGARAAN'),
(29, 'DIVISI SOSIALISASI, PENDIDIKAN PEMILIH, PARTISIPASI MASYARAKAT, dan SDM'),
(30, 'DIVISI PERENCANAAN, DATA, dan INFORMASI'),
(31, 'SEKRETARIS'),
(32, 'BENDAHARA'),
(33, 'KEPALA SUB BAGIAN PROGRAM dan DATA'),
(34, 'KEPALA SUB BAGIAN HUKUM'),
(35, 'KEPALA SUB BAGIAN KEUANGAN, UMUM, dan LOGISTIK'),
(36, 'KEPALA SUB BAGIAN TEKNIS PEMILU dan HUPMAS'),
(37, 'STAF');

-- --------------------------------------------------------

--
-- Table structure for table `kwitansi`
--

CREATE TABLE `kwitansi` (
  `id_kwitansi` int(50) NOT NULL,
  `id_sppd` varchar(50) NOT NULL,
  `id_pegawai` varchar(50) NOT NULL,
  `dari` text NOT NULL,
  `untuk` text NOT NULL,
  `lama` double NOT NULL,
  `lumpsum` double NOT NULL,
  `harian` double NOT NULL,
  `penginapan` double NOT NULL,
  `transportasi` double NOT NULL,
  `tujuan` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `kwitansi`
--

INSERT INTO `kwitansi` (`id_kwitansi`, `id_sppd`, `id_pegawai`, `dari`, `untuk`, `lama`, `lumpsum`, `harian`, `penginapan`, `transportasi`, `tujuan`) VALUES
(1, '1', '149', 'BENDAHARA KPU Kabupaten Kepulauan Yapen', 'Perjalanan Dinas', 4, 1000000, 8000000, 6000000, 4000000, 'Jakarta'),
(2, '2', '131', 'BENDAHARA KPU Kabupaten Kepulauan Yapen', 'PERJADIN', 4, 1000000, 8000000, 6000000, 4000000, 'Jayapura'),
(3, '3', '91', 'BENDAHARA KPU Kabupaten Kepulauan Yapen', '', 4, 2000000, 16000000, 12000000, 8000000, 'Jayapura'),
(4, '4', '87', 'BENDAHARA KPU Kabupaten Kepulauan Yapen', '', 6, 1000000, 12000000, 10000000, 4000000, 'Jakarta');

-- --------------------------------------------------------

--
-- Table structure for table `lpd`
--

CREATE TABLE `lpd` (
  `id_lpd` int(5) NOT NULL,
  `id_spt` int(5) NOT NULL,
  `id_pegawai` int(5) NOT NULL,
  `id_pangkat` int(50) NOT NULL,
  `id_jabatan` int(50) NOT NULL,
  `hasil` text NOT NULL,
  `kepada` varchar(50) NOT NULL,
  `hari` varchar(30) NOT NULL,
  `tanggal` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `nppt`
--

CREATE TABLE `nppt` (
  `id_nppt` int(50) NOT NULL,
  `id_pegawai` varchar(50) NOT NULL,
  `id_tujuan` varchar(50) NOT NULL,
  `maksud` text NOT NULL,
  `id_transportasi` varchar(50) NOT NULL,
  `lama` varchar(20) NOT NULL,
  `tgl_pergi` date NOT NULL,
  `tgl_kembali` date NOT NULL,
  `tgl_dibuat` date NOT NULL,
  `status` enum('Y','N') NOT NULL DEFAULT 'N',
  `id_pegawai_perintah` int(11) NOT NULL,
  `file` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `nppt`
--

INSERT INTO `nppt` (`id_nppt`, `id_pegawai`, `id_tujuan`, `maksud`, `id_transportasi`, `lama`, `tgl_pergi`, `tgl_kembali`, `tgl_dibuat`, `status`, `id_pegawai_perintah`, `file`) VALUES
(1, '149', '21', 'Mengikuti Bimtek di KPU RI', '5', '4', '2019-11-19', '2019-11-22', '2019-11-19', 'Y', 149, '20191119031633.jpg'),
(2, '131', '18', 'Mengikuti Bimtek di KPU Provinsi', '5', '4', '2019-11-21', '2019-11-24', '2019-11-20', 'Y', 131, '20191120091117.pdf'),
(3, '91-147-159', '18', 'Mengikuti Bimtek SITUNG di KPU Provinsi', '5', '4', '2019-11-21', '2019-11-24', '2019-11-20', 'Y', 91, '20191120094820.pdf'),
(4, '87-88-151-155', '21', 'Mengikuti Bimtek SAIBA dan SIMAK BMN di KPU RI', '5', '6', '2019-11-22', '2019-11-27', '2019-11-21', 'Y', 87, '20191121063012.pdf');

-- --------------------------------------------------------

--
-- Table structure for table `pangkat`
--

CREATE TABLE `pangkat` (
  `id_pangkat` int(5) NOT NULL,
  `pangkat` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `pangkat`
--

INSERT INTO `pangkat` (`id_pangkat`, `pangkat`) VALUES
(7, 'Pembina Utama Muda/(IVc)'),
(8, 'Pembina Tk.I/(IV/b)'),
(9, 'Pembina/(IV/a)'),
(10, 'Penata Tk.I/(III/d)'),
(11, 'Penata/(III/c)'),
(12, 'Penata Muda Tk.I/(III/b)'),
(14, 'Penata Muda/(III/a)'),
(15, 'Pengatur Tk.I(II/d)'),
(16, 'Pengatur Muda Tk.I(II/b)'),
(17, 'Pengatur /(II/c)'),
(22, 'Pengatur Muda(II/a)'),
(23, 'Komisioner'),
(24, 'Ketua');

-- --------------------------------------------------------

--
-- Table structure for table `pegawai`
--

CREATE TABLE `pegawai` (
  `id_pegawai` int(5) NOT NULL,
  `nip` varchar(50) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `id_pangkat` int(5) NOT NULL,
  `id_jabatan` int(5) NOT NULL,
  `unitkerja` varchar(500) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `foto` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `pegawai`
--

INSERT INTO `pegawai` (`id_pegawai`, `nip`, `nama`, `id_pangkat`, `id_jabatan`, `unitkerja`, `username`, `password`, `foto`) VALUES
(81, '-', 'Moris C Muabuai', 24, 26, 'KPU Kabupaten Kepulauan Yapen', 'moris', 'moris', ''),
(82, '-', 'Evrida Worembai', 23, 27, 'KPU Kabupaten Kepulauan Yapen', 'evrida', 'evrida', ''),
(83, '-', 'Jhon F Waimuri', 23, 28, 'KPU Kabupaten Kepulauan Yapen', 'waimuri', 'waimuri', ''),
(84, '-', 'Yusuf Ruamba', 23, 29, 'KPU Kabupaten Kepulauan Yapen', 'ruamba', 'ruamba', ''),
(85, '-', 'Awal Rahmadi', 23, 30, 'KPU Kabupaten Kepulauan Yapen', 'awal', 'awal', ''),
(86, '19690830 199712 1 001', 'Freddy The, SH', 9, 31, 'KPU Kabupaten Kepulauan Yapen', '19690830 199712 1 001', '19690830 199712 1 001', ''),
(87, '19821125 200701 1 001', 'Dominggus Wayoi', 16, 32, 'KPU Kabupaten Kepulauan Yapen', '19821125 200701 1 001', '19821125 200701 1 001', ''),
(88, '19730628 199712 1 001', 'Yakob Semboari, SE, M.A', 10, 33, 'KPU Kabupaten Kepulauan Yapen', '19730628 199712 1 001', '19730628 199712 1 001', ''),
(89, '19830830 201012 1 004', 'Jhon L Marpaung, SH', 11, 34, 'KPU Kabupaten Kepulauan Yapen', '19830830 201012 1 004', '19830830 201012 1 004', ''),
(90, '19750605 200012 2 007', 'Endah R Abidondifu, S.Sos', 10, 35, 'KPU Kabupaten Kepulauan Yapen', '19750605 200012 2 007', '19750605 200012 2 007', ''),
(91, '19820624 200912 1 002', 'Johnias E Yarona, SH', 11, 36, 'KPU Kabupaten Kepulauan Yapen', '19820624 200912 1 002', '19820624 200912 1 002', ''),
(92, '19780830 200701 1 001', 'Jeditya Wayoi, SP', 11, 37, 'KPU Kabupaten Kepulauan Yapen', '19780830 200701 1 001', '19780830 200701 1 001', ''),
(131, '19831206 201012 2 007', 'H a r u n, SH', 14, 37, 'KPU Kabupaten Kepulauan Yapen', '19831206 201012 2 007', '19831206 201012 2 007', ''),
(142, '19870112 201903 2 011                ', 'Avia Bernike Ayer, SE', 14, 37, 'KPU Kabupaten Kepulauan Yapen', '19870112 201903 2 011               ', '19870112 201903 2 011                ', ''),
(147, '19880917 201903 1 004     ', 'Nehemia Wonar, S.IP', 14, 37, 'KPU Kabupaten Kepulauan Yapen', '19880917 201903 1 004     ', '19880917 201903 1 004     ', ''),
(149, '19890514 201903 1 006', 'Raden Adhiyaksa Indiharto, ST', 14, 37, 'KPU Kabupaten Kepulauan Yapen', '19890514 201903 1 006', '19890514 201903 1 006', ''),
(151, '19940515 201903 2 008    ', 'Vanni Suhasti, A.Md', 17, 37, 'KPU Kabupaten Kepulauan Yapen', '19940515 201903 2 008      ', '19940515 201903 2 008      ', ''),
(155, '19950616 201903 2 010     ', 'Ria Ayu Valeria, A.Md', 17, 37, 'KPU Kabupaten Kepulauan Yapen', '19950616 201903 2 010     ', '19950616 201903 2 010     ', ''),
(159, '19960714 201903 1 005      ', 'Arief Rizki Pratama, Amd', 17, 37, 'KPU Kabupaten Kepulauan Yapen', '19960714 201903 1 005      ', '19960714 201903 1 005     ', '');

-- --------------------------------------------------------

--
-- Table structure for table `sppd`
--

CREATE TABLE `sppd` (
  `id_sppd` int(50) NOT NULL,
  `id_pegawai` varchar(50) NOT NULL,
  `id_nppt` varchar(50) NOT NULL,
  `no_sppd` varchar(50) NOT NULL,
  `pemberi_perintah` varchar(100) NOT NULL,
  `instansi` varchar(100) NOT NULL,
  `mata_anggaran` text NOT NULL,
  `keterangan` text NOT NULL,
  `tgl_sppd` date NOT NULL,
  `file` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `sppd`
--

INSERT INTO `sppd` (`id_sppd`, `id_pegawai`, `id_nppt`, `no_sppd`, `pemberi_perintah`, `instansi`, `mata_anggaran`, `keterangan`, `tgl_sppd`, `file`) VALUES
(1, '149', '1', '1/RT.02.1/9105/KPU-Kab/XI/2019', 'Sekretaris KPU Kabupaten Kepulauan Yapen', 'KPU Kabupaten Kepulauan Yapen', 'APBN KPU KAB. KEPULAUAN YAPEN TA. 2019', '', '0000-00-00', ''),
(2, '131', '2', '2/RT.02.1/9105/KPU-Kab/XI/2019', 'Sekretaris KPU Kabupaten Kepulauan Yapen', 'KPU Kabupaten Kepulauan Yapen', 'APBN KPU KAB. KEPULAUAN YAPEN TA. 2019', '', '0000-00-00', ''),
(3, '91-147-159', '3', '3/RT.02.1/9105/KPU-Kab/XI/2019', 'Sekretaris KPU Kabupaten Kepulauan Yapen', 'KPU Kabupaten Kepulauan Yapen', 'APBN KPU KAB. KEPULAUAN YAPEN TA. 2019', '', '0000-00-00', ''),
(4, '87-88-151-155', '4', '4/RT.02.1/9105/KPU-Kab/XI/2019', 'Sekretaris KPU Kabupaten Kepulauan Yapen', 'KPU Kabupaten Kepulauan Yapen', 'APBN KPU KAB. KEPULAUAN YAPEN TA. 2019', '', '0000-00-00', '');

-- --------------------------------------------------------

--
-- Table structure for table `spt`
--

CREATE TABLE `spt` (
  `id_spt` int(50) NOT NULL,
  `no_spt` varchar(50) NOT NULL,
  `id_nppt` varchar(50) NOT NULL,
  `id_pegawai` varchar(50) NOT NULL,
  `pejabat_perintah` varchar(100) NOT NULL,
  `tugas` text NOT NULL,
  `tgl_spt` date NOT NULL,
  `dasar_hukum` text NOT NULL,
  `tempat` varchar(100) NOT NULL,
  `pembebanan_anggaran` text NOT NULL,
  `file` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `spt`
--

INSERT INTO `spt` (`id_spt`, `no_spt`, `id_nppt`, `id_pegawai`, `pejabat_perintah`, `tugas`, `tgl_spt`, `dasar_hukum`, `tempat`, `pembebanan_anggaran`, `file`) VALUES
(1, '1/RT.02.1/9105/KPU-Kab/XI/2019', '1', '149', 'Sekretaris KPU Kabupaten Kepulauan Yapen', 'Mengikuti Bimtek di KPU RI', '0000-00-00', '234/xx/xxx/xxxx/2019', 'Jakarta', 'APBN KPU KEP. YAPEN TA. 2019', ''),
(2, '2/RT.02.1/9105/KPU-Kab/XI/2019', '2', '131', 'Sekretaris KPU Kabupaten Kepulauan Yapen', 'Mengikuti Bimtek di KPU Provinsi', '0000-00-00', '234/xx/xxx/xxxx/2019', 'Jayapura', 'APBN KPU KEP. YAPEN TA. 2019', ''),
(3, '3/RT.02.1/9105/KPU-Kab/XI/2019', '3', '91-147-159', 'Sekretaris KPU Kabupaten Kepulauan Yapen', 'Mengikuti Bimtek SITUNG di KPU Provinsi', '0000-00-00', '678/xx/xxx/xxxx/2019', 'Jayapura', 'APBN KPU KEP. YAPEN TA. 2019', ''),
(4, '4/RT.02.1/9105/KPU-Kab/XI/2019', '4', '87-88-151-155', 'Sekretaris KPU Kabupaten Kepulauan Yapen', 'Mengikuti Bimtek SAIBA dan SIMAK BMN di KPU RI', '0000-00-00', '789/xx/xxx/xxxx/2019', 'Jakarta', 'APBN KPU KEP. YAPEN TA. 2019', '');

-- --------------------------------------------------------

--
-- Table structure for table `transportasi`
--

CREATE TABLE `transportasi` (
  `id_transportasi` int(5) NOT NULL,
  `transportasi` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `transportasi`
--

INSERT INTO `transportasi` (`id_transportasi`, `transportasi`) VALUES
(5, 'Pesawat'),
(6, 'Bus'),
(7, 'Mobil Dinas');

-- --------------------------------------------------------

--
-- Table structure for table `ttdkwitansi`
--

CREATE TABLE `ttdkwitansi` (
  `id` int(11) NOT NULL,
  `kabag` varchar(100) NOT NULL,
  `nip_kabag` varchar(100) NOT NULL,
  `bendahara` varchar(100) NOT NULL,
  `nip_bendahara` varchar(100) NOT NULL,
  `pptk` varchar(100) NOT NULL,
  `nip_pptk` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ttdkwitansi`
--

INSERT INTO `ttdkwitansi` (`id`, `kabag`, `nip_kabag`, `bendahara`, `nip_bendahara`, `pptk`, `nip_pptk`) VALUES
(1, 'Freddy The, SH', '19690830 199712 1 001', 'DOMINGGUS WAYOI', '19821125 200701 1 001', 'Endah R Abidondifu, S.Sos', '19750605 200012 2 007');

-- --------------------------------------------------------

--
-- Table structure for table `ttdsurat`
--

CREATE TABLE `ttdsurat` (
  `id` int(11) NOT NULL,
  `jabatan` varchar(100) NOT NULL,
  `kabag` varchar(100) NOT NULL,
  `pangkat` varchar(100) NOT NULL,
  `nip_kabag` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ttdsurat`
--

INSERT INTO `ttdsurat` (`id`, `jabatan`, `kabag`, `pangkat`, `nip_kabag`) VALUES
(1, 'SEKRETARIS', 'FREDDY THE, SH', 'Pembina Muda Tk. I', 'NIP. 19690830 199712 1 001');

-- --------------------------------------------------------

--
-- Table structure for table `tujuan`
--

CREATE TABLE `tujuan` (
  `id_tujuan` int(5) NOT NULL,
  `tujuan` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tujuan`
--

INSERT INTO `tujuan` (`id_tujuan`, `tujuan`) VALUES
(17, 'Surabaya'),
(18, 'Jayapura'),
(19, 'Manado'),
(20, 'Bandung'),
(21, 'Jakarta'),
(22, 'Biak');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `biaya`
--
ALTER TABLE `biaya`
  ADD PRIMARY KEY (`id_biaya`);

--
-- Indexes for table `detail_nppt`
--
ALTER TABLE `detail_nppt`
  ADD PRIMARY KEY (`id_detail`);

--
-- Indexes for table `golongan`
--
ALTER TABLE `golongan`
  ADD PRIMARY KEY (`id_golongan`);

--
-- Indexes for table `jabatan`
--
ALTER TABLE `jabatan`
  ADD PRIMARY KEY (`id_jabatan`);

--
-- Indexes for table `kwitansi`
--
ALTER TABLE `kwitansi`
  ADD PRIMARY KEY (`id_kwitansi`);

--
-- Indexes for table `lpd`
--
ALTER TABLE `lpd`
  ADD PRIMARY KEY (`id_lpd`);

--
-- Indexes for table `nppt`
--
ALTER TABLE `nppt`
  ADD PRIMARY KEY (`id_nppt`);

--
-- Indexes for table `pangkat`
--
ALTER TABLE `pangkat`
  ADD PRIMARY KEY (`id_pangkat`);

--
-- Indexes for table `pegawai`
--
ALTER TABLE `pegawai`
  ADD PRIMARY KEY (`id_pegawai`);

--
-- Indexes for table `sppd`
--
ALTER TABLE `sppd`
  ADD PRIMARY KEY (`id_sppd`);

--
-- Indexes for table `spt`
--
ALTER TABLE `spt`
  ADD PRIMARY KEY (`id_spt`);

--
-- Indexes for table `transportasi`
--
ALTER TABLE `transportasi`
  ADD PRIMARY KEY (`id_transportasi`);

--
-- Indexes for table `ttdkwitansi`
--
ALTER TABLE `ttdkwitansi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ttdsurat`
--
ALTER TABLE `ttdsurat`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tujuan`
--
ALTER TABLE `tujuan`
  ADD PRIMARY KEY (`id_tujuan`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT for table `biaya`
--
ALTER TABLE `biaya`
  MODIFY `id_biaya` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT for table `detail_nppt`
--
ALTER TABLE `detail_nppt`
  MODIFY `id_detail` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
--
-- AUTO_INCREMENT for table `golongan`
--
ALTER TABLE `golongan`
  MODIFY `id_golongan` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
--
-- AUTO_INCREMENT for table `jabatan`
--
ALTER TABLE `jabatan`
  MODIFY `id_jabatan` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;
--
-- AUTO_INCREMENT for table `kwitansi`
--
ALTER TABLE `kwitansi`
  MODIFY `id_kwitansi` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT for table `lpd`
--
ALTER TABLE `lpd`
  MODIFY `id_lpd` int(5) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT for table `nppt`
--
ALTER TABLE `nppt`
  MODIFY `id_nppt` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT for table `pangkat`
--
ALTER TABLE `pangkat`
  MODIFY `id_pangkat` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;
--
-- AUTO_INCREMENT for table `pegawai`
--
ALTER TABLE `pegawai`
  MODIFY `id_pegawai` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=172;
--
-- AUTO_INCREMENT for table `sppd`
--
ALTER TABLE `sppd`
  MODIFY `id_sppd` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT for table `spt`
--
ALTER TABLE `spt`
  MODIFY `id_spt` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT for table `transportasi`
--
ALTER TABLE `transportasi`
  MODIFY `id_transportasi` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
--
-- AUTO_INCREMENT for table `ttdkwitansi`
--
ALTER TABLE `ttdkwitansi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT for table `ttdsurat`
--
ALTER TABLE `ttdsurat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT for table `tujuan`
--
ALTER TABLE `tujuan`
  MODIFY `id_tujuan` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
