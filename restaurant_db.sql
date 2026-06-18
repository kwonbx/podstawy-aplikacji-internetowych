-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Cze 18, 2026 at 05:52 PM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `restaurant_db`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `auth_permission`
--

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
(25, 'Can add menu category', 7, 'add_menucategory'),
(26, 'Can change menu category', 7, 'change_menucategory'),
(27, 'Can delete menu category', 7, 'delete_menucategory'),
(28, 'Can view menu category', 7, 'view_menucategory'),
(29, 'Can add restaurant', 8, 'add_restaurant'),
(30, 'Can change restaurant', 8, 'change_restaurant'),
(31, 'Can delete restaurant', 8, 'delete_restaurant'),
(32, 'Can view restaurant', 8, 'view_restaurant'),
(33, 'Can add review', 9, 'add_review'),
(34, 'Can change review', 9, 'change_review'),
(35, 'Can delete review', 9, 'delete_review'),
(36, 'Can view review', 9, 'view_review');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `auth_user`
--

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
(1, 'pbkdf2_sha256$600000$mSGHyUBOcB2Q2OGAoqpcJx$wVqTFzfrDnYpZXiB4J2dEGeteQ2LlJtXpyUs2nCd2dM=', '2026-06-18 14:21:32.630434', 1, 'admin', '', '', 'zosia1811@op.pl', 1, 1, '2026-06-14 14:40:50.206876'),
(4, 'pbkdf2_sha256$600000$a6v7KWq3lIbutd1ugAyx2s$PZlV0lOCo7j5albDmoRGR3DVI9CHwnU9fnqHP7pRW1g=', '2026-06-17 16:41:53.537716', 0, 'test1', '', '', 'zosia787@op.pl', 0, 1, '2026-06-17 13:38:54.726730'),
(5, 'pbkdf2_sha256$600000$BXibn1WfVUQFoXoVjVrpb0$y/2RZFnFo7ViOQ3MtHvYkDvtA1Ln0+hgu2GQiIVEUyU=', '2026-06-18 12:25:15.243029', 0, 'test2', '', '', 'test2@op.pl', 0, 1, '2026-06-18 12:22:48.790917');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `core_menucategory`
--

CREATE TABLE `core_menucategory` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `core_menucategory`
--

INSERT INTO `core_menucategory` (`id`, `name`) VALUES
(7, 'Czeska'),
(5, 'Fast food'),
(2, 'Japońska'),
(3, 'Polska'),
(6, 'Tajska'),
(4, 'Wegańska'),
(1, 'Włoska');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `core_restaurant`
--

CREATE TABLE `core_restaurant` (
  `id` bigint(20) NOT NULL,
  `name` varchar(200) NOT NULL,
  `address` varchar(255) NOT NULL,
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `photo` varchar(100) DEFAULT NULL,
  `created_by_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `core_restaurant`
--

INSERT INTO `core_restaurant` (`id`, `name`, `address`, `latitude`, `longitude`, `photo`, `created_by_id`) VALUES
(1, 'La Farina Italiana', 'Śródka 3/2, 61-125 Poznań', 52.411337017256635, 16.953343313493637, 'restaurant_photos/IMG_8283_Easy-Resize.com_-743x990.jpg', 1),
(2, 'McDonalds Półwiejska', 'Półwiejska 2A, 61-887 Poznań', 52.40504339854265, 16.930836542318332, 'restaurant_photos/DSC_8716.jpg', 1),
(3, 'Olio Pizza Napoletana', 'Masztalarska 8A, 61-767 Poznań', 52.40983453219168, 16.932724611645455, 'restaurant_photos/pizza.jpg', 1),
(7, 'Drevny Kocur', 'Święty Marcin 11, 61-803 Poznań', 52.4058, 16.9289, 'restaurant_photos/21045-IMG_2863.jpg', 5);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `core_restaurant_menu_categories`
--

CREATE TABLE `core_restaurant_menu_categories` (
  `id` int(11) NOT NULL,
  `restaurant_id` bigint(20) NOT NULL,
  `menucategory_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `core_restaurant_menu_categories`
--

INSERT INTO `core_restaurant_menu_categories` (`id`, `restaurant_id`, `menucategory_id`) VALUES
(1, 1, 1),
(2, 2, 5),
(3, 3, 1),
(4, 3, 5),
(9, 7, 7);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `core_review`
--

CREATE TABLE `core_review` (
  `id` bigint(20) NOT NULL,
  `rating` int(11) NOT NULL,
  `comment` longtext DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `restaurant_id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `core_review`
--

INSERT INTO `core_review` (`id`, `rating`, `comment`, `created_at`, `restaurant_id`, `user_id`) VALUES
(1, 5, 'Bardzo dobre jedzenie', '2026-06-17 16:39:12.339450', 1, 1),
(3, 4, '', '2026-06-17 16:44:28.691983', 2, 4),
(6, 4, 'Polecam', '2026-06-18 12:29:10.824365', 1, 5);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `django_admin_log`
--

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
(1, '2026-06-14 14:43:31.128230', '1', 'Włoska', 1, '[{\"added\": {}}]', 7, 1),
(2, '2026-06-14 14:43:37.539286', '2', 'Japońska', 1, '[{\"added\": {}}]', 7, 1),
(3, '2026-06-14 14:43:40.477283', '3', 'Polska', 1, '[{\"added\": {}}]', 7, 1),
(4, '2026-06-14 14:43:44.379232', '4', 'Wegańska', 1, '[{\"added\": {}}]', 7, 1),
(5, '2026-06-14 14:43:47.870157', '5', 'Fast food', 1, '[{\"added\": {}}]', 7, 1),
(6, '2026-06-14 14:47:57.489830', '1', 'La Farina Italiana', 1, '[{\"added\": {}}]', 8, 1),
(7, '2026-06-14 14:51:59.190434', '2', 'McDonalds Półwiejska', 1, '[{\"added\": {}}]', 8, 1),
(8, '2026-06-14 15:49:47.676625', '3', 'Olio Pizza Napoletana', 1, '[{\"added\": {}}]', 8, 1),
(9, '2026-06-14 16:10:28.763098', '3', 'Olio Pizza Napoletana', 2, '[{\"changed\": {\"fields\": [\"Zdj\\u0119cie\"]}}]', 8, 1),
(10, '2026-06-14 16:10:35.293597', '3', 'Olio Pizza Napoletana', 2, '[{\"changed\": {\"fields\": [\"Zdj\\u0119cie\"]}}]', 8, 1),
(11, '2026-06-14 16:10:38.458143', '3', 'Olio Pizza Napoletana', 2, '[]', 8, 1),
(12, '2026-06-14 16:10:44.671677', '2', 'McDonalds Półwiejska', 2, '[{\"changed\": {\"fields\": [\"Zdj\\u0119cie\"]}}]', 8, 1),
(13, '2026-06-14 16:10:50.491843', '1', 'La Farina Italiana', 2, '[{\"changed\": {\"fields\": [\"Zdj\\u0119cie\"]}}]', 8, 1),
(14, '2026-06-17 13:25:25.888236', '2', 'test1', 3, '', 4, 1),
(15, '2026-06-17 13:25:29.887976', '3', 'test2', 3, '', 4, 1);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `django_content_type`
--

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
(7, 'core', 'menucategory'),
(8, 'core', 'restaurant'),
(9, 'core', 'review'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `django_migrations`
--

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
(1, 'contenttypes', '0001_initial', '2026-06-14 14:36:52.219656'),
(2, 'auth', '0001_initial', '2026-06-14 14:36:52.447849'),
(3, 'admin', '0001_initial', '2026-06-14 14:36:52.511143'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-06-14 14:36:52.515831'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-06-14 14:36:52.520747'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-06-14 14:36:52.551314'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-06-14 14:36:52.585384'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-06-14 14:36:52.594878'),
(9, 'auth', '0004_alter_user_username_opts', '2026-06-14 14:36:52.601414'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-06-14 14:36:52.623638'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-06-14 14:36:52.625707'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-06-14 14:36:52.631896'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-06-14 14:36:52.640637'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-06-14 14:36:52.650303'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-06-14 14:36:52.659596'),
(16, 'auth', '0011_update_proxy_permissions', '2026-06-14 14:36:52.665422'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-06-14 14:36:52.673654'),
(18, 'core', '0001_initial', '2026-06-14 14:36:52.866580'),
(19, 'sessions', '0001_initial', '2026-06-14 14:36:52.922342'),
(20, 'core', '0002_auto_20260617_1900', '2026-06-17 17:01:31.498589');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('i1ruzq5zyw2ydlwp3dv156y1w3kpdv5a', '.eJxVjDEOwjAQBP_iGlnYucOYkj5viM63Dg6gRIqTCvF3iJQC2p2ZfZlO1qV0a81zN8BcjDOH3y2JPvK4AdxlvE1Wp3GZh2Q3xe602nZCfl539--gSC3fOoTMTTxCNTAccUMUSQU-RUYO8dSTZwKnM0cSR1D0gPcNknqWbN4f2kE4PA:1waDca:y6QLHg-fXe4Oi4dyJx2axjHR3SBX77BK5o1hcNCty_4', '2026-07-02 14:21:32.632987');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indeksy dla tabeli `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indeksy dla tabeli `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indeksy dla tabeli `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeksy dla tabeli `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indeksy dla tabeli `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indeksy dla tabeli `core_menucategory`
--
ALTER TABLE `core_menucategory`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indeksy dla tabeli `core_restaurant`
--
ALTER TABLE `core_restaurant`
  ADD PRIMARY KEY (`id`),
  ADD KEY `core_restaurant_created_by_id_193a1ae4_fk_auth_user_id` (`created_by_id`);

--
-- Indeksy dla tabeli `core_restaurant_menu_categories`
--
ALTER TABLE `core_restaurant_menu_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `core_restaurant_menu_cat_restaurant_id_menucatego_aa2e0ad3_uniq` (`restaurant_id`,`menucategory_id`),
  ADD KEY `core_restaurant_menu_menucategory_id_3d558e64_fk_core_menu` (`menucategory_id`);

--
-- Indeksy dla tabeli `core_review`
--
ALTER TABLE `core_review`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `core_review_restaurant_id_user_id_188cd0f7_uniq` (`restaurant_id`,`user_id`),
  ADD KEY `core_review_user_id_b6106194_fk_auth_user_id` (`user_id`);
ALTER TABLE `core_review` ADD FULLTEXT KEY `review_comment_fts_idx` (`comment`);

--
-- Indeksy dla tabeli `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indeksy dla tabeli `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indeksy dla tabeli `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeksy dla tabeli `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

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
-- AUTO_INCREMENT for table `core_menucategory`
--
ALTER TABLE `core_menucategory`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `core_restaurant`
--
ALTER TABLE `core_restaurant`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `core_restaurant_menu_categories`
--
ALTER TABLE `core_restaurant_menu_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `core_review`
--
ALTER TABLE `core_review`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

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
-- Constraints for table `core_restaurant`
--
ALTER TABLE `core_restaurant`
  ADD CONSTRAINT `core_restaurant_created_by_id_193a1ae4_fk_auth_user_id` FOREIGN KEY (`created_by_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `core_restaurant_menu_categories`
--
ALTER TABLE `core_restaurant_menu_categories`
  ADD CONSTRAINT `core_restaurant_menu_menucategory_id_3d558e64_fk_core_menu` FOREIGN KEY (`menucategory_id`) REFERENCES `core_menucategory` (`id`),
  ADD CONSTRAINT `core_restaurant_menu_restaurant_id_2c43a578_fk_core_rest` FOREIGN KEY (`restaurant_id`) REFERENCES `core_restaurant` (`id`);

--
-- Constraints for table `core_review`
--
ALTER TABLE `core_review`
  ADD CONSTRAINT `core_review_restaurant_id_3b93d739_fk_core_restaurant_id` FOREIGN KEY (`restaurant_id`) REFERENCES `core_restaurant` (`id`),
  ADD CONSTRAINT `core_review_user_id_b6106194_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
