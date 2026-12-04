-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 04, 2026 at 03:35 PM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pearls_app`
--

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `id` int(11) NOT NULL,
  `category` int(1) NOT NULL,
  `title` varchar(300) NOT NULL,
  `content` text DEFAULT NULL,
  `media` tinytext DEFAULT NULL,
  `userId` int(11) NOT NULL,
  `active` int(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`id`, `category`, `title`, `content`, `media`, `userId`, `active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Boots for every new Athlets', 'Kolmani Sports buys new boots for every of its athletes', 'medias/HhKLGdRROGu6kRfXoz8MNFPWene6OOwnZgaWMcLK.jpg', 1, 1, '2026-08-05 03:06:04', '2026-08-05 03:19:42'),
(2, 3, 'VC Cup', NULL, 'medias/ZxKoR6trashFsfIMZ7pFulfUJILvhbfhpugceesP.jpg', 1, 1, '2026-08-05 03:14:22', '2026-08-05 03:14:22'),
(3, 3, 'Sport Highlights', NULL, 'medias/PCpzZUXAFhS7dTIr7dJVNf5lNXLmFBHz7BB3mnBW.jpg', 1, 1, '2026-08-05 03:15:05', '2026-08-05 03:15:05');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `customerId` int(11) NOT NULL,
  `subject` tinytext NOT NULL,
  `message` text NOT NULL,
  `response` text DEFAULT NULL,
  `media` varchar(100) DEFAULT NULL,
  `status` int(1) NOT NULL DEFAULT 0,
  `restatus` int(1) NOT NULL DEFAULT 0,
  `userId` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `customerId`, `subject`, `message`, `response`, `media`, `status`, `restatus`, `userId`, `created_at`, `updated_at`) VALUES
(2, 10, '0', 'Hello', NULL, NULL, 0, 0, 2, '2026-06-25 18:12:00', '0000-00-00 00:00:00'),
(4, 4, 'Testing', 'Testing Notification', NULL, NULL, 0, 0, 5, '2026-09-19 11:57:23', '2026-09-19 11:57:23'),
(6, 3, 'Testing Again', 'Hello Good Morning', NULL, 'medias/dKj2nZ0KJuGLxexrbcHDtV3liChZbeDEGoxIHX29.jpg', 0, 0, 5, '2026-09-21 12:50:16', '2026-09-21 12:50:16');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(20) NOT NULL,
  `userId` int(20) NOT NULL,
  `ref` varchar(60) NOT NULL,
  `pickup` tinyint(1) NOT NULL DEFAULT 1,
  `address` tinytext DEFAULT NULL,
  `status` int(1) NOT NULL DEFAULT 0,
  `cancel` int(1) NOT NULL DEFAULT 0,
  `pickupname` varchar(200) DEFAULT NULL,
  `pickupphone` varchar(20) DEFAULT NULL,
  `courier` varchar(300) DEFAULT NULL,
  `courierphone` varchar(20) DEFAULT NULL,
  `payId` varchar(20) DEFAULT NULL,
  `payType` varchar(20) DEFAULT NULL,
  `file` varchar(100) DEFAULT NULL,
  `paymentref` varchar(50) DEFAULT NULL,
  `accessCode` varchar(50) DEFAULT NULL,
  `paystatus` int(1) DEFAULT NULL,
  `message` tinytext DEFAULT NULL,
  `date` date DEFAULT NULL,
  `uploaddate` date DEFAULT NULL,
  `approvedate` date DEFAULT NULL,
  `approverId` int(11) DEFAULT NULL,
  `refunded` int(1) NOT NULL DEFAULT 0,
  `refundeddate` date DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `userId`, `ref`, `pickup`, `address`, `status`, `cancel`, `pickupname`, `pickupphone`, `courier`, `courierphone`, `payId`, `payType`, `file`, `paymentref`, `accessCode`, `paystatus`, `message`, `date`, `uploaddate`, `approvedate`, `approverId`, `refunded`, `refundeddate`, `created_at`, `updated_at`) VALUES
(4, 8, '7464545566', 1, '', 0, 0, NULL, NULL, NULL, NULL, '0', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, '2026-06-06 14:17:55', '2026-09-03 17:42:25'),
(6, 10, '7464545568', 1, '', 1, 0, NULL, NULL, NULL, NULL, '0', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, '2026-06-08 14:25:29', '2026-09-03 17:42:35'),
(18, 4, 'pearls_5db54fdb36bb4a89f7bd7ab749960224', 1, NULL, 7, 0, NULL, NULL, NULL, NULL, '18', 'manual', 'evidences/xi3S5NQuNoJVVYeFFec0jzWWmG2m4rYAwbQOVjZ9.pdf', 'pearls_6adcb1eb86e57a64ce3bee068fb285e8', NULL, 1, NULL, '2026-10-31', '2026-10-31', NULL, NULL, 0, NULL, '2026-10-28 08:07:23', '2026-10-31 09:28:44'),
(20, 4, 'pearls_4b0fe8d3a612fc7a0f622b8471efca6f', 1, NULL, 0, 0, NULL, NULL, NULL, NULL, '6729947083', 'CARD', NULL, 'T152794465382287', 'zb02huizduza2qo', 1, NULL, '2026-11-04', NULL, '2026-11-04', 0, 0, NULL, '2026-11-04 16:28:14', '2026-11-04 16:31:55'),
(21, 4, 'pearls_7e1cb29ae5e5cfd98fe383b1dd258a69', 1, NULL, 0, 0, NULL, NULL, NULL, NULL, '6735967651', 'CARD', NULL, 'T593340940335555', 'ow4ksa3bllgc6sw', 1, 'Verification successful', '2026-11-06', NULL, '2026-11-06', 0, 0, NULL, '2026-11-05 11:00:16', '2026-11-06 10:55:50');

-- --------------------------------------------------------

--
-- Table structure for table `order_products`
--

CREATE TABLE `order_products` (
  `id` int(11) NOT NULL,
  `orderId` int(11) NOT NULL,
  `productId` int(11) NOT NULL,
  `price` decimal(50,2) NOT NULL DEFAULT 0.00,
  `quantity` int(11) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `order_products`
--

INSERT INTO `order_products` (`id`, `orderId`, `productId`, `price`, `quantity`, `created_at`, `updated_at`) VALUES
(1, 9, 17, '0.00', 1, '2026-09-03 07:34:13', '2026-09-03 07:34:13'),
(2, 9, 16, '0.00', 1, '2026-09-03 07:34:13', '2026-09-03 07:34:13'),
(3, 10, 17, '0.00', 1, '2026-09-05 05:17:36', '2026-09-05 05:17:36'),
(4, 10, 9, '0.00', 1, '2026-09-05 05:17:36', '2026-09-05 05:17:36'),
(5, 11, 8, '0.00', 1, '2026-09-05 05:18:41', '2026-09-05 05:18:41'),
(6, 11, 4, '0.00', 1, '2026-09-05 05:18:41', '2026-09-05 05:18:41'),
(7, 12, 8, '0.00', 1, '2026-09-07 07:10:54', '2026-09-07 07:10:54'),
(8, 12, 2, '0.00', 1, '2026-09-07 07:10:54', '2026-09-07 07:10:54'),
(9, 12, 18, '0.00', 1, '2026-09-07 07:10:54', '2026-09-07 07:10:54'),
(10, 13, 16, '0.00', 1, '2026-09-07 07:20:21', '2026-09-07 07:20:21'),
(11, 17, 14, '9490.00', 1, '2026-09-07 07:24:42', '2026-09-07 07:24:42'),
(12, 17, 15, '9490.00', 1, '2026-09-07 07:24:42', '2026-09-07 07:24:42'),
(13, 17, 17, '9490.00', 1, '2026-09-07 07:24:42', '2026-09-07 07:24:42'),
(14, 18, 18, '149000.50', 1, '2026-10-28 08:07:23', '2026-10-28 08:07:23'),
(15, 18, 20, '14900.00', 1, '2026-10-28 08:07:23', '2026-10-28 08:07:23'),
(16, 19, 10, '1000.00', 1, '2026-10-28 15:56:14', '2026-10-28 15:56:14'),
(17, 20, 17, '1000.00', 1, '2026-11-04 16:28:14', '2026-11-04 16:28:14'),
(18, 21, 1, '500.00', 1, '2026-11-05 11:00:16', '2026-11-05 11:00:16');

-- --------------------------------------------------------

--
-- Table structure for table `order_status`
--

CREATE TABLE `order_status` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `orderId` int(11) NOT NULL,
  `statusId` varchar(100) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `order_status`
--

INSERT INTO `order_status` (`id`, `userId`, `orderId`, `statusId`, `date`) VALUES
(1, 5, 17, '1', '2026-09-24 14:17:14'),
(2, 5, 17, '2', '2026-09-24 14:22:43'),
(3, 5, 17, '3', '2026-09-24 14:22:53'),
(4, 5, 17, '4', '2026-09-24 14:23:09'),
(5, 5, 17, '6', '2026-09-24 14:23:21'),
(6, 5, 17, '7', '2026-09-24 14:23:44'),
(7, 5, 17, '8', '2026-09-24 14:24:03'),
(8, 1, 18, '1', '2026-10-28 09:07:23'),
(9, 6, 19, '1', '2026-10-28 16:56:14'),
(10, 5, 18, '6', '2026-10-31 10:28:36'),
(11, 5, 18, '7', '2026-10-31 10:28:44'),
(12, 4, 20, '1', '2026-11-04 17:28:14'),
(13, 4, 21, '1', '2026-11-05 12:00:16');

-- --------------------------------------------------------

--
-- Table structure for table `passwordreset`
--

CREATE TABLE `passwordreset` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `email` varchar(120) NOT NULL,
  `code` varchar(300) NOT NULL,
  `verified` int(1) NOT NULL DEFAULT 0,
  `dateadded` datetime NOT NULL DEFAULT current_timestamp(),
  `datereset` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `active` int(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `passwordreset`
--

INSERT INTO `passwordreset` (`id`, `userId`, `email`, `code`, `verified`, `dateadded`, `datereset`, `active`) VALUES
(2, 6, 'mazaisafiyullahi@yahoo.com', 'ES94118351946111615115', 0, '2021-09-09 10:59:09', '2021-09-09 10:59:09', 1),
(3, 6, 'mazaisafiyullahi@yahoo.com', '35114166118316181105ES', 0, '2021-09-09 10:59:24', '2021-09-09 10:59:24', 1),
(5, 1, 'mazaisafiyullahi@yahoo.com', '44337744477838477754ES', 0, '2025-01-24 14:37:28', '2025-01-24 14:37:28', 1);

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `accessCode` varchar(100) DEFAULT NULL,
  `trxId` int(11) NOT NULL,
  `type` varchar(30) NOT NULL DEFAULT 'manual',
  `file` varchar(100) DEFAULT NULL,
  `ref` varchar(60) NOT NULL,
  `amount` int(20) NOT NULL,
  `itemId` int(11) NOT NULL COMMENT 'order id',
  `gatewayref` varchar(200) DEFAULT NULL COMMENT 'For Manual Payment, it is the teller number or file. For online payment, it is the gateway reference number',
  `status` int(1) NOT NULL DEFAULT 0,
  `date` date NOT NULL,
  `uploaddate` date DEFAULT NULL,
  `approvedate` date DEFAULT NULL,
  `approvedId` int(11) DEFAULT NULL,
  `refunded` int(1) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `userId`, `accessCode`, `trxId`, `type`, `file`, `ref`, `amount`, `itemId`, `gatewayref`, `status`, `date`, `uploaddate`, `approvedate`, `approvedId`, `refunded`, `created_at`, `updated_at`) VALUES
(2, 4, NULL, 0, 'manual', 'evidences/xGGiUDpBWQngU2La5ejHci2jeILASPeZ6DSobhhk.jpg', 'pearls_958e6955c154c4a9a3666cec2b313ac5', 28470, 17, NULL, 1, '2026-09-16', '2026-09-16', NULL, NULL, NULL, '2026-09-16 15:57:19', '2026-09-17 08:42:16');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(20) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `product_name` varchar(200) NOT NULL,
  `description` tinytext NOT NULL,
  `benefits` mediumtext NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `newprice` decimal(10,2) NOT NULL DEFAULT 0.00,
  `usenewprice` tinyint(1) NOT NULL DEFAULT 0,
  `image` varchar(120) DEFAULT NULL,
  `active` int(1) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `userId`, `product_name`, `description`, `benefits`, `price`, `newprice`, `usenewprice`, `image`, `active`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Wellosophy Meal Replacement - Vanilla', 'Stay nourished, energized, and in control of your weight with the Wellosophy Meal Replacement shake.', 'Supports healthy weight management**Keeps you full for longer**Rich in protein, fibre, vitamins & minerals**Convenient and easy to prepare]\n', '149000.50', '0.00', 0, 'products/wellosophyvanila.jpg', 1, '2026-05-05 14:50:23', '2026-05-13 15:24:52'),
(2, NULL, 'Feminelle Intimate Wash - Nurturing', 'Feel fresh, confident, and protected every day with Feminelle Intimate Wash.', 'Nurturing: Helps maintain natural balance**Soothing: Ideal for sensitive skin**Gentle: Everyday freshness and care', '14900.00', '0.00', 0, 'products/femnuturing.jpg', 1, '2026-05-05 16:26:19', '2026-05-13 15:24:52'),
(3, NULL, 'NovAge Skincare Sets - Bright Intense', 'Experience premium skincare with Oriflame’s NovAge range, designed for visible, long-term results.', 'Bright Intense: For radiant, even-toned skin', '271150.00', '216890.00', 1, 'products/novagebrightintense.jpg', 1, '2026-05-05 16:31:56', '2026-05-13 15:24:52'),
(4, NULL, 'NovAge Skincare Sets - Wrinkle Smooth', 'Experience premium skincare with Oriflame’s NovAge range, designed for visible, long-term results.', 'Wrinkle Smooth: Targets fine lines and wrinkles', '271150.00', '216890.00', 1, 'products/novagewrinklesmooth.jpg', 1, '2026-05-05 16:31:56', '2026-05-13 15:24:52'),
(5, NULL, 'NovAge Skincare Sets - Firm & Lift', 'Experience premium skincare with Oriflame’s NovAge range, designed for visible, long-term results.', 'Firm & Lift: Improves skin elasticity', '271150.00', '216890.00', 1, 'products/novagefirmlift.jpg', 1, '2026-05-05 16:31:56', '2026-05-13 15:24:52'),
(6, NULL, 'NovAge Skincare Sets - Restore Renewing', 'Experience premium skincare with Oriflame’s NovAge range, designed for visible, long-term results.', 'Restore Renewing: Anti-aging care for mature skin', '299950.00', '239990.00', 1, 'products/novagetimerestore.jpg', 1, '2026-05-05 16:31:56', '2026-05-13 15:24:52'),
(7, NULL, 'NovAge Skincare Sets - Blemish & Age Defy', 'Experience premium skincare with Oriflame’s NovAge range, designed for visible, long-term results.', 'Blemish & Age Defy: Fights acne and signs of aging', '217150.00', '216890.00', 1, 'products/novageagedefy.jpg', 1, '2026-05-05 16:31:56', '2026-05-13 15:24:52'),
(8, NULL, 'Wellosophy Skincare Set', 'Nourish your skin with the power of nature using the Wellosophy skincare range.', 'Hydrates and revitalizes skin**Made with naturally inspired ingredients**Supports healthy, glowing skin\r\n', '107470.00', '85990.00', 1, 'products/wellosophyskincare.jpg', 1, '2026-05-05 16:48:57', '2026-05-13 15:24:52'),
(9, NULL, 'Optimals Skincare Set ', 'Simple, effective skincare designed for daily use.', 'Hydrates and protects skin**Suitable for different skin types**Easy-to-follow routine\r\n', '127050.00', '0.00', 0, 'products/optimalskincareset.jpg', 1, '2026-05-05 16:53:20', '2026-05-13 15:36:56'),
(10, NULL, 'Optifresh Toothpaste - Natural Oils', 'Keep your smile fresh, clean, and confident with Optifresh toothpaste.', 'Fresh breath all day**Stronger teeth and gums**Effective cleaning\r\n', '8490.00', '0.00', 0, 'products/optifreshnaturaloils.jpg', 1, '2026-05-05 16:58:09', '2026-10-28 17:20:13'),
(11, NULL, 'Optifresh Toothpaste - Sensitive', 'Keep your smile fresh, clean, and confident with Optifresh toothpaste.', 'Fresh breath all day**Stronger teeth and gums**Effective cleaning\r\n', '8490.00', '0.00', 0, 'products/optifreshsensitive.jpg', 1, '2026-05-05 16:59:17', '2026-05-13 15:37:06'),
(12, NULL, 'Optifresh Toothpaste - Maximum Fresh', 'Keep your smile fresh, clean, and confident with Optifresh toothpaste.', 'Fresh breath all day**Stronger teeth and gums**Effective cleaning\r\n', '8490.00', '0.00', 0, 'products/optifreshmaximumfresh.jpg', 1, '2026-05-05 16:59:41', '2026-05-13 15:37:11'),
(13, NULL, 'Optifresh Toothpaste - Classic White', 'Keep your smile fresh, clean, and confident with Optifresh toothpaste.', 'Fresh breath all day**Stronger teeth and gums**Effective cleaning\r\n', '8490.00', '0.00', 0, 'products/optifreshclassicwhite.jpg', 1, '2026-05-05 16:59:41', '2026-05-13 15:37:16'),
(14, 5, 'Tender Care Balm - Natural', 'A must-have multi-purpose balm for soft, smooth lips and skin', 'Deeply moisturizes dry lips and skin\r\nMulti-use (lips, cuticles, dry patches)\r\nCompact and travel-friendly', '9490.00', '0.00', 0, 'products/tendercarenatural.jpg', 1, '2026-05-05 17:08:12', '2026-09-22 07:56:31'),
(15, NULL, 'Tender Care Balm - Raspberry', 'A must-have multi-purpose balm for soft, smooth lips and skin', 'Deeply moisturizes dry lips and skin**Multi-use (lips, cuticles, dry patches)**Compact and travel-friendly\r\n', '9490.00', '0.00', 0, 'products/tendercareraspberry.jpg', 1, '2026-05-05 17:08:12', '2026-05-13 15:37:31'),
(16, NULL, 'Tender Care Balm - Sweet Mandarin', 'A must-have multi-purpose balm for soft, smooth lips and skin', 'Deeply moisturizes dry lips and skin**Multi-use (lips, cuticles, dry patches)**Compact and travel-friendly\r\n', '9490.00', '0.00', 0, 'products/tendercaresweetmandarin.jpg', 1, '2026-05-05 17:08:12', '2026-05-13 15:37:37'),
(17, NULL, 'Tender Care Balm - Blackcurrant', 'A must-have multi-purpose balm for soft, smooth lips and skin', 'Deeply moisturizes dry lips and skin**Multi-use (lips, cuticles, dry patches)**Compact and travel-friendly\r\n', '9490.00', '0.00', 0, 'products/tendercareblackcurrant.jpg', 1, '2026-05-05 17:08:12', '2026-05-13 15:37:43'),
(18, NULL, 'Wellosophy Meal Replacement - Chocolate', 'Stay nourished, energized, and in control of your weight with the Wellosophy Meal Replacement shake.', 'Supports healthy weight management**Keeps you full for longer**Rich in protein, fibre, vitamins & minerals**Convenient and easy to prepare]\r\n', '149000.50', '0.00', 0, 'products/wellosophychocolate.jpg', 1, '2026-05-05 14:50:23', '2026-05-13 15:37:49'),
(19, NULL, 'Feminelle Intimate Wash - Soothing', 'Feel fresh, confident, and protected every day with Feminelle Intimate Wash.', 'Nurturing: Helps maintain natural balance**Soothing: Ideal for sensitive skin**Gentle: Everyday freshness and care\r\n', '14900.00', '0.00', 0, 'products/femsooting.jpg', 1, '2026-05-05 16:26:19', '2026-05-13 15:37:55'),
(20, NULL, 'Feminelle Intimate Wash - Gentle', 'Feel fresh, confident, and protected every day with Feminelle Intimate Wash.', 'Nurturing: Helps maintain natural balance**Soothing: Ideal for sensitive skin**Gentle: Everyday freshness and care', '14900.00', '0.00', 0, 'products/femgentle.jpg', 1, '2026-05-05 16:26:19', '2026-05-13 15:38:20');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `orderId` int(11) NOT NULL,
  `productId` int(11) NOT NULL,
  `star` int(1) NOT NULL,
  `review` text NOT NULL,
  `hideprofile` int(1) NOT NULL DEFAULT 0,
  `active` int(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `orderId`, `productId`, `star`, `review`, `hideprofile`, `active`, `created_at`, `updated_at`) VALUES
(1, 17, 14, 5, 'It is a great product', 0, 0, '2026-09-25 01:53:00', '2026-09-25 01:53:00'),
(2, 17, 15, 5, 'A must have for all!', 0, 0, '2026-09-25 01:53:15', '2026-09-25 01:53:15'),
(3, 17, 17, 5, 'I recommend this product for all kind of external rashes or skin reaction', 0, 0, '2026-09-25 01:53:51', '2026-09-25 01:53:51'),
(4, 18, 18, 5, 'Alhamdulillah it was a nice product!', 0, 0, '2026-10-31 09:07:43', '2026-10-31 09:07:43');

-- --------------------------------------------------------

--
-- Table structure for table `statuses`
--

CREATE TABLE `statuses` (
  `id` int(11) NOT NULL,
  `status` varchar(100) NOT NULL,
  `track` varchar(100) NOT NULL,
  `message` varchar(200) NOT NULL,
  `active` int(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `statuses`
--

INSERT INTO `statuses` (`id`, `status`, `track`, `message`, `active`) VALUES
(1, 'Ordered', 'Order received', 'Your order has been received and ready for processing.', 1),
(2, 'Processing', 'Order processed', 'Your order has been packed and prepared for transporting.', 1),
(3, 'In Transit', 'Package shipped', 'Your package has left the seller\'s warehouse.', 1),
(4, 'Arrived at Distribution Center', 'Arrived at Distribution Center', 'Your package have arrived at the distribution center will soon be packaged for delivery', 1),
(5, 'Ready for Pickup', 'Ready for Pickup', 'Your package is ready for pickup', 1),
(6, 'Out for delivery', 'Out for delivery', 'Your package is with the delivery driver.', 1),
(7, 'Delivered', 'Delivered', 'Your package had been delivered', 1),
(8, 'Received', 'Received', 'You have successfully received your package', 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(20) NOT NULL,
  `fullname` varchar(200) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(200) NOT NULL,
  `gender` varchar(8) DEFAULT NULL,
  `address` tinytext DEFAULT NULL,
  `passport` varchar(100) NOT NULL DEFAULT 'passports/avatar.png',
  `password` varchar(100) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `role` int(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `fullname`, `phone`, `email`, `gender`, `address`, `passport`, `password`, `active`, `role`, `created_at`, `updated_at`) VALUES
(1, 'Mazai Safiyullahi', '07037780041', 'mazaisafiyullahi@yahoo.com', 'Male', 'Kuje', 'passports/avatar.png', '$2y$12$wPMRY5ZXR1VUZXkMlSX1pe.dUBdyhtRngsi6kJ1jpwPWO4lJksFs6', 1, 1, '2026-05-19 16:43:27', '2026-10-28 16:55:57'),
(2, 'Musa Sule', '08127899087', 'musasule@yahoo.com', '', 'Apo Dutse', 'passports/avatar.png', '$2y$12$ao/WdjpPB.A3LTlduRk5lOR3XPVzpawAvDiljLBx/NKgZFfIZVz6K', 1, 3, '2026-08-28 10:24:56', '2026-08-28 10:24:56'),
(3, 'Ali Nuhu', '080244575662', 'alinuhu@yahoo.com', '', NULL, 'passports/avatar.png', '$2y$12$4ovsm8iC6ump8bTJz.uyHuew6vF5H6qEC9ymL9Q6tGZSWgfEFi9KS', 1, 3, '2026-08-28 11:56:49', '2026-08-28 11:56:49'),
(4, 'Ruqayyah Abdulkadir', '09069455093', 'ruqayyahabdukadir@gmail.com', '', NULL, 'passports/favatar.png', '$2y$12$gUR2m.uDF/1fJaIp0DnO5.xjolx3SbPdKY/MNi4c2Cw.dIkVpPpgK', 1, 3, '2026-09-03 07:34:13', '2026-09-17 08:24:51'),
(5, 'Jamalatuddeen Mazai', '090333222345', 'jamalatuddeenmazai@yahoo.com', '', 'Apo', 'passports/Ze958OHIh0fhDDb1kBFH8yUFXfgTiZTUJi2qHaPi.jpg', '$2y$12$MWI6TR4jL9/HSSuLg68MF.1BkkgtfEFEQs6mMjXg3AvQEFVq4R.k6', 1, 2, '2026-09-17 07:10:53', '2026-09-17 07:56:24'),
(6, 'Smiit Computers', '07037780044', 'smiitcomputers@gmail.com', NULL, 'Kuje Area Council', 'passports/avatar.png', '$2y$12$1HXtQGIVJqSWK09DyvThA.o/FKk1iFqLxfPNq5KM3NZysNS6.CJn.', 1, 3, '2026-10-28 15:56:14', '2026-10-28 15:56:14');

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_customers`
-- (See below for the actual view)
--
CREATE TABLE `vw_customers` (
`id` int(20)
,`fullname` varchar(200)
,`phone` varchar(20)
,`email` varchar(200)
,`address` tinytext
,`password` varchar(100)
,`passport` varchar(100)
,`active` tinyint(1)
,`role` int(1)
,`created_at` datetime
,`updated_at` datetime
,`orders` bigint(21)
,`notifications` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_orders`
-- (See below for the actual view)
--
CREATE TABLE `vw_orders` (
`id` int(20)
,`userId` int(20)
,`ref` varchar(60)
,`pickup` tinyint(1)
,`address` tinytext
,`status` int(1)
,`cancel` int(1)
,`pickupname` varchar(200)
,`pickupphone` varchar(20)
,`courier` varchar(300)
,`courierphone` varchar(20)
,`payId` varchar(20)
,`payType` varchar(20)
,`file` varchar(100)
,`paymentref` varchar(50)
,`accessCode` varchar(50)
,`paystatus` int(1)
,`date` date
,`uploaddate` date
,`approvedate` date
,`approverId` int(11)
,`refunded` int(1)
,`refundeddate` date
,`created_at` datetime
,`updated_at` datetime
,`past1` int(1)
,`past1desc` datetime
,`delivery1desc` datetime
,`delivery2desc` datetime
,`fullname` varchar(200)
,`phone` varchar(20)
,`email` varchar(200)
,`customeraddress` tinytext
,`totalamount` decimal(65,2)
,`totalproducts` bigint(21)
,`orderimage` varchar(120)
,`statusdesc` varchar(100)
,`track` varchar(100)
,`message` varchar(200)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_order_products`
-- (See below for the actual view)
--
CREATE TABLE `vw_order_products` (
`id` int(11)
,`orderId` int(11)
,`productId` int(11)
,`price` decimal(50,2)
,`quantity` int(11)
,`created_at` datetime
,`updated_at` datetime
,`product_name` varchar(200)
,`description` tinytext
,`benefits` mediumtext
,`currentprice` decimal(10,2)
,`currentnewprice` decimal(10,2)
,`usenewprice` tinyint(1)
,`image` varchar(120)
,`reviewId` int(11)
,`star` int(1)
,`review` text
,`hideprofile` int(1)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_order_status`
-- (See below for the actual view)
--
CREATE TABLE `vw_order_status` (
`id` int(11)
,`userId` int(11)
,`orderId` int(11)
,`statusId` varchar(100)
,`date` datetime
,`track` varchar(100)
,`message` varchar(200)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_reviews`
-- (See below for the actual view)
--
CREATE TABLE `vw_reviews` (
`id` int(11)
,`orderId` int(11)
,`productId` int(11)
,`star` int(1)
,`review` text
,`hideprofile` int(1)
,`active` int(1)
,`created_at` datetime
,`updated_at` datetime
,`dateadded` varchar(40)
,`totalproducts` bigint(21)
,`totalamount` decimal(65,2)
,`fullname` varchar(200)
,`email` varchar(200)
,`phone` varchar(20)
,`product_name` varchar(200)
,`image` varchar(120)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_statistic`
-- (See below for the actual view)
--
CREATE TABLE `vw_statistic` (
`totalcustomer` bigint(21)
);

-- --------------------------------------------------------

--
-- Structure for view `vw_customers`
--
DROP TABLE IF EXISTS `vw_customers`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_customers`  AS SELECT `u`.`id` AS `id`, `u`.`fullname` AS `fullname`, `u`.`phone` AS `phone`, `u`.`email` AS `email`, `u`.`address` AS `address`, `u`.`password` AS `password`, `u`.`passport` AS `passport`, `u`.`active` AS `active`, `u`.`role` AS `role`, `u`.`created_at` AS `created_at`, `u`.`updated_at` AS `updated_at`, (select count(`oo`.`id`) from `orders` `oo` where `u`.`id` = `oo`.`userId`) AS `orders`, (select count(`nn`.`id`) from `notifications` `nn` where `u`.`id` = `nn`.`customerId`) AS `notifications` FROM `users` AS `u` WHERE `u`.`role` = 33  ;

-- --------------------------------------------------------

--
-- Structure for view `vw_orders`
--
DROP TABLE IF EXISTS `vw_orders`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_orders`  AS SELECT `o`.`id` AS `id`, `o`.`userId` AS `userId`, `o`.`ref` AS `ref`, `o`.`pickup` AS `pickup`, `o`.`address` AS `address`, `o`.`status` AS `status`, `o`.`cancel` AS `cancel`, `o`.`pickupname` AS `pickupname`, `o`.`pickupphone` AS `pickupphone`, `o`.`courier` AS `courier`, `o`.`courierphone` AS `courierphone`, `o`.`payId` AS `payId`, `o`.`payType` AS `payType`, `o`.`file` AS `file`, `o`.`paymentref` AS `paymentref`, `o`.`accessCode` AS `accessCode`, `o`.`paystatus` AS `paystatus`, `o`.`date` AS `date`, `o`.`uploaddate` AS `uploaddate`, `o`.`approvedate` AS `approvedate`, `o`.`approverId` AS `approverId`, `o`.`refunded` AS `refunded`, `o`.`refundeddate` AS `refundeddate`, `o`.`created_at` AS `created_at`, `o`.`updated_at` AS `updated_at`, current_timestamp() > `o`.`created_at` + interval 2 day AS `past1`, `o`.`created_at`+ interval 2 day AS `past1desc`, `o`.`created_at`+ interval 5 day AS `delivery1desc`, `o`.`created_at`+ interval 1 week AS `delivery2desc`, `u`.`fullname` AS `fullname`, `u`.`phone` AS `phone`, `u`.`email` AS `email`, `u`.`address` AS `customeraddress`, (select sum(`order_products`.`price`) from `order_products` where `order_products`.`orderId` = `o`.`id`) AS `totalamount`, (select count(`order_products`.`id`) from `order_products` where `order_products`.`orderId` = `o`.`id`) AS `totalproducts`, (select `products`.`image` from `products` where `products`.`id` = (select `order_products`.`productId` from `order_products` where `order_products`.`orderId` = `o`.`id` limit 0,1)) AS `orderimage`, `s`.`status` AS `statusdesc`, `s`.`track` AS `track`, `s`.`message` AS `message` FROM ((`orders` `o` join `users` `u` on(`o`.`userId` = `u`.`id`)) left join `statuses` `s` on(`o`.`status` = `s`.`id`)) ORDER BY `o`.`id` AS `DESCdesc` ASC  ;

-- --------------------------------------------------------

--
-- Structure for view `vw_order_products`
--
DROP TABLE IF EXISTS `vw_order_products`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_order_products`  AS SELECT `o`.`id` AS `id`, `o`.`orderId` AS `orderId`, `o`.`productId` AS `productId`, `o`.`price` AS `price`, `o`.`quantity` AS `quantity`, `o`.`created_at` AS `created_at`, `o`.`updated_at` AS `updated_at`, `p`.`product_name` AS `product_name`, `p`.`description` AS `description`, `p`.`benefits` AS `benefits`, `p`.`price` AS `currentprice`, `p`.`newprice` AS `currentnewprice`, `p`.`usenewprice` AS `usenewprice`, `p`.`image` AS `image`, `r`.`id` AS `reviewId`, `r`.`star` AS `star`, `r`.`review` AS `review`, `r`.`hideprofile` AS `hideprofile` FROM ((`order_products` `o` join `products` `p` on(`o`.`productId` = `p`.`id`)) left join `reviews` `r` on(`o`.`orderId` = `r`.`orderId` and `o`.`productId` = `r`.`productId`))  ;

-- --------------------------------------------------------

--
-- Structure for view `vw_order_status`
--
DROP TABLE IF EXISTS `vw_order_status`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_order_status`  AS SELECT `o`.`id` AS `id`, `o`.`userId` AS `userId`, `o`.`orderId` AS `orderId`, `o`.`statusId` AS `statusId`, `o`.`date` AS `date`, `s`.`track` AS `track`, `s`.`message` AS `message` FROM (`order_status` `o` join `statuses` `s` on(`o`.`statusId` = `s`.`id`))  ;

-- --------------------------------------------------------

--
-- Structure for view `vw_reviews`
--
DROP TABLE IF EXISTS `vw_reviews`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_reviews`  AS SELECT `r`.`id` AS `id`, `r`.`orderId` AS `orderId`, `r`.`productId` AS `productId`, `r`.`star` AS `star`, `r`.`review` AS `review`, `r`.`hideprofile` AS `hideprofile`, `r`.`active` AS `active`, `r`.`created_at` AS `created_at`, `r`.`updated_at` AS `updated_at`, date_format(`r`.`created_at`,'%d %b %Y') AS `dateadded`, `o`.`totalproducts` AS `totalproducts`, `o`.`totalamount` AS `totalamount`, `u`.`fullname` AS `fullname`, `u`.`email` AS `email`, `u`.`phone` AS `phone`, `p`.`product_name` AS `product_name`, `p`.`image` AS `image` FROM (((`reviews` `r` join `vw_orders` `o` on(`r`.`orderId` = `o`.`id`)) join `users` `u` on(`o`.`userId` = `u`.`id`)) join `products` `p` on(`r`.`productId` = `p`.`id`))  ;

-- --------------------------------------------------------

--
-- Structure for view `vw_statistic`
--
DROP TABLE IF EXISTS `vw_statistic`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_statistic`  AS SELECT count(0) AS `totalcustomer` FROM `vw_customers``vw_customers`  ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customerId` (`customerId`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ref` (`ref`),
  ADD UNIQUE KEY `paymentref` (`paymentref`);

--
-- Indexes for table `order_products`
--
ALTER TABLE `order_products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_status`
--
ALTER TABLE `order_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `passwordreset`
--
ALTER TABLE `passwordreset`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ref` (`ref`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `statuses`
--
ALTER TABLE `statuses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `phone` (`phone`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `order_products`
--
ALTER TABLE `order_products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `order_status`
--
ALTER TABLE `order_status`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `passwordreset`
--
ALTER TABLE `passwordreset`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `statuses`
--
ALTER TABLE `statuses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
