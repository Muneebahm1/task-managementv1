-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 17, 2026 at 12:40 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.3.21

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `task_managementv1`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('taskflow-cache-admin@admin.com|127.0.0.1', 'i:1;', 1784103160),
('taskflow-cache-admin@admin.com|127.0.0.1:timer', 'i:1784103160;', 1784103160);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `education_level` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `phone`, `description`, `education_level`, `created_at`, `updated_at`) VALUES
(1, 'dfg', 'admin@admin.com', '12', 'dsfgsd', 'gsd', '2026-07-03 00:30:03', '2026-07-03 00:30:03'),
(2, 'Jimy', 'Charles.Wee74@icloud.com', '12145678', 'test', 'mba', '2026-07-03 06:25:43', '2026-07-03 06:25:43');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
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
  `attempts` smallint(5) UNSIGNED NOT NULL,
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
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2024_01_01_000010_create_task_statuses_table', 1),
(5, '2024_01_01_000020_create_tasks_table', 1),
(6, '2024_01_01_000030_create_task_comments_table', 1),
(7, '2024_01_01_000040_create_task_attachments_table', 1),
(8, '2024_01_01_000050_create_task_activities_table', 1),
(9, '2024_01_02_000001_add_client_role_to_users_table', 2),
(10, '2024_01_03_000001_add_last_activity_at_to_tasks_table', 3),
(11, '2024_01_03_000002_create_task_views_table', 3),
(12, '2024_01_03_000003_add_voice_path_to_task_comments_table', 3),
(13, '2024_01_04_000001_create_contacts_table', 4),
(14, '2024_01_04_000002_create_targets_table', 4),
(16, '2026_08_07_124149_add_approval_fields_to_tasks_table', 5),
(17, '2026_08_07_125028_add_pending_approval_status_to_task_statuses', 5),
(18, '2026_08_07_130157_fix_cancelled_status_category', 6);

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
('8F535WkeagsOCQ5qRExPJgdjXltDcwtpv7gXwTt0', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiI5V2pOY2hsYXNiS0F4dW04cDlRNHB5ZEpUa0loUWk2cVkxdnAwN1JWIiwiX2ZsYXNoIjp7Im5ldyI6W10sIm9sZCI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9fQ==', 1784103100),
('ErMgnNCmzONHzgHjqr133rWgcjhZahgMuCxlKURt', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/151.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiIxVWVSQVk3M2xNQXFkNHRCbXJURFhkTHZoZnIwVnM2TUVreE9hRVI2IiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDAifSwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1786106426),
('KRZ2lIEXlZlaYQN6eKkFrjM5yNiYMPojESxk2FSR', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.127.0 Chrome/148.0.7778.97 Electron/42.2.0 Safari/537.36', 'eyJfdG9rZW4iOiJmZWZQRnhhZEZEQ3FzaXBMVXp1d3phcDhYNWcwZzc0a2JITE5OV285IiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDAifSwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJkYXNoYm9hcmQifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1784089600),
('Nh7HTyshVrGjdTqmjHZxTzjbUqzct5U3sVxZJr0H', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJMdmJuZlNQME1vYktyWXNHOTA2NDVHNzFJekFJSFJWRDJIUUN1aHN3IiwidXJsIjpbXSwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC90YXNrc1wvMTYiLCJyb3V0ZSI6InRhc2tzLnNob3cifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MSwiYXV0aCI6eyJwYXNzd29yZF9jb25maXJtZWRfYXQiOjE3ODMwNTYyMTd9fQ==', 1783077728),
('ThW2Ngjw6yKNc4ObibTbY50Kvrc1RL6uSPbmEbGv', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJsWkhxelRiUHRqM1ZHNjRSZ01kZ0RZZDRFOWZNWTN1MXpWc1NrcHJEIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDAifSwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9wYXNzd29yZFwvcmVzZXQiLCJyb3V0ZSI6InBhc3N3b3JkLnJlcXVlc3QifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1784089678),
('xpQTfG0rQZqCW1CPiMV5LhyCdJkXggAoSQSa4dML', 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJqYUtQNnNJdE1zRlZHOVRUZDU1VWZkZGFRMjdoNTdpMjRwSThsbmRDIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJ1cmwiOltdLCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL3Rhc2tzIiwicm91dGUiOiJ0YXNrcy5pbmRleCJ9LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6NiwiYXV0aCI6eyJwYXNzd29yZF9jb25maXJtZWRfYXQiOjE3ODMwNzgwNTB9fQ==', 1783081177);

-- --------------------------------------------------------

--
-- Table structure for table `targets`
--

CREATE TABLE `targets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `total_target` int(10) UNSIGNED NOT NULL,
  `timeline_months` int(10) UNSIGNED NOT NULL,
  `start_date` date NOT NULL,
  `notes` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `targets`
--

INSERT INTO `targets` (`id`, `title`, `description`, `total_target`, `timeline_months`, `start_date`, `notes`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'test', 'test', 20, 2, '2026-07-02', 'test', 1, '2026-07-02 07:56:55', '2026-07-02 07:56:55'),
(2, 'test3', 'test', 5, 1, '2026-07-03', 'test', 1, '2026-07-03 06:26:01', '2026-07-03 06:26:01');

-- --------------------------------------------------------

--
-- Table structure for table `target_clients`
--

CREATE TABLE `target_clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `target_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `target_clients`
--

INSERT INTO `target_clients` (`id`, `target_id`, `name`, `email`, `phone`, `notes`, `created_at`, `updated_at`) VALUES
(1, 1, 'test', 'tse@ag.b', '2424', 'koguj', '2026-07-02 07:57:29', '2026-07-02 07:57:29'),
(2, 2, 'test', 'es@ad.x', '123413', 'dzfg', '2026-07-03 06:26:18', '2026-07-03 06:26:18');

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

CREATE TABLE `tasks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_key` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `type` enum('task','bug','feature','story','epic','improvement') NOT NULL DEFAULT 'task',
  `priority` enum('lowest','low','medium','high','highest') NOT NULL DEFAULT 'medium',
  `status_id` bigint(20) UNSIGNED NOT NULL,
  `reporter_id` bigint(20) UNSIGNED NOT NULL,
  `assignee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `review_notes` text DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `story_points` int(11) DEFAULT NULL,
  `estimated_hours` int(11) DEFAULT NULL,
  `logged_hours` int(11) NOT NULL DEFAULT 0,
  `labels` varchar(255) DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `last_activity_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tasks`
--

INSERT INTO `tasks` (`id`, `task_key`, `title`, `description`, `type`, `priority`, `status_id`, `reporter_id`, `assignee_id`, `approved_by`, `approved_at`, `review_notes`, `due_date`, `story_points`, `estimated_hours`, `logged_hours`, `labels`, `deleted_at`, `created_at`, `updated_at`, `last_activity_at`) VALUES
(1, 'TASK-0001', 'Set up CI/CD pipeline', 'Configure GitHub Actions for automated build, test, and deployment pipeline.', 'task', 'high', 3, 1, 1, NULL, NULL, NULL, '2026-07-19', 9, 2, 0, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01', NULL),
(2, 'TASK-0002', 'Fix login page redirect bug', 'After login, users are sometimes redirected to 404 instead of dashboard.', 'bug', 'highest', 4, 1, 2, NULL, NULL, NULL, '2026-07-08', 10, 2, 0, NULL, NULL, '2026-07-01 01:19:01', '2026-07-03 06:20:57', '2026-07-03 06:20:57'),
(3, 'TASK-0003', 'Design new dashboard UI', 'Create modern, data-rich dashboard with charts and quick stats.', 'feature', 'medium', 4, 1, 3, NULL, NULL, NULL, NULL, 6, 35, 0, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01', NULL),
(4, 'TASK-0004', 'Implement JWT authentication', 'Replace session-based auth with JWT tokens for the API.', 'story', 'high', 6, 1, 5, NULL, NULL, NULL, NULL, 5, 9, 0, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01', NULL),
(5, 'TASK-0005', 'Add multi-language support', 'Support English, Arabic, and French languages.', 'improvement', 'low', 1, 1, 5, NULL, NULL, NULL, '2026-07-31', 7, 40, 0, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 04:14:07', NULL),
(6, 'TASK-0006', 'Optimize database queries', 'Reduce N+1 queries and add proper indexes on tasks table.', 'improvement', 'medium', 3, 1, 1, NULL, NULL, NULL, NULL, 5, 12, 0, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01', NULL),
(7, 'TASK-0007', 'Task Management Epic', 'Complete task management system inspired by Jira.', 'epic', 'highest', 5, 1, 6, NULL, NULL, NULL, NULL, 13, 24, 0, NULL, NULL, '2026-07-01 01:19:01', '2026-07-03 06:28:14', '2026-07-03 06:28:14'),
(8, 'TASK-0008', 'Write API documentation', 'Document all REST API endpoints using Swagger/OpenAPI.', 'task', 'medium', 3, 1, 6, NULL, NULL, NULL, '2026-07-04', 6, 9, 0, NULL, NULL, '2026-07-01 01:19:01', '2026-07-02 06:21:56', NULL),
(9, 'TASK-0009', 'Broken file upload for attachments', 'File uploads fail silently when file exceeds 5MB.', 'bug', 'high', 5, 1, 3, NULL, NULL, NULL, '2026-06-30', 4, 12, 0, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01', NULL),
(10, 'TASK-0010', 'Kanban board drag and drop', 'Implement SortableJS drag and drop for Kanban board.', 'feature', 'high', 6, 1, 2, NULL, NULL, NULL, NULL, 4, 12, 0, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01', NULL),
(11, 'TASK-0011', 'Email notifications for assignments', 'Send email when a task is assigned to a user.', 'feature', 'low', 2, 1, 2, NULL, NULL, NULL, '2026-07-30', 4, 12, 0, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 04:32:53', NULL),
(12, 'TASK-0012', 'User avatar upload', 'Allow users to upload profile avatars.', 'improvement', 'low', 6, 1, 2, NULL, NULL, NULL, NULL, 6, 22, 0, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01', NULL),
(13, 'TASK-0013', 'test', 'test', 'task', 'medium', 2, 7, 6, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2026-07-02 06:18:19', '2026-07-02 06:21:52', NULL),
(14, 'TASK-0014', 'test234', 'erfsdf', 'task', 'medium', 1, 7, 6, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2026-07-02 06:58:53', '2026-07-02 06:59:32', NULL),
(15, 'TASK-0015', 'test3', 'test', 'task', 'medium', 3, 1, 6, NULL, NULL, NULL, '2026-07-01', NULL, NULL, 0, NULL, NULL, '2026-07-02 07:02:54', '2026-07-03 06:24:28', '2026-07-03 06:24:28'),
(16, 'TASK-0016', 'test', 'test', 'task', 'medium', 4, 1, 6, NULL, NULL, NULL, '2026-07-01', NULL, NULL, 0, NULL, NULL, '2026-07-02 07:04:49', '2026-07-03 06:28:12', '2026-07-03 06:28:12'),
(17, 'TASK-0017', 'test', 'test', 'task', 'medium', 2, 1, 6, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2026-06-29 19:00:00', '2026-07-03 06:28:49', '2026-07-03 06:28:49');

-- --------------------------------------------------------

--
-- Table structure for table `task_activities`
--

CREATE TABLE `task_activities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `action` varchar(255) NOT NULL,
  `field` varchar(255) DEFAULT NULL,
  `old_value` text DEFAULT NULL,
  `new_value` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task_activities`
--

INSERT INTO `task_activities` (`id`, `task_id`, `user_id`, `action`, `field`, `old_value`, `new_value`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'created', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(2, 1, 1, 'commented', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(3, 2, 1, 'created', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(4, 2, 3, 'commented', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(5, 3, 1, 'created', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(6, 3, 1, 'commented', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(7, 4, 1, 'created', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(8, 4, 1, 'commented', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(9, 5, 1, 'created', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(10, 5, 5, 'commented', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(11, 6, 1, 'created', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(12, 7, 1, 'created', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(13, 7, 3, 'commented', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(14, 8, 1, 'created', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(15, 8, 6, 'commented', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(16, 9, 1, 'created', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(17, 9, 3, 'commented', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(18, 10, 1, 'created', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(19, 11, 1, 'created', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(20, 12, 1, 'created', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(21, 12, 4, 'commented', NULL, NULL, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(22, 5, 1, 'status_changed', NULL, 'Backlog', 'Backlog', '2026-07-01 03:55:28', '2026-07-01 03:55:28'),
(23, 5, 1, 'status_changed', NULL, 'Backlog', 'Backlog', '2026-07-01 04:13:31', '2026-07-01 04:13:31'),
(24, 8, 1, 'status_changed', NULL, 'Backlog', 'Backlog', '2026-07-01 04:13:33', '2026-07-01 04:13:33'),
(25, 8, 1, 'status_changed', NULL, 'Backlog', 'Backlog', '2026-07-01 04:13:40', '2026-07-01 04:13:40'),
(26, 5, 1, 'status_changed', NULL, 'Backlog', 'To Do', '2026-07-01 04:14:03', '2026-07-01 04:14:03'),
(27, 8, 1, 'status_changed', NULL, 'Backlog', 'To Do', '2026-07-01 04:14:05', '2026-07-01 04:14:05'),
(28, 5, 1, 'status_changed', NULL, 'To Do', 'Backlog', '2026-07-01 04:14:07', '2026-07-01 04:14:07'),
(29, 2, 2, 'status_changed', NULL, 'To Do', 'In Progress', '2026-07-01 04:32:51', '2026-07-01 04:32:51'),
(30, 11, 2, 'status_changed', NULL, 'Backlog', 'To Do', '2026-07-01 04:32:53', '2026-07-01 04:32:53'),
(31, 13, 7, 'created', NULL, NULL, NULL, '2026-07-02 06:18:19', '2026-07-02 06:18:19'),
(32, 13, 6, 'status_changed', NULL, 'Backlog', 'To Do', '2026-07-02 06:21:52', '2026-07-02 06:21:52'),
(33, 7, 6, 'status_changed', NULL, 'In Progress', 'In Review', '2026-07-02 06:21:55', '2026-07-02 06:21:55'),
(34, 8, 6, 'status_changed', NULL, 'To Do', 'In Progress', '2026-07-02 06:21:56', '2026-07-02 06:21:56'),
(35, 13, 1, 'commented', NULL, NULL, NULL, '2026-07-02 06:58:22', '2026-07-02 06:58:22'),
(36, 14, 7, 'created', NULL, NULL, NULL, '2026-07-02 06:58:53', '2026-07-02 06:58:53'),
(37, 15, 1, 'created', NULL, NULL, NULL, '2026-07-02 07:02:54', '2026-07-02 07:02:54'),
(38, 16, 1, 'created', NULL, NULL, NULL, '2026-07-02 07:04:49', '2026-07-02 07:04:49'),
(39, 16, 6, 'commented', NULL, NULL, NULL, '2026-07-02 07:12:43', '2026-07-02 07:12:43'),
(40, 16, 6, 'commented', NULL, NULL, NULL, '2026-07-02 07:38:00', '2026-07-02 07:38:00'),
(41, 16, 6, 'commented', NULL, NULL, NULL, '2026-07-02 07:38:44', '2026-07-02 07:38:44'),
(42, 16, 6, 'commented', NULL, NULL, NULL, '2026-07-02 07:40:09', '2026-07-02 07:40:09'),
(43, 15, 6, 'assigned', NULL, NULL, 'Employee User', '2026-07-03 00:35:28', '2026-07-03 00:35:28'),
(44, 16, 1, 'status_changed', NULL, 'Backlog', 'To Do', '2026-07-03 06:17:53', '2026-07-03 06:17:53'),
(45, 2, 1, 'status_changed', NULL, 'In Progress', 'In Review', '2026-07-03 06:20:57', '2026-07-03 06:20:57'),
(46, 16, 1, 'commented', NULL, NULL, NULL, '2026-07-03 06:23:29', '2026-07-03 06:23:29'),
(47, 16, 1, 'commented', NULL, NULL, NULL, '2026-07-03 06:24:10', '2026-07-03 06:24:10'),
(48, 16, 1, 'commented', NULL, NULL, NULL, '2026-07-03 06:24:17', '2026-07-03 06:24:17'),
(49, 15, 1, 'status_changed', NULL, 'Backlog', 'To Do', '2026-07-03 06:24:24', '2026-07-03 06:24:24'),
(50, 15, 1, 'status_changed', NULL, 'To Do', 'In Progress', '2026-07-03 06:24:28', '2026-07-03 06:24:28'),
(51, 16, 1, 'status_changed', NULL, 'To Do', 'In Progress', '2026-07-03 06:24:29', '2026-07-03 06:24:29'),
(52, 17, 1, 'created', NULL, NULL, NULL, '2026-07-03 06:25:13', '2026-07-03 06:25:13'),
(53, 16, 6, 'commented', NULL, NULL, NULL, '2026-07-03 06:28:06', '2026-07-03 06:28:06'),
(54, 16, 6, 'status_changed', NULL, 'In Progress', 'In Review', '2026-07-03 06:28:12', '2026-07-03 06:28:12'),
(55, 7, 6, 'status_changed', NULL, 'In Review', 'Testing', '2026-07-03 06:28:14', '2026-07-03 06:28:14'),
(56, 17, 6, 'assigned', NULL, NULL, 'Employee User', '2026-07-03 06:28:35', '2026-07-03 06:28:35'),
(57, 17, 6, 'commented', NULL, NULL, NULL, '2026-07-03 06:28:49', '2026-07-03 06:28:49');

-- --------------------------------------------------------

--
-- Table structure for table `task_attachments`
--

CREATE TABLE `task_attachments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `mime_type` varchar(255) DEFAULT NULL,
  `file_size` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `task_comments`
--

CREATE TABLE `task_comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `content` longtext NOT NULL,
  `voice_path` varchar(255) DEFAULT NULL,
  `is_voice` tinyint(1) NOT NULL DEFAULT 0,
  `is_edited` tinyint(1) NOT NULL DEFAULT 0,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task_comments`
--

INSERT INTO `task_comments` (`id`, `task_id`, `user_id`, `content`, `voice_path`, `is_voice`, `is_edited`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Working on this now. Should be done by end of sprint.', NULL, 0, 0, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(2, 2, 3, 'Working on this now. Should be done by end of sprint.', NULL, 0, 0, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(3, 3, 1, 'Working on this now. Should be done by end of sprint.', NULL, 0, 0, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(4, 4, 1, 'Working on this now. Should be done by end of sprint.', NULL, 0, 0, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(5, 5, 5, 'Working on this now. Should be done by end of sprint.', NULL, 0, 0, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(6, 7, 3, 'Working on this now. Should be done by end of sprint.', NULL, 0, 0, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(7, 8, 6, 'Working on this now. Should be done by end of sprint.', NULL, 0, 0, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(8, 9, 3, 'Working on this now. Should be done by end of sprint.', NULL, 0, 0, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(9, 12, 4, 'Working on this now. Should be done by end of sprint.', NULL, 0, 0, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(10, 13, 1, 'twet', NULL, 0, 0, NULL, '2026-07-02 06:58:22', '2026-07-02 06:58:22'),
(11, 16, 6, 'why', NULL, 0, 0, NULL, '2026-07-02 07:12:43', '2026-07-02 07:12:43'),
(12, 16, 6, '[Voice message]', 'voice-comments/mh2MD2pd7yhb5k7M7uByBNBpN37MX7I7Wd6Bw1cP.webm', 1, 0, NULL, '2026-07-02 07:38:00', '2026-07-02 07:38:00'),
(13, 16, 6, '[Voice message]', 'voice-comments/ltw7bU13aYMqeMNmxDBFYN4l5jvD5KogkeK7L5xE.webm', 1, 0, NULL, '2026-07-02 07:38:44', '2026-07-02 07:38:44'),
(14, 16, 6, '[Voice message]', 'voice-comments/Hc3gjhH9WHXcyccs4iVmkE2D2R8L9X9hg4viYg3W.webm', 1, 0, NULL, '2026-07-02 07:40:09', '2026-07-02 07:40:09'),
(15, 16, 1, '[Voice message]', 'voice-comments/ywtQxnVlgw2aCWIBuDaEfJTQG8qvRLg44u4cE6zg.webm', 1, 0, NULL, '2026-07-03 06:23:29', '2026-07-03 06:23:29'),
(16, 16, 1, 'hello', NULL, 0, 0, NULL, '2026-07-03 06:24:10', '2026-07-03 06:24:10'),
(17, 16, 1, '[Voice message]', 'voice-comments/7F2Rj4epgSIz1NZPRz2BGvCVIv8cTjbqzB0lV9TQ.webm', 1, 0, NULL, '2026-07-03 06:24:17', '2026-07-03 06:24:17'),
(18, 16, 6, '[Voice message]', 'voice-comments/C648vHEq8yIaTsfkLOFyKmVh7kbSwSfVCfaZjtN2.webm', 1, 0, NULL, '2026-07-03 06:28:06', '2026-07-03 06:28:06'),
(19, 17, 6, 'test', NULL, 0, 0, NULL, '2026-07-03 06:28:49', '2026-07-03 06:28:49');

-- --------------------------------------------------------

--
-- Table structure for table `task_statuses`
--

CREATE TABLE `task_statuses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `color` varchar(20) NOT NULL DEFAULT '#6c757d',
  `icon` varchar(50) DEFAULT NULL,
  `category` varchar(255) NOT NULL DEFAULT 'active',
  `order` int(11) NOT NULL DEFAULT 0,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `is_closed` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task_statuses`
--

INSERT INTO `task_statuses` (`id`, `name`, `slug`, `color`, `icon`, `category`, `order`, `is_default`, `is_closed`, `created_at`, `updated_at`) VALUES
(1, 'Backlog', 'backlog', '#6B778C', NULL, 'backlog', 0, 1, 0, '2026-07-01 01:18:59', '2026-07-01 01:18:59'),
(2, 'To Do', 'to-do', '#0052CC', NULL, 'backlog', 1, 0, 0, '2026-07-01 01:18:59', '2026-07-01 01:18:59'),
(3, 'In Progress', 'in-progress', '#FF8C00', NULL, 'active', 2, 0, 0, '2026-07-01 01:18:59', '2026-07-01 01:18:59'),
(4, 'In Review', 'in-review', '#6554C0', NULL, 'active', 3, 0, 0, '2026-07-01 01:18:59', '2026-07-01 01:18:59'),
(5, 'Testing', 'testing', '#00B8D9', NULL, 'active', 5, 0, 0, '2026-07-01 01:18:59', '2026-07-01 01:18:59'),
(6, 'Done', 'done', '#36B37E', NULL, 'done', 6, 0, 1, '2026-07-01 01:18:59', '2026-07-01 01:18:59'),
(7, 'Cancelled', 'cancelled', '#FF5630', NULL, 'cancelled', 7, 0, 0, '2026-07-01 01:18:59', '2026-07-01 01:18:59'),
(8, 'Pending Approval', 'pending-approval', '#FFAB00', NULL, 'active', 4, 0, 0, '2026-08-07 07:52:02', '2026-08-07 07:52:02');

-- --------------------------------------------------------

--
-- Table structure for table `task_views`
--

CREATE TABLE `task_views` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `task_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `last_viewed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task_views`
--

INSERT INTO `task_views` (`id`, `task_id`, `user_id`, `last_viewed_at`) VALUES
(1, 16, 6, '2026-07-03 06:28:02'),
(2, 4, 6, '2026-07-03 00:24:15'),
(3, 16, 1, '2026-07-03 06:24:36'),
(4, 15, 6, '2026-07-03 00:35:20'),
(5, 15, 1, '2026-07-03 06:24:40'),
(6, 17, 1, '2026-07-03 06:25:13'),
(7, 17, 6, '2026-07-03 06:28:44');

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
  `role` enum('admin','employee','client') NOT NULL DEFAULT 'employee',
  `avatar` varchar(255) DEFAULT NULL,
  `job_title` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `avatar`, `job_title`, `is_active`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin User', 'admin@taskflow.com', NULL, '$2y$12$CkFW7/FlHz/Dy0QXNiXjwO0AGJTL6tzPvWdfzLXQ7kezju9Px9Anq', 'admin', NULL, 'Project Manager', 1, NULL, '2026-07-01 01:19:00', '2026-07-01 01:19:00'),
(2, 'Alice Johnson', 'alice@taskflow.com', NULL, '$2y$12$DFKM6Hg3Mj.a4BY7JrFuJ.K86Kes231C2lblpiseGwyTToonwx2bC', 'employee', NULL, 'Frontend Developer', 1, NULL, '2026-07-01 01:19:00', '2026-07-01 01:19:00'),
(3, 'Bob Smith', 'bob@taskflow.com', NULL, '$2y$12$liCglk7l5S.qFh7Foja.V.cY/chhzhoQVK8cH.XpEhJLuHfWhWXye', 'employee', NULL, 'Backend Developer', 1, NULL, '2026-07-01 01:19:00', '2026-07-01 01:19:00'),
(4, 'Carol White', 'carol@taskflow.com', NULL, '$2y$12$/C8Ek8DqCyzxOKOLUS2NouZwjeaeyq.Nd2516LVh/atR6JWcoIjDC', 'employee', NULL, 'QA Engineer', 1, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(5, 'David Brown', 'david@taskflow.com', NULL, '$2y$12$DphAEY4FLQCS.b4JX0h5i.ChWvUjGvKRQxamm/WRaCAxnBuH2oeTy', 'employee', NULL, 'DevOps Engineer', 1, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(6, 'Employee User', 'employee@taskflow.com', NULL, '$2y$12$I.p8XiMMeSRS.V/cykSLVOibI3p19JZ95YpU1aBQpT4YL0U7oe2k6', 'employee', NULL, 'Software Developer', 1, NULL, '2026-07-01 01:19:01', '2026-07-01 01:19:01'),
(7, 'Client User', 'client@taskflow.com', NULL, '$2y$12$T7GN/yCJO6jJAU9MiNzdiOWzvE0.nMhwzNdQ6kUeiTqwFsnRJmL.q', 'client', NULL, 'Client', 1, NULL, '2026-07-01 04:47:35', '2026-07-01 04:47:35');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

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
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `targets`
--
ALTER TABLE `targets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `target_clients`
--
ALTER TABLE `target_clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `target_clients_target_id_foreign` (`target_id`);

--
-- Indexes for table `tasks`
--
ALTER TABLE `tasks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tasks_task_key_unique` (`task_key`),
  ADD KEY `tasks_status_id_foreign` (`status_id`),
  ADD KEY `tasks_reporter_id_foreign` (`reporter_id`),
  ADD KEY `tasks_assignee_id_foreign` (`assignee_id`),
  ADD KEY `tasks_approved_by_foreign` (`approved_by`);

--
-- Indexes for table `task_activities`
--
ALTER TABLE `task_activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_activities_task_id_foreign` (`task_id`),
  ADD KEY `task_activities_user_id_foreign` (`user_id`);

--
-- Indexes for table `task_attachments`
--
ALTER TABLE `task_attachments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_attachments_task_id_foreign` (`task_id`),
  ADD KEY `task_attachments_user_id_foreign` (`user_id`);

--
-- Indexes for table `task_comments`
--
ALTER TABLE `task_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_comments_task_id_foreign` (`task_id`),
  ADD KEY `task_comments_user_id_foreign` (`user_id`);

--
-- Indexes for table `task_statuses`
--
ALTER TABLE `task_statuses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `task_statuses_slug_unique` (`slug`);

--
-- Indexes for table `task_views`
--
ALTER TABLE `task_views`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `task_views_task_id_user_id_unique` (`task_id`,`user_id`),
  ADD KEY `task_views_user_id_foreign` (`user_id`);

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
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `targets`
--
ALTER TABLE `targets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `target_clients`
--
ALTER TABLE `target_clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tasks`
--
ALTER TABLE `tasks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `task_activities`
--
ALTER TABLE `task_activities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `task_attachments`
--
ALTER TABLE `task_attachments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `task_comments`
--
ALTER TABLE `task_comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `task_statuses`
--
ALTER TABLE `task_statuses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `task_views`
--
ALTER TABLE `task_views`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `target_clients`
--
ALTER TABLE `target_clients`
  ADD CONSTRAINT `target_clients_target_id_foreign` FOREIGN KEY (`target_id`) REFERENCES `targets` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tasks`
--
ALTER TABLE `tasks`
  ADD CONSTRAINT `tasks_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tasks_assignee_id_foreign` FOREIGN KEY (`assignee_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tasks_reporter_id_foreign` FOREIGN KEY (`reporter_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tasks_status_id_foreign` FOREIGN KEY (`status_id`) REFERENCES `task_statuses` (`id`);

--
-- Constraints for table `task_activities`
--
ALTER TABLE `task_activities`
  ADD CONSTRAINT `task_activities_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_activities_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `task_attachments`
--
ALTER TABLE `task_attachments`
  ADD CONSTRAINT `task_attachments_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_attachments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `task_comments`
--
ALTER TABLE `task_comments`
  ADD CONSTRAINT `task_comments_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `task_views`
--
ALTER TABLE `task_views`
  ADD CONSTRAINT `task_views_task_id_foreign` FOREIGN KEY (`task_id`) REFERENCES `tasks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `task_views_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
