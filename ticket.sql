-- phpMyAdmin SQL Dump
-- version 4.5.1
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Generation Time: Jan 05, 2018 at 02:32 PM
-- Server version: 10.1.13-MariaDB
-- PHP Version: 5.6.23

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ticket`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(30) NOT NULL,
  `password` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(1, 'admin', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `id` int(11) NOT NULL,
  `fname` varchar(30) NOT NULL,
  `lname` varchar(30) NOT NULL,
  `contact` varchar(20) NOT NULL,
  `address` varchar(300) NOT NULL,
  `bus` varchar(30) NOT NULL,
  `transactionum` varchar(10) NOT NULL,
  `payable` varchar(11) NOT NULL,
  `status` varchar(100) NOT NULL,
  `setnumber` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`id`, `fname`, `lname`, `contact`, `address`, `bus`, `transactionum`, `payable`, `status`, `setnumber`) VALUES
(8, 'first', 'name', '1781489886', 'Barisal', '7', 't7sh8n38', '600', 'Not Void', '1, 2, '),
(10, 'tydtdty', 'nbvj', 'bnbnbnbn', 'bjbjbjbj', '5', 'q3hc5ene', '300', '', '1, '),
(12, 'meem', 'rahman', '01781489886', 'barisal', '5', 'vktumjzr', '300', '', '10, '),
(14, 'jdbcjkdab.j', 'nkdnklFNKFNLD', '321215156', 'mkdlnmvkldsnmsdk', '5', 'gud00qmu', '1200', '', '1, 2, 3, 4, '),
(15, 'znxmz,x', 'mx,zmx<>', '11111111111111111111', 'zxmz.xc,.z', '5', 'ofs0eiij', '300', '', '1, '),
(16, ',l,cls,c', 'dnsjkzcb', 'mmmmmmmmmmmmmmmmmm', ',xc>', '5', 'z33c8jnp', '900', '', '11, 12, 13, '),
(17, 'hdvhsja,', 'nxjcnBSJC', '1584', 'sdnSJKDNjS', '36', 'pm8yr2n4', '600', '', '1, 2, 3, '),
(18, 'rmgerngrgmklreg', 'ttttttttttttttt', 'tttttttttttttttttttt', 'tttttttttttttttttttttttttt', '5', '3ro8pxi2', '1200', '', '1, 2, 3, 4, '),
(19, 'vvvvvvvvvv', 'vvvvvvvvvvvvvvvvv', '5654156151', 'vbvnbvbv', '5', 'vyifie3f', '300', '', '1, '),
(20, 'fhfhfh', 'bbbbbbbbbbbb', 'bbbbbbbbbbbbbbbbb', 'bbbbbbbbbbbbbbbbbb', '5', '4mo5vovq', '300', '', '14, '),
(21, 'bbbbbbbbbbbbbbbbbb', 'bbbbbbbbbbbbbbbbbbb', 'bbbbbbbbbbbbbbbbbbbb', 'bbbbbbbbbbbbbbbbb', '5', 'ukrwy3bj', '300', '', '15, '),
(22, 'nnnnn', 'mmmmm', 'mmmmmmmmmmmmmmmmmmmm', 'mmmmmmmmmmmmm', '5', 'a8v7qa50', '300', '', '1, ');

-- --------------------------------------------------------

--
-- Table structure for table `reserve`
--

CREATE TABLE `reserve` (
  `id` int(11) NOT NULL,
  `date` varchar(11) NOT NULL,
  `bus` varchar(11) NOT NULL,
  `seat_reserve` varchar(11) NOT NULL,
  `transactionnum` varchar(10) NOT NULL,
  `seat` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `reserve`
--

INSERT INTO `reserve` (`id`, `date`, `bus`, `seat_reserve`, `transactionnum`, `seat`) VALUES
(7, '13/12/2013', '7', '', 'jyg3sh5e', '1, 2, 3, '),
(8, '27/09/2017', '7', '2', 't7sh8n38', '1, 2, '),
(9, '', '5', '9', 'xry37shn', '1, 2, 3, 4, 5, 6, 7, 8, 9, '),
(10, '18/10/2017', '5', '1', 'q3hc5ene', '1, '),
(11, '18/10/2017', '5', '1', 'cnxunajn', '2, '),
(12, '', '5', '1', 'vktumjzr', '10, '),
(13, '19/10/2017', '5', '1', 'ykrm0txf', '1, '),
(14, '22/10/2017', '5', '4', 'gud00qmu', '1, 2, 3, 4, '),
(15, '21/10/2017', '5', '1', 'ofs0eiij', '1, '),
(16, '', '5', '3', 'z33c8jnp', '11, 12, 13, '),
(17, '25/10/2017', '36', '3', 'pm8yr2n4', '1, 2, 3, '),
(18, '27/10/2017', '5', '4', '3ro8pxi2', '1, 2, 3, 4, '),
(19, '03/01/2018', '5', '1', 'vyifie3f', '1, '),
(20, '', '5', '1', '4mo5vovq', '14, '),
(21, '', '5', '1', 'ukrwy3bj', '15, '),
(22, '05/01/2018', '5', '1', 'a8v7qa50', '1, ');

-- --------------------------------------------------------

--
-- Table structure for table `route`
--

CREATE TABLE `route` (
  `id` int(11) NOT NULL,
  `bus company` varchar(44) NOT NULL,
  `from` varchar(50) NOT NULL,
  `to` varchar(50) NOT NULL,
  `route` varchar(300) NOT NULL,
  `price` varchar(30) NOT NULL,
  `numseats` int(30) NOT NULL,
  `type` varchar(44) NOT NULL,
  `time` varchar(44) NOT NULL,
  `trip` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `route`
--

INSERT INTO `route` (`id`, `bus company`, `from`, `to`, `route`, `price`, `numseats`, `type`, `time`, `trip`) VALUES
(5, 'Abdullah Paribahan', 'Dhaka', 'Barguna', 'Dhaka-Barguna', '300', 50, 'Chair coach', '10.00 am', ''),
(7, 'Abdulla Paribahan', 'Barishal', 'Dhaka', 'Barishal-Dhaka', '300', 50, 'Chair coach', '11.00 pm', 'First trip 7:00 - Last trip 7:30'),
(11, 'Abdullah Paribahan', 'Dhaka', 'Barishal', 'Dhaka-Barishal', '300', 50, 'Chair coach', '11.00 am', 'First trip 7:00 - Last trip 7:30'),
(14, 'Abdullah Paribahan', 'Patuakhali', 'Dhaka', 'Patuakhali-Dhaka', '300', 50, 'Chair coach', '12.00', 'First trip 7:00 - Last trip 7:30'),
(15, 'Abdullah Paribahan', 'Dhaka', 'Patuakhali', 'Dhaka-Patuakhali', '300', 50, 'Chair coach', '8.00 am', 'First trip 7:00 - Last trip 7:30'),
(18, 'Abdullah Paribahan', '	Barguna', 'Dhaka', 'Barguna-Dhaka', '300', 50, 'Chair coach', '1.00 pm', 'First trip 7:00 - Last trip 7:30'),
(23, 'AC Delux ', 'Sherpur', 'Dhaka', 'Sherpur-Dhaka', '220', 50, 'AC', '8.00am', ''),
(24, 'AC Delux ', 'Dhaka', 'Sherpur', 'Dhaka-Sherpur', '220', 50, 'AC', '2.30 pm', ''),
(25, 'Agomony Paribahan ', 'Gaibandha', 'Dhaka', 'Gaibandha-Dhaka', '280', 50, 'Chair coach', '3.00pm', ''),
(26, 'Agomony Paribahan', 'Dhaka', 'Gaibandha', 'Dhaka-Gaibandha', '280', 50, 'Chair coach', '4.00pm', ''),
(27, 'Ahamed Paribahan ', 'Dhaka', 'Sylhet', 'Dhaka-Sylhet', '250', 50, 'Normal', '10.30am', 'First trip10:00 - Last trip 11:00'),
(28, 'Ahamed Paribahan', 'Sylhet', 'Dhaka', 'Sylhet-Dhaka', '250', 50, 'Normal', '11.00am', 'First trip10:00 - Last trip 11:00'),
(29, 'AK Travels ', 'Dhaka', 'Khulna', 'Dhaka-Khulna', '450', 50, 'Chair coach', '11.00pm', ''),
(30, 'Akota Paribahan', 'Bogra', 'Dhaka', 'Bogra-Dhaka', '300', 50, 'Normal', '2.00 pm', ''),
(31, 'Akota Paribahan', 'Dhaka', 'Naogaon', 'Dhaka-Naogaon', '350', 50, 'N0rmal', '3.00pm', 'First trip 7:00am - Last trip 11:30pm'),
(32, 'Akota Paribahan ', 'Dhaka', 'Bogura', 'Dhaka-Bogura', '350', 50, 'Normal', '1.00pm', 'First trip 7:00am - Last trip 11:30pm'),
(33, 'Al Mobarak', 'Sylhet', 'Dhaka', 'Sylhet-Dhaka', '400', 50, 'AC', '10 am', ''),
(34, 'Al-Arafa ', 'Noakhali', 'Dhaka', 'Noakhali-Dhaka', '220', 50, 'Normal', '10.00 am', ''),
(35, 'Al-Arafa ', 'Noakhali', 'Dhaka', 'Noakhali-Dhaka', '200', 50, 'Chair coach', '6.00 pm', 'First trip 6:00 - Last trip 10:00'),
(36, 'Al-Arafa ', 'Dhaka', 'Noakhali', 'Dhaka-Noakhali', '200', 50, 'Chair coach', '3 pm', 'First trip 6:00 - Last trip 10:00'),
(37, 'Al-Arafa ', 'Lakshmipur', 'Dhaka', 'Lakshmipur-Dhaka', '150', 50, 'Normal', '3 pm', ''),
(38, 'Al-Arafa ', 'Dhaka', 'Lakshmipur', 'Dhaka-Lakshmipur', '150', 50, 'Normal', '3 pm', ''),
(39, 'Alam Asia ', 'Mymensingh', 'Dhaka', 'Mymensingh-Dhaka', '300', 50, 'Chair coach', '1 pm\r\n', ''),
(40, 'Chondra Paribahan ', 'Dhaka', 'Gopalganj', 'Dhaka-Gopalganj', '220', 50, 'Normal', '2 pm', ''),
(41, 'Chuadanga Delux', 'Dhaka', 'Chuadanga', 'Chuadanga-Dhaka', '300', 50, 'Normal', '1 pm', ''),
(42, 'Chuadanga Delux', '	Dhaka', 'Noakhali', 'Dhaka-Noakhali', '300', 50, 'Normal', '2 pm', ''),
(43, 'Comfort Line ', 'Gopalganj', 'Dhaka', 'Gopalganj-Dhaka', '300', 50, 'Normal', '6 am', ''),
(44, 'Comfort Line ', 'Dhaka', 'Gopalganj', 'Dhaka-Gopalganj', '300', 50, 'Normal', '7 am', ''),
(45, 'Comfort Line ', 'Gopalganj', 'Dhaka', 'Gopalganj-Dhaka', '300', 50, 'Normal', '8 am\r\n', ''),
(46, 'Comfort Line', 'Faridpur', 'Dhaka', 'Faridpur-Dhaka', '150', 50, 'Normal', '8 am', ''),
(47, 'Comfort Line ', 'Dhaka', 'Faridpur', 'Dhaka-Faridpur', '150', 50, 'Normal', '7 am', ''),
(48, 'Darsana Deluxe ', 'Jhenaidah', 'Dhaka', 'Jhenaidah-Dhaka', '300', 50, ' Normal', '6 am', ''),
(49, 'Darsana Deluxe ', 'Chuadanga', 'Dhaka', 'Chuadanga-Dhaka', '300', 50, 'Normal', '10 pm', ''),
(50, 'Darsana Deluxe ', 'Dhaka', 'Jhenaidah', 'Dhaka-Jhenaidah', '300', 50, 'AC', '12 pm', ''),
(51, 'Darsana Deluxe ', 'Dhaka', 'Chuadanga', 'Dhaka-Chuadanga', '300', 50, 'AC', '10 am', ''),
(52, 'Darsana Deluxe', 'Jhenaidah', 'Dhaka', 'Jhenaidah-Dhaka', '300', 50, 'Normal', '6 am', ''),
(53, 'Darsana Deluxe ', 'Dhaka', 'Jhenaidah', 'Dhaka-Jhenaidah', '220', 50, 'Normal', '11 pm', ''),
(54, 'Darsana Deluxe ', 'Chuadanga', 'Dhaka', 'Chuadanga-Dhaka', '350', 50, 'Chair coach', '7 am', ''),
(55, 'Darsana Deluxe', '	Dhaka', 'Jhenaidah', '	Dhaka-Jhenaidah', '300', 50, 'Normal', '11 am', ''),
(56, 'Dhalessory Seatting Service ', 'Dhaka', 'Tangail', 'Dhaka-Tangail', '300', 50, 'AC', '12 am', ''),
(58, 'Dhalessory Seatting Service', 'Tangail', 'Dhaka', 'Tangail-Dhaka', '120', 50, 'Chair coach', '1 pm', ''),
(59, 'DR Enterprise', 'Lalmonirhat', 'Dhaka', 'Lalmonirhat-Dhaka', '350', 50, 'Chair coach', '8 am', ''),
(60, 'DR Enterprise', 'Dhaka', 'Lalmonirhat', 'Dhaka-Lalmonirhat', '350', 50, 'Chair coach', '10 am', ''),
(61, 'Dreamland ', 'Sherpur', 'Dhaka', 'Sherpur-Dhaka', '300', 50, 'Chair coach', '8.30pm', ''),
(62, 'Dreamland ', 'Mymensingh', 'Dhaka', 'Mymensingh-Dhaka', '300', 50, 'Chair coach', '6 am', ''),
(63, 'Dreamland ', 'Dhaka', 'Mymensingh', 'Dhaka-Mymensingh', '300', 50, 'Chair coach', '9 am', ''),
(64, 'Ekono Paribahan ', 'Dhaka', 'Noakhali', 'Dhaka-Noakhali', '300', 50, 'AC', '10 am', ''),
(65, 'Ekono Paribahan ', 'Comilla', 'Dhaka', 'Comilla-Dhaka', '220', 50, 'Normal', '1 pm', ''),
(66, 'Ekono Paribahan ', 'Comilla', 'Dhaka', 'Comilla-Dhaka', '220', 50, 'Normal', '1 pm', ''),
(67, 'Ekono Paribahan ', 'Dhaka', 'Comilla', 'Dhaka-Comilla', '300', 50, 'AC', '1 pm', ''),
(68, 'Ena tranport pvt Ltd ', 'Dhaka', '	Mymensingh', 'Dhaka-	Mymensingh', '300', 50, 'AC', '1 pm', ''),
(69, 'Ena tranport pvt Ltd', 'Mymensingh', 'Dhaka', 'Mymensingh-Dhaka', '150', 50, 'Normal', '2 pm', ''),
(70, 'Green Line', 'Dhaka', 'Khulna', 'Dhaka', '500', 50, 'AC', '10 pm', '7:30 am, 10:45 pm'),
(71, 'Green Line', 'Dhaka', 'Sylhet', 'Dhaka-Sylhet', '450', 50, 'AC', '10 am', ''),
(72, 'Green Line ', 'Dhaka ', 'Cox''s Bazar', 'Dhaka -Cox''s Bazar', '600', 50, 'AC', '11 pm', '8.15 AM, 10.30 PM'),
(73, 'Green Line ', 'Dhaka', 'Rajshahi', 'Dhaka-Rajshahi', '500', 50, 'AC', '9 am', 'First trip 7:00 - Last trip 7:30'),
(74, 'Green Line ', 'Dhaka', 'Chittagong', 'Dhaka-Chittagong', '500', 50, 'AC', '11 am', 'First trip 7:00am - Last trip 11:30pm'),
(75, 'Jahangir Paribahan ', 'Dhaka', 'Natore', 'Dhaka-Natore', '200', 50, 'Normal', '11 am', '12.00pm-5.30pm'),
(76, 'Jahangir Paribahan ', 'Natore', 'Dhaka', 'Natore-Dhaka', '200', 50, 'Normal', '11 am', 'First trip 7:00 - Last trip 7:30'),
(77, 'Jolsiri ', 'Kishoreganj', 'Dhaka', 'Kishoreganj-	Dhaka', '300', 50, 'Normal', '1 am', 'First trip 7:00am - Last trip 11:30pm'),
(78, 'Jolsiri ', 'Dhaka', '	Kishoreganj', 'Dhaka-Kishoreganj', '100/=', 50, 'Normal', '10 am', 'First trip 6:00 - Last trip 10:00'),
(79, 'Jotika Enterprise ', 'Tangail', 'Dhaka', 'Tangail-Dhaka', '100', 50, 'AC', '1 pm', ''),
(80, 'JR Paribahan', 'Dhaka', 'Jhenaidah', 'Dhaka-Jhenaidah', '300', 50, 'AC', '1 pm', ''),
(81, 'JR Paribahan ', 'Dhaka', 'Meherpur', 'Dhaka-Meherpur', '300', 50, 'AC', '1 pm', 'First trip 6:00 - Last trip 10:00'),
(82, 'Kohinur Paribahan ', 'Dhaka', 'Pabna', 'Dhaka-Pabna', '300', 50, 'AC', '10am', ''),
(83, 'Kohinur Paribahan', 'Pabna', 'Dhaka', 'Pabna-Dhaka', '300', 50, 'AC', '10am', ''),
(84, 'Mamun Enterprise ', 'Dhaka', 'Sunamganj', 'Dhaka-Sunamganj', '300', 50, 'AC', '10am', ''),
(85, 'Mamun Enterprise', 'Sunamganj', 'Dhaka', 'Sunamganj', '220', 50, 'Normal', '9am', ''),
(86, 'Mamun Enterprise', 'Sylhet', 'Dhaka', 'Dhaka-Sylhet', '300', 50, 'Normal', '10am', ''),
(87, 'Mamun Enterprise', 'Sunamganj', 'Dhaka', 'Sunamganj-Dhaka', '300', 50, 'AC', '10am', ''),
(88, 'Meherpur Delux ', 'Dhaka', 'Meherpur', 'Dhaka-Meherpur', '220', 50, 'Normal', '9am', ''),
(89, 'Meherpur Delux', 'Magura', 'Dhaka', 'Magura-Dhaka', '300', 50, 'AC', '10am', ''),
(90, 'Meherpur Delux ', 'Dhaka', 'Magura', 'Dhaka-Magura', '300', 50, 'AC', '10am', ''),
(91, 'Mohanogor ', 'Tangail', 'Dhaka', 'Tangail-Dhaka', '300', 50, 'AC', '11 pm', ''),
(92, 'Mohanogor', 'Dhaka', 'Tangail', 'Dhaka-Tangail', '100', 50, 'Normal', '7 am', ''),
(93, 'Mohanogor', 'Jamalpur', 'Dhaka', 'Jamalpur-Dhaka', '300', 0, 'Chair coach', '7 am', ''),
(94, 'Mohanogor', 'Dhaka', 'Jamalpur', 'Dhaka-Jamalpur', '300', 50, 'Chair coach', '10am', ''),
(95, 'MR Enterprise ', 'Rajshahi', 'Dhaka', 'Rajshahi-Dhaka', '300', 50, 'Normal', '10am', ''),
(96, 'MR Enterprise', 'Dhaka', 'Rajshahi', 'Dhaka-Rajshahi', '300', 50, 'Normal', '10am', ''),
(97, 'N.P Paribahan ', 'Dhaka', 'Sunamganj', 'Dhaka-Sunamganj', '300', 50, 'Normal', '2pm', ''),
(98, 'N.P Paribahan', 'Sylhet', 'Dhaka', 'Sylhet-Dhaka', '300', 50, 'Normal', '7 am', ''),
(99, 'N.P Paribahan', 'Dhaka', 'Sylhet', 'Dhaka-Sylhet', '300', 50, 'Normal', '10am', ''),
(100, 'N.P Paribahan', 'Sunamganj', 'Dhaka', 'Sunamganj-Dhaka', '300', 50, 'Chair coach', '10am', ''),
(101, 'N.P Paribahan', 'Dhaka', 'Sylhet', 'Dhaka-Sylhet', '220', 50, 'Normal', '10am', ''),
(102, 'N.P Paribahan', 'Dhaka', 'Sunamganj', 'Dhaka-Sunamganj', '300', 50, 'Chair coach', '10am', ''),
(103, 'N.P Paribahan ', 'Sunamganj', 'Dhaka', '	Sunamganj-Dhaka', '300', 50, 'Normal', '7 am', ''),
(104, 'Nirala Super Service', 'Dhaka', 'Tangail', 'Dhaka-Tangail', '100', 50, 'Normal', '7 am', ''),
(105, 'Nirala Super Service', 'Tangail', 'Dhaka', 'Tangail-Dhaka', '100', 50, 'Normal', '10am', ''),
(106, 'Pabna Express ', 'Dhaka', 'Pabna', 'Dhaka-Pabna', '300', 50, 'Chair coach', '10am', 'First trip 7:00 - Last trip 7:30'),
(107, 'Pabna Express', 'Pabna', 'Dhaka', 'Pabna-Dhaka', '300', 50, 'Chair coach', '10am', ''),
(108, 'Polash Paribahan ', 'Dhaka', 'Gopalganj', 'Dhaka-Gopalganj', '300', 50, 'AC', '10am', ''),
(109, 'Polash Paribahan', 'Gopalganj', 'Dhaka', 'Gopalganj-Dhaka', '220', 50, 'Chair coach', '10am', ''),
(110, 'Polash Paribahan', 'Gopalganj', 'Dhaka', 'Gopalganj-Dhaka', '300', 50, 'Normal', '10pm', ''),
(111, 'Rajdhani Express', 'Dhaka', 'Meherpur', 'Dhaka-Meherpur', '220', 50, 'Normal', '10am', ''),
(112, 'Rajdhani Express', 'Dhaka', 'Meherpur', 'Dhaka-Meherpur', '300', 50, 'AC', '10am', ''),
(113, 'Rasel Enterprise ', 'Dhaka', 'Satkhira', '	Dhaka-Satkhira', '300', 50, 'Normal', '10am', ''),
(114, 'Rasel Enterprise', 'Jessore', 'Dhaka', 'Jessore-Dhaka', '300', 50, 'Chair coach', '10pm', ''),
(115, 'Rasel Enterprise', 'Magura', 'Dhaka', 'Magura-Dhaka', '300', 50, 'Chair coach', '10am', ''),
(116, 'Rasel Enterprise', 'Dhaka', 'Magura', 'Dhaka-Magura', '300', 50, 'Chair coach', '10am', ''),
(117, 'Rasel Enterprise', 'Satkhira', 'Dhaka', 'Satkhira-Dhaka', '300', 50, 'Chair coach', '7 am', ''),
(118, 'Razib Enterprise ', 'Jamalpur', 'Dhaka', 'Jamalpur-Dhaka', '300', 50, 'Normal', '10pm', ''),
(119, 'Razib Enterprise', 'Dhaka', 'Jamalpur', 'Dhaka-Jamalpur', '300', 50, 'Normal', '10am', ''),
(120, 'Rof Rof Ent. Pvt.Ltd.', 'Netrokona', 'Dhaka', 'Netrokona-Dhaka', '300', 50, 'Normal', '7 am', ''),
(121, 'Rof Rof Ent. Pvt.Ltd. ', 'Dhaka', 'Netrokona', 'Dhaka-Netrokona', '300', 50, 'Normal', '10am', 'First trip 7:00 - Last trip 7:30'),
(122, 'S.I. Enterprise ', 'Sirajganj', 'Dhaka', 'Sirajganj-Dhaka', '300', 50, 'Normal', '10am', 'First trip 6:00 - Last trip 10:00'),
(123, 'S.I. Enterprise', 'Dhaka', 'Sirajganj', 'Dhaka-Sirajganj', '300', 50, 'Chair coach', '9am', ''),
(124, 'S.P Gloden line ', 'Dhaka', 'Satkhira', 'Dhaka-Satkhira', '300', 50, 'Chair coach', '7 am', ''),
(125, 'Saad super Deluxe Paribahan ', 'Dhaka', 'Narail', 'Dhaka-Narail', '220', 50, 'Normal', '10am', ''),
(126, 'Saad super Deluxe Paribahan', 'Dhaka', 'Faridpur', 'Dhaka-Faridpur', '300', 50, 'AC', '10am', ''),
(127, 'Saad super Deluxe Paribahan', 'Dhaka', '	Faridpur', 'Dhaka-	Faridpur', '300', 50, 'AC', '10am', ''),
(128, 'Sarker Travels ', 'Dhaka', 'Pabna', 'Dhaka-Pabna', '300', 50, 'Normal', '7 am', ''),
(129, 'SB Super Delux ', 'Dhaka', 'Kushtia', 'Dhaka-Kushtia', '300', 50, 'Chair coach', '7 am', ''),
(130, 'SB Super Delux', '	Kushtia', 'Dhaka', '	Kushtia-Dhaka', '300', 50, 'AC', '7 am', '');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reserve`
--
ALTER TABLE `reserve`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `route`
--
ALTER TABLE `route`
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
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;
--
-- AUTO_INCREMENT for table `reserve`
--
ALTER TABLE `reserve`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;
--
-- AUTO_INCREMENT for table `route`
--
ALTER TABLE `route`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=131;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
