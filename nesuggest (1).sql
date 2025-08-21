-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Apr 27, 2025 at 08:47 PM
-- Server version: 8.0.30
-- PHP Version: 8.3.20

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nesuggest`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_log`
--

CREATE TABLE `activity_log` (
  `id` bigint UNSIGNED NOT NULL,
  `log_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_type` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject_id` bigint UNSIGNED DEFAULT NULL,
  `causer_type` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `causer_id` bigint UNSIGNED DEFAULT NULL,
  `properties` json DEFAULT NULL,
  `batch_uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `group_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_keyword` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `order` int DEFAULT NULL,
  `status` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_by` int UNSIGNED DEFAULT NULL,
  `updated_by` int UNSIGNED DEFAULT NULL,
  `deleted_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `consumer`
--

CREATE TABLE `consumer` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `profile_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `liked_genre` json DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint UNSIGNED NOT NULL DEFAULT '1',
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `consumer`
--

INSERT INTO `consumer` (`id`, `name`, `email`, `profile_image`, `liked_genre`, `email_verified_at`, `password`, `avatar`, `status`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(11, 'Muhammad Arsal', 'test@gmail.com', '680e62f58042d.jpg', '[\"Drama\", \"Mystery\"]', '2025-04-27 15:06:55', '$2y$12$PJ/cMkDgBVm3JifvM6UzcOZ0Oa0X.I6FE2n2BkQzE/0qLRZGOauRy', NULL, 1, NULL, '2025-04-27 15:06:55', '2025-04-27 17:19:31', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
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
  `id` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `collection_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime_type` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disk` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `conversions_disk` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` bigint UNSIGNED NOT NULL,
  `manipulations` json NOT NULL,
  `custom_properties` json NOT NULL,
  `generated_conversions` json NOT NULL,
  `responsive_images` json NOT NULL,
  `order_column` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2024_03_22_233017_add_profile_columns_to_users_table', 1),
(5, '2024_03_23_023114_create_permission_tables', 1),
(6, '2024_03_23_025255_create_media_table', 1),
(7, '2024_03_24_145514_create_settings_table', 1),
(8, '2024_03_24_151236_create_notifications_table', 1),
(9, '2024_03_24_195455_create_user_providers_table', 1),
(10, '2024_03_26_013544_create_activity_log_table', 1),
(11, '2024_03_26_013545_add_event_column_to_activity_log_table', 1),
(12, '2024_03_26_013546_add_batch_uuid_column_to_activity_log_table', 1),
(13, '2024_04_06_020035_create_posts_table', 1),
(14, '2024_04_06_031129_create_categories_table', 1),
(15, '2024_04_06_033820_create_tags_table', 1),
(16, '2024_04_06_154118_create_polymorphic_taggables_table', 1),
(17, '2025_04_08_182433_create_password_resets_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(3, 'App\\Models\\User', 3),
(4, 'App\\Models\\User', 4),
(5, 'App\\Models\\User', 5);

-- --------------------------------------------------------

--
-- Table structure for table `movies`
--

CREATE TABLE `movies` (
  `id` int NOT NULL,
  `imdb_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `year` year DEFAULT NULL,
  `rated` varchar(255) DEFAULT NULL,
  `released` date DEFAULT NULL,
  `runtime` varchar(255) DEFAULT NULL,
  `prominent_genre` varchar(20) DEFAULT NULL,
  `genre` varchar(255) DEFAULT NULL,
  `director` varchar(255) DEFAULT NULL,
  `writer` text,
  `actors` text,
  `plot` text,
  `language` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `awards` text,
  `poster` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `ratings` json DEFAULT NULL,
  `metascore` varchar(100) DEFAULT NULL,
  `imdb_votes` varchar(100) DEFAULT NULL,
  `imdb_rating` varchar(100) DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `dvd` varchar(50) DEFAULT NULL,
  `box_office` varchar(50) DEFAULT NULL,
  `production` varchar(255) DEFAULT NULL,
  `website` text,
  `trailer` text,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `movies`
--

INSERT INTO `movies` (`id`, `imdb_id`, `title`, `year`, `rated`, `released`, `runtime`, `prominent_genre`, `genre`, `director`, `writer`, `actors`, `plot`, `language`, `country`, `awards`, `poster`, `ratings`, `metascore`, `imdb_votes`, `imdb_rating`, `type`, `dvd`, `box_office`, `production`, `website`, `trailer`, `created_at`, `updated_at`) VALUES
(202, 'tt10515852', 'Steven Universe: The Movie', '2019', 'N/A', '2019-10-07', '82 min', 'TV Movie', 'TV Movie, Adventure, Animation, Comedy, Fantasy, Music, Science Fiction, Action, Drama', 'Rebecca Sugar', 'Joe Johnston, Ben Levin, Ian Jones-Quartey, Jack Pendarvis, Kat Morris, Hilary Florido, Matt Burnett, Rebecca Sugar', 'Zach Callison, Deedee Magno, Estelle, Michaela Dietz, Sarah Stiles', 'Two years after bringing peace to the galaxy, Steven Universe sees his past come back to haunt him in the form of a deranged Gem who wants to destroy the Earth.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/8mRgpubxHqnqvENK4Bei30xMDvy.jpg', '8.158', 'N/A', '799', '8.158', 'movie', 'N/A', 'N/A', 'Cartoon Network Studios', 'https://www.stevenuniversethemovie.com/', 'https://www.youtube.com/watch?v=9FGyVAIRI-4', '2025-04-23 03:07:14', '2025-04-23 03:07:14'),
(203, 'tt1037116', 'One Piece: The Desert Princess and the Pirates: Adventure in Alabasta', '2007', 'N/A', '2007-03-03', '90 min', 'Action', 'Action, Adventure, Comedy, Drama, Animation', 'Takahiro Imamura', '', 'Mayumi Tanaka, Kazuya Nakai, Akemi Okamura, Kappei Yamaguchi, Hiroaki Hirata', 'The Straw Hat Pirates are on a quest to save the desert kingdom of Alabasta. A civil war brews among the sands, one started and stirred by the hand of none other than Crocodile and his corrupted Baroque Works gang. The stakes run ever higher as Princess Vivi\'s homeland threatens to tear itself apart. More than lives are on the line.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/qryaZLg7DkBkZtwKWTH6dfXjT3r.jpg', '6.9', 'N/A', '152', '6.9', 'movie', 'N/A', 'N/A', 'Toei Animation', '', 'https://www.youtube.com/watch?v=MwjNsKXbcpo', '2025-04-23 03:07:17', '2025-04-23 03:07:17'),
(204, 'tt3918368', 'Pokémon the Movie: Diancie and the Cocoon of Destruction', '2014', 'N/A', '2014-07-19', '76 min', 'Animation', 'Animation, Family, Adventure, Action, Comedy, Drama', 'Kunihiko Yuyama', 'Hideki Sonoda', 'Rica Matsumoto, Ikue Otani, Mayuki Makiguchi, Yuki Kaji, Mariya Ise', 'In the underground Diamond Domain, where many Carbink live, the Mythical Pokémon Diancie serves as ruler. The Heart Diamond that sustains the land is beginning to fall apart, and Diancie is not yet strong enough to create a new one. While seeking help from the Legendary Pokémon Xerneas, Diancie encounters a group of thieves who want to take control of its diamond-producing power–and who awaken the Legendary Pokémon Yveltal from its cocoon in the process! Can Ash and his friends help Diancie discover its true power, stop Yveltal’s rampage, and save the Diamond Domain?', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/rA0KbJZbBt2fMmZs8bwPZnzFfDc.jpg', '6.7', 'N/A', '183', '6.7', 'movie', 'N/A', 'N/A', 'jeki', 'https://www.pokemon.com/us/pokemon-episodes/pokemon-movies/pokemon-the-movie-diancie-and-the-cocoon-of-destruction-2014', 'https://www.youtube.com/watch?v=v7SS33mFv5M', '2025-04-23 03:07:20', '2025-04-23 03:07:20'),
(205, 'tt5091548', 'Justice League vs. Teen Titans', '2016', 'N/A', '2016-03-26', '78 min', 'Science Fiction', 'Science Fiction, Action, Animation, Adventure, Comedy, Drama, Fantasy', 'Sam Liu', 'Alan Burnett, Bryan Q. Miller', 'Stuart Allan, Taissa Farmiga, Jason O\'Mara, Rosario Dawson, Jerry O\'Connell', 'Robin is sent by Batman to work with the Teen Titans after his volatile behavior botches up a Justice League mission. The Titans must then step up to face Trigon after he possesses the League and threatens to conquer the world.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/ctHGhbe19xIX6wlECsFydHiha4W.jpg', '7.272', 'N/A', '978', '7.272', 'movie', 'N/A', 'N/A', 'DC Entertainment', '', 'https://www.youtube.com/watch?v=dFjg3oNxaJ4', '2025-04-23 03:07:23', '2025-04-23 03:07:23'),
(206, 'tt2998536', 'Vassalord.', '2013', 'N/A', '2013-03-15', '28 min', 'Animation', 'Animation, Action, Mystery, Fantasy, Comedy, Drama, Horror', 'Kazuto Nakazawa', '', 'Keiji Fujiwara, Ryotaro Okiayu, Mai Kadowaki, Rina Sato, Misa Kobayashi', 'Charley, a cyborg vampire who does the Vatican\'s dirty work, is the thrall of the local vampire playboy Johnny Rayflo. As the two fight crime—and each other—hilarity, violence and sacrilege ensue! But can Charley resist his own desperate cravings for blood? Find out as the devilish duo go up aginst a childlike vampire princess, a mysterious branch of the Unitarian Church...and one another.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/vyzS55N83jgDtgMeyYJOD7ppYMz.jpg', '5.7', 'N/A', '19', '5.7', 'movie', 'N/A', 'N/A', 'Production I.G', 'http://www.animate-onlineshop.jp/special/vassalord/pc/', NULL, '2025-04-23 03:07:25', '2025-04-23 03:07:25'),
(207, 'tt6475250', 'Assassination Classroom the Movie: 365 Days\' Time', '2016', 'N/A', '2016-11-19', '92 min', 'Action', 'Action, Animation, Comedy, Drama', 'Seiji Kishi', '', 'Jun Fukuyama, Mai Fuchigami, Nobuhiko Okamoto, Aya Suzaki, Ayaka Suwa', 'A compilation film of the Ansatsu Kyoushitsu TV series, featuring anime-only epilogue scenes not originally in the manga.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/61gRLHlmI0pRXc7rfIo6BWiI5DJ.jpg', '6.6', 'N/A', '64', '6.6', 'movie', 'N/A', 'N/A', 'Lerche', 'http://www.ansatsu-anime.com/365days/', NULL, '2025-04-23 03:07:28', '2025-04-23 03:07:28'),
(208, 'tt4539114', 'Beyond the Boundary: I\'ll Be Here – Future', '2015', 'N/A', '2015-04-25', '90 min', 'Animation', 'Animation, Action, Fantasy, Drama, Comedy', 'Taichi Ishidate', '', 'Risa Taneda, KENN, Minori Chihara, Tatsuhisa Suzuki, Akeno Watanabe', 'The battle is over, and they can go about their normal lives now... or so they thought. With no time to rejoice after miraculously saving Mirai from Beyond the Boundary, Mirai lost all her memories. Akihito, now a high school senior, starts to avoid Mirai thinking it’s for the better. Not aware of Akihito’s feelings, Mirai tries to get closer to Akihito. Then, someone who knows of Mirai appears in front of the two. With Akihito’s troubles in vain, Mirai once again sets forth on a battle that forces her to look within.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/oXWvj6JOmoNKiyALLNlRQDEaeQ4.jpg', '7.5', 'N/A', '85', '7.5', 'movie', 'N/A', 'N/A', 'Kyoto Animation', 'http://anime-kyokai.com/', 'https://www.youtube.com/watch?v=U7F0Z88GMZU', '2025-04-23 03:07:31', '2025-04-23 03:07:31'),
(209, 'tt3354344', 'One Piece: Episode of Luffy - Hand Island Adventure', '2012', 'N/A', '2012-12-15', '102 min', 'Action', 'Action, Animation, Adventure, Comedy, Drama, TV Movie', 'Mitsuru Hongo, Hiroyuki Morita', '', 'Mayumi Tanaka, Kazuya Nakai, Akemi Okamura, Kappei Yamaguchi, Hiroaki Hirata', 'As Luffy and the crew were attacked by several marine warships, they were forced to use a Coup de Burst to escape. Crash landing on an island, the crew decided to explore while some repairments are made. Upon meeting an wax artisan and learning the truth behind the island, Luffy offers his help.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/29SOwiaxybMcSpY8N0rz7u5XGDf.jpg', '6.8', 'N/A', '49', '6.8', 'movie', 'N/A', 'N/A', 'Toei Animation', '', 'https://www.youtube.com/watch?v=zuP2vwxDMkg', '2025-04-23 03:07:33', '2025-04-23 03:07:33'),
(210, 'tt3354378', 'Fighting Spirit - Mashiba vs. Kimura', '2003', 'N/A', '2003-09-05', '60 min', 'Animation', 'Animation, Comedy, Drama, Action, TV Movie', 'Hitoshi Nanba', 'Tatsuhiko Urahata', 'Keiji Fujiwara, Wataru Takagi, Masahiko Tanaka, Kohei Kiyasu, Rikiya Koyama', 'Kimura finally has his championship match. It takes place at the annual champion carnival. But now he must face the intense champion, Mashiba for the Junior Lightweight championship.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/9UNq2kogJ0fNA6TfFJdJt0PXOwV.jpg', '6.9', 'N/A', '49', '6.9', 'movie', 'N/A', 'N/A', 'Madhouse', '', NULL, '2025-04-23 03:07:36', '2025-04-23 03:07:36'),
(211, 'tt4531412', 'Beyond the Boundary: I\'ll Be Here – Past', '2015', 'N/A', '2015-03-15', '82 min', 'Animation', 'Animation, Fantasy, Action, Drama, Comedy', 'Taichi Ishidate', '', 'Risa Taneda, KENN, Minori Chihara, Tatsuhisa Suzuki, Ayako Kawasumi', 'It all began quite suddenly. Akihito, who appears human but is actually half yomu with the power to quickly heal himself, sees a freshman girl who appears ready to jump from the school rooftop. The girl, Mirai, who has the ability to manipulate blood, which is unique even among members of the spirit world, continues to fight her isolation. Akihito decides at that moment to save Mirai, but disturbing events soon begin to unfold.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/cL6sRp9Q3o8rEiV9dhwCjr5spj3.jpg', '6.8', 'N/A', '77', '6.8', 'movie', 'N/A', 'N/A', 'Kyoto Animation', 'http://anime-kyokai.com/', 'https://www.youtube.com/watch?v=y6I_QK9oBSI', '2025-04-23 03:07:39', '2025-04-23 03:07:39'),
(212, NULL, 'Crush Gear Turbo The Movie: Kaiservern\'s Ultimate Challenge', '2002', 'N/A', '2002-07-20', '25 min', 'Action', 'Action, Adventure, Comedy, Animation, Drama, Family, Fantasy, Science Fiction', 'Nobuhiro Kondo', '', '', 'Having gained great popularity as a TV series and toys, Crush Gear Turbo here becomes a movie for the first time. The very first Gear even made in the world is stolen. The gear, named Kaiservern, beats the prize winners of the Australia convention one after another. Kouya and Manganji, which won a prize in the Asia Convention, become targets too. When the unidentied gear fighter who handles Kaiservern appears in front of Kouya and Manganji, the two boys decide to fight together to win victory over their enemy.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/68sfgYFJJRiQg7mSQHkXEZWdIi5.jpg', '5', 'N/A', '1', '5', 'movie', 'N/A', 'N/A', 'SUNRISE', 'https://www.sunrise-inc.co.jp/work/detail.php?cid=7', NULL, '2025-04-23 03:07:42', '2025-04-23 03:07:42'),
(214, 'tt1174735', 'Lupin the Third: Green vs Red', '2008', 'N/A', '2008-04-02', '80 min', 'Action', 'Action, Animation, Comedy, Drama, Crime', 'Shigeyuki Miya', '', 'Kanichi Kurita, Kiyoshi Kobayashi, Eiko Masuyama, Makio Inoue, Gorō Naya', 'When a Lupin impersonator is arrested for shoplifting in Tokyo, dozens of other copycats converge on the city to clear the name of Arsene Lupin III. The real Lupin is in town too, both to watch the show and to steal a mysterious item called the Ice Cube. But one of those impostors also has sights on the Cube. Is he good enough to beat the original at his own game?', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/geAfThB9nMbdFMvCiiSawZ0CJQp.jpg', '6.5', 'N/A', '58', '6.5', 'movie', 'N/A', 'N/A', 'TMS Entertainment', 'https://www.lupin-3rd.net/', NULL, '2025-04-23 03:07:47', '2025-04-23 03:07:47'),
(215, 'tt5439612', 'Noblesse: Awakening', '2016', 'N/A', '2016-02-04', '32 min', 'Action', 'Action, Animation, Comedy, Drama, Fantasy, Mystery, Horror', 'Kenichi Matsuzawa, Shunsuke Tada', '', 'Daisuke Hirakawa, Tarusuke Shingaki, Hisafumi Oda, Hitomi Nabatame, Teruyuki Tanzawa', 'Rai wakes up from 820-years long sleep and starts his new life as a student in a high school founded by his loyal servant, Frankenstein. But his peaceful days with other human students are soon interrupted by mysterious attackers known as the \"Unions\".', '日本語, 한국어/조선말', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/3VnBzwlzmABWZuWOWj0NBWYxYRx.jpg', '7.4', 'N/A', '28', '7.4', 'movie', 'N/A', 'N/A', 'Production I.G', '', 'https://www.youtube.com/watch?v=yUPaK5s3E7c', '2025-04-23 03:07:49', '2025-04-23 03:07:49'),
(216, 'tt1818963', 'Lupin the Third: Blood Seal of the Eternal Mermaid', '2011', 'N/A', '2011-12-02', '92 min', 'Action', 'Action, Animation, Comedy, TV Movie, Crime, Drama', 'Teiichi Takiguchi', 'Michihiro Tsuchiya', 'Kanichi Kurita, Kiyoshi Kobayashi, Miyuki Sawashiro, Daisuke Namikawa, Koichi Yamadera', 'A gemstone named the Mermaid\'s Scale appears in a secret, underground auction, and Lupin is coerced by the queen of the underworld into stealing the rock for her. Lupin however quickly discovers not only that the stone is a forgery, but that the real Mermaid\'s Scale is part of an unsolved riddle involving the mysterious girl Misa that leads to transcending mortality.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/vxLEmE6HIhqMrakdwDJPOCHoHXn.jpg', '6.4', 'N/A', '21', '6.4', 'movie', 'N/A', 'N/A', 'Nippon Television Network Corporation', 'https://tmsanime.com/lupin-the-3rd-blood-seal-of-the-eternal-mermaid', NULL, '2025-04-23 03:07:51', '2025-04-23 03:07:51'),
(217, 'tt19413836', 'City Hunter the Movie: Angel Dust', '2023', 'N/A', '2023-09-08', '94 min', 'Animation', 'Animation, Comedy, Action, Drama', 'Kenji Kodama, Kazuyoshi Takeuchi', '', 'Akira Kamiya, Kazue Ikura, Tessyo Genda, Mami Koyama, Yoko Asagami', 'Together with his partner Kaori Makimura, the kid sister of his late best friend, Ryo Saeba, fights the evil haunting the city.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/v7QRFHDYQwC1o3Kw6eXpb6De8oc.jpg', '6.167', 'N/A', '21', '6.167', 'movie', 'N/A', 'N/A', 'The Answer Studio', '', NULL, '2025-04-23 03:07:54', '2025-04-23 03:07:54'),
(218, 'tt0420138', 'Lupin the Third: Return of Pycal', '2002', 'N/A', '2002-04-03', '57 min', 'Animation', 'Animation, Action, Comedy, Drama, Crime', 'Mamoru Hamatsu', '', 'Kanichi Kurita, Kiyoshi Kobayashi, Eiko Masuyama, Makio Inoue, Gorō Naya', 'Lupin steals an extraordinary gem from a Mediterranean party, only to be interrupted by Pycal, the trickster \"magician\" who had apparently died fighting Lupin early in his career. Pycal, now armed with real magical abilities, is determined to take revenge.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/zUyLw8LTjH0U8WqeVzGjzfnkptf.jpg', '6.2', 'N/A', '63', '6.2', 'movie', 'N/A', 'N/A', 'TMS Entertainment', 'http://lupin-3rd.net/', NULL, '2025-04-23 03:07:57', '2025-04-23 03:07:57'),
(219, 'tt33615466', 'Nintama Rantaro the Movie: The Dokutake Ninja Team\'s Strongest Strategist', '2024', 'N/A', '2024-12-20', '90 min', 'Animation', 'Animation, Action, Adventure, Drama, Comedy', 'Masaya Fujimori', '', 'Minami Takayama, Mayumi Tanaka, Teiyu Ichiryusai, Toshihiko Seki, Toshimitsu Oda', 'The  movie centers on Rantaro\'s teacher Hansuke Doi losing a battle against Sonnamon and Zatto Konnamon becoming a teacher at Ninjutsu Academy.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/wsUIyiKe5RnYD1fISDYeUVzUbBp.jpg', '6', 'N/A', '1', '6', 'movie', 'N/A', 'N/A', 'Ajiado', 'https://sh-anime.shochiku.co.jp/nintama-movie/', NULL, '2025-04-23 03:07:59', '2025-04-23 03:07:59'),
(220, NULL, 'Gintama on Theater 2D: Baragaki-hen', '2023', 'N/A', '2023-11-10', '88 min', 'Drama', 'Drama, Action, Animation, Comedy', 'Youichi Fujita', '', 'Kazuya Nakai, Susumu Chiba, Kenichi Suzumura, Tetsuharu Ota, Tomokazu Sugita', 'A compilation film of the Thorny Arc, episodes 43–46 in the second season, featuring additional footage. The movie is a part of the \"Gintama 20th Anniversary Project.\"', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/sPErlhxOPAxJd6YpMNgF5KGodQ8.jpg', '8', 'N/A', '1', '8', 'movie', 'N/A', 'N/A', 'Bandai Namco Pictures', '', NULL, '2025-04-23 03:08:02', '2025-04-23 03:08:02'),
(228, 'tt3467906', 'Worst Kind of People', '2013', 'N/A', '2013-09-01', '84 min', 'Drama', 'Drama, Action, Comedy', 'Ezekiel Richter, Jay Warren', 'Ezekiel Richter, Jay Warren', 'Chad Eggen, Doug Chavis, Wade Everett, George Tsakiridis, Scott Wells', 'What happens when four despicable idiots decide to rob small-time payday lenders?', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/6RuX7kXeXMPNgBIUSadP8IcYZa5.jpg', '5', 'N/A', '1', '5', 'movie', 'N/A', 'N/A', 'Seymour Flicks', '', NULL, '2025-04-23 03:09:47', '2025-04-23 03:09:47'),
(236, 'tt11778124', 'Dog Wick', '2017', 'N/A', '2017-02-07', '2 min', 'Comedy', 'Comedy, Action, Drama', 'Clinton Jones, Freddie Wong', 'Clinton Jones', 'Brett Driver, Robert Sisko', 'Tongue-in-cheek parody of John Wick..', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/oIe35CGOTYNWuqeQGQOd0xE2I2M.jpg', '7', 'N/A', '2', '7', 'movie', 'N/A', 'N/A', 'RocketJump', '', NULL, '2025-04-23 03:10:09', '2025-04-23 03:10:09'),
(243, 'tt1686892', 'Sanju Aau Sanjana', '2010', 'N/A', '2010-06-12', '164 min', 'Action', 'Action, Drama, Comedy', 'Ashok Pati', '', 'Babushaan Mohanty, Uttam Mohanty, Mihir Das, Choudhury Jayaprakash Das, Pintu Nanda', 'Parshuram is a man who doesn\'t believe in the concept of love marriage. However, his daughters scorn off his ideology by eloping with the men they love. Will this compel him to change his principles?', '', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/ca3SUV9HI2Ue87GQZeDZOghOXmp.jpg', '6', 'N/A', '1', '6', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-23 03:10:29', '2025-04-23 03:10:29'),
(244, NULL, 'Palakadu', '2022', 'N/A', '2022-03-18', '155 min', 'Drama', 'Drama, Comedy, Action', 'Sampath N', 'Sampath N', 'Aarush B, Pooja H, Prakash R', 'After the death of the CM, Rayudu steps up to take the new position and prevent other corrupt minds from it.', 'తెలుగు', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/oHaUn2Hry13FiMal2Yhe9ggbZai.jpg', '7', 'N/A', '1', '7', 'movie', 'N/A', 'N/A', 'Sri Venkatesh Films', '', NULL, '2025-04-23 03:10:31', '2025-04-23 03:10:31'),
(253, 'tt1825763', 'Etude', '2011', 'N/A', '2011-01-17', '62 min', 'History', 'History, Comedy, Action, Drama', 'Luka Hrgović', 'Luka Hrgović, Anton Svetić', 'Luka Hrgović, Anton Svetić, Miran Šabić, Stipan Tadić, Vibor Kreća', 'A love story of epic proportions, permeated through the six time periods and six different people who all love a woman by the name - Katrina.', 'Hrvatski, Deutsch', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/fkvyhya9E9jslb8UAcvtWzVqU18.jpg', '3', 'N/A', '1', '3', 'movie', 'N/A', 'N/A', 'HUMP Entertainment', '', 'https://www.youtube.com/watch?v=Rsrbnl0fDTY', '2025-04-23 03:10:56', '2025-04-23 03:10:56'),
(258, 'tt1459836', 'Barsha My Darling', '2004', 'N/A', '2004-04-04', '175 min', 'Drama', 'Drama, Action, Comedy', 'V. Prabhakar', '', 'Ankita Banerjee, Anubhav Mohanty, Hara Patnaik, Jairam Samal', 'A young man who falls in love with a woman, leaves town, and returns after 14 years.', '', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/x4EC4bf5axqFMWVLuWmN4qWvLl5.jpg', '6', 'N/A', '1', '6', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-23 03:11:10', '2025-04-23 03:11:10'),
(259, NULL, 'The Return Of Those Who Never Went', '2023', 'N/A', '2023-05-08', '14 min', 'Action', 'Action, Drama, Comedy, Romance, Thriller', 'Guilherme Silva Cotrim, Marcus Vinícius Alves Marques', 'Guilherme Silva Cotrim, Ana Clara Custodio', 'Guilherme Silva Cotrim, Guilherme Silva Cotrim, Ana Clara Custodio, Ana Clara Nogueira, Ana Júlia Azevedo Santos', 'After her biological father dies, Diana runs away from her abusive stepfather and teams up with a maid to rob the house of his abusive boss.', 'English, Português', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/kX8OCXBRyASg1wbycu1INktvJWP.jpg', '8.5', 'N/A', '2', '8.5', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-23 03:11:13', '2025-04-23 03:11:13'),
(261, '', 'Ayutham Seivom', '2008', 'N/A', '2008-06-27', '153 min', 'Drama', 'Drama, Action, Comedy', 'S. B. Ramadoss', 'S. B. Ramadoss', 'Sundar C, Anjali, Nassar, Malavika, Manivannan', '', 'தமிழ்', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/tL3MpiFm5dNR2MvOx5S5UZcohwr.jpg', '5', 'N/A', '1', '5', 'movie', 'N/A', 'N/A', 'Pyramid Saimira', '', NULL, '2025-04-23 03:11:25', '2025-04-23 03:11:25'),
(263, '', 'El Almany', '2012', 'N/A', '2012-06-25', '130 min', 'Comedy', 'Comedy, Thriller, Drama, Action', 'Alaa Elsherif', 'Alaa Elsherif', 'Mohamed Ramadan, Rania Mallah, Ahmad Bedir, Diaa Abdel Khaleq, Aaidah Riyadh', 'A registered felon, known as Al-Almany, lives in the slums and tries to find his way out by any means necessary, including criminal acts and harassment.', 'العربية', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/9OLRxq3e9INgoIrmAJqUwJiZQul.jpg', '6.1', 'N/A', '5', '6.1', 'movie', 'N/A', 'N/A', 'أحمد السرساوي', '', NULL, '2025-04-23 03:11:31', '2025-04-23 03:11:31'),
(268, 'tt1630282', 'Sahi Dhandhe Galat Bande', '2011', 'N/A', '2011-08-19', '120 min', 'Action', 'Action, Comedy, Drama', 'Parvin Dabas', '', 'Anupam Kher, Sharat Saxena, Parvin Dabas, Tina Desai, Yashpal Sharma', 'Rajbir is sentenced to a year in jail for Assault while his friends, Sexy, Ambani, and Doctor, are not charged. After his discharge, he reports to their boss, Fauji, an ex-army officer, who, at one time was a bank security guard, was unsuccessful in looting it, ended up as a gangster, and now wants to be an MLA. Fauji is then hired by the personal assistant, Rawat, of the Chief Minister, Jaya Gulati, to disrupt the non-violent agitation led by Malik against the government\'s Land Acquisition legislation - that empowers it to acquire land at very low compensation from farmers and allow it to powerful and influential industrialists like Aggarwal - who has paid her a huge bribe. Rajbir and his crew find out that the village is their hometown and decide to support the activists. They are turned down as the group does not want their demands tarnished by the involvement of ex-convicts/goons.', 'हिन्दी', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/7DrTNMIKAep8Zc0R1wORuQwqyjU.jpg', '4', 'N/A', '2', '4', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-23 03:11:44', '2025-04-23 03:11:44'),
(269, 'tt2297128', 'A Fly in the Champagne', '2009', 'N/A', '2009-04-09', '40 min', 'Action', 'Action, Adventure, Comedy, Documentary, Drama', '', '', 'Kelly Slater, Andy Irons', 'After a decade of bitter rival status, Kelly Slater and Andy Irons come together to surf off their differences! To get two seemingly mortal enemies to agree to sequester themselves on a tiny island with a half dozen camera men, a Hollywood interviewer capable of conjuring up tears during any interview, and an in-the-know magazine staff waiting with bated breath seemed like a ridiculous notion. The end result was a ten day purge of feelings, emotional baggage, dispelling rumors, talking it out, and a burying of the hatchet once and for all. Oh, and we forgot to mention that the waves were insane! Check out the documentary of two of the best surfers and biggest rivals of our sport battle it out in an epic boat trip in Indonesia.', '', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/hGlzhH6Z7v6H5FVk6NEvT0QjNtF.jpg', '6', 'N/A', '3', '6', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-23 03:11:47', '2025-04-23 03:11:47'),
(270, 'tt30760288', 'Upshot Affairs', '2024', 'N/A', '2024-01-01', '21 min', 'Action', 'Action, Comedy, Drama', 'Owen Clark', '', 'Chris Wray, Torian Brackett, Tom Laflin, Maxadrian Burton, Anver Mahmud', 'Two anthologies following a prison escapee\'s vigilante dream, and the misadventures of two hit-men on their job gone wrong.', '', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/zekpnGIq5rDJnPIq8yc2aRNyrXA.jpg', '8', 'N/A', '2', '8', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-23 03:11:50', '2025-04-23 03:11:50'),
(271, 'tt5573110', 'Yea Toh Two Much Ho Gayaa', '2016', 'N/A', '2016-09-02', '126 min', 'Drama', 'Drama, Action, Comedy', 'Anwer Khan', '', 'Jimmy Shergill, Pooja Chopra, Arbaaz Khan, Bruna Abdullah, Murali Sharma', 'Mann-Mohan lookalike twin brothers living in two different parts of the world, getting trapped in some unwitting situations followed by unknowingly replacing each other only to get into further trouble.', 'हिन्दी', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/5iofK14oEszJaNwO7uXzEiqyv0D.jpg', '5.5', 'N/A', '2', '5.5', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-23 03:11:53', '2025-04-23 03:11:53'),
(274, 'tt6264506', 'Uchathula Shiva', '2016', 'N/A', '2016-09-16', '126 min', 'Drama', 'Drama, Action, Comedy', 'Jaypee', '', 'Karan, Neha Ratnakaran, Aadukalam Naren, Ramesh Khanna, Ilavarasu', 'A happy-go-lucky taxi driver gets unexpectedly entangled in a series of problems when he encounters a girl who is on the run for her life.', 'தமிழ்', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/6N5scRzYPR06NlIPkzatzCgrZmi.jpg', '3', 'N/A', '1', '3', 'movie', 'N/A', 'N/A', 'K Entertainnments', '', 'https://www.youtube.com/watch?v=45A2h_L024s', '2025-04-23 03:12:01', '2025-04-23 03:12:01'),
(276, NULL, 'Mitta Miraasu', '2001', 'N/A', '2001-10-10', '141 min', 'Drama', 'Drama, Comedy, Action', 'Mu Kalanjiyam', '', 'Prabhu, Roja Selvamani, Napoleon, Mumtaj, Vadivelu', 'Chellaiya is at loggerheads with his uncle Masilamani and his two sons for backstabbing his father. Things take a turn when Chellaiya\'s brother and his wife grow closer to their uncle\'s family.', 'தமிழ்', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500', '6', 'N/A', '1', '6', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-23 03:12:07', '2025-04-23 03:12:07'),
(278, 'tt0970961', 'Spartakiad: Local Warming', '2008', 'N/A', '2008-12-12', '90 min', 'Drama', 'Drama, Action, Comedy, Thriller, Romance', 'Viktor Lakisov', 'Vladimir Shchegolkov', 'Vyacheslav Razbegaev, Aleksandr Nosik, Anna Gorshkova, Stanislav Kostetskiy, Galina Petrova', 'A merry New Year\'s comedy about how two opposites met and, contrary to their nature, fell in love with each other.  And it was like this: a non-poor owner of a factory for the production of New Year\'s tinsel was going to the office, and found himself at a sports and athletics meeting, where he met a blond careerist who couldn\'t stand businessmen...', 'Pусский', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/7dqYYlLQ9n11QIGZfQYT4rHmReR.jpg', '2.4', 'N/A', '5', '2.4', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-23 03:12:12', '2025-04-23 03:12:12'),
(280, 'tt13157114', 'Soy de rancho', '2019', 'N/A', '2019-10-11', '101 min', 'Drama', 'Drama, Action, Comedy', 'Alfonso O. Lara', '', 'Alfredo Rios El Komander, Estrella Solís', 'Alfredo is a powerful man living in his ranch. When family business gets in trouble, his father sends him to the capital, where he meets Fabiola, who is drowning in family debt. Under the influence of her mother, Fabiola is forced to seduce Alfredo to get money out of him, but she needs to accept his invitation to the ranch. There, Alfredo discovers Fabiola\'s true intentions and decides to teach her a lesson.', 'Español', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/duHSYYPHfxDdgmOjbKW0XIQaj7O.jpg', '7.3', 'N/A', '43', '7.3', 'movie', 'N/A', 'N/A', 'Peiper Media House', '', NULL, '2025-04-23 03:12:18', '2025-04-23 03:12:18'),
(281, 'tt3334734', 'Masala', '2013', 'N/A', '2013-10-23', '140 min', 'Action', 'Action, Comedy, Drama', 'K. Vijaya Bhaskar', '', 'Venkatesh, Ram Pothineni, Anjali, Shazahn Padamsee, Brahmanandam', 'Masala (English: Mixture of Spices) is a 2013 Telugu film directed by K. Vijaya Bhaskar and jointly produced by Daggubati Suresh Babu and Sravanthi Ravi Kishore. It is a remake of the 2012 Hindi film Bol Bachchan and Venkatesh and Ram Pothineni reprised the roles of Ajay Devgan and Abhishek Bachchan respectively. The film released worldwide on November 14, 2013. Upon release, the film received positive reviews from critics albeit the lead actors and the comedians\' performances were appreciated.', 'తెలుగు', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/wobEZqPr2YJYGHccIA1aMgedJvU.jpg', '4.5', 'N/A', '3', '4.5', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-23 03:12:21', '2025-04-23 03:12:21'),
(282, 'tt5128328', 'Naanum Rowdydhaan', '2015', 'N/A', '2015-10-21', '140 min', 'Action', 'Action, Comedy, Drama, Romance', 'Vignesh Shivan', '', 'Vijay Sethupathi, Nayanthara, RJ Balaji, R. Parthiban, Radikaa Sarathkumar', 'Pandian, the son of a cop and a wannabe rowdy, falls in love with Kadambarai, a hearing-impaired girl, who wants him to take on Killivalavan, a gangster-politician who has murdered her parents.', 'தமிழ்', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/1fWnzmBxZMEJZZATogoMPebazYB.jpg', '6.5', 'N/A', '45', '6.5', 'movie', 'N/A', 'N/A', 'Lyca Productions', '', 'https://www.youtube.com/watch?v=6Fj_fzW_BOo', '2025-04-23 03:12:25', '2025-04-23 03:12:25'),
(283, 'tt0315638', 'El Tigre de Santa Julia', '2002', 'N/A', '2002-09-27', '128 min', 'Comedy', 'Comedy, Drama, Action', 'Alejandro Gamboa', 'Alejandro Gamboa', 'Miguel Rodarte, Irán Castillo, Fernando Luján, Isaura Espinoza, Adalberto Parra', 'An army deserter turned bandit robs from thieves to give the money to the poor. He was famous for being caught by the police \"with his pants down\"', 'Español', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/wV9iDhGabHKrONzVebKjpz9OXqR.jpg', '7', 'N/A', '42', '7', 'movie', 'N/A', 'N/A', 'Videocine', '', NULL, '2025-04-23 03:12:29', '2025-04-23 03:12:29'),
(284, 'tt0227194', 'One 2 Ka 4', '2001', 'N/A', '2001-03-30', '178 min', 'Action', 'Action, Drama, Comedy', 'Shashilal K. Nair', '', 'Shah Rukh Khan, Juhi Chawla Mehta, Jackie Shroff, Nirmal Pandey, Dilip Joshi', 'When a cop\'s partner is killed in the line of duty, he assumed guardianship of his orphaned children while investigating the murder.', 'हिन्दी', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/4sX2hNAeTBrg6CykOHKvbMURGfJ.jpg', '5.6', 'N/A', '53', '5.6', 'movie', 'N/A', 'N/A', 'Glamour Films', '', NULL, '2025-04-23 03:12:32', '2025-04-23 03:12:32'),
(285, 'tt21874230', 'Death Is a Problem for the Living', '2023', 'N/A', '2023-09-22', '98 min', 'Comedy', 'Comedy, Drama, Action, Thriller', 'Teemu Nikki', 'Teemu Nikki', 'Pekka Strang, Jari Virman, Elina Knihtilä, Hannamaija Nikander, Pihla Penttinen', 'The cheapest drivers in the hearse business, gambling addict Risto Kivi and his friend Arto Niska, an 85% brainless man, have found themselves in a situation where everything has gone wrong and a fresh start is needed.', 'English, suomi', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/mbHabCg4PHn94wbE6x89Xd2YmrF.jpg', '6.4', 'N/A', '14', '6.4', 'movie', 'N/A', 'N/A', 'The Culture Business', '', 'https://www.youtube.com/watch?v=cFJkONramY8', '2025-04-23 03:12:35', '2025-04-23 03:12:35'),
(287, 'tt11075264', 'Thallumaala', '2022', 'N/A', '2022-08-12', '146 min', 'Comedy', 'Comedy, Drama, Action', 'Khalid Rahman', 'Muhsin Parari, Ashraf Hamsa', 'Tovino Thomas, Lukman Avaran, Swathi Das Prabhu, Adhri Joe, Austin Dan', 'Wazim is young, carefree and often drawn to fights. But when love blooms with a star vlogger, the impact of his fists could have disastrous effects.', 'العربية, ', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/4Y1tcQqAiUkAbc6SUJgoP73sE5S.jpg', '6.8', 'N/A', '32', '6.8', 'movie', 'N/A', 'N/A', 'Ashiq Usman Productions', '', NULL, '2025-04-23 03:12:40', '2025-04-23 03:12:40'),
(289, 'tt4020624', 'Lingaa', '2014', 'N/A', '2014-12-12', '174 min', 'Action', 'Action, Comedy, Drama', 'K. S. Ravikumar', '', 'Rajinikanth, Anushka Shetty, Sonakshi Sinha, Santhanam, Karunakaran', 'After being turned down by the ruling Britons, the rightful heir to a famous dynasty inspires local villagers to build a dam themselves. A small-time thief reforms after learning about the role played by his grandfather in building a dam.', 'தமிழ்', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/595P2VmfbSOegsfAWK9A5j9MFoG.jpg', '5.1', 'N/A', '59', '5.1', 'movie', 'N/A', 'N/A', 'Rockline Entertainments', '', 'https://www.youtube.com/watch?v=J57G8IRjoWo', '2025-04-23 03:12:46', '2025-04-23 03:12:46'),
(290, 'tt1024856', 'Negative Happy Chain Saw Edge', '2008', 'N/A', '2008-01-19', '109 min', 'Action', 'Action, Comedy, Drama, Fantasy, Horror, Romance', 'Takuji Kitamura', '', 'Hayato Ichihara, Megumi Seki, Haruma Miura, Yōsuke Asari, Itsuji Itao', 'One day, apathetic high school student Yosuke meets a beautiful girl named Eri. Eri does battle every night with an indestructible, chainsaw-wielding maniac, “Chainsaw Man”. As Yosuke and Eri bond, he eventually joins the fight. Features CG effects by the talents behind the “Death Note” series. Based on the best-selling novel by Tatsuhiko Takimoto.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/uejeeUpkvRxQRWBOPTrbQrmZfSp.jpg', '6.3', 'N/A', '10', '6.3', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-23 03:12:48', '2025-04-23 03:12:48'),
(291, 'tt1525886', 'Saru Lock: The Movie', '2010', 'N/A', '2010-02-27', '112 min', 'Action', 'Action, Comedy, Drama, Romance', 'Tetsu Maeda', 'Takashi Hasegawa', 'Hayato Ichihara, Manami Higa, Manami Konishi, Sousuke Takaoka, Sei Ashina', 'Saru is a talented young locksmith who unlocks any kind of lock.  He is, however, a complete fool when it comes to women. One day a girl Mayumi asks him to open a safe full of stolen money. Knowing nothing about it, Saru takes the money briefcase with Mayumi and finds himself with yakuza gangsters and also police in hot pursuit.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/piBvOCrqu1HBoAWQT57Hon9tHvN.jpg', '6.3', 'N/A', '10', '6.3', 'movie', 'N/A', 'N/A', 'Robot Communications', 'http://www.stardustpictures.co.jp/movie/sarulock.html', 'https://www.youtube.com/watch?v=bLpeQL6dFVM', '2025-04-23 03:12:51', '2025-04-23 03:12:51'),
(292, 'tt5640128', 'Misión Estrella', '2017', 'N/A', '2017-06-15', '103 min', 'Action', 'Action, Comedy, Drama', 'Fernando Baez Mella', 'Enrique Mencía, Rocío Priano', 'Javier Grullón, Akari Endo, Vladimir Acevedo, Anthony Alvarez, Hony Estrella', 'A delivery boy from a grocery store gets the dream opportunity of participating in his favorite reality show.', 'Español', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/A7KiAL72poSUeefqrsAs5os2V9k.jpg', '6', 'N/A', '3', '6', 'movie', 'N/A', 'N/A', 'Libélula Films', '', NULL, '2025-04-23 03:12:54', '2025-04-23 03:12:54'),
(293, 'tt2381618', 'Detective in the Bar 2', '2013', 'N/A', '2013-05-11', '119 min', 'Comedy', 'Comedy, Drama, Action', 'Hajime Hashimoto', 'Ryota Kosawa', 'Yo Oizumi, Ryuhei Matsuda, Machiko Ono, Tomorowo Taguchi, Kazuki Namioka', 'A friend of the detective has been is murdered. During the investigation, he comes across a source which tells him that his friend was murdered for involvement with the dark side of the political world. On top of that, a woman approaches the detective with a request.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/hnPCyvWHVkyPZsAokJjoC7Cj074.jpg', '7.7', 'N/A', '10', '7.7', 'movie', 'N/A', 'N/A', 'Toei Company', 'http://www.tantei-bar.com/', NULL, '2025-04-23 03:12:57', '2025-04-23 03:12:57'),
(294, 'tt24226474', 'Jigarthanda DoubleX', '2023', 'N/A', '2023-11-10', '172 min', 'Action', 'Action, Drama, Comedy', 'Karthik Subbaraj', 'Karthik Subbaraj', 'Raghava Lawrence, S. J. Suryah, Naveen Chandra, Nimisha Sajayan, Ilavarasu', 'A notorious gangster is incited to transform into a film hero and opts for a filmmaker and their project descends into a scenario they had never anticipated.', 'தமிழ்', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/rlPTdgLfgsSv8WiQXRZ2AVIDwAi.jpg', '7.5', 'N/A', '42', '7.5', 'movie', 'N/A', 'N/A', 'Stone Bench Creations', '', 'https://www.youtube.com/watch?v=ClpPFQZMzds', '2025-04-23 03:13:00', '2025-04-23 03:13:00'),
(295, 'tt1830890', 'Uthama Puthiran', '2010', 'N/A', '2010-11-05', '179 min', 'Drama', 'Drama, Comedy, Action', 'Mithran Jawahar', '', 'Dhanush, Genelia D\'Souza, Vivek, K. Bhagyaraj, Ashish Vidhyarthi', 'Siva is asked to help a friend in a love marriage. Siva kidnaps Pooja on a mistaken identity from the marriage hall. When Pooja is kidnapped, her uncles and their henchmen follow them.', 'தமிழ்', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/fFqkawVG6vet7y8zazcMu39zgm2.jpg', '6.3', 'N/A', '18', '6.3', 'movie', 'N/A', 'N/A', 'Balaji Studios', '', NULL, '2025-04-23 03:13:03', '2025-04-23 03:13:03'),
(296, 'tt6299228', 'Familyhood', '2016', 'N/A', '2016-06-29', '119 min', 'Drama', 'Drama, Comedy, Action', 'Kim Tae-gon', 'Sin Dong-seon', 'Kim Hye-soo, Don Lee, Kim Hyeon-soo, Kim Yong-geon, Seo Hyun-jin', 'An aging actress is desperate to become a mother. In menopause and too controversial for legal adoption, she decides to illegally adopt from a pregnant teenager while publicly faking pregnancy. The ensuing media circus at first revitalizes her career but then threatens to grow out of control and destroy everything she cares about.', '한국어/조선말', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/rZad8kOKwzOtOwSMQi6EiI4Oxbk.jpg', '6.1', 'N/A', '23', '6.1', 'movie', 'N/A', 'N/A', 'HODU&U Pictures', '', 'https://www.youtube.com/watch?v=GPLclROdozc', '2025-04-23 03:13:06', '2025-04-23 03:13:06'),
(298, 'tt0824406', 'The Prince of Tennis', '2006', 'N/A', '2006-05-13', '111 min', 'Action', 'Action, Comedy, Drama', 'Yūichi Abe', '', 'Kanata Hongo, Yu Shirota, Hiroki Suzuki, Hiroki Aiba, Osamu Adachi', 'Twelve year old tennis prodigy, Ryoma Echizen attends the distinguished school of Seishun Academy Middle School with his eyes set on being on the regulars team of the tennis club, which the school is famous for.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/etJB0MkiBvDHLk8DxpYjqAPll5q.jpg', '6.4', 'N/A', '8', '6.4', 'movie', 'N/A', 'N/A', 'Shueisha', '', 'https://www.youtube.com/watch?v=btV2r8DXz9A', '2025-04-23 03:13:11', '2025-04-23 03:13:11'),
(299, 'tt0446289', 'Pretty Guardian Sailor Moon Special Act: We\'re Getting Married!！', '2004', 'N/A', '2004-11-26', '61 min', 'Action', 'Action, Comedy, Drama, Fantasy, Romance', 'Kenzō Maihara, Ryuta Tasaki', '', 'Miyuu Sawai, Rika Izumi, Ayaka Komatsu, Mew Azama, Keiko Kitagawa', 'A sequel to the series, set four years later, that portrays the wedding of Mamoru and Usagi. Before their nuptials they must do battle with Mio Kuroki who has been resurrected and claims to be the new queen of the Dark Kingdom. She kidnaps Mamoru and Usagi and intends to force Mamoru to marry her. However, the Shitennou are revived and help their master to defeat Mio\'s youma, Sword and Shield. Meanwhile, the Sailor Senshi, minus Sailor Mars who is hospitalized with injuries from battling Mio while in her civilian state, use the Moon Sword provided by Queen Serenity to restore their power, enabling them to transform and face Mio.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/nSpt33QhkeHhGIJlsNXvVd24oXm.jpg', '8.3', 'N/A', '3', '8.3', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-23 03:13:14', '2025-04-23 03:13:14'),
(300, 'tt0339748', 'Vengeance for Sale', '2002', 'N/A', '2002-02-16', '88 min', 'Comedy', 'Comedy, Action, Drama', 'Kihachi Okamoto', 'Kihachi Okamoto', 'Hiroyuki Sanada, Kyoka Suzuki, Takehiro Murata, Tatsuya Nakadai, Shingo Tsurumi', 'In a world where vendettas are officially sanctioned, the people sometimes needed help in carrying out their vengeance. Sanada Hiroyuki stars as Sukeroku the Helper, a ‘cool and rambling yakuza’ that has made a business out of helping victims carry out their revenge. When he returns to his hometown to pay a visit to his mother’s grave he meets a deadly ronin who carries a secret which eventually leads him into a vendetta of his own.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/6UyI7w2vvdxp07VoB4jvxHDCTb6.jpg', '6.4', 'N/A', '5', '6.4', 'movie', 'N/A', 'N/A', 'Fuji Television Network', '', NULL, '2025-04-23 03:13:17', '2025-04-23 03:13:17'),
(301, 'tt7569386', 'Kuppathu Raja', '2019', 'N/A', '2019-04-05', '127 min', 'Action', 'Action, Comedy, Drama', 'Baba Baskar', '', 'G. V. Prakash Kumar, R. Parthiban, Palak Lalwani, Poonam Bajwa, Yogi Babu', 'A story about the relationship between the slum dwellers in Chennai and how certain anti-social elements create unrest in their lives.', 'தமிழ், తెలుగు', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/x7ZTIUpcR3NZAO9JoCRF51wrEK2.jpg', '5', 'N/A', '5', '5', 'movie', 'N/A', 'N/A', 'S FOCUSS', '', NULL, '2025-04-23 03:13:23', '2025-04-23 03:13:23'),
(304, 'tt0298656', 'Haggard', '2003', 'N/A', '2003-06-24', '96 min', 'Action', 'Action, Adventure, Comedy, Drama, Romance', 'Bam Margera', 'Chris Aspite, Brandon DiCamillo, Bam Margera', 'Ryan Dunn, Bam Margera, Jennifer Rivell, Rake Yohn, Ann Marie Esposito', 'A young man begins to suspect that his ex-girlfriend, Glauren, has been having a secret affair with Hellboy, so he enlists his friends to help him discover the truth.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/bFcEv1ndHlWlXUG5uaYusibteIn.jpg', '5.8', 'N/A', '36', '5.8', 'movie', 'N/A', 'N/A', 'Adio Entertainment', '', 'https://www.youtube.com/watch?v=x7dq1DHroBM', '2025-04-23 03:13:32', '2025-04-23 03:13:32'),
(305, 'tt1228931', 'Kuruvi', '2008', 'N/A', '2008-05-03', '150 min', 'Action', 'Action, Comedy, Drama, Romance', 'Dharani', '', 'Vijay, Trisha Krishnan, Suman Talwar, Manivannan, Ashish Vidhyarthi', 'A son sets out to look for the man responsible for his father\'s disappearance, which is connected to a stolen diamond. Eventually, he steals the villain\'s diamond and also runs away with his sister.', 'தமிழ்', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/lR0BpNEuT2IRjCRrcGCRjiV9uQo.jpg', '4.434', 'N/A', '38', '4.434', 'movie', 'N/A', 'N/A', 'Red Giant Movies', '', 'https://www.youtube.com/watch?v=Fj3b-JtsaFk', '2025-04-23 03:13:35', '2025-04-23 03:13:35'),
(306, 'tt1308165', 'The Taqwacores', '2010', 'N/A', '2010-01-24', '83 min', 'Action', 'Action, Comedy, Drama, Music', 'Eyad Zahra', '', 'Noureen DeWulf, Jim Dickson, Volkan Eryaman, Denise George, Bobby Naderi', 'Yusef, a first-generation Pakistani engineering student, moves off-campus with a group of Muslim punks in Buffalo, New York. His new \"un-orthodox\" housemates soon introduce him to Taqwacore: a hardcore, Muslim punk-rock scene that only exists out west. As the seasons change, Taqwacore influences the house more and more. The living room becomes a mosque during the day, while it continues to host punk parties at night. Ultimately, Yusef is influenced by Taqwacore too, as he begins to challenge his own faith and ideologies. \'The Taqwacores\' deals with the complexities of being young and Muslim in modern-day America.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/affsZYvNFwXpKPpYlcnUPdQwStQ.jpg', '4.9', 'N/A', '7', '4.9', 'movie', 'N/A', 'N/A', 'Rumanni Filmworks', '', 'https://www.youtube.com/watch?v=P1kDYlbQgOw', '2025-04-23 03:13:38', '2025-04-23 03:13:38'),
(307, 'tt0933008', 'Firmin', '2007', 'N/A', '2007-02-14', '97 min', 'Action', 'Action, Comedy, Drama', 'Dominique Deruddere', '', 'Chris van den Durpel, Jan Decleir, Annick Christiaens, Said Assissi, Catherine Kools', 'Na bijna dertig jaar keert Germaine, Firmins grote liefde, plots terug naar haar geboortestad. Firmin is dolgelukkig en vastbesloten Germaine\'s hart te heroveren, maar Germaine wijst zijn avances af. En dan zoekt Mohammed Boutrous, een jonge en getalenteerde bokser, Firmin op. Hij wil dat Firmin hem traint. Firmin accepteert, in de hoop zo zijn eer én de liefde van zijn leven terug te winnen...', 'Nederlands', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/w1tr5EZ63HRx07Usnq2R4FQbUG9.jpg', '5.286', 'N/A', '7', '5.286', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-23 03:13:41', '2025-04-23 03:13:41'),
(308, 'tt0420978', 'Turning Green', '2005', 'N/A', '2005-06-11', '85 min', 'Drama', 'Drama, Action, Comedy', 'Michael Aimette, John G. Hofmann', 'Michael Aimette, John G. Hofmann', 'Timothy Hutton, Alessandro Nivola, Colm Meaney, Donal Gallery, Killian Morgan', 'Set in late 1970s Ireland, it tells the story of 16-year-old James Powers, an American who finds himself lost after his mother dies and he is forced to live with his three Irish aunts. Displaced and depressed, he longs for a way to make it back to America. One lucky weekend in London, James discovers pornography and, desperate for cash, he decides to sell them back in Ireland. His success spreads wildly. After finding a possible way home, he must decide where home really is, and finds that one\'s place in the world is all a state of mind.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/3toxnWlIvCD0dmOGKUjWoiA1xJ9.jpg', '5.444', 'N/A', '9', '5.444', 'movie', 'N/A', 'N/A', 'Curbside Pictures LLC', '', NULL, '2025-04-23 03:13:45', '2025-04-23 03:13:45'),
(309, 'tt0954967', 'Rendu', '2006', 'N/A', '2006-11-24', '153 min', 'Drama', 'Drama, Action, Comedy', 'Sundar C', '', 'R. Madhavan, Anushka Shetty, Reema Sen, Vadivelu, K. Bhagyaraj', 'Sakhti moves to Chennai in search of a job but lands himself in trouble when a CBI officer chases him for a series of murder committed by his lookalike, Kannan.', 'தமிழ்', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/wrUxmVT9y4TMwrefUA4dsy5yTep.jpg', '3.667', 'N/A', '3', '3.667', 'movie', 'N/A', 'N/A', 'Avni Cinemax', '', NULL, '2025-04-23 03:13:48', '2025-04-23 03:13:48'),
(310, 'tt11900398', 'Ashiap Man', '2022', 'N/A', '2022-11-17', '102 min', 'Action', 'Action, Comedy, Drama, Adventure, Science Fiction', 'Atta Halilintar', 'Cassandra Massardi', 'Atta Halilintar, Aurelie Hermansyah, Nasya Marcella, Gritte Agatha, Yudha Keling', 'Since childhood, Zulkarnaen has been obsessed with heroes who are always told by his father, Mr. Ibrahim. Aisyah is the only person who always supports Zul to become a knight to defend their village. One day Zul meets a mysterious girl named Kiara, who amazes Zul. But after Zul failed to save his father, Zul was discouraged. Can Zul as Ashap Man be a hero? And who will Zul, Aisyah or Kiara choose?', 'Bahasa indonesia', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/65oyFx9TWo7qGCKLZcTvPYmOq0e.jpg', '2.7', 'N/A', '6', '2.7', 'movie', 'N/A', 'N/A', 'Starvision Plus', '', 'https://www.youtube.com/watch?v=p6PeCCT74Lo', '2025-04-23 03:13:52', '2025-04-23 03:13:52'),
(311, 'tt0887966', 'Under New Management', '2009', 'N/A', '2009-01-01', '87 min', 'Drama', 'Drama, Action, Comedy, Thriller, Crime, Romance', 'Joe Otting', 'Denis Hamill', 'Chris Diamantopoulos, Kelly Overton, Richard Portnow, Christian Stolte, Tony Ray Rossi', 'Sparks and bullets fly when a Wall Street yuppie must steer a Brooklyn mob crew legit before a beautiful FBI agent can build RICO indictments against them.', '', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/ijjU9zYo9giICzkZq1elEjixJsS.jpg', '4.7', 'N/A', '3', '4.7', 'movie', 'N/A', 'N/A', 'N/A', '', 'https://www.youtube.com/watch?v=vETrVRzgqPY', '2025-04-23 03:13:56', '2025-04-23 03:13:56'),
(312, 'tt1024703', 'Akihabara@DEEP', '2006', 'N/A', '2006-09-02', '119 min', 'Action', 'Action, Drama, Comedy', 'Takashi Minamoto', '', 'Hiroki Narimiya, Yu Yamada, Shugo Oshinari, Haruma Miura, Shinobu Terajima', 'Set in Tokyo\'s otaku mecca Akihabara, \"Akihabara@DEEP\" tells the story of five otaku who drop out of society and end up founding their own successful IT venture called Crook. But Nakagomi, president of an influential electronics company called Digital Capital, will do anything to get his hands on Crook.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/7ySn21gaFKejhX6z0RODWi3tt1E.jpg', '5.5', 'N/A', '11', '5.5', 'movie', 'N/A', 'N/A', 'Akihabara @ DEEP Partners', '', 'https://www.youtube.com/watch?v=lAz3qqkpDoE', '2025-04-23 03:13:59', '2025-04-23 03:13:59'),
(313, 'tt1135774', 'Big Bang', '2007', 'N/A', '2007-03-14', '118 min', 'Action', 'Action, Comedy, Drama', 'Park Jung-woo', 'Park Jung-woo', 'Kam Woo-sung, Kim Soo-ro, Moon Jeong-hee, Kang Seong-jin, Jang Hang-seon', 'An otherwise model citizen\'s petty crime quickly escalates into felony when he runs away from the police station, dragging a career criminal with him.', '한국어/조선말', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/1zlMw0xbYWlQSuf4XobXiNkY2qZ.jpg', '6.6', 'N/A', '14', '6.6', 'movie', 'N/A', 'N/A', 'Sio Film', '', NULL, '2025-04-23 03:14:03', '2025-04-23 03:14:03'),
(314, 'tt1773109', 'Yamla Pagla Deewana', '2011', 'N/A', '2011-01-14', '160 min', 'Music', 'Music, Action, Comedy, Drama, Romance', 'Samir Karnik', '', 'Dharmendra, Sunny Deol, Bobby Deol, Kulraj Randhawa, Anupam Kher', 'Dharmendra and Bobby play a crooked father-son pair based in Varanasi. Sunny plays a Canada based upright man who gets to know after two decades that he has a father and brother in Varanasi. The film is about Sunny\'s journey to his past.', 'हिन्दी', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/1Po2YSBz2vloFxjYbs3CNO7I1vf.jpg', '5.4', 'N/A', '37', '5.4', 'movie', 'N/A', 'N/A', 'NH Studioz', '', 'https://www.youtube.com/watch?v=ImJvBQWkaOU', '2025-04-23 03:14:06', '2025-04-23 03:14:06'),
(315, 'tt0315775', 'Anne B. Real', '2003', 'N/A', '2003-01-01', '91 min', 'Action', 'Action, Comedy, Drama', 'Lisa France', '', 'Carlos Leon, Janice Richardson, Julia Mora, Omas Diaz, David Zayas', 'Anne B. Real is the coming of age story of a young female rapper, who finds her inspiration by reading the Diary of Anne Frank.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/s3uzBvmAvuA8SeeiUOvcEM89WFS.jpg', '3.8', 'N/A', '16', '3.8', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-23 03:14:10', '2025-04-23 03:14:10'),
(317, 'tt5004422', 'The Samurai in Autumn', '2016', 'N/A', '2016-10-01', '117 min', 'Action', 'Action, Comedy, Drama', 'Danilo Bećković', 'Dimitrije Vojnov', 'Petar Strugar, Hristina Popović, Nikola Kojo, Sergej Trifunović, Katarina Žutić', 'Vladica lost the only thing that mattered to him - an amateur karate championship. Now he\'s back in his home town looking for a job, love and redemption.', 'Srpski', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/mWzbh1wCr59JSpT25e1mcnOYn0r.jpg', '6.9', 'N/A', '7', '6.9', 'movie', 'N/A', 'N/A', 'Cineplexx', 'http://www.jesensamuraja.com', 'https://www.youtube.com/watch?v=7OjKB2aIjnk', '2025-04-23 03:14:19', '2025-04-23 03:14:19');
INSERT INTO `movies` (`id`, `imdb_id`, `title`, `year`, `rated`, `released`, `runtime`, `prominent_genre`, `genre`, `director`, `writer`, `actors`, `plot`, `language`, `country`, `awards`, `poster`, `ratings`, `metascore`, `imdb_votes`, `imdb_rating`, `type`, `dvd`, `box_office`, `production`, `website`, `trailer`, `created_at`, `updated_at`) VALUES
(318, NULL, 'TAXI BIED', '2019', 'N/A', '2019-02-20', '100 min', 'Comedy', 'Comedy, Action, Drama', 'Moncef Malzi', 'Moncef Malzi', 'Mohamed Khiari, Mouhcine Malzi, Sahar Seddiki, Anas El Baz, Hassan Foulan', 'When a group of people takes a white taxi to go to Casablanca, they get in an accident that changes the course of their trip as the taxi, along with its passengers, gets held hostage by a drug dealer.', '', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/eOc7q3Vj48ECvQ1TvMlOEoMyWS6.jpg', '5', 'N/A', '1', '5', 'movie', 'N/A', 'N/A', 'Louzin Film Industry', 'https://www.ccm.ma/ar/fiche_film.php?id=751', 'https://www.youtube.com/watch?v=f6aCZfwHNQ8', '2025-04-23 03:14:23', '2025-04-23 03:14:23'),
(319, 'tt7525884', 'The Bastard and the Beautiful World', '2018', 'N/A', '2018-04-06', '111 min', 'Action', 'Action, Comedy, Fantasy, Romance, Music, Drama', 'Hikari Ota, Sion Sono, Yuichi Kodama, Kenji Yamauchi', '', 'Tadanobu Asano, Shinnosuke Mitsushima, Fumika Baba, Goro Inagaki, Sena Nakajima', 'The Bastard and the Beautiful World is an omnibus film consisting of four episodes. Fujiko is running as fast as she can, being chased after by a creepy masked man called Mad Dog. They meet a talented pianist on the way. A mysterious relationship develops between Utagui, a little girl who eats songs to live and an artist who can\'t sing anymore. A married couple sets off on a journey to find the right arm of their dead son. As they finally reach a beach in Okinawa, they find? Bastards come together on a night dancefloor for a show.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/tWxmzXCoXQTQGdxT92P9xbAS5F2.jpg', '4.2', 'N/A', '8', '4.2', 'movie', 'N/A', 'N/A', 'Atarashii Chizu', '', 'https://www.youtube.com/watch?v=lnZkri5PvBI', '2025-04-23 03:14:26', '2025-04-23 03:14:26'),
(320, 'tt0441263', 'The White Dragon', '2004', 'N/A', '2004-10-28', '93 min', 'Action', 'Action, Adventure, Comedy, Drama, Fantasy, Romance', 'Wilson Yip', 'Wilson Yip, Law Yiu-Fai', 'Cecilia Cheung, Francis Ng Chun-Yu, Avi K. Garg, Liu Guancheng, Andy On Chi-Kit', 'In this swordfighting comedy, a young noblewoman falls in love with a prince of the Imperial House. By accident, she acquires the martial arts skills of the White Dragon. New in her power, she learns that there are definite advantages in performing \"good deeds\" as the Little White Dragon.', '普通话', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/u3QYkUOtOpRvQo3UDVrHyINV58L.jpg', '5.2', 'N/A', '22', '5.2', 'movie', 'N/A', 'N/A', 'China Film Co-Production Corp.', '', 'https://www.youtube.com/watch?v=e3k8Qqn6epQ', '2025-04-23 03:14:30', '2025-04-23 03:14:30'),
(321, 'tt0381971', 'Curious George', '2006', 'N/A', '2006-02-10', '87 min', 'Adventure', 'Adventure, Animation, Comedy, Family', 'Matthew O\'Callaghan', '', 'Will Ferrell, Drew Barrymore, David Cross, Eugene Levy, Joan Plowright', 'When The Man in the Yellow Hat befriends Curious George in the jungle, they set off on a non-stop, fun-filled journey through the wonders of the big city toward the warmth of true friendship.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/aDhpo5lqDK0zEGEENdGdABY3Xzq.jpg', '6.4', 'N/A', '513', '6.4', 'movie', 'N/A', 'N/A', 'Universal Pictures', '', 'https://www.youtube.com/watch?v=CUjd98rZCVM', '2025-04-23 03:15:14', '2025-04-23 03:15:14'),
(322, 'tt11589858', 'My Hero Academia: All Might Rising', '2019', 'N/A', '2019-02-13', '3 min', 'Animation', 'Animation, Action', 'Kenji Nagasaki', '', 'Kenta Miyake, Mie Sonozaki, Masamichi Kitada', '3rd My Hero Academia OVA. A short special about All Might included with the Blu-ray/DVD release of My Hero Academia: Two Heroes.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/vmRfBDkI5gH7mBUAsmVnWFLz3pm.jpg', '6.2', 'N/A', '33', '6.2', 'movie', 'N/A', 'N/A', 'BONES', '', NULL, '2025-04-23 03:15:17', '2025-04-23 03:15:17'),
(323, 'tt0409848', 'Crayon Shin-chan: Action Mask vs. Leotard Devil', '1993', 'N/A', '1993-07-24', '93 min', 'Animation', 'Animation, Comedy', 'Mitsuru Hongo', 'Ryo Motohira', 'Akiko Yajima, Miki Narahashi, Keiji Fujiwara, Chafurin, Chie Sato', 'Everyone\'s favorite TV superhero Action Mask shows up in Kasukabe, and he\'s trying to get something from Shin-chan -- but what could it be?', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/bLqbZSY1uZUFtZBM0dvx6YHLiJJ.jpg', '7.132', 'N/A', '53', '7.132', 'movie', 'N/A', 'N/A', 'TV Asahi', '', NULL, '2025-04-23 03:15:20', '2025-04-23 03:15:20'),
(324, 'tt0348121', 'Steamboy', '2004', 'N/A', '2004-07-17', '126 min', 'Animation', 'Animation, Fantasy, Science Fiction', 'Katsuhiro Otomo', '', 'Keiko Aizawa, Aiko Hibi, Manami Konishi, Anne Suzuki, Sanae Kobayashi', 'After receiving a package from his grandfather, Ray, a young inventor who lives in England during the mid-19th century, finds himself caught in the middle of a deadly conflict related to a revolutionary advance in steam power.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/5ZAq0hTiJTiQir5RtpiN8CkkzSZ.jpg', '6.877', 'N/A', '446', '6.877', 'movie', 'N/A', 'N/A', 'Bandai Visual', 'https://www.sonypictures.com/movies/steamboy', 'https://www.youtube.com/watch?v=rQpbBwA0r14', '2025-04-23 03:15:22', '2025-04-23 03:15:22'),
(326, 'tt2980736', 'Dragon Ball: Episode of Bardock', '2011', 'N/A', '2011-12-17', '20 min', 'Action', 'Action, Animation, Science Fiction', 'Yoshihiro Ueda', '', 'Masako Nozawa, Ryusei Nakao, Houko Kuwashima, Masashi Ebara, Keiji Hirai', 'A spin-off scenario taking place after the events of the TV special Dragon Ball Z: Bardock - The Father of Goku, in which Bardock survives the destruction of Planet Vegeta and is sent into the past, combating Frieza\'s ancestor Chilled and turning into a Super Saiyan.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/i5uAIJH94OnPhilGCdWbAiSGewa.jpg', '6.928', 'N/A', '389', '6.928', 'movie', 'N/A', 'N/A', 'Toei Animation', '', NULL, '2025-04-23 03:15:28', '2025-04-23 03:15:28'),
(327, 'tt5714216', 'Black Butler: Book of Murder', '2014', 'N/A', '2014-10-25', '116 min', 'Mystery', 'Mystery, Animation, Adventure, Action', 'Noriyuki Abe', 'Yana Toboso', 'Daisuke Ono, Maaya Sakamoto, Ryohei Kimura, Shintaro Asanuma, Junichi Suwabe', 'At the Queen’s request, Ciel and the demon butler Sebastian host an extravagant dinner party for the who’s who of the London underground. But an evening that begins with the promise of unmatched elegance quickly spirals into mayhem when their most distinguished guest is found murdered in his room. Now, trapped in the Phantomhive Manor by a dark and stormy night, Ciel and Sebastian must work together with their high-class guests, including the legendary author Sir Arthur Conan Doyle, to find the murderer in their midst before the blame falls on the host and his somewhat suspicious staff.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/7N8os3UNezyfyY8FowkLbSzHDqW.jpg', '8.1', 'N/A', '58', '8.1', 'movie', 'N/A', 'N/A', 'A-1 Pictures', '', NULL, '2025-04-23 03:15:31', '2025-04-23 03:15:31'),
(328, 'tt6645614', 'Trolls Holiday', '2017', 'N/A', '2017-11-01', '26 min', 'Adventure', 'Adventure, Animation, Family, Fantasy', 'Joel Crawford', 'Josh Bycel, Jonathan Fener', 'Anna Kendrick, Justin Timberlake, Zooey Deschanel, Christopher Mintz-Plasse, James Corden', 'When the eternally optimistic Poppy, queen of the Trolls, learns that the Bergens no longer have any holidays on their calendar, she enlists the help of Branch and the rest of the gang on a delightfully quirky mission to fix something that the Bergens don\'t think is broken.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/lJV03Etqdv9mJSixgIVn7dstoNc.jpg', '6.7', 'N/A', '489', '6.7', 'movie', 'N/A', 'N/A', 'NBC', '', 'https://www.youtube.com/watch?v=PMZBhO9JuUM', '2025-04-23 03:15:34', '2025-04-23 03:15:34'),
(329, 'tt6335734', 'Night Is Short, Walk On Girl', '2017', 'N/A', '2017-04-07', '93 min', 'Comedy', 'Comedy, Romance, Animation, Fantasy', 'Masaaki Yuasa', '', 'Gen Hoshino, Kana Hanazawa, Ami Koshimizu, Aoi Yuki, Hiroshi Kamiya', 'As a group of university students go out for a night on the town, a sophomore known only as \"The Girl with Black Hair\" experiences a series of surreal encounters with the local nightlife – all the while unaware of the romantic longings of \"Senpai\", a senior student who has been creating increasingly fantastic and contrived reasons to run into her in an effort to win her heart.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/7kmsC5N0m9aNSN2K4TSt65aseLU.jpg', '7.484', 'N/A', '223', '7.484', 'movie', 'N/A', 'N/A', 'Science SARU', 'https://www.fujicreative.co.jp/Portals/0/special/anime/night/', 'https://www.youtube.com/watch?v=x4IROrwsR-Q', '2025-04-23 03:15:37', '2025-04-23 03:15:37'),
(330, 'tt8565186', 'Re:Zero - Starting Life in Another World Memory Snow', '2018', 'N/A', '2018-10-06', '60 min', 'Animation', 'Animation, Adventure, Fantasy', 'Tatsuya Koyanagi, Masaharu Watanabe', '', 'Yusuke Kobayashi, Rie Takahashi, Inori Minase, Yumi Uchiyama, Rie Murakawa', 'Subaru and friends finally get a moment of peace, and Subaru goes on a certain secret mission that he must not let anyone find out about! However, even though Subaru is wearing a disguise, Petra and other children of the village immediately figure out who he is. Now that his mission was exposed within five seconds of it starting, what will happen with Subaru\'s \"date course\" with Emilia?', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/y7XwmyE5ue9hjk65fEWpO2hGU2B.jpg', '7.2', 'N/A', '279', '7.2', 'movie', 'N/A', 'N/A', 'White Fox', 'http://re-zero-anime.jp/', 'https://www.youtube.com/watch?v=Vg40gSVVI2M', '2025-04-23 03:15:39', '2025-04-23 03:15:39'),
(331, 'tt6580380', 'The Irregular at Magic High School: The Girl Who Summons the Stars', '2017', 'N/A', '2017-06-17', '90 min', 'Science Fiction', 'Science Fiction, Action, Animation, Fantasy', 'Risako Yoshida', '', 'Yuichi Nakamura, Saori Hayami, Yumi Uchiyama, Takuma Terashima, Satomi Sato', 'In the story, the seasons have changed and it will soon be the second spring. Tatsuya and Miyuki have finished their first year at First Magic High School and are on their spring break. The two go to their villa on the Ogasawara Island archipelago. After only a small moment of peace a lone young woman named Kokoa appears before them. She has abandoned the Naval base and she tells Tatsuya her one wish.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/iUttStQFPGp8rCXn7JYfC5IIlQF.jpg', '6.3', 'N/A', '73', '6.3', 'movie', 'N/A', 'N/A', '8bit', 'https://movie.mahouka.jp/', 'https://www.youtube.com/watch?v=UC0cnDhB7MQ', '2025-04-23 03:15:42', '2025-04-23 03:15:42'),
(332, 'tt6047974', 'Lupin the Third: Goemon\'s Blood Spray', '2017', 'N/A', '2017-02-04', '54 min', 'Animation', 'Animation, Action, Crime, Drama', 'Takeshi Koike', '', 'Kanichi Kurita, Kiyoshi Kobayashi, Miyuki Sawashiro, Daisuke Namikawa, Koichi Yamadera', 'A yakuza boss hires Goemon Ishikawa, a modern day samurai, to protect him aboard his cruise ship casino. Everything goes sideways when the famous thief, Lupin the Third, tries to rob the vessel. Lupin\'s being hunted by a powerful and mysterious man: the so called “Ghost of Bermuda.” With Goemon\'s employer dead in the ensuing chaos, his honor is at stake, and the only way to preserve it is with blood. But this opponent is like no other, and to make things right, Goemon may need to sharpen not only his sword, but himself as well!', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/AeF2oitbvWfsuyz2FUs9Ohlqx6N.jpg', '7.8', 'N/A', '162', '7.8', 'movie', 'N/A', 'N/A', 'Telecom Animation Film', 'https://www.lupin-3rd.net/goemon-ishikawa/', NULL, '2025-04-23 03:15:45', '2025-04-23 03:15:45'),
(333, 'tt20192230', 'Green Lantern: Beware My Power', '2022', 'N/A', '2022-05-19', '87 min', 'Animation', 'Animation, Action, Science Fiction, Fantasy', 'Jeff Wamester', 'Ernie Altbacker, John Semper Jr.', 'Aldis Hodge, Jimmi Simpson, Ike Amadi, Brian Bloom, Jamie Gray Hyder', 'Recently discharged Marine sniper John Stewart is at a crossroads in his life, one which is only complicated by receiving an extraterrestrial ring which grants him the powers of the Green Lantern of Earth. Unfortunately, the ring doesn\'t come with instructions - but it does come with baggage, like a horde of interplanetary killers bent on eliminating every Green Lantern in the universe. Now, with the aid of the light-hearted Green Arrow, Adam Strange and Hawkgirl, this reluctant soldier must journey into the heart of a galactic Rann/Thanagar war and somehow succeed where all other Green Lanterns have failed.', 'Español, English, Português', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/fSSvyX9rrdsDyY3oWLxCCyy34qZ.jpg', '6.727', 'N/A', '227', '6.727', 'movie', 'N/A', 'N/A', 'DC Entertainment', '', 'https://www.youtube.com/watch?v=bjD3r8wPQQA', '2025-04-23 03:15:48', '2025-04-23 03:15:48'),
(334, 'tt5084196', 'Kizumonogatari Part 2: Nekketsu', '2016', 'N/A', '2016-08-19', '68 min', 'Animation', 'Animation, Fantasy, Mystery', 'Tatsuya Oishi', '', 'Hiroshi Kamiya, Yui Horie, Maaya Sakamoto, Takahiro Sakurai, Masashi Ebara', 'Koyomi Araragi was turned into a vampire by the legendary vampire, Kiss-shot Acerola-orion Heart-under-blade, and he needs to revive the weakened vampire back to her complete form to return to being human again. The only way for Koyomi to achieve his goal is to fight the three vampire hunters – Dramaturgy, Episode and Guillotinecutter.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/fv9AALP1dofQUvKAkxnkz105MOv.jpg', '8.1', 'N/A', '202', '8.1', 'movie', 'N/A', 'N/A', 'SHAFT', 'http://kizumonogatari-usa.com/', 'https://www.youtube.com/watch?v=nOiEjQy-J7U', '2025-04-23 03:15:51', '2025-04-23 03:15:51'),
(336, 'tt5979874', 'Godzilla: Planet of the Monsters', '2017', 'N/A', '2017-11-17', '89 min', 'Animation', 'Animation, Action, Science Fiction', 'Hiroyuki Seshita, Kobun Shizuno', '', 'Mamoru Miyano, Takahiro Sakurai, Kana Hanazawa, Tomokazu Sugita, Yuki Kaji', 'A desperate group of refugees attempts to recolonize Earth 20,000 years after Godzilla took over. But one young man wants revenge above all else.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/hAuZ7g6TqDLv5fOqXIPgYRguOkm.jpg', '6.38', 'N/A', '509', '6.38', 'movie', 'N/A', 'N/A', 'Polygon Pictures', 'https://www.netflix.com/title/80180373', NULL, '2025-04-23 03:15:57', '2025-04-23 03:15:57'),
(337, 'tt28283972', 'La Leyenda de los Chaneques', '2023', 'N/A', '2023-07-14', '89 min', 'Animation', 'Animation, Comedy, Family, Horror', 'Marvick Núñez', 'David Israel Hernández', 'Benny Emmanuel, Emilio Treviño, Jorge Rafael, Mayté Cordero, Annie Rojas', 'Five years after giving up his powers and separating from his friends, Leo San Juan has started a new life trying to focus on his family and their bakery, staying away from danger and adventures. However, Leo knows that his plans are rarely fulfilled and this time is no exception: while traveling with Nando to Veracruz, things start to get weird, and from the depths of the Tuxtlas jungle, an ancient curse has returned and only Leo can face it.', 'Español', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/4f9ghI3utknpeBZSAzNuIKKATOA.jpg', '8.366', 'N/A', '235', '8.366', 'movie', 'N/A', 'N/A', 'Ánima Estudios', '', NULL, '2025-04-23 03:16:00', '2025-04-23 03:16:00'),
(338, '', 'Kabaneri of the Iron Fortress: Life That Burns', '2017', 'N/A', '2017-01-07', '107 min', 'Animation', 'Animation, Drama, Action, Science Fiction', 'Tetsuro Araki', '', 'Tasuku Hatanaka, Sayaka Senbongi, Maaya Uchida, Toshiki Masuda, Kanae Oki', 'In the midst of an industrial revolution, the people of Hinomoto fight hordes of undead creatures, known as Kabane, using powerful armored trains. (Compilation film of the second half of the original TV series.)', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/oE9sh6BS1nQGcLFvih9VlxSdJDW.jpg', '7.6', 'N/A', '25', '7.6', 'movie', 'N/A', 'N/A', 'N/A', 'http://kabaneri.com', NULL, '2025-04-23 03:16:03', '2025-04-23 03:16:03'),
(339, 'tt7167658', 'The Death of Superman', '2018', 'N/A', '2018-07-24', '81 min', 'Science Fiction', 'Science Fiction, Animation, Action, Drama, Fantasy', 'Jake Castorena, Sam Liu', '', 'Jerry O\'Connell, Rebecca Romijn, Rainn Wilson, Rosario Dawson, Nathan Fillion', 'When a hulking monster arrives on Earth and begins a mindless rampage, the Justice League is quickly called in to stop it. But it soon becomes apparent that only Superman can stand against the monstrosity.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/y0uxSHaSFmt6XaBJgjkeLqe7aM.jpg', '7.412', 'N/A', '767', '7.412', 'movie', 'N/A', 'N/A', 'DC Entertainment', 'https://www.dccomics.com/movies/the-death-of-superman', 'https://www.youtube.com/watch?v=J5aMJ1qMgA8', '2025-04-23 03:16:06', '2025-04-23 03:16:06'),
(340, 'tt5814534', 'Spies in Disguise', '2019', 'N/A', '2019-12-04', '102 min', 'Animation', 'Animation, Action, Adventure, Comedy, Family', 'Nick Bruno, Troy Quane', '', 'Will Smith, Tom Holland, Ben Mendelsohn, Rashida Jones, Karen Gillan', 'Super spy Lance Sterling and scientist Walter Beckett are almost exact opposites. Lance is smooth, suave and debonair. Walter is… not. But what Walter lacks in social skills he makes up for in smarts and invention, creating the awesome gadgets Lance uses on his epic missions. But when events take an unexpected turn, Walter and Lance suddenly have to rely on each other in a whole new way.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/e7rWcrnuNej3JeVjqmRu0jVeRa4.jpg', '7.585', 'N/A', '2825', '7.585', 'movie', 'N/A', 'N/A', 'Chernin Entertainment', 'https://family.foxmovies.com/movies/spies-in-disguise', 'https://www.youtube.com/watch?v=9eY2W7uUkDE', '2025-04-23 03:16:10', '2025-04-23 03:16:10'),
(342, '238', 'The Godfather', '1972', 'N/A', '1972-03-14', '175 min', 'Drama', 'Drama, Crime', 'Francis Ford Coppola', '', 'Marlon Brando, Al Pacino, James Caan, Robert Duvall, Richard S. Castellano', 'Spanning the years 1945 to 1955, a chronicle of the fictional Italian-American Corleone crime family. When organized crime family patriarch, Vito Corleone barely survives an attempt on his life, his youngest son, Michael steps in to take care of the would-be killers, launching a campaign of bloody revenge.', 'English, Italiano, Latin', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/3bhkrj58Vtu7enYsRolD1fZdja1.jpg', '8.687', 'N/A', '21371', '8.687', 'movie', 'N/A', 'N/A', 'Paramount Pictures', 'http://www.thegodfather.com/', 'https://www.youtube.com/watch?v=Ew9ngL1GZvs', '2025-04-26 08:11:18', '2025-04-26 08:11:18'),
(343, '240', 'The Godfather Part II', '1974', 'N/A', '1974-12-20', '202 min', 'Drama', 'Drama, Crime', 'Francis Ford Coppola', '', 'Al Pacino, Robert Duvall, Diane Keaton, Robert De Niro, John Cazale', 'In the continuing saga of the Corleone crime family, a young Vito Corleone grows up in Sicily and in 1910s New York. In the 1950s, Michael Corleone attempts to expand the family business into Las Vegas, Hollywood and Cuba.', 'English, Italiano, Latin, Español', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/hek3koDUyRQk7FIhPXsa6mT2Zc3.jpg', '8.571', 'N/A', '12913', '8.571', 'movie', 'N/A', 'N/A', 'Paramount Pictures', '', 'https://www.youtube.com/watch?v=7pfqivkYUlE', '2025-04-26 08:11:39', '2025-04-26 08:11:39'),
(344, '424', 'Schindler\'s List', '1993', 'N/A', '1993-12-15', '195 min', 'Drama', 'Drama, History, War', 'Steven Spielberg', '', 'Liam Neeson, Ben Kingsley, Ralph Fiennes, Caroline Goodall, Jonathan Sagall', 'The true story of how businessman Oskar Schindler saved over a thousand Jewish lives from the Nazis while they worked as slaves in his factory during World War II.', 'Deutsch, Polski, עִבְרִית, English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/sF1U4EUQS8YHUYjNl3pMGNIQyr0.jpg', '8.564', 'N/A', '16384', '8.564', 'movie', 'N/A', 'N/A', 'Amblin Entertainment', 'http://www.schindlerslist.com/', 'https://www.youtube.com/watch?v=v0RB-3sWbBA', '2025-04-26 08:11:52', '2025-04-26 08:11:52'),
(345, '389', '12 Angry Men', '1957', 'N/A', '1957-04-10', '97 min', 'Drama', 'Drama', 'Sidney Lumet', '', 'Martin Balsam, John Fiedler, Lee J. Cobb, E.G. Marshall, Jack Klugman', 'The defense and the prosecution have rested and the jury is filing into the jury room to decide if a young Spanish-American is guilty or innocent of murdering his father. What begins as an open and shut case soon becomes a mini-drama of each of the jurors\' prejudices and preconceptions about the trial, the accused, and each other.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/ow3wq89wM8qd5X7hWKxiRfsFf9C.jpg', '8.548', 'N/A', '9093', '8.548', 'movie', 'N/A', 'N/A', 'United Artists', '', 'https://www.youtube.com/watch?v=TEN-2uTi2c0', '2025-04-26 08:12:05', '2025-04-26 08:12:05'),
(346, '129', 'Spirited Away', '2001', 'N/A', '2001-07-20', '125 min', 'Animation', 'Animation, Family, Fantasy', 'Hayao Miyazaki', 'Hayao Miyazaki', 'Rumi Hiiragi, Miyu Irino, Mari Natsuki, Takashi Naito, Yasuko Sawaguchi', 'A young girl, Chihiro, becomes trapped in a strange new world of spirits. When her parents undergo a mysterious transformation, she must call upon the courage she never knew she had to free her family.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/39wmItIWsg5sZMyRUHLkWBcuVCM.jpg', '8.536', 'N/A', '17075', '8.536', 'movie', 'N/A', 'N/A', 'Studio Ghibli', 'http://movies.disney.com/spirited-away', 'https://www.youtube.com/watch?v=GAp2_0JJskk', '2025-04-26 08:12:22', '2025-04-26 08:12:22'),
(347, '155', 'The Dark Knight', '2008', 'N/A', '2008-07-16', '152 min', 'Drama', 'Drama, Action, Crime, Thriller', 'Christopher Nolan', '', 'Christian Bale, Heath Ledger, Aaron Eckhart, Michael Caine, Maggie Gyllenhaal', 'Batman raises the stakes in his war on crime. With the help of Lt. Jim Gordon and District Attorney Harvey Dent, Batman sets out to dismantle the remaining criminal organizations that plague the streets. The partnership proves to be effective, but they soon find themselves prey to a reign of chaos unleashed by a rising criminal mastermind known to the terrified citizens of Gotham as the Joker.', 'English, 普通话', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg', '8.5', 'N/A', '33758', '8.5', 'movie', 'N/A', 'N/A', 'Warner Bros. Pictures', 'https://www.warnerbros.com/movies/dark-knight/', 'https://www.youtube.com/watch?v=_PZpmTj1Q8Q', '2025-04-26 08:12:33', '2025-04-26 08:12:33'),
(349, '372058', 'Your Name.', '2016', 'N/A', '2016-08-26', '106 min', 'Animation', 'Animation, Romance, Drama', 'Makoto Shinkai', '', 'Ryunosuke Kamiki, Mone Kamishiraishi, Ryo Narita, Aoi Yuki, Nobunaga Shimazaki', 'High schoolers Mitsuha and Taki are complete strangers living separate lives. But one night, they suddenly switch places. Mitsuha wakes up in Taki’s body, and he in hers. This bizarre occurrence continues to happen randomly, and the two must adjust their lives around each other.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/8GJsy7w7frGquw1cy9jasOGNNI1.jpg', '8.485', 'N/A', '11729', '8.485', 'movie', 'N/A', 'N/A', 'CoMix Wave Films', 'https://www.funimationfilms.com/movie/yourname/', 'https://www.youtube.com/watch?v=o4-URMnBOPU', '2025-04-26 08:13:04', '2025-04-26 08:13:04'),
(350, NULL, 'Tsubasa and Hotaru', '2014', 'N/A', '2014-03-16', '14 min', 'Animation', 'Animation, Romance', 'Chiaki Kon', '', 'Kanae Itou, Yoshitsugu Matsuoka, Takahiro Sakurai, Yoshimasa Hosoya, Satomi Sato', 'Tsubasa to Hotaru follows 15-year-old Tsubasa Sonokawa, a young student—and renowned stalker? After one very romantic gesture by a popular upperclassman, she falls head over heels for who she believes to be her one true love. Unfortunately, love can be deceiving, as her feelings are soon proven to be one-sided; the upperclassman directly tells her that she’s annoying and that she needs to stop bothering him. How\'s that for some tough love?', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/5555bZ3u4SjKabX7ZkhORzBbOH3.jpg', '6', 'N/A', '2', '6', 'movie', 'N/A', 'N/A', 'J.C.STAFF', 'http://ribon.shueisha.co.jp/ohasta/', NULL, '2025-04-26 08:16:58', '2025-04-26 08:16:58'),
(352, NULL, 'Sex Pistols', '2010', 'N/A', '2010-03-26', '67 min', 'Comedy', 'Comedy, Drama, Fantasy, Romance, Animation', '', '', 'Hiro Shimono, Tomokazu Sugita, Wataru Hatano, Yoshihisa Kawahara, Jin Domon', 'The premise of the story is that 30% of humans are not descended from apes but from other animals (these people are called \"Zoomans\"), and they can interbreed with humans, and with other male Zoomans by the use of a symbiote. Norio, an ordinary high school student discovers his Zoomanity and deals with the advances of many male Zoomans who want him to have their babies.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/93YiY1Epw3mLDOf9rpjQxsuxeHW.jpg', '7', 'N/A', '1', '7', 'movie', 'N/A', 'N/A', 'Frontier Works', '', NULL, '2025-04-26 08:17:05', '2025-04-26 08:17:05'),
(353, 'tt2090578', 'Night of the Living Carrots', '2011', 'N/A', '2011-10-13', '13 min', 'Animation', 'Animation, Comedy, Family', 'Robert Porter', 'Robert Porter, Spencer Filichia', 'Seth Rogen, Kiefer Sutherland, David Kaye, Julie White, Jeffrey Tambor', 'After a mutant peculiar pumpkin blows up on the Murphy’s carrot lawn, zombie green beans begin fighting the immediate place, and it’s up to the Creatures to preserve the evening again.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/xncFlpkcWyK5aKmPrvmoJJ7YrTw.jpg', '5.8', 'N/A', '82', '5.8', 'movie', 'N/A', 'N/A', 'DreamWorks Animation', '', 'https://www.youtube.com/watch?v=cM31dTACSpw', '2025-04-26 08:17:09', '2025-04-26 08:17:09'),
(354, 'tt1648133', 'xxxHolic: Rō', '2010', 'N/A', '2010-04-23', '45 min', 'Animation', 'Animation', '', '', 'Jun Fukuyama, Sayaka Ohara, Kazuya Nakai, Rina Hidaka, Hisayo Mochizuki', 'It has been several years after the events of Shunmuki and Watanuki has become the new proprietor of Yūko\'s shop following her death. Domeki has taken a position at a university to study folklore and Kohane has become a student at the same university studying under Domeki. Due to Domeki\'s position, a series of events have occurred that requires Watanuki\'s services. The episode outlines the process by which Watanuki fulfills the request while presenting changes in many of the characters in the series. The ending theme is \"Kaza Nagi\" (風なぎ?) by Shikao Suga.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/2NgbjljesNUFO1Z8CVN2LuWfBfn.jpg', '7.2', 'N/A', '11', '7.2', 'movie', 'N/A', 'N/A', 'Production I.G', 'http://gentei.kodansha.co.jp/content/tsubaholi/index.html', NULL, '2025-04-26 08:17:13', '2025-04-26 08:17:13'),
(355, 'tt7014378', 'The Summit of the Gods', '2021', 'N/A', '2021-09-22', '95 min', 'Animation', 'Animation, Adventure, Mystery', 'Patrick Imbert', 'Magali Pouzol', 'Éric Herson-Macarel, Damien Boisseau, Elisabeth Ventura, Lazare Herson-Macarel, Kylian Rehlinger', 'A photojournalist\'s obsessive quest for the truth about the first expedition to Mt. Everest leads him to search for an esteemed climber who went missing.', 'Français', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/iowz7MwaTWMYlfLUE6GeM0m3Hze.jpg', '7.775', 'N/A', '366', '7.775', 'movie', 'N/A', 'N/A', 'Julianne Films', 'https://www.netflix.com/title/81439550', 'https://www.youtube.com/watch?v=AwDVv6pDBx8', '2025-04-26 08:17:17', '2025-04-26 08:17:17'),
(356, 'tt32919749', 'The Night Before Christmas in Wonderland', '2024', 'N/A', '2024-11-15', '80 min', 'Animation', 'Animation, Adventure, Fantasy, Family', 'Peter Baynton', '', 'Emilia Clarke, Gerard Butler, Simone Ashley, Asim Chaudhry, Mawaan Rizwan', 'It’s St Nick’s turn for an adventure down the rabbit hole. There he meets the Mad Hatter, recast as a high-fashion, reindeer-loving tea party host; the White Rabbit, an endearingly scatty and forgetful character; the Queen of Hearts, a Scrooge-esque tinsel-hater, her antagonistic sidekick, the Cheshire Cat and Alice herself, whose kindness helps St. Nick save Christmas.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/spJJCe4rntGxu9YXDEw2r5hz5oq.jpg', '5.7', 'N/A', '7', '5.7', 'movie', 'N/A', 'N/A', 'Lupus Films', '', 'https://www.youtube.com/watch?v=DQID8mU-NHo', '2025-04-26 08:17:20', '2025-04-26 08:17:20'),
(357, 'tt6114460', 'Robot on the Road', '2015', 'N/A', '2015-10-02', '10 min', 'Science Fiction', 'Science Fiction, Animation, Comedy', 'Hiroyuki Okiura', '', 'Megumi Hayashibara, Koichi Yamadera', 'A perverted robot hitchhikes cross-country with an attractive woman in hopes of photographing her naked.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/kRddjuaKatdVSjMalihgYHOdRhB.jpg', '6.8', 'N/A', '36', '6.8', 'movie', 'N/A', 'N/A', 'khara', '', NULL, '2025-04-26 08:17:24', '2025-04-26 08:17:24'),
(358, 'tt6163032', 'Naruto x UT', '2011', 'N/A', '2011-01-01', '6 min', 'Animation', 'Animation', 'Toshiyuki Tsuru', '', '', 'Naruto x UT is the eighth Naruto OVA. Approximately 200,000 copies of this OVA were distributed by Uniqlo to promote a line of Naruto-themed shirts designed by Masashi Kishimoto in conjunction with Studio Pierrot. It shows the aftermath between a fight between Naruto and Sasuke and shows clips of their times together and the story so far.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/5ds86rcR01tHvgsNimlQoIFFlqB.jpg', '7.458', 'N/A', '71', '7.458', 'movie', 'N/A', 'N/A', 'Pierrot', '', NULL, '2025-04-26 08:17:28', '2025-04-26 08:17:28'),
(359, 'tt10431332', 'Las Leyendas: El Origen', '2021', 'N/A', '2021-02-15', '90 min', 'Animation', 'Animation, Comedy, Fantasy, Adventure, Family, Horror', 'Ricardo Arnaiz', '', 'Paola Ramones, Emiliano Ugarte, Liliana Barba Meinecke, Daniela Ibáñez, Alex Casas', 'When a human baby crosses the Eternal Mirror, the portal between the living and the death opens its path to the beings from the underworld.', 'Español', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/fR49hZdFJ6ZtRS23JW79VYmZgI7.jpg', '8.251', 'N/A', '257', '8.251', 'movie', 'N/A', 'N/A', 'Ánima Estudios', '', NULL, '2025-04-26 08:17:32', '2025-04-26 08:17:32'),
(360, 'tt1904910', 'Half-Broken Music Box', '2010', 'N/A', '2010-09-11', '30 min', 'Animation', 'Animation, Drama', 'Keiichiro Kawaguchi', '', 'Tetsuya Kakihara, Masumi Asano, Yuka Iguchi, Eri Nakao, Shintaro Asanuma', 'In 2039, helper androids are widespread as general purpose electronics. Keiichirou lost his family in a traffic accident and retired from his band. One day, he finds an old model android in a garbage dump. He takes her home and names her \"Flower\".', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/P9yVCbpoQTycJpTRvC22iZNzZm.jpg', '5.2', 'N/A', '7', '5.2', 'movie', 'N/A', 'N/A', 'Electromagnetic Wave', 'http://flowerorgel.net', NULL, '2025-04-26 08:17:35', '2025-04-26 08:17:35'),
(361, 'tt7869818', 'My Little Pony: Equestria Girls - Forgotten Friendship', '2018', 'N/A', '2018-02-17', '44 min', 'Animation', 'Animation, Family, Fantasy', 'Ishi Rudell', 'Nick Confalone', 'Rebecca Shoichet, Ashleigh Ball, Andrea Libman, Tabitha St. Germain, Tara Strong', 'The story follows Sunset Shimmer, who (using her powers) finds out that her friends\' memories of her have been mysteriously erased, resulting in them getting amnesia. Determined to set things straight, she\'ll need Princess Twilight\'s help from Equestria in order to find out the source of what caused her friends\' memory loss.', 'English, Polski', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/dY7pdaPfbTnJnfnZBjRFprgRuUn.jpg', '7.75', 'N/A', '78', '7.75', 'movie', 'N/A', 'N/A', 'DHX Media', '', NULL, '2025-04-26 08:17:39', '2025-04-26 08:17:39'),
(363, 'tt19359634', 'Boukyaku Battery', '2020', 'N/A', '2020-10-11', '20 min', 'Animation', 'Animation, Comedy', 'Parako Shinohara', '', 'Yoshimasa Hosoya, Mamoru Miyano, Jun Fukuyama, Yoshitsugu Matsuoka, Tatsuhisa Suzuki', 'The story follows a group of baseball players who after having quit playing baseball are reunited by fate after enrolling in the same high school. At the time the school did not have a baseball team, so the group who have previously faced off against each other throughout the years form a team and start playing once again, reviving their passion for the sport.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/rPDKTLc0SkEAgKuMChm5Zjw7fed.jpg', '7', 'N/A', '2', '7', 'movie', 'N/A', 'N/A', 'MAPPA', '', NULL, '2025-04-26 08:17:47', '2025-04-26 08:17:47'),
(364, NULL, 'Toku: Touken Ranbu: Hanamaru  ~Setsugetsuka~ Yuki no Maki', '2022', 'N/A', '2022-05-20', '73 min', 'Animation', 'Animation', 'Takashi Naoya', '', 'Toshiki Masuda, Mitsuhiro Ichiki, Kento Hama, Tomoaki Maeno, Kengo Takanashi', 'Part one of Toku: Touken Ranbu: Hanamaru ~Setsugetsuka~', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/8Oliwzur1mpOuWm8nbqomDD8V0R.jpg', '6', 'N/A', '1', '6', 'movie', 'N/A', 'N/A', 'Doga Kobo', 'https://toku.touken-hanamaru.jp/', NULL, '2025-04-26 08:17:51', '2025-04-26 08:17:51'),
(365, 'tt11242718', 'The Last Victim', '2022', 'N/A', '2022-05-13', '103 min', 'Crime', 'Crime, Thriller, Western, Mystery, Action', 'Naveen A. Chathapuram', '', 'Ali Larter, Ron Perlman, Ralph Ineson, Tahmoh Penikett, Kyle Schmid', 'Set in the American Southwest, Sheriff Hickey tries to solve the worst case he has seen in his small town, likely caused by a violent local gang led by a fearsome criminal.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/lkMotc2mM4VuJmMPWUkZ8niEFbP.jpg', '5.2', 'N/A', '26', '5.2', 'movie', 'N/A', 'N/A', 'Decal', '', 'https://www.youtube.com/watch?v=QT-Yx1_m0vY', '2025-04-26 08:19:22', '2025-04-26 08:19:22'),
(366, 'tt1860318', 'Phone Call to the Bar', '2011', 'N/A', '2011-09-10', '125 min', 'Action', 'Action, Drama, Crime', 'Hajime Hashimoto', '', 'Yo Oizumi, Ryuhei Matsuda, Koyuki, Toshiyuki Nishida, Satomi Achiwa', 'In the Susukino red light district of Sapporo, a private detective (Yo Oizumi) drinks alcohol with his driver Takada (Ryuhei Matsuda) in his favourite bar. There he receives a phone call from a woman who identifies herself as Kyoko Kondo. The woman asks the detective to complete a simple task. The detective, having an excellent sense for danger, thinks the work is easy and accepts the case. The next day he begins the investigation.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/3oJEavlNKf2CKL803vnYyr5xkQY.jpg', '7.2', 'N/A', '16', '7.2', 'movie', 'N/A', 'N/A', 'Asahi Broadcasting Corporation', '', NULL, '2025-04-26 08:19:25', '2025-04-26 08:19:25'),
(368, 'tt10833378', 'Beyond the Neon', '2022', 'N/A', '2022-10-14', '87 min', 'Thriller', 'Thriller, Crime', 'Larry A. McLean', 'Woodrow Wilson Hancock III, Marisa Dzintars', 'Joseph Saladino, Cynthia Lucero, Gila Goodman, Marisa Dzintars, Seth Hancock', 'Based on true accounts, a Las Vegas escort is recognized by her sister in a viral social experiment video. Looking to reunite the sisters, and secretly motivated to capture the reunion on camera, Joey Salads and his apprehensive crew are thrown into the dangerous and corrupt world of escorting, documenting every step of their desperate effort to rescue the woman from human sex trafficking in Las Vegas.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/mVwPd5dsh1UWMvofayzDQez4DXw.jpg', '4.5', 'N/A', '3', '4.5', 'movie', 'N/A', 'N/A', 'Magnum Opus Pictures', 'https://beyondtheneon.us/', 'https://www.youtube.com/watch?v=v9bl4nziPuU', '2025-04-26 08:19:33', '2025-04-26 08:19:33'),
(369, 'tt3187378', 'The Asian Connection', '2016', 'N/A', '2016-05-13', '91 min', 'Action', 'Action, Crime', 'Daniel Zirilli', 'D. Glase Lomond', 'Steven Seagal, Pim Bubear, John Edward Lee, Byron Gibson, Michael Jai White', 'Two American expatriates, Jack and Sam, unwittingly steal a drug lord\'s money when they rob a series of banks in Southeast Asia and become the target of the gang\'s vengeance.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/238oPc2NTSyecouDULg3WPHhabk.jpg', '3.9', 'N/A', '74', '3.9', 'movie', 'N/A', 'N/A', 'Kaos Entertainment', 'http://www.momentumpictures.net/asian-connection', 'https://www.youtube.com/watch?v=zORSf7xJ3LQ', '2025-04-26 08:19:36', '2025-04-26 08:19:36'),
(370, 'tt1753967', 'Shame the Devil', '2013', 'N/A', '2013-12-02', '95 min', 'Thriller', 'Thriller, Crime, Mystery', 'Paul Tanter', 'Paul Tanter', 'Simon Phillips, Juliette Bennett, Kellie Shirley, Charlotte Lewis, Elana A. Mugdan', 'A London detective tracking a serial killer finds the killers \"truth or die\" methods take him to New York to solve the case.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/j1oxM6jUHL66e3QPHzqyLcTvanq.jpg', '3.125', 'N/A', '12', '3.125', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-26 08:19:40', '2025-04-26 08:19:40'),
(371, 'tt9679608', 'Mystery 101', '2019', 'N/A', '2019-01-27', '84 min', 'Crime', 'Crime, Mystery, TV Movie', 'Blair Hayes', 'Lee Goldberg, Robin Bernheim Burger, John Christian Plummer', 'Jill Wagner, Kristoffer Polaha, Robin Thomas, Preston Vanderslice, Andy Thompson', 'When a college student is found dead, English professor Amy uses her crime fiction expertise to unravel the case faster than detective Travis, who ends up working with Amy to catch the killer.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/uC8yqYQsylFEqB2OGDIGmspBw2i.jpg', '7.4', 'N/A', '42', '7.4', 'movie', 'N/A', 'N/A', 'Hallmark Media', 'https://www.hallmarkmoviesandmysteries.com/mystery-101', NULL, '2025-04-26 08:19:44', '2025-04-26 08:19:44'),
(372, 'tt6439792', 'Locked In', '2021', 'N/A', '2021-05-07', '90 min', 'Mystery', 'Mystery, Thriller, Crime, Drama', 'Carlos V. Gutierrez', 'Carlos V. Gutierrez', 'Mena Suvari, Jeff Fahey, Manny Perez, Costas Mandylor, Bruno Bichir', 'A single mother must protect her daughter and herself during a heist gone wrong at a high-tech storage facility.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/34lLv6C7Pq6ypBSEPRqWceIW8oA.jpg', '6.338', 'N/A', '40', '6.338', 'movie', 'N/A', 'N/A', 'Premiere Entertainment Group', 'https://lockedinfilm.com/', 'https://www.youtube.com/watch?v=oHOf_9eYylk', '2025-04-26 08:19:48', '2025-04-26 08:19:48'),
(373, 'tt1620719', 'Dabangg', '2010', 'N/A', '2010-09-10', '130 min', 'Action', 'Action, Comedy, Crime', 'Abhinav Kashyap', '', 'Salman Khan, Sonakshi Sinha, Arbaaz Khan, Sonu Sood, Vinod Khanna', 'A troubled relationship with his younger half-brother and stepfather compels Chulbul Pandey to become a corrupt but fearless cop whose life changes when he locks horns with a corrupt political leader.', 'हिन्दी', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/bPI0NEAaVicmpmzWcWUHNRaYSAf.jpg', '5.855', 'N/A', '166', '5.855', 'movie', 'N/A', 'N/A', 'Arbaaz Khan Productions', '', 'https://www.youtube.com/watch?v=BLV4t3VIBh8', '2025-04-26 08:19:52', '2025-04-26 08:19:52'),
(374, 'tt8746310', 'Death on the Tyne', '2018', 'N/A', '2018-12-15', '90 min', 'Comedy', 'Comedy, Crime, Drama', 'Ed Bye', 'Jason Cook', 'Johnny Vegas, Sian Gibson, Sheila Reid, James Fleet, Felicity Montagu', 'Draper\'s Tours are taking Mildred and her care home friends on an overnight ferry trip from North Shields to Amsterdam, where things will quickly turn turbulent as the passengers and crew begin to get bumped off one-by-one. Throughout it all, Terry is still desperate to pop the question to Gemma, even if the circumstances are less than romantic.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/lFrTIOVFWlXrEzBApAHMz4zz0JV.jpg', '6.4', 'N/A', '10', '6.4', 'movie', 'N/A', 'N/A', 'Shiny Button Productions', '', 'https://www.youtube.com/watch?v=vJjbAI32woE', '2025-04-26 08:19:55', '2025-04-26 08:19:55'),
(375, 'tt1431191', 'Wrong Side of Town', '2010', 'N/A', '2010-02-23', '88 min', 'Action', 'Action, Crime, Drama, Thriller', 'David DeFalco', 'David DeFalco', 'Rob Szatkowski, Dave Bautista, Lara Grice, Randal Reeder, Ja Rule', 'Ex-Navy Seal Bobby Kalinowski lives a quiet, peaceful life as a landscape architect in an LA suburb with his wife Dawn and 16 year old daughter Brianna. Tonight they are invited out for an evening on the town by new neighbors clay and Elise Freeman to a happening club downtown. Little did they know that this would be the start of a life or death ordeal for the group.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/kqkL6OH8lCp5w4ggxMraZGOjswd.jpg', '5.362', 'N/A', '76', '5.362', 'movie', 'N/A', 'N/A', 'Films In Motion', '', 'https://www.youtube.com/watch?v=2vkDYCxMydk', '2025-04-26 08:19:59', '2025-04-26 08:19:59'),
(376, 'tt7492998', 'I Am Elizabeth Smart', '2017', 'N/A', '2017-11-18', '85 min', 'Drama', 'Drama, Crime', 'Sarah Walker', '', 'Alana Boden, Skeet Ulrich, Deirdre Lovejoy, George Newbern, Anne Openshaw', 'The story of Elizabeth Smart\'s kidnapping and captivity, as told from her perspective.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/z6TvxU1gC2TBUpXigKRKhuy3x1p.jpg', '7.1', 'N/A', '45', '7.1', 'movie', 'N/A', 'N/A', 'Asylum Entertainment', 'http://www.mylifetime.com/movies/i-am-elizabeth-smart', 'https://www.youtube.com/watch?v=Kc7rSJSaPA0', '2025-04-26 08:20:03', '2025-04-26 08:20:03'),
(377, 'tt8305372', 'Chronicle Mysteries: Recovered', '2019', 'N/A', '2019-02-17', '85 min', 'Mystery', 'Mystery, Crime, TV Movie', 'Jason Bourque', 'Melissa Salmons', 'Alison Sweeney, Benjamin Ayres, Dave Collette, Olivia Steele-Falconer, Rebecca Staab', 'Alex McPherson returns to the small town in Pennsylvania where she spent her summers as a girl to record the next episode of her true crime podcast, about the disappearance of a childhood friend 20 years prior. However, after teaming up with the local newspaper editor, who reluctantly agrees to help her retrace the girl’s last steps, Alex not only uncovers the shocking truth behind the girl’s disappearance, but also a decades-old murder and its cover-up.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/hUeovGYuCTTlZLnu2TgEDqkvduS.jpg', '6.9', 'N/A', '32', '6.9', 'movie', 'N/A', 'N/A', 'Lighthouse Pictures', 'https://www.hallmarkmoviesandmysteries.com/chronicle-mysteries-recovered', NULL, '2025-04-26 08:20:06', '2025-04-26 08:20:06'),
(378, 'tt12825632', 'Miss Willoughby and the Haunted Bookshop', '2022', 'N/A', '2022-03-06', '95 min', 'Mystery', 'Mystery, Crime', 'Brad Watson', 'Chad Law, Kate Wood, Josh Ridgway', 'Nathalie Cox, Kelsey Grammer, Caroline Quentin, Steven Elder, Tara Fitzgerald', 'Miss Willoughby is an educator and keen adventurer, an heiress to a family fortune who, along with her ex-forces butler, Robert, and cheeky but reliable Jack Russell, Bentley, gets pulled into mystery and adventure surrounding a haunted antique bookshop.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/bKozWiIzy5J3C3cTmBOgA6m8EEb.jpg', '4.8', 'N/A', '16', '4.8', 'movie', 'N/A', 'N/A', 'Highfield Grange Studios', 'https://msrmedia.co.uk/miss-willoughby/', 'https://www.youtube.com/watch?v=LPMChCY8UVs', '2025-04-26 08:20:10', '2025-04-26 08:20:10'),
(379, 'tt2224167', 'The Deal', '2012', 'N/A', '2012-05-14', '115 min', 'Action', 'Action, Crime, Drama', 'Sandra Nashaat', 'Wael Abdullah', 'Ahmed Al Saqqa, Ahmed Ezz, Salah Abdallah, Mohamed Farag, Zeina', 'Police officer Hamza requests his transfer to the Anti-Narcotics Administration, following the killing of his brother by Suleiman Al-Muslimi. He monitors his brother Salem, the big drug dealer, who smuggled Suleiman and fabricated a charge for Hamza\'s wife.', 'العربية', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/iCJQR6pxlR6FWhredNTp60AHeLe.jpg', '6.855', 'N/A', '31', '6.855', 'movie', 'N/A', 'N/A', 'N/A', '', 'https://www.youtube.com/watch?v=HWbGg8cAgGE', '2025-04-26 08:20:14', '2025-04-26 08:20:14'),
(380, 'tt13429362', 'In the Earth', '2021', 'N/A', '2021-04-16', '107 min', 'Horror', 'Horror, Science Fiction, Thriller', 'Ben Wheatley', '', 'Joel Fry, Ellora Torchia, Hayley Squires, Reece Shearsmith, John Hollingworth', 'As a deadly virus ravages the world, Dr. Martin Lowery embarks on a mission to reach test site ATU327A, a research hub deep in the Arboreal Forest. The arduous journey, guided by park scout Alma, is set back by a nighttime attack that leaves the two bruised and shoeless. When they run into Zach, a man living off the grid, they gratefully accept his help. Zach’s intentions aren’t exactly what they seem, however, and a path out of the forest and into safety quickly fades as the line between myth and science blurs.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/a2e9GLb14xX1DFv80nsioci5Zld.jpg', '5.688', 'N/A', '365', '5.688', 'movie', 'N/A', 'N/A', 'Rook Films', 'https://neonrated.com/films/in-the-earth', 'https://www.youtube.com/watch?v=3Lqkfo7IymU', '2025-04-26 08:22:13', '2025-04-26 08:22:13'),
(381, 'tt11905962', 'Sputnik', '2020', 'N/A', '2020-07-24', '113 min', 'Science Fiction', 'Science Fiction, Drama, Horror', 'Egor Abramenko', '', 'Oksana Akinshina, Fyodor Bondarchuk, Pyotr Fyodorov, Anton Vasilyev, Aleksey Demidov', 'At the height of the Cold War, a Soviet spacecraft crash lands after a mission gone awry, leaving the commander as its only survivor. After a renowned Russian psychologist is brought in to evaluate the commander’s mental state, it becomes clear that something dangerous may have come back to Earth with him…', 'Pусский', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/eAUzmhP54bE1vPXaY7FbuZREJlR.jpg', '6.5', 'N/A', '882', '6.5', 'movie', 'N/A', 'N/A', 'Vodorod Film Company', 'https://www.hypepro.tv/filmtv/video/sputnik1', 'https://www.youtube.com/watch?v=Qh-oOnZ2Di0', '2025-04-26 08:22:17', '2025-04-26 08:22:17'),
(382, 'tt1589487', 'Meteor Storm', '2010', 'N/A', '2010-01-30', '90 min', 'Science Fiction', 'Science Fiction, Adventure, TV Movie', 'Tibor Takács', 'Peter Mohan, Rafael Jordan', 'Michael Trucco, Kari Matchett, Brett Dier, Eric Johnson, Kevin McNulty', 'San Francisco becomes a target for waves of destructive meteors after a rogue comet orbits around the earth... For astronomer, Michelle Young, what was meant to be a once-in-a-lifetime celestial event, soon turns into her worst nightmare as thousands of meteors break the surface of the atmosphere and bombard the city of San Francisco.', 'English, हिन्दी', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/aVzlVwal128Q3mtGOBOC9W2XYcH.jpg', '4.9', 'N/A', '63', '4.9', 'movie', 'N/A', 'N/A', 'IFC Films', 'http://www.syfy.com/movies/originals/index.php?pageid=123', NULL, '2025-04-26 08:22:20', '2025-04-26 08:22:20'),
(383, 'tt32632087', 'Bakuage Sentai Boonboomger GekijoBOON! Promise The Circuit', '2024', 'N/A', '2024-07-26', '31 min', 'Action', 'Action, Science Fiction', 'Shojiro Nakazawa', 'Atsuhiro Tomioka', 'Haruhi Iuchi, Yuki Hayama, Miu Suzuki, Ryu Saito, Satoru Soma', 'The Boonboomger collaborates with popular YouTuber HIKAKIN on a shoot at a racing circuit that Taiya purchased. But when Princess Nicola Keydoor of planet Trickle who escaped from her home planet to Earth suddenly appeared, the Boonboomgers are now involved in a major incident that shakes the peace of planet Earth! This is Boonboomger\'s biggest mission yet!', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/uZPu1Mp30ykl31CTrsMV19LrdB1.jpg', '8', 'N/A', '3', '8', 'movie', 'N/A', 'N/A', 'Toei Company', '', NULL, '2025-04-26 08:22:23', '2025-04-26 08:22:23'),
(384, 'tt2580382', 'The Survivalist', '2015', 'N/A', '2015-04-15', '104 min', 'Drama', 'Drama, Science Fiction, Thriller', 'Stephen Fingleton', 'Stephen Fingleton', 'Martin McCann, Mia Goth, Olwen Fouéré, Douglas Russell, Andrew Simpson', 'In a time of starvation, a survivalist lives off a small plot of land hidden deep in forest. When two women seeking food and shelter discover his farm, he finds his existence threatened.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/hd491WgKPxeQus2LnvFbYmyUFmt.jpg', '6.224', 'N/A', '337', '6.224', 'movie', 'N/A', 'N/A', 'BFI', '', 'https://www.youtube.com/watch?v=aH66dngiW0Y', '2025-04-26 08:22:26', '2025-04-26 08:22:26'),
(385, 'tt0468988', 'Category 7: The End of the World', '2005', 'N/A', '2005-11-06', '172 min', 'Action', 'Action, Thriller, Adventure, Science Fiction, TV Movie', 'Dick Lowry', 'Christian Ford, Roger Soffer, Matt Dorff, James LaRosa', 'Gina Gershon, Cameron Daddo, Shannen Doherty, Randy Quaid, Robert Wagner', 'It\'s tornadoes, hurricanes, electrical storms, and mass destruction as the effects of global warming brew into a super storm that threatens to rend the earth with an unprecedented power. Beautiful scientist Faith Clavell, storm chaser Tommy Tornado, and Judith Carr, the head of FEMA, can stop the inevitable from happening-if they have the courage to venture into the roiling blackness of the storm itself.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/693K3kRSscqdv48ML0BT4rFFByv.jpg', '6.113', 'N/A', '75', '6.113', 'movie', 'N/A', 'N/A', 'Luisa Filmproduktion', '', 'https://www.youtube.com/watch?v=KXx-2UslIvs', '2025-04-26 08:22:30', '2025-04-26 08:22:30'),
(386, 'tt6990734', 'Rakka', '2017', 'N/A', '2017-06-14', '22 min', 'Action', 'Action, Science Fiction, Horror', 'Neill Blomkamp', 'Neill Blomkamp, Thomas Sweterlitsch', 'Sigourney Weaver, Eugene Khumbanyiwa, Robert Hobbs, Carly Pope, Brandon Auret', 'A story of broken humanity following the invasion of a technologically superior alien species. Bleak, harrowing, and unrelenting, the humans must find enough courage to go on fighting.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/4wVeP9BHsQul7CRgdrfiUt1Rds1.jpg', '7.053', 'N/A', '314', '7.053', 'movie', 'N/A', 'N/A', 'Oats Studios', 'http://www.oatsstudios.com', NULL, '2025-04-26 08:22:33', '2025-04-26 08:22:33');
INSERT INTO `movies` (`id`, `imdb_id`, `title`, `year`, `rated`, `released`, `runtime`, `prominent_genre`, `genre`, `director`, `writer`, `actors`, `plot`, `language`, `country`, `awards`, `poster`, `ratings`, `metascore`, `imdb_votes`, `imdb_rating`, `type`, `dvd`, `box_office`, `production`, `website`, `trailer`, `created_at`, `updated_at`) VALUES
(387, 'tt13087796', 'I\'m Your Man', '2021', 'N/A', '2021-07-01', '108 min', 'Science Fiction', 'Science Fiction, Comedy, Romance', 'Maria Schrader', '', 'Maren Eggert, Dan Stevens, Sandra Hüller, Hans Löw, Wolfgang Hübsch', 'Alma is a scientist coerced into participating in an extraordinary study in order to obtain research funds for her work. For three weeks, she has to live with a humanoid robot tailored to her character and needs, whose artificial intelligence is designed to be the perfect life partner for her. Enter Tom, a machine in human form in a class of its own, created solely to make her happy.', 'Deutsch, English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/v13p6KlgD7Y1Tas6X8GLJzv5zRe.jpg', '6.784', 'N/A', '317', '6.784', 'movie', 'N/A', 'N/A', 'Letterbox Filmproduktion', 'https://bleeckerstreetmedia.com/im-your-man', 'https://www.youtube.com/watch?v=HJy0tsc5UBs', '2025-04-26 08:22:36', '2025-04-26 08:22:36'),
(388, 'tt1743375', 'Storm War', '2011', 'N/A', '2011-11-26', '82 min', 'Science Fiction', 'Science Fiction, Drama', 'Todor Chapkanov', 'Paul A. Birkett', 'Stacy Keach, Wes Brown, Erin Cahill, Jason London, Lance E. Nichols', 'A series of freak weather occurrences around Washington D.C. reunites two estranged brothers who are the sons of a once prestigious climate scientist. One of them suspects their father is behind it and upon further investigation, they discover that all of their father\'s enemies are dead - victims of freak weather accidents.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/jbIcJkUEWGeUvUCXgNPstY3WWx2.jpg', '5.4', 'N/A', '42', '5.4', 'movie', 'N/A', 'N/A', 'Active Entertainment', '', 'https://www.youtube.com/watch?v=TC-EyvN4280', '2025-04-26 08:22:39', '2025-04-26 08:22:39'),
(389, 'tt5234462', 'Ajin: Demi-Human – Collide', '2016', 'N/A', '2016-09-23', '120 min', 'Action', 'Action, Animation, Science Fiction', 'Hiroyuki Seshita, Hiroaki Ando', 'Hiroshi Seko', 'Mamoru Miyano, Yoshimasa Hosoya, Aya Suzaki, Daisuke Hirakawa, Hiroyuki Kinoshita', 'For high schooler Kei—and for at least forty-six others—immortality comes as the nastiest surprise ever.  Sadly for Kei, such a feat doesn\'t make him a superhero. In the eyes of both the general public and governments, he\'s a rare specimen who needs to be hunted down and handed over to scientists to be experimented on for life—a demi-human who must die a thousand deaths for the benefit of humanity.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/ie5qRvi1kkIBKVkKcjUkH2lykrv.jpg', '8.1', 'N/A', '9', '8.1', 'movie', 'N/A', 'N/A', 'N/A', 'http://www.ajin.net/story_movie3/', NULL, '2025-04-26 08:22:42', '2025-04-26 08:22:42'),
(390, 'tt0860893', 'Bakuryu Sentai Abaranger DELUXE: Abare Summer is Freezing Cold!', '2003', 'N/A', '2003-08-16', '30 min', 'Action', 'Action, Adventure, Science Fiction, Fantasy', 'Satoshi Morota', '', 'Kouichiro Nishi, Shou Tomita, Aiko Ito, Kaoru Abe, Kotaro Tanaka', 'The film opens on Dino Earth fifteen years ago with a village elder telling the story of how Princess Freezia sealed away a pair of evil Bakuryuu with the Holy Sword, encasing them in ice. If the evil creatures are ever released from their prison, the world will end in a grip of fear \"encased in white\".', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/orIg4vJsd9525mTe84g4TNvFVqF.jpg', '6', 'N/A', '11', '6', 'movie', 'N/A', 'N/A', 'Toei Company', '', 'https://www.youtube.com/watch?v=uNACoRGxEIY', '2025-04-26 08:22:45', '2025-04-26 08:22:45'),
(391, 'tt1029231', 'Krrish 3', '2013', 'N/A', '2013-11-01', '152 min', 'Action', 'Action, Science Fiction', 'Rakesh Roshan', '', 'Hrithik Roshan, Priyanka Chopra Jonas, Vivek Oberoi, Kangana Ranaut, Arif Zakaria', 'Krrish and his father must team up to save the world from a psychokinetic evil man named Kaal and his army of mutants.', 'हिन्दी, English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/tuHHTj59CNXGhI9eRZM47aa3zuC.jpg', '5.6', 'N/A', '179', '5.6', 'movie', 'N/A', 'N/A', 'Film Kraft', 'https://myflixer.plus/', 'https://www.youtube.com/watch?v=_6Ix1VF_yWM', '2025-04-26 08:22:48', '2025-04-26 08:22:48'),
(392, 'tt3307726', 'Bermuda Tentacles', '2014', 'N/A', '2014-04-04', '89 min', 'Science Fiction', 'Science Fiction', 'Nick Lyon', 'Geoff Meed', 'John Savage, Linda Hamilton, Jamie Kennedy, Mya, Justin Cuomo', 'After Air Force One goes down during a storm over the Bermuda Triangle, the United States Navy is dispatched to find the escape pod holding the President. A giant monster beneath the ocean awakens and attacks the fleet.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/whbDYXX89fjfP6LgXQbwSJVdPe.jpg', '4', 'N/A', '75', '4', 'movie', 'N/A', 'N/A', 'M. O. B. Movies', '', 'https://www.youtube.com/watch?v=g3t5DtWKpNU', '2025-04-26 08:22:51', '2025-04-26 08:22:51'),
(393, 'tt2986512', 'Doctor Who: The Time of the Doctor', '2013', 'N/A', '2013-12-25', '60 min', 'Drama', 'Drama, Science Fiction, TV Movie', 'Jamie Payne', 'Steven Moffat', 'Matt Smith, Jenna Coleman, Peter Capaldi, Karen Gillan, Orla Brady', 'Orbiting a quiet backwater planet, the massed forces of the universe\'s deadliest species gather, drawn to a mysterious message that echoes out to the stars. And amongst them, the Doctor. Rescuing Clara from a family Christmas dinner, the Time Lord and his best friend must learn what this enigmatic signal means for his own fate and that of the universe.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/cS0WmE5Hpq1HyLlpuAJ6SoHR2aS.jpg', '8.081', 'N/A', '297', '8.081', 'movie', 'N/A', 'N/A', 'BBC Cymru Wales', 'https://www.bbc.co.uk/programmes/p01mj6k8', 'https://www.youtube.com/watch?v=TWwYLlcPekA', '2025-04-26 08:22:54', '2025-04-26 08:22:54'),
(394, 'tt11540272', 'Lapsis', '2021', 'N/A', '2021-02-12', '108 min', 'Science Fiction', 'Science Fiction, Thriller, Drama', 'Noah Hutton', 'Noah Hutton', 'Dean Imperial, Madeline Wise, Ivory Aquino, Babe Howard, Dora Madison', 'In a parallel present, delivery man Ray Tincelli is struggling to support himself and his ailing younger brother. After a series of two-bit hustles and unsuccessful swindles, Ray takes a job in a strange new realm of the gig economy: trekking deep into the forest, pulling cable over miles of terrain to connect large, metal cubes that link together the new quantum trading market. As he gets pulled deeper into the zone, he encounters growing hostility and the threat of robot cablers, and must choose to either help his fellow workers or to get rich and get out.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/sXw5f1O5t930kWa9tJAr90BCeOM.jpg', '6.143', 'N/A', '63', '6.143', 'movie', 'N/A', 'N/A', 'Couple 3 Films', 'https://www.lapsisfilm.com/', 'https://www.youtube.com/watch?v=qO40oJzRLcY', '2025-04-26 08:22:57', '2025-04-26 08:22:57'),
(395, 'tt0486640', 'Postal', '2007', 'N/A', '2007-10-18', '100 min', 'Comedy', 'Comedy, Action, Adventure, Crime, Thriller', 'Uwe Boll', 'Bryan C. Knight, Uwe Boll', 'Zack Ward, Dave Foley, Chris Coppola, Jackie Tohn, J.K. Simmons', 'The story begins with a regular Joe who tries desperately to seek employment, but embarks on a violent rampage when he teams up with cult leader Uncle Dave. Their first act is to heist an amusement park, only to learn that the Taliban are planning the same heist as well. Chaos ensues, and now the Postal Dude must not only take on terrorists but also political figures.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/gfU7ZYQEOVI06eZBjTAMnrzTLL.jpg', '4.6', 'N/A', '351', '4.6', 'movie', 'N/A', 'N/A', 'Running With Scissors', 'http://www.postal-the-movie.com/', 'https://www.youtube.com/watch?v=ZKfMhUrjoCI', '2025-04-26 08:24:14', '2025-04-26 08:24:14'),
(396, 'tt3480796', 'Vice', '2015', 'N/A', '2015-01-16', '96 min', 'Thriller', 'Thriller, Science Fiction, Action, Adventure', 'Brian A. Miller', 'Jeremy Passmore, Andre Fabrizio', 'Ambyr Childers, Thomas Jane, Bryan Greenberg, Bruce Willis, Johnathon Schaech', 'Julian Michaels has designed the ultimate resort: VICE, where anything goes and the customers can play out their wildest fantasies with artificial inhabitants who look, think and feel like humans. When an artificial becomes self-aware and escapes, she finds herself caught in the crossfire between Julian\'s mercenaries and a cop who is hell-bent on shutting down Vice, and stopping the violence once and for all.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/cBwZIq1QFasmsC9Wi3HvyEljfYN.jpg', '4.4', 'N/A', '556', '4.4', 'movie', 'N/A', 'N/A', 'Grindstone Entertainment Group', '', 'https://www.youtube.com/watch?v=QxAoLvmH7gQ', '2025-04-26 08:24:17', '2025-04-26 08:24:17'),
(397, 'tt0231402', 'Crocodile Dundee in Los Angeles', '2001', 'N/A', '2001-04-12', '95 min', 'Adventure', 'Adventure, Comedy', 'Simon Wincer', 'Matthew Berry', 'Paul Hogan, Linda Kozlowski, Jere Burns, Jonathan Banks, Alec Wilson', 'After settling in the tiny Australian town of Walkabout Creek with his significant other and his young son, Mick \"Crocodile\" Dundee is thrown for a loop when a prestigious Los Angeles newspaper offers his honey a job. The family migrates back to the United States, and Croc and son soon find themselves learning some lessons about American life -- many of them inadvertent', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/hwt6iJjPuXRDKJON5s9G9pdfPbu.jpg', '5.2', 'N/A', '623', '5.2', 'movie', 'N/A', 'N/A', 'Bungalow Productions', '', 'https://www.youtube.com/watch?v=4hlqCTxr1mE', '2025-04-26 08:24:20', '2025-04-26 08:24:20'),
(398, 'tt0839995', 'Superman II: The Richard Donner Cut', '2006', 'N/A', '2006-11-02', '116 min', 'Science Fiction', 'Science Fiction, Action, Adventure', 'Richard Donner', '', 'Christopher Reeve, Margot Kidder, Gene Hackman, Marlon Brando, Ned Beatty', 'Superman agrees to sacrifice his powers to start a relationship with Lois Lane, unaware that three Kryptonian criminals he inadvertently released are conquering Earth.', 'English, Pусский', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/9y5y3LrrdOVQ4spdT3skBntBGth.jpg', '7.351', 'N/A', '335', '7.351', 'movie', 'N/A', 'N/A', 'Warner Bros. Pictures', '', 'https://www.youtube.com/watch?v=jxD8RlGnP64', '2025-04-26 08:24:23', '2025-04-26 08:24:23'),
(399, 'tt2788732', 'Pete\'s Dragon', '2016', 'N/A', '2016-08-10', '103 min', 'Adventure', 'Adventure, Family, Fantasy', 'David Lowery', '', 'Oakes Fegley, Bryce Dallas Howard, Wes Bentley, Karl Urban, Oona Laurence', 'For years, old wood carver Mr. Meacham has delighted local children with his tales of the fierce dragon that resides deep in the woods of the Pacific Northwest. To his daughter, Grace, who works as a forest ranger, these stories are little more than tall tales... until she meets Pete, a mysterious 10-year-old with no family and no home who claims to live in the woods with a giant, green dragon named Elliott. And from Pete\'s descriptions, Elliott seems remarkably similar to the dragon from Mr. Meacham\'s stories. With the help of Natalie, an 11-year-old girl whose father Jack owns the local lumber mill, Grace sets out to determine where Pete came from, where he belongs, and the truth about this dragon.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/A9x4Ogk8KUXTfU649NS6lS9TCmu.jpg', '6.371', 'N/A', '2217', '6.371', 'movie', 'N/A', 'N/A', 'Whitaker Entertainment', 'http://movies.disney.com/petes-dragon-2016', 'https://www.youtube.com/watch?v=Xhv5Kc8dmv8', '2025-04-26 08:24:27', '2025-04-26 08:24:27'),
(400, 'tt5463052', 'PERSONA3 THE MOVIE #4 Winter of Rebirth', '2016', 'N/A', '2016-01-23', '105 min', 'Adventure', 'Adventure, Action, Animation, Drama, Fantasy, Science Fiction', 'Tomohisa Taguchi', 'Jun Kumagai', 'Akira Ishida, Maaya Sakamoto, Rie Tanaka, Hikaru Midorikawa, Megumi Toyoguchi', 'To know death, to gaze at death, to face death. Makoto and his allies have grown through the many meetings and partings they have experienced.  Their fight might not be for the sake of the world, but for themselves. Even so, they have continued to fight, believing that there are peaceful days waiting at the end of the battle.  However, a boy says that destruction is the fate that humanity must shoulder. The boy they believed to be their friend tells them the truth of the situation without an emotion on his face.  The season changes to winter. Makoto makes a decision in order to greet the spring that is waiting beyond...', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/oskx42TdVIzi8ptArAaTjee2vTj.jpg', '7.9', 'N/A', '27', '7.9', 'movie', 'N/A', 'N/A', 'Atlus', 'http://www.p3m.jp/', 'https://www.youtube.com/watch?v=VUzVBULMqlc', '2025-04-26 08:24:30', '2025-04-26 08:24:30'),
(401, 'tt3521164', 'Moana', '2016', 'N/A', '2016-10-13', '107 min', 'Adventure', 'Adventure, Comedy, Family, Animation', 'John Musker, Ron Clements', '', 'Auliʻi Cravalho, Dwayne Johnson, Rachel House, Temuera Morrison, Jemaine Clement', 'In Ancient Polynesia, when a terrible curse incurred by Maui reaches an impetuous Chieftain\'s daughter\'s island, she answers the Ocean\'s call to seek out the demigod to set things right.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/9tzN8sPbyod2dsa0lwuvrwBDWra.jpg', '7.6', 'N/A', '13035', '7.6', 'movie', 'N/A', 'N/A', 'Walt Disney Pictures', 'http://movies.disney.com/moana', 'https://www.youtube.com/watch?v=LKFuXETZUsI', '2025-04-26 08:24:33', '2025-04-26 08:24:33'),
(402, 'tt0314166', 'Hey Arnold! The Movie', '2002', 'N/A', '2002-06-28', '76 min', 'Animation', 'Animation, Comedy, Family, Adventure, Drama, Thriller', 'Tuck Tucker', 'Craig Bartlett, Steve Viksten', 'Spencer Klein, Francesca Marie Smith, Jamil Walker Smith, Dan Castellaneta, Tress MacNeille', 'Arnold and his friends must recover a stolen document in order to prevent the neighborhood from being bulldozed.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/etxcq4qiFNi5p0q71APw8MNzPPT.jpg', '6.5', 'N/A', '356', '6.5', 'movie', 'N/A', 'N/A', 'Paramount Pictures', '', 'https://www.youtube.com/watch?v=COSIdSl9mrU', '2025-04-26 08:24:36', '2025-04-26 08:24:36'),
(403, 'tt1034389', 'The Eagle', '2011', 'N/A', '2011-02-08', '114 min', 'Adventure', 'Adventure, Drama', 'Kevin Macdonald', 'Rosemary Sutcliff, Jeremy Brock', 'Channing Tatum, Mark Strong, Jamie Bell, Donald Sutherland, Denis O\'Hare', 'In 140 AD, twenty years after the unexplained disappearance of the entire Ninth Legion in the mountains of Scotland, young centurion Marcus Aquila arrives from Rome to solve the mystery and restore the reputation of his father, the commander of the Ninth. Accompanied only by his British slave Esca, Marcus sets out across Hadrian\'s Wall into the uncharted highlands of Caledonia - to confront its savage tribes, make peace with his father\'s memory, and retrieve the lost legion\'s golden emblem, the Eagle of the Ninth.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/e7rcJQWplGZWz57yGlP87rlPmI.jpg', '6.244', 'N/A', '1326', '6.244', 'movie', 'N/A', 'N/A', 'Prime Focus', 'http://focusfeatures.com/the_eagle', 'https://www.youtube.com/watch?v=SItBFjaLArU', '2025-04-26 08:24:39', '2025-04-26 08:24:39'),
(404, 'tt11478236', 'Yo-kai Watch Jam: Yo-kai Academy Y - Can a Cat Be a Hero?', '2019', 'N/A', '2019-12-13', '100 min', 'Animation', 'Animation, Adventure, Action, Comedy, Family, Fantasy', 'Shigeharu Takahashi', 'Akihiro Hino', 'Mutsumi Tamura, Ayana Taketatsu, Haruka Tomatsu, Marina Inoue, Tomokazu Seki', 'Set in Y-Academy, an elite school that only allows students with top class abilities to enter. The protagonist, Jinpei Jiba, and his unique friends take on the mysteries of the school as transforming heroes.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/5ryeIS3dSS7bzEpWgQA8oDdk9QW.jpg', '6.9', 'N/A', '7', '6.9', 'movie', 'N/A', 'N/A', 'N/A', '', 'https://www.youtube.com/watch?v=2zKbz6xbgIQ', '2025-04-26 08:24:42', '2025-04-26 08:24:42'),
(405, 'tt0304564', 'Pokémon: Mewtwo Returns', '2001', 'N/A', '2001-08-17', '63 min', 'Animation', 'Animation, Family, Action, Adventure, Drama, Fantasy', 'Masamitsu Hidaka', '', 'Rica Matsumoto, Ikue Otani, Mayumi Izuka, Satomi Korogi, Yuji Ueda', 'The Team Rocket leader, Giovanni, has found Mewtwo in a remote area of the Johto region. As Giovanni tries to re-capture Mewtwo, Ash and his friends are kidnapped by Domino, a new Team Rocket member, while trying to rescue Pikachu from Jessie and James. The Clone Pokemon are also captured and are then used as bait for Mewtwo. The situation then becomes a battle between the wills of Mewtwo and Giovanni; and Mewtwo also tries to discover if it and the clones have a purpose in life, even though they are products of science.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/O8cDp0004QhpHIZ3YxDPdidRYd.jpg', '6.677', 'N/A', '403', '6.677', 'movie', 'N/A', 'N/A', 'Anime World Osaka', '', 'https://www.youtube.com/watch?v=_VdEWS_CJDI', '2025-04-26 08:24:45', '2025-04-26 08:24:45'),
(406, 'tt3029556', 'Rurouni Kenshin Part III: The Legend Ends', '2014', 'N/A', '2014-09-13', '135 min', 'Action', 'Action, Adventure, Fantasy', 'Keishi Otomo', '', 'Takeru Satoh, Emi Takei, Munetaka Aoki, Yu Aoi, Kaito Oyagi', 'Shishio sets sail in his ironclad ship to bring down the government. In order to stop him, Kenshin trains with his old master to learn his final technique.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/3sw2YRF0UR4jeZJ2yvpgk4qvMQK.jpg', '7.713', 'N/A', '514', '7.713', 'movie', 'N/A', 'N/A', 'Shueisha', 'http://wwws.warnerbros.co.jp/rurouni-kenshin/index.html', 'https://www.youtube.com/watch?v=vEJo1BSBGPw', '2025-04-26 08:24:48', '2025-04-26 08:24:48'),
(407, 'tt2822672', 'Rock Dog', '2016', 'N/A', '2016-07-08', '90 min', 'Animation', 'Animation, Adventure, Comedy, Family, Music', 'Ash Brannon', 'Kurt Voelker, Ash Brannon', 'Luke Wilson, Eddie Izzard, J.K. Simmons, Lewis Black, Kenan Thompson', 'When a radio falls from the sky into the hands of a wide-eyed Tibetan Mastiff, he leaves home to fulfill his dream of becoming a musician, setting into motion a series of completely unexpected events.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/7RXi2afiNJGU8EB79SD8HYoSz4O.jpg', '6.2', 'N/A', '290', '6.2', 'movie', 'N/A', 'N/A', 'Dream Factory Group', 'http://www.rockdogmovie.com/', 'https://www.youtube.com/watch?v=_eeBeGp_T6k', '2025-04-26 08:24:51', '2025-04-26 08:24:51'),
(408, 'tt1849027', 'Legend of the Millennium Dragon', '2011', 'N/A', '2011-04-29', '98 min', 'Animation', 'Animation, Adventure, Fantasy', 'Hirotsugu Kawasaki', '', 'Satomi Ishihara, Kentaro Ito, Yasuyuki Kase, Sôsuke Komori, Kensho Ono', 'A spectacular journey of an unwilling young hero thrust into a mysterious past full of monsters, dragons, and strange hidden powers. Through a series of out of this world battles and adventures, Jun, a shy middle school boy, is transformed into a hero destined to battle evil and ensure harmony and tranquility in the world.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/thIp92OiHGCl8CB8CmbwfgSQfmF.jpg', '5.8', 'N/A', '50', '5.8', 'movie', 'N/A', 'N/A', 'Pierrot', 'https://www.sonypictures.com/movies/legendofthemillenniumdragon', 'https://www.youtube.com/watch?v=0e_PgZwYiyk', '2025-04-26 08:24:54', '2025-04-26 08:24:54'),
(409, 'tt1699114', 'All Star Superman', '2011', 'N/A', '2011-01-01', '76 min', 'Animation', 'Animation, Science Fiction, Action, Adventure', 'Sam Liu', '', 'James Denton, Christina Hendricks, Anthony LaPaglia, Ed Asner, Linda Cardellini', 'Lex Luthor enacts his plan to rid the world of Superman, once and for all. Succeeding with solar radiation poisoning, the Man of Steel is slowly dying. With what little times remains, the Last Son of Krypton must confront the revealing of his secret identity to Lois Lane and face Luthor in a final battle.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/30GAgK0SvrRoopHlEcrchXqD0hf.jpg', '6.845', 'N/A', '506', '6.845', 'movie', 'N/A', 'N/A', 'Warner Bros. Animation', '', 'https://www.youtube.com/watch?v=K9x2pGc_y9o', '2025-04-26 08:24:57', '2025-04-26 08:24:57'),
(410, 'tt4823992', 'The Bad Seed', '2018', 'N/A', '2018-09-09', '84 min', 'Drama', 'Drama, Horror, Thriller, TV Movie', 'Rob Lowe', 'Barbara Marshall', 'Rob Lowe, Mckenna Grace, Sarah Dugdale, Cara Buono, Patty McCormack', 'A widower suspects that his seemingly perfect adolescent daughter is a heartless killer.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/1m10QitDjpbZgFP1syXgVOv2pH7.jpg', '7', 'N/A', '298', '7', 'movie', 'N/A', 'N/A', 'Front Street Pictures', 'http://www.mylifetime.com/movies/the-bad-seed', 'https://www.youtube.com/watch?v=c4bUqu1xmDQ', '2025-04-26 08:25:53', '2025-04-26 08:25:53'),
(411, 'tt3534842', 'Finders Keepers', '2014', 'N/A', '2014-10-18', '85 min', 'Mystery', 'Mystery, Thriller, Horror', 'Alexander Yellen', 'Peter Sullivan', 'Jaime Pressly, Kylie Rogers, Tobin Bell, Patrick Muldoon, Mark DeCarlo', 'A haunted doll teaches one little girl why children shouldn\'t play with undead things.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/5817pI8hFBXqChubTM3XlHmVzpf.jpg', '4.8', 'N/A', '166', '4.8', 'movie', 'N/A', 'N/A', 'HFD Productions', '', 'https://www.youtube.com/watch?v=7sDO8zFZ1iE', '2025-04-26 08:25:56', '2025-04-26 08:25:56'),
(412, 'tt10404944', 'The Stronghold', '2021', 'N/A', '2021-08-18', '105 min', 'Thriller', 'Thriller, Action, Crime', 'Cédric Jimenez', 'Audrey Diwan, Cédric Jimenez', 'Gilles Lellouche, François Civil, Karim Leklou, Adèle Exarchopoulos, Cyril Lecomte', 'A police brigade works in the dangerous northern neighborhoods of Marseille, where the level of crime is higher than anywhere else in France.', 'Français', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/nLanxl7Xhfbd5s8FxPy8jWZw4rv.jpg', '7.4', 'N/A', '1329', '7.4', 'movie', 'N/A', 'N/A', 'StudioCanal', '', 'https://www.youtube.com/watch?v=WJg1c3TyikY', '2025-04-26 08:25:58', '2025-04-26 08:25:58'),
(413, 'tt6211976', 'A Vigilante', '2019', 'N/A', '2019-03-29', '92 min', 'Thriller', 'Thriller, Drama', 'Sarah Daggar-Nickson', '', 'Olivia Wilde, Morgan Spector, Tonye Patano, Judy Marte, Betsy Aidem', 'A once-abused woman devotes herself to ridding victims of their domestic abusers while hunting down the one she must kill to be truly free.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/avoKZfgBzyBGJsrAr2WQOwZK978.jpg', '5.399', 'N/A', '383', '5.399', 'movie', 'N/A', 'N/A', 'Uncorked Productions', '', 'https://www.youtube.com/watch?v=sMKFx69gjcQ', '2025-04-26 08:26:01', '2025-04-26 08:26:01'),
(414, 'tt0905345', 'Jesse Stone: Sea Change', '2007', 'N/A', '2007-05-22', '88 min', 'Drama', 'Drama, Crime, TV Movie, Thriller', 'Robert Harmon', '', 'Tom Selleck, Kathy Baker, Kohl Sudduth, Rebecca Pidgeon, Sean Young', 'Police Chief Jesse Stone\'s relationship with his ex-wife worsens, and he fears he\'s relapsing into alcoholism. To get his mind off his problems, Jesse begins working on the unsolved murder of a bank teller shot during a robbery. Also, his investigation of an alleged rape draws him into conflict with the town council — which hopes to preserve Paradise\'s reputation as an ideal seaside resort.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/cjJVPwyTwR89APErU7SE0LmBaPl.jpg', '6.9', 'N/A', '102', '6.9', 'movie', 'N/A', 'N/A', 'Sony Pictures Television', '', 'https://www.youtube.com/watch?v=fK2TK6JqGQc', '2025-04-26 08:26:04', '2025-04-26 08:26:04'),
(415, 'tt2582500', 'Shut In', '2016', 'N/A', '2016-11-11', '91 min', 'Drama', 'Drama, Thriller', 'Farren Blackburn', 'Christina Hodson', 'Naomi Watts, Oliver Platt, David Cubitt, Jacob Tremblay, Charlie Heaton', 'A widowed child psychologist lives in an isolated existence in rural New England. When caught in a deadly winter storm, she must find a way to rescue a young boy before he disappears forever.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/qXIGq6ddQhIYe4Z7A86nZ1qjUME.jpg', '5.3', 'N/A', '698', '5.3', 'movie', 'N/A', 'N/A', 'EuropaCorp', '', 'https://www.youtube.com/watch?v=BsA7vjg-Fko', '2025-04-26 08:26:07', '2025-04-26 08:26:07'),
(416, 'tt13308864', 'Children of the Pines', '2023', 'N/A', '2023-12-24', '93 min', 'Horror', 'Horror, Drama, Mystery, Thriller', 'Joshua Morgan', 'Joshua Morgan', 'Vas Provatakis, Danielle J. Bowman, Richard Cohn-Lee, Ryosuke Sekoguchi, Mateo Taylor', 'Riley, a junior in college, is persuaded by her estranged parents to visit during winter break, only to find they have taken up a supernatural practice in order to fix the deep-rooted issues plaguing their family.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/fdkDk2KRBJahPs5ptVvnhZjvtT.jpg', '8', 'N/A', '2', '8', 'movie', 'N/A', 'N/A', 'Topbox Productions', '', 'https://www.youtube.com/watch?v=HXL4xDc4ErA', '2025-04-26 08:26:10', '2025-04-26 08:26:10'),
(417, 'tt2315596', 'Galveston', '2018', 'N/A', '2018-10-10', '91 min', 'Thriller', 'Thriller', 'Mélanie Laurent', '', 'Ben Foster, Elle Fanning, Beau Bridges, Lili Reinhart, Adepero Oduye', 'After a violent encounter, Roy finds Rocky and sees something in her eyes that prompts a fateful decision. He takes her with him as he flees to Galveston, an action as ill-advised as it is inescapable.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/q4oJPtd6ilux9NU9wXomTWBI90B.jpg', '6.1', 'N/A', '513', '6.1', 'movie', 'N/A', 'N/A', 'Jean Doumanian Productions', '', 'https://www.youtube.com/watch?v=82UWW1bJdl0', '2025-04-26 08:26:13', '2025-04-26 08:26:13'),
(418, 'tt3463938', 'Haunting of the Queen Mary', '2023', 'N/A', '2023-07-21', '124 min', 'Horror', 'Horror, Thriller, Mystery', 'Gary Shore', 'Gary Shore, Tom Vaughan, Stephen Oliver', 'Alice Eve, Joel Fry, Nell Hudson, Angus Wright, Jim Piddock', 'When photographers Erin and Patrick are brought aboard the ship with their young son Lukas, they unleash a series of events that entwines their family with the ship’s dark past. As the terror unfolds around them they begin to realise there is more to this sumptuous ocean liner than meets the eye: its remarkable legacy masking violent secrets.', 'Deutsch, English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/y8uEuy1NhOwltHePRqvxcDDUJg1.jpg', '5.312', 'N/A', '199', '5.312', 'movie', 'N/A', 'N/A', 'White Horse Pictures', '', 'https://www.youtube.com/watch?v=uZhXePjoVFE', '2025-04-26 08:26:16', '2025-04-26 08:26:16'),
(419, 'tt6210996', '10x10', '2018', 'N/A', '2018-03-16', '86 min', 'Drama', 'Drama, Mystery, Thriller', 'Suzi Ewing', '', 'Luke Evans, Kelly Reilly, Noel Clarke, Olivia Chenery, Jason Maza', 'Lewis is an outwardly ordinary guy, but in reality he is hiding an obsession – revenge – against Cathy. Lewis kidnaps Cathy in broad daylight and takes her to his home, where he locks her in a soundproof cell and attempts to extract a dark secret from her past.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/egMETBYual2JtfFGigXTA0tGkME.jpg', '5.224', 'N/A', '563', '5.224', 'movie', 'N/A', 'N/A', 'Head Gear Films', '', 'https://www.youtube.com/watch?v=3ZaMk8t98H8', '2025-04-26 08:26:19', '2025-04-26 08:26:19'),
(420, 'tt0219519', 'Auggie Rose', '2000', 'N/A', '2000-05-14', '109 min', 'Drama', 'Drama, Mystery, Thriller', 'Matthew Tabak', 'Matthew Tabak', 'Jeff Goldblum, Anne Heche, Nancy Travis, Timothy Olyphant, Joe Santos', 'An insurance salesman\'s humdrum existence takes a turn when a stranger, ex-con Auggie Rose, unexpectedly dies in his arms. Assuming the identity of the dead man, the salesman embarks on a double life, keeping it secret from his live-in girlfriend.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/lNTPMDT6tts9zLPTRjjiH5goIcC.jpg', '5.8', 'N/A', '28', '5.8', 'movie', 'N/A', 'N/A', 'N/A', '', NULL, '2025-04-26 08:26:22', '2025-04-26 08:26:22'),
(421, 'tt14714980', 'Poker Face', '2022', 'N/A', '2022-11-16', '94 min', 'Thriller', 'Thriller, Crime', 'Russell Crowe', 'Stephen M. Coates, Russell Crowe', 'Russell Crowe, Liam Hemsworth, RZA, Brooke Satchwell, Aden Young', 'A yearly high-stakes poker game between childhood friends turns into chaos when the tech billionaire host unveils an elaborate scheme to seek revenge for the ways they\'ve betrayed him over the years. But as his plans unfold, a group of thieves hatch plans of their own breaking into the mansion thinking it is empty. The old friends quickly band together and the years of playing the game help them win their way through a night of terror.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/8a2MIBV9LuPYbF5rOEAohjjMz9P.jpg', '5.503', 'N/A', '327', '5.503', 'movie', 'N/A', 'N/A', 'Screen Media Films', '', 'https://www.youtube.com/watch?v=Mt5HWRLoEu8', '2025-04-26 08:26:24', '2025-04-26 08:26:24'),
(422, 'tt1563719', 'Hunt to Kill', '2010', 'N/A', '2010-10-11', '98 min', 'Action', 'Action, Adventure, Thriller', 'Keoni Waxman', 'Frank Hannah', 'Steve Austin, Eric Roberts, Emilie Ullerup, Marie Avgeropoulos, Gil Bellows', 'U.S. Border Patrol agent Jim Rhodes is a tough divorcée mourning the loss of his murdered partner while struggling to raise his rebellious daughter in the mountains of Montana. But when a crew of trigger-happy fugitives takes Rhodes and his daughter hostage, the rugged wilderness will explode in all-terrain vengeance. Is there any wounded animal more dangerous than a lawman left for dead?', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/7o8O0Cfi8S5XHZfwfSQ0c2mH0uM.jpg', '5.6', 'N/A', '136', '5.6', 'movie', 'N/A', 'N/A', 'NGN Productions', '', 'https://www.youtube.com/watch?v=HjslPmIFiNE', '2025-04-26 08:26:27', '2025-04-26 08:26:27'),
(423, 'tt0400426', 'Far Cry', '2008', 'N/A', '2008-10-02', '95 min', 'Action', 'Action, Science Fiction, Thriller', 'Uwe Boll', '', 'Til Schweiger, Emmanuelle Vaugier, Udo Kier, Natalia Avelon, Don S. Davis', 'Jack Carver, a former member of the Special Forces takes the journalist Valerie Cardinal to an Island to visit her uncle Max who is working in a Military complex on the Island. As they arrive Valerie gets captured by the minions of Doctor Krüger. After the destruction of his boat Jack finds out about the true purpose of the Facilities on the Island, which is the creation of genetic soldiers.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/fOMM5tHlY6eBNnRYVttq9dU9Sqi.jpg', '3.67', 'N/A', '303', '3.67', 'movie', 'N/A', 'N/A', 'Brightlight Pictures', '', 'https://www.youtube.com/watch?v=03ommmlfCNk', '2025-04-26 08:26:30', '2025-04-26 08:26:30'),
(424, 'tt5160938', 'Lizzie', '2018', 'N/A', '2018-09-14', '106 min', 'Crime', 'Crime, Drama, Thriller', 'Craig William Macneill', 'Bryce Kass', 'Chloë Sevigny, Kim Dickens, Kristen Stewart, Jamey Sheridan, Fiona Shaw', 'Massachusetts, 1892. An unmarried woman of 32 and a social outcast, Lizzie lives a claustrophobic life under her father\'s cold and domineering control. When Bridget Sullivan, a young maid, comes to work for the family, Lizzie finds a sympathetic, kindred spirit, and a secret intimacy soon blossoms into a wicked plan.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/z2iuBcwznen3kC9z4LeOzBSz1BB.jpg', '6.212', 'N/A', '281', '6.212', 'movie', 'N/A', 'N/A', 'Artina Films', 'http://lizziethefilm.com', 'https://www.youtube.com/watch?v=1BHPGudlLuc', '2025-04-26 08:26:33', '2025-04-26 08:26:33'),
(425, 'tt1212454', 'An Invisible Sign', '2010', 'N/A', '2010-10-06', '96 min', 'Family', 'Family, Drama, Romance, Comedy', 'Marilyn Agrelo', '', 'Jessica Alba, Bailee Madison, J.K. Simmons, Chris Messina, Sônia Braga', 'Mona Gray is a 20-year-old loner who, as a child, turned to math for salvation after her father became ill. As an adult, Mona now teaches the subject and must help her students through their own crises.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/w5bSVpGnqL2XDG22ddubcD9ik5U.jpg', '5.2', 'N/A', '110', '5.2', 'movie', 'N/A', 'N/A', 'Ideal Partners', 'http://www.ifcfilms.com/films/an-invisible-sign', 'https://www.youtube.com/watch?v=4x2RzV1UrW8', '2025-04-26 08:27:26', '2025-04-26 08:27:26'),
(426, 'tt0286106', 'Signs', '2002', 'N/A', '2002-08-02', '106 min', 'Drama', 'Drama, Thriller, Science Fiction, Mystery', 'M. Night Shyamalan', 'M. Night Shyamalan', 'Mel Gibson, Joaquin Phoenix, Rory Culkin, Abigail Breslin, Cherry Jones', 'A family living on a farm finds mysterious crop circles in their fields which suggests something more frightening to come.', 'English, Português', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/sCFwJVsw7f3OlgttW6BMbLSYAt9.jpg', '6.7', 'N/A', '5772', '6.7', 'movie', 'N/A', 'N/A', 'Touchstone Pictures', '', 'https://www.youtube.com/watch?v=T-wgoJv9UAI', '2025-04-26 08:27:29', '2025-04-26 08:27:29'),
(427, 'tt0452039', 'Mind Game', '2004', 'N/A', '2004-08-07', '103 min', 'Animation', 'Animation, Romance, Comedy, Drama, Fantasy', 'Masaaki Yuasa', '', 'Koji Imada, Sayaka Maeda, Takashi Fujii, Seiko Takuma, Tomomitsu Yamaguchi', 'Nishi is a loser who has a crush on his childhood girlfriend. After an encounter with the Japanese mafia, he journeys to heaven and back, and ends up trapped in an even more unlikely place.', '日本語', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/e5mV1iVcjg7nkpJrskQOnFCR4H9.jpg', '7.502', 'N/A', '288', '7.502', 'movie', 'N/A', 'N/A', 'STUDIO4℃', 'http://www.mindgame.jp', 'https://www.youtube.com/watch?v=2fmmCsyK1dY', '2025-04-26 08:27:32', '2025-04-26 08:27:32'),
(428, 'tt0443543', 'The Illusionist', '2006', 'N/A', '2006-08-18', '110 min', 'Fantasy', 'Fantasy, Drama, Thriller, Romance', 'Neil Burger', '', 'Edward Norton, Paul Giamatti, Jessica Biel, Rufus Sewell, Eddie Marsan', 'With his eye on a lovely aristocrat, a gifted illusionist named Eisenheim uses his powers to win her away from her betrothed, a crown prince. But Eisenheim\'s scheme creates tumult within the monarchy and ignites the suspicion of a dogged inspector.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/1O9jUvqkHaGBMVRyOJz1AlkmALW.jpg', '7.295', 'N/A', '4995', '7.295', 'movie', 'N/A', 'N/A', 'Contagious Entertainment', '', 'https://www.youtube.com/watch?v=QngdF-55AGc', '2025-04-26 08:27:35', '2025-04-26 08:27:35'),
(429, 'tt5460530', 'Vengeance: A Love Story', '2017', 'N/A', '2017-03-16', '99 min', 'Action', 'Action, Drama, Thriller', 'Johnny Martin', '', 'Nicolas Cage, Anna Hutchison, Talitha Eliana Bateman, Deborah Kara Unger, Don Johnson', 'When a new friend is brutally assaulted, Detective John Droomor is put by chance in charge of the investigation. Although the evidence against the perpetrators seems overwhelming, there is nothing definitive in the case that guarantees justice is served, even more so if some people are willing to twist and betray it.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/kPUFcGPI9FChybFHIJJBZZLiIlg.jpg', '5.5', 'N/A', '313', '5.5', 'movie', 'N/A', 'N/A', 'Hannibal Classics', '', 'https://www.youtube.com/watch?v=oWHUlhEkP1Y', '2025-04-26 08:27:38', '2025-04-26 08:27:38'),
(430, 'tt1646980', 'The Double', '2011', 'N/A', '2011-10-27', '98 min', 'Action', 'Action, Drama, Crime', 'Michael Brandt', 'Derek Haas, Michael Brandt', 'Richard Gere, Topher Grace, Martin Sheen, Tamer Hassan, Stephen Moyer', 'The mysterious murder of a US senator bearing the distinctive trademark of the legendary Soviet assassin \'Cassius\', forces retired CIA operative, Paul Shepherson to team with rookie FBI agent, Ben Geary  to solve the crime. Having spent his career chasing Cassius, Shepherdson is convinced his nemesis is long dead, but is pushed to take on the case by his former supervisor, Tom Highland. Geary, who wrote his Master\'s thesis on Shepherdson\'s pursuit of the Soviet killer, is certain that Cassius has resurfaced.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/t4W10sjJSDAWRUDn2Kb8DQKxiZv.jpg', '5.798', 'N/A', '673', '5.798', 'movie', 'N/A', 'N/A', 'Industry Entertainment Partners', 'http://www.thedoublemovie.com/', 'https://www.youtube.com/watch?v=pKRKoZIjiFk', '2025-04-26 08:27:41', '2025-04-26 08:27:41'),
(431, 'tt33304396', '1978', '2024', 'N/A', '2024-10-16', '81 min', 'Horror', 'Horror, Thriller, Drama', 'Nicolás Onetti, Luciano Onetti', 'Luciano Onetti, Nicolás Onetti, Camilo Zaffora', 'Agustin Olcese, Mario Alarcón, Carlos Portaluppi, Santiago Rios, Jorge Lorenzo', 'During the World Cup final between Argentina and Holland, in times of military dictatorship, a group of torturers kidnap a group of young people. What begins as an inhumane interrogation turns into hell: the wrong group has been kidnapped.', 'Español', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/3LJuaTyiXUC5KHwixNKh3dgQNO6.jpg', '5.6', 'N/A', '9', '5.6', 'movie', 'N/A', 'N/A', 'Black Mandala Films', '', 'https://www.youtube.com/watch?v=8rSWdcp0nxw', '2025-04-26 08:27:44', '2025-04-26 08:27:44'),
(432, 'tt3824648', 'Big Time Adolescence', '2020', 'N/A', '2020-03-13', '91 min', 'Comedy', 'Comedy, Drama', 'Jason Orley', 'Jason Orley', 'Griffin Gluck, Pete Davidson, Jon Cryer, Sydney Sweeney, Emily Arlook', 'A seemingly bright and mostly innocent 16-year-old named Mo attempts to navigate high school under the guidance of his best friend Zeke, an unmotivated-yet-charismatic college dropout. Although Zeke genuinely cares about Mo, things start to go awry as he teaches Mo nontraditional life lessons in drug dealing, partying, and dating. Meanwhile, Mo’s well-meaning dad tries to step in and take back the reins of his son’s upbringing.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/ydpl7tqYyYFhCIJpslbvlUpVdc9.jpg', '7.207', 'N/A', '348', '7.207', 'movie', 'N/A', 'N/A', 'American High', 'https://www.hulu.com/movie/big-time-adolescence-387ba517-ec86-4799-a952-a8c5848edfe3', 'https://www.youtube.com/watch?v=t3PcDo4YcnY', '2025-04-26 08:27:46', '2025-04-26 08:27:46'),
(433, 'tt0391304', 'A Lot Like Love', '2005', 'N/A', '2005-04-21', '107 min', 'Comedy', 'Comedy, Drama, Romance', 'Nigel Cole', 'Colin Patrick Lynch', 'Ashton Kutcher, Amanda Peet, Kathryn Hahn, Kal Penn, Ali Larter', 'On a flight from Los Angeles to New York, Oliver and Emily make a connection, only to decide that they are poorly suited to be together. Over the next seven years, however, they are reunited time and time again, they go from being acquaintances to close friends to ... lovers?', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/6xrF9zwEbYiYBOalMO14RAWBLLj.jpg', '6.8', 'N/A', '1296', '6.8', 'movie', 'N/A', 'N/A', 'Kevin Messick Productions', '', 'https://www.youtube.com/watch?v=MRPr34vEbC8', '2025-04-26 08:27:50', '2025-04-26 08:27:50'),
(434, 'tt7008872', 'Boy Erased', '2018', 'N/A', '2018-09-24', '115 min', 'Drama', 'Drama', 'Joel Edgerton', '', 'Lucas Hedges, Nicole Kidman, Russell Crowe, Joel Edgerton, Joe Alwyn', 'Jared, the son of a Baptist pastor in a small American town, is outed to his parents at age 19. Jared is faced with an ultimatum: attend a gay conversion therapy program – or be permanently exiled and shunned by his family, friends, and faith.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/oZbhTdi0ZQY7iiSQ0L7h3ya6NDF.jpg', '7.014', 'N/A', '1424', '7.014', 'movie', 'N/A', 'N/A', 'Anonymous Content', 'https://focusfeatures.com/boy-erased', 'https://www.youtube.com/watch?v=QEpU7EF0oVY', '2025-04-26 08:27:53', '2025-04-26 08:27:53'),
(435, 'tt13648228', 'How It Ends', '2021', 'N/A', '2021-07-20', '83 min', 'Comedy', 'Comedy, Drama', 'Daryl Wein, Zoe Lister-Jones', 'Zoe Lister-Jones, Daryl Wein', 'Zoe Lister-Jones, Cailee Spaeny, Whitney Cummings, Tawny Newsome, Finn Wolfhard', 'Liza scores an invite to one last wild party before the world ends. But making it there won\'t be easy, as her car has been stolen, and the clock is ticking on her plan to tie up loose ends with friends and family. Accompanied by her younger self, Liza embarks on a hilarious journey across Los Angeles, running into an eclectic cast of characters.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/h4FQ8H77z6rIY82HzR5wgOYoxCA.jpg', '4.951', 'N/A', '82', '4.951', 'movie', 'N/A', 'N/A', 'Mister Lister Films', '', 'https://www.youtube.com/watch?v=t84FHuWMs2I', '2025-04-26 08:27:56', '2025-04-26 08:27:56'),
(436, 'tt11703050', 'The House', '2022', 'N/A', '2022-01-14', '97 min', 'Animation', 'Animation, Drama, Comedy, Horror, Fantasy', 'Marc James Roels, Niki Lindroth von Bahr, Paloma Baeza, Emma De Swaef', 'Enda Walsh', 'Mia Goth, Matthew Goode, Claudie Blakley, Eleanor De Swaef-Roels, Mark Heap', 'Across different eras, a poor family, an anxious developer and a fed-up landlady become tied to the same mysterious house in this animated dark comedy.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/xhE1EYcD6U7m5R8AT7yf29CCxia.jpg', '7.029', 'N/A', '1052', '7.029', 'movie', 'N/A', 'N/A', 'Nexus Studios', 'https://www.netflix.com/title/81178338', 'https://www.youtube.com/watch?v=wqbZlAEUb5w', '2025-04-26 08:27:59', '2025-04-26 08:27:59'),
(437, 'tt0880578', 'Untraceable', '2008', 'N/A', '2008-01-22', '101 min', 'Thriller', 'Thriller, Crime, Mystery, Drama, Horror', 'Gregory Hoblit', '', 'Diane Lane, Billy Burke, Colin Hanks, Joseph Cross, Mary Beth Hurt', 'Special Agent Jennifer Marsh works in an elite division of the FBI dedicated to fighting cybercrime. She thinks she has seen it all, until a particularly sadistic criminal arises on the Internet. This tech-savvy killer posts live feeds of his crimes on his website; the more hits the site gets, the faster the victim dies. Marsh and her team must find the elusive killer before time runs out.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/ySUwDRDEn01lKIMPQorpFCMLWqE.jpg', '6.176', 'N/A', '908', '6.176', 'movie', 'N/A', 'N/A', 'Cohen/Pearl Productions', 'http://www.sonypictures.com/movies/untraceable/', 'https://www.youtube.com/watch?v=1gkLco-Kaoo', '2025-04-26 08:28:02', '2025-04-26 08:28:02'),
(438, 'tt3901826', 'The Breadwinner', '2017', 'N/A', '2017-11-17', '94 min', 'Animation', 'Animation, War, Drama, Family', 'Nora Twomey', '', 'Saara Chaudry, Soma Bhatia, Noorin Gulamgaus, Laara Sadiq, Ali Badshah', 'A headstrong young girl in Afghanistan, ruled by the Taliban, disguises herself as a boy in order to provide for her family.', 'English, Italiano', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/2d6qmkJz9AWqmk9wBWtd2uFX89t.jpg', '7.833', 'N/A', '855', '7.833', 'movie', 'N/A', 'N/A', 'Aircraft Pictures', 'https://www.cartoonsaloon.ie/the-breadwinner/', 'https://www.youtube.com/watch?v=p64O8KAHHaQ', '2025-04-26 08:28:05', '2025-04-26 08:28:05'),
(439, 'tt1403177', 'Hesher', '2010', 'N/A', '2010-01-22', '106 min', 'Drama', 'Drama', 'Spencer Susser', 'Spencer Susser, David Michôd', 'Joseph Gordon-Levitt, Natalie Portman, Devin Brochu, Rainn Wilson, Piper Laurie', 'A young boy has lost his mother and is losing touch with his father and the world around him. Then he meets Hesher who manages to make his life even more chaotic.', 'English', 'N/A', 'N/A', 'https://image.tmdb.org/t/p/w500/dD03azf3h1hUHVzVkkqJs96Kkay.jpg', '6.824', 'N/A', '692', '6.824', 'movie', 'N/A', 'N/A', 'Handsomecharlie Films', 'http://www.hesherthemovie.com/', 'https://www.youtube.com/watch?v=jkKjafEIebw', '2025-04-26 08:28:08', '2025-04-26 08:28:08');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_type` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `notifiable_id` bigint UNSIGNED NOT NULL,
  `data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'view_backend', 'web', '2024-11-19 17:45:15', '2024-11-19 17:45:15'),
(2, 'edit_settings', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(3, 'view_logs', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(4, 'view_users', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(5, 'add_users', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(6, 'edit_users', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(7, 'edit_users_permissions', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(8, 'delete_users', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(9, 'restore_users', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(10, 'block_users', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(11, 'view_roles', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(12, 'add_roles', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(13, 'edit_roles', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(14, 'delete_roles', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(15, 'restore_roles', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(16, 'view_backups', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(17, 'add_backups', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(18, 'create_backups', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(19, 'download_backups', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(20, 'delete_backups', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(21, 'view_posts', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(22, 'add_posts', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(23, 'edit_posts', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(24, 'delete_posts', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(25, 'restore_posts', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(26, 'view_categories', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(27, 'add_categories', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(28, 'edit_categories', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(29, 'delete_categories', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(30, 'restore_categories', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(31, 'view_tags', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(32, 'add_tags', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(33, 'edit_tags', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(34, 'delete_tags', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(35, 'restore_tags', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(36, 'view_comments', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(37, 'add_comments', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(38, 'edit_comments', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(39, 'delete_comments', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(40, 'restore_comments', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `intro` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `type` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_id` int UNSIGNED DEFAULT NULL,
  `category_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_featured` int DEFAULT NULL,
  `image` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_keywords` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_og_image` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_og_url` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hits` int UNSIGNED NOT NULL DEFAULT '0',
  `order` int DEFAULT NULL,
  `status` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Published',
  `moderated_by` int UNSIGNED DEFAULT NULL,
  `moderated_at` datetime DEFAULT NULL,
  `created_by` int UNSIGNED DEFAULT NULL,
  `created_by_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by_alias` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` int UNSIGNED DEFAULT NULL,
  `deleted_by` int UNSIGNED DEFAULT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `movie_id` int DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `review` text,
  `rating` varchar(10) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'super admin', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(2, 'administrator', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(3, 'manager', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(4, 'executive', 'web', '2024-11-19 17:45:16', '2024-11-19 17:45:16'),
(5, 'user', 'web', '2024-11-19 17:45:17', '2024-11-19 17:45:17');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 2),
(2, 2),
(1, 3),
(1, 4);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `val` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `type` char(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'string',
  `created_by` int UNSIGNED DEFAULT NULL,
  `updated_by` int UNSIGNED DEFAULT NULL,
  `deleted_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `name`, `val`, `type`, `created_by`, `updated_by`, `deleted_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'app_name', 'FlixGo', 'string', 1, 1, NULL, '2024-12-31 12:43:12', '2024-12-31 12:43:12', NULL),
(2, 'app_description', 'An emotion based movie recommendation system', 'text', 1, 1, NULL, '2024-12-31 12:43:12', '2024-12-31 12:44:33', NULL),
(3, 'footer_text', '<a href=\"http://flixgo.test\" class=\"text-muted\">Peace🕊️</a>', 'string', 1, 1, NULL, '2024-12-31 12:43:12', '2025-03-18 15:49:59', NULL),
(4, 'show_copyright', '0', 'text', 1, 1, NULL, '2024-12-31 12:43:12', '2024-12-31 12:43:12', NULL),
(5, 'email', 'info@example.com', 'string', 1, 1, NULL, '2024-12-31 12:43:12', '2024-12-31 12:43:12', NULL),
(6, 'website_url', NULL, 'string', 1, 1, NULL, '2024-12-31 12:43:12', '2024-12-31 12:46:04', NULL),
(7, 'facebook_url', '#', 'string', 1, 1, NULL, '2024-12-31 12:43:13', '2024-12-31 12:43:13', NULL),
(8, 'twitter_url', NULL, 'string', 1, 1, NULL, '2024-12-31 12:43:13', '2024-12-31 12:46:04', NULL),
(9, 'instagram_url', NULL, 'string', 1, 1, NULL, '2024-12-31 12:43:13', '2024-12-31 12:46:04', NULL),
(10, 'youtube_url', NULL, 'string', 1, 1, NULL, '2024-12-31 12:43:13', '2024-12-31 12:46:04', NULL),
(11, 'linkedin_url', '#', 'string', 1, 1, NULL, '2024-12-31 12:43:13', '2024-12-31 12:43:13', NULL),
(12, 'whatsapp_url', '#', 'string', 1, 1, NULL, '2024-12-31 12:43:13', '2024-12-31 12:43:13', NULL),
(13, 'messenger_url', '#', 'string', 1, 1, NULL, '2024-12-31 12:43:13', '2024-12-31 12:43:13', NULL),
(14, 'meta_site_name', 'An emotion based movie recommendation system', 'text', 1, 1, NULL, '2024-12-31 12:43:13', '2025-03-08 09:04:49', NULL),
(15, 'meta_description', 'An emotion based movie recommendation system', 'text', 1, 1, NULL, '2024-12-31 12:43:13', '2025-03-08 09:04:49', NULL),
(16, 'meta_keyword', 'An emotion based movie recommendation system', 'text', 1, 1, NULL, '2024-12-31 12:43:13', '2025-03-08 09:04:49', NULL),
(17, 'meta_image', 'img/default_banner.jpg', 'text', 1, 1, NULL, '2024-12-31 12:43:13', '2024-12-31 12:43:13', NULL),
(18, 'meta_fb_app_id', NULL, 'text', 1, 1, NULL, '2024-12-31 12:43:13', '2024-12-31 12:46:04', NULL),
(19, 'meta_twitter_site', NULL, 'text', 1, 1, NULL, '2024-12-31 12:43:13', '2024-12-31 12:46:04', NULL),
(20, 'meta_twitter_creator', NULL, 'text', 1, 1, NULL, '2024-12-31 12:43:14', '2024-12-31 12:46:04', NULL),
(21, 'google_analytics', 'G-ABCDE12345', 'text', 1, 1, NULL, '2024-12-31 12:43:14', '2024-12-31 12:43:14', NULL),
(22, 'custom_css_block', NULL, 'string', 1, 1, NULL, '2024-12-31 12:43:14', '2024-12-31 12:43:14', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `taggables`
--

CREATE TABLE `taggables` (
  `id` bigint UNSIGNED NOT NULL,
  `tag_id` bigint UNSIGNED NOT NULL,
  `taggable_id` bigint UNSIGNED NOT NULL,
  `taggable_type` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `group_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `image` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `meta_title` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `meta_keyword` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_by` int UNSIGNED DEFAULT NULL,
  `updated_by` int UNSIGNED DEFAULT NULL,
  `deleted_by` int UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `username` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `address` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `bio` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `social_profiles` json DEFAULT NULL,
  `avatar` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_ip` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `login_count` int NOT NULL DEFAULT '0',
  `last_login` timestamp NULL DEFAULT NULL,
  `status` tinyint UNSIGNED NOT NULL DEFAULT '1',
  `created_by` int UNSIGNED DEFAULT NULL,
  `updated_by` int UNSIGNED DEFAULT NULL,
  `deleted_by` int UNSIGNED DEFAULT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `name`, `first_name`, `last_name`, `email`, `email_verified_at`, `password`, `mobile`, `gender`, `date_of_birth`, `address`, `bio`, `social_profiles`, `avatar`, `last_ip`, `login_count`, `last_login`, `status`, `created_by`, `updated_by`, `deleted_by`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, '100001', 'Super Admin', 'Super', 'Admin', 'super@admin.com', '2024-11-19 17:45:09', '$2y$12$S1ctgb7oAcJOlL49KNrpJOmcUlqExSJC.r3rIY4Aro4CujG8B.Qji', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '127.0.0.1', 26, '2025-04-26 08:10:23', 1, NULL, 1, NULL, NULL, '2024-11-19 17:45:09', '2025-04-26 08:10:23', NULL),
(2, '100002', 'Admin Istrator', 'Admin', 'Istrator', 'admin@admin.com', '2024-11-19 17:45:09', '$2y$12$CeKEipE8GXI2v1fYlS6RvudhN5Ai55lvrdsjubKClRjwggKDnlwyO', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, NULL, NULL, NULL, NULL, '2024-11-19 17:45:09', '2024-11-19 17:45:09', NULL),
(3, '100003', 'Manager User', 'Manager', 'User', 'manager@manager.com', '2024-11-19 17:45:10', '$2y$12$.TSMOwOQG0A1iKla.Avr2e68FdZ6wyCFFZuYxI/EbZViIbnPSGWva', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, NULL, NULL, NULL, NULL, '2024-11-19 17:45:10', '2024-11-19 17:45:10', NULL),
(4, '100004', 'Executive User', 'Executive', 'User', 'executive@executive.com', '2024-11-19 17:45:10', '$2y$12$zsZxy7RDoUkKV5QjjXyMfeaivMSwfZ8mzKy6zjEeyoTl0da4MxRim', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, NULL, NULL, NULL, NULL, '2024-11-19 17:45:10', '2024-11-19 17:45:10', NULL),
(5, '100005', 'General User', 'General', 'User', 'user@user.com', '2024-11-19 17:45:11', '$2y$12$EW0YizshgMtf.QEqVjuP0.tWVAhQQDw4r9dxPBwZarpPDDvf7.7Ry', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 1, NULL, NULL, NULL, NULL, '2024-11-19 17:45:11', '2024-11-19 17:45:11', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_providers`
--

CREATE TABLE `user_providers` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `provider` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider_id` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar` varchar(125) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `watchlist`
--

CREATE TABLE `watchlist` (
  `id` int NOT NULL,
  `consumer_id` int DEFAULT NULL,
  `movies_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `watchlist`
--

INSERT INTO `watchlist` (`id`, `consumer_id`, `movies_id`, `created_at`, `updated_at`) VALUES
(4, 11, 438, '2025-04-27 20:43:26', '2025-04-27 20:43:26');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subject` (`subject_type`,`subject_id`),
  ADD KEY `causer` (`causer_type`,`causer_id`),
  ADD KEY `activity_log_log_name_index` (`log_name`);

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
-- Indexes for table `consumer`
--
ALTER TABLE `consumer`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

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
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `media_uuid_unique` (`uuid`),
  ADD KEY `media_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `media_order_column_index` (`order_column`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `movies`
--
ALTER TABLE `movies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `taggables`
--
ALTER TABLE `taggables`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_username_index` (`username`);

--
-- Indexes for table `user_providers`
--
ALTER TABLE `user_providers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_providers_user_id_foreign` (`user_id`);

--
-- Indexes for table `watchlist`
--
ALTER TABLE `watchlist`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `consumer`
--
ALTER TABLE `consumer`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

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
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `movies`
--
ALTER TABLE `movies`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=440;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `taggables`
--
ALTER TABLE `taggables`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `user_providers`
--
ALTER TABLE `user_providers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `watchlist`
--
ALTER TABLE `watchlist`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_providers`
--
ALTER TABLE `user_providers`
  ADD CONSTRAINT `user_providers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
