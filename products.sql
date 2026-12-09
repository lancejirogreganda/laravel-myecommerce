-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 09, 2026 at 08:08 AM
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
-- Database: `laravel`
--

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `description`, `price`, `stock`, `image`, `created_at`, `updated_at`) VALUES
(1, 1, 'Royal Canin Adult Dog Food', 'Premium dog food formulated to support adult dogs\' health and daily nutritional needs.', 1350.00, 50, 'products/o2TiGUmBLE8vhuAiKCosfWPQYMucIJy59fiTauqa.png', '2026-12-07 20:48:16', '2026-12-07 20:48:16'),
(2, 1, 'Pedigree Adult Dog Food', 'Complete and balanced nutrition that helps maintain healthy and active dogs.', 950.00, 45, 'products/UmiD0ibvsbIBj8Gu4eeskJ85RDU5723tikmuRw91.png', '2026-12-08 01:35:06', '2026-12-08 01:35:06'),
(3, 1, 'Purina ONE Dog Food', 'High-quality dog food designed to support strong muscles and overall health.', 1200.00, 40, 'products/xqMMgEZDrVQopPP1ugFzdlDJXTCHPlf0f6jJsEDn.png', '2026-12-08 01:35:48', '2026-12-08 01:35:48'),
(4, 1, 'Cesar Dog Food', 'Delicious gourmet-style dog food with tasty ingredients for small and adult dogs.', 750.00, 35, 'products/fTUjECrpTaYppeSfMG3ZN0KnIAjzwtMvAxdbq6NM.png', '2026-12-08 01:36:20', '2026-12-08 01:36:20'),
(5, 1, 'IAMS ProActive Health Dog Food', 'Nutritious dog food that supports digestion, healthy skin, and an active lifestyle.', 1100.00, 45, 'products/jyml5RODbVFqyhC8NcPTEHrkkJECVwCK8UPdOW6H.png', '2026-12-08 01:37:08', '2026-12-08 01:37:08'),
(6, 1, 'Whiskas Adult Cat Food', 'Complete cat food that provides essential nutrients for healthy adult cats.', 899.00, 40, 'products/WKttkjHYzpsfyGZ1QRnK4NSSUQjI1MZvI19EUDR5.png', '2026-12-08 01:37:40', '2026-12-08 01:37:40'),
(7, 1, 'Me-O Adult Cat Food', 'Tasty and nutritious cat food that supports healthy growth and daily energy.', 850.00, 55, 'products/iVx0M2WkbzljweosMLExfFykiyeTGL6RLii22Ykx.png', '2026-12-08 01:38:14', '2026-12-08 01:38:14'),
(8, 1, 'Friskies Cat Food', 'Flavorful cat food that provides balanced nutrition for everyday feeding.', 750.00, 50, 'products/tKgcXWZmblpwmEyyK0aL41C9zxkN6DQNAPXD0vQo.png', '2026-12-08 01:39:03', '2026-12-08 01:39:03'),
(9, 1, 'Fancy Feast Wet Cat Food', 'Delicious wet cat food with a soft texture and savory flavor.', 1100.00, 40, 'products/2AHvW52HJt1WCpxxNaWHnCGHyX0kzJHEJ0lKD3An.png', '2026-12-08 01:39:33', '2026-12-08 01:39:33'),
(10, 1, 'Hill\'s Science Diet Cat Food', 'Specially formulated cat food designed to support healthy digestion and overall wellness.', 1000.00, 45, 'products/1JHoGEDASFuUdcWGe9Hl6InqMYWYxqjKmUfh9RKr.png', '2026-12-08 01:40:11', '2026-12-08 01:40:11'),
(11, 1, 'Nutro Adult Dog Food', 'Dog food made with quality ingredients to support healthy adult dogs.', 1000.00, 40, 'products/fq6jzzRbChefuK5sRdlI2QekFMlYsd5gOwHLaaEA.png', '2026-12-08 02:08:26', '2026-12-08 02:08:26'),
(12, 1, 'Blue Buffalo Dog Food', 'Nutritious dog food made with quality ingredients to support everyday health.', 1300.00, 35, 'products/R6ijaeB9FdlzezSROPUDGECfBxo2fVsXmOeshOoK.png', '2026-12-08 02:09:10', '2026-12-08 02:09:10'),
(13, 1, 'Acana Adult Dog Food', 'Protein-rich dog food designed to support muscle health and daily nutrition.', 1400.00, 45, 'products/rng9t0GlPuVJEosaVfth9dU4HPCsrSz8WynQyhr9.png', '2026-12-08 02:09:50', '2026-12-08 02:09:50'),
(14, 1, 'Taste of the Wild Dog Food', 'Grain-free dog food inspired by natural ingredients for active dogs.', 1200.00, 35, 'products/94R5GYHlmIl8v9IgeNVCe97mdc3a1dDIGLEBxtk7.png', '2026-12-08 02:15:58', '2026-12-08 02:15:58'),
(15, 1, 'Hill\'s Prescription Diet Dog Food', 'Specialized veterinary diet for dogs with specific nutritional needs; use under veterinary guidance.', 1500.00, 25, 'products/o7QL1hMRjh6AJ9KySM91qIP9K2c3CkjhBx1R2Cqe.png', '2026-12-08 02:16:36', '2026-12-08 02:16:36'),
(16, 1, 'Purina Pro Plan Adult Dog Food', 'Advanced nutrition designed to support adult dogs\' health and energy.', 1350.00, 30, 'products/bdUh2r9XqN18XOQ2s4zlPiqvQgmzIXcvlgJC643w.png', '2026-12-08 02:17:31', '2026-12-08 02:17:31'),
(17, 1, 'Orijen Original Dog Food', 'High-protein dog food made with animal-based ingredients for complete nutrition.', 1600.00, 33, 'products/hZCnG217HbRd5MDN2B2HnscacKYpFhq9fKoola3L.png', '2026-12-08 02:18:07', '2026-12-08 02:18:07'),
(18, 1, 'Wellness CORE Cat Food', 'Protein-focused cat food formulated to support healthy muscles and digestion.', 1450.00, 20, 'products/ck3t9hSB3ppgcJyP2UYSlChGxPctFQwmGH8QWMFl.png', '2026-12-08 02:18:47', '2026-12-08 02:18:47'),
(19, 1, 'Royal Canin Kitten Food', 'Specially formulated kitten food that supports growth and development.', 1250.00, 50, 'products/bPrEjuwCnVMKHclRPPDwfF0cTtGg1Io69qgMJxGG.png', '2026-12-08 02:19:20', '2026-12-08 02:19:20'),
(20, 1, 'Whiskas Tuna Cat Food', 'Tuna-flavored cat food that provides essential nutrients for healthy adult cats.', 899.00, 50, 'products/UxUleDq4DophOPPrLlkBOyG01RYUW8l8dtxj2ZVu.png', '2026-12-08 02:19:56', '2026-12-08 02:19:56'),
(21, 4, 'Pet Shampoo', 'Gentle shampoo that helps clean your pet\'s coat and remove dirt and unpleasant odors.', 250.00, 50, 'products/NeskwF8zVTriqC5PGVlPH6xhr7jaVmjtJd3scS4i.png', '2026-12-08 02:46:29', '2026-12-08 02:46:29'),
(22, 4, 'Anti-Flea Shampoo', 'Specially formulated shampoo that helps wash away fleas and keep your pet\'s coat clean.', 350.00, 35, 'products/KDdcboMOZQdPhMr8FTwIBWRkOAlJ7hijlpaDgSoE.png', '2026-12-08 02:47:50', '2026-12-08 02:47:50'),
(23, 4, 'Pet Conditioner', 'Helps soften your pet\'s fur and makes brushing easier after bathing.', 280.00, 40, 'products/3x4oFsUtoPe2ZkksLw8HkVKEtxxHcFu5jP4M6RPV.png', '2026-12-08 02:48:30', '2026-12-08 02:48:30'),
(24, 4, 'Grooming Brush', 'Everyday brush designed to remove loose hair and keep your pet\'s coat neat.', 180.00, 60, 'products/ZJDwFvHPs8ZKkLOmEaqCHbsDmcZSwViUAF99Mm5w.png', '2026-12-08 02:49:04', '2026-12-08 02:49:04'),
(25, 4, 'Slicker Brush', 'Helps remove tangles, loose fur, and small knots from your pet\'s coat.', 220.00, 60, 'products/Vbp4ivXsCT6bUzkMCeNBpXFCMIPUmnaYdquAGTV4.png', '2026-12-08 02:49:41', '2026-12-08 02:49:41'),
(26, 4, 'Pet Deshedding Tool', 'Helps remove loose undercoat fur and reduce shedding around your home.', 350.00, 30, 'products/X2XBNk8vbwQY9TcPu159atqvRtd3BEKTZFPUlkGE.png', '2026-12-08 02:50:21', '2026-12-08 02:50:21'),
(27, 4, 'Pet Nail Clippers', 'Easy-to-use nail clippers designed to help maintain your pet\'s nail length.', 150.00, 55, 'products/4yFBL7M6DxyXYLLNagn2I9DeWyq22aYtEjyV9ybK.png', '2026-12-08 02:54:12', '2026-12-08 02:54:12'),
(28, 4, 'Pet Nail Grinder', 'Electric grooming tool that smooths and trims your pet\'s nails.', 450.00, 25, 'products/Zc9PpB5FIVbNKoLaM8Zsq3ouoVmNIxjBFrhnXtk9.png', '2026-12-08 02:55:16', '2026-12-08 02:55:16'),
(29, 4, 'Grooming Scissors', 'Stainless steel scissors for trimming excess fur around your pet\'s body.', 280.00, 35, 'products/tuTYQib237wLUX2ljhFnU1WaBMCdVJUCr25EVCNI.png', '2026-12-08 02:56:00', '2026-12-08 02:56:00'),
(30, 4, 'Pet Hair Trimmer', 'Electric clipper designed for convenient at-home pet hair trimming.', 850.00, 30, 'products/mbrGFh8TyvbgK6TO6MtmILtogHFtcWyT8eiCE7yr.png', '2026-12-08 02:58:25', '2026-12-08 02:58:25'),
(31, 4, 'Pet Grooming Gloves', 'Soft gloves that help remove loose fur while gently massaging your pet.', 120.00, 70, 'products/ICbnVk559ZkhwkpVTcXFXWemKUmEhYlUkYTw2kU4.png', '2026-12-08 02:59:14', '2026-12-08 02:59:14'),
(32, 4, 'Pet Bath Brush', 'Bathing brush that helps spread shampoo and clean your pet\'s coat', 160.00, 59, 'products/J3X38A8hiH62QNFicdmg3LEJLjgHYr84M8BcWX6U.png', '2026-12-08 03:00:00', '2026-12-08 03:00:00'),
(33, 4, 'Pet Ear Cleaner', 'Cleaning solution designed to help remove dirt and buildup from the outer ear.', 190.00, 40, 'products/t0XzpWF9oTowq3NJnWoqcBtnfaXZEGDhGkCRidx0.png', '2026-12-08 03:02:41', '2026-12-08 03:02:41'),
(34, 4, 'Pet Eye Wipes', 'Soft wipes for gently cleaning dirt and tear stains around your pet\'s eyes.', 130.00, 56, 'products/R6MjHoPBpNTVQDlWJ9vL5zRAWjPxe3nUOyHgZp3a.png', '2026-12-08 03:03:48', '2026-12-08 03:03:48'),
(35, 4, 'Pet Dental Kit', 'Complete dental care set to help maintain your pet\'s oral hygiene.', 250.00, 55, 'products/q2iviCSiDEjnxGZiqgoiG43Nk3pfls3KPWpXPZxV.png', '2026-12-08 03:04:34', '2026-12-08 03:04:34'),
(36, 4, 'Pet Toothbrush', 'Specially designed toothbrush for cleaning your pet\'s teeth.', 100.00, 60, 'products/EGW7LrYVvzvpK8A63u3ypRkkQhKfPHe0HYuYfl6n.png', '2026-12-08 03:05:39', '2026-12-08 03:05:39'),
(37, 4, 'Pet Paw Balm', 'Moisturizing balm that helps protect and soften dry paw pads.', 180.00, 45, 'products/tbh7LoISJF2zFaNS89rGndcsUFDZRB4QqZ5HG9Z2.png', '2026-12-08 03:06:10', '2026-12-08 03:06:10'),
(38, 4, 'Pet Grooming Wipes', 'Convenient wipes for cleaning your pet\'s paws, fur, and body between baths.', 150.00, 55, 'products/1wHFOQzgrE6f3HVOBNmUcpZ5BEP0osjIj0VlYakP.png', '2026-12-08 03:07:14', '2026-12-08 03:07:14'),
(39, 4, 'Pet Drying Towel', 'Absorbent towel that helps dry your pet after bathing.', 220.00, 30, 'products/4NCvOEctnKkvBMFZM2xZeDZEyxowqJNIEqi2CPwk.png', '2026-12-08 03:08:15', '2026-12-08 03:08:15'),
(40, 4, 'Pet Grooming Comb', 'Fine-tooth comb that helps remove tangles and keep your pet\'s fur smooth.', 140.00, 50, 'products/VmrH7pEoqmFBoioHgwDD543ADxMr0XLwJMuZY0Jv.png', '2026-12-08 03:08:53', '2026-12-08 03:08:53'),
(41, 5, 'Green Pet Collar', 'Adjustable green collar designed to provide a comfortable fit for dogs and cats during everyday use.', 180.00, 50, 'products/zvALcARbZjZ2hoiSvgBza0e4nCp8B8yCVSd6BwfS.png', '2026-12-08 22:14:37', '2026-12-08 22:14:37'),
(42, 5, 'Floral Pet Collar', 'Stylish floral-patterned collar with a secure buckle, perfect for pets who need a cute everyday accessory.', 220.00, 40, 'products/zpKTMo4BpLLw7E5e5BsewdxBLDwbJEUqp1x65uro.png', '2026-12-08 22:15:20', '2026-12-08 22:15:20'),
(43, 5, 'Blue Pet Harness', 'Comfortable and adjustable harness that helps provide better control when walking your dog.', 350.00, 35, 'products/1IGSGZsFg3ovQYm1UTRgcXu6Eeo6mVk5t01xFECj.png', '2026-12-08 22:15:53', '2026-12-08 22:15:53'),
(44, 5, 'Green Pet Leash', 'Durable leash designed to help keep your pet secure during outdoor walks.', 200.00, 45, 'products/R0VvP7lFWMdLogK7dLzfzlogodr7XfSQoLCC07Ws.png', '2026-12-08 22:16:24', '2026-12-08 22:16:24'),
(45, 5, 'Retractable Dog Leash', 'Extendable leash that allows your dog to explore while giving you control during walks.', 450.00, 30, 'products/n7uS5GkIF0ORqZ9MPVBRGND3ncpgtVJQ4PTCR5JO.png', '2026-12-08 22:17:21', '2026-12-08 22:17:21'),
(46, 5, 'Silver Pet ID Tag', 'Lightweight identification tag that can display your pet\'s name and contact information.', 100.00, 60, 'products/NMAPxjSym2a0CbpNKWi9b8F6Qg0TRQ4no1mfICzv.png', '2026-12-08 22:18:06', '2026-12-08 22:18:06'),
(47, 5, 'Gold Paw ID Tag', 'Decorative paw-shaped ID tag designed to help identify your pet if they get lost.', 120.00, 55, 'products/zT3Seq1Y23Q1OqJG9OyhpPdb6gBUm9L6WAPIinmn.png', '2026-12-08 22:18:38', '2026-12-08 22:18:38'),
(48, 5, 'Plush Pet Bed', 'Soft and comfortable sleeping bed that gives your pet a cozy place to rest.', 850.00, 20, 'products/R4F9AHUUtrUe7AJgOyPCKGeostRugJc4B6yrjroa.png', '2026-12-08 22:19:13', '2026-12-08 22:19:13'),
(49, 5, 'Cooling Pet Mat', 'Cooling mat designed to provide a more comfortable resting surface for pets during warm weather.', 550.00, 25, 'products/MAkKDG5xk5gcIoynauy79gjdcer8cIgwuQqfbPh5.png', '2026-12-08 22:19:48', '2026-12-08 22:19:48'),
(50, 5, 'Cooling Pet Mat', 'Cooling mat designed to provide a more comfortable resting surface for pets during warm weather.', 550.00, 25, 'products/rwl1UyHME5dfJxAcmriyxQNXm1m5E4NjFlviqelO.png', '2026-12-08 22:19:49', '2026-12-08 22:19:49'),
(51, 5, 'Pet Travel Carrier', 'Portable carrier with ventilation openings that makes transporting small pets more convenient.', 1200.00, 15, 'products/qlFcqpTfsg0r4ZDlRplpYEi1hsT82fwXUVC01iwJ.png', '2026-12-08 22:20:22', '2026-12-08 22:20:22'),
(52, 5, 'Pet Backpack Carrier', 'Backpack designed to help owners carry small pets comfortably during outdoor activities.', 950.00, 20, 'products/EGcPnD14GyskTt0yxmLgMHYnN6y2VsmSXqOBu7VF.png', '2026-12-08 22:21:02', '2026-12-08 22:21:02'),
(53, 5, 'Portable Pet Water Bottle', 'Convenient water bottle with an attached drinking bowl for keeping pets hydrated while traveling.', 280.00, 45, 'products/JNWBecFbMetImpfsUomq4ad6SCAzMUi4j41J7mhI.png', '2026-12-08 22:21:41', '2026-12-08 22:21:41'),
(54, 5, 'Pet Treat Pouch', 'Small storage pouch for carrying pet treats during training sessions and outdoor walks.', 250.00, 35, 'products/w4fSuZsyS2mCc7PVLHgJpL7YYyDgnyafilTU09r6.png', '2026-12-08 22:22:15', '2026-12-08 22:22:15'),
(55, 5, 'Waste Bag Dispenser', 'Compact dispenser that holds waste bags for convenient cleanup during walks.', 150.00, 60, 'products/xsFRiASa90Mr9Qkk7alnQVeyDgX5sBoddmVTq22L.png', '2026-12-08 22:22:57', '2026-12-08 22:22:57'),
(56, 5, 'Pet Stroller', 'Wheeled stroller that allows owners to transport small pets comfortably during outdoor trips.', 3500.00, 10, 'products/V6bNDI8G7hTmszvXFBauQ1yCI9IYyU8UadEh3Rlu.png', '2026-12-08 22:23:27', '2026-12-08 22:23:27'),
(57, 5, 'Pet Ramp', 'Support ramp that helps pets climb onto beds, sofas, or vehicles more easily.', 1500.00, 12, 'products/pTK4JG0uE8FDJICDnboYoEiMvUPpz5BPyxMxZ8XK.png', '2026-12-08 22:24:07', '2026-12-08 22:24:07'),
(58, 5, 'Pet Car Seat Hammock', 'Protective car seat cover designed to keep pets comfortable and help protect vehicle seats.', 1100.00, 18, 'products/OBL8gEUhNt2t0V5Zq0R5X27Fhjk4bpGdVAJOk0cD.png', '2026-12-08 22:24:42', '2026-12-08 22:24:42'),
(59, 5, 'Paw Print Pet Blanket', 'Soft blanket with a paw-print design that provides warmth and comfort for pets.', 350.00, 30, 'products/dnZ2f1hqD9VnuiLCcs9U4DaxkfRq7Z91SbElWIr2.png', '2026-12-08 22:25:13', '2026-12-08 22:25:13'),
(60, 5, 'Plush Dog Toy', 'Durable rope toy designed for chewing, tugging, and interactive play.', 180.00, 50, 'products/AmM4C0VAi4khwfZF3z2q2g4ZcgHeLTqGVfVLjtK0.png', '2026-12-08 22:25:41', '2026-12-08 22:25:41'),
(61, 5, 'Rope Chew Toy', 'Pet Soft stuffed toy designed to provide entertainment and playtime for dogs.', 150.00, 55, 'products/copoKBzWJyPHNzbhUEJzkDoMn9fYdHRl83oawuNd.png', '2026-12-08 22:26:50', '2026-12-08 22:26:50'),
(62, 3, 'Blue Pet Hoodie', 'Comfortable blue hoodie with white stripes and a paw-print design, perfect for keeping pets warm.', 350.00, 40, 'products/HkFAcBpa12llAlib8qLoj1Hyn2GrWhDvfH3yG0ii.png', '2026-12-08 22:37:12', '2026-12-08 22:37:12'),
(63, 3, 'Pink Cherry Dress', 'Cute pink dress with cherry patterns and a decorative bow for stylish pets.', 280.00, 35, 'products/ra3ozM02DSBta1iqmPhzglgtj3wwnH1vLqEktXuq.png', '2026-12-08 22:37:47', '2026-12-08 22:37:47'),
(64, 3, 'Black Red Cloud Hoodie', 'Black hoodie with red cloud designs that gives pets a unique and fashionable look.', 380.00, 30, 'products/WBstL0Jry4RiDUcO8htebPCnP9woWom7OsO5dohH.png', '2026-12-08 22:38:14', '2026-12-08 22:38:14'),
(65, 3, 'Bee Costume', 'Yellow and black bee-inspired outfit with wings, perfect for photos and special occasions.', 320.00, 25, 'products/E50liIDbLL7XgHw3UOymbpfyAgAtcvwinlI39UKZ.png', '2026-12-08 22:38:42', '2026-12-08 22:38:42'),
(66, 3, 'Green Dinosaur Hoodie', 'Green hoodie with dinosaur spikes that gives pets a fun and playful appearance.', 400.00, 30, 'products/PxSELRFgvI3N46kiLgfPW14dChWSNhAeUtEjLRBh.png', '2026-12-08 22:39:11', '2026-12-08 22:39:11'),
(67, 3, 'Red Varsity Jacket', 'Stylish red varsity jacket with sporty details, suitable for everyday pet fashion.', 450.00, 35, 'products/hDMM136OQ8oB0grncKiGw9AIFGvCYHZ5AQfX3gH6.png', '2026-12-08 22:39:49', '2026-12-08 22:39:49'),
(68, 3, 'Purple Daisy Dress', 'Purple floral dress with daisy patterns and a bow, designed for cute and comfortable wear.', 300.00, 40, 'products/hUi0gfn4dNhSetxDHfPbsLP4L01QMY1hrGuzLhZ7.png', '2026-12-08 22:40:20', '2026-12-08 22:40:20'),
(69, 3, 'Bear Hoodie', 'Soft brown hoodie with bear ears and a bear design to keep pets cozy.', 420.00, 25, 'products/RjmrTUVn7uLLeJzSKqkZWdwNS86mFRMNtQha86ct.png', '2026-12-08 22:41:10', '2026-12-08 22:41:10'),
(70, 3, 'Blue Good Boy Shirt', 'Lightweight blue shirt with a cute bear graphic, suitable for casual everyday use.', 250.00, 45, 'products/FrD6naeZsMBZoAWQDN33VoEpgUcUdiUEtOllXGp3.png', '2026-12-08 22:41:39', '2026-12-08 22:41:39'),
(71, 3, 'Strawberry Dress', 'Pink pet dress decorated with strawberry prints for a sweet and playful style.', 290.00, 35, 'products/w6HWd5NYrnIElrSivsm1uq9BSzrCo6Ed3Y1K7kJQ.png', '2026-12-08 22:42:13', '2026-12-08 22:42:13'),
(72, 3, 'Camouflage Hoodie', 'Comfortable camouflage hoodie with a paw-print design for fashionable pets.', 380.00, 30, 'products/ixhN6gJlSHWEHTYc044FG56r0WF82tTVmAI2mnWL.png', '2026-12-08 22:42:48', '2026-12-08 22:42:48'),
(73, 3, 'Navy Sailor Dress', 'Navy blue sailor-style outfit with white stripes and a red bow.', 350.00, 25, 'products/SJopdGtfOYeZLuKumHIqzat7AelN527NJZrPed4O.png', '2026-12-08 22:43:24', '2026-12-08 22:43:24'),
(74, 3, 'Paw Print Sweater', 'Warm sweater with paw-print patterns, ideal for keeping pets comfortable during cold weather.', 320.00, 40, 'products/omc4tV3YZ9ncRY2rjlGW9cFMnQnJJHEpv5dp1BWn.png', '2026-12-08 22:44:04', '2026-12-08 22:44:04'),
(75, 3, 'Denim Pet Overalls', 'Fashionable denim overalls with adjustable straps and a paw-print pocket.', 450.00, 20, 'products/ABox8iMglblMBELi7Lvk1fzf8iZiXLvC7S4ebyUw.png', '2026-12-08 22:44:42', '2026-12-08 22:44:42'),
(76, 3, 'Red Black Plaid Dress', 'Stylish plaid dress with a black bow, perfect for parties and special occasions.', 330.00, 30, 'products/GLrF4G6Lpw9BNXpzZQ6ida31hnOWeNrKeRf3N56M.png', '2026-12-08 22:45:13', '2026-12-08 22:45:13'),
(77, 3, 'Blue Fleece Jacket', 'Soft fleece jacket designed to provide warmth and comfort during chilly days.', 480.00, 25, 'products/nx4te8qD31COvHgQYr3QjGK2HdaPk76OcQ9tsRYN.png', '2026-12-08 22:45:47', '2026-12-08 22:45:47'),
(78, 3, 'Yellow Pet Raincoat', 'Waterproof-style yellow raincoat that helps protect pets from light rain.', 390.00, 25, 'products/m58Rff9oO3Rg6hTt9hjQr8GY9iKXC8XlPUapHa91.png', '2026-12-08 22:46:13', '2026-12-08 22:46:13'),
(79, 3, 'Santa Pet Costume', 'Festive red Santa outfit with white fluffy details, perfect for Christmas celebrations.', 420.00, 20, 'products/GlVBiaj54SjV7rJ9fbsBHcNQQs1SrN2K5Dm3tyxQ.png', '2026-12-08 22:46:47', '2026-12-08 22:46:47'),
(80, 3, 'Floral Pet Dress', 'Beautiful dress with colorful flower prints and a pink bow for everyday pet fashion.', 310.00, 30, 'products/Qeghnu27CvUzRNH4QgQsFIbwj3K2xf0ELCEGKXXL.png', '2026-12-08 22:47:19', '2026-12-08 22:47:19'),
(81, 3, 'Shark Pet Costume', 'Fun shark-inspired costume with a shark hood, perfect for playful photos and events.', 450.00, 15, 'products/manDiPQi88rZ4wZ7jx0hHcuhlNZGikgGRo5RMIp2.png', '2026-12-08 22:47:53', '2026-12-08 22:47:53'),
(82, 2, 'Teddy Bear Toy', 'Soft and cuddly plush toy designed to provide comfort and entertainment for pets during playtime.', 180.00, 40, 'products/AEhU3mN2QTFpoLKiVy8G8rzq0aS79sBotkC3CwtW.png', '2026-12-08 22:52:16', '2026-12-08 22:52:16'),
(83, 2, '180', 'Soft and cuddly plush toy designed to provide comfort and entertainment for pets during playtime.', 120.00, 50, 'products/0g3Zca9T1wfC5WNHDZqrlh5L3kl8zFEDInGnDOn6.png', '2026-12-08 22:53:43', '2026-12-08 22:53:43'),
(84, 2, 'Spiky Sensory Ball', 'Textured rubber ball designed for chewing, rolling, and interactive play.', 150.00, 45, 'products/Vqqk5T35mZReaISk0MTHPa5JU6bQGJNpzQK27uSN.png', '2026-12-08 22:54:11', '2026-12-08 22:54:11'),
(85, 2, 'Rope Bone Toy', 'Durable rope toy shaped like a bone, perfect for chewing and playing tug-of-war.', 130.00, 50, 'products/u9KY3NVuyWT3zR9PlWi79E4A5zryqXde7USh4Hqk.png', '2026-12-08 22:54:48', '2026-12-08 22:54:48'),
(86, 2, 'Plush Carrot Toy', 'Soft carrot-shaped toy that provides entertainment and encourages playful activities.', 140.00, 40, 'products/Uh9k3fMTRlq8HEnzYQuiRWTK8w0OrVXMnQpMkI5a.png', '2026-12-08 22:55:11', '2026-12-08 22:55:11'),
(87, 2, 'Plush Bone Toy', 'Comfortable bone-shaped stuffed toy suitable for cuddling and gentle play.', 140.00, 40, 'products/zBCcMlb2Uq2HcGqT4pRIDXnr6qm0C4qaxKP7A2QG.png', '2026-12-08 22:55:53', '2026-12-08 22:55:53'),
(88, 2, 'Tennis Ball', 'Lightweight and bouncy ball designed for fetching games and outdoor activities.', 80.00, 60, 'products/uWXOmwK6lQahtn1NRgyJRyXgWhN7bPqCjONKf64N.png', '2026-12-08 22:56:22', '2026-12-08 22:56:22'),
(89, 2, 'Rope Ring Toy', 'Strong rope ring designed for chewing, tugging, and interactive play with pets.', 180.00, 35, 'products/xJ1GkyGzlVjiTPFwnPTIGmOiv8yDJ9G3hily3GDE.png', '2026-12-08 22:56:55', '2026-12-08 22:56:55'),
(90, 2, 'Blue Fish Plush Toy', 'Soft fish-shaped stuffed toy that provides comfort and fun for cats and small dogs.', 190.00, 30, 'products/fkWJhMk6gkySkopG6IAdw11sbC4hVeIEmEvhI2Q0.png', '2026-12-08 22:58:20', '2026-12-08 22:58:20'),
(91, 2, 'Pineapple Plush Toy', 'Cute pineapple-shaped plush toy designed for playful activities and cuddling.', 170.00, 35, 'products/deOKtlQwQcqELV3P8ZiQUNbUufJ3K9a5c2F5f7Yz.png', '2026-12-08 22:59:09', '2026-12-08 22:59:09'),
(92, 2, 'Tug Rope Toy', 'Braided rope toy designed for tug-of-war games and interactive play between pets and owners.', 150.00, 45, 'products/5236HTIOVCDmv5JePfQMde0kng9pOyAJY1L1bWI3.png', '2026-12-08 22:59:36', '2026-12-08 22:59:36'),
(93, 2, 'Purple Octopus Plush', 'Soft octopus-shaped toy with multiple legs that pets can grab, carry, and play with.', 220.00, 25, 'products/oJ3t3PXOoQqgr339x37SuWfsE1MHNGuLjy6BgZ6u.png', '2026-12-08 23:00:17', '2026-12-08 23:00:17'),
(94, 2, 'Burger Plush Toy', 'Fun burger-shaped stuffed toy that provides entertainment for pets during playtime.', 180.00, 30, 'products/56SuZJSF0GYOvFjGCbMSFAUS4rjfFLxrj0a7hcQc.png', '2026-12-08 23:00:54', '2026-12-08 23:00:54'),
(95, 2, 'Pink Spiky Dumbbell Toy', 'Textured rubber dumbbell designed for chewing and keeping pets entertained.', 160.00, 40, 'products/Ic91rxEtU99284sAaMWFsgmVFGhDORe2GHDl6mDU.png', '2026-12-08 23:01:36', '2026-12-08 23:01:36'),
(96, 2, 'Plush Duck Toy', 'Soft duck-shaped stuffed toy suitable for cuddling and gentle indoor play.', 190.00, 30, 'products/SgojXANerSLux4Jh0sX71ikVHyO6AcIwFwZZ31tT.png', '2026-12-08 23:02:12', '2026-12-08 23:02:12'),
(97, 2, 'Donut Plush Toy', 'Colorful donut-shaped plush toy designed for comfortable chewing and playful activities.', 175.00, 30, 'products/b3EUgU388Zcpv4Xcb0qhiYjLebV40xNv06d1Xfoi.png', '2026-12-08 23:02:36', '2026-12-08 23:02:36'),
(98, 2, 'Colorful Rope Ball', 'Knotted rope ball that helps provide chewing entertainment and interactive play.', 140.00, 45, 'products/9L3mQylInWeXcvrc1Gq1O7foxcFVsLQhic7xaMNc.png', '2026-12-08 23:02:58', '2026-12-08 23:02:58'),
(99, 2, 'Paw Print Plush Toy', 'Soft paw-shaped stuffed toy designed for cuddling and everyday pet entertainment.', 200.00, 25, 'products/vinj1p2TngdrMWQQeSuzHaDc96Pn3Jmsje1Xoi5u.png', '2026-12-08 23:03:24', '2026-12-08 23:03:24'),
(100, 2, 'Penguin Plush Toy', 'Cute penguin-shaped plush toy that provides a soft and enjoyable playtime companion.', 210.00, 30, 'products/epVHpO8PsKY44CC7kQ7JeIYW5rym2Vz8PXmp4WaG.png', '2026-12-08 23:03:52', '2026-12-08 23:03:52'),
(101, 2, 'Feather Teaser Toy', 'Colorful feather wand designed to encourage cats to chase, jump, and play.', 130.00, 40, 'products/bjwwAy3x1iwupa7iYmpgqRfWdgSGx8l4IgousNF9.png', '2026-12-08 23:04:15', '2026-12-08 23:04:15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=102;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
