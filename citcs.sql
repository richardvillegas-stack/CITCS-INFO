-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 20, 2026 at 09:56 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `citcs`
--

-- --------------------------------------------------------

--
-- Table structure for table `achievements`
--

CREATE TABLE `achievements` (
  `id` bigint(20) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `achievements`
--

INSERT INTO `achievements` (`id`, `image`, `title`, `description`, `created_at`, `updated_at`) VALUES
(1, 'achievement-1.jpg', 'CITCS Excellence Award 2026', 'Students celebrate winning the regional IT competition championship.', '2026-02-11 07:08:00', '2026-02-11 07:08:00'),
(2, 'achievement-2.jpg', 'HackGov 2026 Champions', 'CITCS teams dominated the national hackathon with innovative solutions.', '2026-02-11 07:08:00', '2026-02-11 07:08:00'),
(3, 'achievement-3.jpg', 'Research Symposium Success', 'Faculty and students presented groundbreaking thesis work at the annual symposium.', '2026-02-11 07:08:00', '2026-02-11 07:08:00');

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `module` varchar(255) NOT NULL,
  `details` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` bigint(20) NOT NULL,
  `title` varchar(255) NOT NULL,
  `summary` text DEFAULT NULL,
  `content` longtext NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `status` enum('draft','published','archived') DEFAULT 'draft',
  `created_by` bigint(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `title`, `summary`, `content`, `image_path`, `status`, `created_by`, `created_at`, `updated_at`) VALUES
(3, 'qwertyu', 'qwertyu', 'cirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzjcirnimr xiouwdc9fweuqicyrwrcwqoiyqrtu aoicjfozscdruaoiwzj', 'announcements_image/YEHEEY_1771826334860.jpg', 'published', 1, '2026-02-16 00:34:27', '2026-02-23 05:58:54'),
(4, 'BEBE ALPHINE', 'BEBE KO', 'GANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KOGANDA NG BEBE KO', 'announcements_image/BEBE_ALPHINE_1771826313980.jpg', 'published', 1, '2026-02-16 00:35:01', '2026-02-23 05:58:34');

-- --------------------------------------------------------

--
-- Table structure for table `extensions`
--

CREATE TABLE `extensions` (
  `id` bigint(20) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` longtext NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `event_date` date DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `created_by` bigint(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `extensions`
--

INSERT INTO `extensions` (`id`, `title`, `description`, `image_path`, `event_date`, `category`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'weAS', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed euismod, nisl vel tincidunt lacinia, nunc turpis convallis lorem, at fermentum erat nulla vel ligula. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia curae; Integer malesuada, turpis nec dignissim facilisis, odio sem lacinia purus, ut tincidunt neque lorem id est. Suspendisse potenti. Fusce vitae sem vel libero consequat bibendum. Curabitur imperdiet elit a ligula varius, ut aliquam nulla fermentum. Praesent suscipit, sapien vel tempor placerat, dolor erat bibendum arcu, ac tincidunt erat justo vitae purus. Donec et elit.', 'upload-image/Screenshot_2026-03-13_104442_1773732823935.png', '2026-03-24', NULL, 1, '2026-03-17 07:33:43', '2026-03-19 03:57:50'),
(2, 'khskasj', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed euismod, nisl vel tincidunt lacinia, nunc turpis convallis lorem, at fermentum erat nulla vel ligula. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia curae; Integer malesuada, turpis nec dignissim facilisis, odio sem lacinia purus, ut tincidunt neque lorem id est. Suspendisse potenti. Fusce vitae sem vel libero consequat bibendum. Curabitur imperdiet elit a ligula varius, ut aliquam nulla fermentum. Praesent suscipit, sapien vel tempor placerat, dolor erat bibendum arcu, ac tincidunt erat justo vitae purus. Donec et elit.', 'upload-image/iPhone_17_Pro_max_1773892704117.jpg', '2026-03-26', NULL, 1, '2026-03-19 03:58:24', '2026-03-19 03:58:24');

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` bigint(20) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `image_path` varchar(255) NOT NULL,
  `event_date` date DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `created_by` bigint(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gallery`
--

INSERT INTO `gallery` (`id`, `title`, `description`, `image_path`, `event_date`, `category`, `created_by`, `created_at`, `updated_at`) VALUES
(9, '2025 Hack4Gov Competition', 'QSU Diffun’s Team C1PH3R Ranks 5th in the 2025 Hack4Gov Competition\r\nThe College of Information Technology and Computing Sciences (CITCS) proudly congratulates Team C1PH3R from QSU - Diffun Campus for their impressive performance in the 2025 Hack4Gov Regional Competition held on October 16 at CSU Andrews, Tuguegarao City.\r\nComposed of BSIT-4 students John Clyde E. Flores, Ezekiel R. Cadiz, Daniel Loyd Andres, and Jenecel L. Molina, the team finished 5th overall among 12 participating schools from across Region 2.\r\nThe competition, organized by DICT, featured a 7-hour Capture the Flag (CTF) format focused on real-world cybersecurity challenges.\r\nIn addition to the team’s strong showing, Ezekiel R. Cadiz (codename: C1PH3R | Eggplant) also earned 4th place in the Individual Highest Pointers category, competing among 48 students.\r\nThe team shared that the experience was both intense and enjoyable, giving them the chance to apply their skills in a high-pressure but collaborative environment.\r\nCITCS and the entire QSU community commend Team C1PH3R for bringing pride and honor to our institution! 💚', 'gallery_image/DICT_1771822813356.jpg', '2025-10-16', 'DICT Hack4Gov Competition', 1, '2026-02-13 05:26:29', '2026-02-23 05:00:13'),
(10, '𝗚𝗼𝗹𝗱𝗲𝗻 𝗣𝗵𝗼𝗲𝗻𝗶𝘅 𝗥𝘂𝗹𝗲𝘀 𝗪𝗼𝗺𝗲𝗻’𝘀 𝟱×𝟱 𝗕𝗮𝘀𝗸𝗲𝘁𝗯𝗮𝗹𝗹', 'The CITCS women’s basketball team captured the 5×5 championship title after a strong performance against CCJE, finishing the game with a final score of 39–31.\r\n\r\nFrom the opening minutes, CITCS showed good teamwork and focus, allowing them to build a steady lead through accurate shooting and solid defense.\r\n\r\nCCJE continued to fight and looked for chances to close the gap, but CITCS answered with timely baskets and smart plays to stay ahead.\r\n\r\nAs the game moved into the final minutes, CITCS maintained control and avoided mistakes, showing discipline and confidence on the court.\r\nThe victory sealed the championship for CITCS and marked a proud moment for the team, celebrating their effort, unity, and determination in the women’s 5×5 basketball event.', 'gallery_image/CHAMP_1771177717019_1771822773398.jpg', '2026-01-22', 'Women’s basketball 5x5', 1, '2026-02-15 17:48:37', '2026-02-23 04:59:33'),
(11, '𝐆𝐎𝐋𝐃𝐄𝐍 𝐏𝐇𝐄𝐎𝐍𝐈𝐗 𝐖𝐈𝐍𝐒 𝐅𝐎𝐎𝐓𝐁𝐀𝐋𝐋', '𝐇𝐀𝐆𝐈𝐁𝐈𝐒 𝐔𝐏𝐃𝐀𝐓𝐄𝐒 | 𝐆𝐎𝐋𝐃𝐄𝐍 𝐏𝐇𝐄𝐎𝐍𝐈𝐗 𝐖𝐈𝐍𝐒 𝐅𝐎𝐎𝐓𝐁𝐀𝐋𝐋 𝐒𝐂𝐎𝐑𝐈𝐍𝐆 𝟐-𝟏 𝐀𝐆𝐀𝐈𝐍𝐒𝐓 𝐑𝐄𝐃 𝐌𝐈𝐆𝐇𝐓𝐘 𝐄𝐀𝐆𝐋𝐄𝐒\r\nAs the football game started, the audience voices echoed through the oval ground of Quirino State University (Diffun). It filled the air with a deep sense of teamwork, determination, and skillful strategies.\r\nThe Golden Phoenix team, led by Coach William Sabug Jr., whose guidance and strategic planning played a vital role throughout the championship game. Under his leadership, the game went smoothly and showed unity, collaboration, and a strong competitive spirit that helps the team to win.\r\nThe CITCS players consisting of Reymark Sibayan, Edward Binuya, Jhon Viel Guillermo, Jerick Ralph Castillo, Christian James Malaque, Jhon Paul De Guzman, Olzen Melendez, Kimi Izengard Masangcay, Mark Felip Ramos, Ahrun Nagarajan and Mark Adrian, secured a 2-1 win against Red Mighty Eagle. Through their relentless effort, each player has a role to defense their teams.\r\nWin or Lose, Both teams highlights sportsmanship, resilience, goal-driven, and strategic friendly game, making the championship game to become an unforgettable experience.\r\nby: Andrea Del Rosario', 'gallery_image/CHAMPP_1771178406716_1771822751384.jpg', '2026-01-23', 'Football game', 1, '2026-02-15 18:00:06', '2026-02-23 04:59:11'),
(12, '𝐈𝐍𝐓𝐑𝐀𝐌𝐔𝐑𝐀𝐋𝐒 𝟐𝟎𝟐𝟔 || 𝐃𝐀𝐘 𝟏', 'Day 1 of Intramurals 2026 officially began with an inspiring display of talent, dedication, and confidence. Our cheerdancers and pageant candidates proudly showcased and shared their skills, giving their best performances on stage. Their hard work, discipline, and passion set the tone for the entire event, reminding us that Intramurals is not only about competition, but also about unity, creativity, and excellence.', 'gallery_image/CITCSeans_1771822324487.jpg', '2026-01-21', 'CITCS Cheerdancer', 1, '2026-02-15 18:04:04', '2026-02-23 04:52:04');

-- --------------------------------------------------------

--
-- Table structure for table `organizations`
--

CREATE TABLE `organizations` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `position` varchar(255) NOT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `organization_members`
--

CREATE TABLE `organization_members` (
  `id` bigint(20) NOT NULL,
  `section_id` bigint(20) DEFAULT NULL,
  `position` varchar(255) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `organization_officers`
--

CREATE TABLE `organization_officers` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `position` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `organization_assigned` varchar(100) NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `organization_officers`
--

INSERT INTO `organization_officers` (`id`, `name`, `position`, `description`, `organization_assigned`, `image_path`, `created_at`, `updated_at`) VALUES
(7, 'ANTONIO, ELIZABETH D.', 'Batch Adviser, Second Year (Sections A, B & C)', '•	IT Laboratory Assistant / Computer Technician\r\n•	Coordinator, Ecological Solid Waste Management', 'Faculty', 'Organization/female_1771912547650_97843.png', '2026-02-24 05:55:47', '2026-02-24 05:55:47'),
(8, 'ANTONIO, ROMAR B.', 'Program Secretary', NULL, 'Faculty', 'Organization/men_1771913762351_727518.png', '2026-02-24 06:15:51', '2026-02-24 06:16:02'),
(9, 'DULDULAO, JAY-R R.', 'Program Chairperson', NULL, 'Faculty', 'Organization/men_1771913827838_793616.png', '2026-02-24 06:17:07', '2026-02-24 06:17:07'),
(10, 'ESPALDON, ROSALINDA N.', 'Focal Person, DICT', '•	JPCS Adviser', 'Faculty', 'Organization/female_1771913894693_699593.png', '2026-02-24 06:18:14', '2026-02-24 06:18:14');

-- --------------------------------------------------------

--
-- Table structure for table `organization_sections`
--

CREATE TABLE `organization_sections` (
  `id` bigint(20) NOT NULL,
  `section_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `research`
--

CREATE TABLE `research` (
  `id` bigint(20) NOT NULL,
  `title` varchar(255) NOT NULL,
  `abstract` longtext NOT NULL,
  `methodology` longtext DEFAULT NULL,
  `program` enum('BSIT','BSOA') NOT NULL,
  `role` enum('faculty','student') NOT NULL,
  `research_type` enum('capstone','thesis') NOT NULL,
  `year` year(4) NOT NULL,
  `approval_status` enum('pending','approved','rejected') DEFAULT 'pending',
  `adviser_panel` varchar(255) DEFAULT NULL,
  `students` text DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `created_by` bigint(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `research`
--

INSERT INTO `research` (`id`, `title`, `abstract`, `methodology`, `program`, `role`, `research_type`, `year`, `approval_status`, `adviser_panel`, `students`, `file_path`, `image_path`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'WEB-BASED VIRTUAL TOUR PLATFORM FOR QSU CABARROGUIS AND MADDELA CAMPUSES', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus. Suspendisse lectus tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. Cras elementum ultrices diam. Maecenas ligula massa, varius a, semper congue, euismod non, mi. Proin porttitor, orci nec nonummy molestie, enim est eleifend mi, non fermentum diam nisl sit amet erat. Duis semper.\r\n\r\nDuis arcu massa, scelerisque vitae, consequat in, pretium a, enim. Pellentesque congue. Ut in risus volutpat libero pharetra tempor. Cras vestibulum bibendum augue. Praesent egestas leo in pede. Praesent blandit odio eu enim. Pellentesque sed dui ut augue blandit sodales.\r\n\r\nVestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Aliquam nibh. Mauris ac mauris sed pede pellentesque fermentum. Maecenas adipiscing ante non diam sodales hendrerit.\r\n\r\nUt velit mauris, egestas sed, gravida nec, ornare ut, mi. Aenean ut orci vel massa suscipit pulvinar. Nulla sollicitudin. Fusce varius, ligula non tempus aliquam, nunc turpis ullamcorper nibh, in tempus sapien eros vitae ligula. Pellentesque rhoncus nunc et augue. Integer id felis. Curabitur aliquet pellentesque diam.\r\n\r\nInteger quis metus vitae elit lobortis egestas. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Morbi vel erat non mauris convallis vehicula. Nulla et sapien. Integer tortor tellus, aliquam faucibus, convallis id, congue eu, quam. Mauris ullamcorper felis vitae erat.\r\n\r\nProin feugiat, augue non elementum posuere, metus purus iaculis lectus, et tristique ligula justo vitae magna. Aliquam convallis sollicitudin purus. Praesent aliquam, enim at fermentum mollis, ligula massa adipiscing nisl, ac euismod nibh nisl eu lectus. Fusce vulputate sem at sapien.\r\n\r\nVivamus leo. Aliquam euismod libero eu enim. Nulla nec felis sed leo placerat imperdiet. Aenean suscipit nulla in justo. Suspendisse cursus rutrum augue. Nulla tincidunt tincidunt mi.\r\n\r\nCurabitur iaculis, lorem vel rhoncus faucibus, felis magna fermentum augue, et ultricies lacus lorem varius purus. Curabitur eu amet. Quisque id odio. Praesent venenatis metus at tortor pulvinar varius. Sed cursus turpis vitae tortor.\r\n\r\nDonec posuere vulputate arcu. Phasellus accumsan cursus velit. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Sed aliquam, nisi quis porttitor congue, elit erat euismod orci, ac placerat dolor lectus quis orci.\r\n\r\nPhasellus consectetuer vestibulum elit. Aenean tellus metus, bibendum sed, posuere ac, mattis non, nunc. Vestibulum fringilla pede sit amet augue. In turpis. Pellentesque posuere. Praesent turpis.\r\n\r\nAenean posuere, tortor sed cursus feugiat, nunc augue blandit nunc, eu sollicitudin urna dolor sagittis lacus. Donec elit libero, sodales nec, volutpat a, suscipit non, turpis. Nullam sagittis. Suspendisse pulvinar, augue ac venenatis condimentum, sem libero volutpat nibh, nec pellentesque velit pede quis nunc.', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus. Suspendisse lectus tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. Cras elementum ultrices diam. Maecenas ligula massa, varius a, semper congue, euismod non, mi. Proin porttitor, orci nec nonummy molestie, enim est eleifend mi, non fermentum diam nisl sit amet erat. Duis semper.\r\n\r\nDuis arcu massa, scelerisque vitae, consequat in, pretium a, enim. Pellentesque congue. Ut in risus volutpat libero pharetra tempor. Cras vestibulum bibendum augue. Praesent egestas leo in pede. Praesent blandit odio eu enim. Pellentesque sed dui ut augue blandit sodales.\r\n\r\nVestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Aliquam nibh. Mauris ac mauris sed pede pellentesque fermentum. Maecenas adipiscing ante non diam sodales hendrerit.\r\n\r\nUt velit mauris, egestas sed, gravida nec, ornare ut, mi. Aenean ut orci vel massa suscipit pulvinar. Nulla sollicitudin. Fusce varius, ligula non tempus aliquam, nunc turpis ullamcorper nibh, in tempus sapien eros vitae ligula. Pellentesque rhoncus nunc et augue. Integer id felis. Curabitur aliquet pellentesque diam.\r\n\r\nInteger quis metus vitae elit lobortis egestas. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Morbi vel erat non mauris convallis vehicula. Nulla et sapien. Integer tortor tellus, aliquam faucibus, convallis id, congue eu, quam. Mauris ullamcorper felis vitae erat.\r\n\r\nProin feugiat, augue non elementum posuere, metus purus iaculis lectus, et tristique ligula justo vitae magna. Aliquam convallis sollicitudin purus. Praesent aliquam, enim at fermentum mollis, ligula massa adipiscing nisl, ac euismod nibh nisl eu lectus. Fusce vulputate sem at sapien.\r\n\r\nVivamus leo. Aliquam euismod libero eu enim. Nulla nec felis sed leo placerat imperdiet. Aenean suscipit nulla in justo. Suspendisse cursus rutrum augue. Nulla tincidunt tincidunt mi.\r\n\r\nCurabitur iaculis, lorem vel rhoncus faucibus, felis magna fermentum augue, et ultricies lacus lorem varius purus. Curabitur eu amet. Quisque id odio. Praesent venenatis metus at tortor pulvinar varius. Sed cursus turpis vitae tortor.\r\n\r\nDonec posuere vulputate arcu. Phasellus accumsan cursus velit. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Sed aliquam, nisi quis porttitor congue, elit erat euismod orci, ac placerat dolor lectus quis orci.\r\n\r\nPhasellus consectetuer vestibulum elit. Aenean tellus metus, bibendum sed, posuere ac, mattis non, nunc. Vestibulum fringilla pede sit amet augue. In turpis. Pellentesque posuere. Praesent turpis.\r\n\r\nAenean posuere, tortor sed cursus feugiat, nunc augue blandit nunc, eu sollicitudin urna dolor sagittis lacus. Donec elit libero, sodales nec, volutpat a, suscipit non, turpis. Nullam sagittis. Suspendisse pulvinar, augue ac venenatis condimentum, sem libero volutpat nibh, nec pellentesque velit pede quis nunc.', 'BSOA', 'student', 'capstone', '2025', 'approved', NULL, NULL, 'VIRTUAL_TOUR_1770971834428.pdf', '/MADDELA_LIBRARY_1770971834430.jpg', 1, '2026-02-13 06:20:23', '2026-02-22 16:17:08'),
(2, 'Legal Connect: Appointment and consultation System', 'An abstract should be viewed as a mini-version of the project design. The Abstract should provide a brief summary of each of the main section of the study: Introduction, Methodology, Data Presentation and Analysis and Conclusion.\r\n\r\nNot more than one page. You need to summarize everything in one page what your project is all about. The abstract will give an overview of the project. The abstract must be written well in order to arouse the interest of the reader for him/her to continue reading your\r\n project. Please discuss this with your adviser.', 'An abstract should be viewed as a mini-version of the project design. The Abstract should provide a brief summary of each of the main section of the study: Introduction, Methodology, Data Presentation and Analysis and Conclusion.\r\n\r\nNot more than one page. You need to summarize everything in one page what your project is all about. The abstract will give an overview of the project. The abstract must be written well in order to arouse the interest of the reader for him/her to continue reading your\r\n project. Please discuss this with your adviser.', 'BSIT', 'student', 'capstone', '2026', 'approved', NULL, NULL, 'LEGAL-CONNECT-CAPSTONE-2_1771398397385.pdf', '/c9ef00bb-f95e-4172-b390-fde77c321de8_1771398397402.jpg', 1, '2026-02-18 07:06:37', '2026-02-22 16:17:04');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('super_admin','admin','editor','faculty','student') NOT NULL,
  `program` enum('BSIT','BSOA') DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `program`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'CITCS Admin', 'citcsinfo2026@gmail.com', '717d6ec52ab3f64511955ee8df0402e10018eeaf807178eb86a0c91545e96344', 'super_admin', 'BSIT', 1, '2026-02-12 07:32:36', '2026-02-22 14:11:11');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `achievements`
--
ALTER TABLE `achievements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `extensions`
--
ALTER TABLE `extensions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `organizations`
--
ALTER TABLE `organizations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `organization_members`
--
ALTER TABLE `organization_members`
  ADD PRIMARY KEY (`id`),
  ADD KEY `section_id` (`section_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `organization_officers`
--
ALTER TABLE `organization_officers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `organization_sections`
--
ALTER TABLE `organization_sections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `research`
--
ALTER TABLE `research`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `achievements`
--
ALTER TABLE `achievements`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `extensions`
--
ALTER TABLE `extensions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `organizations`
--
ALTER TABLE `organizations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `organization_members`
--
ALTER TABLE `organization_members`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `organization_officers`
--
ALTER TABLE `organization_officers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `organization_sections`
--
ALTER TABLE `organization_sections`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `research`
--
ALTER TABLE `research`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `announcements`
--
ALTER TABLE `announcements`
  ADD CONSTRAINT `announcements_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `extensions`
--
ALTER TABLE `extensions`
  ADD CONSTRAINT `extensions_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `gallery`
--
ALTER TABLE `gallery`
  ADD CONSTRAINT `gallery_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `organization_members`
--
ALTER TABLE `organization_members`
  ADD CONSTRAINT `organization_members_ibfk_1` FOREIGN KEY (`section_id`) REFERENCES `organization_sections` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `organization_members_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `research`
--
ALTER TABLE `research`
  ADD CONSTRAINT `research_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
