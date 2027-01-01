# PROJECT 20 - GLOBAL IT WORKFORCE ANALYTICS

CREATE DATABASE Global_IT_Workforce_Analytics;

USE Global_IT_Workforce_Analytics;

# 1. DEPARTMENTS TABLE

CREATE TABLE Departments (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(100),
    Department_Head VARCHAR(100),
    Location VARCHAR(100),
    Annual_Budget DECIMAL(15,2)
);

# 2. EMPLOYEES TABLE

CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100),
    Gender VARCHAR(20),
    Age INT,
    Department_ID INT,
    Job_Role VARCHAR(100),
    Employment_Type VARCHAR(50),
    Joining_Date DATE,
    Salary DECIMAL(12,2),
    Employment_Status VARCHAR(50),
    FOREIGN KEY (Department_ID) REFERENCES Departments(Department_ID)
);

# 3. PROJECTS TABLE

CREATE TABLE Projects (
    Project_ID INT PRIMARY KEY,
    Project_Name VARCHAR(150),
    Client_Name VARCHAR(100),
    Department_ID INT,
    Project_Manager_ID INT,
    Start_Date DATE,
    End_Date DATE,
    Project_Budget DECIMAL(15,2),
    Project_Status VARCHAR(50),
    FOREIGN KEY (Department_ID) REFERENCES Departments(Department_ID),
    FOREIGN KEY (Project_Manager_ID) REFERENCES Employees(Employee_ID)
);

# 4. EMPLOYEE_PROJECT TABLE

CREATE TABLE Employee_Project (
    Assignment_ID INT PRIMARY KEY,
    Employee_ID INT,
    Project_ID INT,
    Allocation_Percentage DECIMAL(5,2),
    Assigned_Date DATE,
    Release_Date DATE,
    FOREIGN KEY (Employee_ID) REFERENCES Employees(Employee_ID),
    FOREIGN KEY (Project_ID) REFERENCES Projects(Project_ID)
);

# 5. ATTENDANCE TABLE

CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY,
    Employee_ID INT,
    Attendance_Date DATE,
    Attendance_Status VARCHAR(30),
    Working_Hours DECIMAL(5,2),
    Overtime_Hours DECIMAL(5,2),
    FOREIGN KEY (Employee_ID) REFERENCES Employees(Employee_ID)
);

# 6. PROJECT_FINANCES TABLE

CREATE TABLE Project_Finances (
    Finance_ID INT PRIMARY KEY,
    Project_ID INT,
    Revenue DECIMAL(15,2),
    Labor_Cost DECIMAL(15,2),
    Other_Expenses DECIMAL(15,2),
    Finance_Date DATE,
    FOREIGN KEY (Project_ID) REFERENCES Projects(Project_ID)
);

# 7. TRAINING TABLE

CREATE TABLE Training (
    Training_ID INT PRIMARY KEY,
    Employee_ID INT,
    Training_Name VARCHAR(150),
    Training_Category VARCHAR(100),
    Training_Date DATE,
    Training_Cost DECIMAL(10,2),
    Training_Status VARCHAR(50),
    FOREIGN KEY (Employee_ID) REFERENCES Employees(Employee_ID)
);

# 8. PERFORMANCE_REVIEWS TABLE

CREATE TABLE Performance_Reviews (
    Review_ID INT PRIMARY KEY,
    Employee_ID INT,
    Review_Date DATE,
    Performance_Score DECIMAL(5,2),
    Rating VARCHAR(30),
    Goals_Achieved INT,
    Feedback VARCHAR(255),
    FOREIGN KEY (Employee_ID) REFERENCES Employees(Employee_ID)
);

# INSERT DEPARTMENT DATA

INSERT INTO Departments VALUES
(1, 'IT Services', 'Arun Kumar', 'Chennai', 5000000),
(2, 'Software Development', 'Priya Sharma', 'Bangalore', 7500000),
(3, 'Data Analytics', 'Rahul Verma', 'Chennai', 4000000),
(4, 'Cloud Operations', 'Meena Devi', 'Hyderabad', 6000000),
(5, 'Cyber Security', 'Karthik S', 'Pune', 4500000),
(6, 'Quality Assurance', 'Anitha Kumar', 'Bangalore', 3500000);

# INSERT EMPLOYEE DATA

INSERT INTO Employees VALUES
(1001, 'Arun Kumar', 'Male', 32, 1, 'Project Manager', 'Full-Time', '2021-03-15', 85000, 'Active'),
(1002, 'Priya Sharma', 'Female', 28, 2, 'Software Developer', 'Full-Time', '2022-06-10', 65000, 'Active'),
(1003, 'Rahul Verma', 'Male', 30, 3, 'Data Analyst', 'Full-Time', '2021-11-20', 70000, 'Active'),
(1004, 'Meena Devi', 'Female', 35, 4, 'Cloud Engineer', 'Full-Time', '2020-02-12', 90000, 'Active'),
(1005, 'Karthik S', 'Male', 29, 5, 'Security Analyst', 'Full-Time', '2022-01-05', 72000, 'Active'),
(1006, 'Anitha Kumar', 'Female', 27, 6, 'QA Engineer', 'Full-Time', '2023-04-18', 55000, 'Active'),
(1007, 'Vijay Anand', 'Male', 34, 1, 'System Administrator', 'Full-Time', '2019-08-22', 78000, 'Active'),
(1008, 'Nisha R', 'Female', 26, 2, 'Software Developer', 'Full-Time', '2023-07-01', 60000, 'Active'),
(1009, 'Sanjay Kumar', 'Male', 31, 3, 'Senior Data Analyst', 'Full-Time', '2020-09-14', 82000, 'Active'),
(1010, 'Lakshmi Devi', 'Female', 33, 4, 'Cloud Architect', 'Full-Time', '2019-05-27', 110000, 'Active'),
(1011, 'Deepak S', 'Male', 28, 5, 'Security Engineer', 'Full-Time', '2022-10-11', 75000, 'Active'),
(1012, 'Geetha S', 'Female', 30, 6, 'Test Engineer', 'Full-Time', '2021-12-03', 62000, 'Active'),
(1013, 'Mohan Raj', 'Male', 36, 1, 'Network Engineer', 'Full-Time', '2018-06-19', 88000, 'Active'),
(1014, 'Swathi Raj', 'Female', 25, 2, 'Junior Developer', 'Full-Time', '2024-01-08', 45000, 'Active'),
(1015, 'Prakash M', 'Male', 32, 3, 'Business Analyst', 'Full-Time', '2020-04-25', 79000, 'Active'),
(1016, 'Reena Joseph', 'Female', 29, 4, 'DevOps Engineer', 'Full-Time', '2022-08-16', 85000, 'Active'),
(1017, 'Ajay Kumar', 'Male', 27, 5, 'Security Analyst', 'Full-Time', '2023-02-13', 68000, 'Active'),
(1018, 'Kavitha Devi', 'Female', 31, 6, 'QA Lead', 'Full-Time', '2019-11-07', 80000, 'Active'),
(1019, 'Ramesh Babu', 'Male', 38, 1, 'IT Manager', 'Full-Time', '2017-03-21', 120000, 'Active'),
(1020, 'Pavithra R', 'Female', 28, 2, 'UI Developer', 'Full-Time', '2022-05-09', 63000, 'Active'),
(1021, 'Manoj Kumar', 'Male', 33, 3, 'Data Engineer', 'Full-Time', '2020-07-30', 95000, 'Active'),
(1022, 'Sneha Priya', 'Female', 26, 4, 'Cloud Support Engineer', 'Full-Time', '2023-09-12', 52000, 'Active'),
(1023, 'Gokul Raj', 'Male', 30, 5, 'Penetration Tester', 'Full-Time', '2021-10-04', 90000, 'Active'),
(1024, 'Janani S', 'Female', 29, 6, 'Automation Tester', 'Full-Time', '2022-12-15', 68000, 'Active'),
(1025, 'Hari Prasad', 'Male', 35, 1, 'Technical Lead', 'Full-Time', '2018-01-17', 105000, 'Active'),
(1026, 'Aarthi M', 'Female', 24, 2, 'Junior Developer', 'Contract', '2024-06-03', 40000, 'Active'),
(1027, 'Naveen Kumar', 'Male', 32, 3, 'BI Developer', 'Full-Time', '2021-02-08', 85000, 'Active'),
(1028, 'Sandhya R', 'Female', 27, 4, 'Cloud Engineer', 'Contract', '2023-11-20', 58000, 'Active'),
(1029, 'Suresh Babu', 'Male', 40, 5, 'Security Manager', 'Full-Time', '2016-09-05', 125000, 'Active'),
(1030, 'Divya Raj', 'Female', 30, 6, 'QA Engineer', 'Full-Time', '2021-06-14', 65000, 'Active');

# INSERT PROJECT DATA

INSERT INTO Projects VALUES
(2001, 'E-Commerce Platform Development', 'Amazon', 2, 1002, '2026-01-01', '2026-06-30', 2500000, 'Completed'),
(2002, 'Customer Analytics Dashboard', 'Walmart', 3, 1003, '2026-02-01', '2026-07-31', 1800000, 'Completed'),
(2003, 'Cloud Migration', 'Microsoft', 4, 1004, '2026-03-01', '2026-09-30', 3000000, 'In Progress'),
(2004, 'Network Security Upgrade', 'Google', 5, 1005, '2026-01-15', '2026-05-31', 1500000, 'Completed'),
(2005, 'Mobile Application Development', 'Flipkart', 2, 1008, '2026-04-01', '2026-10-31', 2200000, 'In Progress'),
(2006, 'IT Infrastructure Support', 'Infosys', 1, 1001, '2026-02-15', '2026-08-31', 1700000, 'In Progress'),
(2007, 'Data Warehouse Implementation', 'Accenture', 3, 1015, '2026-05-01', '2026-11-30', 2800000, 'In Progress'),
(2008, 'Cyber Security Audit', 'TCS', 5, 1011, '2026-01-01', '2026-04-30', 1200000, 'Completed'),
(2009, 'Quality Automation Project', 'Cognizant', 6, 1006, '2026-06-01', '2026-12-31', 1400000, 'In Progress'),
(2010, 'DevOps Automation', 'IBM', 4, 1016, '2026-03-15', '2026-09-15', 1900000, 'In Progress'),
(2011, 'Business Intelligence Reporting', 'Deloitte', 3, 1027, '2026-07-01', '2026-12-31', 2100000, 'In Progress'),
(2012, 'ERP System Upgrade', 'Capgemini', 1, 1019, '2026-01-10', '2026-07-10', 2600000, 'Completed'),
(2013, 'Cloud Security Monitoring', 'Oracle', 4, 1010, '2026-08-01', '2027-02-28', 3200000, 'In Progress'),
(2014, 'Software Testing Framework', 'HCL', 6, 1018, '2026-09-01', '2027-03-31', 1600000, 'In Progress'),
(2015, 'Data Governance Implementation', 'EY', 3, 1009, '2026-10-01', '2027-04-30', 2400000, 'Planned');

# INSERT EMPLOYEE PROJECT ASSIGNMENTS

INSERT INTO Employee_Project VALUES
(3001, 1002, 2001, 100, '2026-01-01', '2026-06-30'),
(3002, 1008, 2001, 75, '2026-01-01', '2026-06-30'),
(3003, 1020, 2001, 50, '2026-02-01', '2026-06-30'),
(3004, 1003, 2002, 100, '2026-02-01', '2026-07-31'),
(3005, 1009, 2002, 75, '2026-02-01', '2026-07-31'),
(3006, 1015, 2002, 50, '2026-03-01', '2026-07-31'),
(3007, 1004, 2003, 100, '2026-03-01', NULL),
(3008, 1016, 2003, 75, '2026-03-01', NULL),
(3009, 1022, 2003, 50, '2026-04-01', NULL),
(3010, 1005, 2004, 100, '2026-01-15', '2026-05-31'),
(3011, 1011, 2004, 75, '2026-01-15', '2026-05-31'),
(3012, 1023, 2004, 50, '2026-02-01', '2026-05-31'),
(3013, 1008, 2005, 100, '2026-04-01', NULL),
(3014, 1014, 2005, 75, '2026-04-01', NULL),
(3015, 1026, 2005, 50, '2026-05-01', NULL),
(3016, 1001, 2006, 100, '2026-02-15', NULL),
(3017, 1007, 2006, 75, '2026-02-15', NULL),
(3018, 1013, 2006, 50, '2026-03-01', NULL),
(3019, 1015, 2007, 100, '2026-05-01', NULL),
(3020, 1003, 2007, 75, '2026-05-01', NULL),
(3021, 1027, 2007, 50, '2026-06-01', NULL),
(3022, 1011, 2008, 100, '2026-01-01', '2026-04-30'),
(3023, 1017, 2008, 75, '2026-01-01', '2026-04-30'),
(3024, 1029, 2008, 50, '2026-02-01', '2026-04-30'),
(3025, 1006, 2009, 100, '2026-06-01', NULL),
(3026, 1012, 2009, 75, '2026-06-01', NULL),
(3027, 1030, 2009, 50, '2026-07-01', NULL),
(3028, 1016, 2010, 100, '2026-03-15', NULL),
(3029, 1022, 2010, 75, '2026-03-15', NULL),
(3030, 1028, 2010, 50, '2026-04-01', NULL),
(3031, 1027, 2011, 100, '2026-07-01', NULL),
(3032, 1003, 2011, 75, '2026-07-01', NULL),
(3033, 1021, 2011, 50, '2026-08-01', NULL),
(3034, 1019, 2012, 100, '2026-01-10', '2026-07-10'),
(3035, 1013, 2012, 75, '2026-01-10', '2026-07-10'),
(3036, 1007, 2012, 50, '2026-02-01', '2026-07-10'),
(3037, 1010, 2013, 100, '2026-08-01', NULL),
(3038, 1004, 2013, 75, '2026-08-01', NULL),
(3039, 1022, 2013, 50, '2026-09-01', NULL),
(3040, 1018, 2014, 100, '2026-09-01', NULL),
(3041, 1006, 2014, 75, '2026-09-01', NULL),
(3042, 1030, 2014, 50, '2026-10-01', NULL),
(3043, 1009, 2015, 100, '2026-10-01', NULL),
(3044, 1015, 2015, 75, '2026-10-01', NULL),
(3045, 1021, 2015, 50, '2026-11-01', NULL);

# INSERT ATTENDANCE DATA

INSERT INTO Attendance VALUES
(4001, 1001, '2026-12-01', 'Present', 8, 0),
(4002, 1002, '2026-12-01', 'Present', 9, 1),
(4003, 1003, '2026-12-01', 'Present', 8, 0),
(4004, 1004, '2026-12-01', 'Present', 10, 2),
(4005, 1005, '2026-12-01', 'Present', 8, 0),
(4006, 1006, '2026-12-01', 'Absent', 0, 0),
(4007, 1007, '2026-12-01', 'Present', 9, 1),
(4008, 1008, '2026-12-01', 'Present', 8, 0),
(4009, 1009, '2026-12-01', 'Present', 8, 0),
(4010, 1010, '2026-12-01', 'Present', 10, 2),
(4011, 1011, '2026-12-01', 'Present', 8, 0),
(4012, 1012, '2026-12-01', 'Leave', 0, 0),
(4013, 1013, '2026-12-01', 'Present', 9, 1),
(4014, 1014, '2026-12-01', 'Present', 8, 0),
(4015, 1015, '2026-12-01', 'Present', 8, 0),
(4016, 1016, '2026-12-01', 'Present', 10, 2),
(4017, 1017, '2026-12-01', 'Present', 8, 0),
(4018, 1018, '2026-12-01', 'Absent', 0, 0),
(4019, 1019, '2026-12-01', 'Present', 9, 1),
(4020, 1020, '2026-12-01', 'Present', 8, 0),
(4021, 1021, '2026-12-01', 'Present', 8, 0),
(4022, 1022, '2026-12-01', 'Leave', 0, 0),
(4023, 1023, '2026-12-01', 'Present', 9, 1),
(4024, 1024, '2026-12-01', 'Present', 8, 0),
(4025, 1025, '2026-12-01', 'Present', 10, 2),
(4026, 1026, '2026-12-01', 'Present', 8, 0),
(4027, 1027, '2026-12-01', 'Present', 9, 1),
(4028, 1028, '2026-12-01', 'Absent', 0, 0),
(4029, 1029, '2026-12-01', 'Present', 8, 0),
(4030, 1030, '2026-12-01', 'Present', 8, 0);

# INSERT PROJECT FINANCES DATA

INSERT INTO Project_Finances VALUES
(5001, 2001, 2800000, 1200000, 150000, '2026-06-30'),
(5002, 2002, 2100000, 900000, 100000, '2026-07-31'),
(5003, 2003, 1200000, 650000, 120000, '2026-06-30'),
(5004, 2004, 1700000, 700000, 80000, '2026-05-31'),
(5005, 2005, 800000, 450000, 75000, '2026-06-30'),
(5006, 2006, 950000, 500000, 60000, '2026-06-30'),
(5007, 2007, 600000, 350000, 50000, '2026-06-30'),
(5008, 2008, 1400000, 550000, 70000, '2026-04-30'),
(5009, 2009, 400000, 250000, 40000, '2026-06-30'),
(5010, 2010, 700000, 400000, 50000, '2026-06-30'),
(5011, 2011, 350000, 200000, 30000, '2026-07-31'),
(5012, 2012, 2900000, 1100000, 130000, '2026-07-10'),
(5013, 2013, 250000, 180000, 25000, '2026-08-31'),
(5014, 2014, 180000, 120000, 20000, '2026-09-30'),
(5015, 2015, 0, 0, 0, '2026-10-31');

# INSERT TRAINING DATA

INSERT INTO Training VALUES
(6001, 1001, 'Project Management Professional', 'Management', '2026-01-15', 25000, 'Completed'),
(6002, 1002, 'Advanced Java Development', 'Technical', '2026-02-10', 12000, 'Completed'),
(6003, 1003, 'Power BI Advanced', 'Analytics', '2026-03-05', 10000, 'Completed'),
(6004, 1004, 'AWS Cloud Certification', 'Cloud', '2026-03-20', 18000, 'Completed'),
(6005, 1005, 'Cyber Security Fundamentals', 'Security', '2026-04-12', 9000, 'Completed'),
(6006, 1006, 'Automation Testing', 'Technical', '2026-05-08', 8000, 'Completed'),
(6007, 1007, 'Linux Administration', 'Technical', '2026-06-10', 7000, 'Completed'),
(6008, 1008, 'React Development', 'Technical', '2026-07-15', 11000, 'In Progress'),
(6009, 1009, 'Python for Data Analytics', 'Analytics', '2026-08-05', 9500, 'Completed'),
(6010, 1010, 'Azure Cloud Architecture', 'Cloud', '2026-09-12', 16000, 'In Progress'),
(6011, 1011, 'Ethical Hacking', 'Security', '2026-10-01', 14000, 'Completed'),
(6012, 1012, 'Selenium Automation', 'Technical', '2026-10-15', 8500, 'In Progress'),
(6013, 1013, 'Network Security', 'Security', '2026-11-05', 10000, 'Completed'),
(6014, 1014, 'Full Stack Development', 'Technical', '2026-11-20', 15000, 'In Progress'),
(6015, 1015, 'Business Analytics', 'Analytics', '2026-12-01', 12000, 'Completed'),
(6016, 1016, 'DevOps Engineering', 'Cloud', '2026-12-05', 13000, 'In Progress'),
(6017, 1017, 'Security Operations', 'Security', '2026-12-10', 9000, 'Completed'),
(6018, 1018, 'Software Quality Management', 'Technical', '2026-12-12', 7500, 'Completed'),
(6019, 1019, 'IT Leadership', 'Management', '2026-12-15', 20000, 'In Progress'),
(6020, 1020, 'UI UX Design', 'Design', '2026-12-18', 8500, 'Completed');

# INSERT PERFORMANCE REVIEWS DATA

INSERT INTO Performance_Reviews VALUES
(7001, 1001, '2026-12-01', 4.5, 'Excellent', 10, 'Strong leadership and project delivery'),
(7002, 1002, '2026-12-01', 4.2, 'Very Good', 9, 'Good development skills and teamwork'),
(7003, 1003, '2026-12-01', 4.7, 'Excellent', 10, 'Excellent analytical performance'),
(7004, 1004, '2026-12-01', 4.6, 'Excellent', 10, 'Strong cloud infrastructure expertise'),
(7005, 1005, '2026-12-01', 4.3, 'Very Good', 9, 'Good security implementation'),
(7006, 1006, '2026-12-01', 3.8, 'Good', 8, 'Consistent testing performance'),
(7007, 1007, '2026-12-01', 4.0, 'Very Good', 8, 'Reliable system administration'),
(7008, 1008, '2026-12-01', 3.9, 'Good', 8, 'Good progress in development'),
(7009, 1009, '2026-12-01', 4.8, 'Excellent', 10, 'Excellent data analysis skills'),
(7010, 1010, '2026-12-01', 4.7, 'Excellent', 10, 'Outstanding cloud architecture work'),
(7011, 1011, '2026-12-01', 4.4, 'Very Good', 9, 'Strong security expertise'),
(7012, 1012, '2026-12-01', 3.7, 'Good', 7, 'Needs improvement in automation'),
(7013, 1013, '2026-12-01', 4.1, 'Very Good', 9, 'Good network troubleshooting'),
(7014, 1014, '2026-12-01', 3.6, 'Good', 7, 'Developing technical skills'),
(7015, 1015, '2026-12-01', 4.5, 'Excellent', 10, 'Strong business analysis'),
(7016, 1016, '2026-12-01', 4.3, 'Very Good', 9, 'Good DevOps delivery'),
(7017, 1017, '2026-12-01', 4.0, 'Very Good', 8, 'Good security operations'),
(7018, 1018, '2026-12-01', 4.6, 'Excellent', 10, 'Excellent quality management'),
(7019, 1019, '2026-12-01', 4.8, 'Excellent', 10, 'Outstanding IT management'),
(7020, 1020, '2026-12-01', 4.2, 'Very Good', 9, 'Creative UI development');

# VERIFY PROJECT DATA

SELECT 'Departments' AS Table_Name, COUNT(*) AS Total_Records FROM Departments
UNION ALL
SELECT 'Employees', COUNT(*) FROM Employees
UNION ALL
SELECT 'Projects', COUNT(*) FROM Projects
UNION ALL
SELECT 'Employee_Project', COUNT(*) FROM Employee_Project
UNION ALL
SELECT 'Attendance', COUNT(*) FROM Attendance
UNION ALL
SELECT 'Project_Finances', COUNT(*) FROM Project_Finances
UNION ALL
SELECT 'Training', COUNT(*) FROM Training
UNION ALL
SELECT 'Performance_Reviews', COUNT(*) FROM Performance_Reviews;

# EMPLOYEE COUNT BY DEPARTMENT

SELECT
    d.Department_Name,
    COUNT(e.Employee_ID) AS Total_Employees
FROM Departments d
LEFT JOIN Employees e
    ON d.Department_ID = e.Department_ID
GROUP BY d.Department_Name
ORDER BY Total_Employees DESC;

# AVERAGE SALARY BY DEPARTMENT

SELECT
    d.Department_Name,
    ROUND(AVG(e.Salary), 2) AS Average_Salary
FROM Departments d
INNER JOIN Employees e
    ON d.Department_ID = e.Department_ID
GROUP BY d.Department_Name
ORDER BY Average_Salary DESC;

# EMPLOYEE COUNT BY EMPLOYMENT TYPE

SELECT
    Employment_Type,
    COUNT(Employee_ID) AS Total_Employees
FROM Employees
GROUP BY Employment_Type
ORDER BY Total_Employees DESC;

# EMPLOYEE GENDER DISTRIBUTION

SELECT
    Gender,
    COUNT(Employee_ID) AS Total_Employees,
    ROUND(
        COUNT(Employee_ID) * 100.0 /
        (SELECT COUNT(*) FROM Employees), 2
    ) AS Percentage
FROM Employees
GROUP BY Gender
ORDER BY Total_Employees DESC;

# EMPLOYEES BY LOCATION

SELECT
    d.Location,
    COUNT(e.Employee_ID) AS Total_Employees
FROM Departments d
JOIN Employees e
ON d.Department_ID = e.Department_ID
GROUP BY d.Location
ORDER BY Total_Employees DESC;

# EMPLOYEES BY JOB ROLE

SELECT
    Job_Role,
    COUNT(*) AS Total_Employees
FROM Employees
GROUP BY Job_Role
ORDER BY Total_Employees DESC;

# HIGHEST PAID EMPLOYEE

SELECT
    Employee_Name,
    Job_Role,
    Salary
FROM Employees
ORDER BY Salary DESC
LIMIT 1;

# LOWEST PAID EMPLOYEE

SELECT
    Employee_Name,
    Job_Role,
    Salary
FROM Employees
ORDER BY Salary ASC
LIMIT 1;

# AVERAGE EMPLOYEE AGE

SELECT
    ROUND(AVG(Age), 1) AS Average_Age
FROM Employees;

# EMPLOYEES ASSIGNED TO MULTIPLE PROJECTS

SELECT
    e.Employee_Name,
    COUNT(ep.Project_ID) AS Total_Projects
FROM Employees e
JOIN Employee_Project ep
ON e.Employee_ID = ep.Employee_ID
GROUP BY e.Employee_ID, e.Employee_Name
HAVING COUNT(ep.Project_ID) > 1
ORDER BY Total_Projects DESC;

# PROJECT COMPLETION STATUS

SELECT
    Project_Status,
    COUNT(*) AS Total_Projects
FROM Projects
GROUP BY Project_Status;

# EMPLOYEE PROJECT ALLOCATION

SELECT
    e.Employee_Name,
    COUNT(ep.Project_ID) AS Total_Projects,
    AVG(ep.Allocation_Percentage) AS Average_Allocation
FROM Employees e
JOIN Employee_Project ep
ON e.Employee_ID = ep.Employee_ID
GROUP BY e.Employee_ID, e.Employee_Name
ORDER BY Total_Projects DESC;

