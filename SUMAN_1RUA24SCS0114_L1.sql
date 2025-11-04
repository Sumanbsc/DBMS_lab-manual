-- Created by DBMS TEAM
-- Date: [14 August 2024 ]
-- Description: SQL script to create a simple university course management system database, 
--              including the creation, alteration, and deletion of tables.

-- Step 1: Create a new database
CREATE DATABASE db_lab1;
-- 12:22:07	CREATE DATABASE db_lab1	1 row(s) affected	0.016 sec

-- Step 2: Use the newly created database
USE db_lab;
-- OUTPUT
-- 12:22:59	USE db_lab	0 row(s) affected	0.000 sec

-- Step 3: Create the Students table
CREATE TABLE Students1 (
    StudentID INT PRIMARY KEY,             -- Unique identifier for each student
    FirstName VARCHAR(50),                 -- First name of the student
    LastName VARCHAR(50),                  -- Last name of the student
    Email VARCHAR(100) UNIQUE,             -- Email of the student, must be unique
    DateOfBirth DATE                       -- Date of birth of the student 1
);
-- OUTPUT
-- 12:26:31	CREATE TABLE Students1 (     StudentID INT PRIMARY KEY,             -- Unique identifier for each student     FirstName VARCHAR(50),                 -- First name of the student     LastName VARCHAR(50),                  -- Last name of the student     Email VARCHAR(100) UNIQUE,             -- Email of the student, must be unique     DateOfBirth DATE                       -- Date of birth of the student 1 )	0 row(s) affected	0.047 sec


-- Step 4: Create the Courses table
CREATE TABLE Courses1 (
    CourseID INT PRIMARY KEY,              -- Unique identifier for each course
    CourseName VARCHAR(100),               -- Name of the course
    Credits INT                            -- Number of credits for the course
);
-- output
-- 12:27:20	CREATE TABLE Courses1 (     CourseID INT PRIMARY KEY,              -- Unique identifier for each course     CourseName VARCHAR(100),               -- Name of the course     Credits INT                            -- Number of credits for the course )	0 row(s) affected	0.031 sec

-- Step 5: Create the Enrollments table
CREATE TABLE Enrollments1 (
    EnrollmentID INT PRIMARY KEY,          -- Unique identifier for each enrollment
    StudentID INT,                         -- Foreign key referencing Students(StudentID)
    CourseID INT,                          -- Foreign key referencing Courses(CourseID)
    EnrollmentDate DATE,                   -- Date when the student enrolled in the course
    FOREIGN KEY (StudentID) REFERENCES Students1(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses1(CourseID)
);
-- output
-- 12:28:25	CREATE TABLE Enrollments1 (     EnrollmentID INT PRIMARY KEY,          -- Unique identifier for each enrollment     StudentID INT,                         -- Foreign key referencing Students(StudentID)     CourseID INT,                          -- Foreign key referencing Courses(CourseID)     EnrollmentDate DATE,                   -- Date when the student enrolled in the course     FOREIGN KEY (StudentID) REFERENCES Students1(StudentID),     FOREIGN KEY (CourseID) REFERENCES Courses1(CourseID) )	0 row(s) affected	0.047 sec


-- Step 6: Select all records from the Enrollments table
SELECT * FROM Enrollments1;

-- Step 7: Select all records from the Students table
SELECT * FROM Students1;
-- output
-- 12:29:01	SELECT * FROM Students1 LIMIT 0, 50000	0 row(s) returned	0.015 sec / 0.000 sec

-- Step 8: Select all records from the Courses table
SELECT * FROM Courses1;
-- output
-- 12:29:55	SELECT * FROM Courses1 LIMIT 0, 50000	0 row(s) returned	0.000 sec / 0.000 sec

-- Step 9: Alter the Students table to add a PhoneNumber column
ALTER TABLE Students1
ADD PhoneNumber VARCHAR(15);               -- Add a new column for storing phone numbers
-- output
-- 12:30:54	ALTER TABLE Students1 ADD PhoneNumber VARCHAR(15)	0 row(s) affected Records: 0  Duplicates: 0  Warnings: 0	0.063 sec

-- Step 10: Alter the Courses table to modify the Credits column
ALTER TABLE Courses1
MODIFY Credits DECIMAL(3, 1);              -- Modify the Credits column to allow decimal values
-- output
-- 12:31:26	ALTER TABLE Courses1 MODIFY Credits DECIMAL(3, 1)	0 row(s) affected Records: 0  Duplicates: 0  Warnings: 0	0.047 sec

-- Step 11: Alter the Enrollments table to add a unique constraint
ALTER TABLE Enrollments1
ADD CONSTRAINT UC_StudentCourse UNIQUE (StudentID, CourseID);  -- Ensure unique student-course combinations
-- output
-- 12:32:15	ALTER TABLE Enrollments1 ADD CONSTRAINT UC_StudentCourse UNIQUE (StudentID, CourseID)	0 row(s) affected Records: 0  Duplicates: 0  Warnings: 0	0.016 sec

-- Step 12: Drop the Enrollments table
DROP TABLE Enrollments1;                    -- Delete the Enrollments table
-- output
-- 12:32:51	DROP TABLE Enrollments1	0 row(s) affected	0.016 sec

-- Step 13: Drop the Courses table
DROP TABLE Courses1;                        -- Delete the Courses table 
-- output
-- 12:33:35	DROP TABLE Courses1	0 row(s) affected	0.032 sec
