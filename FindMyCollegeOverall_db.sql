-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: acpc_db
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `applications`
--

DROP TABLE IF EXISTS `applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `applications` (
  `application_id` int NOT NULL,
  `student_id` int NOT NULL,
  `college_name` varchar(150) NOT NULL,
  `course_name` varchar(100) NOT NULL,
  `application_status` varchar(50) NOT NULL,
  `deadline` date DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`application_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `applications`
--

LOCK TABLES `applications` WRITE;
/*!40000 ALTER TABLE `applications` DISABLE KEYS */;
INSERT INTO `applications` VALUES (5,25001099,'Navrachana','Computer Engineering','Application Submitted',NULL,NULL,'2026-11-01 20:39:52'),(2500091,2500091,'navrachna university','Computer Engineering','Application Submitted',NULL,NULL,'2026-11-01 14:48:51'),(25001141,25001141,'navrachna university','Computer Engineering','Application Submitted',NULL,NULL,'2026-11-01 14:47:20'),(25006788,25006788,'parul university','Computer Engineering','Application Submitted',NULL,NULL,'2026-11-01 16:16:18'),(25006789,25006789,'parul university','Computer Engineering','Application Submitted',NULL,NULL,'2026-11-01 16:15:19');
/*!40000 ALTER TABLE `applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colleges`
--

DROP TABLE IF EXISTS `colleges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colleges` (
  `college_id` int NOT NULL AUTO_INCREMENT,
  `college_name` varchar(150) NOT NULL,
  `city` varchar(50) DEFAULT NULL,
  `course_name` varchar(100) NOT NULL,
  `category` varchar(20) NOT NULL,
  `quota` varchar(50) DEFAULT NULL,
  `institute_type` varchar(50) DEFAULT NULL,
  `opening_rank` int DEFAULT NULL,
  `closing_rank` int DEFAULT NULL,
  PRIMARY KEY (`college_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colleges`
--

LOCK TABLES `colleges` WRITE;
/*!40000 ALTER TABLE `colleges` DISABLE KEYS */;
/*!40000 ALTER TABLE `colleges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `eligibility`
--

DROP TABLE IF EXISTS `eligibility`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `eligibility` (
  `eligibility_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `marksheet_10th` tinyint(1) DEFAULT '0',
  `marksheet_12th` tinyint(1) DEFAULT '0',
  `entrance_exam` tinyint(1) DEFAULT '0',
  `category_certificate` tinyint(1) DEFAULT '0',
  `verification_status` varchar(30) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `student_id` int DEFAULT NULL,
  PRIMARY KEY (`eligibility_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `eligibility_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eligibility`
--

LOCK TABLES `eligibility` WRITE;
/*!40000 ALTER TABLE `eligibility` DISABLE KEYS */;
INSERT INTO `eligibility` VALUES (1,NULL,1,1,1,1,'Not Verified','2026-10-31 17:48:05',25001141),(2,NULL,1,1,1,1,'Verified','2026-10-31 17:48:12',25001141),(3,NULL,1,1,1,1,'Verified','2026-11-01 15:45:45',25001141),(4,NULL,1,1,1,1,'Not Verified','2026-11-01 16:05:09',25001141),(5,NULL,1,1,1,1,'Not Verified','2026-11-01 16:05:13',25001141),(6,NULL,1,1,1,1,'Not Verified','2026-11-01 16:05:29',25001141),(7,NULL,1,1,1,1,'Verified','2026-11-01 20:33:54',25001099),(8,NULL,1,1,1,1,'Verified','2026-11-02 06:36:34',25001014);
/*!40000 ALTER TABLE `eligibility` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_profiles`
--

DROP TABLE IF EXISTS `student_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_profiles` (
  `profile_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `preferred_course` varchar(100) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `preferred_city` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `student_rank` int DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `exam_score` decimal(5,2) DEFAULT NULL,
  `tenth_percentage` decimal(5,2) DEFAULT NULL,
  `twelfth_percentage` decimal(5,2) DEFAULT NULL,
  `student_id` int DEFAULT NULL,
  PRIMARY KEY (`profile_id`),
  UNIQUE KEY `user_id` (`user_id`),
  UNIQUE KEY `student_id` (`student_id`),
  CONSTRAINT `student_profiles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_profiles`
--

LOCK TABLES `student_profiles` WRITE;
/*!40000 ALTER TABLE `student_profiles` DISABLE KEYS */;
INSERT INTO `student_profiles` VALUES (4,NULL,'Tanisha Agrawat',NULL,NULL,'Computer Engineering','General',NULL,'2026-10-31 15:07:51',100000,'Female',82.75,91.90,75.06,25001141),(6,NULL,'Tanisha',NULL,NULL,'Computer Engineering','General',NULL,'2026-11-01 15:41:11',10000,'Female',82.75,91.00,90.00,2500999),(9,NULL,'Disha',NULL,NULL,'Computer Engineering','General',NULL,'2026-11-01 20:35:29',500,'Male',100.00,80.00,85.00,25001099),(10,NULL,'tanisha',NULL,NULL,'Computer Engineering','General',NULL,'2026-11-02 05:05:20',100000,'Female',83.00,93.00,99.00,2500789);
/*!40000 ALTER TABLE `student_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 17:18:01
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: findmycollege
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 17:18:01
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: scholarship
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `scholarship_criteria`
--

DROP TABLE IF EXISTS `scholarship_criteria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `scholarship_criteria` (
  `scholarship_id` varchar(20) NOT NULL,
  `scholarship_name` varchar(200) DEFAULT NULL,
  `provider` varchar(200) DEFAULT NULL,
  `scheme_type` varchar(100) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `rank_based` varchar(10) DEFAULT NULL,
  `family_income_limit` bigint DEFAULT NULL,
  `min_percentile` decimal(5,2) DEFAULT NULL,
  `admission_type` varchar(50) DEFAULT NULL,
  `opening_rank` int DEFAULT NULL,
  `closing_rank` int DEFAULT NULL,
  `eligible_course` text,
  `domicile_required` varchar(50) DEFAULT NULL,
  `tution_fee_benefit` text,
  `hostel_benefit` text,
  `stipend_amount` varchar(255) DEFAULT NULL,
  `required_documents` text,
  `renewal_required` varchar(10) DEFAULT NULL,
  `application_start_date` date DEFAULT NULL,
  `application_end_date` date DEFAULT NULL,
  `official_website` varchar(500) DEFAULT NULL,
  `last_verified_date` date DEFAULT NULL,
  PRIMARY KEY (`scholarship_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scholarship_criteria`
--

LOCK TABLES `scholarship_criteria` WRITE;
/*!40000 ALTER TABLE `scholarship_criteria` DISABLE KEYS */;
INSERT INTO `scholarship_criteria` VALUES ('GJ-SCH-001','Mukhyamantri Yuva Swavalamban Yoja (MYSY)','Education Department, Govt of Gujarat','State Govt','Merit','Both','NO',600000,80.00,'Merit Based',3,0,'Diploma and degree (UG) courses incl. Medical, Dental, Engineering, Pharmacy, Architecture, Agriculture, Ayurved, Homeopathy, Nursing, Physiotherapy, Para-medical, Veteriry, BA/BCom/BSc/BBA/BCA. PG not covered. MBBS via NEET (no Class 12 percentile condition)','Gujarat','50% of tuition fee, capped per year: Medical/Dental Rs 2,00,000; Engineering/Pharmacy/Architecture/Agriculture/Ayurved/Homeopathy/Nursing/Physiotherapy/Para-medical/Veteriry Rs 50,000; Diploma Rs 25,000; BA/BCom/BSc/BBA/BCA Rs 10,000. Plus one-time book & equipment grant Rs 3,000-10,000 (Medical 10,000; Engg etc. 5,000; Diploma 3,000)','Rs 12,000/yr (Rs 1,200 x 10 months) if studying outside home taluka and no government hostel seat; rent agreement needed if renting','','Aadhaar; Ration card; Class 10/12 marksheet; Admission committee letter; Tuition fee receipts; Self-declaration; Parent\'s income certificate (Talati-cum-Mantri/Mamlatdar/TDO; 2023-24 certificates expired 31 Mar 2026); Principal\'s certificate on letterhead; Hostel receipts or rent agreement (if claiming hostel aid); Bank passbook first page. Renewal: previous-year marksheets, principal\'s renewal certificate, fee receipts','Yes','0000-00-00','2026-10-30','https://mysy.gujarat.gov.in/','2026-10-31'),('GJ-SCH-002','Mukhyamantri Kanya Kelavani Nidhi (MKKN)','Education Department, Govt of Gujarat','State Govt','Girls','Girls','NO',600000,80.00,'NEET',0,0,'MBBS in government / government-aided medical colleges in Gujarat','Gujarat','50% of tuition fee, up to Rs 4,00,000 per year','','','Class 12 marksheet (80 percentile or above); Income certificate below Rs 6 lakh (Mamlatdar); Aadhaar; Aadhaar-seeded NPCI-mapped bank account; Admission letter and fee receipts; Help Centre verification','Yes','0000-00-00','2026-10-31','https://mysy.gujarat.gov.in/','2026-10-31'),('GJ-SCH-003','Post-Matric Scholarship for SC Students (Centrally Sponsored, BCK-6.1)','Dept of Social Justice & Empowerment (Directorate of SC Welfare), Govt of Gujarat (60% Centre : 40% State)','Centrally Sponsored','SC','Both','NO',250000,0.00,'Any',0,0,'Post-matric: Std 11-12, Diploma, ITI, UG, PG, PhD at recognised institutions','Gujarat','Approved tuition fee at central rates; freeship-card students: fee credited to student account for payment to college within 7 days','Included in educatiol/maintence allowance (central rates)','','Caste certificate; Parent\'s income certificate (Mamlatdar/TDO/Talati-cum-Mantri); Class 10 and later marksheets; Bank passbook first page or cancelled cheque (Aadhaar-seeded); Aadhaar and ration card number; Fee receipt (not needed for freeship-card students); Hostel certificate (hostellers); Disability certificate (if applicable); Passport-size photo; No-break/no-other-scholarship declaration; NSP OTR number (central schemes)','Yes','0000-00-00','2026-10-31','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-004','Post-Matric Scholarship for SC Students (State, BCK-5 / BCK-5A)','Dept of Social Justice & Empowerment (Directorate of SC Welfare), Govt of Gujarat','State Govt','SC','Both','NO',600000,0.00,'Any',0,0,'Post-matric: Std 11-12 and college courses after Class 10','Gujarat','Educatiol allowance plus tuition fee after the 50% criterion in the government resolution is checked','','','Caste certificate; Parent\'s income certificate (Mamlatdar/TDO/Talati-cum-Mantri); Class 10 and later marksheets; Bank passbook first page or cancelled cheque (Aadhaar-seeded); Aadhaar and ration card number; Fee receipt (not needed for freeship-card students); Hostel certificate (hostellers); Disability certificate (if applicable); Passport-size photo; No-break/no-other-scholarship declaration; NSP OTR number (central schemes)','Yes','0000-00-00','2026-10-31','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-005','Umbrella Post-Matric Scholarship for ST Students (GOI)','Tribal Development Department, Govt of Gujarat (Centre-State shared)','Centrally Sponsored','ST','Both','NO',250000,0.00,'Any',0,0,'Post-matric: Std 11-12 and college courses','Gujarat','Approved tuition fee plus maintence allowance (central rates)','Included in maintence allowance','','Caste certificate; Parent\'s income certificate (Mamlatdar/TDO/Talati-cum-Mantri); Class 10 and later marksheets; Bank passbook first page or cancelled cheque (Aadhaar-seeded); Aadhaar and ration card number; Fee receipt (not needed for freeship-card students); Hostel certificate (hostellers); Disability certificate (if applicable); Passport-size photo; No-break/no-other-scholarship declaration; NSP OTR number (central schemes)','Yes','0000-00-00','2026-11-30','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-006','Post-Matric Scholarship for ST Students (State, VKY-156 / VKY-8)','Tribal Development Department, Govt of Gujarat','State Govt','ST','Both','NO',600000,0.00,'Any',0,0,'Post-matric: Std 11-12 and college courses','Gujarat','Tuition fee plus maintence allowance','Included in maintence allowance','','Caste certificate; Parent\'s income certificate (Mamlatdar/TDO/Talati-cum-Mantri); Class 10 and later marksheets; Bank passbook first page or cancelled cheque (Aadhaar-seeded); Aadhaar and ration card number; Fee receipt (not needed for freeship-card students); Hostel certificate (hostellers); Disability certificate (if applicable); Passport-size photo; No-break/no-other-scholarship declaration; NSP OTR number (central schemes)','Yes','0000-00-00','2026-11-30','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-007','Post-Matric Scholarship for SEBC Students (State, BCK-78)','Directorate of Developing Castes Welfare, Govt of Gujarat','State Govt','SEBC,OBC','Both','NO',600000,0.00,'Any',0,0,'Post-matric: Std 11-12 and college courses (SEBC and NT-DNT students)','Gujarat','','','1500-5000 per year (by course group and hosteller/day scholar)','Caste certificate; Parent\'s income certificate (Mamlatdar/TDO/Talati-cum-Mantri); Class 10 and later marksheets; Bank passbook first page or cancelled cheque (Aadhaar-seeded); Aadhaar and ration card number; Fee receipt (not needed for freeship-card students); Hostel certificate (hostellers); Disability certificate (if applicable); Passport-size photo; No-break/no-other-scholarship declaration; NSP OTR number (central schemes)','Yes','0000-00-00','2026-09-30','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-008','PM YASASVI Post-Matric Scholarship for OBC, EBC and DNT Students','Directorate of Developing Castes Welfare, Govt of Gujarat / Ministry of Social Justice & Empowerment (via Digital Gujarat and NSP)','Centrally Sponsored','OBC,EBC,DNT','Both','NO',250000,0.00,'Any',0,0,'Post-matric: college courses grouped A-D by institute/course','Gujarat','Group A: allowance Rs 10,000 + tuition up to Rs 10,000; Group B: Rs 8,000 + up to Rs 5,000; Group C: Rs 6,000 + up to Rs 2,000; Group D: Rs 5,000 (no tuition)','','5000-10000 per year (academic allowance by group)','Caste certificate; Parent\'s income certificate (Mamlatdar/TDO/Talati-cum-Mantri); Class 10 and later marksheets; Bank passbook first page or cancelled cheque (Aadhaar-seeded); Aadhaar and ration card number; Fee receipt (not needed for freeship-card students); Hostel certificate (hostellers); Disability certificate (if applicable); Passport-size photo; No-break/no-other-scholarship declaration; NSP OTR number (central schemes)','Yes','0000-00-00','2026-09-30','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-009','Food Bill Assistance - SC and ST Hostellers','Dept of Social Justice & Empowerment (Directorate of SC Welfare), Govt of Gujarat / Tribal Development Department, Govt of Gujarat','State Govt','SC,ST','Both','NO',600000,0.00,'Any',0,0,'Students in college-attached hostels (post-matric)','Gujarat','','Food bill assistance Rs 1,500 per month for 10 months (Rs 15,000/yr)','','Caste certificate; Parent\'s income certificate (Mamlatdar/TDO/Talati-cum-Mantri); Class 10 and later marksheets; Bank passbook first page or cancelled cheque (Aadhaar-seeded); Aadhaar and ration card number; Fee receipt (not needed for freeship-card students); Hostel certificate (hostellers); Disability certificate (if applicable); Passport-size photo; No-break/no-other-scholarship declaration; NSP OTR number (central schemes)','Yes','0000-00-00','2026-10-31','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-010','Food Bill Assistance - SEBC and DNT Medical/Engineering Hostellers','Directorate of Developing Castes Welfare, Govt of Gujarat','State Govt','SEBC,OBC','Both','NO',0,0.00,'Any',0,0,'Medical and Engineering students (SEBC and DNT) living in hostels','Gujarat','','Food bill assistance Rs 15,000 per year',' ','Caste certificate; Parent\'s income certificate (Mamlatdar/TDO/Talati-cum-Mantri); Class 10 and later marksheets; Bank passbook first page or cancelled cheque (Aadhaar-seeded); Aadhaar and ration card number; Fee receipt (not needed for freeship-card students); Hostel certificate (hostellers); Disability certificate (if applicable); Passport-size photo; No-break/no-other-scholarship declaration; NSP OTR number (central schemes)','Yes','0000-00-00','2026-09-30','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-011','Instrumental (Equipment) Assistance - First-Year Medical, Engineering, Diploma','Dept of Social Justice & Empowerment (Directorate of SC Welfare), Govt of Gujarat / Directorate of Developing Castes Welfare, Govt of Gujarat / Tribal Development Department, Govt of Gujarat','State Govt','SC,ST,SEBC','Both','NO',600000,0.00,'Any',0,0,'First-year Medical, Engineering and Diploma students (SC, ST, SEBC)','Gujarat','','','5000-15000 one-time (Medical 15,000; Engineering 10,000; Diploma 5,000)','Caste certificate; Parent\'s income certificate (Mamlatdar/TDO/Talati-cum-Mantri); Class 10 and later marksheets; Bank passbook first page or cancelled cheque (Aadhaar-seeded); Aadhaar and ration card number; Fee receipt (not needed for freeship-card students); Hostel certificate (hostellers); Disability certificate (if applicable); Passport-size photo; No-break/no-other-scholarship declaration; NSP OTR number (central schemes)','No','0000-00-00','2026-10-31','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-012','Fellowship for M.Phil and Ph.D (SC and SEBC)','Dept of Social Justice & Empowerment (Directorate of SC Welfare), Govt of Gujarat / Directorate of Developing Castes Welfare, Govt of Gujarat','State Govt','SC,SEBC','Both','NO',600000,0.00,'Merit Based',0,0,'M.Phil and Ph.D research students','Gujarat','','','25000 per year (M.Phil); up to 100000 per year (Ph.D)','Caste certificate; Parent\'s income certificate (Mamlatdar/TDO/Talati-cum-Mantri); Class 10 and later marksheets; Bank passbook first page or cancelled cheque (Aadhaar-seeded); Aadhaar and ration card number; Fee receipt (not needed for freeship-card students); Hostel certificate (hostellers); Disability certificate (if applicable); Passport-size photo; No-break/no-other-scholarship declaration; NSP OTR number (central schemes)','Yes','0000-00-00','2026-10-31','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-013','Tuition Coaching Assistance - Std 11-12 Science (SC and SEBC)','Dept of Social Justice & Empowerment (Directorate of SC Welfare), Govt of Gujarat / Directorate of Developing Castes Welfare, Govt of Gujarat','State Govt','SC,SEBC','Both','NO',600000,70.00,'Merit Based',0,0,'Std 11 and Std 12 Science stream (coaching for competitive exams)','Gujarat','Rs 15,000 for Std 11 and Rs 15,000 for Std 12 (coaching assistance)','','','Caste certificate; Parent\'s income certificate (Mamlatdar/TDO/Talati-cum-Mantri); Class 10 and later marksheets; Bank passbook first page or cancelled cheque (Aadhaar-seeded); Aadhaar and ration card number; Fee receipt (not needed for freeship-card students); Hostel certificate (hostellers); Disability certificate (if applicable); Passport-size photo; No-break/no-other-scholarship declaration; NSP OTR number (central schemes)','Yes','0000-00-00','2026-09-30','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-014','ITI Stipend for SC Students','Dept of Social Justice & Empowerment (Directorate of SC Welfare), Govt of Gujarat','State Govt','SC','Both','NO',0,0.00,'Any',0,0,'ITI courses','Gujarat','','','400 per month','Caste certificate; Parent\'s income certificate (Mamlatdar/TDO/Talati-cum-Mantri); Class 10 and later marksheets; Bank passbook first page or cancelled cheque (Aadhaar-seeded); Aadhaar and ration card number; Fee receipt (not needed for freeship-card students); Hostel certificate (hostellers); Disability certificate (if applicable); Passport-size photo; No-break/no-other-scholarship declaration; NSP OTR number (central schemes)','Yes','0000-00-00','2026-10-31','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-015','Swami Vivekand Scheme (SEBC, EBC, Minority, DNT)','Directorate of Developing Castes Welfare, Govt of Gujarat','State Govt','SEBC,OBC','Both','NO',0,0.00,'Any',0,0,'ITI / skill courses (as per scheme)','Gujarat','','','4800 per year (Rs 400 per month, up to 12 months)','Caste certificate; Parent\'s income certificate (Mamlatdar/TDO/Talati-cum-Mantri); Class 10 and later marksheets; Bank passbook first page or cancelled cheque (Aadhaar-seeded); Aadhaar and ration card number; Fee receipt (not needed for freeship-card students); Hostel certificate (hostellers); Disability certificate (if applicable); Passport-size photo; No-break/no-other-scholarship declaration; NSP OTR number (central schemes)','Yes','0000-00-00','2026-09-30','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-016','Post-Matric Scholarship for Minorities (Gujarat State)','Developing Castes Welfare Dept (Minorities Cell), Govt of Gujarat','State Govt','Minority','Both','NO',200000,33.00,'Any',0,0,'Post-matric: UG, PG, Diploma, ITI and professiol courses','Gujarat','','','Up to 20000 per year (approx.)','Minority self-declaration certificate; Income certificate (Mamlatdar); Domicile; Aadhaar; Bank account proof; Academic records; Marksheet (renewal)','Yes','0000-00-00','2026-11-30','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-017','Pre-Matric Scholarship for SC Students (Std 9-10)','Dept of Social Justice & Empowerment (Directorate of SC Welfare), Govt of Gujarat','State Govt','SC','Both','NO',250000,35.00,'Any',0,0,'School: Std 9-10 (pre-matric)','Gujarat','','','3500 per year (day scholar); 7000 per year (hosteller)','Caste certificate; Income certificate; Previous-year marksheet; Aadhaar; Bank details','Yes','0000-00-00','0000-00-00','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-018','Pre-Matric Scholarship for SEBC Students (Std 1-10)','Directorate of Developing Castes Welfare, Govt of Gujarat','State Govt','SEBC,OBC','Both','NO',600000,0.00,'Any',0,0,'School: Std 1-10 in government/aided schools','Gujarat','','','500-1000 per year (Boys Std 1-8: 750; Boys Std 9-10: 1000; Girls Std 1-5: 500; Girls Std 6-10: 1000)','Caste certificate; Income certificate (Std 9-10); Bofide certificate; Aadhaar; Bank details','Yes','0000-00-00','0000-00-00','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-019','Pre-Matric Scholarship for Economically Backward Class (Std 1-10)','Directorate of Developing Castes Welfare, Govt of Gujarat','State Govt','EBC','Both','NO',600000,0.00,'Any',0,0,'School: Std 1-10 in government/aided schools','Gujarat','','','500-1000 per year (Boys Std 1-8: 750; Boys Std 9-10: 1000; Girls Std 1-5: 500; Girls Std 6-10: 1000)','Income certificate (Std 9-10); Bofide certificate; Aadhaar; Bank details','Yes','0000-00-00','0000-00-00','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-020','Pre-Matric Scholarship for Minority Castes (Std 1-10)','Developing Castes Welfare Dept (Minorities Cell), Govt of Gujarat','State Govt','Minority','Both','NO',600000,0.00,'Any',0,0,'School: Std 1-10 in government/aided schools','Gujarat','','','500-1000 per year (Boys Std 1-8: 750; Boys Std 9-10: 1000; Girls Std 1-5: 500; Girls Std 6-10: 1000)','Minority declaration; Income certificate (Std 9-10); Bofide certificate; Aadhaar; Bank details','Yes','0000-00-00','0000-00-00','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-021','GOI Pre-Matric Scholarship for ST Students (Std 9-10, 75:25)','Tribal Development Department, Govt of Gujarat','Centrally Sponsored','ST','Both','NO',250000,0.00,'Any',0,0,'School: Std 9-10 (pre-matric)','Gujarat','','','','Caste certificate; Income certificate; Previous-year pass marksheet; Aadhaar; Bank details','Yes','0000-00-00','0000-00-00','https://www.digitalgujarat.gov.in/','2026-10-31'),('GJ-SCH-022','mo Lakshmi Yoja','Education Department, Govt of Gujarat','State Govt','Girls','Girls','NO',0,0.00,'Any',0,0,'School: Class 9-12 girl students in government, aided and private schools','Gujarat','','','50000 total over Class 9-12 (paid in annual instalments via DBT)','Aadhaar; Bank passbook; Domicile, age and income-category proof (collected through school nodal officer)','Yes','0000-00-00','0000-00-00','https://en.vikaspedia.in/viewcontent/schemesall/state-specific-schemes/welfare-schemes-of-gujarat/mo-lakshmi-yoja','2026-10-31'),('GJ-SCH-023','mo Saraswati Vigyan Sadha Yoja','Education Department, Govt of Gujarat','State Govt','Merit','Both','NO',600000,0.00,'Any',0,0,'School: Class 11-12 Science stream','Gujarat','','','25000 total over Class 11-12 (Rs 1,000/month x 10 months instalments, DBT)','Aadhaar card (both sides); Bank passbook (student or mother); Admission proof (through school nodal officer)','Yes','0000-00-00','0000-00-00','https://en.vikaspedia.in/viewcontent/schemesall/state-specific-schemes/welfare-schemes-of-gujarat/mo-saraswati-vigyan-sadha-yoja','2026-10-31'),('GJ-SCH-024','mo Kaushalya Lakshmi Yoja','Labour, Skill Development & Employment Dept, Govt of Gujarat','State Govt','Girls','Girls','NO',0,0.00,'Any',0,0,'Female trainees in Government ITIs of Gujarat','Gujarat','','','','Admission, verification and bank formalities through the concerned Government ITI; attendance requirement','Yes','0000-00-00','0000-00-00','','2026-10-31'),('GJ-SCH-025','Central Sector Scheme of Scholarship for College and University Students (CSSS / PM-USP)','Department of Higher Education, Ministry of Education, GoI','Cental Govt','Merit','Both','NO',450000,80.00,'Merit Based',0,0,'Regular full-time UG and PG degree courses at recognised institutions','India','','','12000 per year (UG yrs 1-3); 20000 per year (UG yr 4-5 / PG)','Class 12 marksheet (above 80th percentile in stream); Income certificate (up to Rs 4.5 lakh); College bofide and fee structure; Aadhaar and Aadhaar-seeded bank details; Caste certificate (if applicable)','Yes','0000-00-00','2026-10-31','https://scholarships.gov.in/','2026-10-31'),('GJ-SCH-026','AICTE Pragati Scholarship for Girl Students','AICTE, Ministry of Education, GoI','Centrall Govt','Girls (Technical)','Girls','NO',800000,0.00,'Any',0,0,'AICTE-approved technical degree/diploma, 1st year or 2nd year (lateral entry); max 2 girls per family','India','Included in Rs 50,000/yr package (tuition + incidentals)','','50,000','Income certificate (state/UT issued, up to Rs 8 lakh); Admission proof; Aadhaar; Bank details; Marksheets; NSP OTR','Yes','0000-00-00','2026-10-31','https://www.aicte-india.org/schemes/students-development-schemes','2026-10-31'),('GJ-SCH-027','AICTE Saksham Scholarship (Differently-Abled Students)','AICTE, Ministry of Education, GoI','Centrall Govt','Disability','Both','NO',800000,0.00,'Any',0,0,'AICTE-approved technical degree/diploma, 1st year or 2nd year (lateral entry); at least 40% benchmark disability','India','Included in Rs 50,000/yr package','','50,000','Disability certificate (40% or more); Income certificate (up to Rs 8 lakh); Admission proof; Aadhaar; Bank details','Yes','0000-00-00','2026-10-31','https://www.aicte-india.org/schemes/students-development-schemes','2026-10-31'),('GJ-SCH-028','AICTE Swath Scholarship (Orphans / Wards of Deceased or Disabled Parents)','AICTE, Ministry of Education, GoI','Centrall Govt','Need,Merit','Both','NO',800000,0.00,'Any',0,0,'AICTE-approved technical degree/diploma','India','Included in Rs 50,000/yr package','','50,000','Proof of orphan status / parent\'s death or disability certificate; Income certificate; Admission proof; Aadhaar; Bank details','Yes','0000-00-00','0000-00-00','https://www.aicte-india.org/schemes/students-development-schemes','2026-10-31'),('GJ-SCH-029','Post-Matric Scholarship for Minorities (Central, Ministry of Minority Affairs)','Ministry of Minority Affairs, GoI (via NSP)','Centrall Govt','Minority','Both','NO',200000,50.00,'Any',0,0,'Post-matric courses (Class 11 to PhD) for notified minority communities','India','Admission and tuition fee reimbursement as per scheme norms','Maintence allowance for hostellers/day scholars as per scheme norms','','Minority self-declaration; Income certificate; Previous-year marksheet; Fee receipt; Aadhaar; Bank details; NSP OTR','Yes','0000-00-00','2026-10-31','https://scholarships.gov.in/','2026-10-31'),('GJ-SCH-030','Merit-cum-Means Scholarship for Minorities (Professiol and Technical UG/PG)','Ministry of Minority Affairs, GoI (via NSP)','Centrall Govt','Minority','Both','NO',250000,50.00,'Merit Based',0,0,'Professiol and technical UG/PG courses','India','Course fee reimbursement plus maintence allowance as per scheme norms','Maintence allowance as per scheme norms','','Minority self-declaration; Income certificate; Class 12/qualifying marksheet; Fee receipt; Aadhaar; Bank details; NSP OTR','Yes','0000-00-00','2026-10-31','https://scholarships.gov.in/','2026-10-31'),('GJ-SCH-031','tiol Means-cum-Merit Scholarship Scheme (NMMSS)','Ministry of Education, GoI (state selection via exam)','Centrall Govt','Merit','Both','NO',350000,55.00,'Merit Based',0,0,'School: Class 9-12 (after Class 8; selected through state-level exam)','Gujarat','','','12,000','Class 8 marksheet; Income certificate; Aadhaar; Bank details; School bofide (NSP renewal each year)','Yes','0000-00-00','2026-09-30','https://scholarships.gov.in/','2026-10-31'),('GJ-SCH-032','Reliance Foundation Undergraduate Scholarships 2026-27','Reliance Foundation','Private/Corporate','Merit','Both','NO',1500000,60.00,'Merit Based',0,0,'First-year UG degree courses in any stream (full-time)','India','Up to Rs 2,00,000 over the degree duration (for academic expenses)','','','Class 12 marksheet; Income proof; Aadhaar/ID; Admission proof; Aptitude test (mandatory)','Yes','0000-00-00','2026-10-05','https://scholarships.reliancefoundation.org/','2026-10-31'),('GJ-SCH-033','Reliance Foundation Postgraduate Scholarships 2026-27','Reliance Foundation','Private/Corporate','Merit','Both','NO',0,0.00,'Merit Based',0,0,'First-year PG in select fields (full-time)','India','Up to Rs 6,00,000 over the programme','','','Essays and statement of purpose; Academic records; ID proof; Aptitude test','No','0000-00-00','2026-10-05','https://scholarships.reliancefoundation.org/','2026-10-31'),('GJ-SCH-034','HDFC Bank Parivartan\'s ECSS Programme 2026-27','HDFC Bank (Parivartan CSR)','Private/Corporate','Need','Both','NO',250000,55.00,'Merit Based',0,0,'Class 1-12, Diploma, ITI, Polytechnic, UG and PG (general and professiol)','India','','','15000-75000 per year (by level: Class 1-6: 15,000; Class 7-12/Diploma/ITI: 18,000; UG general: 30,000; higher for professiol/PG up to 75,000)','Aadhaar/ID; Previous-year marksheet (55%+); Income proof; Admission/fee receipt; Bank details; Proof of crisis (if applicable)','No','0000-00-00','2026-10-31','https://www.parivartanecss.com/','2026-10-31'),('GJ-SCH-035','LIC Golden Jubilee Scholarship Scheme 2026','LIC Golden Jubilee Foundation','Private/Corporate','Need,Merit','Both','NO',450000,60.00,'Merit Based',0,0,'First-year UG, Diploma and ITI courses admitted in 2026-27 (not PG)','India','','','15000-50000 per year (varies by course)','Class 10/12 marksheets; Income proof (Rs 4.5 lakh); Admission proof; Aadhaar; Bank details','Yes','0000-00-00','2026-10-15','https://licindia.in/documents/d/guest/golden-jubilee-scholarship-scheme-2026','2026-10-31'),('GJ-SCH-036','LIC HFL Vidyadhan Scholarship','LIC Housing Fince Ltd','Private/Corporate','Need,Merit','Both','NO',360000,60.00,'Merit Based',0,0,'Class 11-12, UG and PG','India','','','15000 per year (Class 11-12); up to 25000 per year (UG/PG)','Marksheets; Income proof; Aadhaar; Bank details; Admission proof','Yes','0000-00-00','2026-12-31','https://www.lichousing.com/','2026-10-31'),('GJ-SCH-037','Tata Capital Pankh Scholarship Programme 2026-27','Tata Capital Ltd','Private/Corporate','Need,Merit','Both','NO',250000,60.00,'Merit Based',0,0,'Class 11-12, UG (general), Diploma and ITI','India','','','10000-100000 per year (varies; some sources cite 80% of fees)','Government ID (Aadhaar); Marksheet (60%+); Income proof; Passport photo; Disability/caste certificate (if applicable)','No','0000-00-00','0000-00-00','https://www.tatacapital.com/','2026-10-31'),('GJ-SCH-038','Aditya Birla Capital Scholarship Program 2026-27 (Girls)','Aditya Birla Capital Foundation','Private/Corporate','Girls','Girls','NO',600000,60.00,'Merit Based',0,0,'Class 9-12, Polytechnic Diploma, UG and PG at government schools/colleges','India','','','24000-60000 per year (one-time grant by level)','Marksheet (60%+); Income proof; ID proof; Admission proof; Bank details','No','0000-00-00','2026-10-30','https://www.adityabirlacapital.com/','2026-10-31'),('GJ-SCH-039','Aditya Birla Scholarship Programme (ABG Scholars)','Aditya Birla Group','Private/Corporate','Merit','Both','NO',0,0.00,'Merit Based',0,0,'UG/PG/professiol courses at select institutes (top rankers only)','India','','','','Application form; Letters of recommendation; Entrance exam scorecard (CAT/JEE/CLAT etc.)','No','0000-00-00','0000-00-00','https://www.adityabirlascholars.net/','2026-10-31'),('GJ-SCH-040','Kotak Kanya Scholarship 2026-27','Kotak Education Foundation','Private/Corporate','Girls','Girls','NO',600000,75.00,'Merit Based',0,0,'Professiol graduation degrees (e.g., Engineering, Medicine)','India','','','1,50,000','Class 12 marksheet; Income proof; Admission proof; Aadhaar; Bank details','Yes','0000-00-00','2026-08-31','https://www.kotakeducationfoundation.org/','2026-10-31'),('GJ-SCH-041','PDEU Merit Scholarship (Full Tuition Waiver)','Pandit Deendayal Energy University (PDEU), Gandhigar','College-Specific','Merit','Both','YES',0,0.00,'JEE Main',1,30,'B.Tech (Computer, ICT, Civil, Mechanical, Electrical, Chemical, Petroleum)','India','Full tuition fee waiver from 1st semester (about 6 students per branch)','','','Admission letter; JEE Main/ACPC rank proof; Income certificate (MCM, up to Rs 8 lakh); Caste certificate (SC/ST) ; Fee receipts','Yes','0000-00-00','0000-00-00','https://www.pdpu.ac.in/','2026-10-31'),('GJ-SCH-042','PDEU Merit-cum-Means Scholarship - SC/ST (Half Tuition Waiver)','Pandit Deendayal Energy University (PDEU), Gandhigar','College-Specific','Merit,Means','Both','YES',800000,0.00,'JEE Main',1,30,'B.Tech (same branches as PDEU Merit Scholarship)','India','50% tuition fee waiver from 1st semester (about 2 students per branch)','','','Admission letter; JEE Main/ACPC rank proof; Income certificate (MCM, up to Rs 8 lakh); Caste certificate (SC/ST) ; Fee receipts','Yes','0000-00-00','0000-00-00','https://www.pdpu.ac.in/','2026-10-31'),('GJ-SCH-043','PDEU Merit-cum-Means Scholarship - Female Students (Half Tuition Waiver)','Pandit Deendayal Energy University (PDEU), Gandhigar','College-Specific','Merit,Means','Girls','YES',800000,0.00,'JEE Main',1,30,'B.Tech (same branches as PDEU Merit Scholarship)','India','50% tuition fee waiver from 1st semester (about 2 students per branch)','','','Admission letter; JEE Main/ACPC rank proof; Income certificate (MCM, up to Rs 8 lakh); Caste certificate (SC/ST) ; Fee receipts','Yes','0000-00-00','0000-00-00','https://www.pdpu.ac.in/','2026-10-31'),('GJ-SCH-044','IIT Gandhigar Merit-cum-Means (MCM) Scholarship','Indian Institute of Technology Gandhigar','College-Specific','Merit,Means','Both','NO',450000,0.00,'Merit Based',0,0,'UG programmes (B.Tech etc.) - up to 25% of cohort','India','Full tuition fee waiver','','10000 per year (Rs 1,000/month x 10 months)','Admission proof; Income certificate (up to Rs 4.5 lakh); Institute MCM form','Yes','0000-00-00','0000-00-00','https://iitgn.ac.in/','2026-10-31'),('GJ-SCH-045','EDII PGDM-E Merit-cum-Means Scholarship','Entrepreneurship Development Institute of India (EDII), Gandhigar','College-Specific','Merit,Means','Both','NO',450000,0.00,'Merit Based',0,0,'PGDM (Entrepreneurship)','India','','','50,000','Admission proof; Parents\' income certificate (up to Rs 4.5 lakh)','Yes','0000-00-00','0000-00-00','https://www.ediindia.org/','2026-10-31'),('GJ-SCH-046','ACPC Tuition Fee Waiver Scheme (TFWS)','AICTE scheme implemented through ACPC, Govt of Gujarat','Central Govt','Merit,Means','Both','NO',800000,0.00,'GUJCET',0,0,'BE/B.Tech and B.Pharm (engineering and pharmacy sanctioned seats) in government, grant-in-aid and self-finced AICTE-approved institutes admitted through ACPC merit','Gujarat','100% tuition fee waiver for the full course (5% supernumerary seats; typically Rs 60,000-1,00,000 per year in self-finced institutes). Exam, library, hostel and other fees are payable by the student','','','Income certificate (up to Rs 8 lakh, from competent authority); TFWS option selected during ACPC registration (cannot be added later); admission strictly on ACPC merit number; standard ACPC documents','No','0000-00-00','0000-00-00','https://acpc.gujarat.gov.in/','2026-10-31'),('GJ-SCH-047','Chief Minister Scholarship Scheme (CMSS)','Education Department, Govt of Gujarat','State Govt','Merit,Means','Both','NO',450000,0.00,'Any',0,0,'UG degree courses incl. Engineering and Pharmacy (UG only; Class 10+2 passed from Gujarat Board)','Gujarat','50% of annual tuition fee, up to Rs 50,000 per year (some sources state up to Rs 1,00,000)','','','Digital Gujarat registration; Class 12 marksheet; Income certificate (up to Rs 4.5 lakh); Admission proof and fee receipts; Aadhaar; Bank details; SC/ST certificate, parent\'s death certificate or e-Shramik card where applicable','Yes','0000-00-00','0000-00-00','https://scholarships.gujarat.gov.in/','2026-10-31'),('GJ-SCH-048','PDEU Merit Scholarship - ACPC Quota (Full Tuition Waiver)','Pandit Deendayal Energy University (PDEU), Gandhigar','College-Specific','Merit','Both','YES',0,0.00,'GUJCET',1,700,'B.Tech (Computer, ICT, Civil, Mechanical, Electrical, Chemical, Petroleum) - admission on ACPC seats','Gujarat','Full tuition fee waiver from 1st semester (about 6 students per branch)','','','Admission letter (ACPC allotment); ACPC merit number proof; Income certificate (MCM, up to Rs 8 lakh); Caste certificate (SC/ST); Fee receipts','Yes','0000-00-00','0000-00-00','https://www.pdpu.ac.in/','2026-10-31'),('GJ-SCH-049','PDEU Merit-cum-Means Scholarship - ACPC Quota, SC/ST (Half Tuition Waiver)','Pandit Deendayal Energy University (PDEU), Gandhigar','College-Specific','Merit,Means','Both','YES',800000,0.00,'GUJCET',1,700,'B.Tech (same branches) - admission on ACPC seats','Gujarat','50% tuition fee waiver from 1st semester (about 2 students per branch)','','','Admission letter (ACPC allotment); ACPC merit number proof; Income certificate (MCM, up to Rs 8 lakh); Caste certificate (SC/ST); Fee receipts','Yes','0000-00-00','0000-00-00','https://www.pdpu.ac.in/','2026-10-31'),('GJ-SCH-050','PDEU Merit-cum-Means Scholarship - ACPC Quota, Female Students (Half Tuition Waiver)','Pandit Deendayal Energy University (PDEU), Gandhigar','College-Specific','Merit,Means','Girls','YES',800000,0.00,'GUJCET',1,700,'B.Tech (same branches) - admission on ACPC seats','Gujarat','50% tuition fee waiver from 1st semester (about 2 students per branch)','','','Admission letter (ACPC allotment); ACPC merit number proof; Income certificate (MCM, up to Rs 8 lakh); Caste certificate (SC/ST); Fee receipts','Yes','0000-00-00','0000-00-00','https://www.pdpu.ac.in/','2026-10-31');
/*!40000 ALTER TABLE `scholarship_criteria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'me@gmail.com','123'),(2,'testuser@gmail.com','Test@123'),(5,'collegepriject2026@gmail.com','Demo@123'),(6,'tanisha@gmail.com','1234'),(7,'disha@gmail.com','12345'),(8,'ritika@gmail.com','123456'),(9,'tan@gmail.com','6789');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 17:18:01
