-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Sep 30, 2025 at 05:43 PM
-- Server version: 8.0.30
-- PHP Version: 8.3.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `refferal_management_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `phone`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'ih36535@gmail.com', '01723307534', NULL, '$2y$12$hZBuE.eeH/NTiGekZfU3uOHtTQQJuZu.YgkoKQBSXF1R5uMI5asG6', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_09_20_072959_create_personal_access_tokens_table', 1),
(5, '2025_09_26_062806_create_admins_table', 1),
(6, '2025_09_26_062930_create_referrals_table', 1),
(7, '2025_09_26_063719_create_referral_profiles_table', 1),
(8, '2025_09_26_063747_create_referral_clicks_table', 1),
(9, '2025_09_26_063849_create_point_ledgers_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `point_ledgers`
--

CREATE TABLE `point_ledgers` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `points` int NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referral_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transaction_id` int DEFAULT NULL,
  `meta` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `point_ledgers`
--

INSERT INTO `point_ledgers` (`id`, `user_id`, `points`, `type`, `referral_id`, `transaction_id`, `meta`, `created_at`, `updated_at`) VALUES
(6, 7, 10, 'referral_bonus', NULL, NULL, '{\"approved_by\": 1, \"referral_id\": 6}', '2025-09-29 16:08:05', '2025-09-29 16:08:05'),
(7, 7, 10, 'referral_bonus', NULL, NULL, '{\"approved_by\": 1, \"referral_id\": 9}', '2025-09-29 19:01:44', '2025-09-29 19:01:44'),
(8, 7, 10, 'referral_bonus', NULL, NULL, '{\"approved_by\": 1, \"referral_id\": 10}', '2025-09-29 19:04:43', '2025-09-29 19:04:43'),
(9, 7, 10, 'referral_bonus', NULL, NULL, '{\"approved_by\": 1, \"referral_id\": 11}', '2025-09-30 09:17:58', '2025-09-30 09:17:58');

-- --------------------------------------------------------

--
-- Table structure for table `referrals`
--

CREATE TABLE `referrals` (
  `id` bigint UNSIGNED NOT NULL,
  `referrer_id` bigint UNSIGNED NOT NULL,
  `referred_user_id` bigint UNSIGNED DEFAULT NULL,
  `referred_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referred_phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('pending','approved','denied') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `admin_note` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `referrals`
--

INSERT INTO `referrals` (`id`, `referrer_id`, `referred_user_id`, `referred_email`, `referred_phone`, `status`, `admin_note`, `created_at`, `updated_at`) VALUES
(6, 7, 15, 'imran889418@gmail.com', NULL, 'approved', 'Approved by 1', '2025-09-29 15:09:03', '2025-09-29 16:08:05'),
(7, 7, 96, 'oconnell.penelope@example.org', '667-489-7743', 'denied', 'Referral denied by admin', '2025-09-29 18:32:57', '2025-09-29 18:46:15'),
(8, 7, 110, 'bhermann@example.com', NULL, 'denied', 'Referral denied by admin', '2025-09-29 18:32:57', '2025-09-29 19:01:27'),
(9, 7, 97, 'buckridge.myrna@example.org', '(680) 983-9342', 'approved', 'Approved by 1', '2025-09-29 18:32:57', '2025-09-29 19:01:44'),
(10, 7, 113, 'ih46866963@gmail.com', NULL, 'approved', 'Approved by 1', '2025-09-29 18:32:57', '2025-09-29 19:04:43'),
(11, 7, 98, 'ih4686963@gmail.com', '+12407474787', 'approved', 'Approved by 1', '2025-09-29 18:32:57', '2025-09-30 09:17:58'),
(12, 7, 99, 'jeffertz@example.org', '1-272-618-7124', 'pending', NULL, '2025-09-29 18:32:57', '2025-09-29 18:32:57'),
(13, 7, 100, 'turcotte.jaycee@example.com', '1-360-357-1683', 'pending', NULL, '2025-09-29 18:32:57', '2025-09-29 18:32:57'),
(14, 7, 101, 'bkoelpin@example.org', '586-736-2959', 'pending', NULL, '2025-09-29 18:32:57', '2025-09-29 18:32:57'),
(15, 7, 109, 'ted58@example.org', NULL, 'pending', NULL, '2025-09-29 18:32:57', '2025-09-29 18:32:57'),
(16, 7, 102, 'verda.greenholt@example.org', '+14324511690', 'pending', NULL, '2025-09-29 18:32:57', '2025-09-29 18:32:57'),
(17, 7, 103, 'hessel.joshua@example.com', '(272) 238-0260', 'pending', NULL, '2025-09-29 18:32:57', '2025-09-29 18:32:57'),
(18, 7, 104, 'ward.ben@example.org', '+1-678-614-1850', 'pending', NULL, '2025-09-29 18:32:57', '2025-09-29 18:32:57'),
(19, 7, 105, 'maddison97@example.com', '1-934-353-5090', 'pending', NULL, '2025-09-29 18:32:57', '2025-09-29 18:32:57'),
(20, 7, 106, 'dario42@example.net', '+1.315.219.0523', 'pending', NULL, '2025-09-29 18:32:57', '2025-09-29 18:32:57'),
(21, 7, 107, 'maximillia.mayert@example.org', '+15514613163', 'pending', NULL, '2025-09-29 18:32:57', '2025-09-29 18:32:57'),
(22, 7, 108, 'forrest.mraz@example.net', '(602) 788-9779', 'pending', NULL, '2025-09-29 18:32:57', '2025-09-29 18:32:57'),
(23, 7, 109, 'brianne.greenfelder@example.org', NULL, 'pending', NULL, '2025-09-29 18:32:57', '2025-09-29 18:32:57'),
(24, 7, 112, 'angela68@example.net', NULL, 'pending', NULL, '2025-09-29 18:32:57', '2025-09-29 18:32:57'),
(25, 7, 111, 'angela68@example.net', NULL, 'pending', NULL, '2025-09-29 18:32:57', '2025-09-29 18:32:57'),
(26, 7, 113, 'gkuhlman@example.net', '+1.843.660.4583', 'pending', NULL, '2025-09-29 18:32:57', '2025-09-29 18:32:57');

-- --------------------------------------------------------

--
-- Table structure for table `referral_clicks`
--

CREATE TABLE `referral_clicks` (
  `id` bigint UNSIGNED NOT NULL,
  `referral_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ua` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `referral_clicks`
--

INSERT INTO `referral_clicks` (`id`, `referral_code`, `ip`, `ua`, `created_at`, `updated_at`) VALUES
(9, 'NAUJLZ', '127.0.0.1', NULL, '2025-09-29 14:32:30', '2025-09-29 15:08:40');

-- --------------------------------------------------------

--
-- Table structure for table `referral_profiles`
--

CREATE TABLE `referral_profiles` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `referral_code` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referral_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `referral_profiles`
--

INSERT INTO `referral_profiles` (`id`, `user_id`, `referral_code`, `referral_url`, `created_at`, `updated_at`) VALUES
(2, 7, 'NAUJLZ', '/r/NAUJLZ', '2025-09-26 17:04:59', NULL),
(39, 96, 'RKQKDYWG', 'http://www.schamberger.com/doloribus-nulla-qui-dolorem-et-debitis-labore-voluptas', '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(40, 97, 'XFOHQLZI', 'https://www.gottlieb.com/quod-atque-id-voluptate-eaque', '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(41, 98, 'KCXXO668', 'https://schroeder.org/saepe-dolorem-reprehenderit-assumenda-aperiam-dolorum.html', '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(42, 99, '9KA0Z3IO', 'http://doyle.net/', '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(43, 100, 'OC50XU02', 'http://emard.com/', '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(44, 101, 'WY424JYG', 'https://rolfson.info/nemo-ut-sit-ex-voluptatem.html', '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(45, 102, 'O2JCSDUI', 'http://www.reilly.com/doloremque-sunt-vero-aut-reprehenderit-adipisci-explicabo', '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(46, 103, 'SEOOJCAH', 'https://kassulke.com/tempora-illum-debitis-sunt-provident-vel-in-ab.html', '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(47, 104, '50UKK2BJ', 'http://wilkinson.com/sed-et-nesciunt-voluptates-eaque-sed-ullam.html', '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(48, 105, 'VOWNNZQM', 'http://huels.info/accusantium-omnis-tempore-eveniet-perferendis-non-assumenda', '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(49, 106, '9S8RPRAA', 'http://robel.info/in-iusto-in-et-nemo-cumque-explicabo-quibusdam.html', '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(50, 107, 'WHHK9A2H', 'http://hartmann.com/ut-illum-sequi-repellendus', '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(51, 108, 'Z5JTH7OH', 'https://www.feil.biz/enim-repellat-molestias-labore-eos-deserunt-odit-atque', '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(52, 109, 'XCTPPY8H', 'http://heathcote.org/necessitatibus-voluptate-commodi-et-aut-ipsum-laboriosam', '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(53, 110, 'QTV6TRSJ', 'http://www.koepp.com/voluptas-ut-odio-reprehenderit-voluptatem-sit-iusto', '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(54, 111, 'WG5ZOPUT', 'http://mertz.org/est-nihil-est-et-autem-sunt.html', '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(55, 112, 'BLC7L0H4', 'https://feest.com/et-doloribus-qui-quod.html', '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(56, 113, 'GAK9R3CD', 'http://www.ward.com/minus-voluptate-totam-eos-delectus', '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(57, 114, 'IACKATG0', 'http://www.schaden.biz/fugiat-aut-aliquam-molestiae-tenetur-tempora-veritatis.html', '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(58, 115, 'NSZUF2KA', 'https://stokes.net/voluptate-hic-atque-dicta-quo-occaecati.html', '2025-09-29 18:32:56', '2025-09-29 18:32:56');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('CEOyqY4lTUVxxkFSfrYEvBCcLZjvk3nWjuxfQ29T', 7, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjY6Il90b2tlbiI7czo0MDoiZzZ2MDVlQ3J0VU5sT1BUODlxMlpFbEVnSU1LbUZHOGxWSFJCbWxkeiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC91c2VyL2Rhc2hib2FyZCI7fXM6NDoidXNlciI7TzoxNToiQXBwXE1vZGVsc1xVc2VyIjozNTp7czoxMzoiACoAY29ubmVjdGlvbiI7czo1OiJteXNxbCI7czo4OiIAKgB0YWJsZSI7czo1OiJ1c2VycyI7czoxMzoiACoAcHJpbWFyeUtleSI7czoyOiJpZCI7czoxMDoiACoAa2V5VHlwZSI7czozOiJpbnQiO3M6MTI6ImluY3JlbWVudGluZyI7YjoxO3M6NzoiACoAd2l0aCI7YTowOnt9czoxMjoiACoAd2l0aENvdW50IjthOjA6e31zOjE5OiJwcmV2ZW50c0xhenlMb2FkaW5nIjtiOjA7czoxMDoiACoAcGVyUGFnZSI7aToxNTtzOjY6ImV4aXN0cyI7YjoxO3M6MTg6Indhc1JlY2VudGx5Q3JlYXRlZCI7YjowO3M6Mjg6IgAqAGVzY2FwZVdoZW5DYXN0aW5nVG9TdHJpbmciO2I6MDtzOjEzOiIAKgBhdHRyaWJ1dGVzIjthOjEwOntzOjI6ImlkIjtpOjc7czo0OiJuYW1lIjtzOjU6ImltcmFuIjtzOjU6ImVtYWlsIjtzOjE1OiJhZG1pbkBhZG1pbi5jb20iO3M6NToicGhvbmUiO3M6MTE6IjAxNzIzMzA3NTIyIjtzOjE3OiJlbWFpbF92ZXJpZmllZF9hdCI7TjtzOjg6InBhc3N3b3JkIjtzOjYwOiIkMnkkMTIkY2RHcXBIQXB0a0RYbnZkYUdnaE9qdUY5SHNWaWcxb2dVclpRQXp0QkNOYmpXYy8uVmVsUk8iO3M6MTQ6InJlbWVtYmVyX3Rva2VuIjtOO3M6Njoic3RhdHVzIjtpOjA7czoxMDoiY3JlYXRlZF9hdCI7czoxOToiMjAyNS0wOS0yNiAyMzowNDo1OSI7czoxMDoidXBkYXRlZF9hdCI7Tjt9czoxMToiACoAb3JpZ2luYWwiO2E6MTA6e3M6MjoiaWQiO2k6NztzOjQ6Im5hbWUiO3M6NToiaW1yYW4iO3M6NToiZW1haWwiO3M6MTU6ImFkbWluQGFkbWluLmNvbSI7czo1OiJwaG9uZSI7czoxMToiMDE3MjMzMDc1MjIiO3M6MTc6ImVtYWlsX3ZlcmlmaWVkX2F0IjtOO3M6ODoicGFzc3dvcmQiO3M6NjA6IiQyeSQxMiRjZEdxcEhBcHRrRFhudmRhR2doT2p1RjlIc1ZpZzFvZ1VyWlFBenRCQ05ialdjLy5WZWxSTyI7czoxNDoicmVtZW1iZXJfdG9rZW4iO047czo2OiJzdGF0dXMiO2k6MDtzOjEwOiJjcmVhdGVkX2F0IjtzOjE5OiIyMDI1LTA5LTI2IDIzOjA0OjU5IjtzOjEwOiJ1cGRhdGVkX2F0IjtOO31zOjEwOiIAKgBjaGFuZ2VzIjthOjA6e31zOjExOiIAKgBwcmV2aW91cyI7YTowOnt9czo4OiIAKgBjYXN0cyI7YToyOntzOjE3OiJlbWFpbF92ZXJpZmllZF9hdCI7czo4OiJkYXRldGltZSI7czo4OiJwYXNzd29yZCI7czo2OiJoYXNoZWQiO31zOjE3OiIAKgBjbGFzc0Nhc3RDYWNoZSI7YTowOnt9czoyMToiACoAYXR0cmlidXRlQ2FzdENhY2hlIjthOjA6e31zOjEzOiIAKgBkYXRlRm9ybWF0IjtOO3M6MTA6IgAqAGFwcGVuZHMiO2E6MDp7fXM6MTk6IgAqAGRpc3BhdGNoZXNFdmVudHMiO2E6MDp7fXM6MTQ6IgAqAG9ic2VydmFibGVzIjthOjA6e31zOjEyOiIAKgByZWxhdGlvbnMiO2E6MDp7fXM6MTA6IgAqAHRvdWNoZXMiO2E6MDp7fXM6Mjc6IgAqAHJlbGF0aW9uQXV0b2xvYWRDYWxsYmFjayI7TjtzOjI2OiIAKgByZWxhdGlvbkF1dG9sb2FkQ29udGV4dCI7TjtzOjEwOiJ0aW1lc3RhbXBzIjtiOjE7czoxMzoidXNlc1VuaXF1ZUlkcyI7YjowO3M6OToiACoAaGlkZGVuIjthOjA6e31zOjEwOiIAKgB2aXNpYmxlIjthOjA6e31zOjExOiIAKgBmaWxsYWJsZSI7YTozOntpOjA7czo0OiJuYW1lIjtpOjE7czo1OiJlbWFpbCI7aToyO3M6ODoicGFzc3dvcmQiO31zOjEwOiIAKgBndWFyZGVkIjthOjE6e2k6MDtzOjE6IioiO31zOjE5OiIAKgBhdXRoUGFzc3dvcmROYW1lIjtzOjg6InBhc3N3b3JkIjtzOjIwOiIAKgByZW1lbWJlclRva2VuTmFtZSI7czoxNDoicmVtZW1iZXJfdG9rZW4iO31zOjUxOiJsb2dpbl91c2VyXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6Nzt9', 1759254075);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `email_verified_at`, `password`, `remember_token`, `status`, `created_at`, `updated_at`) VALUES
(7, 'imran', 'admin@admin.com', '01723307522', NULL, '$2y$12$cdGqpHAptkDXnvdaGghOjuF9HsVig1ogUrZQAztBCNbjWc/.VelRO', NULL, 0, '2025-09-26 17:04:59', NULL),
(15, 'imran', 'imran889418@gmail.com', NULL, NULL, '$2y$12$X9FeBUcrrPBqPE/2dq95M.MzIcnOLXFlT0bIj.m/GfkIfba90AhHS', NULL, 0, '2025-09-29 15:09:03', NULL),
(96, 'Amos Moore', 'weissnat.ceasar@example.com', NULL, '2025-09-29 18:32:21', '$2y$12$RRY6WvbdzUS4ptP.Lw.wrOy3A46vDSgU2ZRPsikssnlsDwazBFUgG', 'XPF052Xx95', 0, '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(97, 'Dr. Madison Green III', 'ih46876963@gmail.com', NULL, '2025-09-29 18:32:21', '$2y$12$RRY6WvbdzUS4ptP.Lw.wrOy3A46vDSgU2ZRPsikssnlsDwazBFUgG', 'I5HqtS7roR', 0, '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(98, 'Emil Hilpert', 'ih4686963@gmail.com', NULL, '2025-09-29 18:32:21', '$2y$12$RRY6WvbdzUS4ptP.Lw.wrOy3A46vDSgU2ZRPsikssnlsDwazBFUgG', 'dBc9HFU3Gx', 0, '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(99, 'Elisa Williamson', 'bhartmann@example.net', NULL, '2025-09-29 18:32:21', '$2y$12$RRY6WvbdzUS4ptP.Lw.wrOy3A46vDSgU2ZRPsikssnlsDwazBFUgG', 'DN7qdFFPlS', 0, '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(100, 'Claudie Fadel', 'zbrown@example.com', NULL, '2025-09-29 18:32:21', '$2y$12$RRY6WvbdzUS4ptP.Lw.wrOy3A46vDSgU2ZRPsikssnlsDwazBFUgG', 'So6QjxGWra', 0, '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(101, 'Jasmin Bruen', 'nicola.heathcote@example.net', NULL, '2025-09-29 18:32:21', '$2y$12$RRY6WvbdzUS4ptP.Lw.wrOy3A46vDSgU2ZRPsikssnlsDwazBFUgG', 'ztZB8BpuF3', 0, '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(102, 'Sophia Marvin III', 'brianne.greenfelder@example.org', NULL, '2025-09-29 18:32:21', '$2y$12$RRY6WvbdzUS4ptP.Lw.wrOy3A46vDSgU2ZRPsikssnlsDwazBFUgG', 'aNjT8ektKh', 0, '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(103, 'Prof. Willy Deckow', 'jude92@example.com', NULL, '2025-09-29 18:32:21', '$2y$12$RRY6WvbdzUS4ptP.Lw.wrOy3A46vDSgU2ZRPsikssnlsDwazBFUgG', 'x4tgOrxgL6', 0, '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(104, 'Prof. Sherman Roberts V', 'marie.walsh@example.com', NULL, '2025-09-29 18:32:21', '$2y$12$RRY6WvbdzUS4ptP.Lw.wrOy3A46vDSgU2ZRPsikssnlsDwazBFUgG', 'JtQ4byri0W', 0, '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(105, 'Mrs. Octavia Eichmann', 'abe67@example.net', NULL, '2025-09-29 18:32:21', '$2y$12$RRY6WvbdzUS4ptP.Lw.wrOy3A46vDSgU2ZRPsikssnlsDwazBFUgG', 'tUHiZpljP3', 0, '2025-09-29 18:32:22', '2025-09-29 18:32:22'),
(106, 'Tamara Braun', 'ischulist@example.org', NULL, '2025-09-29 18:32:56', '$2y$12$aN88tqDSvykDPhqDSO6G6.f6WZlMdXqSHUD1Gt5AKQosy1/dEtw0y', 'lkqNasrbgk', 0, '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(107, 'Jessyca Lynch', 'wsanford@example.org', NULL, '2025-09-29 18:32:56', '$2y$12$aN88tqDSvykDPhqDSO6G6.f6WZlMdXqSHUD1Gt5AKQosy1/dEtw0y', '8Oxt6go516', 0, '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(108, 'Luna Nolan', 'stoltenberg.gino@example.org', NULL, '2025-09-29 18:32:56', '$2y$12$aN88tqDSvykDPhqDSO6G6.f6WZlMdXqSHUD1Gt5AKQosy1/dEtw0y', 'Ccy4gYnem1', 0, '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(109, 'Clementine Schmidt', 'ted58@example.org', NULL, '2025-09-29 18:32:56', '$2y$12$aN88tqDSvykDPhqDSO6G6.f6WZlMdXqSHUD1Gt5AKQosy1/dEtw0y', 'nuucoAfw3X', 0, '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(110, 'Braxton Heidenreich', 'bhermann@example.com', NULL, '2025-09-29 18:32:56', '$2y$12$aN88tqDSvykDPhqDSO6G6.f6WZlMdXqSHUD1Gt5AKQosy1/dEtw0y', 'PDKz96xTgk', 0, '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(111, 'Charley Hettinger', 'uaufderhar@example.com', NULL, '2025-09-29 18:32:56', '$2y$12$aN88tqDSvykDPhqDSO6G6.f6WZlMdXqSHUD1Gt5AKQosy1/dEtw0y', 'qwSJ6obzIG', 0, '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(112, 'Alfred O\'Connell', 'angela68@example.net', NULL, '2025-09-29 18:32:56', '$2y$12$aN88tqDSvykDPhqDSO6G6.f6WZlMdXqSHUD1Gt5AKQosy1/dEtw0y', 'P2KiIGWn8B', 0, '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(113, 'Hettie Huels', 'cartwright.hadley@example.org', NULL, '2025-09-29 18:32:56', '$2y$12$aN88tqDSvykDPhqDSO6G6.f6WZlMdXqSHUD1Gt5AKQosy1/dEtw0y', 'NwAKGUXU1q', 0, '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(114, 'Alvena Yost', 'reynolds.adah@example.com', NULL, '2025-09-29 18:32:56', '$2y$12$aN88tqDSvykDPhqDSO6G6.f6WZlMdXqSHUD1Gt5AKQosy1/dEtw0y', 'jo9XhPZ3qQ', 0, '2025-09-29 18:32:56', '2025-09-29 18:32:56'),
(115, 'Prof. Watson Stoltenberg II', 'oconner.brycen@example.org', NULL, '2025-09-29 18:32:56', '$2y$12$aN88tqDSvykDPhqDSO6G6.f6WZlMdXqSHUD1Gt5AKQosy1/dEtw0y', 'OPVY4Bhn5A', 0, '2025-09-29 18:32:56', '2025-09-29 18:32:56');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_email_unique` (`email`),
  ADD UNIQUE KEY `admins_phone_unique` (`phone`);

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
-- Indexes for table `point_ledgers`
--
ALTER TABLE `point_ledgers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `point_ledgers_user_id_foreign` (`user_id`);

--
-- Indexes for table `referrals`
--
ALTER TABLE `referrals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `referrals_referrer_id_foreign` (`referrer_id`),
  ADD KEY `referrals_referred_user_id_foreign` (`referred_user_id`);

--
-- Indexes for table `referral_clicks`
--
ALTER TABLE `referral_clicks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `referral_clicks_referral_code_index` (`referral_code`);

--
-- Indexes for table `referral_profiles`
--
ALTER TABLE `referral_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `referral_profiles_referral_code_unique` (`referral_code`),
  ADD KEY `referral_profiles_user_id_foreign` (`user_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_phone_unique` (`phone`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `point_ledgers`
--
ALTER TABLE `point_ledgers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `referrals`
--
ALTER TABLE `referrals`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `referral_clicks`
--
ALTER TABLE `referral_clicks`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `referral_profiles`
--
ALTER TABLE `referral_profiles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=116;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `point_ledgers`
--
ALTER TABLE `point_ledgers`
  ADD CONSTRAINT `point_ledgers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `referrals`
--
ALTER TABLE `referrals`
  ADD CONSTRAINT `referrals_referred_user_id_foreign` FOREIGN KEY (`referred_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `referrals_referrer_id_foreign` FOREIGN KEY (`referrer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `referral_profiles`
--
ALTER TABLE `referral_profiles`
  ADD CONSTRAINT `referral_profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
