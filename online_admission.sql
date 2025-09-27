-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 09, 2025 at 09:13 AM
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
-- Database: `online_admission`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `city` varchar(255) DEFAULT NULL,
  `email_id` varchar(255) DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `mobile_no` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `pincode` varchar(255) DEFAULT NULL,
  `street` varchar(255) DEFAULT NULL,
  `user_name` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `city`, `email_id`, `first_name`, `last_name`, `mobile_no`, `password`, `pincode`, `street`, `user_name`) VALUES
(1, 'bhubaneshwar', 'admin@gmail.com', 'admin', 'admin', '1234567890', 'admin', '751001', 'Bhubanesgwar', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `applied_college`
--

CREATE TABLE `applied_college` (
  `id` int(11) NOT NULL,
  `allotment_status` varchar(255) DEFAULT NULL,
  `college_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `applied_college`
--

INSERT INTO `applied_college` (`id`, `allotment_status`, `college_id`, `student_id`) VALUES
(1, 'Selected', 1, 1),
(2, 'PENDING', 2, 1),
(3, 'PENDING', 3, 3),
(4, 'Selected', 2, 3),
(5, 'Selected', 37, 5),
(6, 'PENDING', 6, 5),
(7, 'PENDING', 2, 5);

-- --------------------------------------------------------

--
-- Table structure for table `college`
--

CREATE TABLE `college` (
  `id` int(11) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `available_seat` int(11) NOT NULL,
  `code` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `is_seat_full` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `phone_no` varchar(255) DEFAULT NULL,
  `total_seat` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `college`
--

INSERT INTO `college` (`id`, `address`, `available_seat`, `code`, `email`, `is_seat_full`, `location`, `name`, `password`, `phone_no`, `total_seat`) VALUES
(1, 'Silicon Institute of Technology, Odisha', 30, '1', 'Silicon Institute of Technology@gmail.com', '22', 'Odisha', 'Silicon Institute of Technology', 'Silicon', '5665023164', 50),
(2, 'Biju Patnaik University of Technology, Rourkela', 49, '2', 'Biju Patnaik University of Technology@gmail.com', '23', 'Rourkela', 'Biju Patnaik University of Technology', 'Biju', '4570842138', 120),
(3, 'Dharanidhar University, Keonjhar', 43, '3', 'Dharanidhar University@gmail.com', '49', 'Keonjhar', 'Dharanidhar University', 'Dharanidhar', '5859141504', 80),
(4, 'Fakir Mohan University, Balasore', 42, '4', 'Fakir Mohan University@gmail.com', '29', 'Balasore', 'Fakir Mohan University', 'Fakir', '5583181414', 90),
(5, 'Gangadhar Meher University, Sambalpur', 33, '5', 'Gangadhar Meher University@gmail.com', '43', 'Sambalpur', 'Gangadhar Meher University', 'Gangadhar', '0338482866', 110),
(6, 'IIIT Bhubaneswar, Bhubaneswar', 49, '6', 'IIIT Bhubaneswar@gmail.com', '30', 'Bhubaneswar', 'IIIT Bhubaneswar', 'IIIT', '4942870396', 150),
(7, 'Khallikote Unitary University, Brahmapur', 33, '7', 'Khallikote Unitary University@gmail.com', '20', 'Brahmapur', 'Khallikote Unitary University', 'Khallikote', '3698903688', 95),
(8, 'Madhusudan Law University, Cuttack', 28, '8', 'Madhusudan Law University@gmail.com', '6', 'Cuttack', 'Madhusudan Law University', 'Madhusudan', '3665907563', 70),
(9, 'National Law University Odisha, Cuttack', 25, '9', 'National Law University Odisha@gmail.com', '19', 'Cuttack', 'National Law University Odisha', 'National', '7232827057', 80),
(10, 'Kalahandi University, Bhawanipatna', 49, '10', 'Kalahandi University@gmail.com', '28', 'Bhawanipatna', 'Kalahandi University', 'Kalahandi', '5166412904', 85),
(11, 'Maharaja Sriram Chandra Bhanja Deo University, Baripada', 30, '11', 'Maharaja Sriram Chandra Bhanja Deo University@gmail.com', '30', 'Baripada', 'Maharaja Sriram Chandra Bhanja Deo University', 'Maharaja', '4133583655', 100),
(12, 'Odisha State Open University, Sambalpur', 44, '12', 'Odisha State Open University@gmail.com', '17', 'Sambalpur', 'Odisha State Open University', 'Odisha', '5168679873', 120),
(13, 'Odisha University of Agriculture and Technology, Bhubaneswar', 50, '13', 'Odisha University of Agriculture and Technology@gmail.com', '41', 'Bhubaneswar', 'Odisha University of Agriculture and Technology', 'Odisha', '3442648708', 130),
(14, 'Odisha University of Health Sciences, Bhubaneswar', 37, '14', 'Odisha University of Health Sciences@gmail.com', '5', 'Bhubaneswar', 'Odisha University of Health Sciences', 'Odisha', '1707204227', 140),
(15, 'Odisha University of Technology and Research, Bhubaneswar', 46, '15', 'Odisha University of Technology and Research@gmail.com', '48', 'Bhubaneswar', 'Odisha University of Technology and Research', 'Odisha', '8208075322', 100),
(16, 'Rajendra University, Balangir', 39, '16', 'Rajendra University@gmail.com', '27', 'Balangir', 'Rajendra University', 'Rajendra', '5918764235', 95),
(17, 'Rama Devi Women\'s University, Bhubaneswar', 36, '17', 'Rama Devi Women\'s University@gmail.com', '38', 'Bhubaneswar', 'Rama Devi Women\'s University', 'Rama', '4969595517', 110),
(18, 'Ravenshaw University, Cuttack', 46, '18', 'Ravenshaw University@gmail.com', '9', 'Cuttack', 'Ravenshaw University', 'Ravenshaw', '7091685186', 120),
(19, 'Sambalpur University, Burla', 38, '19', 'Sambalpur University@gmail.com', '30', 'Burla', 'Sambalpur University', 'Sambalpur', '0549639687', 125),
(20, 'Shri Jagannath Sanskrit Vishvavidayalaya, Puri', 32, '20', 'Shri Jagannath Sanskrit Vishvavidayalaya@gmail.com', '21', 'Puri', 'Shri Jagannath Sanskrit Vishvavidayalaya', 'Shri', '1473143185', 90),
(21, 'Utkal University, Bhubaneswar', 28, '21', 'Utkal University@gmail.com', '15', 'Bhubaneswar', 'Utkal University', 'Utkal', '5716797174', 135),
(22, 'Utkal University of Culture, Bhubaneswar', 24, '22', 'Utkal University of Culture@gmail.com', '9', 'Bhubaneswar', 'Utkal University of Culture', 'Utkal', '4164556622', 105),
(23, 'Veer Surendra Sai University of Technology, Burla', 47, '23', 'Veer Surendra Sai University of Technology@gmail.com', '47', 'Burla', 'Veer Surendra Sai University of Technology', 'Veer', '3672391896', 115),
(24, 'Vikram Deb University, Jeypore', 49, '24', 'Vikram Deb University@gmail.com', '9', 'Jeypore', 'Vikram Deb University', 'Vikram', '5868289923', 100),
(25, 'Kalinga Institute of Industrial Technology, Bhubaneswar', 24, '25', 'Kalinga Institute of Industrial Technology@gmail.com', '3', 'Bhubaneswar', 'Kalinga Institute of Industrial Technology', 'Kalinga', '8324274232', 180),
(26, 'Kalinga Institute of Social Sciences, Bhubaneswar', 48, '26', 'Kalinga Institute of Social Sciences@gmail.com', '36', 'Bhubaneswar', 'Kalinga Institute of Social Sciences', 'Kalinga', '4016501702', 200),
(27, 'Siksha \"O\" Anusandhan, Bhubaneswar', 22, '27', 'Siksha \"O\" Anusandhan@gmail.com', '21', 'Bhubaneswar', 'Siksha \"O\" Anusandhan', 'Siksha', '5109686120', 150),
(28, 'AIPH University, Bhubaneswar', 41, '28', 'AIPH University@gmail.com', '46', 'Bhubaneswar', 'AIPH University', 'AIPH', '3498925802', 160),
(29, 'ASBM University, Bhubaneswar', 26, '29', 'ASBM University@gmail.com', '17', 'Bhubaneswar', 'ASBM University', 'ASBM', '2165570959', 170),
(30, 'Birla Global University, Bhubaneswar', 20, '30', 'Birla Global University@gmail.com', '45', 'Bhubaneswar', 'Birla Global University', 'Birla', '0331077697', 190),
(31, 'C. V. Raman Global University, Bhubaneswar', 31, '31', 'C. V. Raman Global University@gmail.com', '23', 'Bhubaneswar', 'C. V. Raman Global University', 'C.', '5158675913', 175),
(32, 'Centurion University of Technology & Management, Bhubaneswar', 46, '32', 'Centurion University of Technology & Management@gmail.com', '29', 'Bhubaneswar', 'Centurion University of Technology & Management', 'Centurion', '4800146785', 155),
(33, 'DRIEMS University, Cuttack', 23, '33', 'DRIEMS University@gmail.com', '27', 'Cuttack', 'DRIEMS University', 'DRIEMS', '8524706492', 165),
(34, 'GIET University, Gunupur, Gunupur', 50, '34', 'GIET University, Gunupur@gmail.com', '47', 'Gunupur', 'GIET University, Gunupur', 'GIET', '8223092414', 145),
(35, 'Jagadguru Kripalu University, Cuttack', 38, '35', 'Jagadguru Kripalu University@gmail.com', '5', 'Cuttack', 'Jagadguru Kripalu University', 'Jagadguru', '5541342902', 130),
(36, 'Sri Sri University,, Cuttack', 22, '36', 'Sri Sri University,@gmail.com', '28', 'Cuttack', 'Sri Sri University,', 'Sri', '3037437575', 140),
(37, ' bbsr', 9, '1001', 'seeree@gmail.com', 'No', ' bbsr', 'Seeree', 'seeree', '845685220', 10),
(38, ' bbsr', 200, '56', 't@gmail.com', 'No', ' bbsr', 'TRIDENT', 't12345', '5464654646', 200);

-- --------------------------------------------------------

--
-- Table structure for table `college_available_course`
--

CREATE TABLE `college_available_course` (
  `id` int(11) NOT NULL,
  `college_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `college_available_course`
--

INSERT INTO `college_available_course` (`id`, `college_id`, `course_id`) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5),
(6, 6, 1),
(7, 7, 2),
(8, 8, 3),
(9, 9, 4),
(10, 10, 5),
(11, 11, 1),
(12, 12, 2),
(13, 13, 3),
(14, 14, 4),
(15, 15, 5),
(16, 16, 1),
(17, 17, 2),
(18, 18, 3),
(19, 19, 4),
(20, 20, 5),
(21, 21, 1),
(22, 22, 2),
(23, 23, 3),
(24, 24, 4),
(25, 25, 5),
(26, 1, 1),
(27, 2, 2),
(28, 3, 3),
(29, 4, 4),
(30, 5, 5),
(31, 6, 1),
(32, 7, 2),
(33, 8, 3),
(34, 9, 4),
(35, 10, 5),
(36, 11, 1),
(37, 12, 2),
(38, 13, 3),
(39, 14, 4),
(40, 15, 5),
(41, 16, 1),
(42, 17, 2),
(43, 18, 3),
(44, 19, 4),
(45, 20, 5),
(46, 21, 1),
(47, 22, 2),
(48, 23, 3),
(49, 24, 4),
(50, 25, 5),
(51, 1, 1),
(52, 2, 2),
(53, 3, 3),
(54, 4, 4),
(55, 5, 5),
(56, 6, 1),
(57, 7, 2),
(58, 8, 3),
(59, 9, 4),
(60, 10, 5),
(61, 11, 1),
(62, 12, 2),
(63, 13, 3),
(64, 14, 4),
(65, 15, 5),
(66, 16, 1),
(67, 17, 2),
(68, 18, 3),
(69, 19, 4),
(70, 20, 5),
(71, 21, 1),
(72, 22, 2),
(73, 23, 3),
(74, 24, 4),
(75, 25, 5),
(76, 1, 1),
(77, 2, 2),
(78, 3, 3),
(79, 4, 4),
(80, 5, 5),
(81, 6, 1),
(82, 7, 2),
(83, 8, 3),
(84, 9, 4),
(85, 10, 5),
(86, 11, 1),
(87, 12, 2),
(88, 13, 3),
(89, 14, 4),
(90, 15, 5),
(91, 16, 1),
(92, 17, 2),
(93, 18, 3),
(94, 19, 4),
(95, 20, 5),
(96, 21, 1),
(97, 22, 2),
(98, 23, 3),
(99, 24, 4),
(100, 25, 5),
(101, 1, 1),
(102, 2, 2),
(103, 3, 3),
(104, 4, 4),
(105, 5, 5),
(106, 6, 1),
(107, 7, 2),
(108, 8, 3),
(109, 9, 4),
(110, 10, 5),
(111, 11, 1),
(112, 12, 2),
(113, 13, 3),
(114, 14, 4),
(115, 15, 5),
(116, 16, 1),
(117, 17, 2),
(118, 18, 3),
(119, 19, 4),
(120, 20, 5),
(121, 21, 1),
(122, 22, 2),
(123, 23, 3),
(124, 24, 4),
(125, 25, 5),
(126, 1, 1),
(127, 2, 2),
(128, 3, 3),
(129, 4, 4),
(130, 5, 5),
(131, 6, 1),
(132, 7, 2),
(133, 8, 3),
(134, 9, 4),
(135, 10, 5),
(136, 11, 1),
(137, 12, 2),
(138, 13, 3),
(139, 14, 4),
(140, 15, 5),
(141, 16, 1),
(142, 17, 2),
(143, 18, 3),
(144, 19, 4),
(145, 20, 5),
(146, 21, 1),
(147, 22, 2),
(148, 23, 3),
(149, 24, 4),
(150, 25, 5),
(151, 1, 1),
(152, 2, 2),
(153, 3, 3),
(154, 4, 4),
(155, 5, 5),
(156, 6, 1),
(157, 7, 2),
(158, 8, 3),
(159, 9, 4),
(160, 10, 5),
(161, 11, 1),
(162, 12, 2),
(163, 13, 3),
(164, 14, 4),
(165, 15, 5),
(166, 16, 1),
(167, 17, 2),
(168, 18, 3),
(169, 19, 4),
(170, 20, 5),
(171, 21, 1),
(172, 22, 2),
(173, 23, 3),
(174, 24, 4),
(175, 25, 5),
(176, 1, 1),
(177, 2, 2),
(178, 3, 3),
(179, 4, 4),
(180, 5, 5),
(181, 6, 1),
(182, 7, 2),
(183, 8, 3),
(184, 9, 4),
(185, 10, 5),
(186, 11, 1),
(187, 12, 2),
(188, 13, 3),
(189, 14, 4),
(190, 15, 5),
(191, 16, 1),
(192, 17, 2),
(193, 18, 3),
(194, 19, 4),
(195, 20, 5),
(196, 21, 1),
(197, 22, 2),
(198, 23, 3),
(199, 24, 4),
(200, 25, 5),
(201, 1, 1),
(202, 2, 2),
(203, 3, 3),
(204, 4, 4),
(205, 5, 5),
(206, 6, 1),
(207, 7, 2),
(208, 8, 3),
(209, 9, 4),
(210, 10, 5),
(211, 11, 1),
(212, 12, 2),
(213, 13, 3),
(214, 14, 4),
(215, 15, 5),
(216, 16, 1),
(217, 17, 2),
(218, 18, 3),
(219, 19, 4),
(220, 20, 5),
(221, 21, 1),
(222, 22, 2),
(223, 23, 3),
(224, 24, 4),
(225, 25, 5),
(226, 1, 1),
(227, 2, 2),
(228, 3, 3),
(229, 4, 4),
(230, 5, 5),
(231, 6, 1),
(232, 7, 2),
(233, 8, 3),
(234, 9, 4),
(235, 10, 5),
(236, 11, 1),
(237, 12, 2),
(238, 13, 3),
(239, 14, 4),
(240, 15, 5),
(241, 16, 1),
(242, 17, 2),
(243, 18, 3),
(244, 19, 4),
(245, 20, 5),
(246, 21, 1),
(247, 22, 2),
(248, 23, 3),
(249, 24, 4),
(250, 25, 5),
(251, 1, 1),
(252, 2, 2),
(253, 3, 3),
(254, 4, 4),
(255, 5, 5),
(256, 6, 1),
(257, 7, 2),
(258, 8, 3),
(259, 9, 4),
(260, 10, 5),
(261, 11, 1),
(262, 12, 2),
(263, 13, 3),
(264, 14, 4),
(265, 15, 5),
(266, 16, 1),
(267, 17, 2),
(268, 18, 3),
(269, 19, 4),
(270, 20, 5),
(271, 21, 1),
(272, 22, 2),
(273, 23, 3),
(274, 24, 4),
(275, 25, 5),
(276, 1, 1),
(277, 2, 2),
(278, 3, 3),
(279, 4, 4),
(280, 5, 5),
(281, 6, 1),
(282, 7, 2),
(283, 8, 3),
(284, 9, 4),
(285, 10, 5),
(286, 11, 1),
(287, 12, 2),
(288, 13, 3),
(289, 14, 4),
(290, 15, 5),
(291, 16, 1),
(292, 17, 2),
(293, 18, 3),
(294, 19, 4),
(295, 20, 5),
(296, 21, 1),
(297, 22, 2),
(298, 23, 3),
(299, 24, 4),
(300, 25, 5),
(301, 1, 1),
(302, 2, 2),
(303, 3, 3),
(304, 4, 4),
(305, 5, 5),
(306, 6, 1),
(307, 7, 2),
(308, 8, 3),
(309, 9, 4),
(310, 10, 5),
(311, 11, 1),
(312, 12, 2),
(313, 13, 3),
(314, 14, 4),
(315, 15, 5),
(316, 16, 1),
(317, 17, 2),
(318, 18, 3),
(319, 19, 4),
(320, 20, 5),
(321, 21, 1),
(322, 22, 2),
(323, 23, 3),
(324, 24, 4),
(325, 25, 5),
(326, 1, 1),
(327, 2, 2),
(328, 3, 3),
(329, 4, 4),
(330, 5, 5),
(331, 6, 1),
(332, 7, 2),
(333, 8, 3),
(334, 9, 4),
(335, 10, 5),
(336, 11, 1),
(337, 12, 2),
(338, 13, 3),
(339, 14, 4),
(340, 15, 5),
(341, 16, 1),
(342, 17, 2),
(343, 18, 3),
(344, 19, 4),
(345, 20, 5),
(346, 21, 1),
(347, 22, 2),
(348, 23, 3),
(349, 24, 4),
(350, 25, 5),
(351, 1, 1),
(352, 2, 2),
(353, 3, 3),
(354, 4, 4),
(355, 5, 5),
(356, 6, 1),
(357, 7, 2),
(358, 8, 3),
(359, 9, 4),
(360, 10, 5),
(361, 11, 1),
(362, 12, 2),
(363, 13, 3),
(364, 14, 4),
(365, 15, 5),
(366, 16, 1),
(367, 17, 2),
(368, 18, 3),
(369, 19, 4),
(370, 20, 5),
(371, 21, 1),
(372, 22, 2),
(373, 23, 3),
(374, 24, 4),
(375, 25, 5),
(376, 1, 1),
(377, 2, 2),
(378, 3, 3),
(379, 4, 4),
(380, 5, 5),
(381, 6, 1),
(382, 7, 2),
(383, 8, 3),
(384, 9, 4),
(385, 10, 5),
(386, 11, 1),
(387, 12, 2),
(388, 13, 3),
(389, 14, 4),
(390, 15, 5),
(391, 16, 1),
(392, 17, 2),
(393, 18, 3),
(394, 19, 4),
(395, 20, 5),
(396, 21, 1),
(397, 22, 2),
(398, 23, 3),
(399, 24, 4),
(400, 25, 5),
(401, 1, 1),
(402, 2, 2),
(403, 3, 3),
(404, 4, 4),
(405, 5, 5),
(406, 6, 1),
(407, 7, 2),
(408, 8, 3),
(409, 9, 4),
(410, 10, 5),
(411, 11, 1),
(412, 12, 2),
(413, 13, 3),
(414, 14, 4),
(415, 15, 5),
(416, 16, 1),
(417, 17, 2),
(418, 18, 3),
(419, 19, 4),
(420, 20, 5),
(421, 21, 1),
(422, 22, 2),
(423, 23, 3),
(424, 24, 4),
(425, 25, 5),
(426, 1, 1),
(427, 2, 2),
(428, 3, 3),
(429, 4, 4),
(430, 5, 5),
(431, 6, 1),
(432, 7, 2),
(433, 8, 3),
(434, 9, 4),
(435, 10, 5),
(436, 11, 1),
(437, 12, 2),
(438, 13, 3),
(439, 14, 4),
(440, 15, 5),
(441, 16, 1),
(442, 17, 2),
(443, 18, 3),
(444, 19, 4),
(445, 20, 5),
(446, 21, 1),
(447, 22, 2),
(448, 23, 3),
(449, 24, 4),
(450, 25, 5),
(451, 1, 1),
(452, 2, 2),
(453, 3, 3),
(454, 4, 4),
(455, 5, 5),
(456, 6, 1),
(457, 7, 2),
(458, 8, 3),
(459, 9, 4),
(460, 10, 5),
(461, 11, 1),
(462, 12, 2),
(463, 13, 3),
(464, 14, 4),
(465, 15, 5),
(466, 16, 1),
(467, 17, 2),
(468, 18, 3),
(469, 19, 4),
(470, 20, 5),
(471, 21, 1),
(472, 22, 2),
(473, 23, 3),
(474, 24, 4),
(475, 25, 5),
(476, 1, 1),
(477, 2, 2),
(478, 3, 3),
(479, 4, 4),
(480, 5, 5),
(481, 6, 1),
(482, 7, 2),
(483, 8, 3),
(484, 9, 4),
(485, 10, 5),
(486, 11, 1),
(487, 12, 2),
(488, 13, 3),
(489, 14, 4),
(490, 15, 5),
(491, 16, 1),
(492, 17, 2),
(493, 18, 3),
(494, 19, 4),
(495, 20, 5),
(496, 21, 1),
(497, 22, 2),
(498, 23, 3),
(499, 24, 4),
(500, 25, 5),
(501, 1, 1),
(502, 2, 2),
(503, 3, 3),
(504, 4, 4),
(505, 5, 5),
(506, 6, 1),
(507, 7, 2),
(508, 8, 3),
(509, 9, 4),
(510, 10, 5),
(511, 11, 1),
(512, 12, 2),
(513, 13, 3),
(514, 14, 4),
(515, 15, 5),
(516, 16, 1),
(517, 17, 2),
(518, 18, 3),
(519, 19, 4),
(520, 20, 5),
(521, 21, 1),
(522, 22, 2),
(523, 23, 3),
(524, 24, 4),
(525, 25, 5),
(526, 1, 1),
(527, 2, 2),
(528, 3, 3),
(529, 4, 4),
(530, 5, 5),
(531, 6, 1),
(532, 7, 2),
(533, 8, 3),
(534, 9, 4),
(535, 10, 5),
(536, 11, 1),
(537, 12, 2),
(538, 13, 3),
(539, 14, 4),
(540, 15, 5),
(541, 16, 1),
(542, 17, 2),
(543, 18, 3),
(544, 19, 4),
(545, 20, 5),
(546, 21, 1),
(547, 22, 2),
(548, 23, 3),
(549, 24, 4),
(550, 25, 5),
(551, 1, 1),
(552, 2, 2),
(553, 3, 3),
(554, 4, 4),
(555, 5, 5),
(556, 6, 1),
(557, 7, 2),
(558, 8, 3),
(559, 9, 4),
(560, 10, 5),
(561, 11, 1),
(562, 12, 2),
(563, 13, 3),
(564, 14, 4),
(565, 15, 5),
(566, 16, 1),
(567, 17, 2),
(568, 18, 3),
(569, 19, 4),
(570, 20, 5),
(571, 21, 1),
(572, 22, 2),
(573, 23, 3),
(574, 24, 4),
(575, 25, 5),
(576, 1, 1),
(577, 2, 2),
(578, 3, 3),
(579, 4, 4),
(580, 5, 5),
(581, 6, 1),
(582, 7, 2),
(583, 8, 3),
(584, 9, 4),
(585, 10, 5),
(586, 11, 1),
(587, 12, 2),
(588, 13, 3),
(589, 14, 4),
(590, 15, 5),
(591, 16, 1),
(592, 17, 2),
(593, 18, 3),
(594, 19, 4),
(595, 20, 5),
(596, 21, 1),
(597, 22, 2),
(598, 23, 3),
(599, 24, 4),
(600, 25, 5),
(601, 1, 1),
(602, 2, 2),
(603, 3, 3),
(604, 4, 4),
(605, 5, 5),
(606, 6, 1),
(607, 7, 2),
(608, 8, 3),
(609, 9, 4),
(610, 10, 5),
(611, 11, 1),
(612, 12, 2),
(613, 13, 3),
(614, 14, 4),
(615, 15, 5),
(616, 16, 1),
(617, 17, 2),
(618, 18, 3),
(619, 19, 4),
(620, 20, 5),
(621, 21, 1),
(622, 22, 2),
(623, 23, 3),
(624, 24, 4),
(625, 25, 5),
(1024, 1, 2),
(1025, 1, 3),
(1026, 1, 4),
(1027, 1, 5),
(1028, 1, 6),
(1029, 37, 2);

-- --------------------------------------------------------

--
-- Table structure for table `course`
--

CREATE TABLE `course` (
  `id` int(11) NOT NULL,
  `minimum_qualification` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `subject_criteria` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course`
--

INSERT INTO `course` (`id`, `minimum_qualification`, `name`, `subject_criteria`) VALUES
(1, '12th', 'Chemical Engineering', 'PCM'),
(2, '12th', 'Computer Science and Technology', 'PCM'),
(3, '12th', 'Computer Science and System Engineering', 'PCM'),
(4, '12th', 'Electrical Engineering', 'PCM'),
(5, '12th', 'Electrical & Electronics Engineering', 'PCM'),
(6, '12th', 'Electronics & Communication Engineering', 'PCM'),
(7, '12th', 'Marine Engineering', 'PCM'),
(18, '10th', 'JAVA', 'PCM');

-- --------------------------------------------------------

--
-- Table structure for table `mobile_verification`
--

CREATE TABLE `mobile_verification` (
  `id` int(11) NOT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  `otp` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `id` int(11) NOT NULL,
  `city` varchar(255) DEFAULT NULL,
  `email_id` varchar(255) DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `is_verified` int(11) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `mobile_no` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `pincode` varchar(255) DEFAULT NULL,
  `register_date` varchar(255) DEFAULT NULL,
  `street` varchar(255) DEFAULT NULL,
  `user_name` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`id`, `city`, `email_id`, `first_name`, `is_verified`, `last_name`, `mobile_no`, `password`, `pincode`, `register_date`, `street`, `user_name`) VALUES
(1, 'bhubaneshwar', 'kamal@gmail.com', 'Kamal', 1, 'samantaray', '9692174871', 'kamal', '751001', '2024-04-24T11:41:29.692085200', 'Bhubanesgwar', 'kamal'),
(2, 'bhubaneshwar', 'happy@gmail.com', 'Priyabrata', 1, 'Moharana', '7535789086', 'happy', '750091', '2024-04-24T13:00:11.588257200', 'Bhubanesgwar', 'happy'),
(3, 'mumbai', 'jagan@gmail.com', 'jagan', 1, 'satapathy', '0987678908', 'jagan', '750091', '2024-04-24T17:26:58.781565600', 'mumbai', 'jagan'),
(4, 'bhubaneshwar', 'aman@gmail.com', 'aman', 1, 'kumar', '8789829667', '123', '750091', '2024-04-25T11:41:43.232786900', 'bbsr', 'aman1290'),
(5, 'bbsr', 'a@gmail.com', 'a', 1, 'a', '8456852201', '12345678', '751001', '2024-04-30T18:56:45.552718100', 'bbsr', 'a'),
(6, 'b', 'p@gmail.com', 'p', 1, 'p', '9876567654', '12345', '765445', '2024-05-10T12:54:08.985647200', 'b', 'p'),
(7, 'bbsr', 'raja@gmail.com', 'raja', 1, 'das', '7687678686', 'abc123456', '76765', '2025-02-19T12:31:24.309458', 'bbsr', 'raj');

-- --------------------------------------------------------

--
-- Table structure for table `student_application`
--

CREATE TABLE `student_application` (
  `id` int(11) NOT NULL,
  `application_date` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `course_id` int(11) NOT NULL,
  `dob` varchar(255) DEFAULT NULL,
  `father_name` varchar(255) DEFAULT NULL,
  `is_amount_paid` varchar(255) DEFAULT NULL,
  `is_approved` varchar(255) DEFAULT NULL,
  `mother_name` varchar(255) DEFAULT NULL,
  `pin_code` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `student_id` int(11) NOT NULL,
  `student_photo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_application`
--

INSERT INTO `student_application` (`id`, `application_date`, `city`, `country`, `course_id`, `dob`, `father_name`, `is_amount_paid`, `is_approved`, `mother_name`, `pin_code`, `state`, `student_id`, `student_photo`) VALUES
(1, '2024-04-24T11:42:50.725369600', 'Mumbai', 'India', 2, '2002-08-11', 'hk samantaray', 'Yes', 'Approved', 'soubhagini samantaray', '750091', 'Maharashtra', 1, 'passport pic.jpeg'),
(2, '2024-04-24T17:29:55.606925600', 'Pune', 'India', 4, '2002-01-09', 'gagan satapathy', 'Yes', 'Approved', 'mahamai satapathy', '750091', 'UP', 3, 'passport pic.jpeg'),
(3, '2024-04-30T18:58:34.918402500', 'Mumbai', 'India', 2, '2000-11-11', 'a', 'Yes', 'Approved', 'a', '752002', 'Maharashtra', 5, 'usbm.jpeg'),
(4, '2024-05-10T12:55:09.806690500', 'Mumbai', 'India', 3, '2000-10-10', 'p', 'Yes', 'Approval Pending', 'p', '765667', 'UP', 6, 'bb.jpg'),
(5, '2025-02-19T12:43:02.109536600', 'Mumbai', 'India', 1, '2025-02-19', 'hdf', 'Yes', 'Approved', 'hsd', '233', 'UP', 7, 'c-logo-1.png');

-- --------------------------------------------------------

--
-- Table structure for table `student_documents`
--

CREATE TABLE `student_documents` (
  `id` int(11) NOT NULL,
  `document` varchar(255) DEFAULT NULL,
  `is_approved` varchar(255) DEFAULT NULL,
  `is_document_uploaded` varchar(255) DEFAULT NULL,
  `percentage` bigint(20) NOT NULL,
  `standard` varchar(255) DEFAULT NULL,
  `student_id` int(11) NOT NULL,
  `uploaded_date` varchar(255) DEFAULT NULL,
  `year_of_passing` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_documents`
--

INSERT INTO `student_documents` (`id`, `document`, `is_approved`, `is_document_uploaded`, `percentage`, `standard`, `student_id`, `uploaded_date`, `year_of_passing`) VALUES
(1, 'DT20245364917_Application.pdf', 'Approved', 'Yes', 80, '12th', 1, '2024-04-24T11:45:54.708435100', 2018),
(2, 'DT20245364917_Application.pdf', 'Approved', 'Yes', 80, '10th', 1, '2024-04-24T15:51:50.651621', 2018),
(3, 'DT20245364917_Application.pdf', 'Approved', 'Yes', 80, '10th', 3, '2024-04-24T17:38:26.157464700', 2018),
(4, 'DT20245364917_Application.pdf', 'Approved', 'Yes', 89, '12th', 3, '2024-04-24T17:30:23.730086800', 2020),
(5, 'usbm.jpeg', 'Approved', 'Yes', 66, '10th', 5, '2024-04-30T18:59:04.649041900', 2017),
(6, 'usbm.jpeg', 'Approved', 'Yes', 66, '12th', 5, '2024-04-30T18:59:21.235706800', 2019),
(7, 'DOC-20240430-WA0016.pdf', 'Approval Pending', 'Yes', 11, '10th', 6, '2024-05-10T12:55:36.720385800', 2012),
(8, 'DOC-20240430-WA0016.pdf', 'Approval Pending', 'Yes', 12, '12th', 6, '2024-05-10T12:55:59.694604100', 11),
(9, 'rajadash_2025_jan_payslip.pdf', 'Approved', 'Yes', 60, '10th', 7, '2025-02-19T12:34:09.559771300', 2025),
(10, 'rajadash_2025_jan_payslip.pdf', 'Approved', 'Yes', 76, '12th', 7, '2025-02-19T12:43:21.356532200', 2025);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `applied_college`
--
ALTER TABLE `applied_college`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `college`
--
ALTER TABLE `college`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `college_available_course`
--
ALTER TABLE `college_available_course`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mobile_verification`
--
ALTER TABLE `mobile_verification`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `student_application`
--
ALTER TABLE `student_application`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `student_documents`
--
ALTER TABLE `student_documents`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `applied_college`
--
ALTER TABLE `applied_college`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `college`
--
ALTER TABLE `college`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `college_available_course`
--
ALTER TABLE `college_available_course`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1030;

--
-- AUTO_INCREMENT for table `course`
--
ALTER TABLE `course`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `mobile_verification`
--
ALTER TABLE `mobile_verification`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `student`
--
ALTER TABLE `student`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `student_application`
--
ALTER TABLE `student_application`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `student_documents`
--
ALTER TABLE `student_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
