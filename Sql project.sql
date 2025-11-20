
-- JOB PORTAL DATABASE PROJECT


-- Create Database
CREATE DATABASE JobPortal;
USE JobPortal;

-- Create Tables

-- Employers Table
CREATE TABLE Employers (
    employer_id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(100),
    location VARCHAR(100),
    email VARCHAR(100)
);

-- Job Seekers Table
CREATE TABLE JobSeekers (
    seeker_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    qualification VARCHAR(100),
    experience INT,
    email VARCHAR(100)
);

-- Job Listings Table
CREATE TABLE JobListings (
    job_id INT PRIMARY KEY AUTO_INCREMENT,
    employer_id INT,
    job_title VARCHAR(100),
    category VARCHAR(100),
    salary INT,
    location VARCHAR(100),
    FOREIGN KEY (employer_id) REFERENCES Employers(employer_id)
);

-- Applications Table
CREATE TABLE Applications (
    application_id INT PRIMARY KEY AUTO_INCREMENT,
    job_id INT,
    seeker_id INT,
    application_date DATE,
    status VARCHAR(50),
    FOREIGN KEY (job_id) REFERENCES JobListings(job_id),
    FOREIGN KEY (seeker_id) REFERENCES JobSeekers(seeker_id)
);

-- Insert Sample Data

-- Employers
INSERT INTO Employers (company_name, location, email) VALUES
('TechSoft Pvt Ltd', 'Chennai', 'contact@techsoft.com'),
('Innovate Solutions', 'Bangalore', 'hr@innovate.com');

-- Job Seekers
INSERT INTO JobSeekers (full_name, qualification, experience, email) VALUES
('Arjun Kumar', 'B.E CSE', 2, 'arjun@gmail.com'),
('Meena R', 'B.Tech IT', 1, 'meena@gmail.com'),
('Suresh B', 'B.E ECE', 0, 'suresh@gmail.com');

-- Job Listings
INSERT INTO JobListings (employer_id, job_title, category, salary, location) VALUES
(1, 'Junior Developer', 'Software', 35000, 'Chennai'),
(1, 'Software Tester', 'QA', 30000, 'Chennai'),
(2, 'Backend Developer', 'Software', 40000, 'Bangalore');

-- Applications
INSERT INTO Applications (job_id, seeker_id, application_date, status) VALUES
(1, 1, '2025-01-12', 'Applied'),
(2, 2, '2025-01-15', 'Shortlisted'),
(3, 3, '2025-01-18', 'Applied');

--Queries (Solutions)

-- List all job postings
SELECT * FROM JobListings;

-- Display all job seekers with experience > 1 year
SELECT * FROM JobSeekers WHERE experience > 1;

--  List jobs with salary > 30000
SELECT job_title, salary FROM JobListings WHERE salary > 30000;

-- Get applications with seeker & job details (JOIN)
SELECT 
    Applications.application_id,
    JobSeekers.full_name,
    JobListings.job_title,
    Applications.status
FROM Applications
JOIN JobSeekers ON Applications.seeker_id = JobSeekers.seeker_id
JOIN JobListings ON Applications.job_id = JobListings.job_id;

-- Count total applications received
SELECT COUNT(*) AS Total_Applications FROM Applications;

-- Show number of applicants per job
SELECT 
    job_id,
    COUNT(seeker_id) AS applicants
FROM Applications
GROUP BY job_id;
