-- Database: phongtro_db (ban export de import len hosting)
-- Khong co CREATE DATABASE / USE: import vao co so du lieu ma hosting da tao san.

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

-- --------------------------------------------------------

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `admin` (`id`, `username`, `password`, `created_at`) VALUES
(1, 'admin', '$2y$10$jQquCSrnbew4ioveKOpYs.9GSx8pgom8ZLakC7BpD1ib.wobY92Y6', '2026-09-16 03:15:22');

-- --------------------------------------------------------

CREATE TABLE `dat_phong` (
  `id` int(11) NOT NULL,
  `phong_id` int(11) NOT NULL,
  `ho_ten` varchar(100) NOT NULL,
  `so_dien_thoai` varchar(20) NOT NULL,
  `ngay_hen` date DEFAULT NULL,
  `loi_nhan` text DEFAULT NULL,
  `trang_thai` enum('moi','da_xac_nhan') DEFAULT 'moi',
  `ngay_tao` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `dat_phong` (`id`, `phong_id`, `ho_ten`, `so_dien_thoai`, `ngay_hen`, `loi_nhan`, `trang_thai`, `ngay_tao`) VALUES
(2, 4, 'Ameena', '0886299999', '2026-12-01', 'Em muốn xem phòng vào buổi tối ạ', 'moi', '2026-11-29 16:05:40');

-- --------------------------------------------------------

CREATE TABLE `login_attempts` (
  `id` int(11) NOT NULL,
  `ip` varchar(45) NOT NULL,
  `attempted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

CREATE TABLE `phong_tro` (
  `id` int(11) NOT NULL,
  `ten_phong` varchar(150) NOT NULL,
  `dia_chi` varchar(255) NOT NULL,
  `khu_vuc` varchar(100) NOT NULL,
  `gia` decimal(10,0) NOT NULL,
  `dien_tich` float NOT NULL,
  `so_nguoi_o` int(11) DEFAULT 1,
  `mo_ta` text DEFAULT NULL,
  `hinh_anh` varchar(255) DEFAULT 'no-image.jpg',
  `so_dien_thoai` varchar(20) DEFAULT NULL,
  `trang_thai` enum('con_trong','da_thue') DEFAULT 'con_trong',
  `ngay_dang` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `phong_tro` (`id`, `ten_phong`, `dia_chi`, `khu_vuc`, `gia`, `dien_tich`, `so_nguoi_o`, `mo_ta`, `hinh_anh`, `so_dien_thoai`, `trang_thai`, `ngay_dang`) VALUES
(1, 'Phòng trọ Nguyễn Văn Cừ', '123 Nguyễn Văn Cừ, P.4, Q.5', 'Quận 5', 3000000, 20, 2, 'Phòng mới sửa, có gác lửng, gần trường Đại học Khoa học Tự nhiên.', 'phong_6b0934980e1c1.png', '0901234567', 'con_trong', '2026-09-16 03:06:52'),
(2, 'Phòng trọ Linh Trung', '45 Đường số 10, Linh Trung', 'Thủ Đức', 4000000, 18, 2, 'Gần khu công nghệ cao, an ninh tốt, có chỗ để xe.\r\nTrang bị : máy giặt riêng, tủ lạnh, điều hoà, máy nước nóng', 'phong_6b092e43f368b.png', '0912345678', 'con_trong', '2026-09-16 03:06:52'),
(3, 'Phòng trọ Lê Văn Việt', '78 Lê Văn Việt, P. Tăng Nhơn Phú A', 'Quận 9', 3800000, 25, 3, 'Phòng rộng rãi, có ban công, gần chợ và siêu thị.', 'phong_6b0935be89345.png', '0987654321', 'da_thue', '2026-09-16 03:06:52'),
(4, 'Phòng trọ Tô Hiến Thành', '12 Tô Hiến Thành, P.13, Q.10', 'Quận 10', 3600000, 22, 2, 'Gần nhiều trường đại học, có máy lạnh, wifi miễn phí.', 'phong_6b09203597890.png', '0977111222', 'con_trong', '2026-09-16 03:06:52'),
(6, 'Phòng trọ Nguyễn Thu Trang', 'Đường 30 Tháng 4, Phường 302, Quận Hải Châu, Quận Hải Châu', 'Quận  Hải Châu', 5000000, 35, 2, 'Căn hộ studio rất đẹp ngay Trung tâm TP. Hồ bơi, thang máy. Phòng mới đầy đủ nội thất trang thiết bị, tủ lạnh. Tầng hầm ra vào bảo mật vân tay. An ninh tuyệt đối, hầm để xe máy thoải mái. Vệ sinh free 4 lần / tháng', 'phong_6b093c4af2612.png', '', 'con_trong', '2026-11-27 08:16:11'),
(7, 'Phòng trọ Lê Văn Khôi', '82/2 Võ Văn Tần, Phường Thanh Khê, Quận Thanh Khê, Quận Thanh Khê', 'Quận Thanh Khê', 3500000, 20, 1, 'Wi-Fi/Internet\r\nĐiều hòa không khí\r\nMáy giặt\r\nChỗ để xe\r\nHệ thống PCCC\r\nGiao thông thuận tiện\r\nKhu vực an ninh trật tự', 'phong_6b0988d3bb7f9.png', '0892233344', 'da_thue', '2026-11-27 13:42:43'),
(8, 'Phòng trọ Linh Chân', 'An Hải Đông 1, Phường An Hải, Quận Sơn Trà, Phường An Hải, Quận Sơn Trà', 'Quận Sơn Trà', 3900000, 25, 1, 'Wi-Fi/Internet\r\nChỗ để xe\r\nHệ thống PCCC\r\nGiao thông thuận tiện\r\nKhu vực an ninh trật tự', 'phong_6b098b2ebb13c.png', '0912344321', 'con_trong', '2026-11-27 13:52:46'),
(9, 'Phòng trọ Ngọc Phương Linh', 'Huỳnh Văn Nghệ, Phường Ngũ Hành Sơn, Quận Ngũ Hành Sơn, Phường Ngũ Hành Sơn, Quận Ngũ Hành Sơn', 'Quận Ngũ Hành Sơn', 3200000, 25, 1, 'Wi-Fi/Internet\r\nChỗ để xe\r\nHệ thống PCCC\r\nGiao thông thuận tiện\r\nKhu vực an ninh trật tự', 'phong_6b098e27b7391.png', '', 'da_thue', '2026-11-27 14:05:27'),
(10, 'Phòng trọ Khánh Linh', 'Liên Chiểu, Phường Liên Chiểu, Quận Liên Chiểu, Quận Liên Chiểu', 'Quận Liên Chiểu', 2600000, 20, 1, 'chưa nội thất, Cho xe điện, nuôi thú cưng', 'phong_6b0996db78af6.png', '0987654331', 'con_trong', '2026-11-27 14:42:35');

-- --------------------------------------------------------

ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

ALTER TABLE `dat_phong`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_dat_phong_phong` (`phong_id`);

ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ip_time` (`ip`,`attempted_at`);

ALTER TABLE `phong_tro`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

ALTER TABLE `dat_phong`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

ALTER TABLE `login_attempts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `phong_tro`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

ALTER TABLE `dat_phong`
  ADD CONSTRAINT `fk_dat_phong_phong` FOREIGN KEY (`phong_id`) REFERENCES `phong_tro` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
