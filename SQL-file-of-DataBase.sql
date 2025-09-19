-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 19, 2025 at 04:15 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `krish1`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` int(11) NOT NULL,
  `patient_username` varchar(50) NOT NULL,
  `appointment_date` date NOT NULL,
  `status` varchar(20) DEFAULT 'Scheduled'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `patient_username`, `appointment_date`, `status`) VALUES
(1, 'john_doe', '2025-08-21', 'Scheduled'),
(2, 'amit_patel', '2025-08-22', 'Completed'),
(3, 'jane_smith', '2025-08-23', 'Scheduled'),
(4, 'john_doe', '2025-08-21', 'Scheduled'),
(5, 'amit_patel', '2025-08-22', 'Completed'),
(6, 'jane_smith', '2025-08-23', 'Scheduled'),
(7, 'rahul_shah', '2025-08-24', 'Pending'),
(8, 'neha_verma', '2025-08-25', 'Scheduled'),
(9, 'krish', '2006-02-28', 'Scheduled');

-- --------------------------------------------------------

--
-- Table structure for table `bills`
--

CREATE TABLE `bills` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `room_charge` double DEFAULT NULL,
  `medicine_charge` double DEFAULT NULL,
  `lab_charge` double DEFAULT NULL,
  `emergency_charge` double DEFAULT NULL,
  `total` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bills`
--

INSERT INTO `bills` (`id`, `patient_id`, `room_charge`, `medicine_charge`, `lab_charge`, `emergency_charge`, `total`) VALUES
(15, 2, 500, 730, 0, 0, 1230),
(16, 6, 3000, 0, 400, 1500, 4165),
(17, 6, 0, 5000, 400, 1500, 5865);

-- --------------------------------------------------------

--
-- Table structure for table `dis_patient`
--

CREATE TABLE `dis_patient` (
  `dis_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `age` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dis_patient`
--

INSERT INTO `dis_patient` (`dis_id`, `patient_id`, `name`, `gender`, `age`) VALUES
(1, 1, 'krish', 'M', 18),
(3, 2, 'Krish Miyani', 'M', 18),
(4, 6, 'Abbu', 'Male', 19);

-- --------------------------------------------------------

--
-- Table structure for table `doctor`
--

CREATE TABLE `doctor` (
  `D_id` int(10) NOT NULL,
  `name` varchar(20) NOT NULL,
  `e_mail` varchar(30) NOT NULL,
  `gender` varchar(5) NOT NULL,
  `specialization` varchar(20) NOT NULL,
  `username` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctor`
--

INSERT INTO `doctor` (`D_id`, `name`, `e_mail`, `gender`, `specialization`, `username`) VALUES
(1, 'Dr. Smith', 'drsmith@gmail.com', 'M', 'Cardiologist', ''),
(2, 'Dr. Meera', 'drmeera@gmail.com', 'F', 'Neurologist', ''),
(3, 'Dr. Raj', 'drraj@gmail.com', 'M', 'General Physician', ''),
(4, '12', '12', 'M', 'MD', ''),
(5, 'Krish', 'Krishmiyani8119@gmail.com', 'M', 'BHMS', 'Doctor');

-- --------------------------------------------------------

--
-- Table structure for table `lab_reports`
--

CREATE TABLE `lab_reports` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `report_type` varchar(50) NOT NULL,
  `result` varchar(20) DEFAULT 'Pending',
  `status` varchar(20) DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lab_reports`
--

INSERT INTO `lab_reports` (`id`, `patient_id`, `report_type`, `result`, `status`) VALUES
(2, 3, 'Blood Test', 'Pending', 'Pending'),
(3, 3, 'MRI', 'Pending', 'Pending'),
(4, 6, 'Blood Test', 'Completed', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `age` int(11) NOT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `symptoms` varchar(255) DEFAULT NULL,
  `emergency` tinyint(1) DEFAULT 0,
  `priority` int(11) DEFAULT 2,
  `discharged` tinyint(1) DEFAULT 0,
  `username` varchar(50) NOT NULL,
  `insurance_number` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`id`, `name`, `age`, `gender`, `symptoms`, `emergency`, `priority`, `discharged`, `username`, `insurance_number`) VALUES
(2, 'Krish Miyani', 18, 'M', 'Cold', 0, 2, 1, '', NULL),
(3, 'jeny', 15, 'F', 'Fever', 1, 1, 0, '', NULL),
(4, 'krish', 15, 'M', 'cold', 1, 1, 0, '', NULL),
(5, 'krish', 18, 'M', 'clold', 1, 1, 0, 'krish', NULL),
(6, 'Abbu', 19, 'Male', 'Cold', 1, 1, 1, 'Abbu', '1233211230');

--
-- Triggers `patients`
--
DELIMITER $$
CREATE TRIGGER `after_patientdischarge` AFTER UPDATE ON `patients` FOR EACH ROW BEGIN
    IF NEW.discharged = 1 AND OLD.discharged <> 1 THEN
        INSERT INTO dis_patient (patient_id, name, gender, age)
        VALUES (NEW.id, NEW.name, NEW.gender, NEW.age);
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

CREATE TABLE `prescriptions` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_username` varchar(50) NOT NULL,
  `prescription` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `prescriptions`
--

INSERT INTO `prescriptions` (`id`, `patient_id`, `doctor_username`, `prescription`) VALUES
(3, 2, '4897', 'tack medision'),
(4, 3, '4897', 'tack rest'),
(5, 3, '4897', 'tack rest'),
(6, 6, '4897', 'Get medision'),
(7, 6, '4897', 'give report');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(100) NOT NULL,
  `role` varchar(20) NOT NULL,
  `Mobile_NO` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `Mobile_NO`) VALUES
(11, '4897', '4897', 'doctor', '4563210987'),
(12, 'krish', '1234', 'patient', '8745963210'),
(13, 'm', '12', 'receptionist', '7894561230'),
(14, '15', '15', 'patient', '9632145870'),
(15, '1258', '1258', 'patient', '9632145780'),
(16, 'Abbu', 'Abbu45', 'patient', '6353011405'),
(17, 'Patient', 'Patient1', 'patient', '6353301501'),
(18, 'Doctor', 'Doctor1', 'doctor', '7874701935'),
(19, 'Rep', 'Rep1', 'receptionist', '9925400175'),
(20, 'Admin', 'Admin1', 'admin', '6353015010');

-- --------------------------------------------------------

--
-- Table structure for table `user_medicines`
--

CREATE TABLE `user_medicines` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `medicine_name` varchar(100) NOT NULL,
  `quantity` int(11) NOT NULL,
  `purchased_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_medicines`
--

INSERT INTO `user_medicines` (`id`, `username`, `medicine_name`, `quantity`, `purchased_at`) VALUES
(4, 'krish', 'Paracetamol', 5, '2025-08-22 08:45:42'),
(5, 'krish', 'Ibuprofen', 3, '2025-08-22 08:45:48'),
(6, 'krish', 'Amoxicillin', 3, '2025-08-22 08:45:49'),
(7, 'krish', 'Paracetamol', 50, '2025-08-22 08:58:34'),
(8, 'krish', 'Ibuprofen', 30, '2025-08-22 08:58:35'),
(9, 'krish', 'Amoxicillin', 2, '2025-08-22 08:58:36'),
(10, '', 'Paracetamol', 20, '2025-08-22 09:01:23'),
(11, '', 'Paracetamol', 2, '2025-08-22 10:39:32'),
(12, '', 'Ibuprofen', 3, '2025-08-22 10:39:33'),
(13, '', 'Amoxicillin', 4, '2025-08-22 10:39:34'),
(14, 'Abbu', 'Paracetamol', 50, '2025-08-24 12:57:02'),
(15, 'Abbu', 'Ibuprofen', 50, '2025-08-24 12:57:04'),
(16, 'Abbu', 'Amoxicillin', 50, '2025-08-24 12:57:19');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bills`
--
ALTER TABLE `bills`
  ADD PRIMARY KEY (`id`),
  ADD KEY `patient_id` (`patient_id`);

--
-- Indexes for table `dis_patient`
--
ALTER TABLE `dis_patient`
  ADD PRIMARY KEY (`dis_id`);

--
-- Indexes for table `doctor`
--
ALTER TABLE `doctor`
  ADD PRIMARY KEY (`D_id`);

--
-- Indexes for table `lab_reports`
--
ALTER TABLE `lab_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `patient_id` (`patient_id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `patient_id` (`patient_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `user_medicines`
--
ALTER TABLE `user_medicines`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `bills`
--
ALTER TABLE `bills`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `dis_patient`
--
ALTER TABLE `dis_patient`
  MODIFY `dis_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `doctor`
--
ALTER TABLE `doctor`
  MODIFY `D_id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `lab_reports`
--
ALTER TABLE `lab_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `prescriptions`
--
ALTER TABLE `prescriptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `user_medicines`
--
ALTER TABLE `user_medicines`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bills`
--
ALTER TABLE `bills`
  ADD CONSTRAINT `bills_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`);

--
-- Constraints for table `lab_reports`
--
ALTER TABLE `lab_reports`
  ADD CONSTRAINT `lab_reports_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`);

--
-- Constraints for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD CONSTRAINT `prescriptions_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
