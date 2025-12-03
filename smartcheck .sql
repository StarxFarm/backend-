-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 03, 2025 at 05:29 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `smartcheck`
--

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

CREATE TABLE `branches` (
  `id` int UNSIGNED NOT NULL,
  `code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `city` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `province` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `open_hours` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `branches`
--

INSERT INTO `branches` (`id`, `code`, `name`, `address`, `city`, `province`, `phone`, `open_hours`, `created_at`) VALUES
(1, 'SC-MDN', 'SmartCheck HQ Madiun', 'Jl. Kutai No.5, Pandean, Kec. Taman', 'Kota Madiun', 'Jawa Timur', '0812-0000-0001', 'Senin - Minggu, 08:00 - 21:00', '2025-11-21 01:09:29'),
(2, 'SC-SBY', 'SmartCheck Surabaya', 'Jl. Contoh No.10', 'Surabaya', 'Jawa Timur', '0812-0000-0002', 'Senin - Minggu, 10:00 - 22:00', '2025-11-21 01:09:29');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int UNSIGNED NOT NULL,
  `category_id` int UNSIGNED NOT NULL,
  `branch_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `price` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `brand` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `specs` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stock` int DEFAULT '10',
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `branch_id`, `name`, `description`, `price`, `brand`, `specs`, `image`, `stock`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'OPPO Find X9', 'Flagship kamera 200MP, performa kencang untuk gaming dan fotografi. Tersedia resmi di SmartCheck.', 'Rp 14.999.000', 'OPPO', 'RAM 12GB • ROM 256GB • 200MP Camera • 4K 120fps • Battery 7500 mAh', 'https://fdn2.gsmarena.com/vv/pics/oppo/oppo-find-x9-pro-1.jpg', 15, 'active', '2025-11-21 01:09:29', '2025-12-02 07:52:11'),
(2, 1, 1, 'OPPO Find X9 Pro', 'Versi Pro dengan RAM lebih besar dan storage lega, cocok untuk power user dan konten kreator.', 'Rp 16.999.000', 'OPPO', 'RAM 16GB • ROM 512GB • 200MP Camera • Fast Charge 120W • IP68', 'https://images.pexels.com/photos/788946/pexels-photo-788946.jpeg?auto=compress&cs=tinysrgb&w=800', 10, 'active', '2025-11-21 01:09:29', '2025-11-21 01:09:29'),
(3, 1, 1, 'realme 15T 5G', 'HP gaming entry-level dengan desain stylish, cocok untuk anak muda dan gamer mobile.', 'Rp 3.699.000', 'realme', 'RAM 8GB • ROM 256GB • 5G • 120Hz Display • 5000 mAh', 'https://images.unsplash.com/photo-1580910051074-3eb694886505\r\n', 20, 'active', '2025-11-21 01:09:29', '2025-12-02 07:52:52'),
(4, 1, 2, 'Xiaomi 15T Series', 'Performa tinggi dengan harga terjangkau. Ideal untuk gaming dan multitasking.', 'Rp 5.499.000', 'Xiaomi', 'RAM 12GB • ROM 256GB • 67W Fast Charge • AMOLED 120Hz', 'https://images.pexels.com/photos/788946/pexels-photo-788946.jpeg?auto=compress&cs=tinysrgb&w=800', 18, 'active', '2025-11-21 01:09:29', '2025-11-21 01:09:29'),
(5, 2, 1, 'MacBook Air M2 13\"', 'Laptop tipis untuk kerja dan kuliah, baterai awet, performa cepat dengan chip M2.', 'Rp 16.999.000', 'Apple', 'Chip M2 • 8GB RAM • 256GB SSD • Retina Display 13\"', 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8', 5, 'active', '2025-11-21 01:09:29', '2025-12-02 08:04:19'),
(6, 3, 1, 'All-in-One PC 24\"', 'PC all-in-one hemat tempat untuk kantor, kasir, dan kebutuhan bisnis.', 'Rp 10.499.000', 'Generic', 'Intel Core i5 • 16GB RAM • 512GB SSD • Layar 24\" FHD', 'https://images.unsplash.com/photo-1587614382346-4ec70e388b28\r\n', 7, 'active', '2025-11-21 01:09:29', '2025-12-02 07:49:09'),
(7, 4, 2, 'Smart TV 55\" 4K', 'Smart TV dengan Google TV dan Dolby Vision, cocok untuk hiburan keluarga.', 'Rp 6.899.000', 'Generic', 'Panel 55\" • 4K • Dolby Vision • WiFi • Google TV', 'https://images.unsplash.com/photo-1582213782179-e0d53f98f2ca\r\n', 12, 'active', '2025-11-21 01:09:29', '2025-12-02 07:59:33');

-- --------------------------------------------------------

--
-- Table structure for table `product_categories`
--

CREATE TABLE `product_categories` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `icon` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_categories`
--

INSERT INTO `product_categories` (`id`, `name`, `slug`, `description`, `icon`, `created_at`) VALUES
(1, 'Gadget', 'gadget', 'Smartphone dan gadget lain', 'phone', '2025-11-21 01:09:29'),
(2, 'Laptop', 'laptop', 'Laptop untuk kerja dan gaming', 'laptop', '2025-11-21 01:09:29'),
(3, 'Computer', 'computer', 'PC dan All-in-One', 'desktop', '2025-11-21 01:09:29'),
(4, 'Electronics', 'electronics', 'TV, audio, dan elektronik lain', 'tv', '2025-11-21 01:09:29'),
(5, 'Accessories', 'accessories', 'Aksesoris gadget dan laptop', 'headphones', '2025-11-21 01:09:29'),
(6, 'Elc. Vehicle', 'elc-vehicle', 'Kendaraan listrik & aksesoris', 'scooter', '2025-11-21 01:09:29');

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` int UNSIGNED NOT NULL,
  `product_id` int UNSIGNED NOT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_primary` tinyint(1) DEFAULT '0',
  `sort_order` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `image_url`, `is_primary`, `sort_order`, `created_at`) VALUES
(1, 1, 'https://images.pexels.com/photos/404280/pexels-photo-404280.jpeg?auto=compress&cs=tinysrgb&w=800', 1, 1, '2025-11-21 01:09:29'),
(2, 1, 'https://images.pexels.com/photos/404280/pexels-photo-404280.jpeg?auto=compress&cs=tinysrgb&w=1200', 0, 2, '2025-11-21 01:09:29'),
(3, 5, 'https://images.pexels.com/photos/18105/pexels-photo.jpg?auto=compress&cs=tinysrgb&w=800', 1, 1, '2025-11-21 01:09:29');

-- --------------------------------------------------------

--
-- Table structure for table `promos`
--

CREATE TABLE `promos` (
  `id` int UNSIGNED NOT NULL,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `price` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` int UNSIGNED DEFAULT NULL,
  `product_id` int UNSIGNED DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `promos`
--

INSERT INTO `promos` (`id`, `title`, `description`, `price`, `category_id`, `product_id`, `image`, `start_date`, `end_date`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'OPPO Find X9 Series', '200MP Super Zoom • 4K 120fps • 7500 mAh Battery • Resmi di SmartCheck.', 'Rp 14.999.000', 1, 1, 'https://fdn2.gsmarena.com/vv/pics/oppo/oppo-find-x9-pro-1.jpg', '2025-11-01', '2025-11-30', 1, '2025-11-21 01:09:29', '2025-12-02 06:55:37'),
(2, 'realme 15T 5G', 'READY STOCK • 12GB + 256GB • Bundling Free Proteksi di SmartCheck.', 'Rp 3.699.000', 1, 3, 'https://images.unsplash.com/photo-1580910051074-3eb694886505\r\n', '2025-11-01', '2025-11-30', 1, '2025-11-21 01:09:29', '2025-12-02 07:35:43'),
(3, 'MacBook Air M2 Flash Sale', 'Diskon spesial untuk pelajar & mahasiswa di SmartCheck.', 'Rp 16.999.000', 2, 5, 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8\r\n', '2025-11-10', '2025-11-20', 1, '2025-11-21 01:09:29', '2025-12-02 07:47:15');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `created_at`) VALUES
(1, 'Admin', 'Admin sistem SmartCheck', '2025-11-21 01:09:29'),
(3, 'Customer', 'Pengguna / pelanggan', '2025-11-21 01:09:29');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int UNSIGNED NOT NULL,
  `role_id` int UNSIGNED NOT NULL,
  `branch_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role_id`, `branch_id`, `name`, `email`, `password_hash`, `phone`, `created_at`, `updated_at`) VALUES
(1, 1, 1, ' Admin', 'admin@smartcheck.id', '123123', '0812-1111-1111', '2025-11-21 01:09:29', '2025-11-29 02:57:13'),
(3, 3, NULL, 'Customer Demo', 'customer@smartcheck.id', '$2y$10$dummyhashcustomer', '0812-3333-3333', '2025-11-21 01:09:29', '2025-11-21 01:09:29'),
(13, 3, NULL, 'woke', 'bintang@gmail.com', '$2b$10$g8.q9DkmO6rv5541WpbN2eiEAaMACwFMzTzRWP51Kd1gE2kQNJg/O', NULL, '2025-11-29 03:27:18', '2025-11-29 03:27:18'),
(14, 3, NULL, 'bintang', 'bitnang@gmail.com', '$2b$10$8hR62jhzIVjkKgN8WZ8TPebYncKYxctirWLkRBVJ0QlPXinbPw392', NULL, '2025-11-29 04:36:05', '2025-11-29 04:36:05'),
(15, 1, NULL, 'admin', 'admin@smartcheck.com', '$2b$10$L.5ZKCwYvyZvDjOrD9roOu64JCC1.Ifmwsizgp/OpxoWrxQE8.v6K', NULL, '2025-11-29 04:45:28', '2025-11-29 04:45:28'),
(16, 3, NULL, 'bintang', 'bibibi@gmail.com', '$2b$10$sixxm7RXC644E.hceRKBn.s7fDll9H/beCcpTpV/hsEsxreR6NCUu', NULL, '2025-12-01 10:24:28', '2025-12-01 10:24:28'),
(17, 3, NULL, 'bintang', 'bibbi@gmail.com', '$2b$10$XaN84lQOEI/P78BzhXRCNOsAN87mzfzwhCWitGhefj1LZ.2xxH6OO', NULL, '2025-12-01 11:20:55', '2025-12-01 11:20:55'),
(18, 3, NULL, 'wi', 'bintan@gmail.com', '$2b$10$9hAKYl8D1y1hu4rpidvju.QBjtOv2LkItZNNS321.DBmEgZVlzIrC', NULL, '2025-12-01 11:22:03', '2025-12-01 11:22:03');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `branches`
--
ALTER TABLE `branches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_products_category` (`category_id`),
  ADD KEY `fk_products_branch` (`branch_id`);

--
-- Indexes for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_product_images_product` (`product_id`);

--
-- Indexes for table `promos`
--
ALTER TABLE `promos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_promos_category` (`category_id`),
  ADD KEY `fk_promos_product` (`product_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `fk_users_role` (`role_id`),
  ADD KEY `fk_users_branch` (`branch_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `branches`
--
ALTER TABLE `branches`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `product_categories`
--
ALTER TABLE `product_categories`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `promos`
--
ALTER TABLE `promos`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_branch` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`),
  ADD CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `product_categories` (`id`);

--
-- Constraints for table `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `fk_product_images_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `promos`
--
ALTER TABLE `promos`
  ADD CONSTRAINT `fk_promos_category` FOREIGN KEY (`category_id`) REFERENCES `product_categories` (`id`),
  ADD CONSTRAINT `fk_promos_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_branch` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`),
  ADD CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
