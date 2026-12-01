-- Import file for Aiven MySQL: Aiven refuses tables without a primary key,
-- and this dump adds the keys after creating the tables.
SET SESSION sql_require_primary_key = 0;

-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 01, 2026 at 04:55 PM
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
-- Database: `muqrin_study_hub`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE `auth_group_permissions` (
  `id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add order', 7, 'add_order'),
(26, 'Can change order', 7, 'change_order'),
(27, 'Can delete order', 7, 'delete_order'),
(28, 'Can view order', 7, 'view_order'),
(29, 'Can add profile', 8, 'add_profile'),
(30, 'Can change profile', 8, 'change_profile'),
(31, 'Can delete profile', 8, 'delete_profile'),
(32, 'Can view profile', 8, 'view_profile'),
(33, 'Can add course', 9, 'add_course'),
(34, 'Can change course', 9, 'change_course'),
(35, 'Can delete course', 9, 'delete_course'),
(36, 'Can view course', 9, 'view_course'),
(37, 'Can add review', 10, 'add_review'),
(38, 'Can change review', 10, 'change_review'),
(39, 'Can delete review', 10, 'delete_review'),
(40, 'Can view review', 10, 'view_review'),
(41, 'Can add product', 11, 'add_product'),
(42, 'Can change product', 11, 'change_product'),
(43, 'Can delete product', 11, 'delete_product'),
(44, 'Can view product', 11, 'view_product'),
(45, 'Can add availability slot', 12, 'add_availabilityslot'),
(46, 'Can change availability slot', 12, 'change_availabilityslot'),
(47, 'Can delete availability slot', 12, 'delete_availabilityslot'),
(48, 'Can view availability slot', 12, 'view_availabilityslot'),
(49, 'Can add booking', 13, 'add_booking'),
(50, 'Can change booking', 13, 'change_booking'),
(51, 'Can delete booking', 13, 'delete_booking'),
(52, 'Can view booking', 13, 'view_booking');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$720000$8oPOGNBYGFxn8B5WuFx7h1$AUbWtEiwRnFiw0ahI9dsNKAWI92Hh8UktREvr4fpTS8=', '2026-11-29 15:46:57.802375', 1, 'Shahad_Alhejali', '', '', 'Sh.alhejali@gmail.com', 1, 1, '2026-11-29 13:48:39.282529'),
(9, 'pbkdf2_sha256$720000$WHa7EEF3n7dH1D6QQz5NPl$c8VtjAaXtDs2Jbvo7cD07utD+sdnQDdvdMIDqSS74Fc=', NULL, 0, 'waad', '', '', 'waad.wh@hotmaill.com', 0, 1, '2026-12-01 15:12:47.083979'),
(10, 'pbkdf2_sha256$720000$FxEd9OiSAIp7N44Vv7dQ34$09RryxmfON/ENbs9VKyEFrqupb4im2To5v+CSWBnH7U=', NULL, 0, 'Lubna', '', '', 'lubna@gmail.com', 0, 1, '2026-12-01 16:22:11.486697');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE `auth_user_groups` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE `auth_user_user_permissions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2026-11-29 15:44:22.305034', '1', 'Web Development - CS 317', 1, '[{\"added\": {}}]', 9, 1),
(2, '2026-11-29 15:50:20.016689', '2', 'Software Maintenance - SE 431', 1, '[{\"added\": {}}]', 9, 1),
(3, '2026-11-30 21:39:37.735944', '3', 'LEED Laboratory - AE 433', 1, '[{\"added\": {}}]', 9, 1),
(4, '2026-11-30 21:49:20.667408', '1', 'Mindmap for LEED Green Associate Exam', 1, '[{\"added\": {}}]', 11, 1),
(5, '2026-12-01 02:49:35.374254', '1', 'Mindmap for LEED Green Associate Exam', 3, '', 11, 1),
(6, '2026-12-01 03:00:42.146854', '2', 'ahmed', 3, '', 4, 1),
(7, '2026-12-01 03:00:48.333968', '5', 'Lubna', 3, '', 4, 1),
(8, '2026-12-01 03:00:53.482537', '4', 'Noor', 3, '', 4, 1),
(9, '2026-12-01 03:01:08.316618', '3', 'Sara', 3, '', 4, 1),
(10, '2026-12-01 03:29:35.717604', '2', 'Mindmap for LEED GA Exam', 3, '', 11, 1),
(11, '2026-12-01 03:29:39.696658', '5', 'Mindmap for LEED GA Exam', 3, '', 11, 1),
(12, '2026-12-01 03:29:43.291935', '6', 'Mindmap for LEED GA Exam', 3, '', 11, 1),
(13, '2026-12-01 03:29:46.560804', '4', 'Mindmap for LEED GA Exam', 3, '', 11, 1),
(14, '2026-12-01 03:29:50.732875', '3', 'Mindmap for LEED GA Exam', 3, '', 11, 1),
(15, '2026-12-01 03:29:55.209535', '7', 'Mindmap for LEED GA Exam', 3, '', 11, 1),
(16, '2026-12-01 03:34:52.615524', '9', 'Mindmap for LEED GA Exam', 3, '', 11, 1),
(17, '2026-12-01 03:35:07.393376', '8', 'Mindmap for LEED GA Exam', 3, '', 11, 1),
(18, '2026-12-01 16:17:41.802307', '4', 'Order 4 by Sara', 3, '', 7, 1),
(19, '2026-12-01 16:17:55.644449', '11', 'Order 11 by waad', 3, '', 7, 1),
(20, '2026-12-01 16:17:55.652434', '10', 'Order 10 by Sara', 3, '', 7, 1),
(21, '2026-12-01 16:17:55.659434', '9', 'Order 9 by Sara', 3, '', 7, 1),
(22, '2026-12-01 16:17:55.667467', '8', 'Order 8 by Sara', 3, '', 7, 1),
(23, '2026-12-01 16:17:55.671485', '7', 'Order 7 by Sara', 3, '', 7, 1),
(24, '2026-12-01 16:17:55.676480', '6', 'Order 6 by Sara', 3, '', 7, 1),
(25, '2026-12-01 16:17:55.681483', '5', 'Order 5 by Sara', 3, '', 7, 1),
(26, '2026-12-01 16:18:12.020706', '14', 'A', 3, '', 11, 1),
(27, '2026-12-01 16:18:12.027712', '13', 'htmls', 3, '', 11, 1),
(28, '2026-12-01 16:18:12.031742', '12', 'LEED GA Video', 3, '', 11, 1),
(29, '2026-12-01 16:18:12.034755', '10', 'Mindmap for LEED GA Exam', 3, '', 11, 1),
(30, '2026-12-01 16:18:33.042616', '8', 'Ahmed', 3, '', 4, 1),
(31, '2026-12-01 16:18:33.048614', '6', 'Lubna', 3, '', 4, 1),
(32, '2026-12-01 16:18:33.052623', '7', 'Sara', 3, '', 4, 1);

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(12, 'market', 'availabilityslot'),
(13, 'market', 'booking'),
(9, 'market', 'course'),
(7, 'market', 'order'),
(11, 'market', 'product'),
(8, 'market', 'profile'),
(10, 'market', 'review'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE `django_migrations` (
  `id` int(11) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-11-29 04:16:12.839454'),
(2, 'auth', '0001_initial', '2026-11-29 04:16:13.939002'),
(3, 'admin', '0001_initial', '2026-11-29 04:16:14.239391'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-11-29 04:16:14.259339'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-11-29 04:16:14.280400'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-11-29 04:16:14.443129'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-11-29 04:16:14.564850'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-11-29 04:16:14.627979'),
(9, 'auth', '0004_alter_user_username_opts', '2026-11-29 04:16:14.644714'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-11-29 04:16:14.738308'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-11-29 04:16:14.743383'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-11-29 04:16:14.758277'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-11-29 04:16:14.789259'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-11-29 04:16:14.818301'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-11-29 04:16:14.852859'),
(16, 'auth', '0011_update_proxy_permissions', '2026-11-29 04:16:14.870854'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-11-29 04:16:14.900976'),
(18, 'sessions', '0001_initial', '2026-11-29 04:16:14.966891'),
(19, 'market', '0001_initial', '2026-11-29 13:29:49.314087'),
(20, 'market', '0002_remove_booking_slot_remove_booking_order_and_more', '2026-12-01 08:34:56.937928'),
(21, 'market', '0003_order_payment_method_order_payment_status_and_more', '2026-12-01 10:57:06.134715');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('xlib8y1wziumc3fbhj3p0cdzn9z5o31z', '.eJxVjEEOwiAQRe_C2pAMDgVduvcMZJgBqRpISrtqvLtt0oVu33v_ryrQMpew9DSFUdRVgTr9skj8SnUX8qT6aJpbnacx6j3Rh-363iS9b0f7d1Col23N6MGdyQMD2cESxcFkB55tzoyM4PzGkC0yIXLOYpywsEHj7MVF9fkC8Io4ig:1xXh7B:doIaaBlWz7hhdfJQ9TAPCj8ZLb7tG3ijGpmIAW3vLL4', '2026-12-13 15:46:57.812073');

-- --------------------------------------------------------

--
-- Table structure for table `market_course`
--

DROP TABLE IF EXISTS `market_course`;
CREATE TABLE `market_course` (
  `id` int(11) NOT NULL,
  `code` varchar(20) NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `market_course`
--

INSERT INTO `market_course` (`id`, `code`, `name`, `description`) VALUES
(1, 'CS 317', 'Web Development', ''),
(2, 'SE 431', 'Software Maintenance', ''),
(3, 'AE 433', 'LEED Laboratory', 'This course introduces students to the concept of green and sustainable buildings.\r\nIn this course, students are introduced to the main features of green buildings and\r\nhow to advance further in sustainable design. This course investigates the basic\r\nprinciples, theories, and practices of sustainable architecture and design, with an\r\nemphasis on contemporary approaches. Over the semester, students will become\r\nfamiliar with the LEED rating system (Scorecard) as well as the context for decisions made in the realm of green buildings. Successful course completion can prepare the student for the LEED Green Associate Exams.');

-- --------------------------------------------------------

--
-- Table structure for table `market_order`
--

DROP TABLE IF EXISTS `market_order`;
CREATE TABLE `market_order` (
  `id` int(11) NOT NULL,
  `price_paid` decimal(5,2) NOT NULL,
  `commission` decimal(5,2) NOT NULL,
  `seller_earning` decimal(5,2) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `buyer_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `payment_method` varchar(20) NOT NULL,
  `payment_status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `market_order`
--

INSERT INTO `market_order` (`id`, `price_paid`, `commission`, `seller_earning`, `created_at`, `buyer_id`, `product_id`, `payment_method`, `payment_status`) VALUES
(12, 100.00, 10.00, 90.00, '2026-12-01 19:31:05.000000', 9, 15, 'visa', 'paid');

-- --------------------------------------------------------

--
-- Table structure for table `market_product`
--

DROP TABLE IF EXISTS `market_product`;
CREATE TABLE `market_product` (
  `id` int(11) NOT NULL,
  `type` varchar(10) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` longtext NOT NULL,
  `price` decimal(5,2) NOT NULL,
  `file` varchar(100) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `course_id` int(11) NOT NULL,
  `seller_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `market_product`
--

INSERT INTO `market_product` (`id`, `type`, `title`, `description`, `price`, `file`, `is_active`, `created_at`, `course_id`, `seller_id`) VALUES
(15, 'summary', 'Mindmap for LEED GA Exam ', 'A mindmap containing all the key concepts and terms important for the LEED GA exam.', 100.00, '6b0ef51f3f82f.pdf', 1, '2026-12-01 19:26:07.000000', 3, 10),
(16, 'video', 'LEED GA Video ', '', 35.00, '6b0ef71c58edf.mp4', 1, '2026-12-01 19:34:36.000000', 3, 10);

-- --------------------------------------------------------

--
-- Table structure for table `market_profile`
--

DROP TABLE IF EXISTS `market_profile`;
CREATE TABLE `market_profile` (
  `id` int(11) NOT NULL,
  `role` varchar(10) NOT NULL,
  `bio` longtext NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `market_profile`
--

INSERT INTO `market_profile` (`id`, `role`, `bio`, `user_id`) VALUES
(8, 'buyer', '', 9),
(9, 'seller', '', 10);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `market_course`
--
ALTER TABLE `market_course`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `market_order`
--
ALTER TABLE `market_order`
  ADD PRIMARY KEY (`id`),
  ADD KEY `market_order_product_id_a37e5374_fk_market_product_id` (`product_id`),
  ADD KEY `market_order_buyer_id_4cc597bc_fk_auth_user_id` (`buyer_id`);

--
-- Indexes for table `market_product`
--
ALTER TABLE `market_product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `market_product_course_id_3fc87357_fk_market_course_id` (`course_id`),
  ADD KEY `market_product_seller_id_9aa9504b_fk_auth_user_id` (`seller_id`);

--
-- Indexes for table `market_profile`
--
ALTER TABLE `market_profile`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `market_course`
--
ALTER TABLE `market_course`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `market_order`
--
ALTER TABLE `market_order`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `market_product`
--
ALTER TABLE `market_product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `market_profile`
--
ALTER TABLE `market_profile`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `market_order`
--
ALTER TABLE `market_order`
  ADD CONSTRAINT `market_order_buyer_id_4cc597bc_fk_auth_user_id` FOREIGN KEY (`buyer_id`) REFERENCES `auth_user` (`id`),
  ADD CONSTRAINT `market_order_product_id_a37e5374_fk_market_product_id` FOREIGN KEY (`product_id`) REFERENCES `market_product` (`id`);

--
-- Constraints for table `market_product`
--
ALTER TABLE `market_product`
  ADD CONSTRAINT `market_product_course_id_3fc87357_fk_market_course_id` FOREIGN KEY (`course_id`) REFERENCES `market_course` (`id`),
  ADD CONSTRAINT `market_product_seller_id_9aa9504b_fk_auth_user_id` FOREIGN KEY (`seller_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `market_profile`
--
ALTER TABLE `market_profile`
  ADD CONSTRAINT `market_profile_user_id_0819b53c_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
