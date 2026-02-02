-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 02, 2026 at 09:43 AM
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
-- Database: `quanlyquannet`
--

-- --------------------------------------------------------

--
-- Table structure for table `lichsunaptien`
--

CREATE TABLE `lichsunaptien` (
  `MaNap` int(11) NOT NULL,
  `MaNguoiDung` int(11) NOT NULL,
  `SoTien` double NOT NULL,
  `ThoiGian` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lichsusudung`
--

CREATE TABLE `lichsusudung` (
  `ID` int(11) NOT NULL,
  `MaNguoiDung` int(11) NOT NULL,
  `MaMay` int(11) NOT NULL,
  `ThoiGianBatDau` datetime NOT NULL,
  `ThoiGianKetThuc` datetime DEFAULT NULL,
  `TongTien` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `maytinh`
--

CREATE TABLE `maytinh` (
  `MaMay` int(11) NOT NULL,
  `TenMay` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `TrangThai` enum('Rảnh','Đang sử dụng') DEFAULT 'Rảnh',
  `DonGia` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `maytinh`
--

INSERT INTO `maytinh` (`MaMay`, `TenMay`, `TrangThai`, `DonGia`) VALUES
(1, 'Máy 1', 'Rảnh', 5000),
(2, 'Máy 2', 'Rảnh', 6000),
(3, 'Máy 3', 'Rảnh', 7000),
(4, 'Máy 4', 'Rảnh', 8000);

-- --------------------------------------------------------

--
-- Table structure for table `nguoidung`
--

CREATE TABLE `nguoidung` (
  `MaNguoiDung` int(11) NOT NULL,
  `HoTen` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `MatKhau` varchar(50) NOT NULL,
  `SoDienThoai` varchar(15) NOT NULL,
  `SoDu` double DEFAULT 0,
  `VaiTro` enum('User','Admin') DEFAULT 'User'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `nguoidung`
--

INSERT INTO `nguoidung` (`MaNguoiDung`, `HoTen`, `MatKhau`, `SoDienThoai`, `SoDu`, `VaiTro`) VALUES
(1, 'Admin Quản Trị', 'admin123', '0123456789', 1000000, 'Admin'),
(2, 'Người Dùng 1', 'user123', '0987654321', 500000, 'User');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `lichsunaptien`
--
ALTER TABLE `lichsunaptien`
  ADD PRIMARY KEY (`MaNap`),
  ADD KEY `MaNguoiDung` (`MaNguoiDung`);

--
-- Indexes for table `lichsusudung`
--
ALTER TABLE `lichsusudung`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `MaNguoiDung` (`MaNguoiDung`),
  ADD KEY `MaMay` (`MaMay`);

--
-- Indexes for table `maytinh`
--
ALTER TABLE `maytinh`
  ADD PRIMARY KEY (`MaMay`);

--
-- Indexes for table `nguoidung`
--
ALTER TABLE `nguoidung`
  ADD PRIMARY KEY (`MaNguoiDung`),
  ADD UNIQUE KEY `SoDienThoai` (`SoDienThoai`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `lichsunaptien`
--
ALTER TABLE `lichsunaptien`
  MODIFY `MaNap` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lichsusudung`
--
ALTER TABLE `lichsusudung`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `maytinh`
--
ALTER TABLE `maytinh`
  MODIFY `MaMay` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `nguoidung`
--
ALTER TABLE `nguoidung`
  MODIFY `MaNguoiDung` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `lichsunaptien`
--
ALTER TABLE `lichsunaptien`
  ADD CONSTRAINT `lichsunaptien_ibfk_1` FOREIGN KEY (`MaNguoiDung`) REFERENCES `nguoidung` (`MaNguoiDung`);

--
-- Constraints for table `lichsusudung`
--
ALTER TABLE `lichsusudung`
  ADD CONSTRAINT `lichsusudung_ibfk_1` FOREIGN KEY (`MaNguoiDung`) REFERENCES `nguoidung` (`MaNguoiDung`),
  ADD CONSTRAINT `lichsusudung_ibfk_2` FOREIGN KEY (`MaMay`) REFERENCES `maytinh` (`MaMay`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
