-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 04, 2024 at 02:09 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `car_rental`
--

-- --------------------------------------------------------

--
-- Table structure for table `cars`
--

CREATE TABLE `cars` (
  `id` int(3) NOT NULL,
  `car_name` varchar(30) NOT NULL,
  `brand_id` int(3) NOT NULL,
  `type_id` int(3) NOT NULL,
  `color` varchar(20) NOT NULL,
  `model` varchar(50) NOT NULL,
  `description` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `cars`
--

INSERT INTO `cars` (`id`, `car_name`, `brand_id`, `type_id`, `color`, `model`, `description`) VALUES
(1, 'camry 2021', 6, 4, 'Grey', '2021', 'The Toyota Camry 2021 offers a luxurious interior, featuring premium materials such as soft-touch plastics and leather-wrapped surfaces. The cabin is spacious and comfortable, with ample legroom and headroom for all passengers. The interior also features a modern infotainment system with advanced audio and navigation features, as well as several USB ports and Bluetooth connectivity.'),
(2, 'Lexus RX350', 1, 4, 'Black', '2017', 'The five-seat Lexus RX mid-size luxury SUV is available in gas RX 350 or hybrid RX 450h form. There’s also a performance-oriented F Sport model and a three-row L version that seats up to seven. All use a 3.5-liter V-6 engine, and the RX 450h adds electric motors.The RX 350 is available with front- or all-wheel drive. The RX 450h is all-wheel-drive only, with an electric motor driving the rear wheels.'),
(3, 'Honda Accord', 4, 4, 'Black', '2017', 'The Honda Accord is a series of automobiles manufactured by Honda since 1976, best known for its four-door sedan variant, which has been one of the best-selling cars in the United States since 1989. The 2025 Honda Accord offers generous space, standout fuel economy, and a comfortable ride, making it a practical choice for many drivers. It is available in various trims, including hybrid options, catering to a wide range of preferences and needs.'),
(4, 'Highlander', 1, 6, 'Brown', '2021', 'The 2021 Toyota Highlander is a well-reviewed SUV known for its smooth ride and fuel efficiency. For more detailed specifications and pricing, you can check sources like Cars.com and Edmunds.');

-- --------------------------------------------------------

--
-- Table structure for table `car_brands`
--

CREATE TABLE `car_brands` (
  `brand_id` int(3) NOT NULL,
  `brand_name` varchar(50) NOT NULL,
  `brand_image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `car_brands`
--

INSERT INTO `car_brands` (`brand_id`, `brand_name`, `brand_image`) VALUES
(1, 'Camry', 'Design/images/Camry 2021.jpg'),
(2, 'Highlander', 'Design/images/Highlander 2006.jpg'),
(3, 'Honda Accord', 'Design/images/Honda Accord.jpg'),
(4, 'Lexus RX350', 'Design/images/Lexus RX350.jpg'),
(5, 'T.Fortuner', 'Design/images/T. Fortuner.jpg'),
(6, 'Toyota Hilux', 'Design/images/Toyota Hilux 2021.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `car_types`
--

CREATE TABLE `car_types` (
  `type_id` int(3) NOT NULL,
  `type_label` varchar(50) NOT NULL,
  `type_description` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `car_types`
--

INSERT INTO `car_types` (`type_id`, `type_label`, `type_description`) VALUES
(1, 'Camry', 'Grey', '2021', 'The Toyota Camry 2021 offers a luxurious interior, featuring premium materials such as soft-touch plastics and leather-wrapped surfaces. The cabin is spacious and comfortable, with ample legroom and headroom for all passengers. The interior also features a modern infotainment system with advanced audio and navigation features, as well as several USB ports and Bluetooth connectivity.'),
(4, 'Lexus RX350', 'Black', '2017', 'The five-seat Lexus RX mid-size luxury SUV is available in gas RX 350 or hybrid RX 450h form. There’s also a performance-oriented F Sport model and a three-row L version that seats up to seven. All use a 3.5-liter V-6 engine, and the RX 450h adds electric motors.The RX 350 is available with front- or all-wheel drive. The RX 450h is all-wheel-drive only, with an electric motor driving the rear wheels.'),
(3, 'Honder Accord', 'Black', '2020', 'The Honda Accord is a series of automobiles manufactured by Honda since 1976, best known for its four-door sedan variant, which has been one of the best-selling cars in the United States since 1989. The 2025 Honda Accord offers generous space, standout fuel economy, and a comfortable ride, making it a practical choice for many drivers. It is available in various trims, including hybrid options, catering to a wide range of preferences and needs.');

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `client_id` int(10) NOT NULL,
  `full_name` varchar(30) NOT NULL,
  `client_email` varchar(100) NOT NULL,
  `client_phone` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`client_id`, `full_name`, `client_email`, `client_phone`) VALUES
(5, 'John Doe', 'john_doe@gmail.com', '0123456789');

-- --------------------------------------------------------

--
-- Table structure for table `reservations`
--

CREATE TABLE `reservations` (
  `reservation_id` int(10) NOT NULL,
  `client_id` int(10) NOT NULL,
  `car_id` int(3) NOT NULL,
  `pickup_date` date NOT NULL,
  `return_date` date NOT NULL,
  `pickup_location` varchar(50) NOT NULL,
  `return_location` varchar(50) NOT NULL,
  `canceled` tinyint(1) NOT NULL DEFAULT 0,
  `cancellation_reason` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `reservations`
--

INSERT INTO `reservations` (`reservation_id`, `client_id`, `car_id`, `pickup_date`, `return_date`, `pickup_location`, `return_location`, `canceled`, `cancellation_reason`) VALUES
(1, 1, 1, '2025-05-11', '2021-05-17', 'Mabushi', 'Mabushi', 0, NULL),
(2, 2, 3, '2025-04-30', '2021-05-06', 'Mabushi', 'Mabushi', 0, NULL),
(3, 3, 4, '2025-04-30', '2021-05-06', 'Mabushi', 'Mabushi', 1, 'I Changed my mind. Sorry'),
(4, 4, 4, '2025-04-29', '2021-05-02', 'Mabushi', 'Mabushi', 0, NULL),
(5, 5, 4, '2025-03-02', '2024-03-05', 'Mabushi', 'Mabushi', 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(5) NOT NULL,
  `username` varchar(20) NOT NULL,
  `user_email` varchar(50) NOT NULL,
  `full_name` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `group_id` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `user_email`, `full_name`, `password`, `group_id`) VALUES
(1, 'admin', 'admin.admin@gmail.com', 'Admin Admin', 'f7c3bc1d808e04732adf679965ccc34ca7ae3441', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `car_brands`
--
ALTER TABLE `car_brands`
  ADD PRIMARY KEY (`brand_id`);

--
-- Indexes for table `car_types`
--
ALTER TABLE `car_types`
  ADD PRIMARY KEY (`type_id`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`client_id`);

--
-- Indexes for table `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`reservation_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cars`
--
ALTER TABLE `cars`
  MODIFY `id` int(3) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `car_brands`
--
ALTER TABLE `car_brands`
  MODIFY `brand_id` int(3) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `car_types`
--
ALTER TABLE `car_types`
  MODIFY `type_id` int(3) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `client_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `reservations`
--
ALTER TABLE `reservations`
  MODIFY `reservation_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
