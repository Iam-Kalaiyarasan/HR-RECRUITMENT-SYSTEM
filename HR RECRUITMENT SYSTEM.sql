-- ===============================
-- HR RECRUITMENT SYSTEM PROJECT
-- ===============================

CREATE DATABASE HR_Recruitment;
USE HR_Recruitment;

-- ===============================
-- 1. Department
-- ===============================

CREATE TABLE Department(
dept_id INT PRIMARY KEY,
dept_name VARCHAR(100)
);

INSERT INTO Department VALUES
(1,'IT'),
(2,'HR'),
(3,'Finance'),
(4,'Marketing'),
(5,'AI/ML');

-- ===============================
-- 2. Job (15 Records)
-- ===============================

CREATE TABLE Job(
job_id INT PRIMARY KEY,
job_title VARCHAR(100),
dept_id INT,
location VARCHAR(100),
min_experience INT,
max_salary INT
);

INSERT INTO Job VALUES
(101,'Software Developer',1,'Chennai',1,60000),
(102,'HR Executive',2,'Bangalore',1,40000),
(103,'Accountant',3,'Delhi',2,50000),
(104,'Marketing Manager',4,'Mumbai',3,70000),
(105,'Data Scientist',5,'Hyderabad',2,90000),
(106,'Python Developer',1,'Chennai',1,65000),
(107,'Recruiter',2,'Pune',1,45000),
(108,'Financial Analyst',3,'Delhi',2,55000),
(109,'SEO Specialist',4,'Bangalore',2,50000),
(110,'ML Engineer',5,'Chennai',3,100000),
(111,'Frontend Developer',1,'Chennai',1,55000),
(112,'Backend Developer',1,'Bangalore',2,70000),
(113,'AI Engineer',5,'Hyderabad',3,95000),
(114,'Digital Marketer',4,'Mumbai',1,45000),
(115,'Payroll Manager',2,'Delhi',3,60000);

-- ===============================
-- 3. Recruiter
-- ===============================

CREATE TABLE Recruiter(
recruiter_id INT PRIMARY KEY,
name VARCHAR(100),
email VARCHAR(100),
phone VARCHAR(20)
);

INSERT INTO Recruiter VALUES
(1,'Anita','anita@gmail.com','9876543210'),
(2,'Rahul','rahul@gmail.com','9876543211'),
(3,'Meena','meena@gmail.com','9876543212'),
(4,'Arjun','arjun@gmail.com','9876543213'),
(5,'Priya','priya@gmail.com','9876543214');

-- ===============================
-- 4. Candidate (30 Records)
-- ===============================

CREATE TABLE Candidate(
candidate_id INT PRIMARY KEY,
name VARCHAR(100),
email VARCHAR(100),
phone VARCHAR(20),
experience INT
);

INSERT INTO Candidate VALUES
(1,'Karthik','karthik@gmail.com','900000001',2),
(2,'Ravi','ravi@gmail.com','900000002',1),
(3,'Divya','divya@gmail.com','900000003',3),
(4,'Suresh','suresh@gmail.com','900000004',2),
(5,'Anitha','anitha@gmail.com','900000005',1),
(6,'Vikram','vikram@gmail.com','900000006',4),
(7,'John','john@gmail.com','900000007',2),
(8,'Kiran','kiran@gmail.com','900000008',3),
(9,'Ajay','ajay@gmail.com','900000009',1),
(10,'Sneha','sneha@gmail.com','900000010',2),
(11,'Arun','arun@gmail.com','900000011',5),
(12,'Ramesh','ramesh@gmail.com','900000012',3),
(13,'Deepa','deepa@gmail.com','900000013',1),
(14,'Manoj','manoj@gmail.com','900000014',2),
(15,'Nisha','nisha@gmail.com','900000015',4),
(16,'Varun','varun@gmail.com','900000016',2),
(17,'Kavya','kavya@gmail.com','900000017',1),
(18,'Rahul K','rahulk@gmail.com','900000018',3),
(19,'Aravind','aravind@gmail.com','900000019',2),
(20,'Pooja','pooja@gmail.com','900000020',1),
(21,'Gokul','gokul@gmail.com','900000021',4),
(22,'Megha','megha@gmail.com','900000022',2),
(23,'Naveen','naveen@gmail.com','900000023',3),
(24,'Sanjay','sanjay@gmail.com','900000024',2),
(25,'Priyanka','priyanka@gmail.com','900000025',1),
(26,'Lokesh','lokesh@gmail.com','900000026',3),
(27,'Harish','harish@gmail.com','900000027',2),
(28,'Keerthi','keerthi@gmail.com','900000028',1),
(29,'Dinesh','dinesh@gmail.com','900000029',4),
(30,'Shalini','shalini@gmail.com','900000030',2);

-- ===============================
-- 5. Application (30 Records)
-- ===============================

CREATE TABLE Application(
application_id INT PRIMARY KEY,
candidate_id INT,
job_id INT,
status VARCHAR(50)
);

INSERT INTO Application VALUES
(1,1,101,'Applied'),
(2,2,106,'Interview'),
(3,3,105,'Selected'),
(4,4,102,'Rejected'),
(5,5,107,'Applied'),
(6,6,110,'Interview'),
(7,7,101,'Applied'),
(8,8,105,'Interview'),
(9,9,104,'Applied'),
(10,10,106,'Selected'),
(11,11,110,'Interview'),
(12,12,103,'Applied'),
(13,13,107,'Rejected'),
(14,14,101,'Applied'),
(15,15,105,'Interview'),
(16,16,111,'Applied'),
(17,17,112,'Interview'),
(18,18,113,'Applied'),
(19,19,114,'Applied'),
(20,20,115,'Interview'),
(21,21,105,'Applied'),
(22,22,101,'Interview'),
(23,23,106,'Applied'),
(24,24,112,'Interview'),
(25,25,107,'Applied'),
(26,26,110,'Interview'),
(27,27,103,'Applied'),
(28,28,104,'Applied'),
(29,29,113,'Interview'),
(30,30,101,'Applied');

-- ===============================
-- 6. Interview
-- ===============================

CREATE TABLE Interview(
interview_id INT PRIMARY KEY,
application_id INT,
interview_date DATE,
mode VARCHAR(50)
);

INSERT INTO Interview VALUES
(1,2,'2025-03-01','Online'),
(2,3,'2025-03-02','Offline'),
(3,6,'2025-03-05','Online'),
(4,8,'2025-03-07','Offline'),
(5,10,'2025-03-10','Online'),
(6,11,'2025-03-12','Offline'),
(7,15,'2025-03-14','Online'),
(8,17,'2025-03-16','Online'),
(9,20,'2025-03-18','Offline'),
(10,22,'2025-03-20','Online');

-- ===============================
-- 7. Interviewer
-- ===============================

CREATE TABLE Interviewer(
interviewer_id INT PRIMARY KEY,
name VARCHAR(100),
designation VARCHAR(100)
);

INSERT INTO Interviewer VALUES
(1,'Raj','Senior Developer'),
(2,'Mehul','HR Manager'),
(3,'David','Tech Lead'),
(4,'Shankar','Project Manager'),
(5,'Lisa','Team Lead');

-- ===============================
-- 8. Skill
-- ===============================

CREATE TABLE Skill(
skill_id INT PRIMARY KEY,
skill_name VARCHAR(100)
);

INSERT INTO Skill VALUES
(1,'Python'),
(2,'SQL'),
(3,'Java'),
(4,'Machine Learning'),
(5,'Communication');

-- ===============================
-- 9. Candidate_Skill
-- ===============================

CREATE TABLE Candidate_Skill(
candidate_id INT,
skill_id INT
);

INSERT INTO Candidate_Skill VALUES
(1,1),(1,2),
(2,3),
(3,1),
(4,2),
(5,5),
(6,4),
(7,1),
(8,3),
(9,5);

-- ===============================
-- 10. Job_Skill
-- ===============================

CREATE TABLE Job_Skill(
job_id INT,
skill_id INT
);

INSERT INTO Job_Skill VALUES
(101,1),
(101,2),
(105,4),
(106,1),
(110,4);

-- ===============================
-- 11. HR_Manager
-- ===============================

CREATE TABLE HR_Manager(
hr_id INT PRIMARY KEY,
name VARCHAR(100),
email VARCHAR(100)
);

INSERT INTO HR_Manager VALUES
(1,'Ritika','ritika@gmail.com'),
(2,'Sanjay','sanjay@gmail.com'),
(3,'Kavya','kavya@gmail.com');

-- ===============================
-- 12. Employee
-- ===============================

CREATE TABLE Employee(
emp_id INT PRIMARY KEY,
candidate_id INT,
job_id INT,
join_date DATE
);

INSERT INTO Employee VALUES
(1,3,105,'2025-04-01'),
(2,10,106,'2025-04-10');

-- ===============================
-- 13. Offer
-- ===============================

CREATE TABLE Offer(
offer_id INT PRIMARY KEY,
application_id INT,
salary INT,
offer_date DATE,
status VARCHAR(50)
);

INSERT INTO Offer VALUES
(1,3,90000,'2025-03-15','Accepted'),
(2,10,65000,'2025-03-18','Pending'),
(3,6,100000,'2025-03-20','Accepted');

-- ===============================
-- 14. Location
-- ===============================

CREATE TABLE Location(
location_id INT PRIMARY KEY,
city VARCHAR(100)
);

INSERT INTO Location VALUES
(1,'Chennai'),
(2,'Bangalore'),
(3,'Delhi'),
(4,'Mumbai'),
(5,'Hyderabad');

-- ===============================
-- 15. Education
-- ===============================

CREATE TABLE Education(
education_id INT PRIMARY KEY,
candidate_id INT,
degree VARCHAR(100),
university VARCHAR(100)
);

INSERT INTO Education VALUES
(1,1,'B.Tech','Anna University'),
(2,2,'MBA','SRM University'),
(3,3,'B.Sc','Delhi University'),
(4,4,'B.Com','Madras University'),
(5,5,'M.Tech','IIT Madras');

-- ===============================
-- 16. Experience
-- ===============================

CREATE TABLE Experience(
exp_id INT PRIMARY KEY,
candidate_id INT,
company VARCHAR(100),
years INT
);

INSERT INTO Experience VALUES
(1,1,'TCS',2),
(2,3,'Infosys',3),
(3,6,'Wipro',4),
(4,11,'Amazon',5),
(5,15,'Zoho',4);

-- 1. List candidates with the jobs they applied for
SELECT c.name, j.job_title
FROM Candidate c
JOIN Application a ON c.candidate_id = a.candidate_id
JOIN Job j ON a.job_id = j.job_id;

-- 2. Show candidates who applied for jobs in Chennai
SELECT c.name, j.location
FROM Candidate c
JOIN Application a ON c.candidate_id = a.candidate_id
JOIN Job j ON a.job_id = j.job_id
WHERE j.location = 'Chennai';

-- 3. Count number of candidates applied for each job
SELECT j.job_title, COUNT(a.candidate_id) AS total_candidates
FROM Job j
LEFT JOIN Application a ON j.job_id = a.job_id
GROUP BY j.job_title;

-- 4. Find jobs with salary greater than average salary
SELECT job_title, max_salary
FROM Job
WHERE max_salary > (SELECT AVG(max_salary) FROM Job);

-- 5. List candidates with experience greater than 3 years
SELECT name, experience
FROM Candidate
WHERE experience > 3;

-- 6. Show highest salary job
SELECT job_title, max_salary
FROM Job
WHERE max_salary = (SELECT MAX(max_salary) FROM Job);

-- 7. Show candidates and their interview dates
SELECT c.name, i.interview_date
FROM Candidate c
JOIN Application a ON c.candidate_id = a.candidate_id
JOIN Interview i ON a.application_id = i.application_id;

-- 8. Count number of jobs in each department
SELECT d.dept_name, COUNT(j.job_id) AS total_jobs
FROM Department d
JOIN Job j ON d.dept_id = j.dept_id
GROUP BY d.dept_name;

-- 9. List candidates who got job offers
SELECT c.name, o.salary
FROM Candidate c
JOIN Application a ON c.candidate_id = a.candidate_id
JOIN Offer o ON a.application_id = o.application_id;

-- 10. Find candidates who have Python skill
SELECT c.name
FROM Candidate c
JOIN Candidate_Skill cs ON c.candidate_id = cs.candidate_id
JOIN Skill s ON cs.skill_id = s.skill_id
WHERE s.skill_name = 'Python';

-- 11. List jobs that require Machine Learning skill
SELECT j.job_title
FROM Job j
JOIN Job_Skill js ON j.job_id = js.job_id
JOIN Skill s ON js.skill_id = s.skill_id
WHERE s.skill_name = 'Machine Learning';

-- 12. Show candidates ordered by experience
SELECT name, experience
FROM Candidate
ORDER BY experience DESC;

-- 13. Count interviews conducted in Online mode
SELECT COUNT(*) AS online_interviews
FROM Interview
WHERE mode = 'Online';

-- 14. Show departments that have more than 2 jobs
SELECT d.dept_name, COUNT(j.job_id) AS total_jobs
FROM Department d
JOIN Job j ON d.dept_id = j.dept_id
GROUP BY d.dept_name
HAVING COUNT(j.job_id) > 2;

-- 15. Find candidates who applied for Data Scientist job
SELECT c.name
FROM Candidate c
JOIN Application a ON c.candidate_id = a.candidate_id
JOIN Job j ON a.job_id = j.job_id
WHERE j.job_title = 'Data Scientist';

-- 16. List candidates who were selected
SELECT c.name
FROM Candidate c
JOIN Application a ON c.candidate_id = a.candidate_id
WHERE a.status = 'Selected';

-- 17. Find average candidate experience
SELECT AVG(experience) AS avg_experience
FROM Candidate;

-- 18. Show total candidates applied for each location
SELECT j.location, COUNT(a.application_id) AS total_candidates
FROM Job j
JOIN Application a ON j.job_id = a.job_id
GROUP BY j.location;

-- 19. Show candidates who have more than 3 years experience
SELECT name
FROM Candidate
WHERE experience > 3;

-- 20. Find job titles with their department names
SELECT j.job_title, d.dept_name
FROM Job j
JOIN Department d ON j.dept_id = d.dept_id;