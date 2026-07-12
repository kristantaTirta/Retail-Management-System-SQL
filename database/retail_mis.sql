-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 11, 2026 at 10:11 PM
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
-- Database: `retail_mis`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `GetAllCustomers` ()   BEGIN
    SELECT * FROM customers;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `GetAllProducts` ()   BEGIN
    SELECT * FROM products;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `description`, `created_at`) VALUES
(1, 'Laptop', 'Kategori Laptop', '2026-07-11 19:01:53'),
(2, 'Smartphone', 'Kategori Smartphone', '2026-07-11 19:01:53'),
(3, 'Aksesoris', 'Kategori Aksesoris', '2026-07-11 19:01:53');

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `membership` enum('Silver','Gold','Platinum') DEFAULT 'Silver'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`customer_id`, `customer_name`, `phone`, `email`, `address`, `created_at`, `membership`) VALUES
(1, 'Kristanta Tirta', '081234567890', 'kristanta@email.com', 'Bekasi', '2026-07-11 19:03:11', 'Silver'),
(2, 'Budi Santoso', '082345678901', 'budi@email.com', 'Jakarta', '2026-07-11 19:03:11', 'Silver'),
(3, 'Andi Wijaya', '083456789012', 'andi@email.com', 'Bandung', '2026-07-11 19:03:11', 'Silver');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `product_name` varchar(150) NOT NULL,
  `sku` varchar(50) DEFAULT NULL,
  `purchase_price` decimal(12,2) NOT NULL,
  `selling_price` decimal(12,2) NOT NULL,
  `stock` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('Active','Inactive') DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `category_id`, `supplier_id`, `product_name`, `sku`, `purchase_price`, `selling_price`, `stock`, `created_at`, `status`) VALUES
(1, 1, 1, 'Asus ROG Strix G16', 'LP001', 18000000.00, 20000000.00, 10, '2026-07-11 19:03:46', 'Active'),
(2, 2, 2, 'Samsung Galaxy S25', 'SP001', 12000000.00, 13500000.00, 20, '2026-07-11 19:03:46', 'Active'),
(3, 3, 3, 'Logitech G102', 'AK001', 180000.00, 250000.00, 51, '2026-07-11 19:03:46', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `purchase_id` int(11) NOT NULL,
  `purchase_number` varchar(30) DEFAULT NULL,
  `supplier_id` int(11) NOT NULL,
  `purchase_date` datetime DEFAULT current_timestamp(),
  `total_amount` decimal(12,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchases`
--

INSERT INTO `purchases` (`purchase_id`, `purchase_number`, `supplier_id`, `purchase_date`, `total_amount`) VALUES
(1, 'PO-20260711-001', 1, '2026-07-11 12:08:43', 36000000.00),
(2, NULL, 3, '2026-07-11 12:56:43', 360000.00);

-- --------------------------------------------------------

--
-- Table structure for table `purchase_details`
--

CREATE TABLE `purchase_details` (
  `purchase_detail_id` int(11) NOT NULL,
  `purchase_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `purchase_price` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchase_details`
--

INSERT INTO `purchase_details` (`purchase_detail_id`, `purchase_id`, `product_id`, `quantity`, `purchase_price`, `subtotal`) VALUES
(1, 1, 1, 2, 18000000.00, 36000000.00),
(2, 2, 3, 2, 180000.00, 360000.00);

--
-- Triggers `purchase_details`
--
DELIMITER $$
CREATE TRIGGER `trg_add_stock` AFTER INSERT ON `purchase_details` FOR EACH ROW BEGIN
    UPDATE products
    SET stock = stock + NEW.quantity
    WHERE product_id = NEW.product_id;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `sales`
--

CREATE TABLE `sales` (
  `sale_id` int(11) NOT NULL,
  `invoice_number` varchar(30) DEFAULT NULL,
  `customer_id` int(11) NOT NULL,
  `sale_date` datetime DEFAULT current_timestamp(),
  `total_amount` decimal(12,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sales`
--

INSERT INTO `sales` (`sale_id`, `invoice_number`, `customer_id`, `sale_date`, `total_amount`) VALUES
(1, 'INV-20260711-001', 1, '2026-07-11 12:12:03', 20000000.00),
(2, NULL, 2, '2026-07-11 12:55:34', 250000.00);

-- --------------------------------------------------------

--
-- Table structure for table `sale_details`
--

CREATE TABLE `sale_details` (
  `sale_detail_id` int(11) NOT NULL,
  `sale_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `selling_price` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sale_details`
--

INSERT INTO `sale_details` (`sale_detail_id`, `sale_id`, `product_id`, `quantity`, `selling_price`, `subtotal`) VALUES
(1, 1, 1, 1, 20000000.00, 20000000.00),
(2, 2, 3, 1, 250000.00, 250000.00);

--
-- Triggers `sale_details`
--
DELIMITER $$
CREATE TRIGGER `trg_reduce_stock` AFTER INSERT ON `sale_details` FOR EACH ROW BEGIN
    UPDATE products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `supplier_id` int(11) NOT NULL,
  `supplier_name` varchar(100) NOT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `company_code` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`supplier_id`, `supplier_name`, `contact_person`, `phone`, `email`, `address`, `created_at`, `company_code`) VALUES
(1, 'PT Asus Indonesia', 'Andi', '081111111111', 'asus@email.com', 'Jakarta', '2026-07-11 19:02:20', 'SUP-001'),
(2, 'PT Samsung Indonesia', 'Budi', '082222222222', 'samsung@email.com', 'Jakarta', '2026-07-11 19:02:20', 'SUP-002'),
(3, 'PT Logitech Indonesia', 'Candra', '083333333333', 'logitech@email.com', 'Bandung', '2026-07-11 19:02:20', 'SUP-003');

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_purchase_report`
-- (See below for the actual view)
--
CREATE TABLE `vw_purchase_report` (
`purchase_id` int(11)
,`supplier_name` varchar(100)
,`product_name` varchar(150)
,`quantity` int(11)
,`purchase_price` decimal(12,2)
,`subtotal` decimal(12,2)
,`purchase_date` datetime
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_sales_report`
-- (See below for the actual view)
--
CREATE TABLE `vw_sales_report` (
`sale_id` int(11)
,`customer_name` varchar(100)
,`product_name` varchar(150)
,`quantity` int(11)
,`selling_price` decimal(12,2)
,`subtotal` decimal(12,2)
,`sale_date` datetime
);

-- --------------------------------------------------------

--
-- Structure for view `vw_purchase_report`
--
DROP TABLE IF EXISTS `vw_purchase_report`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_purchase_report`  AS SELECT `p`.`purchase_id` AS `purchase_id`, `s`.`supplier_name` AS `supplier_name`, `pr`.`product_name` AS `product_name`, `pd`.`quantity` AS `quantity`, `pd`.`purchase_price` AS `purchase_price`, `pd`.`subtotal` AS `subtotal`, `p`.`purchase_date` AS `purchase_date` FROM (((`purchases` `p` join `suppliers` `s` on(`p`.`supplier_id` = `s`.`supplier_id`)) join `purchase_details` `pd` on(`p`.`purchase_id` = `pd`.`purchase_id`)) join `products` `pr` on(`pd`.`product_id` = `pr`.`product_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_sales_report`
--
DROP TABLE IF EXISTS `vw_sales_report`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_sales_report`  AS SELECT `s`.`sale_id` AS `sale_id`, `c`.`customer_name` AS `customer_name`, `p`.`product_name` AS `product_name`, `sd`.`quantity` AS `quantity`, `sd`.`selling_price` AS `selling_price`, `sd`.`subtotal` AS `subtotal`, `s`.`sale_date` AS `sale_date` FROM (((`sales` `s` join `customers` `c` on(`s`.`customer_id` = `c`.`customer_id`)) join `sale_details` `sd` on(`s`.`sale_id` = `sd`.`sale_id`)) join `products` `p` on(`sd`.`product_id` = `p`.`product_id`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`),
  ADD KEY `idx_customer_name` (`customer_name`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD UNIQUE KEY `sku` (`sku`),
  ADD KEY `fk_product_category` (`category_id`),
  ADD KEY `fk_product_supplier` (`supplier_id`),
  ADD KEY `idx_product_name` (`product_name`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`purchase_id`),
  ADD UNIQUE KEY `purchase_number` (`purchase_number`),
  ADD KEY `fk_purchase_supplier` (`supplier_id`);

--
-- Indexes for table `purchase_details`
--
ALTER TABLE `purchase_details`
  ADD PRIMARY KEY (`purchase_detail_id`),
  ADD KEY `fk_purchase_details_purchase` (`purchase_id`),
  ADD KEY `fk_purchase_details_product` (`product_id`);

--
-- Indexes for table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`sale_id`),
  ADD UNIQUE KEY `invoice_number` (`invoice_number`),
  ADD KEY `fk_sales_customer` (`customer_id`);

--
-- Indexes for table `sale_details`
--
ALTER TABLE `sale_details`
  ADD PRIMARY KEY (`sale_detail_id`),
  ADD KEY `fk_sale_details_sale` (`sale_id`),
  ADD KEY `fk_sale_details_product` (`product_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`supplier_id`),
  ADD KEY `idx_supplier_name` (`supplier_name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `purchase_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `purchase_details`
--
ALTER TABLE `purchase_details`
  MODIFY `purchase_detail_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sales`
--
ALTER TABLE `sales`
  MODIFY `sale_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sale_details`
--
ALTER TABLE `sale_details`
  MODIFY `sale_detail_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `supplier_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_product_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
  ADD CONSTRAINT `fk_product_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`);

--
-- Constraints for table `purchases`
--
ALTER TABLE `purchases`
  ADD CONSTRAINT `fk_purchase_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`);

--
-- Constraints for table `purchase_details`
--
ALTER TABLE `purchase_details`
  ADD CONSTRAINT `fk_purchase_details_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  ADD CONSTRAINT `fk_purchase_details_purchase` FOREIGN KEY (`purchase_id`) REFERENCES `purchases` (`purchase_id`);

--
-- Constraints for table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `fk_sales_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`);

--
-- Constraints for table `sale_details`
--
ALTER TABLE `sale_details`
  ADD CONSTRAINT `fk_sale_details_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  ADD CONSTRAINT `fk_sale_details_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`sale_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
