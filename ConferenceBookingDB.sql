CREATE DATABASE IF NOT EXISTS ConferenceBookingDB
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ConferenceBookingDB;

CREATE TABLE IF NOT EXISTS Users (
  UserID INT AUTO_INCREMENT PRIMARY KEY,
  EmployeeID VARCHAR(30) NULL,
  FullName VARCHAR(100) NOT NULL,
  Username VARCHAR(50) NOT NULL UNIQUE,
  PasswordHash CHAR(64) NOT NULL,
  Department VARCHAR(100) NULL,
  Role ENUM('Admin','Employee') NOT NULL DEFAULT 'Employee',
  IsActive TINYINT(1) NOT NULL DEFAULT 1,
  CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS ConferenceHalls (
  HallID INT AUTO_INCREMENT PRIMARY KEY,
  HallName VARCHAR(100) NOT NULL,
  Building VARCHAR(100) NULL,
  FloorName VARCHAR(50) NULL,
  Capacity INT NOT NULL DEFAULT 1,
  SeatingArrangement VARCHAR(100) NULL,
  Description TEXT NULL,
  Projector TINYINT(1) NOT NULL DEFAULT 0,
  Wifi TINYINT(1) NOT NULL DEFAULT 0,
  AudioVideo TINYINT(1) NOT NULL DEFAULT 0,
  HallStatus ENUM('Available','Under Maintenance') NOT NULL DEFAULT 'Available',
  IsActive TINYINT(1) NOT NULL DEFAULT 1,
  CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Bookings (
  BookingID INT AUTO_INCREMENT PRIMARY KEY,
  UserID INT NOT NULL,
  HallID INT NOT NULL,
  MeetingTitle VARCHAR(150) NOT NULL,
  MeetingPurpose TEXT NULL,
  BookingDate DATE NOT NULL,
  StartTime TIME NOT NULL,
  EndTime TIME NOT NULL,
  Participants INT NOT NULL,
  RequiredFacilities VARCHAR(500) NULL,
  Status ENUM('Pending','Approved','Rejected','Cancelled') NOT NULL DEFAULT 'Pending',
  AdminRemarks VARCHAR(500) NULL,
  CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_booking_user FOREIGN KEY (UserID) REFERENCES Users(UserID),
  CONSTRAINT fk_booking_hall FOREIGN KEY (HallID) REFERENCES ConferenceHalls(HallID),
  INDEX idx_booking_hall_date_status (HallID, BookingDate, Status)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Notifications (
  NotificationID INT AUTO_INCREMENT PRIMARY KEY,
  UserID INT NOT NULL,
  Message VARCHAR(500) NOT NULL,
  IsRead TINYINT(1) NOT NULL DEFAULT 0,
  CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_notification_user FOREIGN KEY (UserID) REFERENCES Users(UserID)
) ENGINE=InnoDB;

-- Demo accounts. Passwords are hashed with SHA-256.
INSERT IGNORE INTO Users
(EmployeeID, FullName, Username, PasswordHash, Department, Role)
VALUES
('ADM001','System Administrator','admin',SHA2('Admin@123',256),'Administration','Admin'),
('EMP001','Demo Employee','employee1',SHA2('Employee@123',256),'IT','Employee');

INSERT INTO ConferenceHalls
(HallName, Building, FloorName, Capacity, SeatingArrangement, Description,
 Projector, Wifi, AudioVideo, HallStatus)
SELECT 'Main Conference Hall','Block A','Ground Floor',80,'Boardroom',
'Large conference hall for department meetings and presentations.',1,1,1,'Available'
WHERE NOT EXISTS (SELECT 1 FROM ConferenceHalls WHERE HallName='Main Conference Hall');

INSERT INTO ConferenceHalls
(HallName, Building, FloorName, Capacity, SeatingArrangement, Description,
 Projector, Wifi, AudioVideo, HallStatus)
SELECT 'Meeting Room 1','Block A','First Floor',20,'U-Shape',
'Medium meeting room suitable for team discussions.',1,1,0,'Available'
WHERE NOT EXISTS (SELECT 1 FROM ConferenceHalls WHERE HallName='Meeting Room 1');

INSERT INTO ConferenceHalls
(HallName, Building, FloorName, Capacity, SeatingArrangement, Description,
 Projector, Wifi, AudioVideo, HallStatus)
SELECT 'Training Hall','Block B','Second Floor',50,'Classroom',
'Training and knowledge-sharing room with presentation facilities.',1,1,1,'Available'
WHERE NOT EXISTS (SELECT 1 FROM ConferenceHalls WHERE HallName='Training Hall');
