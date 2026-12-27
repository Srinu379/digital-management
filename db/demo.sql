-- Isolated portfolio demo schema. Run once as an administrator on the shared demo MySQL server.
-- Contains fabricated identifiers and records only; no user accounts or actual clinical data.
CREATE DATABASE IF NOT EXISTS digital_demo CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE digital_demo;

CREATE TABLE IF NOT EXISTS Students (
 rollNo VARCHAR(36) PRIMARY KEY,studentName VARCHAR(80) NOT NULL,department VARCHAR(80) NOT NULL,gender VARCHAR(10) NOT NULL
);
CREATE TABLE IF NOT EXISTS faculty (
 id VARCHAR(36) PRIMARY KEY,facultyName VARCHAR(80) NOT NULL,department VARCHAR(80) NOT NULL,gender VARCHAR(10) NOT NULL
);
CREATE TABLE IF NOT EXISTS NonTeachingStaff (
 id VARCHAR(36) PRIMARY KEY,facultyName VARCHAR(80) NOT NULL,department VARCHAR(80) NOT NULL,gender VARCHAR(10) NOT NULL
);
CREATE TABLE IF NOT EXISTS Issues (
 id VARCHAR(36) PRIMARY KEY,rollNo VARCHAR(36) NOT NULL,description VARCHAR(250) NOT NULL,medicines VARCHAR(200) NOT NULL,createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (rollNo) REFERENCES Students(rollNo)
);
CREATE TABLE IF NOT EXISTS FacultyIssues (
 id VARCHAR(36) PRIMARY KEY,faculty_id VARCHAR(36) NOT NULL,description VARCHAR(250) NOT NULL,medicines VARCHAR(200) NOT NULL,createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (faculty_id) REFERENCES faculty(id)
);
CREATE TABLE IF NOT EXISTS NonTeachingStaffIssues (
 id VARCHAR(36) PRIMARY KEY,faculty_id VARCHAR(36) NOT NULL,description VARCHAR(250) NOT NULL,medicines VARCHAR(200) NOT NULL,createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (faculty_id) REFERENCES NonTeachingStaff(id)
);
CREATE TABLE IF NOT EXISTS Medicines (
 id INT PRIMARY KEY AUTO_INCREMENT,MedicineName VARCHAR(100) NOT NULL,quantity INT NOT NULL,description VARCHAR(250) NOT NULL,expiryDate DATE NOT NULL,createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
INSERT IGNORE INTO Students VALUES
 ('DEMO-S001','Fictional Student A','Computer Science','male'),
 ('DEMO-S002','Fictional Student B','Electronics','female');
INSERT IGNORE INTO faculty VALUES
 ('DEMO-F001','Fictional Faculty A','Engineering','female'),
 ('DEMO-F002','Fictional Faculty B','Mathematics','male');
INSERT IGNORE INTO NonTeachingStaff VALUES
 ('DEMO-N001','Fictional Staff A','Administration','male'),
 ('DEMO-N002','Fictional Staff B','Library','female');
INSERT IGNORE INTO Issues VALUES
 ('DEMO-I001','DEMO-S001','Example record: wellness visit','Demo Item A','2026-01-10 10:00:00'),
 ('DEMO-I002','DEMO-S002','Example record: first-aid visit','Demo Item B','2026-01-10 11:00:00');
INSERT IGNORE INTO FacultyIssues VALUES
 ('DEMO-I003','DEMO-F001','Example record: routine visit','Demo Item A','2026-01-11 09:00:00'),
 ('DEMO-I004','DEMO-F002','Example record: inventory inquiry','Demo Item C','2026-01-11 10:00:00');
INSERT IGNORE INTO NonTeachingStaffIssues VALUES
 ('DEMO-I005','DEMO-N001','Example record: wellness visit','Demo Item B','2026-01-12 09:00:00'),
 ('DEMO-I006','DEMO-N002','Example record: first-aid visit','Demo Item C','2026-01-12 10:00:00');
INSERT IGNORE INTO Medicines VALUES
 (1,'Demo Item A',35,'Fictitious inventory sample','2030-12-31','2026-01-01 12:00:00'),
 (2,'Demo Item B',12,'Fictitious low-stock sample','2030-12-31','2026-01-01 12:00:00'),
 (3,'Demo Item C',5,'Fictitious low-stock sample','2030-12-31','2026-01-01 12:00:00');

-- An administrator must create a unique random password outside this file and grant SELECT only:
-- CREATE USER 'digital_demo_reader'@'%' IDENTIFIED BY '<generated-secret>';
-- GRANT SELECT ON digital_demo.* TO 'digital_demo_reader'@'%';
-- Do not use root, a shared service user, real medical data, or a public DB endpoint.
