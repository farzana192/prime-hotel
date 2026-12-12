-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 12, 2026 at 06:44 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `hotel_reservation`
--

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `email`, `subject`, `message`, `created_at`) VALUES
(1, 'farzana', 'test@gmail.com', 'w', 'wkjwj jwwwhu susus', '2026-03-17 11:52:25'),
(2, 'farzana', 'test@gmail.com', 'sss', 'asijjsij inisjijdi sjisjisijjs sjxisjsis jssijisijsisijs sixjisjsijs sijisjixjixjsijsi. sijisjxixjxijsx. sshsusu', '2026-03-17 11:53:02'),
(3, 'd', 'test@gmail.com', 'b', 'problwm', '2026-03-20 08:50:47'),
(4, 'a', 'admin@hotel.com', 'hh', 'abcd', '2026-03-31 15:56:40'),
(5, 'gh', 'ghgh@gmail.com', 'gh', 'gh', '2026-04-08 16:03:06'),
(6, 'radia', 'radiasultana@gmail.com', 'abc', 'hey there', '2026-12-11 03:23:26');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `reservation_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` enum('credit_card','debit_card','cash','online') NOT NULL,
  `payment_status` enum('pending','completed','failed','refunded') DEFAULT 'pending',
  `transaction_id` varchar(100) DEFAULT NULL,
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `reservation_id`, `amount`, `payment_method`, `payment_status`, `transaction_id`, `payment_date`) VALUES
(3, 3, '100.00', 'online', 'completed', 'TXN17736017327062', '2026-03-15 19:08:52'),
(4, 4, '700.00', 'online', 'completed', 'TXN17736725788942', '2026-03-16 14:49:38'),
(5, 5, '200.00', 'credit_card', 'completed', 'TXN17969592868888', '2026-12-11 03:21:26'),
(6, 6, '300.00', 'cash', 'completed', 'REC17969701069472', '2026-12-11 06:21:46'),
(7, 7, '100.00', 'cash', 'completed', 'REC17969703597997', '2026-12-11 06:25:59');

-- --------------------------------------------------------

--
-- Table structure for table `reservations`
--

CREATE TABLE `reservations` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `check_in_date` date NOT NULL,
  `check_out_date` date NOT NULL,
  `guests` int(11) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` enum('pending','confirmed','cancelled','completed') DEFAULT 'pending',
  `special_requests` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reservations`
--

INSERT INTO `reservations` (`id`, `user_id`, `room_id`, `check_in_date`, `check_out_date`, `guests`, `total_amount`, `status`, `special_requests`, `created_at`) VALUES
(3, 3, 3, '2026-03-17', '2026-03-18', 1, '100.00', 'cancelled', '', '2026-03-15 19:08:52'),
(4, 1, 3, '2026-03-17', '2026-03-24', 1, '700.00', 'cancelled', 'a', '2026-03-16 14:49:38'),
(5, 8, 3, '2026-12-12', '2026-12-14', 1, '200.00', 'confirmed', '', '2026-12-11 03:21:26'),
(6, 7, 9, '2026-12-13', '2026-12-16', 1, '300.00', 'confirmed', '', '2026-12-11 06:21:46'),
(7, 8, 9, '2026-12-12', '2026-12-13', 1, '100.00', 'confirmed', '', '2026-12-11 06:25:59');

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `id` int(11) NOT NULL,
  `room_number` varchar(10) NOT NULL,
  `room_type_id` int(11) NOT NULL,
  `floor` int(11) DEFAULT NULL,
  `status` enum('available','occupied','maintenance') DEFAULT 'available',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`id`, `room_number`, `room_type_id`, `floor`, `status`, `created_at`) VALUES
(3, '1', 4, 1, 'available', '2026-03-15 18:07:04'),
(9, '2', 4, 1, 'available', '2026-12-11 06:17:22'),
(10, '3', 4, 1, 'available', '2026-12-11 06:30:41');

-- --------------------------------------------------------

--
-- Table structure for table `room_types`
--

CREATE TABLE `room_types` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `base_price` decimal(10,2) NOT NULL,
  `max_occupancy` int(11) NOT NULL,
  `amenities` text DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `room_types`
--

INSERT INTO `room_types` (`id`, `name`, `description`, `base_price`, `max_occupancy`, `amenities`, `image_url`, `created_at`) VALUES
(4, 'abc', 'a', '100.00', 1, '', '', '2026-03-15 18:06:18');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('customer','admin','receptionist') DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `email`, `phone`, `password`, `role`, `created_at`) VALUES
(1, 'Admin', 'User', 'admin@primehotel.com', '019875687758', '$2y$10$sMafcEcK6loxspZ3p6hp.O5wdUSh6bklx6cGOejVLjS43tzEnL4VO', 'admin', '2025-06-14 09:17:58'),
(2, 'Reception', 'Staff', 'receptionist@hotel.com', '01589756987', '$2y$10$Ou4QNLGrLyEbDwwEt2GKu.nPuKOelino.PDWo9u/BArOTrX.4zOhm', 'receptionist', '2025-06-29 15:29:59'),
(3, 'a', 'b', 'test@gmail.com', '', '$2y$10$GAJJo/Z8xhDcpCkAMTZMROA5EBIi1ROT/dKmBNKJbbjwrUljcKueu', 'customer', '2026-03-04 18:45:37'),
(7, 'Farzana', 'Rahman', 'farzana@hotel.com', '1234567890', '$2y$10$v0i4lhacRFhvRJrrM3s1cev7Vg8qaxg2/BdRl32Ici9fq4qq5eS.C', 'customer', '2026-04-09 04:06:05'),
(8, 'radia', 'sultana', 'radiaakhter@gmail.com', '1234567890', '$2y$10$GFAWskrKv9QlskYnw7b5TeKdOyuhABkozjYvFfcmUY.Lp4oc6EXSq', 'customer', '2026-12-10 16:47:42'),
(10, 'ayesha', 'akhter', 'ayesha@gmail.com', '1234567890', '$2y$10$dFEWAURA/l52l/qWwn3P2.98B1Aga//SnMv6.5MPb0dxtCHTtgONO', 'customer', '2026-12-11 05:32:07'),
(11, 'Rahim', 'Rahman', 'reception@primehotel.com', '01712123458', '$2y$10$bku.o1lyfQXUil3hyu.RSOit6fKLAsWqkYeNh.0n09C1rgyVOcQ3i', 'receptionist', '2026-12-11 06:12:50');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reservation_id` (`reservation_id`);

--
-- Indexes for table `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `room_id` (`room_id`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `room_number` (`room_number`),
  ADD KEY `room_type_id` (`room_type_id`);

--
-- Indexes for table `room_types`
--
ALTER TABLE `room_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `reservations`
--
ALTER TABLE `reservations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `rooms`
--
ALTER TABLE `rooms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `room_types`
--
ALTER TABLE `room_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`);

--
-- Constraints for table `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `reservations_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `reservations_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`);

--
-- Constraints for table `rooms`
--
ALTER TABLE `rooms`
  ADD CONSTRAINT `rooms_ibfk_1` FOREIGN KEY (`room_type_id`) REFERENCES `room_types` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
