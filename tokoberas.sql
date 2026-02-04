/*
Navicat MySQL Data Transfer

Source Server         : localhost_3306
Source Server Version : 50505
Source Host           : localhost:3306
Source Database       : tokoberas

Target Server Type    : MYSQL
Target Server Version : 50505
File Encoding         : 65001

Date: 2026-02-04 11:59:30
*/

SET FOREIGN_KEY_CHECKS=0;
-- ----------------------------
-- Table structure for `akses`
-- ----------------------------
DROP TABLE IF EXISTS `akses`;
CREATE TABLE `akses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `email` varchar(100) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `akses_menu` text NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of akses
-- ----------------------------
INSERT INTO `akses` VALUES ('1', 'admin@softkita.co.id', 'Admin', '[\"dashboard\",\"cabang\",\"pengguna\",\"akses\",\"kategori\",\"barang\",\"suplier\",\"customer\",\"purchase order\",\"sales order\",\"incoming\",\"outgoing\",\"retur\",\"stock\",\"produksi\",\"hutang\",\"piutang\",\"kas\"]', '2025-11-11 00:32:21', '2026-01-11 21:23:13');
INSERT INTO `akses` VALUES ('2', 'widodo.pratama@gmail.com', 'User Biasa', '[\"kategori\",\"barang\",\"sales order\"]', '2025-11-11 00:32:21', '2026-01-11 21:42:30');

-- ----------------------------
-- Table structure for `barang`
-- ----------------------------
DROP TABLE IF EXISTS `barang`;
CREATE TABLE `barang` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode` varchar(50) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `kategori_id` int(11) DEFAULT NULL,
  `berat_kg` int(11) DEFAULT 0,
  `harga_beli` int(11) DEFAULT 0,
  `harga_jual` int(11) DEFAULT 0,
  `harga_jual_kg` int(11) NOT NULL,
  `stok` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode` (`kode`),
  KEY `kategori_id` (`kategori_id`),
  KEY `idx_barang_kode` (`kode`),
  CONSTRAINT `barang_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of barang
-- ----------------------------
INSERT INTO `barang` VALUES ('1', 'B01', 'Gemar 50KG', '1', '50', '800000', '1000000', '20000', '0', '2025-11-11 01:42:26');
INSERT INTO `barang` VALUES ('2', 'B02', 'GJ 50KG', '1', '50', '800000', '1000000', '20000', '0', '2025-11-11 01:43:09');
INSERT INTO `barang` VALUES ('3', 'B03', 'Kwangi 50KG', '1', '50', '800000', '1000000', '20000', '0', '2025-11-11 01:43:49');
INSERT INTO `barang` VALUES ('4', 'C01', 'Beras HP 20KG', '2', '20', '300000', '450000', '22500', '0', '2025-11-11 01:44:57');
INSERT INTO `barang` VALUES ('5', 'B04', 'Saigon 50KG', '1', '50', '400000', '500000', '10000', '0', '2025-11-17 16:50:05');
INSERT INTO `barang` VALUES ('6', 'B05', 'Garut 50KG', '1', '50', '400000', '500000', '10000', '0', '2025-11-17 16:50:29');
INSERT INTO `barang` VALUES ('7', 'B06', 'KRM 50KG', '1', '50', '400000', '500000', '10000', '0', '2025-11-17 16:51:01');
INSERT INTO `barang` VALUES ('8', 'B07', 'Arwana 50KG', '1', '50', '400000', '500000', '10000', '0', '2025-11-17 16:51:32');
INSERT INTO `barang` VALUES ('9', 'B08', 'B. Wangi 5KG', '1', '5', '40000', '50000', '10000', '0', '2025-11-17 16:52:20');
INSERT INTO `barang` VALUES ('10', 'B09', 'Leon 50KG', '1', '50', '400000', '500000', '10000', '0', '2025-11-17 16:52:56');
INSERT INTO `barang` VALUES ('11', 'B10', 'Koshi 20KG', '1', '20', '180000', '200000', '10000', '0', '2025-11-17 16:53:23');
INSERT INTO `barang` VALUES ('12', 'B11', 'Oki 20KG', '1', '20', '180000', '200000', '10000', '0', '2025-11-17 16:54:33');
INSERT INTO `barang` VALUES ('13', 'B12', 'Jasmin Wangi 5KG', '1', '5', '40000', '50000', '10000', '0', '2025-11-17 16:55:06');
INSERT INTO `barang` VALUES ('14', 'B13', 'Punjab 5KG', '1', '5', '40000', '50000', '10000', '0', '2025-11-17 16:55:48');
INSERT INTO `barang` VALUES ('15', 'B14', 'Old Malai 5KG', '1', '5', '40000', '50000', '10000', '0', '2025-11-17 16:56:21');
INSERT INTO `barang` VALUES ('16', 'B15', 'Diabetes 5KG', '1', '5', '40000', '50000', '10000', '0', '2025-11-17 16:56:44');
INSERT INTO `barang` VALUES ('17', 'B16', 'ORG Beras Merah 2KG', '1', '2', '19000', '20000', '10000', '0', '2025-11-17 16:57:20');
INSERT INTO `barang` VALUES ('18', 'B17', 'ORG Mix 2KG', '1', '2', '19000', '20000', '10000', '0', '2025-11-17 16:57:57');
INSERT INTO `barang` VALUES ('19', 'B18', 'ORG Beras Hitam 2KG', '1', '2', '19000', '20000', '10000', '0', '2025-11-17 16:58:33');
INSERT INTO `barang` VALUES ('20', 'B19', 'ORG Pw 2KG', '1', '2', '19000', '20000', '10000', '0', '2025-11-17 16:59:01');
INSERT INTO `barang` VALUES ('21', 'B20', 'ORG Ramos 2KG', '1', '2', '19000', '20000', '10000', '0', '2025-11-17 16:59:34');
INSERT INTO `barang` VALUES ('22', 'C02', 'Beras Gajah 20KG', '2', '20', '180000', '200000', '10000', '0', '2025-11-17 17:48:29');
INSERT INTO `barang` VALUES ('23', 'C03', 'Beras Kembang 25KG', '2', '25', '300000', '400000', '9000', '0', '2025-11-18 11:16:53');
INSERT INTO `barang` VALUES ('24', 'C04', 'Beras Singa 25KG', '2', '25', '400000', '500000', '12000', '0', '2025-11-18 13:38:45');
INSERT INTO `barang` VALUES ('25', 'C05', 'Beras Sawah 25KG', '2', '25', '400000', '500000', '12000', '0', '2025-11-19 07:14:05');
INSERT INTO `barang` VALUES ('26', 'C06', 'Beras Leon 50KG', '2', '50', '400000', '500000', '12000', '0', '2025-11-19 10:55:21');
INSERT INTO `barang` VALUES ('27', 'C07', 'Beras Koshi 20KG', '2', '20', '400000', '500000', '12000', '0', '2025-11-19 10:56:00');

-- ----------------------------
-- Table structure for `cabang`
-- ----------------------------
DROP TABLE IF EXISTS `cabang`;
CREATE TABLE `cabang` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode` varchar(20) NOT NULL,
  `cabang` varchar(100) NOT NULL,
  `alamat` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode` (`kode`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of cabang
-- ----------------------------
INSERT INTO `cabang` VALUES ('1', 'G001', 'Gudang Utama', 'Jakarta', '2025-11-11 01:00:43');
INSERT INTO `cabang` VALUES ('7', 'G002', 'Tokopedia', 'Online', '2025-11-18 22:52:48');
INSERT INTO `cabang` VALUES ('8', 'G003', 'Shopee', 'Online', '2025-11-19 06:09:09');

-- ----------------------------
-- Table structure for `customer`
-- ----------------------------
DROP TABLE IF EXISTS `customer`;
CREATE TABLE `customer` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode` varchar(50) DEFAULT NULL,
  `nama` varchar(150) NOT NULL,
  `alamat` text DEFAULT NULL,
  `telpon` varchar(30) DEFAULT NULL,
  `kontak` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode` (`kode`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of customer
-- ----------------------------
INSERT INTO `customer` VALUES ('1', 'CUS001', 'Penjualan Langsung', 'Muara Karang', '0', 'Rehan/Asih', '2026-02-04 11:01:05');
INSERT INTO `customer` VALUES ('2', 'CUS002', 'Tokopedia', 'Online', '0', '0', '2026-02-04 11:58:16');
INSERT INTO `customer` VALUES ('3', 'CUS003', 'Shopee', 'Online', '0', '0', '2026-02-04 11:58:19');

-- ----------------------------
-- Table structure for `hutang`
-- ----------------------------
DROP TABLE IF EXISTS `hutang`;
CREATE TABLE `hutang` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `supplier_id` int(11) NOT NULL,
  `po_id` int(11) NOT NULL,
  `incoming_id` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `jatuh_tempo` date NOT NULL,
  `total_hutang` int(11) NOT NULL,
  `sisa_hutang` int(11) NOT NULL,
  `status` enum('Belum Lunas','Lunas') DEFAULT 'Belum Lunas',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of hutang
-- ----------------------------
INSERT INTO `hutang` VALUES ('1', '1', '1', '1', '2026-02-04', '2026-02-11', '800000', '800000', 'Belum Lunas', '2026-02-04 10:57:00');
INSERT INTO `hutang` VALUES ('2', '1', '2', '2', '2026-02-04', '2026-02-11', '40000000', '40000000', 'Belum Lunas', '2026-02-04 11:28:28');

-- ----------------------------
-- Table structure for `hutang_pembayaran`
-- ----------------------------
DROP TABLE IF EXISTS `hutang_pembayaran`;
CREATE TABLE `hutang_pembayaran` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `hutang_id` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `jumlah` int(11) NOT NULL,
  `catatan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of hutang_pembayaran
-- ----------------------------

-- ----------------------------
-- Table structure for `incoming`
-- ----------------------------
DROP TABLE IF EXISTS `incoming`;
CREATE TABLE `incoming` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode` varchar(50) DEFAULT NULL,
  `po_id` int(11) NOT NULL,
  `cabang_id` int(11) NOT NULL,
  `tanggal` date DEFAULT NULL,
  `jatuh_tempo` date DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_by` int(11) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'Draft',
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode` (`kode`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of incoming
-- ----------------------------
INSERT INTO `incoming` VALUES ('2', 'IN/2026/02/001', '2', '1', '2026-02-04', '2026-02-11', '40000000', '2026-02-04 11:28:28', '1', 'Received');

-- ----------------------------
-- Table structure for `incoming_item`
-- ----------------------------
DROP TABLE IF EXISTS `incoming_item`;
CREATE TABLE `incoming_item` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `incoming_id` int(11) NOT NULL,
  `po_item_id` int(11) NOT NULL,
  `barang_id` int(11) NOT NULL,
  `qty` int(11) DEFAULT NULL,
  `harga` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of incoming_item
-- ----------------------------
INSERT INTO `incoming_item` VALUES ('3', '2', '3', '8', '100', '400000');

-- ----------------------------
-- Table structure for `kas`
-- ----------------------------
DROP TABLE IF EXISTS `kas`;
CREATE TABLE `kas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `rekening_id` int(11) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `jenis` enum('IN','OUT') DEFAULT NULL,
  `nominal` int(11) DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `rekening_id` (`rekening_id`),
  CONSTRAINT `kas_ibfk_1` FOREIGN KEY (`rekening_id`) REFERENCES `rekening` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of kas
-- ----------------------------

-- ----------------------------
-- Table structure for `kategori`
-- ----------------------------
DROP TABLE IF EXISTS `kategori`;
CREATE TABLE `kategori` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nama` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of kategori
-- ----------------------------
INSERT INTO `kategori` VALUES ('1', 'Beras Bahan Baku', '2025-11-11 01:19:10');
INSERT INTO `kategori` VALUES ('2', 'Beras Campuran', '2025-11-11 01:19:23');

-- ----------------------------
-- Table structure for `outgoing`
-- ----------------------------
DROP TABLE IF EXISTS `outgoing`;
CREATE TABLE `outgoing` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `so_id` int(11) DEFAULT NULL,
  `kode` varchar(50) NOT NULL,
  `tanggal` date NOT NULL,
  `po_customer` varchar(100) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `cabang_id` int(11) NOT NULL,
  `jenis` enum('SO','Direct') NOT NULL,
  `payment_type` enum('Cash','Credit') NOT NULL,
  `jatuh_tempo` date DEFAULT NULL,
  `total` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `customer_id` (`customer_id`),
  KEY `cabang_id` (`cabang_id`),
  CONSTRAINT `outgoing_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`id`) ON DELETE SET NULL,
  CONSTRAINT `outgoing_ibfk_2` FOREIGN KEY (`cabang_id`) REFERENCES `cabang` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ----------------------------
-- Records of outgoing
-- ----------------------------
INSERT INTO `outgoing` VALUES ('8', null, 'OUT-20260204-112857', '2026-02-04', null, '1', '1', 'Direct', 'Cash', '2026-02-11', '500000', '2026-02-04 11:28:57', '2026-02-04 11:28:57');

-- ----------------------------
-- Table structure for `outgoing_item`
-- ----------------------------
DROP TABLE IF EXISTS `outgoing_item`;
CREATE TABLE `outgoing_item` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `outgoing_id` int(11) NOT NULL,
  `barang_id` int(11) NOT NULL,
  `satuan` enum('Karung','Kg') NOT NULL,
  `qty` int(11) NOT NULL,
  `harga` int(11) NOT NULL,
  `subtotal` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `outgoing_id` (`outgoing_id`),
  KEY `barang_id` (`barang_id`),
  CONSTRAINT `outgoing_item_ibfk_1` FOREIGN KEY (`outgoing_id`) REFERENCES `outgoing` (`id`) ON DELETE CASCADE,
  CONSTRAINT `outgoing_item_ibfk_2` FOREIGN KEY (`barang_id`) REFERENCES `barang` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ----------------------------
-- Records of outgoing_item
-- ----------------------------
INSERT INTO `outgoing_item` VALUES ('2', '8', '8', 'Karung', '1', '500000', '500000', '2026-02-04 11:28:57', '2026-02-04 11:28:57');

-- ----------------------------
-- Table structure for `pengguna`
-- ----------------------------
DROP TABLE IF EXISTS `pengguna`;
CREATE TABLE `pengguna` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `wa` varchar(30) DEFAULT NULL,
  `status` enum('aktif','tidak aktif') DEFAULT 'aktif',
  `level` varchar(50) DEFAULT NULL,
  `cabang_id` int(11) DEFAULT NULL,
  `remember_token` varchar(200) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_expire` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `cabang_id` (`cabang_id`),
  KEY `idx_pengguna_email` (`email`),
  CONSTRAINT `pengguna_ibfk_1` FOREIGN KEY (`cabang_id`) REFERENCES `cabang` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of pengguna
-- ----------------------------
INSERT INTO `pengguna` VALUES ('4', 'tom.fuad@gmail.com', '$2y$10$D2QTZSD2BiYvjIL5d1WQZOKV05BLTRO.XdfyE8ndm4fuz4xC//v4S', 'tompy', '087849861206', 'aktif', 'admin', null, null, '2025-11-18 10:14:58', null, null);
INSERT INTO `pengguna` VALUES ('5', 'lm@gmail.com', '$2y$10$kXJ4YTKweaqCX4.rBxV/8u4k94aNuFhEqga4F7g4otNtXHWi24TzK', 'lm', '087849861206', 'aktif', 'admin', null, '2ab05f4a7f12c3249b45918cc8df0f030a5623a6fb9665e8ab27ed9f1ce7526b', '2025-11-18 10:34:14', null, null);
INSERT INTO `pengguna` VALUES ('6', 'user@gmail.com', '$2y$10$i7Af9KYtzWXDZJ3JY4tjbOsaFhyfhokAB9jSLgnASt5nChfahYvz6', 'user', '', 'aktif', 'User Biasa', null, null, '2026-01-11 21:37:35', null, null);

-- ----------------------------
-- Table structure for `piutang`
-- ----------------------------
DROP TABLE IF EXISTS `piutang`;
CREATE TABLE `piutang` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `customer_id` int(11) NOT NULL,
  `so_id` int(11) DEFAULT NULL,
  `outgoing_id` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `jatuh_tempo` date NOT NULL,
  `total_piutang` int(11) NOT NULL,
  `sisa_piutang` int(11) NOT NULL,
  `status` enum('Belum Lunas','Lunas') DEFAULT 'Belum Lunas',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of piutang
-- ----------------------------
INSERT INTO `piutang` VALUES ('1', '1', null, '4', '2026-02-04', '2026-02-11', '500000', '500000', 'Belum Lunas', '2026-02-04 11:01:37');
INSERT INTO `piutang` VALUES ('2', '1', null, '8', '2026-02-04', '2026-02-11', '500000', '500000', 'Belum Lunas', '2026-02-04 11:28:57');

-- ----------------------------
-- Table structure for `piutang_pembayaran`
-- ----------------------------
DROP TABLE IF EXISTS `piutang_pembayaran`;
CREATE TABLE `piutang_pembayaran` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `piutang_id` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `jumlah` int(11) NOT NULL,
  `catatan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of piutang_pembayaran
-- ----------------------------

-- ----------------------------
-- Table structure for `produksi`
-- ----------------------------
DROP TABLE IF EXISTS `produksi`;
CREATE TABLE `produksi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cabang_id` int(11) NOT NULL DEFAULT 1,
  `tanggal` date NOT NULL,
  `tanggal_produksi` datetime NOT NULL,
  `tanggal_selesai` datetime NOT NULL,
  `produksi_master_id` int(11) NOT NULL,
  `batch` int(11) NOT NULL,
  `jumlah_tujuan` int(11) NOT NULL,
  `jumlah_tujuan_kg` int(11) NOT NULL DEFAULT 0,
  `status` enum('permintaan','diproduksi','selesai') NOT NULL DEFAULT 'permintaan',
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `produksi_master_id` (`produksi_master_id`),
  CONSTRAINT `produksi_ibfk_1` FOREIGN KEY (`produksi_master_id`) REFERENCES `produksi_master` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ----------------------------
-- Records of produksi
-- ----------------------------

-- ----------------------------
-- Table structure for `produksi_detail`
-- ----------------------------
DROP TABLE IF EXISTS `produksi_detail`;
CREATE TABLE `produksi_detail` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `produksi_id` int(11) NOT NULL,
  `bahan_id` int(11) NOT NULL,
  `jenis` varchar(100) NOT NULL,
  `jumlah_karung` int(11) NOT NULL,
  `jumlah_kg` decimal(10,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id`),
  KEY `produksi_id` (`produksi_id`),
  KEY `bahan_id` (`bahan_id`),
  CONSTRAINT `produksi_detail_ibfk_1` FOREIGN KEY (`produksi_id`) REFERENCES `produksi` (`id`) ON DELETE CASCADE,
  CONSTRAINT `produksi_detail_ibfk_2` FOREIGN KEY (`bahan_id`) REFERENCES `barang` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ----------------------------
-- Records of produksi_detail
-- ----------------------------

-- ----------------------------
-- Table structure for `produksi_master`
-- ----------------------------
DROP TABLE IF EXISTS `produksi_master`;
CREATE TABLE `produksi_master` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `produk_id` int(11) NOT NULL,
  `jumlah_tujuan` int(11) NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `produk_id` (`produk_id`),
  CONSTRAINT `produksi_master_ibfk_1` FOREIGN KEY (`produk_id`) REFERENCES `barang` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of produksi_master
-- ----------------------------
INSERT INTO `produksi_master` VALUES ('1', '4', '35', '1 batch 35 Karung', '2025-11-17 17:40:27');
INSERT INTO `produksi_master` VALUES ('7', '22', '25', '1 batch 25 karung', '2025-11-18 07:59:05');
INSERT INTO `produksi_master` VALUES ('8', '23', '38', 'Jadi 38 Karung 25KG', '2025-11-18 11:19:34');
INSERT INTO `produksi_master` VALUES ('9', '24', '4', 'Jadi 4 Karung 25KG', '2025-11-18 13:40:05');
INSERT INTO `produksi_master` VALUES ('10', '25', '1', '1 Karung 25KG', '2025-11-19 07:15:19');

-- ----------------------------
-- Table structure for `produksi_master_bahan`
-- ----------------------------
DROP TABLE IF EXISTS `produksi_master_bahan`;
CREATE TABLE `produksi_master_bahan` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `produksi_master_id` int(11) NOT NULL,
  `bahan_id` int(11) NOT NULL,
  `jumlah_karung` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `produksi_master_id` (`produksi_master_id`),
  KEY `bahan_id` (`bahan_id`),
  CONSTRAINT `produksi_master_bahan_ibfk_1` FOREIGN KEY (`produksi_master_id`) REFERENCES `produksi_master` (`id`),
  CONSTRAINT `produksi_master_bahan_ibfk_2` FOREIGN KEY (`bahan_id`) REFERENCES `barang` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of produksi_master_bahan
-- ----------------------------
INSERT INTO `produksi_master_bahan` VALUES ('1', '1', '1', '10');
INSERT INTO `produksi_master_bahan` VALUES ('2', '1', '2', '3');
INSERT INTO `produksi_master_bahan` VALUES ('3', '1', '3', '5');
INSERT INTO `produksi_master_bahan` VALUES ('12', '7', '6', '3');
INSERT INTO `produksi_master_bahan` VALUES ('13', '7', '5', '7');
INSERT INTO `produksi_master_bahan` VALUES ('14', '8', '8', '5');
INSERT INTO `produksi_master_bahan` VALUES ('15', '8', '6', '5');
INSERT INTO `produksi_master_bahan` VALUES ('16', '8', '7', '5');
INSERT INTO `produksi_master_bahan` VALUES ('17', '8', '5', '4');
INSERT INTO `produksi_master_bahan` VALUES ('18', '9', '8', '1');
INSERT INTO `produksi_master_bahan` VALUES ('19', '9', '7', '1');
INSERT INTO `produksi_master_bahan` VALUES ('20', '10', '9', '5');

-- ----------------------------
-- Table structure for `produksi_master_item`
-- ----------------------------
DROP TABLE IF EXISTS `produksi_master_item`;
CREATE TABLE `produksi_master_item` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `master_id` int(11) NOT NULL,
  `bahan_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `master_id` (`master_id`),
  KEY `bahan_id` (`bahan_id`),
  CONSTRAINT `produksi_master_item_ibfk_1` FOREIGN KEY (`master_id`) REFERENCES `produksi_master` (`id`),
  CONSTRAINT `produksi_master_item_ibfk_2` FOREIGN KEY (`bahan_id`) REFERENCES `barang` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of produksi_master_item
-- ----------------------------

-- ----------------------------
-- Table structure for `purchase_order`
-- ----------------------------
DROP TABLE IF EXISTS `purchase_order`;
CREATE TABLE `purchase_order` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode` varchar(50) DEFAULT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `status` enum('Draft','Approved','Received') DEFAULT 'Received',
  `total` int(11) DEFAULT 0,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode` (`kode`),
  KEY `supplier_id` (`supplier_id`),
  CONSTRAINT `purchase_order_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of purchase_order
-- ----------------------------
INSERT INTO `purchase_order` VALUES ('2', 'PO/2026/02/001', '1', '2026-02-04', 'Received', '40000000', '0', '2026-02-04 11:28:11');

-- ----------------------------
-- Table structure for `purchase_order_item`
-- ----------------------------
DROP TABLE IF EXISTS `purchase_order_item`;
CREATE TABLE `purchase_order_item` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `po_id` int(11) DEFAULT NULL,
  `barang_id` int(11) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `qty_incoming` int(11) NOT NULL,
  `harga` int(11) DEFAULT NULL,
  `subtotal` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `po_id` (`po_id`),
  KEY `barang_id` (`barang_id`),
  CONSTRAINT `purchase_order_item_ibfk_1` FOREIGN KEY (`po_id`) REFERENCES `purchase_order` (`id`) ON DELETE CASCADE,
  CONSTRAINT `purchase_order_item_ibfk_2` FOREIGN KEY (`barang_id`) REFERENCES `barang` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of purchase_order_item
-- ----------------------------
INSERT INTO `purchase_order_item` VALUES ('3', '2', '8', '100', '100', '400000', '40000000');

-- ----------------------------
-- Table structure for `rekening`
-- ----------------------------
DROP TABLE IF EXISTS `rekening`;
CREATE TABLE `rekening` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nomor` varchar(50) DEFAULT NULL,
  `nama` varchar(100) DEFAULT NULL,
  `saldo_awal` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nomor` (`nomor`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of rekening
-- ----------------------------

-- ----------------------------
-- Table structure for `retur`
-- ----------------------------
DROP TABLE IF EXISTS `retur`;
CREATE TABLE `retur` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `outgoing_id` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `alasan` text DEFAULT NULL,
  `total_retur` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `outgoing_id` (`outgoing_id`),
  CONSTRAINT `retur_ibfk_1` FOREIGN KEY (`outgoing_id`) REFERENCES `outgoing` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of retur
-- ----------------------------

-- ----------------------------
-- Table structure for `retur_item`
-- ----------------------------
DROP TABLE IF EXISTS `retur_item`;
CREATE TABLE `retur_item` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `retur_id` int(11) NOT NULL,
  `barang_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `satuan` enum('Karung','Kg') NOT NULL,
  `harga` int(11) NOT NULL,
  `subtotal` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `retur_id` (`retur_id`),
  CONSTRAINT `retur_item_ibfk_1` FOREIGN KEY (`retur_id`) REFERENCES `retur` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of retur_item
-- ----------------------------

-- ----------------------------
-- Table structure for `sales_order`
-- ----------------------------
DROP TABLE IF EXISTS `sales_order`;
CREATE TABLE `sales_order` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode` varchar(50) NOT NULL,
  `po_customer` varchar(100) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `total` int(11) NOT NULL DEFAULT 0,
  `status` enum('Draft','Approved','Completed') DEFAULT 'Draft',
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode` (`kode`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of sales_order
-- ----------------------------
INSERT INTO `sales_order` VALUES ('2', 'SO260204587', '123', '1', '2026-02-04', '500000', 'Draft', '1', '2026-02-04 11:31:24');

-- ----------------------------
-- Table structure for `sales_order_item`
-- ----------------------------
DROP TABLE IF EXISTS `sales_order_item`;
CREATE TABLE `sales_order_item` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `so_id` int(11) NOT NULL,
  `barang_id` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `satuan` enum('karung','kg') NOT NULL DEFAULT 'karung',
  `harga` int(11) NOT NULL,
  `subtotal` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of sales_order_item
-- ----------------------------
INSERT INTO `sales_order_item` VALUES ('2', '2', '8', '1', 'karung', '500000', '500000');

-- ----------------------------
-- Table structure for `stok`
-- ----------------------------
DROP TABLE IF EXISTS `stok`;
CREATE TABLE `stok` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cabang_id` int(11) NOT NULL,
  `barang_id` int(11) NOT NULL,
  `qty_karung` int(11) DEFAULT 0,
  `qty_kg` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cabang_id` (`cabang_id`,`barang_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of stok
-- ----------------------------
INSERT INTO `stok` VALUES ('3', '1', '8', '99', '0');

-- ----------------------------
-- Table structure for `stok_cabang`
-- ----------------------------
DROP TABLE IF EXISTS `stok_cabang`;
CREATE TABLE `stok_cabang` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cabang_id` int(11) NOT NULL,
  `barang_id` int(11) NOT NULL,
  `qty_karung` decimal(10,2) DEFAULT 0.00,
  `qty_kg` decimal(10,2) DEFAULT 0.00,
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of stok_cabang
-- ----------------------------

-- ----------------------------
-- Table structure for `stok_history`
-- ----------------------------
DROP TABLE IF EXISTS `stok_history`;
CREATE TABLE `stok_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tanggal` date NOT NULL,
  `cabang_id` int(11) NOT NULL,
  `barang_id` int(11) NOT NULL,
  `stok_awal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `masuk` decimal(12,2) NOT NULL DEFAULT 0.00,
  `keluar` decimal(12,2) NOT NULL DEFAULT 0.00,
  `stok_akhir` decimal(12,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `cabang_id` (`cabang_id`),
  KEY `barang_id` (`barang_id`),
  CONSTRAINT `stok_history_ibfk_1` FOREIGN KEY (`cabang_id`) REFERENCES `cabang` (`id`),
  CONSTRAINT `stok_history_ibfk_2` FOREIGN KEY (`barang_id`) REFERENCES `barang` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of stok_history
-- ----------------------------

-- ----------------------------
-- Table structure for `supplier`
-- ----------------------------
DROP TABLE IF EXISTS `supplier`;
CREATE TABLE `supplier` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode` varchar(50) DEFAULT NULL,
  `nama` varchar(150) NOT NULL,
  `alamat` text DEFAULT NULL,
  `telpon` varchar(30) DEFAULT NULL,
  `kontak` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode` (`kode`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of supplier
-- ----------------------------
INSERT INTO `supplier` VALUES ('1', 'S-001', 'suppier 1', '', '', '', '2026-01-11 10:09:34');

-- ----------------------------
-- Table structure for `transfer_stok`
-- ----------------------------
DROP TABLE IF EXISTS `transfer_stok`;
CREATE TABLE `transfer_stok` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `from_cabang_id` int(11) NOT NULL,
  `to_cabang_id` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `barang_id` int(11) NOT NULL,
  `qty_karung` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of transfer_stok
-- ----------------------------

-- ----------------------------
-- Table structure for `tukar_faktur`
-- ----------------------------
DROP TABLE IF EXISTS `tukar_faktur`;
CREATE TABLE `tukar_faktur` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kepada_yth` varchar(255) NOT NULL,
  `keperluan` varchar(255) NOT NULL,
  `tanggal` date NOT NULL DEFAULT curdate(),
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of tukar_faktur
-- ----------------------------

-- ----------------------------
-- Table structure for `tukar_faktur_item`
-- ----------------------------
DROP TABLE IF EXISTS `tukar_faktur_item`;
CREATE TABLE `tukar_faktur_item` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tukar_faktur_id` int(11) NOT NULL,
  `outgoing_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `tukar_faktur_id` (`tukar_faktur_id`),
  KEY `outgoing_id` (`outgoing_id`),
  CONSTRAINT `tukar_faktur_item_ibfk_1` FOREIGN KEY (`tukar_faktur_id`) REFERENCES `tukar_faktur` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tukar_faktur_item_ibfk_2` FOREIGN KEY (`outgoing_id`) REFERENCES `outgoing` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- ----------------------------
-- Records of tukar_faktur_item
-- ----------------------------
