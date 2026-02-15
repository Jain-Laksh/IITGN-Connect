CREATE DATABASE  IF NOT EXISTS `college_social_media` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `college_social_media`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: college_social_media
-- ------------------------------------------------------
-- Server version	8.0.31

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
-- Table structure for table `alumni`
--

DROP TABLE IF EXISTS `alumni`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alumni` (
  `MemberID` int NOT NULL,
  `CurrentOrganization` varchar(100) DEFAULT NULL,
  `GraduationYear` int DEFAULT NULL,
  `Verified` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`MemberID`),
  CONSTRAINT `alumni_ibfk_1` FOREIGN KEY (`MemberID`) REFERENCES `member` (`MemberID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alumni`
--

LOCK TABLES `alumni` WRITE;
/*!40000 ALTER TABLE `alumni` DISABLE KEYS */;
INSERT INTO `alumni` VALUES (4,'Google',2020,1);
/*!40000 ALTER TABLE `alumni` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `campusgroup`
--

DROP TABLE IF EXISTS `campusgroup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `campusgroup` (
  `GroupID` int NOT NULL,
  `Name` varchar(100) DEFAULT NULL,
  `Description` text,
  `AdminID` int DEFAULT NULL,
  PRIMARY KEY (`GroupID`),
  KEY `AdminID` (`AdminID`),
  CONSTRAINT `campusgroup_ibfk_1` FOREIGN KEY (`AdminID`) REFERENCES `member` (`MemberID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `campusgroup`
--

LOCK TABLES `campusgroup` WRITE;
/*!40000 ALTER TABLE `campusgroup` DISABLE KEYS */;
INSERT INTO `campusgroup` VALUES (201,'AI Club','Artificial Intelligence Enthusiasts',5);
/*!40000 ALTER TABLE `campusgroup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `classattendance`
--

DROP TABLE IF EXISTS `classattendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `classattendance` (
  `AttendanceID` int NOT NULL,
  `CourseID` int DEFAULT NULL,
  `StudentID` int DEFAULT NULL,
  `RecordDate` date DEFAULT NULL,
  `Status` enum('Present','Absent') DEFAULT NULL,
  PRIMARY KEY (`AttendanceID`),
  KEY `CourseID` (`CourseID`),
  KEY `StudentID` (`StudentID`),
  CONSTRAINT `classattendance_ibfk_1` FOREIGN KEY (`CourseID`) REFERENCES `course` (`CourseID`) ON DELETE CASCADE,
  CONSTRAINT `classattendance_ibfk_2` FOREIGN KEY (`StudentID`) REFERENCES `student` (`MemberID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `classattendance`
--

LOCK TABLES `classattendance` WRITE;
/*!40000 ALTER TABLE `classattendance` DISABLE KEYS */;
INSERT INTO `classattendance` VALUES (1,101,1,'2025-02-01','Present'),(2,101,2,'2025-02-01','Absent');
/*!40000 ALTER TABLE `classattendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comment`
--

DROP TABLE IF EXISTS `comment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comment` (
  `CommentID` int NOT NULL AUTO_INCREMENT,
  `PostID` int DEFAULT NULL,
  `AuthorID` int DEFAULT NULL,
  `Content` text,
  `CreatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`CommentID`),
  KEY `PostID` (`PostID`),
  KEY `AuthorID` (`AuthorID`),
  CONSTRAINT `comment_ibfk_1` FOREIGN KEY (`PostID`) REFERENCES `post` (`PostID`) ON DELETE CASCADE,
  CONSTRAINT `comment_ibfk_2` FOREIGN KEY (`AuthorID`) REFERENCES `member` (`MemberID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comment`
--

LOCK TABLES `comment` WRITE;
/*!40000 ALTER TABLE `comment` DISABLE KEYS */;
INSERT INTO `comment` VALUES (1,301,2,'Same here! Looking forward.','2026-02-14 20:24:17');
/*!40000 ALTER TABLE `comment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course`
--

DROP TABLE IF EXISTS `course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course` (
  `CourseID` int NOT NULL,
  `CourseCode` varchar(10) DEFAULT NULL,
  `CourseName` varchar(100) DEFAULT NULL,
  `CourseSlot` varchar(5) DEFAULT NULL,
  `ProfessorID` int DEFAULT NULL,
  PRIMARY KEY (`CourseID`),
  UNIQUE KEY `CourseCode` (`CourseCode`),
  KEY `ProfessorID` (`ProfessorID`),
  CONSTRAINT `course_ibfk_1` FOREIGN KEY (`ProfessorID`) REFERENCES `professor` (`MemberID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course`
--

LOCK TABLES `course` WRITE;
/*!40000 ALTER TABLE `course` DISABLE KEYS */;
INSERT INTO `course` VALUES (101,'CS301','Database Systems','A1',3);
/*!40000 ALTER TABLE `course` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enrollment`
--

DROP TABLE IF EXISTS `enrollment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollment` (
  `StudentID` int NOT NULL,
  `CourseID` int NOT NULL,
  `EnrollmentDate` date DEFAULT NULL,
  `Semester` varchar(20) DEFAULT NULL,
  `Status` enum('Active','Completed','Dropped') DEFAULT NULL,
  PRIMARY KEY (`StudentID`,`CourseID`),
  KEY `CourseID` (`CourseID`),
  CONSTRAINT `enrollment_ibfk_1` FOREIGN KEY (`StudentID`) REFERENCES `student` (`MemberID`) ON DELETE CASCADE,
  CONSTRAINT `enrollment_ibfk_2` FOREIGN KEY (`CourseID`) REFERENCES `course` (`CourseID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollment`
--

LOCK TABLES `enrollment` WRITE;
/*!40000 ALTER TABLE `enrollment` DISABLE KEYS */;
INSERT INTO `enrollment` VALUES (1,101,'2025-01-10','Spring 2025','Active'),(2,101,'2025-01-10','Spring 2025','Active');
/*!40000 ALTER TABLE `enrollment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `groupmembership`
--

DROP TABLE IF EXISTS `groupmembership`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `groupmembership` (
  `GroupID` int NOT NULL,
  `MemberID` int NOT NULL,
  `Role` enum('Member','Moderator','Admin') DEFAULT 'Member',
  `JoinedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`GroupID`,`MemberID`),
  KEY `MemberID` (`MemberID`),
  CONSTRAINT `groupmembership_ibfk_1` FOREIGN KEY (`GroupID`) REFERENCES `campusgroup` (`GroupID`) ON DELETE CASCADE,
  CONSTRAINT `groupmembership_ibfk_2` FOREIGN KEY (`MemberID`) REFERENCES `member` (`MemberID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `groupmembership`
--

LOCK TABLES `groupmembership` WRITE;
/*!40000 ALTER TABLE `groupmembership` DISABLE KEYS */;
INSERT INTO `groupmembership` VALUES (201,1,'Member','2026-02-14 20:23:57'),(201,2,'Moderator','2026-02-14 20:23:57');
/*!40000 ALTER TABLE `groupmembership` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobpost`
--

DROP TABLE IF EXISTS `jobpost`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobpost` (
  `JobID` int NOT NULL AUTO_INCREMENT,
  `AlumniID` int DEFAULT NULL,
  `Title` varchar(100) DEFAULT NULL,
  `Company` varchar(100) DEFAULT NULL,
  `ApplicationLink` varchar(255) DEFAULT NULL,
  `Description` text,
  `PostedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`JobID`),
  KEY `AlumniID` (`AlumniID`),
  CONSTRAINT `jobpost_ibfk_1` FOREIGN KEY (`AlumniID`) REFERENCES `alumni` (`MemberID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobpost`
--

LOCK TABLES `jobpost` WRITE;
/*!40000 ALTER TABLE `jobpost` DISABLE KEYS */;
INSERT INTO `jobpost` VALUES (1,4,'Software Engineer Intern','Google','https://careers.google.com','Internship opportunity','2026-02-14 20:24:40');
/*!40000 ALTER TABLE `jobpost` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member`
--

DROP TABLE IF EXISTS `member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member` (
  `MemberID` int NOT NULL AUTO_INCREMENT,
  `Username` varchar(50) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `PasswordHash` varchar(255) NOT NULL,
  `ContactNumber` varchar(15) DEFAULT NULL,
  `MemberType` enum('Student','Professor','Alumni','Organization') NOT NULL,
  `CreatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`MemberID`),
  UNIQUE KEY `Username` (`Username`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member`
--

LOCK TABLES `member` WRITE;
/*!40000 ALTER TABLE `member` DISABLE KEYS */;
INSERT INTO `member` VALUES (1,'parth21','Parth Patel','parth@iit.ac.in','hash1','9876543210','Student','2026-02-14 20:15:43'),(2,'riya22','Riya Sharma','riya@iit.ac.in','hash2','9123456780','Student','2026-02-14 20:15:43'),(3,'dr_mehta','Dr Mehta','mehta@iit.ac.in','hash3','9000000001','Professor','2026-02-14 20:15:43'),(4,'alum_raj','Raj Verma','raj@alumni.edu.in','hash4','9888888888','Alumni','2026-02-14 20:15:43'),(5,'ai_club','AI Club','ai.club@iit.ac.in','hash5','9111111111','Organization','2026-02-14 20:15:43');
/*!40000 ALTER TABLE `member` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messattendance`
--

DROP TABLE IF EXISTS `messattendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `messattendance` (
  `MessRecordID` int NOT NULL,
  `StudentID` int DEFAULT NULL,
  `RecordDate` date DEFAULT NULL,
  `MealType` enum('Breakfast','Lunch','Dinner') DEFAULT NULL,
  `Status` enum('Eaten','Missed') DEFAULT NULL,
  PRIMARY KEY (`MessRecordID`),
  KEY `StudentID` (`StudentID`),
  CONSTRAINT `messattendance_ibfk_1` FOREIGN KEY (`StudentID`) REFERENCES `student` (`MemberID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messattendance`
--

LOCK TABLES `messattendance` WRITE;
/*!40000 ALTER TABLE `messattendance` DISABLE KEYS */;
INSERT INTO `messattendance` VALUES (1,1,'2025-02-01','Lunch','Eaten'),(2,2,'2025-02-01','Lunch','Missed');
/*!40000 ALTER TABLE `messattendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `organization`
--

DROP TABLE IF EXISTS `organization`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `organization` (
  `MemberID` int NOT NULL,
  `OrgType` enum('Technical Club','Cultural Club','Department','Admin','Fest') DEFAULT NULL,
  `FoundationDate` date DEFAULT NULL,
  `ContactEmail` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`MemberID`),
  CONSTRAINT `organization_ibfk_1` FOREIGN KEY (`MemberID`) REFERENCES `member` (`MemberID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `organization`
--

LOCK TABLES `organization` WRITE;
/*!40000 ALTER TABLE `organization` DISABLE KEYS */;
INSERT INTO `organization` VALUES (5,'Technical Club','2010-08-01','ai.club@iit.ac.in');
/*!40000 ALTER TABLE `organization` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `poll`
--

DROP TABLE IF EXISTS `poll`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `poll` (
  `PollID` int NOT NULL,
  `CreatorID` int DEFAULT NULL,
  `Question` varchar(255) DEFAULT NULL,
  `CreatedAt` timestamp NULL DEFAULT NULL,
  `ExpiresAt` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`PollID`),
  KEY `CreatorID` (`CreatorID`),
  CONSTRAINT `poll_ibfk_1` FOREIGN KEY (`CreatorID`) REFERENCES `member` (`MemberID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `poll`
--

LOCK TABLES `poll` WRITE;
/*!40000 ALTER TABLE `poll` DISABLE KEYS */;
INSERT INTO `poll` VALUES (401,1,'Which topic for next workshop?','2026-02-14 20:24:22','2025-02-28 18:30:00');
/*!40000 ALTER TABLE `poll` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `polloption`
--

DROP TABLE IF EXISTS `polloption`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `polloption` (
  `OptionID` int NOT NULL AUTO_INCREMENT,
  `PollID` int DEFAULT NULL,
  `OptionText` varchar(100) DEFAULT NULL,
  `CreatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`OptionID`),
  KEY `PollID` (`PollID`),
  CONSTRAINT `polloption_ibfk_1` FOREIGN KEY (`PollID`) REFERENCES `poll` (`PollID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `polloption`
--

LOCK TABLES `polloption` WRITE;
/*!40000 ALTER TABLE `polloption` DISABLE KEYS */;
INSERT INTO `polloption` VALUES (1,401,'Machine Learning','2026-02-14 20:24:29'),(2,401,'Computer Vision','2026-02-14 20:24:29'),(3,401,'Natural Language Processing','2026-02-14 20:24:29');
/*!40000 ALTER TABLE `polloption` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post`
--

DROP TABLE IF EXISTS `post`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post` (
  `PostID` int NOT NULL,
  `AuthorID` int DEFAULT NULL,
  `GroupID` int DEFAULT NULL,
  `Content` text,
  `ImageURL` varchar(255) DEFAULT NULL,
  `CreatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`PostID`),
  KEY `AuthorID` (`AuthorID`),
  KEY `GroupID` (`GroupID`),
  CONSTRAINT `post_ibfk_1` FOREIGN KEY (`AuthorID`) REFERENCES `member` (`MemberID`) ON DELETE CASCADE,
  CONSTRAINT `post_ibfk_2` FOREIGN KEY (`GroupID`) REFERENCES `campusgroup` (`GroupID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post`
--

LOCK TABLES `post` WRITE;
/*!40000 ALTER TABLE `post` DISABLE KEYS */;
INSERT INTO `post` VALUES (301,1,201,'Excited for AI workshop!',NULL,'2026-02-14 20:24:02');
/*!40000 ALTER TABLE `post` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `postlike`
--

DROP TABLE IF EXISTS `postlike`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `postlike` (
  `PostID` int NOT NULL,
  `MemberID` int NOT NULL,
  `LikedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`PostID`,`MemberID`),
  KEY `MemberID` (`MemberID`),
  CONSTRAINT `postlike_ibfk_1` FOREIGN KEY (`PostID`) REFERENCES `post` (`PostID`) ON DELETE CASCADE,
  CONSTRAINT `postlike_ibfk_2` FOREIGN KEY (`MemberID`) REFERENCES `member` (`MemberID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `postlike`
--

LOCK TABLES `postlike` WRITE;
/*!40000 ALTER TABLE `postlike` DISABLE KEYS */;
INSERT INTO `postlike` VALUES (301,2,'2026-02-14 20:24:11');
/*!40000 ALTER TABLE `postlike` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `professor`
--

DROP TABLE IF EXISTS `professor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `professor` (
  `MemberID` int NOT NULL,
  `Designation` enum('Assistant Professor','Associate Professor','Professor','Visiting Faculty') NOT NULL,
  `Department` varchar(100) DEFAULT NULL,
  `JoiningDate` date DEFAULT NULL,
  PRIMARY KEY (`MemberID`),
  CONSTRAINT `professor_ibfk_1` FOREIGN KEY (`MemberID`) REFERENCES `member` (`MemberID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `professor`
--

LOCK TABLES `professor` WRITE;
/*!40000 ALTER TABLE `professor` DISABLE KEYS */;
INSERT INTO `professor` VALUES (3,'Associate Professor','Computer Science','2015-07-15');
/*!40000 ALTER TABLE `professor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `profileclaimquestion`
--

DROP TABLE IF EXISTS `profileclaimquestion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `profileclaimquestion` (
  `ClaimID` int NOT NULL,
  `MemberID` int DEFAULT NULL,
  `QuestionText` varchar(255) DEFAULT NULL,
  `UserResponse` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ClaimID`),
  KEY `MemberID` (`MemberID`),
  CONSTRAINT `profileclaimquestion_ibfk_1` FOREIGN KEY (`MemberID`) REFERENCES `member` (`MemberID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `profileclaimquestion`
--

LOCK TABLES `profileclaimquestion` WRITE;
/*!40000 ALTER TABLE `profileclaimquestion` DISABLE KEYS */;
INSERT INTO `profileclaimquestion` VALUES (501,1,'Are you really in AI branch?','Yes');
/*!40000 ALTER TABLE `profileclaimquestion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `profileclaimvote`
--

DROP TABLE IF EXISTS `profileclaimvote`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `profileclaimvote` (
  `ClaimID` int NOT NULL,
  `VoterID` int NOT NULL,
  `IsAgree` tinyint(1) DEFAULT NULL,
  `VotedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ClaimID`,`VoterID`),
  KEY `VoterID` (`VoterID`),
  CONSTRAINT `profileclaimvote_ibfk_1` FOREIGN KEY (`ClaimID`) REFERENCES `profileclaimquestion` (`ClaimID`) ON DELETE CASCADE,
  CONSTRAINT `profileclaimvote_ibfk_2` FOREIGN KEY (`VoterID`) REFERENCES `member` (`MemberID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `profileclaimvote`
--

LOCK TABLES `profileclaimvote` WRITE;
/*!40000 ALTER TABLE `profileclaimvote` DISABLE KEYS */;
INSERT INTO `profileclaimvote` VALUES (501,2,1,'2026-02-14 20:24:54');
/*!40000 ALTER TABLE `profileclaimvote` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `referralrequest`
--

DROP TABLE IF EXISTS `referralrequest`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `referralrequest` (
  `RequestID` int NOT NULL AUTO_INCREMENT,
  `StudentID` int DEFAULT NULL,
  `TargetAlumniID` int DEFAULT NULL,
  `TargetCompany` varchar(100) DEFAULT NULL,
  `TargetRole` varchar(100) DEFAULT NULL,
  `JobPostingURL` varchar(255) DEFAULT NULL,
  `Status` enum('Pending','Approved','Rejected') DEFAULT NULL,
  `RequestedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`RequestID`),
  KEY `StudentID` (`StudentID`),
  KEY `TargetAlumniID` (`TargetAlumniID`),
  CONSTRAINT `referralrequest_ibfk_1` FOREIGN KEY (`StudentID`) REFERENCES `student` (`MemberID`) ON DELETE CASCADE,
  CONSTRAINT `referralrequest_ibfk_2` FOREIGN KEY (`TargetAlumniID`) REFERENCES `alumni` (`MemberID`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `referralrequest`
--

LOCK TABLES `referralrequest` WRITE;
/*!40000 ALTER TABLE `referralrequest` DISABLE KEYS */;
INSERT INTO `referralrequest` VALUES (1,1,4,'Google','Software Engineer Intern','https://careers.google.com','Pending','2026-02-14 20:24:45');
/*!40000 ALTER TABLE `referralrequest` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `MemberID` int NOT NULL,
  `Programme` enum('B.Tech','M.Tech','PhD','Dual Degree') NOT NULL,
  `Branch` varchar(100) DEFAULT 'Artificial Intelligence',
  `CurrentYear` int DEFAULT NULL,
  `MessAssignment` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`MemberID`),
  CONSTRAINT `student_ibfk_1` FOREIGN KEY (`MemberID`) REFERENCES `member` (`MemberID`) ON DELETE CASCADE,
  CONSTRAINT `student_chk_1` CHECK ((`CurrentYear` between 1 and 5))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (1,'B.Tech','Artificial Intelligence',3,'Mess A'),(2,'B.Tech','Artificial Intelligence',2,'Mess B');
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vote`
--

DROP TABLE IF EXISTS `vote`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vote` (
  `PollID` int NOT NULL,
  `MemberID` int NOT NULL,
  `OptionID` int DEFAULT NULL,
  `VotedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`PollID`,`MemberID`),
  KEY `MemberID` (`MemberID`),
  KEY `OptionID` (`OptionID`),
  CONSTRAINT `vote_ibfk_1` FOREIGN KEY (`PollID`) REFERENCES `poll` (`PollID`) ON DELETE CASCADE,
  CONSTRAINT `vote_ibfk_2` FOREIGN KEY (`MemberID`) REFERENCES `member` (`MemberID`) ON DELETE CASCADE,
  CONSTRAINT `vote_ibfk_3` FOREIGN KEY (`OptionID`) REFERENCES `polloption` (`OptionID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vote`
--

LOCK TABLES `vote` WRITE;
/*!40000 ALTER TABLE `vote` DISABLE KEYS */;
INSERT INTO `vote` VALUES (401,2,1,'2026-02-14 20:24:34');
/*!40000 ALTER TABLE `vote` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'college_social_media'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-15  3:35:35
