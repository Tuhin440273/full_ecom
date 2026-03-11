-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 26, 2026 at 04:37 AM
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
-- Database: `ecom_batch4`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` text NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Arong', 'Arong', 'upload/brand-images/1767078720.jpeg', 2, '2025-12-30 01:12:00', '2026-01-05 22:37:57'),
(2, 'Sony', 'Well', 'upload/brand-images/1767671187.png', 1, '2026-01-05 21:46:27', '2026-01-05 21:46:27');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-a6cf3449fbccdc26d9aeadb6f26b8c25', 'i:2;', 1767671128),
('laravel-cache-a6cf3449fbccdc26d9aeadb6f26b8c25:timer', 'i:1767671128;', 1767671128),
('laravel-cache-admin@admin.com|127.0.0.1', 'i:2;', 1767671128),
('laravel-cache-admin@admin.com|127.0.0.1:timer', 'i:1767671128;', 1767671128),
('laravel-cache-admin@gmail.com|127.0.0.1', 'i:1;', 1767671042),
('laravel-cache-admin@gmail.com|127.0.0.1:timer', 'i:1767671042;', 1767671042),
('laravel-cache-c525a5357e97fef8d3db25841c86da1a', 'i:1;', 1767671039),
('laravel-cache-c525a5357e97fef8d3db25841c86da1a:timer', 'i:1767671039;', 1767671039),
('laravel-cache-d266b21189ca5236f867c4e97379e68b', 'i:1;', 1769398277),
('laravel-cache-d266b21189ca5236f867c4e97379e68b:timer', 'i:1769398277;', 1769398277);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Man Fashion', 'Man Fashion', 'category-images/man-fashion-1767002227.jpg', 1, '2025-12-29 03:25:23', '2025-12-29 03:57:07'),
(2, 'Women Fashion', 'Women Fashion', 'category-images/women-fashion-1767002316.png', 1, '2025-12-29 03:27:56', '2025-12-29 03:58:36'),
(4, 'Electronics', 'Electronics', 'category-images/electronics-1767680736.png', 1, '2026-01-06 00:25:36', '2026-01-06 00:25:36');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(6, '0001_01_01_000000_create_users_table', 1),
(7, '0001_01_01_000001_create_cache_table', 1),
(8, '0001_01_01_000002_create_jobs_table', 1),
(9, '2025_12_29_054820_add_two_factor_columns_to_users_table', 1),
(10, '2025_12_29_054911_create_personal_access_tokens_table', 1),
(11, '2025_12_29_084545_create_categories_table', 2),
(12, '2025_12_30_063253_create_brands_table', 3),
(13, '2026_01_06_062936_create_sub_categories_table', 4),
(14, '2026_01_06_095711_create_units_table', 5),
(15, '2026_01_07_043801_create_products_table', 6),
(16, '2026_01_07_053355_create_other_images_table', 6);

-- --------------------------------------------------------

--
-- Table structure for table `other_images`
--

CREATE TABLE `other_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` int(11) NOT NULL,
  `image` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `other_images`
--

INSERT INTO `other_images` (`id`, `product_id`, `image`, `created_at`, `updated_at`) VALUES
(1, 1, 'upload/product-other-images/1767769746.jpeg', '2026-01-07 01:09:06', '2026-01-07 01:09:06'),
(2, 1, 'upload/product-other-images/1767769746.jpg', '2026-01-07 01:09:06', '2026-01-07 01:09:06'),
(3, 1, 'upload/product-other-images/1767769746.png', '2026-01-07 01:09:06', '2026-01-07 01:09:06'),
(4, 1, 'upload/product-other-images/1767769746.jpg', '2026-01-07 01:09:06', '2026-01-07 01:09:06'),
(5, 1, 'upload/product-other-images/1767769746.jpg', '2026-01-07 01:09:06', '2026-01-07 01:09:06'),
(6, 2, 'upload/product-other-images/752056.jpg', '2026-01-13 00:55:41', '2026-01-13 00:55:41'),
(7, 2, 'upload/product-other-images/616276.jpg', '2026-01-13 00:55:41', '2026-01-13 00:55:41'),
(8, 2, 'upload/product-other-images/901557.jpg', '2026-01-13 00:55:41', '2026-01-13 00:55:41'),
(9, 2, 'upload/product-other-images/899907.jpg', '2026-01-13 00:55:41', '2026-01-13 00:55:41'),
(10, 3, 'upload/product-other-images/830023.jpg', '2026-01-13 02:53:08', '2026-01-13 02:53:08'),
(11, 3, 'upload/product-other-images/973794.jpg', '2026-01-13 02:53:08', '2026-01-13 02:53:08'),
(12, 3, 'upload/product-other-images/757200.jpg', '2026-01-13 02:53:08', '2026-01-13 02:53:08'),
(13, 3, 'upload/product-other-images/902899.jpg', '2026-01-13 02:53:08', '2026-01-13 02:53:08'),
(14, 3, 'upload/product-other-images/611308.jpg', '2026-01-13 02:53:08', '2026-01-13 02:53:08'),
(15, 4, 'upload/product-other-images/771503.jpg', '2026-01-25 21:33:29', '2026-01-25 21:33:29'),
(16, 4, 'upload/product-other-images/640709.png', '2026-01-25 21:33:29', '2026-01-25 21:33:29'),
(17, 4, 'upload/product-other-images/632469.png', '2026-01-25 21:33:29', '2026-01-25 21:33:29'),
(18, 4, 'upload/product-other-images/792553.png', '2026-01-25 21:33:30', '2026-01-25 21:33:30');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` int(11) NOT NULL,
  `sub_category_id` int(11) NOT NULL,
  `brand_id` int(11) NOT NULL,
  `unit_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `stock_amount` int(11) NOT NULL,
  `regular_price` double NOT NULL,
  `selling_price` double NOT NULL,
  `short_description` text NOT NULL,
  `long_description` longtext NOT NULL,
  `meta_title` text NOT NULL,
  `meta_description` text NOT NULL,
  `image` text NOT NULL,
  `hit_count` int(11) NOT NULL DEFAULT 0,
  `sale_count` int(11) NOT NULL DEFAULT 0,
  `featured_status` tinyint(4) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `sub_category_id`, `brand_id`, `unit_id`, `name`, `code`, `stock_amount`, `regular_price`, `selling_price`, `short_description`, `long_description`, `meta_title`, `meta_description`, `image`, `hit_count`, `sale_count`, `featured_status`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 2, 1, 'agsbxgsfdb', 'sddzfgdsg', 43, 234234, 234234, 'fdgdfgsdfg', 'dsfgsdfgsdf', 'sdfagdfgadf', 'adfsdfgdaf', 'upload/product-images/1767769746.jpg', 0, 0, 1, 1, '2026-01-07 01:09:06', '2026-01-07 01:09:06'),
(2, 4, 2, 1, 1, 'sDASDGJJKL/;\'.', 'DFHGFKHLJ;\'', 78, 76545345768998, 34534, 'FSGHSFDHSFH', '<div class=\"story-head NKo24\" style=\"font-family: Shurjo, &quot;Siyam Rupali&quot;, Roboto, Arial, Helvetica, monospace; font-size: 18px;\"><div class=\"story-title-info BG103\" style=\"margin: 0px 19.98px 0px 0px;\"><h1 data-title-0=\"দায়মুক্তি কী, অতীতে কোন কোন ক্ষেত্রে দায়মুক্তি দেওয়া হয়েছিল\" class=\"IiRps \" style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px 0px 16.0002px; font-size: 42.0834px; color: rgba(0, 0, 0, 0.87); line-height: 1.4;\">দায়মুক্তি কী, অতীতে কোন কোন ক্ষেত্রে দায়মুক্তি দেওয়া হয়েছিল</h1></div><div class=\"story-metadata-wrapper H6cQ5\" style=\"border-bottom: 0.8px solid rgba(0, 0, 0, 0.12); margin: 0px;\"><div class=\"author-read-time-wrapper D-0u1\" style=\"align-items: center; display: flex; margin-bottom: 10.0001px; padding: 0px;\"><div class=\"mH-nJ\" style=\"display: inline-block;\"><div class=\"author-details no-author-image o6ue2\" style=\"column-gap: 12.006px; padding-bottom: 0px; display: flex; grid-template-columns: auto;\"><div class=\"author-name-location-wrapper\"><div class=\"print-authors-list zM7oX\" style=\"margin-bottom: 0px; display: inline-flex; flex-wrap: wrap; margin-top: 18px; position: relative;\"><div class=\" contributor-type-7 wqvPE _7cKay\" style=\"--content-color: #595959; font-weight: 700; font-size: 16.187px; display: inline-block; margin-right: 3.996px;\"><span data-author-0=\"আনোয়ার হোসেন\" class=\"contributor-name _8TSJC \" style=\"position: relative; padding-right: 0px; --content-color: #000000de;\">আনোয়ার হোসেন</span></div></div><span class=\"author-location _8-umj\" style=\"--location-color: #6f6f6f; color: rgb(111, 111, 111); font-size: 13.0906px;\">ঢাকা</span></div></div></div></div><div class=\"time-social-share-wrapper _24WTx\" style=\"padding-bottom: 1.9998px; align-items: center; display: flex; justify-content: space-between;\"><div class=\"xuoYp\" style=\"background: none; border: none; color: rgba(0, 0, 0, 0.68); font-size: 14.5567px; cursor: auto;\"><time datetime=\"2026-01-13T11:49:09+06:00\">প্রকাশ: ১৩ জানুয়ারি ২০২৬, ১১: ৪৯</time></div><div class=\"meta-data-icons UmzUb\"><span class=\"fb-twitter\"><span class=\"icons HMTYd\" style=\"position: relative;\"><a aria-label=\"socal share facebook icons\" target=\"_blank\" rel=\"noopener noreferrer\" href=\"https://www.facebook.com/sharer.php?u=https%3A%2F%2Fwww.prothomalo.com%2Fbangladesh%2F0hv8vm1290\" style=\"background-color: initial;\"><svg xmlns=\"http://www.w3.org/2000/svg\" height=\"28\" width=\"28\" viewBox=\"0 0 32 32\" enable-background=\"new 0 0 32 32\" xml:space=\"preserve\"><path fill=\"#1877F2\" d=\"M16,0L16,0c8.837,0,16,7.163,16,16l0,0c0,8.837-7.163,16-16,16l0,0C7.163,32,0,24.837,0,16l0,0 C0,7.163,7.163,0,16,0z\"></path><path fill=\"#FFFFFF\" d=\"M18,17.5h2.5l1-4H18v-2c0-1.03,0-2,2-2h1.5V6.14C21.174,6.097,19.943,6,18.643,6C15.928,6,14,7.657,14,10.7 v2.8h-3v4h3V26h4V17.5z\"></path></svg></a></span><span class=\"icons HMTYd\" style=\"position: relative;\"><a aria-label=\"socal share twitter icons\" target=\"_blank\" rel=\"noopener noreferrer\" href=\"https://twitter.com/intent/tweet?url=https%3A%2F%2Fwww.prothomalo.com%2Fbangladesh%2F0hv8vm1290&amp;text=%E0%A6%A6%E0%A6%BE%E0%A7%9F%E0%A6%AE%E0%A7%81%E0%A6%95%E0%A7%8D%E0%A6%A4%E0%A6%BF%20%E0%A6%95%E0%A7%80%2C%20%E0%A6%85%E0%A6%A4%E0%A7%80%E0%A6%A4%E0%A7%87%20%E0%A6%95%E0%A7%8B%E0%A6%A8%20%E0%A6%95%E0%A7%8B%E0%A6%A8%20%E0%A6%95%E0%A7%8D%E0%A6%B7%E0%A7%87%E0%A6%A4%E0%A7%8D%E0%A6%B0%E0%A7%87%20%E0%A6%A6%E0%A6%BE%E0%A7%9F%E0%A6%AE%E0%A7%81%E0%A6%95%E0%A7%8D%E0%A6%A4%E0%A6%BF%20%E0%A6%A6%E0%A7%87%E0%A6%93%E0%A7%9F%E0%A6%BE%20%E0%A6%B9%E0%A7%9F%E0%A7%87%E0%A6%9B%E0%A6%BF%E0%A6%B2&amp;hashtags=\" style=\"background-color: initial;\"><svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\" enable-background=\"new 0 0 24 24\" xml:space=\"preserve\" height=\"28\" width=\"28\"><circle fill=\"#0F1419\" cx=\"12\" cy=\"12\" r=\"12\"></circle><path fill=\"#FFFFFF\" d=\"M15.531,7h1.662l-3.63,4.236L17.833,17h-3.343l-2.62-3.495L8.876,17H7.212l3.882-4.531L7,7h3.427\r\nl2.366,3.195L15.531,7z M14.947,15.986h0.92L9.926,7.962H8.937L14.947,15.986z\"></path></svg></a></span></span><span class=\"share-button Qsg2v\" style=\"cursor: pointer; position: relative;\"><svg height=\"28\" width=\"28\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 32 32\" enable-background=\"new 0 0 32 32\" xml:space=\"preserve\"><path fill=\"#FFCDD2\" d=\"M16,0L16,0c8.837,0,16,7.163,16,16l0,0c0,8.837-7.163,16-16,16l0,0C7.163,32,0,24.837,0,16l0,0 C0,7.163,7.163,0,16,0z\"></path><path fill=\"#D60000\" d=\"M15.75,18.625H14c-1.435,0-2.844,0.391-4.072,1.133c-1.229,0.742-2.231,1.805-2.9,3.076 C7.009,22.598,7,22.361,7,22.125c0-4.833,3.917-8.75,8.75-8.75V9l8.75,7l-8.75,7V18.625z\"></path></svg></span><span class=\"font-increase \" style=\"cursor: pointer; position: relative;\"><svg height=\"28\" width=\"28\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 32 32\" enable-background=\"new 0 0 32 32\" xml:space=\"preserve\"><path fill=\"#3681CF\" d=\"M16,0L16,0c8.837,0,16,7.163,16,16l0,0c0,8.837-7.163,16-16,16l0,0C7.163,32,0,24.837,0,16l0,0 C0,7.163,7.163,0,16,0z\"></path><path fill=\"#FFFFFF\" d=\"M5,11.342L5.196,11h12.962l0.791,0.791l-0.245,0.391H17.71v1.296c0,0.359,0.001,0.731,0.004,1.117 c0.003,0.386,0.004,0.766,0.004,1.141s0.001,0.734,0.004,1.076c0.003,0.342,0.004,0.65,0.004,0.921c0,0.337,0.001,0.671,0.004,1.003 c0.003,0.332,0.007,0.645,0.012,0.942c0.005,0.296,0.014,0.565,0.024,0.807c0.011,0.242,0.025,0.441,0.041,0.599L17.213,21.5 c-0.043-0.038-0.111-0.098-0.204-0.179c-0.093-0.081-0.187-0.166-0.285-0.253c-0.097-0.087-0.19-0.168-0.277-0.245 c-0.087-0.076-0.15-0.13-0.188-0.163v-0.016c-0.19-0.473-0.448-0.876-0.774-1.211c-0.326-0.334-0.669-0.616-1.027-0.844 c-0.332,0.386-0.722,0.682-1.17,0.889c-0.448,0.206-0.923,0.31-1.423,0.31c-0.364,0-0.733-0.058-1.104-0.175 c-0.373-0.117-0.737-0.298-1.092-0.542c-0.356-0.245-0.698-0.559-1.027-0.942c-0.329-0.383-0.632-0.838-0.909-1.365 c-0.174-0.326-0.333-0.665-0.477-1.015c-0.144-0.351-0.273-0.689-0.387-1.015c-0.114-0.326-0.215-0.63-0.302-0.913 c-0.087-0.283-0.16-0.522-0.22-0.717c0.071-0.043,0.173-0.09,0.306-0.139c0.133-0.049,0.235-0.079,0.306-0.09 c0.076,0.147,0.176,0.329,0.302,0.546c0.125,0.217,0.264,0.448,0.416,0.693c0.19,0.625,0.432,1.172,0.726,1.639 c0.293,0.468,0.616,0.856,0.966,1.166c0.35,0.31,0.718,0.542,1.101,0.697c0.383,0.155,0.757,0.232,1.121,0.232 c0.619,0,1.16-0.209,1.622-0.628c0.201-0.185,0.353-0.394,0.456-0.628c0.103-0.234,0.171-0.462,0.204-0.685 c0.033-0.223,0.038-0.429,0.016-0.62c-0.022-0.19-0.054-0.337-0.098-0.44c-0.12-0.141-0.266-0.247-0.44-0.318 c-0.174-0.071-0.353-0.106-0.538-0.106c-0.054,0-0.093,0.003-0.114,0.008c0.005,0.016,0.008,0.057,0.008,0.122 c0,0.196-0.038,0.383-0.114,0.562c-0.076,0.179-0.182,0.336-0.318,0.469c-0.136,0.133-0.3,0.24-0.493,0.322 c-0.193,0.082-0.406,0.122-0.64,0.122c-0.206,0-0.403-0.043-0.591-0.13c-0.188-0.087-0.352-0.204-0.493-0.351 c-0.142-0.147-0.253-0.319-0.334-0.518C9.64,14.833,9.6,14.622,9.6,14.399v-0.008c0-0.255,0.049-0.484,0.147-0.685 c0.098-0.201,0.232-0.372,0.403-0.514c0.171-0.141,0.375-0.25,0.611-0.326c0.236-0.076,0.496-0.117,0.778-0.122 c0.185,0,0.397,0.02,0.636,0.061c0.239,0.041,0.488,0.117,0.746,0.228c0.258,0.112,0.516,0.265,0.774,0.461 c0.258,0.196,0.499,0.448,0.721,0.758c0.359,0.495,0.586,0.996,0.681,1.504c0.095,0.508,0.102,0.985,0.02,1.431 c0.119,0.163,0.233,0.337,0.342,0.522c0.109,0.185,0.212,0.37,0.31,0.555c0.098,0.185,0.188,0.366,0.269,0.542 c0.081,0.177,0.152,0.341,0.212,0.493c-0.006,0,0.014-0.006,0.057-0.017c-0.027-0.141-0.049-0.304-0.065-0.489 c-0.016-0.185-0.024-0.399-0.024-0.644v-1.72c0-0.603-0.001-1.177-0.004-1.72c-0.003-0.543-0.004-1.038-0.004-1.484v-1.043H5.758 L5,11.342z\"></path><path fill=\"#FFFFFF\" d=\"M19.796,16.511c0.054-0.087,0.115-0.181,0.183-0.281c0.068-0.101,0.14-0.197,0.216-0.289h0.929 c0.201,0,0.418-0.001,0.652-0.004c0.233-0.003,0.473-0.007,0.718-0.012c0-0.359,0.003-0.696,0.008-1.011 c0.006-0.315,0.008-0.587,0.008-0.815v-0.375c0.087-0.065,0.186-0.133,0.298-0.204c0.111-0.071,0.213-0.136,0.306-0.196 c0.054-0.033,0.109-0.065,0.163-0.098c0.054-0.033,0.111-0.068,0.171-0.106l0.432,0.277c-0.006,0.12-0.008,0.242-0.008,0.367 c0,0.125,0,0.255,0,0.391c-0.006,0.234-0.008,0.501-0.008,0.803c0,0.302-0.003,0.618-0.008,0.95c0.343-0.005,0.667-0.01,0.974-0.012 c0.307-0.003,0.578-0.007,0.811-0.012c0.136-0.005,0.268-0.008,0.395-0.008c0.128,0,0.251,0,0.371,0l0.31,0.407l-0.179,0.31 c-0.054,0.092-0.114,0.189-0.179,0.289c-0.065,0.101-0.13,0.197-0.196,0.289c-0.206,0-0.519,0.006-0.937,0.016 c-0.419,0.011-0.878,0.016-1.378,0.016c0,0.244-0.002,0.481-0.004,0.709c-0.003,0.228-0.005,0.441-0.008,0.64 c-0.003,0.198-0.006,0.375-0.008,0.53c-0.003,0.155-0.004,0.281-0.004,0.379c-0.093,0.071-0.193,0.139-0.302,0.204 c-0.109,0.065-0.209,0.125-0.301,0.179c-0.054,0.027-0.109,0.057-0.163,0.09c-0.054,0.033-0.111,0.065-0.171,0.098l-0.432-0.277 c0-0.119,0-0.243,0-0.371c0-0.128,0.003-0.26,0.008-0.395c0.005-0.234,0.008-0.502,0.008-0.803c0-0.302,0.003-0.624,0.008-0.966 c-0.342,0.006-0.667,0.01-0.974,0.012c-0.307,0.003-0.583,0.004-0.827,0.004c-0.142,0.005-0.276,0.008-0.404,0.008 c-0.128,0-0.251,0-0.371,0l-0.285-0.44L19.796,16.511z\"></path></svg></span><span class=\"font-decrease \" style=\"cursor: pointer; position: relative;\"><svg height=\"28\" width=\"28\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 32 32\" enable-background=\"new 0 0 32 32\" xml:space=\"preserve\"><path fill=\"#3681CF\" d=\"M16,0L16,0c8.837,0,16,7.163,16,16l0,0c0,8.837-7.163,16-16,16l0,0C7.163,32,0,24.837,0,16l0,0 C0,7.163,7.163,0,16,0z\"></path><path fill=\"#FFFFFF\" d=\"M5,11.342L5.196,11h12.962l0.791,0.791l-0.245,0.391H17.71v1.296c0,0.359,0.001,0.731,0.004,1.117 c0.003,0.386,0.004,0.766,0.004,1.141s0.001,0.734,0.004,1.076c0.003,0.342,0.004,0.65,0.004,0.921c0,0.337,0.001,0.671,0.004,1.003 c0.003,0.332,0.007,0.645,0.012,0.942c0.005,0.296,0.014,0.565,0.024,0.807c0.011,0.242,0.025,0.441,0.041,0.599L17.213,21.5 c-0.043-0.038-0.111-0.098-0.204-0.179c-0.093-0.081-0.187-0.166-0.285-0.253c-0.097-0.087-0.19-0.168-0.277-0.245 c-0.087-0.076-0.15-0.13-0.188-0.163v-0.016c-0.19-0.473-0.448-0.876-0.774-1.211c-0.326-0.334-0.669-0.616-1.027-0.844 c-0.332,0.386-0.722,0.682-1.17,0.889c-0.448,0.206-0.923,0.31-1.423,0.31c-0.364,0-0.733-0.058-1.104-0.175 c-0.373-0.117-0.737-0.298-1.092-0.542c-0.356-0.245-0.698-0.559-1.027-0.942c-0.329-0.383-0.632-0.838-0.909-1.365 c-0.174-0.326-0.333-0.665-0.477-1.015c-0.144-0.351-0.273-0.689-0.387-1.015c-0.114-0.326-0.215-0.63-0.302-0.913 c-0.087-0.283-0.16-0.522-0.22-0.717c0.071-0.043,0.173-0.09,0.306-0.139c0.133-0.049,0.235-0.079,0.306-0.09 c0.076,0.147,0.176,0.329,0.302,0.546c0.125,0.217,0.264,0.448,0.416,0.693c0.19,0.625,0.432,1.172,0.726,1.639 c0.293,0.468,0.616,0.856,0.966,1.166c0.35,0.31,0.718,0.542,1.101,0.697c0.383,0.155,0.757,0.232,1.121,0.232 c0.619,0,1.16-0.209,1.622-0.628c0.201-0.185,0.353-0.394,0.456-0.628c0.103-0.234,0.171-0.462,0.204-0.685 c0.033-0.223,0.038-0.429,0.016-0.62c-0.022-0.19-0.054-0.337-0.098-0.44c-0.12-0.141-0.266-0.247-0.44-0.318 c-0.174-0.071-0.353-0.106-0.538-0.106c-0.054,0-0.093,0.003-0.114,0.008c0.005,0.016,0.008,0.057,0.008,0.122 c0,0.196-0.038,0.383-0.114,0.562c-0.076,0.179-0.182,0.336-0.318,0.469c-0.136,0.133-0.3,0.24-0.493,0.322 c-0.193,0.082-0.406,0.122-0.64,0.122c-0.206,0-0.403-0.043-0.591-0.13c-0.188-0.087-0.352-0.204-0.493-0.351 c-0.142-0.147-0.253-0.319-0.334-0.518C9.64,14.833,9.6,14.622,9.6,14.399v-0.008c0-0.255,0.049-0.484,0.147-0.685 c0.098-0.201,0.232-0.372,0.403-0.514c0.171-0.141,0.375-0.25,0.611-0.326c0.236-0.076,0.496-0.117,0.778-0.122 c0.185,0,0.397,0.02,0.636,0.061c0.239,0.041,0.488,0.117,0.746,0.228c0.258,0.112,0.516,0.265,0.774,0.461 c0.258,0.196,0.499,0.448,0.721,0.758c0.359,0.495,0.586,0.996,0.681,1.504c0.095,0.508,0.102,0.985,0.02,1.431 c0.119,0.163,0.233,0.337,0.342,0.522c0.109,0.185,0.212,0.37,0.31,0.555c0.098,0.185,0.188,0.366,0.269,0.542 c0.081,0.177,0.152,0.341,0.212,0.493c-0.006,0,0.014-0.006,0.057-0.017c-0.027-0.141-0.049-0.304-0.065-0.489 c-0.016-0.185-0.024-0.399-0.024-0.644v-1.72c0-0.603-0.001-1.177-0.004-1.72c-0.003-0.543-0.004-1.038-0.004-1.484v-1.043H5.758 L5,11.342z\"></path><path fill=\"#FFFFFF\" d=\"M20.307,15.871c0.163,0,0.391-0.002,0.685-0.004c0.294-0.003,0.624-0.005,0.99-0.008 c0.367-0.003,0.755-0.007,1.166-0.012c0.41-0.006,0.82-0.011,1.227-0.017c0.957-0.006,1.984-0.014,3.082-0.024l0.286,0.359 c-0.044,0.06-0.087,0.117-0.13,0.171c-0.044,0.054-0.087,0.109-0.13,0.163c-0.076,0.092-0.156,0.192-0.24,0.298 c-0.085,0.106-0.164,0.2-0.241,0.281c-0.163,0-0.391,0.001-0.685,0.004c-0.293,0.003-0.622,0.006-0.986,0.008 c-0.364,0.003-0.753,0.007-1.166,0.012c-0.413,0.005-0.821,0.011-1.223,0.016c-0.478,0.005-0.972,0.011-1.48,0.017 c-0.508,0.005-1.039,0.011-1.594,0.016l-0.277-0.367c0.108-0.158,0.221-0.314,0.338-0.469 C20.045,16.161,20.171,16.012,20.307,15.871z\"></path></svg></span><span class=\"print-link -tpqp\" style=\"cursor: pointer;\"><svg height=\"28\" width=\"28\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 32 32\" enable-background=\"new 0 0 32 32\" xml:space=\"preserve\"><path fill=\"#595959\" d=\"M16,0L16,0c8.837,0,16,7.163,16,16l0,0c0,8.837-7.163,16-16,16l0,0C7.163,32,0,24.837,0,16l0,0 C0,7.163,7.163,0,16,0z\"></path><path fill=\"#FFFFFF\" d=\"M12,20h8v4h-8V20z M21.6,22.4v-4H10.4v4H8.8c-0.212,0-0.416-0.084-0.566-0.234C8.084,22.016,8,21.812,8,21.6 v-8c0-0.212,0.084-0.416,0.234-0.566C8.384,12.884,8.588,12.8,8.8,12.8h14.4c0.212,0,0.416,0.084,0.566,0.234 C23.916,13.184,24,13.388,24,13.6v8c0,0.212-0.084,0.416-0.234,0.566c-0.15,0.15-0.353,0.234-0.566,0.234H21.6z M10.4,14.4V16h2.4 v-1.6H10.4z M12,8h8c0.212,0,0.416,0.084,0.566,0.234C20.716,8.384,20.8,8.588,20.8,8.8v2.4h-9.6V8.8 c0-0.212,0.084-0.416,0.234-0.566C11.584,8.084,11.788,8,12,8z\"></path></svg></span><span class=\"bookmark\" style=\"position: relative;\"><div class=\"Dp4VG\" style=\"cursor: pointer; display: inline;\"><svg height=\"28\" width=\"28\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 32 32\" enable-background=\"new 0 0 32 32\" xml:space=\"preserve\"><path fill=\"#E0E0E0\" d=\"M16,0L16,0c8.837,0,16,7.163,16,16l0,0c0,8.837-7.163,16-16,16l0,0C7.163,32,0,24.837,0,16l0,0 C0,7.163,7.163,0,16,0z\"></path><path fill=\"#2B2B2B\" d=\"M9.778,8h12.444c0.206,0,0.404,0.082,0.55,0.228C22.918,8.374,23,8.571,23,8.778V23.77 c0,0.065-0.016,0.129-0.047,0.186c-0.031,0.057-0.076,0.106-0.13,0.141c-0.055,0.035-0.117,0.056-0.182,0.062 c-0.065,0.005-0.13-0.006-0.189-0.033L16,21.246l-6.452,2.879c-0.059,0.026-0.124,0.038-0.189,0.033 c-0.065-0.005-0.127-0.026-0.181-0.061c-0.054-0.035-0.099-0.084-0.13-0.14C9.016,23.899,9,23.835,9,23.77V8.778 c0-0.206,0.082-0.404,0.228-0.55C9.374,8.082,9.571,8,9.778,8L9.778,8z M21.444,21.973V9.556H10.556v12.417L16,19.543L21.444,21.973 z M16,16.944l-2.286,1.202l0.436-2.545l-1.849-1.803l2.556-0.372L16,11.111l1.143,2.316l2.555,0.372l-1.849,1.803l0.436,2.545 L16,16.944z\"></path></svg></div></span></div></div><div class=\"floating-metadata-icons print-none Ovtk4 K4qtr\" style=\"align-items: center; display: flex; flex-direction: column; border-bottom-right-radius: 8px; border-top-right-radius: 8px; box-shadow: rgba(0, 0, 0, 0.25) 0px 1.9998px 7.9992px 0px; left: -85px; position: fixed; top: 70px; transition: 0.15s; z-index: 3;\"><button class=\"_57-u-\" style=\"font-size: 18px; line-height: 1.15; margin-bottom: 3.996px; overflow: visible; box-shadow: none; outline-style: none; outline-width: initial; align-items: center; background-color: rgba(0, 0, 0, 0.56); border-width: initial; border-style: none; border-color: initial; border-top-right-radius: 8px; display: flex; height: 32px; justify-content: center; padding: 3.996px; transition: border-radius 0.15s; width: 70px;\"><svg xmlns=\"http://www.w3.org/2000/svg\" fill=\"none\" class=\"_7VZb-\"><path d=\"m8.326 12 3.875 3.9c.183.183.279.413.287.688a.93.93 0 0 1-.287.712.949.949 0 0 1-.7.275.948.948 0 0 1-.7-.275l-4.6-4.6a.877.877 0 0 1-.213-.325A1.107 1.107 0 0 1 5.926 12c0-.133.02-.258.062-.375a.877.877 0 0 1 .213-.325l4.6-4.6a.977.977 0 0 1 .687-.287.93.93 0 0 1 .713.287.948.948 0 0 1 .275.7.948.948 0 0 1-.275.7L8.326 12zm6.6 0 3.875 3.9c.183.183.279.413.287.688a.93.93 0 0 1-.287.712.949.949 0 0 1-.7.275.948.948 0 0 1-.7-.275l-4.6-4.6a.876.876 0 0 1-.213-.325 1.106 1.106 0 0 1-.062-.375c0-.133.02-.258.062-.375a.876.876 0 0 1 .213-.325l4.6-4.6a.977.977 0 0 1 .687-.287.93.93 0 0 1 .713.287.948.948 0 0 1 .275.7.948.948 0 0 1-.275.7L14.926 12z\" fill=\"#fff\" fill-opacity=\".87\"></path></svg></button><div class=\"wIXRi\" style=\"gap: 7.9992px; padding: 10.0001px 0px; width: 70px; align-items: center; display: flex; flex-direction: column;\"><span class=\"yT2WB\" style=\"color: rgba(0, 0, 0, 0.56); font-size: 13.0906px; font-weight: 700; text-align: center;\">শেয়ার করুন</span><div class=\"meta-data-icons UmzUb\" style=\"align-items: center; display: flex; flex-direction: column; gap: 7.9992px; justify-content: center;\"><span class=\"fb-twitter\" style=\"align-items: center; display: flex; flex-direction: column; gap: 7.9992px; justify-content: center;\"><span class=\"icons HMTYd\" style=\"position: relative; height: 30px; width: 30px;\"><a aria-label=\"socal share facebook icons\" target=\"_blank\" rel=\"noopener noreferrer\" href=\"https://www.facebook.com/sharer.php?u=https%3A%2F%2Fwww.prothomalo.com%2Fbangladesh%2F0hv8vm1290\" style=\"background-color: initial; height: 30px; width: 30px; display: block;\"><svg xmlns=\"http://www.w3.org/2000/svg\" height=\"28\" width=\"28\" viewBox=\"0 0 32 32\" enable-background=\"new 0 0 32 32\" xml:space=\"preserve\"><path fill=\"#1877F2\" d=\"M16,0L16,0c8.837,0,16,7.163,16,16l0,0c0,8.837-7.163,16-16,16l0,0C7.163,32,0,24.837,0,16l0,0 C0,7.163,7.163,0,16,0z\"></path><path fill=\"#FFFFFF\" d=\"M18,17.5h2.5l1-4H18v-2c0-1.03,0-2,2-2h1.5V6.14C21.174,6.097,19.943,6,18.643,6C15.928,6,14,7.657,14,10.7 v2.8h-3v4h3V26h4V17.5z\"></path></svg></a></span><span class=\"icons HMTYd\" style=\"position: relative; height: 30px; width: 30px;\"><a aria-label=\"socal share twitter icons\" target=\"_blank\" rel=\"noopener noreferrer\" href=\"https://twitter.com/intent/tweet?url=https%3A%2F%2Fwww.prothomalo.com%2Fbangladesh%2F0hv8vm1290&amp;text=%E0%A6%A6%E0%A6%BE%E0%A7%9F%E0%A6%AE%E0%A7%81%E0%A6%95%E0%A7%8D%E0%A6%A4%E0%A6%BF%20%E0%A6%95%E0%A7%80%2C%20%E0%A6%85%E0%A6%A4%E0%A7%80%E0%A6%A4%E0%A7%87%20%E0%A6%95%E0%A7%8B%E0%A6%A8%20%E0%A6%95%E0%A7%8B%E0%A6%A8%20%E0%A6%95%E0%A7%8D%E0%A6%B7%E0%A7%87%E0%A6%A4%E0%A7%8D%E0%A6%B0%E0%A7%87%20%E0%A6%A6%E0%A6%BE%E0%A7%9F%E0%A6%AE%E0%A7%81%E0%A6%95%E0%A7%8D%E0%A6%A4%E0%A6%BF%20%E0%A6%A6%E0%A7%87%E0%A6%93%E0%A7%9F%E0%A6%BE%20%E0%A6%B9%E0%A7%9F%E0%A7%87%E0%A6%9B%E0%A6%BF%E0%A6%B2&amp;hashtags=\" style=\"background-color: initial; height: 30px; width: 30px; display: block;\"><svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\" enable-background=\"new 0 0 24 24\" xml:space=\"preserve\" height=\"28\" width=\"28\"><circle fill=\"#0F1419\" cx=\"12\" cy=\"12\" r=\"12\"></circle><path fill=\"#FFFFFF\" d=\"M15.531,7h1.662l-3.63,4.236L17.833,17h-3.343l-2.62-3.495L8.876,17H7.212l3.882-4.531L7,7h3.427\r\nl2.366,3.195L15.531,7z M14.947,15.986h0.92L9.926,7.962H8.937L14.947,15.986z\"></path></svg></a></span></span><span class=\"share-button Qsg2v\" style=\"cursor: pointer; position: relative; height: 30px; width: 30px; margin-bottom: 10.0001px;\"><svg height=\"28\" width=\"28\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 32 32\" enable-background=\"new 0 0 32 32\" xml:space=\"preserve\"><path fill=\"#FFCDD2\" d=\"M16,0L16,0c8.837,0,16,7.163,16,16l0,0c0,8.837-7.163,16-16,16l0,0C7.163,32,0,24.837,0,16l0,0 C0,7.163,7.163,0,16,0z\"></path><path fill=\"#D60000\" d=\"M15.75,18.625H14c-1.435,0-2.844,0.391-4.072,1.133c-1.229,0.742-2.231,1.805-2.9,3.076 C7.009,22.598,7,22.361,7,22.125c0-4.833,3.917-8.75,8.75-8.75V9l8.75,7l-8.75,7V18.625z\"></path></svg></span><span class=\"font-increase \" style=\"cursor: pointer; position: relative; height: 30px; margin: 0px; padding: 0px; width: 30px;\"><svg height=\"28\" width=\"28\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 32 32\" enable-background=\"new 0 0 32 32\" xml:space=\"preserve\"><path fill=\"#3681CF\" d=\"M16,0L16,0c8.837,0,16,7.163,16,16l0,0c0,8.837-7.163,16-16,16l0,0C7.163,32,0,24.837,0,16l0,0 C0,7.163,7.163,0,16,0z\"></path><path fill=\"#FFFFFF\" d=\"M5,11.342L5.196,11h12.962l0.791,0.791l-0.245,0.391H17.71v1.296c0,0.359,0.001,0.731,0.004,1.117 c0.003,0.386,0.004,0.766,0.004,1.141s0.001,0.734,0.004,1.076c0.003,0.342,0.004,0.65,0.004,0.921c0,0.337,0.001,0.671,0.004,1.003 c0.003,0.332,0.007,0.645,0.012,0.942c0.005,0.296,0.014,0.565,0.024,0.807c0.011,0.242,0.025,0.441,0.041,0.599L17.213,21.5 c-0.043-0.038-0.111-0.098-0.204-0.179c-0.093-0.081-0.187-0.166-0.285-0.253c-0.097-0.087-0.19-0.168-0.277-0.245 c-0.087-0.076-0.15-0.13-0.188-0.163v-0.016c-0.19-0.473-0.448-0.876-0.774-1.211c-0.326-0.334-0.669-0.616-1.027-0.844 c-0.332,0.386-0.722,0.682-1.17,0.889c-0.448,0.206-0.923,0.31-1.423,0.31c-0.364,0-0.733-0.058-1.104-0.175 c-0.373-0.117-0.737-0.298-1.092-0.542c-0.356-0.245-0.698-0.559-1.027-0.942c-0.329-0.383-0.632-0.838-0.909-1.365 c-0.174-0.326-0.333-0.665-0.477-1.015c-0.144-0.351-0.273-0.689-0.387-1.015c-0.114-0.326-0.215-0.63-0.302-0.913 c-0.087-0.283-0.16-0.522-0.22-0.717c0.071-0.043,0.173-0.09,0.306-0.139c0.133-0.049,0.235-0.079,0.306-0.09 c0.076,0.147,0.176,0.329,0.302,0.546c0.125,0.217,0.264,0.448,0.416,0.693c0.19,0.625,0.432,1.172,0.726,1.639 c0.293,0.468,0.616,0.856,0.966,1.166c0.35,0.31,0.718,0.542,1.101,0.697c0.383,0.155,0.757,0.232,1.121,0.232 c0.619,0,1.16-0.209,1.622-0.628c0.201-0.185,0.353-0.394,0.456-0.628c0.103-0.234,0.171-0.462,0.204-0.685 c0.033-0.223,0.038-0.429,0.016-0.62c-0.022-0.19-0.054-0.337-0.098-0.44c-0.12-0.141-0.266-0.247-0.44-0.318 c-0.174-0.071-0.353-0.106-0.538-0.106c-0.054,0-0.093,0.003-0.114,0.008c0.005,0.016,0.008,0.057,0.008,0.122 c0,0.196-0.038,0.383-0.114,0.562c-0.076,0.179-0.182,0.336-0.318,0.469c-0.136,0.133-0.3,0.24-0.493,0.322 c-0.193,0.082-0.406,0.122-0.64,0.122c-0.206,0-0.403-0.043-0.591-0.13c-0.188-0.087-0.352-0.204-0.493-0.351 c-0.142-0.147-0.253-0.319-0.334-0.518C9.64,14.833,9.6,14.622,9.6,14.399v-0.008c0-0.255,0.049-0.484,0.147-0.685 c0.098-0.201,0.232-0.372,0.403-0.514c0.171-0.141,0.375-0.25,0.611-0.326c0.236-0.076,0.496-0.117,0.778-0.122 c0.185,0,0.397,0.02,0.636,0.061c0.239,0.041,0.488,0.117,0.746,0.228c0.258,0.112,0.516,0.265,0.774,0.461 c0.258,0.196,0.499,0.448,0.721,0.758c0.359,0.495,0.586,0.996,0.681,1.504c0.095,0.508,0.102,0.985,0.02,1.431 c0.119,0.163,0.233,0.337,0.342,0.522c0.109,0.185,0.212,0.37,0.31,0.555c0.098,0.185,0.188,0.366,0.269,0.542 c0.081,0.177,0.152,0.341,0.212,0.493c-0.006,0,0.014-0.006,0.057-0.017c-0.027-0.141-0.049-0.304-0.065-0.489 c-0.016-0.185-0.024-0.399-0.024-0.644v-1.72c0-0.603-0.001-1.177-0.004-1.72c-0.003-0.543-0.004-1.038-0.004-1.484v-1.043H5.758 L5,11.342z\"></path><path fill=\"#FFFFFF\" d=\"M19.796,16.511c0.054-0.087,0.115-0.181,0.183-0.281c0.068-0.101,0.14-0.197,0.216-0.289h0.929 c0.201,0,0.418-0.001,0.652-0.004c0.233-0.003,0.473-0.007,0.718-0.012c0-0.359,0.003-0.696,0.008-1.011 c0.006-0.315,0.008-0.587,0.008-0.815v-0.375c0.087-0.065,0.186-0.133,0.298-0.204c0.111-0.071,0.213-0.136,0.306-0.196 c0.054-0.033,0.109-0.065,0.163-0.098c0.054-0.033,0.111-0.068,0.171-0.106l0.432,0.277c-0.006,0.12-0.008,0.242-0.008,0.367 c0,0.125,0,0.255,0,0.391c-0.006,0.234-0.008,0.501-0.008,0.803c0,0.302-0.003,0.618-0.008,0.95c0.343-0.005,0.667-0.01,0.974-0.012 c0.307-0.003,0.578-0.007,0.811-0.012c0.136-0.005,0.268-0.008,0.395-0.008c0.128,0,0.251,0,0.371,0l0.31,0.407l-0.179,0.31 c-0.054,0.092-0.114,0.189-0.179,0.289c-0.065,0.101-0.13,0.197-0.196,0.289c-0.206,0-0.519,0.006-0.937,0.016 c-0.419,0.011-0.878,0.016-1.378,0.016c0,0.244-0.002,0.481-0.004,0.709c-0.003,0.228-0.005,0.441-0.008,0.64 c-0.003,0.198-0.006,0.375-0.008,0.53c-0.003,0.155-0.004,0.281-0.004,0.379c-0.093,0.071-0.193,0.139-0.302,0.204 c-0.109,0.065-0.209,0.125-0.301,0.179c-0.054,0.027-0.109,0.057-0.163,0.09c-0.054,0.033-0.111,0.065-0.171,0.098l-0.432-0.277 c0-0.119,0-0.243,0-0.371c0-0.128,0.003-0.26,0.008-0.395c0.005-0.234,0.008-0.502,0.008-0.803c0-0.302,0.003-0.624,0.008-0.966 c-0.342,0.006-0.667,0.01-0.974,0.012c-0.307,0.003-0.583,0.004-0.827,0.004c-0.142,0.005-0.276,0.008-0.404,0.008 c-0.128,0-0.251,0-0.371,0l-0.285-0.44L19.796,16.511z\"></path></svg></span><span class=\"font-decrease \" style=\"cursor: pointer; position: relative; height: 30px; margin: 0px; padding: 0px; width: 30px;\"><svg height=\"28\" width=\"28\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 32 32\" enable-background=\"new 0 0 32 32\" xml:space=\"preserve\"><path fill=\"#3681CF\" d=\"M16,0L16,0c8.837,0,16,7.163,16,16l0,0c0,8.837-7.163,16-16,16l0,0C7.163,32,0,24.837,0,16l0,0 C0,7.163,7.163,0,16,0z\"></path><path fill=\"#FFFFFF\" d=\"M5,11.342L5.196,11h12.962l0.791,0.791l-0.245,0.391H17.71v1.296c0,0.359,0.001,0.731,0.004,1.117 c0.003,0.386,0.004,0.766,0.004,1.141s0.001,0.734,0.004,1.076c0.003,0.342,0.004,0.65,0.004,0.921c0,0.337,0.001,0.671,0.004,1.003 c0.003,0.332,0.007,0.645,0.012,0.942c0.005,0.296,0.014,0.565,0.024,0.807c0.011,0.242,0.025,0.441,0.041,0.599L17.213,21.5 c-0.043-0.038-0.111-0.098-0.204-0.179c-0.093-0.081-0.187-0.166-0.285-0.253c-0.097-0.087-0.19-0.168-0.277-0.245 c-0.087-0.076-0.15-0.13-0.188-0.163v-0.016c-0.19-0.473-0.448-0.876-0.774-1.211c-0.326-0.334-0.669-0.616-1.027-0.844 c-0.332,0.386-0.722,0.682-1.17,0.889c-0.448,0.206-0.923,0.31-1.423,0.31c-0.364,0-0.733-0.058-1.104-0.175 c-0.373-0.117-0.737-0.298-1.092-0.542c-0.356-0.245-0.698-0.559-1.027-0.942c-0.329-0.383-0.632-0.838-0.909-1.365 c-0.174-0.326-0.333-0.665-0.477-1.015c-0.144-0.351-0.273-0.689-0.387-1.015c-0.114-0.326-0.215-0.63-0.302-0.913 c-0.087-0.283-0.16-0.522-0.22-0.717c0.071-0.043,0.173-0.09,0.306-0.139c0.133-0.049,0.235-0.079,0.306-0.09 c0.076,0.147,0.176,0.329,0.302,0.546c0.125,0.217,0.264,0.448,0.416,0.693c0.19,0.625,0.432,1.172,0.726,1.639 c0.293,0.468,0.616,0.856,0.966,1.166c0.35,0.31,0.718,0.542,1.101,0.697c0.383,0.155,0.757,0.232,1.121,0.232 c0.619,0,1.16-0.209,1.622-0.628c0.201-0.185,0.353-0.394,0.456-0.628c0.103-0.234,0.171-0.462,0.204-0.685 c0.033-0.223,0.038-0.429,0.016-0.62c-0.022-0.19-0.054-0.337-0.098-0.44c-0.12-0.141-0.266-0.247-0.44-0.318 c-0.174-0.071-0.353-0.106-0.538-0.106c-0.054,0-0.093,0.003-0.114,0.008c0.005,0.016,0.008,0.057,0.008,0.122 c0,0.196-0.038,0.383-0.114,0.562c-0.076,0.179-0.182,0.336-0.318,0.469c-0.136,0.133-0.3,0.24-0.493,0.322 c-0.193,0.082-0.406,0.122-0.64,0.122c-0.206,0-0.403-0.043-0.591-0.13c-0.188-0.087-0.352-0.204-0.493-0.351 c-0.142-0.147-0.253-0.319-0.334-0.518C9.64,14.833,9.6,14.622,9.6,14.399v-0.008c0-0.255,0.049-0.484,0.147-0.685 c0.098-0.201,0.232-0.372,0.403-0.514c0.171-0.141,0.375-0.25,0.611-0.326c0.236-0.076,0.496-0.117,0.778-0.122 c0.185,0,0.397,0.02,0.636,0.061c0.239,0.041,0.488,0.117,0.746,0.228c0.258,0.112,0.516,0.265,0.774,0.461 c0.258,0.196,0.499,0.448,0.721,0.758c0.359,0.495,0.586,0.996,0.681,1.504c0.095,0.508,0.102,0.985,0.02,1.431 c0.119,0.163,0.233,0.337,0.342,0.522c0.109,0.185,0.212,0.37,0.31,0.555c0.098,0.185,0.188,0.366,0.269,0.542 c0.081,0.177,0.152,0.341,0.212,0.493c-0.006,0,0.014-0.006,0.057-0.017c-0.027-0.141-0.049-0.304-0.065-0.489 c-0.016-0.185-0.024-0.399-0.024-0.644v-1.72c0-0.603-0.001-1.177-0.004-1.72c-0.003-0.543-0.004-1.038-0.004-1.484v-1.043H5.758 L5,11.342z\"></path><path fill=\"#FFFFFF\" d=\"M20.307,15.871c0.163,0,0.391-0.002,0.685-0.004c0.294-0.003,0.624-0.005,0.99-0.008 c0.367-0.003,0.755-0.007,1.166-0.012c0.41-0.006,0.82-0.011,1.227-0.017c0.957-0.006,1.984-0.014,3.082-0.024l0.286,0.359 c-0.044,0.06-0.087,0.117-0.13,0.171c-0.044,0.054-0.087,0.109-0.13,0.163c-0.076,0.092-0.156,0.192-0.24,0.298 c-0.085,0.106-0.164,0.2-0.241,0.281c-0.163,0-0.391,0.001-0.685,0.004c-0.293,0.003-0.622,0.006-0.986,0.008 c-0.364,0.003-0.753,0.007-1.166,0.012c-0.413,0.005-0.821,0.011-1.223,0.016c-0.478,0.005-0.972,0.011-1.48,0.017 c-0.508,0.005-1.039,0.011-1.594,0.016l-0.277-0.367c0.108-0.158,0.221-0.314,0.338-0.469 C20.045,16.161,20.171,16.012,20.307,15.871z\"></path></svg></span><span class=\"print-link -tpqp\" style=\"cursor: pointer; height: 30px; width: 30px;\"><svg height=\"28\" width=\"28\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 32 32\" enable-background=\"new 0 0 32 32\" xml:space=\"preserve\"><path fill=\"#595959\" d=\"M16,0L16,0c8.837,0,16,7.163,16,16l0,0c0,8.837-7.163,16-16,16l0,0C7.163,32,0,24.837,0,16l0,0 C0,7.163,7.163,0,16,0z\"></path><path fill=\"#FFFFFF\" d=\"M12,20h8v4h-8V20z M21.6,22.4v-4H10.4v4H8.8c-0.212,0-0.416-0.084-0.566-0.234C8.084,22.016,8,21.812,8,21.6 v-8c0-0.212,0.084-0.416,0.234-0.566C8.384,12.884,8.588,12.8,8.8,12.8h14.4c0.212,0,0.416,0.084,0.566,0.234 C23.916,13.184,24,13.388,24,13.6v8c0,0.212-0.084,0.416-0.234,0.566c-0.15,0.15-0.353,0.234-0.566,0.234H21.6z M10.4,14.4V16h2.4 v-1.6H10.4z M12,8h8c0.212,0,0.416,0.084,0.566,0.234C20.716,8.384,20.8,8.588,20.8,8.8v2.4h-9.6V8.8 c0-0.212,0.084-0.416,0.234-0.566C11.584,8.084,11.788,8,12,8z\"></path></svg></span><span class=\"bookmark\" style=\"position: relative;\"><div class=\"Dp4VG\" style=\"cursor: pointer; display: inline;\"><svg height=\"28\" width=\"28\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 32 32\" enable-background=\"new 0 0 32 32\" xml:space=\"preserve\"><path fill=\"#E0E0E0\" d=\"M16,0L16,0c8.837,0,16,7.163,16,16l0,0c0,8.837-7.163,16-16,16l0,0C7.163,32,0,24.837,0,16l0,0 C0,7.163,7.163,0,16,0z\"></path><path fill=\"#2B2B2B\" d=\"M9.778,8h12.444c0.206,0,0.404,0.082,0.55,0.228C22.918,8.374,23,8.571,23,8.778V23.77 c0,0.065-0.016,0.129-0.047,0.186c-0.031,0.057-0.076,0.106-0.13,0.141c-0.055,0.035-0.117,0.056-0.182,0.062 c-0.065,0.005-0.13-0.006-0.189-0.033L16,21.246l-6.452,2.879c-0.059,0.026-0.124,0.038-0.189,0.033 c-0.065-0.005-0.127-0.026-0.181-0.061c-0.054-0.035-0.099-0.084-0.13-0.14C9.016,23.899,9,23.835,9,23.77V8.778 c0-0.206,0.082-0.404,0.228-0.55C9.374,8.082,9.571,8,9.778,8L9.778,8z M21.444,21.973V9.556H10.556v12.417L16,19.543L21.444,21.973 z M16,16.944l-2.286,1.202l0.436-2.545l-1.849-1.803l2.556-0.372L16,11.111l1.143,2.316l2.555,0.372l-1.849,1.803l0.436,2.545 L16,16.944z\"></path></svg></div></span></div><a class=\"Dv9TB\" aria-label=\"Google News\" href=\"https://news.google.com/publications/CAAqBwgKMOfGlwswmfCuAw?hl=bn&amp;gl=BD&amp;ceid=BD%3Abn\" target=\"_blank\" rel=\"noreferrer\" style=\"background-color: initial; align-items: center; display: flex; flex-direction: column; gap: 0px; margin-top: 10.0001px; position: relative;\"><span class=\"yT2WB\" style=\"color: rgba(0, 0, 0, 0.56); font-size: 13.0906px; font-weight: 700; text-align: center;\">ফলো করুন</span><svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\" enable-background=\"new 0 0 24 24\" xml:space=\"preserve\" height=\"36px\" width=\"36px\" class=\"-AEya\"><path fill=\"#0C9D58\" d=\"M17.909,15.1c0,0.278-0.23,0.506-0.51,0.506H6.601c-0.281,0-0.51-0.228-0.51-0.506V4.506  C6.091,4.228,6.32,4,6.601,4h10.798c0.281,0,0.51,0.228,0.51,0.506L17.909,15.1L17.909,15.1z\"></path><path opacity=\"0.2\" fill=\"#004D40\" enable-background=\"new\" d=\"M17.909,6.723l-4.047-0.521l4.047,1.086V6.723z\"></path><path opacity=\"0.2\" fill=\"#004D40\" enable-background=\"new    \" d=\"M12.195,4.552L6.067,7.289l6.773-2.465V4.817  C12.721,4.561,12.431,4.442,12.195,4.552z\"></path><path opacity=\"0.2\" fill=\"#FFFFFF\" enable-background=\"new\" d=\"M17.399,4H6.601c-0.281,0-0.51,0.228-0.51,0.506V4.62  c0-0.278,0.23-0.507,0.51-0.507h10.798c0.281,0,0.51,0.228,0.51,0.507V4.506C17.909,4.228,17.68,4,17.399,4z\"></path><path fill=\"#EA4335\" d=\"M8.711,14.774c-0.073,0.272,0.073,0.55,0.324,0.617l10.001,2.69c0.251,0.067,0.516-0.1,0.589-0.372  l2.356-8.793c0.073-0.272-0.073-0.55-0.324-0.617l-10.001-2.69c-0.251-0.067-0.516,0.1-0.589,0.372L8.711,14.774z\"></path><path opacity=\"0.2\" fill=\"#3E2723\" enable-background=\"new    \" d=\"M19.727,12.054l0.526,3.196l-0.526,1.964V12.054z\"></path><path opacity=\"0.2\" fill=\"#3E2723\" enable-background=\"new\" d=\"M13.909,6.333l0.471,0.127l0.292,1.972L13.909,6.333z\"></path><path opacity=\"0.2\" fill=\"#FFFFFF\" enable-background=\"new\" d=\"M21.657,8.299l-10.001-2.69c-0.251-0.067-0.516,0.1-0.589,0.372  l-2.356,8.793c-0.004,0.015-0.005,0.03-0.008,0.044l2.338-8.726c0.073-0.272,0.338-0.44,0.589-0.372l10.001,2.69  c0.237,0.064,0.378,0.315,0.331,0.573l0.018-0.067C22.054,8.644,21.908,8.366,21.657,8.299z\"></path><path fill=\"#FFC107\" d=\"M16.588,13.692c0.096,0.265-0.025,0.554-0.269,0.643L5.766,18.175c-0.244,0.089-0.523-0.055-0.619-0.32  L2.033,9.302C1.937,9.037,2.058,8.748,2.302,8.659l10.554-3.841c0.244-0.089,0.523,0.055,0.619,0.32L16.588,13.692z\"></path><path opacity=\"0.2\" fill=\"#FFFFFF\" enable-background=\"new\" d=\"M2.073,9.409C1.977,9.145,2.098,8.856,2.342,8.767l10.554-3.841  c0.241-0.088,0.516,0.052,0.615,0.311l-0.036-0.1c-0.096-0.265-0.375-0.409-0.619-0.32L2.302,8.659  C2.058,8.748,1.937,9.037,2.033,9.302l3.114,8.554c0.001,0.003,0.003,0.005,0.004,0.008L2.073,9.409z\"></path><path fill=\"#4285F4\" d=\"M19.727,19.852c0,0.281-0.23,0.511-0.511,0.511H4.784c-0.281,0-0.511-0.23-0.511-0.511V8.943  c0-0.281,0.23-0.511,0.511-0.511h14.432c0.281,0,0.511,0.23,0.511,0.511V19.852z\"></path><path fill=\"#FFFFFF\" d=\"M16.972,12.75h-4.318v-1.136h4.318c0.125,0,0.227,0.102,0.227,0.227v0.682  C17.199,12.648,17.097,12.75,16.972,12.75z M16.972,17.068h-4.318v-1.136h4.318c0.125,0,0.227,0.102,0.227,0.227v0.682  C17.199,16.966,17.097,17.068,16.972,17.068z M17.653,14.909h-5v-1.136h5c0.125,0,0.227,0.102,0.227,0.227v0.682  C17.881,14.807,17.779,14.909,17.653,14.909z\"></path><path opacity=\"0.2\" fill=\"#1A237E\" enable-background=\"new\" d=\"M19.216,20.25H4.784c-0.281,0-0.511-0.23-0.511-0.511v0.114  c0,0.281,0.23,0.511,0.511,0.511h14.432c0.281,0,0.511-0.23,0.511-0.511v-0.114C19.727,20.02,19.497,20.25,19.216,20.25z\"></path><path opacity=\"0.2\" fill=\"#FFFFFF\" enable-background=\"new\" d=\"M4.784,8.545h14.432c0.281,0,0.511,0.23,0.511,0.511V8.943  c0-0.281-0.23-0.511-0.511-0.511H4.784c-0.281,0-0.511,0.23-0.511,0.511v0.114C4.273,8.776,4.503,8.545,4.784,8.545z\"></path><path fill=\"#FFFFFF\" d=\"M8.79,13.886v1.025h1.471c-0.122,0.624-0.67,1.077-1.471,1.077c-0.893,0-1.617-0.755-1.617-1.648  s0.724-1.648,1.617-1.648c0.402,0,0.762,0.138,1.046,0.409v0.001l0.778-0.778c-0.473-0.441-1.089-0.711-1.825-0.711  c-1.506,0-2.727,1.221-2.727,2.727s1.221,2.727,2.727,2.727c1.575,0,2.611-1.107,2.611-2.665c0-0.179-0.016-0.351-0.043-0.517H8.79z  \"></path><path fill=\"#1A237E\" d=\"M8.818,14.911v0.114h1.443c0.011-0.037,0.02-0.075,0.028-0.114H8.818z\"></path><path fill=\"#1A237E\" d=\"M8.818,17.068c-1.487,0-2.696-1.19-2.726-2.67c0,0.019-0.002,0.038-0.002,0.057  c0,1.506,1.221,2.727,2.727,2.727c1.575,0,2.611-1.107,2.611-2.665c0-0.013-0.002-0.024-0.002-0.037  C11.394,15.997,10.367,17.068,8.818,17.068z M9.864,13.102c-0.284-0.271-0.644-0.409-1.046-0.409c-0.893,0-1.617,0.755-1.617,1.648  c0,0.019,0.002,0.038,0.003,0.057c0.03-0.868,0.74-1.591,1.614-1.591c0.402,0,0.762,0.138,1.046,0.409v0.001l0.835-0.835  c-0.019-0.018-0.041-0.035-0.061-0.052L9.864,13.102L9.864,13.102z\"></path><path opacity=\"0.2\" fill=\"#1A237E\" enable-background=\"new\" d=\"M17.199,12.636v-0.114c0,0.125-0.102,0.227-0.227,0.227h-4.318  v0.114h4.318C17.097,12.864,17.199,12.762,17.199,12.636z M16.972,17.068h-4.318v0.114h4.318c0.125,0,0.227-0.102,0.227-0.227  v-0.114C17.199,16.966,17.097,17.068,16.972,17.068z M17.653,14.909h-5v0.114h5c0.125,0,0.227-0.102,0.227-0.227v-0.113  C17.881,14.807,17.779,14.909,17.653,14.909z\"></path><radialGradient id=\"SVGID_25_\" cx=\"-270.3468\" cy=\"411.8614\" r=\"1\" gradientTransform=\"matrix(19.4497 0 0 -19.4497 5264.6719 8015.9062)\" gradientUnits=\"userSpaceOnUse\"></radialGradient><path fill=\"url(#SVGID_25_)\" d=\"M21.657,8.299l-3.748-1.008V4.506c0-0.278-0.23-0.506-0.51-0.506H6.601  c-0.281,0-0.51,0.228-0.51,0.506V7.28L2.302,8.659C2.058,8.748,1.937,9.037,2.033,9.302l2.239,6.153v4.397  c0,0.281,0.23,0.511,0.511,0.511h14.432c0.281,0,0.511-0.23,0.511-0.511v-2.525l2.254-8.412C22.054,8.644,21.908,8.366,21.657,8.299  z\"></path></svg></a></div></div></div></div><div class=\"story-content no-key-elements\" style=\"font-family: Shurjo, &quot;Siyam Rupali&quot;, Roboto, Arial, Helvetica, monospace; font-size: 18px;\"><div class=\"story-page-hero RJoJJ\" style=\"cursor: text; margin: 23.994px auto 16.0002px; width: 622px; position: relative; max-width: 622px;\"><div class=\"Td4Ec\" style=\"position: relative; overflow: hidden;\"><div class=\" qt-image-dynamic image3x2 card-image-wrapper JCQpo _8mCoa UUq0z\" style=\"background-position: 50% center; background-repeat: no-repeat; overflow: hidden; position: relative; background-color: rgb(241, 241, 241); padding-top: 414.625px; background-image: url(&quot;/media-placeholder.svg&quot;);\"><figure class=\"qt-figure\" style=\"margin-bottom: 0px; max-width: 100%; padding: 0px; overflow: hidden;\"><picture class=\"qt-image zoom-desktop \" style=\"transition: transform 0.1s ease-out; inset: 0px; height: 414.625px; object-fit: cover; position: absolute; width: 622px;\"><img src=\"https://media.prothomalo.com/prothomalo-bangla%2F2026-01-13%2F0kbkie51%2Fprothomalo-bangla2026-01-07s2zuc3tqWhatsApp-Image-2026-01-07-at-1.42.30-PM.avif?rect=1%2C0%2C621%2C414&amp;w=622&amp;auto=format%2Ccompress&amp;fmt=avif\" srcset=\"//media.prothomalo.com/prothomalo-bangla%2F2026-01-13%2F0kbkie51%2Fprothomalo-bangla2026-01-07s2zuc3tqWhatsApp-Image-2026-01-07-at-1.42.30-PM.avif?rect=1%2C0%2C621%2C414&amp;w=622&amp;auto=format%2Ccompress&amp;fmt=avif 622w\" sizes=\"(max-width: 500px) 98%, (max-width: 875px) 48%, 23%\" class=\"qt-image image\" data-bg=\"/media-placeholder.svg\" fetchpriority=\"low\" alt=\"জুলাই গণ–অভ্যুত্থানে অংশগ্রহণকারীদের ১ জুলাই থেকে ৮ আগস্ট পর্যন্ত পরিচালিত সব কর্মকাণ্ডের জন্য দায়মুক্তি দিয়ে অধ্যাদেশ জারির দাবিতে গত ৭ জানুয়ারি সংবাদ সম্মেলন করে বৈষম্যবিরোধী ছাত্র আন্দোলন\" style=\"border-style: none; margin: 0px; max-width: 100%; padding: 0px; inset: 0px; height: 414.625px; object-fit: cover; position: absolute; width: 622px;\"></picture></figure></div><div class=\"_5NJPB\" style=\"align-items: center; background-color: rgb(243, 243, 243); bottom: 0px; display: flex; height: 66px; justify-content: center; margin: auto; padding: 5.994px 0px; position: absolute; transition: transform 0.5s ease-out, -webkit-transform 0.5s ease-out; width: 622px; z-index: 1;\"><div title=\"Close\" class=\"P75Be\" style=\"border-radius: 12.006px 12.006px 0px 0px; cursor: pointer; display: inline-block; height: 24px; position: absolute; right: 0px; text-align: center; top: -21.996px; width: 24px;\"><svg xmlns=\"http://www.w3.org/2000/svg\" width=\"20\" height=\"20\" viewBox=\"-5 -5 24 24\"><path fill=\"#555555\" fill-rule=\"evenodd\" d=\"M12.639 13.767L7 8.128l-5.639 5.638a.8.8 0 01-1.127-1.127l5.639-5.638L.234 1.362A.8.8 0 011.361.235L7 5.874 12.639.235a.8.8 0 011.127 1.127L8.127 7l5.639 5.638a.8.8 0 11-1.127 1.129z\"></path></svg></div><div class=\"CSKgh\" style=\"overflow: hidden; position: relative; width: 622px;\"><div data-lang=\"বিজ্ঞাপন\" class=\"dfp-ad-unit print-none \" style=\"margin: auto;\"><div class=\"adunitContainer\"><div class=\" adBox\" id=\"In-Image_View_468x60-bd072308-916c-47b7-b754-1a9772afddaa-bangladesh-0hv8vm1290-1\" data-google-query-id=\"CPbfhMT3h5IDFQPMGwAdDlkdXw\" style=\"text-align: center;\"><div id=\"google_ads_iframe_85406138/In-Image_View_468x60_1__container__\" style=\"border: 0pt none; display: inline-block; width: 468px; height: 60px;\"><iframe frameborder=\"0\" src=\"https://83dd08b0c31e7ba720b30fe75eff0627.safeframe.googlesyndication.com/safeframe/1-0-45/html/container.html\" id=\"google_ads_iframe_85406138/In-Image_View_468x60_1\" title=\"3rd party ad content\" name=\"\" scrolling=\"no\" marginwidth=\"0\" marginheight=\"0\" width=\"468\" height=\"60\" data-is-safeframe=\"true\" sandbox=\"allow-forms allow-popups allow-popups-to-escape-sandbox allow-same-origin allow-scripts allow-top-navigation-by-user-activation\" allow=\"private-state-token-redemption;attribution-reporting\" aria-label=\"Advertisement\" tabindex=\"0\" data-google-container-id=\"8\" data-load-complete=\"true\" style=\"vertical-align: bottom;\"></iframe></div></div></div></div></div></div></div><div class=\"cdKYX\" style=\"--meta-color: #595959; border-bottom: 0.8px solid rgba(0, 0, 0, 0.12); color: rgb(89, 89, 89); font-size: 16.187px; margin: 7.9992px 0px 0px; padding-bottom: 10.0001px;\"><figcaption class=\"story-element-image-caption custom-gallery-image\">জুলাই গণ–অভ্যুত্থানে অংশগ্রহণকারীদের ১ জুলাই থেকে ৮ আগস্ট পর্যন্ত পরিচালিত সব কর্মকাণ্ডের জন্য দায়মুক্তি দিয়ে অধ্যাদেশ জারির দাবিতে গত ৭ জানুয়ারি সংবাদ সম্মেলন করে বৈষম্যবিরোধী ছাত্র আন্দোলন<span class=\"custom-gallery-image _3bj2K SZnJd\" style=\"--title-color: #595959; font-size: 13.0906px; font-style: italic; margin-left: 7.9992px; padding-left: 7.9992px; position: relative;\">ফাইল ছবি: প্রথম আলো</span></figcaption></div></div><div class=\"VzzDZ\"><div id=\"12d82b1f-635c-4541-86b4-b588c1f57670\"><div class=\"storyCard eyOoS\" style=\"--borderColor: var(--primaryColor); color: rgb(18, 18, 18); font-size: 13.0906px; margin: 23.994px auto 0px; max-width: 622px;\"><div class=\"   \r\n                  story-element\" style=\"margin-bottom: 16.0002px;\"><div class=\"story-element story-element-text\" style=\"margin: 0px auto; max-width: 622px; padding: 0px;\"><p style=\"margin-right: 0px; margin-bottom: 16.0002px; margin-left: 0px; padding: 0px; font-size: 18px; line-height: 1.7;\">‘জুলাই যোদ্ধাদের’ দায়মুক্তি ও আইনি সুরক্ষা দিতে অধ্যাদেশ করার উদ্যোগ নিয়েছে অন্তর্বর্তী সরকার। অধ্যাদেশের খসড়া তৈরি করতে আইন মন্ত্রণালয়কে অনুরোধ করা হয়েছে। আইনশৃঙ্খলা-সংক্রান্ত উপদেষ্টা পরিষদ কমিটির বৈঠকে ৫ জানুয়ারি এ সিদ্ধান্ত হয়।</p><p style=\"margin-right: 0px; margin-bottom: 16.0002px; margin-left: 0px; padding: 0px; font-size: 18px; line-height: 1.7;\">প্রশ্ন ও উত্তরে জানা যাক দায়মুক্তির নানা দিক।</p><p style=\"margin-right: 0px; margin-bottom: 16.0002px; margin-left: 0px; padding: 0px; font-size: 18px; line-height: 1.7;\"><span style=\"font-weight: bolder;\">প্রশ্ন: দায়মুক্তি কী?</span></p><p style=\"margin-right: 0px; margin-bottom: 16.0002px; margin-left: 0px; padding: 0px; font-size: 18px; line-height: 1.7;\">উত্তর: সাধারণ সময়ে আইনের দৃষ্টিতে অনেক ঘটনা অপরাধ হিসেবে গণ্য হয়। তবে যুদ্ধ, গণ-অভ্যুত্থান ইত্যাদি ক্ষেত্রে সেই সব ঘটনাকে অপরাধ হিসেবে গণ্য করা যায় না। যখন রাষ্ট্র কোনো বিশেষ আইন পাস করে নির্দিষ্ট ব্যক্তি, ব্যক্তিদের কিংবা গোষ্ঠীকে তাঁদের অতীতের কোনো কর্মকাণ্ডের জন্য বিচার বা আইনি প্রক্রিয়া থেকে সুরক্ষা দেয়, তখন তাকে দায়মুক্তি বলা হয়। এর ফলে ওই কাজের জন্য তাদের বিরুদ্ধে কোনো মামলা করা বা শাস্তি দেওয়া যায় না।</p><p style=\"margin-right: 0px; margin-bottom: 16.0002px; margin-left: 0px; padding: 0px; font-size: 18px; line-height: 1.7;\">সাধারণত জাতীয় স্বার্থ সংরক্ষণ, জনশৃঙ্খলা রক্ষা বা পুনঃপ্রতিষ্ঠা এবং বৃহত্তর জনগোষ্ঠীর ইচ্ছার প্রতিফলন হিসেবে কোনো কর্মকাণ্ডকে অপরাধের পর্যায় থেকে মুক্তি দিতে দায়মুক্তি আইন হয়ে থাকে। সাধারণত, যুদ্ধ এবং গৃহযুদ্ধের পর দায়মুক্তি আইনের বিষয়টি আসে। তবে অনেক ক্ষেত্রে দায়মুক্তির সুযোগের অপব্যবহারও হয়।</p></div></div></div></div></div></div>', 'FGHFGHSFGH', 'XVBFGHFGH', 'upload/product-images/1768287341.gif', 0, 0, 1, 1, '2026-01-13 00:55:41', '2026-01-13 00:55:41'),
(3, 1, 1, 2, 1, '$@!$!@$346263456345634', 'sdfad3425345234543$!$#1#$', 34, 436, 46, 'dfgdsfg', '<p>dfsgsfgsdf</p>', 'sdagfadfgds', 'gsdfgsdfgsdf', 'upload/product-images/1768294388.jpeg', 0, 0, 1, 1, '2026-01-13 02:53:08', '2026-01-13 02:53:08');
INSERT INTO `products` (`id`, `category_id`, `sub_category_id`, `brand_id`, `unit_id`, `name`, `code`, `stock_amount`, `regular_price`, `selling_price`, `short_description`, `long_description`, `meta_title`, `meta_description`, `image`, `hit_count`, `sale_count`, `featured_status`, `status`, `created_at`, `updated_at`) VALUES
(4, 1, 1, 1, 1, 'Smart T Shirt', 'STS121', 100, 2400, 2100, 'fdaasdfdfasdasdsdf', '<div class=\"layout\" style=\"width: 1520.8px; max-width: 100rem; margin-left: auto; margin-right: auto; padding-left: 1.875rem; padding-right: 1.875rem; font-family: &quot;Graphik Web&quot;, &quot;Helvetica Neue&quot;, Helvetica, Arial, Verdana, sans-serif; font-size: 16px;\"><div class=\"content content--8of16-large normalize\" style=\"margin-left: auto; margin-right: auto; width: 730.4px;\"><p style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px; line-height: 1.5; color: rgb(35, 30, 21);\">When you land on a sample web page or open an email template and see content beginning with \"lorem ipsum,\" the page creator placed that apparent gibberish there on purpose.</p><p style=\"margin: 1.875rem 0px 0px; padding: 0px; line-height: 1.5; color: rgb(35, 30, 21);\">Page layouts look better with something in each section. Web page designers, content writers, and layout artists use lorem ipsum, also known as<a href=\"https://mailchimp.com/resources/how-to-design-a-beautiful-website/\" style=\"background: 0px 0px; vertical-align: baseline; color: rgb(35, 30, 21); border: none; margin: 0px; padding: 0px; text-decoration-line: underline; overflow-wrap: break-word; word-break: break-word; hyphens: auto; cursor: pointer; appearance: none;\">&nbsp;placeholder copy</a>, to distinguish which areas on a page will hold advertisements, editorials, and filler before the final written content and<a href=\"https://mailchimp.com/resources/how-to-design-a-beautiful-website/\" style=\"background: 0px 0px; vertical-align: baseline; color: rgb(35, 30, 21); border: none; margin: 0px; padding: 0px; text-decoration-line: underline; overflow-wrap: break-word; word-break: break-word; hyphens: auto; cursor: pointer; appearance: none;\">&nbsp;website designs</a>&nbsp;receive client approval.</p><p style=\"margin: 1.875rem 0px 0px; padding: 0px; line-height: 1.5; color: rgb(35, 30, 21);\">Fun Lorem Ipsum text may appear in any size and font to simulate everything you create for your campaigns.</p><p style=\"margin: 1.875rem 0px 0px; padding: 0px; line-height: 1.5; color: rgb(35, 30, 21);\"></p></div></div><aside id=\"4r4Nl6XMrZfa0OW41Gpvd4\" class=\"inline_article_cta layout--halfMargin\" data-module-id=\"inlineArticleCta\" data-entry-id=\"4r4Nl6XMrZfa0OW41Gpvd4\" style=\"margin-top: 3.75rem; margin-bottom: 3.75rem; scroll-margin-top: 7.75rem; font-family: &quot;Graphik Web&quot;, &quot;Helvetica Neue&quot;, Helvetica, Arial, Verdana, sans-serif; font-size: 16px;\"><div class=\"layout\" style=\"width: 1520.8px; max-width: 100rem; margin-left: auto; margin-right: auto; padding-left: 1.875rem; padding-right: 1.875rem;\"><div class=\"content content--8of16-large\" style=\"margin-left: auto; margin-right: auto; width: 730.4px;\"><div class=\"inline_article_cta__internal flex backgroundBrandYellow fs-unmask\" style=\"flex-flow: wrap; display: flex; background-color: rgb(255, 224, 27); gap: 3rem; padding: 3rem;\"><figure class=\"inline_article_cta__internal-image flex flex--middle image mc-rounded-corners\" style=\"margin-bottom: 0px; padding: 0px; flex-wrap: wrap; display: flex; align-items: center; flex: 1 1 0px; max-width: 50%;\"><picture><source sizes=\"580px\" srcset=\"https://mailchimp.com/ctf/images/yzco4xsimv0y/3xHe6yKbIbpKRqzeiyF62x/63f292814945203066a90bea4b174cfb/16_-_What_is_lorem_ipsum_and_when_did_publishers_begin_using_it-01.png?w=580&amp;fm=avif&amp;q=60 580w, https://mailchimp.com/ctf/images/yzco4xsimv0y/3xHe6yKbIbpKRqzeiyF62x/63f292814945203066a90bea4b174cfb/16_-_What_is_lorem_ipsum_and_when_did_publishers_begin_using_it-01.png?w=1160&amp;fm=avif&amp;q=60 1160w\" type=\"image/avif\"><source sizes=\"580px\" srcset=\"https://mailchimp.com/ctf/images/yzco4xsimv0y/3xHe6yKbIbpKRqzeiyF62x/63f292814945203066a90bea4b174cfb/16_-_What_is_lorem_ipsum_and_when_did_publishers_begin_using_it-01.png?w=580&amp;fm=webp&amp;q=70 580w, https://mailchimp.com/ctf/images/yzco4xsimv0y/3xHe6yKbIbpKRqzeiyF62x/63f292814945203066a90bea4b174cfb/16_-_What_is_lorem_ipsum_and_when_did_publishers_begin_using_it-01.png?w=1160&amp;fm=webp&amp;q=70 1160w\" type=\"image/webp\"><img src=\"https://mailchimp.com/ctf/images/yzco4xsimv0y/3xHe6yKbIbpKRqzeiyF62x/63f292814945203066a90bea4b174cfb/16_-_What_is_lorem_ipsum_and_when_did_publishers_begin_using_it-01.png?w=580&amp;q=70\" srcset=\"https://mailchimp.com/ctf/images/yzco4xsimv0y/3xHe6yKbIbpKRqzeiyF62x/63f292814945203066a90bea4b174cfb/16_-_What_is_lorem_ipsum_and_when_did_publishers_begin_using_it-01.png?w=580&amp;q=70 580w, https://mailchimp.com/ctf/images/yzco4xsimv0y/3xHe6yKbIbpKRqzeiyF62x/63f292814945203066a90bea4b174cfb/16_-_What_is_lorem_ipsum_and_when_did_publishers_begin_using_it-01.png?w=1160&amp;q=70 1160w\" sizes=\"580px\" loading=\"lazy\" alt=\"Placeholder text origins\" width=\"1459\" height=\"1459\" style=\"border-style: none; max-width: 100%; height: auto; width: 195.462px; display: block; border-radius: 1.625rem;\"></picture></figure><div class=\"inline_article_cta__internal-main flex flex--middle \" data-context-text=\"Lorem ipsum is placeholder text used in design to show how a layout will look before the real content is added.\" style=\"flex-wrap: wrap; display: flex; align-items: center; flex: 2 2 0px;\"><p class=\"h5\" style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px; font-variant-ligatures: none; font-family: &quot;Means Web&quot;, Georgia, Times, &quot;Times New Roman&quot;, serif; font-weight: 400; font-size: 24px; line-height: 1.33333; color: rgb(35, 30, 21); letter-spacing: 0px;\">Lorem ipsum is placeholder text used in design to show how a layout will look before the real content is added.</p></div></div></div></div></aside><div class=\"layout layout--halfMargin\" style=\"width: 1520.8px; max-width: 100rem; margin: 3.75rem auto; padding-left: 1.875rem; padding-right: 1.875rem; font-family: &quot;Graphik Web&quot;, &quot;Helvetica Neue&quot;, Helvetica, Arial, Verdana, sans-serif; font-size: 16px;\"><div class=\"content content--8of16-large normalize\" style=\"margin-left: auto; margin-right: auto; width: 730.4px;\"><h2 class=\"h2\" style=\"margin-right: 0px; margin-bottom: 1.875rem; margin-left: 0px; padding: 0px; font-variant-ligatures: none; font-family: &quot;Means Web&quot;, Georgia, Times, &quot;Times New Roman&quot;, serif; font-weight: 400; font-size: 40px; line-height: 1; color: rgb(35, 30, 21); letter-spacing: -0.03125rem;\">What is lorem ipsum, and when did publishers begin using it?</h2><p style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px; line-height: 1.5; color: rgb(35, 30, 21);\">The standard lorem ipsum passage has been a printer\'s friend for centuries. Like stock photos today, it served as a placeholder for actual content. The original text comes from Cicero\'s philosophical work \"De Finibus Bonorum et Malorum,\" written in 45 BC.</p><p style=\"margin: 1.875rem 0px 0px; padding: 0px; line-height: 1.5; color: rgb(35, 30, 21);\">The use of the<a href=\"https://fedtechmagazine.com/article/2021/06/history-lorem-ipsum\" style=\"background: 0px 0px; vertical-align: baseline; color: rgb(35, 30, 21); border: none; margin: 0px; padding: 0px; text-decoration-line: underline; overflow-wrap: break-word; word-break: break-word; hyphens: auto; cursor: pointer; appearance: none;\">&nbsp;lorem ipsum passage dates back to the 1500s</a>. When printing presses required painstaking hand-setting of type, workers needed something to show clients how their pages would look. To save time, they turned to Cicero\'s words, creating sample books filled with preset paragraphs.</p><p style=\"margin: 1.875rem 0px 0px; padding: 0px; line-height: 1.5; color: rgb(35, 30, 21);\">However, it wasn\'t until the<a href=\"https://www.britannica.com/topic/Lorem-ipsum\" style=\"background: 0px 0px; vertical-align: baseline; color: rgb(35, 30, 21); border: none; margin: 0px; padding: 0px; text-decoration-line: underline; overflow-wrap: break-word; word-break: break-word; hyphens: auto; cursor: pointer; appearance: none;\">&nbsp;1960s</a>&nbsp;that the passage became common when Letraset revolutionized the advertising industry with its transfer sheets. These innovative sheets allowed designers to apply pre-printed lorem ipsum text in various fonts and formats directly onto their mockups and prototypes.</p><h3 class=\"h3\" style=\"margin: 3.125rem 0px 1.875rem; padding: 0px; font-variant-ligatures: none; font-family: &quot;Means Web&quot;, Georgia, Times, &quot;Times New Roman&quot;, serif; font-weight: 400; font-size: 32px; line-height: 1.25; color: rgb(35, 30, 21); letter-spacing: 0px;\">What does Lorem Ipsum text say?</h3><p style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px; line-height: 1.5; color: rgb(35, 30, 21);\">Printers in the 1500s scrambled the words from Cicero\'s \"De Finibus Bonorum et Malorum\'\' after mixing the words in each sentence. The familiar \"lorem ipsum dolor sit amet\" text emerged when 16th-century printers adapted Cicero\'s original work, beginning with the phrase \"dolor sit amet consectetur.\"</p><p style=\"margin: 1.875rem 0px 0px; padding: 0px; line-height: 1.5; color: rgb(35, 30, 21);\">They abbreviated \"dolorem\" (meaning \"pain\") to \"lorem,\" which carries no meaning in Latin. \"Ipsum\" translates to \"itself,\" and the text frequently includes phrases such as \"consectetur adipiscing elit\" and \"ut labore et dolore.\" These Latin fragments, derived from Cicero\'s philosophical treatise, were rearranged to create the standard dummy text that has become a fundamental tool in design and typography across generations.</p><p style=\"margin: 1.875rem 0px 0px; padding: 0px; line-height: 1.5; color: rgb(35, 30, 21);\">The short answer is that lorem ipsum text doesn\'t actually \"say\" anything meaningful. It\'s deliberately scrambled Latin that doesn\'t form coherent sentences. While it comes from Cicero\'s \"De Finibus Bonorum et Malorum,\" the text has been modified so extensively that it\'s nonsensical.</p><p style=\"margin: 1.875rem 0px 0px; padding: 0px; line-height: 1.5; color: rgb(35, 30, 21);\">Why scrambled text? That\'s exactly the point. By using text that\'s unreadable but maintains the general pattern of regular writing — including normal word length, spacing, and punctuation — designers can focus on the visual elements of a layout without the actual content getting in the way. The pseudo-Latin appearance gives it a natural feel while ensuring it won\'t distract from the design itself.</p><p style=\"margin: 1.875rem 0px 0px; padding: 0px; line-height: 1.5; color: rgb(35, 30, 21);\"></p></div></div><aside id=\"1GfIt94n0Ac6H6KCSKE1eD\" class=\"inline_article_cta layout--halfMargin\" data-module-id=\"inlineArticleCta\" data-entry-id=\"1GfIt94n0Ac6H6KCSKE1eD\" style=\"margin-top: 3.75rem; margin-bottom: 3.75rem; scroll-margin-top: 7.75rem; font-family: &quot;Graphik Web&quot;, &quot;Helvetica Neue&quot;, Helvetica, Arial, Verdana, sans-serif; font-size: 16px;\"><div class=\"layout\" style=\"width: 1520.8px; max-width: 100rem; margin-left: auto; margin-right: auto; padding-left: 1.875rem; padding-right: 1.875rem;\"><div class=\"content content--8of16-large\" style=\"margin-left: auto; margin-right: auto; width: 730.4px;\"><div class=\"inline_article_cta__internal flex backgroundJasmine fs-unmask\" style=\"flex-flow: wrap; display: flex; background-color: rgb(245, 245, 245); gap: 3rem; padding: 3rem;\"><div class=\"inline_article_cta__internal-main flex flex--middle align--center\" data-context-text=\"Bring your brand to life with your own website. Design from scratch, connect a domain, analyze traffic, and optimize for SEO.\" style=\"text-align: center !important; flex-wrap: wrap; display: flex; align-items: center; flex: 2 2 0px; justify-content: center;\"><div style=\"max-width: 75%;\"><p class=\"h5\" style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px; font-variant-ligatures: none; font-family: &quot;Means Web&quot;, Georgia, Times, &quot;Times New Roman&quot;, serif; font-weight: 400; font-size: 24px; line-height: 1.33333; color: rgb(35, 30, 21); letter-spacing: 0px;\">Bring your brand to life with your own website. Design from scratch, connect a domain, analyze traffic, and optimize for SEO.</p><div class=\"margin--top-c6\" style=\"margin-top: 1.5rem;\"><a class=\"ctaPrimary\" href=\"https://mailchimp.com/pricing/marketing/\" aria-label=\"Sign up\" style=\"background: none 0% 0% / auto repeat scroll padding-box border-box rgb(255, 224, 27); vertical-align: baseline; color: rgb(35, 30, 21); border: none; margin: 0px; padding: 12px 24px; font-size: 13px; cursor: pointer; appearance: none; --horizontal-padding: calc(24*.0625rem); --vertical-padding: calc(12*.0625rem); line-height: 1.5; border-radius: 26px; box-shadow: rgb(35, 30, 21) 0px 0px 0px 1px; transition: transform 0.3s cubic-bezier(0.5, 2.5, 0.7, 0.7), box-shadow 0.3s cubic-bezier(0.5, 2.5, 0.7, 0.7); display: inline-block; position: relative; transform: translateY(0px);\">Sign up</a></div></div></div></div></div></div></aside><div class=\"layout layout--halfMargin\" style=\"width: 1520.8px; max-width: 100rem; margin: 3.75rem auto; padding-left: 1.875rem; padding-right: 1.875rem; font-family: &quot;Graphik Web&quot;, &quot;Helvetica Neue&quot;, Helvetica, Arial, Verdana, sans-serif; font-size: 16px;\"><div class=\"content content--8of16-large normalize\" style=\"margin-left: auto; margin-right: auto; width: 730.4px;\"><h2 class=\"h2\" style=\"margin-right: 0px; margin-bottom: 1.875rem; margin-left: 0px; padding: 0px; font-variant-ligatures: none; font-family: &quot;Means Web&quot;, Georgia, Times, &quot;Times New Roman&quot;, serif; font-weight: 400; font-size: 40px; line-height: 1; color: rgb(35, 30, 21); letter-spacing: -0.03125rem;\">Why use a lorem ipsum generator?</h2><p style=\"margin-right: 0px; margin-bottom: 0px; margin-left: 0px; padding: 0px; line-height: 1.5; color: rgb(35, 30, 21);\">If everyone used the identical lorem ipsum copy, search engines would flag it for plagiarism and downgrade the site for its lack of helpful content for the reader. However, when you send sample layouts filled with fun lorem ipsum to your customers, they will focus on the look and feel of the page instead of digging into and arguing about the content. Nevertheless, lorem ipsum generators do not spew a random bank of words and paragraphs.</p></div></div>', 'layouts filled with fun lorem ipsum to your customers, they will focus on the look and feel of the page instead of digging into and arguing about the content. Nevertheless, lorem ipsum generators do not spew a random bank of words and paragraphs.', 'If everyone used the identical lorem ipsum copy, search engines would flag it for plagiarism and downgrade the site for its lack of helpful content for the reader. However, when you send sample layouts filled with fun lorem ipsum to your customers, they will focus on the look and feel of the page instead of digging into and arguing about the content. Nevertheless, lorem ipsum generators do not spew a random bank of words and paragraphs.', 'upload/product-images/1769398409.png', 0, 0, 1, 1, '2026-01-25 21:33:29', '2026-01-25 21:33:29');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('J3KUYLUx1kN76y4mRBblG8fOWaciWdmKk6F63YQB', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiUFUwUDdob1QyYlRNb0JYNWJETnA5cEhOdTFPQ1V2TVFtRWtjRGxndCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wcm9kdWN0IjtzOjU6InJvdXRlIjtzOjEzOiJwcm9kdWN0LmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MjtzOjIxOiJwYXNzd29yZF9oYXNoX3NhbmN0dW0iO3M6NjA6IiQyeSQxMiRaazBlVjlsRk9sN1EvYU5ncEVrTDhPNi5oT0JoTEtiMHdhb0Y3cUc4ZDdZRnNCQ094L0ZmdSI7fQ==', 1769398558),
('NeySm0VtQaLAsIBGSVyJMaupE4wqovUdQFyVNmNP', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiTDJtU3RxZGNtT0pRckxDYnVnYk1MSmoyRE9Hc041UUxTM2JYTVVweiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wcm9kdWN0IjtzOjU6InJvdXRlIjtzOjEzOiJwcm9kdWN0LmluZGV4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MjtzOjIxOiJwYXNzd29yZF9oYXNoX3NhbmN0dW0iO3M6NjA6IiQyeSQxMiRaazBlVjlsRk9sN1EvYU5ncEVrTDhPNi5oT0JoTEtiMHdhb0Y3cUc4ZDdZRnNCQ094L0ZmdSI7fQ==', 1768298404);

-- --------------------------------------------------------

--
-- Table structure for table `sub_categories`
--

CREATE TABLE `sub_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` text NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sub_categories`
--

INSERT INTO `sub_categories` (`id`, `category_id`, `name`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'T Shirt', 'good', 'upload/sub-category-images/1767683191.png', 1, '2026-01-06 01:06:31', '2026-01-06 01:06:31'),
(2, 4, 'Laptop', 'good', 'upload/sub-category-images/1767693261.png', 1, '2026-01-06 02:49:24', '2026-01-06 03:54:21');

-- --------------------------------------------------------

--
-- Table structure for table `units`
--

CREATE TABLE `units` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `units`
--

INSERT INTO `units` (`id`, `name`, `code`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Kilogram', 'KG', 'sdfsdfsd', 1, '2026-01-06 22:08:51', '2026-01-06 22:08:51');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `two_factor_secret` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `current_team_id` bigint(20) UNSIGNED DEFAULT NULL,
  `profile_photo_path` varchar(2048) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `remember_token`, `current_team_id`, `profile_photo_path`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'admin@gmail.com', NULL, '$2y$12$w4R7tRGFlKAOSGIZXvTLb.xDbDC3iMz.Qx/DWfAyOvN5gGpX7B5eO', NULL, NULL, NULL, NULL, NULL, NULL, '2025-12-29 02:29:41', '2025-12-29 02:29:41'),
(2, 'NIYD Admin', 'niyd@gmail.com', NULL, '$2y$12$Zk0eV9lFOl7Q/aNgpEkL8O6.hOBhLKb0waoF7qG8d7YFsBCOx/Ffu', NULL, NULL, NULL, NULL, NULL, NULL, '2026-01-05 21:45:32', '2026-01-05 21:45:32');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `other_images`
--
ALTER TABLE `other_images`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `sub_categories`
--
ALTER TABLE `sub_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `units`
--
ALTER TABLE `units`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `other_images`
--
ALTER TABLE `other_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `sub_categories`
--
ALTER TABLE `sub_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `units`
--
ALTER TABLE `units`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
