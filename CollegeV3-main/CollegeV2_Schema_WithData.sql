-- MySQL Workbench Forward Engineering (Fixed Version)
SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema af25onalm1_college_v1
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `af25onalm1_college_v1` DEFAULT CHARACTER SET utf8 ;
USE `af25onalm1_college_v1` ;

-- -----------------------------------------------------
-- Table: role
-- -----------------------------------------------------
DROP TABLE IF EXISTS `role`;
CREATE TABLE `role` (
  `role_id` INT NOT NULL AUTO_INCREMENT,
  `role_name` VARCHAR(45) NOT NULL,
  `audit_userid` INT NOT NULL,
  `audit_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`role_id`),
  UNIQUE INDEX `role_name_UNIQUE` (`role_name` ASC)
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table: user
-- -----------------------------------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `user_id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(255) NOT NULL,
  `last_name` VARCHAR(255) NOT NULL,
  `role_id` INT NOT NULL,
  `address` VARCHAR(45) NOT NULL,
  `email` VARCHAR(45) NOT NULL,
  `phone` VARCHAR(45) NOT NULL,
  `audit_userid` INT NOT NULL,
  `audit_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE INDEX `email_UNIQUE` (`email` ASC),
  INDEX `fk_user_role1_idx` (`role_id` ASC),
  CONSTRAINT `fk_user_role1`
    FOREIGN KEY (`role_id`)
    REFERENCES `role` (`role_id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table: student
-- -----------------------------------------------------
DROP TABLE IF EXISTS `student`;
CREATE TABLE `student` (
  `student_id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `admission_date` DATE NULL,
  `studentcol` VARCHAR(45) NULL,
  `audit_userid` INT NOT NULL,
  `audit_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`student_id`),
  CONSTRAINT `fk_student_user1`
    FOREIGN KEY (`user_id`)
    REFERENCES `user` (`user_id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table: department
-- -----------------------------------------------------
DROP TABLE IF EXISTS `department`;
CREATE TABLE `department` (
  `department_id` INT NOT NULL AUTO_INCREMENT,
  `department_name` VARCHAR(45) NOT NULL,
  `building` VARCHAR(45) NOT NULL,
  `audit_userid` INT NOT NULL,
  `audit_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`department_id`),
  UNIQUE INDEX `department_name_UNIQUE` (`department_name` ASC)
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table: term
-- -----------------------------------------------------
DROP TABLE IF EXISTS `term`;
CREATE TABLE `term` (
  `term_id` INT NOT NULL AUTO_INCREMENT,
  `term_name` VARCHAR(45) NOT NULL,
  `audit_userid` INT NOT NULL,
  `audit_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`term_id`)
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table: semester
-- -----------------------------------------------------
DROP TABLE IF EXISTS `semester`;
CREATE TABLE `semester` (
  `semester_id` INT NOT NULL AUTO_INCREMENT,
  `term_id` INT NOT NULL,
  `year` INT NOT NULL,
  `start_date` DATE NOT NULL,
  `end_date` DATE NOT NULL,
  `audit_userid` INT NOT NULL,
  `audit_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`semester_id`),
  INDEX `fk_semester_term1_idx` (`term_id` ASC),
  CONSTRAINT `fk_semester_term1`
    FOREIGN KEY (`term_id`)
    REFERENCES `term` (`term_id`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table: room
-- -----------------------------------------------------
DROP TABLE IF EXISTS `room`;
CREATE TABLE `room` (
  `room_id` INT NOT NULL AUTO_INCREMENT,
  `building` VARCHAR(45) NOT NULL,
  `room_num` INT NOT NULL,
  `capacity` INT NOT NULL,
  `current_enrollment` INT NOT NULL,
  `audit_userid` INT NOT NULL,
  `audit_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`room_id`)
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table: course_schedule
-- -----------------------------------------------------
DROP TABLE IF EXISTS `course_schedule`;
CREATE TABLE `course_schedule` (
  `course_schedule_id` INT NOT NULL AUTO_INCREMENT,
  `time` TIME NOT NULL,
  `day_of_the_week` TINYINT NOT NULL,
  `audit_userid` INT NOT NULL,
  `audit_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`course_schedule_id`)
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table: course
-- -----------------------------------------------------
DROP TABLE IF EXISTS `course`;
CREATE TABLE `course` (
  `course_id` INT NOT NULL AUTO_INCREMENT,
  `course_name` VARCHAR(45) NOT NULL,
  `credit` INT NOT NULL,
  `description` LONGTEXT NOT NULL,
  `semester_id` INT NOT NULL,
  `user_id` INT NOT NULL,
  `department_id` INT NOT NULL,
  `room_id` INT NOT NULL,
  `course_schedule_id` INT NOT NULL,
  `audit_userid` INT NOT NULL,
  `audit_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`course_id`),
  UNIQUE INDEX `course_name_UNIQUE` (`course_name` ASC),
  CONSTRAINT `fk_course_semester1`
    FOREIGN KEY (`semester_id`) REFERENCES `semester` (`semester_id`),
  CONSTRAINT `fk_course_department1`
    FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`),
  CONSTRAINT `fk_course_room1`
    FOREIGN KEY (`room_id`) REFERENCES `room` (`room_id`),
  CONSTRAINT `fk_course_user1`
    FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `fk_course_course_schedule1`
    FOREIGN KEY (`course_schedule_id`) REFERENCES `course_schedule` (`course_schedule_id`)
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table: enrollment
-- -----------------------------------------------------
DROP TABLE IF EXISTS `enrollment`;
CREATE TABLE `enrollment` (
  `enrollment_id` INT NOT NULL AUTO_INCREMENT,
  `date_enrolled` DATE NOT NULL,
  `student_id` INT NOT NULL,
  `course_id` INT NOT NULL,
  `audit_userid` INT NOT NULL,
  `audit_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`enrollment_id`),
  CONSTRAINT `fk_enrollment_course1`
    FOREIGN KEY (`course_id`) REFERENCES `course` (`course_id`),
  CONSTRAINT `fk_enrollment_student1`
    FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`)
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table: grade
-- -----------------------------------------------------
DROP TABLE IF EXISTS `grade`;
CREATE TABLE `grade` (
  `grade_id` INT NOT NULL AUTO_INCREMENT,
  `letter_grade` VARCHAR(45) NOT NULL,
  `enrollment_id` INT NOT NULL,
  `audit_userid` INT NOT NULL,
  `audit_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`grade_id`),
  CONSTRAINT `fk_grade_enrollment1`
    FOREIGN KEY (`enrollment_id`) REFERENCES `enrollment` (`enrollment_id`)
) ENGINE=InnoDB;

-- -----------------------------------------------------
-- Table: employee
-- -----------------------------------------------------
DROP TABLE IF EXISTS `employee`;
CREATE TABLE `employee` (
  `employee_id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `start_date` DATE NOT NULL,
  `end_date` DATE NULL,
  `audit_userid` INT NOT NULL,
  `audit_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`employee_id`),
  CONSTRAINT `fk_employee_user1`
    FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB;

SET FOREIGN_KEY_CHECKS=1;
SET UNIQUE_CHECKS=1;
SET SQL_MODE=@OLD_SQL_MODE;

-- -----------------------------------------------------
-- Sample Data Inserts 
-- -----------------------------------------------------
USE af25onalm1_college_v1;

-- Roles
INSERT INTO role (role_name, audit_userid) VALUES
('Admin', 1),
('Instructor', 1),
('Student', 1),
('Registrar', 1),
('Librarian', 1),
('Department Chair', 1),
('Advisor', 1),
('IT Staff', 1),
('Maintenance', 1),
('Finance Officer', 1),
('Research Assistant', 1),
('Teaching Assistant', 1);

-- Users
INSERT INTO user (first_name, last_name, role_id, address, email, phone, audit_userid) VALUES
('Alice', 'Johnson', 1, '123 Admin St', 'alice.johnson@college.edu', '555-1000', 1),
('Bob', 'Smith', 2, '45 Faculty Rd', 'bob.smith@college.edu', '555-1001', 1),
('Charlie', 'Brown', 3, '67 Student Ln', 'charlie.brown@college.edu', '555-1002', 1),
('David', 'Miller', 2, '90 Faculty Rd', 'david.miller@college.edu', '555-1003', 1),
('Evelyn', 'Nguyen', 3, '100 Student Ln', 'evelyn.nguyen@college.edu', '555-1004', 1),
('Frank', 'Garcia', 3, '102 Student Ln', 'frank.garcia@college.edu', '555-1005', 1),
('Grace', 'Wright', 2, '91 Faculty Rd', 'grace.wright@college.edu', '555-1006', 1),
('Hannah', 'Moore', 1, '12 Admin Blvd', 'hannah.moore@college.edu', '555-1007', 1),
('Michael', 'Chen', 2, '101 Faculty Ave', 'michael.chen@college.edu', '555-2001', 1),
('Sarah', 'Williams', 2, '102 Faculty Ave', 'sarah.williams@college.edu', '555-2002', 1),
('James', 'Taylor', 2, '103 Faculty Ave', 'james.taylor@college.edu', '555-2003', 1),
('Lisa', 'Anderson', 2, '104 Faculty Ave', 'lisa.anderson@college.edu', '555-2004', 1),
('Robert', 'Thomas', 2, '105 Faculty Ave', 'robert.thomas@college.edu', '555-2005', 1),
('Jennifer', 'Jackson', 2, '106 Faculty Ave', 'jennifer.jackson@college.edu', '555-2006', 1),
('William', 'White', 2, '107 Faculty Ave', 'william.white@college.edu', '555-2007', 1),
('Karen', 'Harris', 2, '108 Faculty Ave', 'karen.harris@college.edu', '555-2008', 1),
('Richard', 'Martin', 2, '109 Faculty Ave', 'richard.martin@college.edu', '555-2009', 1),
('Nancy', 'Thompson', 2, '110 Faculty Ave', 'nancy.thompson@college.edu', '555-2010', 1),
('Daniel', 'Garcia', 2, '111 Faculty Ave', 'daniel.garcia@college.edu', '555-2011', 1),
('Susan', 'Martinez', 2, '112 Faculty Ave', 'susan.martinez@college.edu', '555-2012', 1),
('Paul', 'Robinson', 2, '113 Faculty Ave', 'paul.robinson@college.edu', '555-2013', 1),
('Betty', 'Clark', 2, '114 Faculty Ave', 'betty.clark@college.edu', '555-2014', 1),
('Kevin', 'Rodriguez', 2, '115 Faculty Ave', 'kevin.rodriguez@college.edu', '555-2015', 1),
('Donna', 'Lewis', 2, '116 Faculty Ave', 'donna.lewis@college.edu', '555-2016', 1),
('Steven', 'Lee', 2, '117 Faculty Ave', 'steven.lee@college.edu', '555-2017', 1),
('Carol', 'Walker', 2, '118 Faculty Ave', 'carol.walker@college.edu', '555-2018', 1),
('Brian', 'Hall', 2, '119 Faculty Ave', 'brian.hall@college.edu', '555-2019', 1),
('Margaret', 'Allen', 2, '120 Faculty Ave', 'margaret.allen@college.edu', '555-2020', 1),
('Christopher', 'Young', 4, '201 Admin Blvd', 'christopher.young@college.edu', '555-3001', 1),
('Ruth', 'King', 5, '202 Admin Blvd', 'ruth.king@college.edu', '555-3002', 1),
('George', 'Wright', 6, '203 Tech Bldg', 'george.wright@college.edu', '555-3003', 1),
('Melissa', 'Lopez', 7, '204 Maint Bldg', 'melissa.lopez@college.edu', '555-3004', 1),
('Edward', 'Hill', 8, '205 Finance Bldg', 'edward.hill@college.edu', '555-3005', 1),
('Cynthia', 'Scott', 9, '206 Research Ctr', 'cynthia.scott@college.edu', '555-3006', 1),
('Jason', 'Green', 10, '207 Faculty Hall', 'jason.green@college.edu', '555-3007', 1),
('Amy', 'Adams', 6, '208 Tech Bldg', 'amy.adams@college.edu', '555-3008', 1),
('Ronald', 'Baker', 7, '209 Maint Bldg', 'ronald.baker@college.edu', '555-3009', 1),
('Dorothy', 'Gonzalez', 8, '210 Finance Bldg', 'dorothy.gonzalez@college.edu', '555-3010', 1),
('Gary', 'Nelson', 9, '211 Research Ctr', 'gary.nelson@college.edu', '555-3011', 1),
('Michelle', 'Carter', 10, '212 Faculty Hall', 'michelle.carter@college.edu', '555-3012', 1),
('Timothy', 'Mitchell', 6, '213 Tech Bldg', 'timothy.mitchell@college.edu', '555-3013', 1),
('Laura', 'Perez', 7, '214 Maint Bldg', 'laura.perez@college.edu', '555-3014', 1),
('Jeffrey', 'Roberts', 8, '215 Finance Bldg', 'jeffrey.roberts@college.edu', '555-3015', 1),
('Emma', 'Johnson', 3, '301 Dorm St', 'emma.johnson@student.college.edu', '555-4001', 1),
('Noah', 'Smith', 3, '302 Dorm St', 'noah.smith@student.college.edu', '555-4002', 1),
('Olivia', 'Brown', 3, '303 Dorm St', 'olivia.brown@student.college.edu', '555-4003', 1),
('Liam', 'Davis', 3, '304 Dorm St', 'liam.davis@student.college.edu', '555-4004', 1),
('Ava', 'Miller', 3, '305 Dorm St', 'ava.miller@student.college.edu', '555-4005', 1),
('William', 'Wilson', 3, '306 Dorm St', 'william.wilson@student.college.edu', '555-4006', 1),
('Sophia', 'Moore', 3, '307 Dorm St', 'sophia.moore@student.college.edu', '555-4007', 1),
('Mason', 'Taylor', 3, '308 Dorm St', 'mason.taylor@student.college.edu', '555-4008', 1),
('Isabella', 'Anderson', 3, '309 Dorm St', 'isabella.anderson@student.college.edu', '555-4009', 1),
('James', 'Thomas', 3, '310 Dorm St', 'james.thomas@student.college.edu', '555-4010', 1),
('Mia', 'Jackson', 3, '311 Dorm St', 'mia.jackson@student.college.edu', '555-4011', 1),
('Benjamin', 'White', 3, '312 Dorm St', 'benjamin.white@student.college.edu', '555-4012', 1),
('Charlotte', 'Harris', 3, '313 Dorm St', 'charlotte.harris@student.college.edu', '555-4013', 1),
('Jacob', 'Martin', 3, '314 Dorm St', 'jacob.martin@student.college.edu', '555-4014', 1),
('Amelia', 'Thompson', 3, '315 Dorm St', 'amelia.thompson@student.college.edu', '555-4015', 1),
('Michael', 'Garcia', 3, '316 Dorm St', 'michael.garcia@student.college.edu', '555-4016', 1),
('Harper', 'Martinez', 3, '317 Dorm St', 'harper.martinez@student.college.edu', '555-4017', 1),
('Ethan', 'Robinson', 3, '318 Dorm St', 'ethan.robinson@student.college.edu', '555-4018', 1),
('Evelyn', 'Clark', 3, '319 Dorm St', 'evelyn.clark@student.college.edu', '555-4019', 1),
('Alexander', 'Rodriguez', 3, '320 Dorm St', 'alexander.rodriguez@student.college.edu', '555-4020', 1),
('Abigail', 'Lewis', 3, '321 Dorm St', 'abigail.lewis@student.college.edu', '555-4021', 1),
('Daniel', 'Lee', 3, '322 Dorm St', 'daniel.lee@student.college.edu', '555-4022', 1),
('Emily', 'Walker', 3, '323 Dorm St', 'emily.walker@student.college.edu', '555-4023', 1),
('Matthew', 'Hall', 3, '324 Dorm St', 'matthew.hall@student.college.edu', '555-4024', 1),
('Elizabeth', 'Allen', 3, '325 Dorm St', 'elizabeth.allen@student.college.edu', '555-4025', 1),
('Henry', 'Young', 3, '326 Dorm St', 'henry.young@student.college.edu', '555-4026', 1),
('Sofia', 'King', 3, '327 Dorm St', 'sofia.king@student.college.edu', '555-4027', 1),
('Joseph', 'Wright', 3, '328 Dorm St', 'joseph.wright@student.college.edu', '555-4028', 1),
('Avery', 'Lopez', 3, '329 Dorm St', 'avery.lopez@student.college.edu', '555-4029', 1),
('Samuel', 'Hill', 3, '330 Dorm St', 'samuel.hill@student.college.edu', '555-4030', 1),
('Ella', 'Scott', 3, '331 Dorm St', 'ella.scott@student.college.edu', '555-4031', 1),
('David', 'Green', 3, '332 Dorm St', 'david.green@student.college.edu', '555-4032', 1),
('Scarlett', 'Adams', 3, '333 Dorm St', 'scarlett.adams@student.college.edu', '555-4033', 1),
('Carter', 'Baker', 3, '334 Dorm St', 'carter.baker@student.college.edu', '555-4034', 1),
('Victoria', 'Gonzalez', 3, '335 Dorm St', 'victoria.gonzalez@student.college.edu', '555-4035', 1),
('Wyatt', 'Nelson', 3, '336 Dorm St', 'wyatt.nelson@student.college.edu', '555-4036', 1),
('Grace', 'Carter', 3, '337 Dorm St', 'grace.carter@student.college.edu', '555-4037', 1),
('John', 'Mitchell', 3, '338 Dorm St', 'john.mitchell@student.college.edu', '555-4038', 1),
('Chloe', 'Perez', 3, '339 Dorm St', 'chloe.perez@student.college.edu', '555-4039', 1),
('Owen', 'Roberts', 3, '340 Dorm St', 'owen.roberts@student.college.edu', '555-4040', 1),
('Lily', 'Turner', 3, '341 Dorm St', 'lily.turner@student.college.edu', '555-4041', 1),
('Dylan', 'Phillips', 3, '342 Dorm St', 'dylan.phillips@student.college.edu', '555-4042', 1),
('Zoey', 'Campbell', 3, '343 Dorm St', 'zoey.campbell@student.college.edu', '555-4043', 1),
('Luke', 'Parker', 3, '344 Dorm St', 'luke.parker@student.college.edu', '555-4044', 1),
('Hannah', 'Evans', 3, '345 Dorm St', 'hannah.evans@student.college.edu', '555-4045', 1),
('Andrew', 'Edwards', 3, '346 Dorm St', 'andrew.edwards@student.college.edu', '555-4046', 1),
('Addison', 'Collins', 3, '347 Dorm St', 'addison.collins@student.college.edu', '555-4047', 1),
('Gabriel', 'Stewart', 3, '348 Dorm St', 'gabriel.stewart@student.college.edu', '555-4048', 1),
('Natalie', 'Sanchez', 3, '349 Dorm St', 'natalie.sanchez@student.college.edu', '555-4049', 1),
('Isaac', 'Morris', 3, '350 Dorm St', 'isaac.morris@student.college.edu', '555-4050', 1),
('Julian', 'Rogers', 3, '351 Dorm St', 'julian.rogers@student.college.edu', '555-4051', 1),
('Lillian', 'Reed', 3, '352 Dorm St', 'lillian.reed@student.college.edu', '555-4052', 1),
('Ryan', 'Cook', 3, '353 Dorm St', 'ryan.cook@student.college.edu', '555-4053', 1),
('Layla', 'Morgan', 3, '354 Dorm St', 'layla.morgan@student.college.edu', '555-4054', 1),
('Nathan', 'Bell', 3, '355 Dorm St', 'nathan.bell@student.college.edu', '555-4055', 1),
('Penelope', 'Murphy', 3, '356 Dorm St', 'penelope.murphy@student.college.edu', '555-4056', 1),
('Jonathan', 'Bailey', 3, '357 Dorm St', 'jonathan.bailey@student.college.edu', '555-4057', 1),
('Riley', 'Rivera', 3, '358 Dorm St', 'riley.rivera@student.college.edu', '555-4058', 1),
('Caleb', 'Cooper', 3, '359 Dorm St', 'caleb.cooper@student.college.edu', '555-4059', 1),
('Aria', 'Richardson', 3, '360 Dorm St', 'aria.richardson@student.college.edu', '555-4060', 1),
('Hunter', 'Cox', 3, '361 Dorm St', 'hunter.cox@student.college.edu', '555-4061', 1),
('Eleanor', 'Howard', 3, '362 Dorm St', 'eleanor.howard@student.college.edu', '555-4062', 1),
('Christian', 'Ward', 3, '363 Dorm St', 'christian.ward@student.college.edu', '555-4063', 1),
('Hailey', 'Torres', 3, '364 Dorm St', 'hailey.torres@student.college.edu', '555-4064', 1),
('Landon', 'Peterson', 3, '365 Dorm St', 'landon.peterson@student.college.edu', '555-4065', 1),
('Kaylee', 'Gray', 3, '366 Dorm St', 'kaylee.gray@student.college.edu', '555-4066', 1),
('Aaron', 'Ramirez', 3, '367 Dorm St', 'aaron.ramirez@student.college.edu', '555-4067', 1),
('Savannah', 'James', 3, '368 Dorm St', 'savannah.james@student.college.edu', '555-4068', 1),
('Adrian', 'Watson', 3, '369 Dorm St', 'adrian.watson@student.college.edu', '555-4069', 1),
('Claire', 'Brooks', 3, '370 Dorm St', 'claire.brooks@student.college.edu', '555-4070', 1),
('Eli', 'Kelly', 3, '371 Dorm St', 'eli.kelly@student.college.edu', '555-4071', 1),
('Stella', 'Sanders', 3, '372 Dorm St', 'stella.sanders@student.college.edu', '555-4072', 1),
('Connor', 'Price', 3, '373 Dorm St', 'connor.price@student.college.edu', '555-4073', 1),
('Nora', 'Bennett', 3, '374 Dorm St', 'nora.bennett@student.college.edu', '555-4074', 1),
('Cameron', 'Wood', 3, '375 Dorm St', 'cameron.wood@student.college.edu', '555-4075', 1),
('Maya', 'Barnes', 3, '376 Dorm St', 'maya.barnes@student.college.edu', '555-4076', 1),
('Thomas', 'Ross', 3, '377 Dorm St', 'thomas.ross@student.college.edu', '555-4077', 1),
('Ellie', 'Henderson', 3, '378 Dorm St', 'ellie.henderson@student.college.edu', '555-4078', 1),
('Jordan', 'Coleman', 3, '379 Dorm St', 'jordan.coleman@student.college.edu', '555-4079', 1),
('Aubrey', 'Jenkins', 3, '380 Dorm St', 'aubrey.jenkins@student.college.edu', '555-4080', 1),
('Jeremiah', 'Perry', 3, '381 Dorm St', 'jeremiah.perry@student.college.edu', '555-4081', 1),
('Ariana', 'Powell', 3, '382 Dorm St', 'ariana.powell@student.college.edu', '555-4082', 1),
('Robert', 'Long', 3, '383 Dorm St', 'robert.long@student.college.edu', '555-4083', 1),
('Peyton', 'Patterson', 3, '384 Dorm St', 'peyton.patterson@student.college.edu', '555-4084', 1),
('Angel', 'Hughes', 3, '385 Dorm St', 'angel.hughes@student.college.edu', '555-4085', 1),
('Maria', 'Flores', 3, '386 Dorm St', 'maria.flores@student.college.edu', '555-4086', 1),
('Colton', 'Washington', 3, '387 Dorm St', 'colton.washington@student.college.edu', '555-4087', 1),
('Rebecca', 'Butler', 3, '388 Dorm St', 'rebecca.butler@student.college.edu', '555-4088', 1),
('Dominic', 'Simmons', 3, '389 Dorm St', 'dominic.simmons@student.college.edu', '555-4089', 1),
('Eva', 'Foster', 3, '390 Dorm St', 'eva.foster@student.college.edu', '555-4090', 1),
('Austin', 'Gonzales', 3, '391 Dorm St', 'austin.gonzales@student.college.edu', '555-4091', 1),
('Bella', 'Bryant', 3, '392 Dorm St', 'bella.bryant@student.college.edu', '555-4092', 1),
('Ian', 'Alexander', 3, '393 Dorm St', 'ian.alexander@student.college.edu', '555-4093', 1),
('Skylar', 'Russell', 3, '394 Dorm St', 'skylar.russell@student.college.edu', '555-4094', 1),
('Adam', 'Griffin', 3, '395 Dorm St', 'adam.griffin@student.college.edu', '555-4095', 1),
('Naomi', 'Diaz', 3, '396 Dorm St', 'naomi.diaz@student.college.edu', '555-4096', 1),
('Xavier', 'Hayes', 3, '397 Dorm St', 'xavier.hayes@student.college.edu', '555-4097', 1),
('Leah', 'Myers', 3, '398 Dorm St', 'leah.myers@student.college.edu', '555-4098', 1),
('Josiah', 'Ford', 3, '399 Dorm St', 'josiah.ford@student.college.edu', '555-4099', 1),
('Kylie', 'Hamilton', 3, '400 Dorm St', 'kylie.hamilton@student.college.edu', '555-4100', 1),
('Brandon', 'Graham', 3, '401 Dorm St', 'brandon.graham@student.college.edu', '555-4101', 1),
('Katherine', 'Sullivan', 3, '402 Dorm St', 'katherine.sullivan@student.college.edu', '555-4102', 1),
('Jaxon', 'Wallace', 3, '403 Dorm St', 'jaxon.wallace@student.college.edu', '555-4103', 1),
('Allison', 'Woods', 3, '404 Dorm St', 'allison.woods@student.college.edu', '555-4104', 1),
('Kevin', 'Cole', 3, '405 Dorm St', 'kevin.cole@student.college.edu', '555-4105', 1),
('Makayla', 'West', 3, '406 Dorm St', 'makayla.west@student.college.edu', '555-4106', 1),
('Zachary', 'Jordan', 3, '407 Dorm St', 'zachary.jordan@student.college.edu', '555-4107', 1),
('Faith', 'Owens', 3, '408 Dorm St', 'faith.owens@student.college.edu', '555-4108', 1),
('Tyler', 'Reynolds', 3, '409 Dorm St', 'tyler.reynolds@student.college.edu', '555-4109', 1),
('Sydney', 'Fisher', 3, '410 Dorm St', 'sydney.fisher@student.college.edu', '555-4110', 1),
('Brayden', 'Ellis', 3, '411 Dorm St', 'brayden.ellis@student.college.edu', '555-4111', 1),
('Jasmine', 'Harrison', 3, '412 Dorm St', 'jasmine.harrison@student.college.edu', '555-4112', 1),
('Gavin', 'Gibson', 3, '413 Dorm St', 'gavin.gibson@student.college.edu', '555-4113', 1),
('Trinity', 'McDonald', 3, '414 Dorm St', 'trinity.mcdonald@student.college.edu', '555-4114', 1),
('Blake', 'Cruz', 3, '415 Dorm St', 'blake.cruz@student.college.edu', '555-4115', 1),
('Gianna', 'Marshall', 3, '416 Dorm St', 'gianna.marshall@student.college.edu', '555-4116', 1),
('Hayden', 'Ortiz', 3, '417 Dorm St', 'hayden.ortiz@student.college.edu', '555-4117', 1),
('Alexa', 'Gomez', 3, '418 Dorm St', 'alexa.gomez@student.college.edu', '555-4118', 1),
('Cole', 'Murray', 3, '419 Dorm St', 'cole.murray@student.college.edu', '555-4119', 1),
('Summer', 'Freeman', 3, '420 Dorm St', 'summer.freeman@student.college.edu', '555-4120', 1),
('Bryan', 'Wells', 3, '421 Dorm St', 'bryan.wells@student.college.edu', '555-4121', 1),
('Molly', 'Webb', 3, '422 Dorm St', 'molly.webb@student.college.edu', '555-4122', 1),
('Maxwell', 'Simpson', 3, '423 Dorm St', 'maxwell.simpson@student.college.edu', '555-4123', 1),
('Kendall', 'Stevens', 3, '424 Dorm St', 'kendall.stevens@student.college.edu', '555-4124', 1),
('Nolan', 'Tucker', 3, '425 Dorm St', 'nolan.tucker@student.college.edu', '555-4125', 1),
('Morgan', 'Porter', 3, '426 Dorm St', 'morgan.porter@student.college.edu', '555-4126', 1),
('Parker', 'Hunter', 3, '427 Dorm St', 'parker.hunter@student.college.edu', '555-4127', 1),
('Sadie', 'Hicks', 3, '428 Dorm St', 'sadie.hicks@student.college.edu', '555-4128', 1),
('Devin', 'Crawford', 3, '429 Dorm St', 'devin.crawford@student.college.edu', '555-4129', 1),
('Jocelyn', 'Henry', 3, '430 Dorm St', 'jocelyn.henry@student.college.edu', '555-4130', 1),
('Carson', 'Boyd', 3, '431 Dorm St', 'carson.boyd@student.college.edu', '555-4131', 1),
('Payton', 'Mason', 3, '432 Dorm St', 'payton.mason@student.college.edu', '555-4132', 1),
('Rylan', 'Morales', 3, '433 Dorm St', 'rylan.morales@student.college.edu', '555-4133', 1),
('Bethany', 'Kennedy', 3, '434 Dorm St', 'bethany.kennedy@student.college.edu', '555-4134', 1),
('Roman', 'Warren', 3, '435 Dorm St', 'roman.warren@student.college.edu', '555-4135', 1),
('Daniela', 'Dixon', 3, '436 Dorm St', 'daniela.dixon@student.college.edu', '555-4136', 1),
('Kaden', 'Ramos', 3, '437 Dorm St', 'kaden.ramos@student.college.edu', '555-4137', 1),
('Laila', 'Reyes', 3, '438 Dorm St', 'laila.reyes@student.college.edu', '555-4138', 1),
('Tristan', 'Burns', 3, '439 Dorm St', 'tristan.burns@student.college.edu', '555-4139', 1),
('Gabrielle', 'Gordon', 3, '440 Dorm St', 'gabrielle.gordon@student.college.edu', '555-4140', 1),
('Damian', 'Shaw', 3, '441 Dorm St', 'damian.shaw@student.college.edu', '555-4141', 1),
('Angelina', 'Holmes', 3, '442 Dorm St', 'angelina.holmes@student.college.edu', '555-4142', 1),
('Luca', 'Rice', 3, '443 Dorm St', 'luca.rice@student.college.edu', '555-4143', 1),
('Isabelle', 'Robertson', 3, '444 Dorm St', 'isabelle.robertson@student.college.edu', '555-4144', 1),
('Eduardo', 'Hunt', 3, '445 Dorm St', 'eduardo.hunt@student.college.edu', '555-4145', 1),
('Mckenzie', 'Black', 3, '446 Dorm St', 'mckenzie.black@student.college.edu', '555-4146', 1),
('Kingston', 'Daniels', 3, '447 Dorm St', 'kingston.daniels@student.college.edu', '555-4147', 1),
('Brooklyn', 'Palmer', 3, '448 Dorm St', 'brooklyn.palmer@student.college.edu', '555-4148', 1),
('Santiago', 'Mills', 3, '449 Dorm St', 'santiago.mills@student.college.edu', '555-4149', 1),
('Destiny', 'Nichols', 3, '450 Dorm St', 'destiny.nichols@student.college.edu', '555-4150', 1);



-- Students
INSERT INTO student (user_id, admission_date, studentcol, audit_userid) 
SELECT 
    user_id, 
    DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND() * 1095) DAY),
    CASE 
        WHEN FLOOR(RAND() * 4) = 0 THEN 'Freshman'
        WHEN FLOOR(RAND() * 4) = 1 THEN 'Sophomore'
        WHEN FLOOR(RAND() * 4) = 2 THEN 'Junior'
        ELSE 'Senior'
    END,
    1
FROM user 
WHERE role_id = 3 
ORDER BY user_id 
LIMIT 150;


-- Departments
INSERT INTO department (department_name, building, audit_userid) VALUES
('Computer Science', 'Tech Hall', 1),
('Mathematics', 'Science Hall', 1),
('Information Systems', 'Tech Hall', 1),
('Physics', 'Science Hall', 1),
('Biology', 'Science Hall', 1),
('Chemistry', 'Science Hall', 1),
('English', 'Humanities Hall', 1),
('History', 'Humanities Hall', 1),
('Psychology', 'Social Sciences Bldg', 1),
('Business', 'Business Hall', 1),
('Engineering', 'Engineering Bldg', 1);


-- Terms
INSERT INTO term (term_name, audit_userid) VALUES
('Fall', 1),
('Spring', 1),
('Summer', 1),
('Winter', 1);

-- Semesters
INSERT INTO semester (term_id, year, start_date, end_date, audit_userid) VALUES
(1, 2024, '2024-08-20', '2024-12-15', 1),
(2, 2025, '2025-01-10', '2025-05-20', 1),
(3, 2025, '2025-06-01', '2025-08-15', 1),
(1, 2023, '2023-08-21', '2023-12-16', 1),
(2, 2024, '2024-01-08', '2024-05-17', 1),
(1, 2025, '2025-08-25', '2025-12-19', 1);


-- Rooms
INSERT INTO room (building, room_num, capacity, current_enrollment, audit_userid) VALUES
('Tech Hall', 101, 30, 0, 1),
('Science Hall', 205, 25, 0, 1),
('Tech Hall', 202, 40, 0, 1),
('Science Hall', 210, 35, 0, 1),
('Tech Hall', 301, 35, 0, 1),
('Tech Hall', 302, 40, 0, 1),
('Science Hall', 101, 30, 0, 1),
('Science Hall', 102, 25, 0, 1),
('Science Hall', 201, 50, 0, 1),
('Humanities Hall', 105, 45, 0, 1),
('Humanities Hall', 106, 35, 0, 1),
('Social Sciences Bldg', 201, 40, 0, 1),
('Business Hall', 301, 60, 0, 1),
('Engineering Bldg', 101, 30, 0, 1),
('Engineering Bldg', 102, 25, 0, 1),
('Engineering Bldg', 201, 45, 0, 1);

-- Course Schedules
INSERT INTO course_schedule (time, day_of_the_week, audit_userid) VALUES
('09:00:00', 1, 1),
('13:00:00', 3, 1),
('10:00:00', 2, 1),
('14:00:00', 4, 1),
('16:00:00', 5, 1),
('08:00:00', 1, 1), ('08:00:00', 3, 1),
('09:30:00', 1, 1), ('09:30:00', 3, 1),
('11:00:00', 1, 1), ('11:00:00', 3, 1),
('13:00:00', 2, 1), ('13:00:00', 4, 1),
('14:30:00', 2, 1), ('14:30:00', 4, 1),
('16:00:00', 2, 1), ('16:00:00', 4, 1),
('10:00:00', 5, 1), ('13:00:00', 5, 1);

-- Courses
INSERT INTO course (course_name, credit, description, semester_id, user_id, department_id, room_id, course_schedule_id, audit_userid) VALUES
('Database Systems', 3, 'Introduction to relational databases and SQL.', 1, 2, 1, 1, 1, 1),
('Discrete Mathematics', 3, 'Logic, proofs, and combinatorics.', 1, 2, 2, 2, 2, 1),
('Networking Fundamentals', 3, 'Study of networking principles and protocols.', 2, 4, 3, 3, 3, 1),
('Operating Systems', 3, 'Processes, memory management, and scheduling.', 2, 2, 1, 1, 4, 1),
('Physics I', 4, 'Mechanics and motion.', 3, 4, 4, 4, 5, 1),
-- Computer Science Courses
('Data Structures', 3, 'Advanced data structures and algorithms analysis', 1, 2, 1, 1, 3, 1),
('Software Engineering', 3, 'Software development methodologies and team projects', 1, 9, 1, 2, 4, 1),
('Artificial Intelligence', 3, 'Introduction to AI and machine learning concepts', 2, 10, 1, 1, 5, 1),
('Computer Networks', 3, 'Network protocols and architecture', 2, 11, 1, 2, 6, 1),
('Web Development', 3, 'Full-stack web development technologies', 3, 12, 1, 1, 7, 1),

-- Mathematics Courses
('Calculus I', 4, 'Differential and integral calculus', 1, 13, 2, 3, 1, 1),
('Linear Algebra', 3, 'Vector spaces and linear transformations', 1, 14, 2, 4, 2, 1),
('Statistics', 3, 'Probability and statistical inference', 2, 15, 2, 3, 3, 1),
('Differential Equations', 3, 'Ordinary and partial differential equations', 2, 16, 2, 4, 4, 1),

-- Information Systems Courses (continued)
('Database Management', 3, 'Advanced database design and administration', 1, 17, 3, 5, 5, 1),
('IT Project Management', 3, 'Project management methodologies for IT projects', 2, 18, 3, 6, 6, 1),
('Business Intelligence', 3, 'Data analytics and business decision support systems', 3, 19, 3, 5, 7, 1),

-- Physics Courses
('Physics II', 4, 'Electricity, magnetism, and waves', 1, 20, 4, 7, 8, 1),
('Modern Physics', 3, 'Relativity and quantum mechanics', 2, 21, 4, 8, 9, 1),
('Thermodynamics', 3, 'Heat, energy, and entropy', 3, 22, 4, 7, 10, 1),

-- Biology Courses
('Biology I', 4, 'Introduction to cellular and molecular biology', 1, 23, 5, 9, 11, 1),
('Genetics', 3, 'Principles of heredity and molecular genetics', 2, 24, 5, 10, 12, 1),
('Ecology', 3, 'Ecosystems and environmental biology', 3, 25, 5, 9, 13, 1),

-- Chemistry Courses
('Chemistry I', 4, 'General chemistry principles', 1, 26, 6, 11, 1, 1),
('Organic Chemistry', 4, 'Structure and reactions of organic compounds', 2, 27, 6, 12, 2, 1),
('Biochemistry', 3, 'Chemical processes in living organisms', 3, 28, 6, 11, 3, 1),

-- English Courses
('Composition I', 3, 'College-level writing and rhetoric', 1, 29, 7, 1, 4, 1),
('British Literature', 3, 'Survey of British literary traditions', 2, 30, 7, 2, 5, 1),
('Creative Writing', 3, 'Fiction and poetry writing workshop', 3, 31, 7, 1, 6, 1),

-- History Courses
('World History', 3, 'Global historical perspectives', 1, 32, 8, 3, 7, 1),
('American History', 3, 'United States historical development', 2, 33, 8, 4, 8, 1),
('European History', 3, 'Modern European historical trends', 3, 34, 8, 3, 9, 1),

-- Psychology Courses
('Intro Psychology', 3, 'Introduction to psychological principles', 1, 35, 9, 5, 10, 1),
('Abnormal Psychology', 3, 'Study of psychological disorders', 2, 36, 9, 6, 11, 1),
('Cognitive Psychology', 3, 'Mental processes and cognition', 3, 37, 9, 5, 12, 1),

-- Business Courses
('Principles of Management', 3, 'Fundamental management theories and practices', 1, 38, 10, 7, 13, 1),
('Marketing', 3, 'Marketing principles and consumer behavior', 2, 39, 10, 8, 1, 1),
('Finance', 3, 'Corporate finance and investment analysis', 3, 40, 10, 7, 2, 1),

-- Engineering Courses
('Engineering Mechanics', 4, 'Statics and dynamics principles', 1, 41, 11, 9, 3, 1),
('Circuit Analysis', 4, 'Electrical circuit theory and analysis', 2, 42, 11, 10, 4, 1),
('Engineering Thermodynamics', 3, 'Energy transfer and conversion', 3, 43, 11, 9, 5, 1);


-- Enrollments
INSERT INTO enrollment (date_enrolled, student_id, course_id, audit_userid) VALUES
('2024-08-25', 1, 1, 1),
('2024-08-25', 1, 2, 1),
('2025-01-12', 2, 3, 1),
('2025-01-12', 3, 4, 1),
('2025-06-03', 1, 5, 1);

-- Grades
INSERT INTO grade (letter_grade, enrollment_id, audit_userid)
SELECT 
    CASE 
        WHEN RAND() < 0.15 THEN 'A'
        WHEN RAND() < 0.30 THEN 'A-'
        WHEN RAND() < 0.45 THEN 'B+'
        WHEN RAND() < 0.60 THEN 'B'
        WHEN RAND() < 0.70 THEN 'B-'
        WHEN RAND() < 0.80 THEN 'C+'
        WHEN RAND() < 0.88 THEN 'C'
        WHEN RAND() < 0.94 THEN 'C-'
        WHEN RAND() < 0.98 THEN 'D'
        ELSE 'F'
    END as letter_grade,
    enrollment_id,
    1
FROM enrollment;

-- Employees
INSERT INTO employee (user_id, start_date, end_date, audit_userid) 
SELECT 
    user_id, 
    DATE_SUB(CURDATE(), INTERVAL FLOOR(RAND() * 1825) DAY),
    NULL,
    1
FROM user 
WHERE role_id IN (2, 4, 5, 6, 7, 8, 9, 10);

SET SQL_SAFE_UPDATES = 0;

UPDATE room r
SET current_enrollment = (
    SELECT COUNT(DISTINCT e.student_id) 
    FROM enrollment e 
    JOIN course c ON e.course_id = c.course_id 
    WHERE c.room_id = r.room_id
);


