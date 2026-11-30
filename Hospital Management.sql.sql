Create database Hospital_Management;
use Hospital_Management;
Create table Departments (
Department_ID  int Primary key,
Department_Name Varchar(80)
)
Insert into departments (Department_ID, Department_Name) 
values (1, 'Cardiology'),
       (2, 'Neurology'),
       (3, 'Orthopedics'),
       (4, 'Pediatrics'),
       (5, 'Dermatology'),
       (6, 'General Medicine'),
       (7, 'Gynecology'),
       (8, 'ENT');

SELECT * FROM DEPARTMENTS;

Create table Doctors (
Doctor_id int primary key,
Doctor_Name varchar (100) NOT NULL,
Department_id int NOT NULL,
Experience_years int NOT NULL,
Consultation_Fee decimal (10,2) NOT NULL,
FOREIGN KEY (Department_ID) References Departments(Department_ID)
);

INSERT INTO Doctors (Doctor_ID, Doctor_Name, Department_ID, Experience_Years, Consultation_Fee) VALUES
  (1, 'Dr. Meena Iyer', 1, 13, 500),
  (2, 'Dr. Meena Nair', 2, 8, 600),
  (3, 'Dr. Revathi Rao', 3, 5, 900),
  (4, 'Dr. Arun Menon', 4, 5, 1600),
  (5, 'Dr. Karthik Bose', 5, 9, 1600),
  (6, 'Dr. Mohan Nair', 6, 26, 1300),
  (7, 'Dr. Meena Nair', 7, 2, 1300),
  (8, 'Dr. Karthik Raman', 8, 7, 800),
  (9, 'Dr. Karthik Menon', 1, 13, 400),
  (10, 'Dr. Suresh Kumar', 2, 20, 1400),
  (11, 'Dr. Mohan Krishnan', 3, 6, 1500),
  (12, 'Dr. Anand Krishnan', 4, 25, 1200),
  (13, 'Dr. Lakshmi Shah', 5, 15, 1100),
  (14, 'Dr. Divya Kumar', 6, 13, 800),
  (15, 'Dr. Divya Bose', 7, 21, 500),
  (16, 'Dr. Anand Kumar', 8, 7, 1600),
  (17, 'Dr. Meena Raman', 1, 23, 500),
  (18, 'Dr. Karthik Reddy', 2, 23, 1000),
  (19, 'Dr. Revathi Bose', 3, 16, 1000),
  (20, 'Dr. Karthik Rao', 4, 26, 1200);

SELECT * FROM DOCTORS;

TRUNCATE TABLE PATIENTS;
SELECT * FROM PATIENTS;

Create Table Patients (
Patient_ID int Primary key,
Patient_Name varchar(100) NOT NULL,
Age int NOT NULL,
Gender Varchar(60) NOT NULL,
City varchar (50) NOT NULL,
Registration_Date DATE NOT NULL
);

Insert into Patients (Patient_ID,Patient_Name,Age,Gender,City,Registration_Date)
Values (1, 'Arjun Kumar', 36, 'Female', 'Salem', '2024-05-22'),
  (2, 'Arjun Krishnan', 70, 'Female', 'Hyderabad', '2025-03-08'),
  (3, 'Vivaan Kumar', 12, 'Female', 'Salem', '2025-06-01'),
  (4, 'Sneha Kumar', 72, 'Female', 'Bengaluru', '2025-03-05'),
  (5, 'Nila Das', 76, 'Male', 'Chennai', '2026-02-16'),
  (6, 'Rohan Pillai', 55, 'Male', 'Trichy', '2024-06-08'),
  (7, 'Kavin Gupta', 44, 'Female', 'Coimbatore', '2025-01-24'),
  (8, 'Arjun Patel', 45, 'Male', 'Chennai', '2026-01-17'),
  (9, 'Sanjay Menon', 16, 'Male', 'Coimbatore', '2025-07-19'),
  (10, 'Diya Joseph', 81, 'Male', 'Hyderabad', '2024-07-15'),
  (11, 'Aditya Kumar', 85, 'Female', 'Trichy', '2024-03-22'),
  (12, 'Nila Joseph', 13, 'Male', 'Trichy', '2025-04-09'),
  (13, 'Meera Reddy', 48, 'Male', 'Salem', '2025-11-17'),
  (14, 'Ananya Pillai', 88, 'Female', 'Hyderabad', '2025-10-12'),
  (15, 'Rohan Menon', 32, 'Female', 'Erode', '2025-01-23'),
  (16, 'Ananya Balan', 82, 'Female', 'Tirunelveli', '2026-05-13'),
  (17, 'Vivaan Iyer', 5, 'Male', 'Vellore', '2024-10-01'),
  (18, 'Aditya Iyer', 73, 'Male', 'Salem', '2025-11-02'),
  (19, 'Rahul Rao', 83, 'Male', 'Madurai', '2024-09-28'),
  (20, 'Ishaan Iyer', 72, 'Male', 'Hyderabad', '2025-03-14'),
  (21, 'Vikram Rao', 47, 'Female', 'Madurai', '2025-06-05'),
  (22, 'Rahul Sharma', 7, 'Female', 'Madurai', '2025-10-04'),
  (23, 'Rohan Gupta', 88, 'Male', 'Hyderabad', '2024-03-06'),
  (24, 'Priya Rao', 77, 'Male', 'Bengaluru', '2024-09-14'),
  (25, 'Harini Joseph', 2, 'Female', 'Bengaluru', '2026-02-07'),
  (26, 'Ananya Gupta', 83, 'Male', 'Coimbatore', '2024-10-27'),
  (27, 'Aadhya Reddy', 59, 'Female', 'Trichy', '2025-05-27'),
  (28, 'Rohan Menon', 14, 'Male', 'Bengaluru', '2025-09-15'),
  (29, 'Kavin Reddy', 48, 'Female', 'Bengaluru', '2026-03-08'),
  (30, 'Divya Balan', 1, 'Male', 'Erode', '2024-01-20'),
  (31, 'Arjun Balan', 47, 'Male', 'Salem', '2024-02-29'),
  (32, 'Nila Balan', 73, 'Female', 'Coimbatore', '2026-01-19'),
  (33, 'Rahul Joseph', 9, 'Female', 'Madurai', '2025-11-06'),
  (34, 'Rahul Menon', 22, 'Male', 'Bengaluru', '2026-06-12'),
  (35, 'Sneha Rao', 28, 'Female', 'Trichy', '2025-02-12'),
  (36, 'Meera Das', 67, 'Male', 'Coimbatore', '2024-09-10'),
  (37, 'Nila Sharma', 44, 'Female', 'Hyderabad', '2025-07-21'),
  (38, 'Nila Singh', 29, 'Female', 'Coimbatore', '2025-12-25'),
  (39, 'Vivaan Iyer', 9, 'Female', 'Tirunelveli', '2024-03-13'),
  (40, 'Divya Iyer', 36, 'Male', 'Salem', '2025-07-06'),
  (41, 'Ishaan Pillai', 74, 'Male', 'Salem', '2026-03-14'),
  (42, 'Rahul Gupta', 53, 'Female', 'Coimbatore', '2024-04-09'),
  (43, 'Aadhya Patel', 55, 'Male', 'Erode', '2026-06-03'),
  (44, 'Vivaan Krishnan', 84, 'Female', 'Chennai', '2025-02-16'),
  (45, 'Keerthana Gupta', 14, 'Female', 'Salem', '2024-07-13'),
  (46, 'Harini Das', 18, 'Male', 'Madurai', '2024-10-12'),
  (47, 'Sanjay Iyer', 10, 'Male', 'Bengaluru', '2024-04-10'),
  (48, 'Vivaan Krishnan', 70, 'Female', 'Coimbatore', '2026-08-06'),
  (49, 'Nila Reddy', 53, 'Male', 'Erode', '2024-08-06'),
  (50, 'Priya Balan', 8, 'Female', 'Vellore', '2024-01-03'),
  (51, 'Priya Nair', 59, 'Male', 'Vellore', '2025-12-14'),
  (52, 'Harini Krishnan', 63, 'Female', 'Salem', '2024-10-30'),
  (53, 'Kavin Kumar', 75, 'Female', 'Tirunelveli', '2024-02-28'),
  (54, 'Vivaan Singh', 62, 'Female', 'Chennai', '2025-06-04'),
  (55, 'Aditya Joseph', 24, 'Female', 'Hyderabad', '2024-03-10'),
  (56, 'Nila Rao', 16, 'Female', 'Hyderabad', '2025-08-31'),
  (57, 'Vivaan Singh', 11, 'Male', 'Hyderabad', '2025-08-01'),
  (58, 'Divya Patel', 34, 'Female', 'Tirunelveli', '2024-09-01'),
  (59, 'Ananya Rao', 17, 'Male', 'Erode', '2024-11-19'),
  (60, 'Aditya Kumar', 59, 'Female', 'Coimbatore', '2025-07-04'),
  (61, 'Kavin Menon', 34, 'Female', 'Tirunelveli', '2026-06-21'),
  (62, 'Aditya Balan', 32, 'Male', 'Trichy', '2024-06-10'),
  (63, 'Sanjay Joseph', 70, 'Male', 'Hyderabad', '2026-04-06'),
  (64, 'Divya Kumar', 86, 'Male', 'Coimbatore', '2026-06-18'),
  (65, 'Ishaan Nair', 15, 'Female', 'Bengaluru', '2024-06-08'),
  (66, 'Ananya Nair', 78, 'Female', 'Tirunelveli', '2024-07-27'),
  (67, 'Ananya Menon', 63, 'Male', 'Chennai', '2024-04-04'),
  (68, 'Aadhya Joseph', 36, 'Female', 'Chennai', '2024-12-07'),
  (69, 'Ishaan Krishnan', 34, 'Female', 'Erode', '2025-07-18'),
  (70, 'Aadhya Menon', 2, 'Female', 'Coimbatore', '2026-06-23'),
  (71, 'Ishaan Menon', 5, 'Male', 'Hyderabad', '2025-07-19'),
  (72, 'Ishaan Rao', 17, 'Female', 'Trichy', '2025-01-08'),
  (73, 'Vivaan Balan', 46, 'Female', 'Salem', '2025-11-13'),
  (74, 'Arjun Patel', 72, 'Male', 'Hyderabad', '2026-02-06'),
  (75, 'Ishaan Balan', 31, 'Female', 'Madurai', '2026-06-21'),
  (76, 'Aadhya Kumar', 23, 'Male', 'Vellore', '2026-04-01'),
  (77, 'Nila Nair', 21, 'Female', 'Vellore', '2026-06-12'),
  (78, 'Vivaan Joseph', 61, 'Female', 'Salem', '2026-04-16'),
  (79, 'Sanjay Patel', 40, 'Female', 'Salem', '2024-01-25'),
  (80, 'Kavin Rao', 43, 'Male', 'Coimbatore', '2026-03-02'),
  (81, 'Ananya Patel', 83, 'Male', 'Bengaluru', '2024-12-05'),
  (82, 'Aarav Sharma', 34, 'Female', 'Hyderabad', '2024-09-28'),
  (83, 'Vivaan Sharma', 77, 'Male', 'Tirunelveli', '2026-01-16'),
  (84, 'Keerthana Rao', 78, 'Female', 'Vellore', '2026-07-10'),
  (85, 'Vikram Iyer', 33, 'Female', 'Vellore', '2024-01-02'),
  (86, 'Divya Balan', 69, 'Female', 'Tirunelveli', '2025-03-17'),
  (87, 'Aditya Krishnan', 43, 'Male', 'Coimbatore', '2026-01-07'),
  (88, 'Diya Menon', 40, 'Male', 'Tirunelveli', '2025-02-16'),
  (89, 'Diya Menon', 17, 'Female', 'Vellore', '2025-11-11'),
  (90, 'Priya Krishnan', 23, 'Male', 'Vellore', '2025-07-15'),
  (91, 'Aarav Nair', 37, 'Female', 'Vellore', '2026-03-15'),
  (92, 'Vikram Singh', 84, 'Male', 'Erode', '2025-03-28'),
  (93, 'Sanjay Krishnan', 28, 'Male', 'Madurai', '2025-11-05'),
  (94, 'Aditya Nair', 66, 'Male', 'Coimbatore', '2026-04-18'),
  (95, 'Nila Krishnan', 40, 'Female', 'Salem', '2024-05-30'),
  (96, 'Aarav Kumar', 32, 'Male', 'Hyderabad', '2026-05-20'),
  (97, 'Aditya Das', 54, 'Female', 'Vellore', '2025-05-21'),
  (98, 'Priya Iyer', 19, 'Female', 'Coimbatore', '2026-03-08'),
  (99, 'Aadhya Iyer', 23, 'Male', 'Chennai', '2025-07-24'),
  (100, 'Nila Balan', 16, 'Male', 'Madurai', '2026-03-31'),
   (101, 'Sanjay Krishnan', 68, 'Male', 'Erode', '2025-09-19'),
  (102, 'Divya Rao', 71, 'Male', 'Madurai', '2026-01-31'),
  (103, 'Rahul Das', 34, 'Female', 'Trichy', '2026-02-23'),
  (104, 'Divya Das', 81, 'Female', 'Trichy', '2025-03-26'),
  (105, 'Aditya Pillai', 37, 'Female', 'Trichy', '2024-12-09'),
  (106, 'Keerthana Balan', 70, 'Female', 'Madurai', '2024-06-03'),
  (107, 'Nila Rao', 89, 'Female', 'Salem', '2024-03-06'),
  (108, 'Aadhya Rao', 43, 'Male', 'Vellore', '2024-03-04'),
  (109, 'Kavin Joseph', 54, 'Male', 'Hyderabad', '2025-12-13'),
  (110, 'Aarav Joseph', 74, 'Male', 'Erode', '2024-01-07'),
  (111, 'Meera Nair', 50, 'Male', 'Bengaluru', '2026-02-04'),
  (112, 'Harini Gupta', 78, 'Female', 'Erode', '2024-08-12'),
  (113, 'Ananya Rao', 63, 'Female', 'Vellore', '2024-12-10'),
  (114, 'Priya Pillai', 22, 'Male', 'Madurai', '2025-09-29'),
  (115, 'Harini Kumar', 51, 'Female', 'Coimbatore', '2025-10-20'),
  (116, 'Aadhya Reddy', 60, 'Female', 'Chennai', '2024-09-23'),
  (117, 'Priya Patel', 28, 'Male', 'Tirunelveli', '2024-12-11'),
  (118, 'Priya Nair', 54, 'Male', 'Coimbatore', '2025-04-26'),
  (119, 'Aarav Pillai', 70, 'Female', 'Tirunelveli', '2024-08-17'),
  (120, 'Aditya Gupta', 84, 'Female', 'Chennai', '2024-09-10'),
  (121, 'Kavin Joseph', 3, 'Female', 'Salem', '2024-05-09'),
  (122, 'Rahul Krishnan', 15, 'Female', 'Erode', '2025-12-17'),
  (123, 'Ananya Gupta', 48, 'Female', 'Hyderabad', '2025-09-13'),
  (124, 'Arjun Gupta', 21, 'Male', 'Coimbatore', '2025-08-15'),
  (125, 'Aarav Balan', 40, 'Male', 'Vellore', '2026-01-02'),
  (126, 'Kavin Sharma', 76, 'Female', 'Coimbatore', '2025-12-14'),
  (127, 'Diya Joseph', 88, 'Female', 'Hyderabad', '2026-03-12'),
  (128, 'Vivaan Patel', 69, 'Male', 'Tirunelveli', '2024-03-11'),
  (129, 'Divya Krishnan', 44, 'Female', 'Vellore', '2026-04-22'),
  (130, 'Rahul Sharma', 56, 'Male', 'Erode', '2025-12-25'),
  (131, 'Ishaan Rao', 23, 'Male', 'Hyderabad', '2026-04-07'),
  (132, 'Harini Gupta', 62, 'Male', 'Vellore', '2026-04-25'),
  (133, 'Vikram Nair', 42, 'Female', 'Coimbatore', '2024-10-12'),
  (134, 'Sanjay Iyer', 60, 'Male', 'Tirunelveli', '2024-01-30'),
  (135, 'Rahul Joseph', 42, 'Female', 'Erode', '2024-08-05'),
  (136, 'Meera Gupta', 34, 'Male', 'Trichy', '2026-06-20'),
  (137, 'Sneha Pillai', 36, 'Female', 'Bengaluru', '2024-07-14'),
  (138, 'Aditya Iyer', 53, 'Male', 'Bengaluru', '2026-02-15'),
  (139, 'Nila Pillai', 61, 'Male', 'Erode', '2026-03-22'),
  (140, 'Aarav Sharma', 38, 'Female', 'Vellore', '2025-12-09'),
  (141, 'Nila Nair', 85, 'Male', 'Erode', '2025-07-20'),
  (142, 'Divya Patel', 55, 'Male', 'Tirunelveli', '2025-12-20'),
  (143, 'Sanjay Nair', 40, 'Male', 'Salem', '2024-05-03'),
  (144, 'Kavin Patel', 16, 'Female', 'Salem', '2024-08-09'),
  (145, 'Rahul Nair', 76, 'Male', 'Coimbatore', '2026-05-02'),
  (146, 'Kavin Nair', 30, 'Male', 'Madurai', '2024-11-05'),
  (147, 'Aarav Pillai', 69, 'Female', 'Trichy', '2024-02-16'),
  (148, 'Vivaan Menon', 38, 'Female', 'Erode', '2024-04-15'),
  (149, 'Aarav Singh', 37, 'Male', 'Erode', '2025-03-27'),
  (150, 'Keerthana Reddy', 7, 'Male', 'Erode', '2024-04-26'),
  (151, 'Aditya Rao', 63, 'Female', 'Hyderabad', '2025-10-06'),
  (152, 'Vivaan Reddy', 20, 'Male', 'Coimbatore', '2024-09-11'),
  (153, 'Arjun Menon', 54, 'Female', 'Bengaluru', '2025-01-24'),
  (154, 'Sanjay Balan', 57, 'Male', 'Hyderabad', '2025-03-15'),
  (155, 'Diya Singh', 80, 'Female', 'Hyderabad', '2026-01-27'),
  (156, 'Arjun Gupta', 27, 'Female', 'Trichy', '2025-11-07'),
  (157, 'Aditya Reddy', 31, 'Female', 'Bengaluru', '2024-03-17'),
  (158, 'Rohan Kumar', 53, 'Male', 'Hyderabad', '2025-04-26'),
  (159, 'Diya Kumar', 30, 'Male', 'Trichy', '2025-12-20'),
  (160, 'Sanjay Sharma', 88, 'Female', 'Trichy', '2026-03-17'),
  (161, 'Vikram Krishnan', 26, 'Male', 'Coimbatore', '2025-07-11'),
  (162, 'Nila Krishnan', 20, 'Male', 'Madurai', '2024-03-14'),
  (163, 'Vivaan Reddy', 40, 'Male', 'Erode', '2024-05-07'),
  (164, 'Sanjay Pillai', 39, 'Male', 'Trichy', '2025-05-27'),
  (165, 'Harini Das', 57, 'Female', 'Hyderabad', '2024-02-10'),
  (166, 'Aadhya Pillai', 42, 'Male', 'Chennai', '2024-04-03'),
  (167, 'Nila Krishnan', 74, 'Female', 'Trichy', '2025-08-13'),
  (168, 'Vivaan Gupta', 23, 'Male', 'Bengaluru', '2025-10-29'),
  (169, 'Sanjay Balan', 36, 'Female', 'Hyderabad', '2025-03-22'),
  (170, 'Rahul Sharma', 61, 'Male', 'Vellore', '2024-12-07'),
  (171, 'Keerthana Krishnan', 14, 'Female', 'Tirunelveli', '2025-02-25'),
  (172, 'Rahul Nair', 85, 'Male', 'Bengaluru', '2024-02-07'),
  (173, 'Sanjay Sharma', 41, 'Male', 'Tirunelveli', '2024-04-28'),
  (174, 'Priya Joseph', 66, 'Female', 'Bengaluru', '2025-04-18'),
  (175, 'Aadhya Kumar', 25, 'Male', 'Hyderabad', '2026-02-13'),
  (176, 'Rahul Krishnan', 57, 'Female', 'Salem', '2024-09-30'),
  (177, 'Harini Reddy', 37, 'Male', 'Erode', '2024-05-04'),
  (178, 'Aarav Krishnan', 78, 'Female', 'Madurai', '2024-11-14'),
  (179, 'Harini Kumar', 71, 'Male', 'Coimbatore', '2024-08-18'),
  (180, 'Arjun Das', 16, 'Female', 'Erode', '2026-01-03'),
  (181, 'Diya Menon', 35, 'Male', 'Erode', '2025-04-28'),
  (182, 'Nila Das', 71, 'Female', 'Vellore', '2024-07-14'),
  (183, 'Sneha Menon', 18, 'Female', 'Trichy', '2026-03-02'),
  (184, 'Aadhya Patel', 65, 'Male', 'Chennai', '2024-10-16'),
  (185, 'Diya Joseph', 76, 'Male', 'Madurai', '2025-04-02'),
  (186, 'Harini Das', 45, 'Male', 'Bengaluru', '2026-02-20'),
  (187, 'Harini Rao', 59, 'Male', 'Salem', '2025-12-15'),
  (188, 'Nila Singh', 50, 'Female', 'Vellore', '2024-02-14'),
  (189, 'Keerthana Pillai', 61, 'Male', 'Vellore', '2025-11-10'),
  (190, 'Ishaan Das', 5, 'Female', 'Bengaluru', '2025-08-27'),
  (191, 'Keerthana Joseph', 13, 'Male', 'Coimbatore', '2025-06-22'),
  (192, 'Sanjay Kumar', 19, 'Male', 'Madurai', '2024-03-17'),
  (193, 'Rahul Gupta', 34, 'Male', 'Hyderabad', '2025-12-10'),
  (194, 'Priya Krishnan', 11, 'Male', 'Bengaluru', '2025-01-24'),
  (195, 'Keerthana Krishnan', 63, 'Female', 'Hyderabad', '2024-03-11'),
  (196, 'Nila Krishnan', 88, 'Male', 'Salem', '2026-02-03'),
  (197, 'Aditya Rao', 13, 'Female', 'Erode', '2024-06-19'),
  (198, 'Diya Balan', 4, 'Female', 'Tirunelveli', '2026-03-26'),
  (199, 'Vivaan Nair', 46, 'Male', 'Vellore', '2024-05-29'),
  (200, 'Nila Menon', 53, 'Female', 'Madurai', '2024-06-28'),
  (201, 'Aditya Singh', 49, 'Female', 'Erode', '2026-07-23'),
  (202, 'Vikram Reddy', 30, 'Male', 'Trichy', '2025-04-15'),
  (203, 'Ananya Krishnan', 2, 'Male', 'Trichy', '2025-11-24'),
  (204, 'Harini Reddy', 10, 'Male', 'Tirunelveli', '2025-08-24'),
  (205, 'Diya Krishnan', 55, 'Male', 'Erode', '2026-05-15'),
  (206, 'Diya Iyer', 50, 'Male', 'Coimbatore', '2024-08-30'),
  (207, 'Priya Singh', 46, 'Male', 'Trichy', '2024-01-23'),
  (208, 'Priya Nair', 2, 'Female', 'Hyderabad', '2026-02-02'),
  (209, 'Rahul Joseph', 37, 'Female', 'Hyderabad', '2026-04-01'),
  (210, 'Meera Iyer', 82, 'Female', 'Hyderabad', '2024-09-13'),
  (211, 'Ishaan Krishnan', 13, 'Female', 'Trichy', '2026-03-18'),
  (212, 'Sanjay Kumar', 75, 'Male', 'Madurai', '2024-04-02'),
  (213, 'Diya Patel', 54, 'Female', 'Salem', '2024-05-15'),
  (214, 'Harini Balan', 47, 'Male', 'Madurai', '2024-09-20'),
  (215, 'Rahul Gupta', 38, 'Male', 'Coimbatore', '2025-04-24'),
  (216, 'Aditya Reddy', 29, 'Male', 'Bengaluru', '2025-01-09'),
  (217, 'Aditya Gupta', 51, 'Female', 'Trichy', '2025-07-03'),
  (218, 'Arjun Das', 48, 'Male', 'Hyderabad', '2025-01-25'),
  (219, 'Meera Sharma', 87, 'Female', 'Erode', '2024-01-26'),
  (220, 'Sneha Balan', 72, 'Male', 'Hyderabad', '2024-08-14'),
  (221, 'Aditya Krishnan', 60, 'Male', 'Vellore', '2024-04-29'),
  (222, 'Ishaan Kumar', 5, 'Male', 'Erode', '2024-04-28'),
  (223, 'Arjun Iyer', 69, 'Female', 'Vellore', '2025-04-09'),
  (224, 'Meera Krishnan', 70, 'Male', 'Hyderabad', '2026-01-30'),
  (225, 'Ishaan Balan', 54, 'Female', 'Erode', '2025-09-22'),
  (226, 'Aadhya Nair', 5, 'Male', 'Salem', '2025-03-30'),
  (227, 'Sanjay Iyer', 47, 'Female', 'Tirunelveli', '2025-07-11'),
  (228, 'Meera Kumar', 51, 'Male', 'Salem', '2024-05-05'),
  (229, 'Sanjay Sharma', 85, 'Female', 'Hyderabad', '2024-01-22'),
  (230, 'Vivaan Gupta', 43, 'Female', 'Madurai', '2026-03-16'),
  (231, 'Vikram Iyer', 9, 'Female', 'Hyderabad', '2024-08-09'),
  (232, 'Nila Patel', 19, 'Female', 'Trichy', '2026-05-29'),
  (233, 'Ishaan Reddy', 70, 'Male', 'Madurai', '2024-04-22'),
  (234, 'Aarav Reddy', 2, 'Male', 'Salem', '2025-08-25'),
  (235, 'Keerthana Kumar', 23, 'Male', 'Chennai', '2024-05-09'),
  (236, 'Aadhya Menon', 15, 'Female', 'Erode', '2025-04-04'),
  (237, 'Meera Menon', 76, 'Female', 'Erode', '2025-05-30'),
  (238, 'Nila Singh', 6, 'Male', 'Erode', '2025-10-20'),
  (239, 'Aarav Kumar', 62, 'Male', 'Vellore', '2025-12-03'),
  (240, 'Arjun Das', 57, 'Female', 'Coimbatore', '2024-11-25'),
  (241, 'Sneha Reddy', 9, 'Female', 'Trichy', '2025-10-01'),
  (242, 'Vikram Menon', 42, 'Male', 'Hyderabad', '2025-06-27'),
  (243, 'Diya Das', 65, 'Male', 'Coimbatore', '2026-03-23'),
  (244, 'Arjun Joseph', 84, 'Female', 'Vellore', '2025-04-07'),
  (245, 'Nila Rao', 44, 'Male', 'Vellore', '2025-03-01'),
  (246, 'Arjun Patel', 55, 'Male', 'Trichy', '2025-01-18'),
  (247, 'Ishaan Krishnan', 61, 'Female', 'Coimbatore', '2026-05-01'),
  (248, 'Aditya Sharma', 56, 'Female', 'Tirunelveli', '2026-04-11'),
  (249, 'Ishaan Menon', 8, 'Male', 'Coimbatore', '2025-02-24'),
  (250, 'Meera Joseph', 86, 'Male', 'Chennai', '2024-10-21');

SELECT * FROM APPOINTMENTS;

CREATE TABLE Appointments (
    Appointment_ID INT PRIMARY KEY,
    Patient_ID INT NOT NULL,
    Doctor_ID INT NOT NULL,
    Appointment_Date DATE NOT NULL,
    Status VARCHAR(20) NOT NULL,
    Waiting_Time_Minutes INT NULL,
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
    FOREIGN KEY (Doctor_ID) REFERENCES Doctors(Doctor_ID)
);

TRUNCATE TABLE APPOINTMENTS;

Insert into Appointments (Appointment_id,Patient_id,Doctor_id,Appointment_date,Status,Waiting_time_minutes)
Values  (1, 30, 12, '2026-03-17', 'Completed', 41),
  (2, 174, 19, '2026-05-14', 'Scheduled', NULL),
  (3, 171, 10, '2025-02-16', 'Completed', 55),
  (4, 154, 2, '2025-01-08', 'Completed', 43),
  (5, 243, 7, '2025-05-21', 'Completed', 42),
  (6, 84, 4, '2025-01-08', 'Cancelled', NULL),
  (7, 192, 14, '2025-06-29', 'Completed', 53),
  (8, 137, 8, '2026-05-28', 'Scheduled', NULL),
  (9, 214, 12, '2025-03-15', 'Cancelled', NULL),
  (10, 221, 2, '2026-03-23', 'Completed', 63),
  (11, 236, 3, '2025-11-17', 'Scheduled', NULL),
  (12, 110, 19, '2026-02-19', 'No-show', 86),
  (13, 107, 10, '2025-04-28', 'Cancelled', NULL),
  (14, 6, 11, '2025-06-25', 'Scheduled', NULL),
  (15, 118, 12, '2025-04-01', 'Cancelled', NULL),
  (16, 217, 4, '2025-09-07', 'Cancelled', NULL),
  (17, 151, 13, '2026-06-21', 'Completed', 55),
  (18, 223, 10, '2025-12-14', 'Completed', 47),
  (19, 200, 6, '2025-03-20', 'Scheduled', NULL),
  (20, 163, 4, '2026-06-28', 'Scheduled', NULL),
  (21, 50, 12, '2025-12-26', 'No-show', 87),
  (22, 209, 5, '2025-08-30', 'Completed', 23),
  (23, 66, 7, '2025-06-27', 'Scheduled', NULL),
  (24, 40, 3, '2025-07-01', 'No-show', 68),
  (25, 119, 19, '2026-08-17', 'Cancelled', NULL),
  (26, 175, 19, '2026-10-21', 'No-show', 84),
  (27, 83, 11, '2025-06-04', 'Cancelled', NULL),
  (28, 18, 16, '2026-03-29', 'No-show', 43),
  (29, 204, 9, '2026-08-29', 'Completed', 50),
  (30, 130, 3, '2025-11-14', 'Cancelled', NULL),
  (31, 116, 2, '2025-02-28', 'Completed', 41),
  (32, 20, 3, '2026-09-22', 'Scheduled', NULL),
  (33, 130, 13, '2026-04-19', 'Scheduled', NULL),
  (34, 142, 2, '2026-04-06', 'Scheduled', NULL),
  (35, 167, 7, '2025-11-26', 'Scheduled', NULL),
  (36, 122, 17, '2025-06-04', 'Completed', 62),
  (37, 27, 11, '2025-03-28', 'Scheduled', NULL),
  (38, 166, 6, '2025-02-10', 'Completed', 95),
  (39, 113, 15, '2026-06-21', 'Scheduled', NULL),
  (40, 157, 6, '2026-01-08', 'Completed', 41),
  (41, 100, 14, '2025-12-13', 'No-show', 81),
  (42, 14, 11, '2025-03-09', 'Completed', 17),
  (43, 143, 13, '2025-10-18', 'Completed', 89),
  (44, 247, 20, '2025-06-03', 'Completed', 15),
  (45, 150, 5, '2025-12-25', 'Completed', 88),
  (46, 179, 13, '2025-05-13', 'Scheduled', NULL),
  (47, 182, 3, '2025-11-14', 'Scheduled', NULL),
  (48, 97, 11, '2025-05-11', 'No-show', 94),
  (49, 213, 17, '2025-04-06', 'No-show', 90),
  (50, 109, 17, '2026-01-06', 'Completed', 51),
  (51, 80, 6, '2025-08-08', 'Completed', 67),
  (52, 50, 8, '2025-05-21', 'Completed', 14),
  (53, 76, 4, '2026-06-04', 'Scheduled', NULL),
  (54, 214, 17, '2025-02-08', 'No-show', 48),
  (55, 225, 20, '2025-05-15', 'Scheduled', NULL),
  (56, 97, 5, '2025-06-16', 'Completed', 93),
  (57, 198, 20, '2025-06-19', 'No-show', 61),
  (58, 12, 14, '2026-01-09', 'No-show', 35),
  (59, 249, 15, '2026-09-18', 'Completed', 62),
  (60, 60, 18, '2025-09-02', 'Completed', 65),
  (61, 232, 7, '2026-01-12', 'No-show', 78),
  (62, 113, 15, '2025-10-16', 'Cancelled', NULL),
  (63, 129, 17, '2026-03-05', 'Completed', 30),
  (64, 206, 20, '2025-05-22', 'Completed', 11),
  (65, 165, 16, '2026-01-16', 'Scheduled', NULL),
  (66, 240, 4, '2026-06-13', 'Completed', 41),
  (67, 22, 6, '2025-10-07', 'Cancelled', NULL),
  (68, 232, 17, '2025-05-31', 'Cancelled', NULL),
  (69, 24, 8, '2026-04-07', 'Completed', 8),
  (70, 107, 2, '2026-02-10', 'Scheduled', NULL),
  (71, 96, 8, '2026-01-31', 'Completed', 52),
  (72, 58, 1, '2025-11-23', 'Completed', 88),
  (73, 86, 5, '2025-05-21', 'Completed', 41),
  (74, 235, 16, '2025-05-23', 'No-show', 65),
  (75, 115, 20, '2025-01-06', 'Completed', 7),
  (76, 66, 7, '2025-06-03', 'Scheduled', NULL),
  (77, 241, 20, '2026-06-25', 'Cancelled', NULL),
  (78, 29, 10, '2025-09-01', 'Completed', 20),
  (79, 13, 8, '2026-03-06', 'No-show', 84),
  (80, 118, 3, '2025-04-24', 'Cancelled', NULL),
  (81, 153, 18, '2025-01-17', 'No-show', 70),
  (82, 148, 8, '2025-05-28', 'Completed', 59),
  (83, 1, 20, '2025-12-28', 'Completed', 78),
  (84, 107, 6, '2025-03-29', 'Scheduled', NULL),
  (85, 250, 12, '2025-03-11', 'Scheduled', NULL),
  (86, 140, 17, '2026-06-04', 'Scheduled', NULL),
  (87, 6, 13, '2026-04-27', 'Completed', 86),
  (88, 100, 12, '2025-09-17', 'No-show', 7),
  (89, 92, 3, '2025-12-20', 'Completed', 89),
  (90, 161, 4, '2026-08-19', 'No-show', 47),
  (91, 35, 2, '2025-12-27', 'Scheduled', NULL),
  (92, 87, 6, '2026-04-21', 'No-show', 66),
  (93, 162, 6, '2025-05-19', 'Completed', 63),
  (94, 10, 10, '2025-07-26', 'Completed', 30),
  (95, 227, 2, '2025-11-20', 'Completed', 70),
  (96, 102, 18, '2026-04-30', 'Completed', 9),
  (97, 193, 7, '2025-10-20', 'Completed', 11),
  (98, 222, 11, '2025-10-07', 'Completed', 52),
  (99, 112, 13, '2026-03-27', 'Cancelled', NULL),
  (100, 87, 6, '2026-05-24', 'No-show', 68),
  (101, 95, 17, '2025-10-01', 'Completed', 59),
  (102, 21, 14, '2026-09-09', 'Completed', 74),
  (103, 76, 11, '2025-04-16', 'Completed', 46),
  (104, 170, 10, '2025-11-10', 'Cancelled', NULL),
  (105, 155, 14, '2025-06-20', 'No-show', 61),
  (106, 90, 15, '2025-02-13', 'No-show', 50),
  (107, 158, 14, '2025-10-09', 'No-show', 12),
  (108, 20, 13, '2026-01-08', 'Scheduled', NULL),
  (109, 206, 6, '2025-02-01', 'Completed', 82),
  (110, 174, 15, '2025-02-05', 'Completed', 13),
  (111, 61, 12, '2026-01-06', 'Cancelled', NULL),
  (112, 244, 19, '2025-02-03', 'Scheduled', NULL),
  (113, 40, 15, '2026-01-15', 'Completed', 61),
  (114, 196, 3, '2026-08-11', 'Completed', 72),
  (115, 94, 13, '2025-11-18', 'No-show', 40),
  (116, 64, 4, '2025-01-27', 'No-show', 28),
  (117, 128, 17, '2026-02-01', 'Scheduled', NULL),
  (118, 31, 9, '2025-09-24', 'No-show', 62),
  (119, 55, 20, '2025-10-20', 'No-show', 67),
  (120, 52, 4, '2025-05-19', 'Completed', 62),
  (121, 45, 15, '2025-03-31', 'No-show', 45),
  (122, 171, 12, '2025-03-08', 'Scheduled', NULL),
  (123, 139, 10, '2025-11-04', 'Completed', 95),
  (124, 238, 6, '2026-01-06', 'Scheduled', NULL),
  (125, 58, 4, '2025-07-25', 'Completed', 35),
  (126, 203, 16, '2025-01-27', 'Completed', 75),
  (127, 147, 12, '2026-04-24', 'Scheduled', NULL),
  (128, 34, 20, '2025-03-30', 'Completed', 44),
  (129, 102, 16, '2026-06-23', 'Cancelled', NULL),
  (130, 197, 14, '2026-08-12', 'Completed', 21),
  (131, 249, 11, '2026-10-20', 'Completed', 62),
  (132, 120, 17, '2025-12-19', 'Completed', 75),
  (133, 164, 19, '2025-07-06', 'Completed', 60),
  (134, 129, 2, '2025-05-08', 'Scheduled', NULL),
  (135, 40, 10, '2025-06-18', 'Completed', 46),
  (136, 240, 8, '2025-12-21', 'Scheduled', NULL),
  (137, 230, 10, '2025-03-22', 'Completed', 30),
  (138, 163, 18, '2025-10-09', 'Completed', 85),
  (139, 78, 20, '2026-07-01', 'Completed', 69),
  (140, 165, 6, '2026-08-30', 'Scheduled', NULL),
  (141, 40, 6, '2026-10-02', 'No-show', 82),
  (142, 87, 19, '2025-02-12', 'Completed', 15),
  (143, 12, 19, '2025-09-29', 'No-show', 31),
  (144, 197, 19, '2026-03-03', 'Scheduled', NULL),
  (145, 164, 1, '2026-05-25', 'No-show', 74),
  (146, 75, 10, '2026-05-10', 'Completed', 92),
  (147, 104, 10, '2026-04-10', 'Completed', 93),
  (148, 16, 6, '2026-03-27', 'Cancelled', NULL),
  (149, 124, 15, '2025-07-28', 'Completed', 82),
  (150, 37, 11, '2025-11-23', 'No-show', 49),
  (151, 250, 13, '2025-05-14', 'Completed', 70),
  (152, 144, 4, '2025-11-23', 'Completed', 64),
  (153, 32, 9, '2026-04-06', 'Completed', 23),
  (154, 25, 2, '2025-10-25', 'Cancelled', NULL),
  (155, 222, 20, '2026-03-05', 'Completed', 25),
  (156, 209, 11, '2026-08-15', 'No-show', 45),
  (157, 49, 6, '2026-05-26', 'Scheduled', NULL),
  (158, 120, 16, '2025-11-12', 'Cancelled', NULL),
  (159, 6, 3, '2026-02-07', 'Scheduled', NULL),
  (160, 118, 8, '2025-08-09', 'Scheduled', NULL),
  (161, 91, 2, '2025-02-21', 'Completed', 68),
  (162, 153, 16, '2025-10-20', 'Scheduled', NULL),
  (163, 3, 4, '2026-03-18', 'Completed', 38),
  (164, 187, 12, '2026-02-17', 'Completed', 10),
  (165, 103, 2, '2026-08-07', 'Scheduled', NULL),
  (166, 50, 12, '2026-07-21', 'Completed', 14),
  (167, 99, 17, '2026-04-07', 'Scheduled', NULL),
  (168, 72, 20, '2026-09-18', 'Completed', 21),
  (169, 250, 4, '2026-02-08', 'Completed', 48),
  (170, 143, 12, '2025-05-28', 'Completed', 82),
  (171, 131, 13, '2026-05-28', 'Completed', 10),
  (172, 10, 5, '2025-12-08', 'Cancelled', NULL),
  (173, 133, 15, '2025-06-02', 'Scheduled', NULL),
  (174, 229, 17, '2025-05-24', 'Completed', 83),
  (175, 82, 6, '2026-02-07', 'Scheduled', NULL),
  (176, 190, 10, '2026-08-31', 'Completed', 69),
  (177, 213, 17, '2026-06-30', 'Cancelled', NULL),
  (178, 182, 19, '2025-11-03', 'Cancelled', NULL),
  (179, 209, 1, '2026-01-13', 'Completed', 91),
  (180, 29, 14, '2026-08-21', 'Completed', 93),
  (181, 162, 1, '2026-09-04', 'Cancelled', NULL),
  (182, 68, 19, '2026-08-15', 'Completed', 11),
  (183, 150, 16, '2025-06-24', 'Scheduled', NULL),
  (184, 162, 20, '2026-01-25', 'Completed', 92),
  (185, 63, 2, '2026-08-10', 'No-show', 19),
  (186, 49, 1, '2026-03-28', 'Completed', 58),
  (187, 39, 14, '2025-07-28', 'Cancelled', NULL),
  (188, 129, 20, '2026-04-28', 'No-show', 12),
  (189, 181, 5, '2026-06-16', 'Completed', 76),
  (190, 84, 16, '2026-06-23', 'Cancelled', NULL),
  (191, 81, 6, '2026-04-16', 'Scheduled', NULL),
  (192, 88, 18, '2025-12-29', 'No-show', 92),
  (193, 165, 9, '2026-09-17', 'Cancelled', NULL),
  (194, 50, 8, '2025-10-13', 'Scheduled', NULL),
  (195, 77, 8, '2025-11-01', 'Completed', 95),
  (196, 54, 16, '2025-11-21', 'Cancelled', NULL),
  (197, 90, 18, '2025-10-08', 'Completed', 20),
  (198, 147, 18, '2026-01-24', 'Cancelled', NULL),
  (199, 210, 12, '2025-05-30', 'Completed', 10),
  (200, 74, 3, '2025-12-21', 'Cancelled', NULL),
  (201, 168, 9, '2026-05-06', 'Completed', 30),
  (202, 212, 18, '2025-10-05', 'Scheduled', NULL),
  (203, 179, 9, '2025-05-21', 'Completed', 83),
  (204, 190, 19, '2025-09-03', 'Completed', 11),
  (205, 172, 17, '2025-08-20', 'No-show', 34),
  (206, 14, 4, '2026-02-28', 'Completed', 65),
  (207, 26, 5, '2025-01-06', 'Scheduled', NULL),
  (208, 238, 6, '2026-02-21', 'No-show', 65),
  (209, 123, 7, '2025-10-22', 'Completed', 41),
  (210, 166, 2, '2025-04-02', 'No-show', 78),
  (211, 60, 18, '2025-02-08', 'Completed', 58),
  (212, 226, 6, '2025-02-07', 'Cancelled', NULL),
  (213, 202, 16, '2025-07-10', 'No-show', 42),
  (214, 225, 2, '2025-01-10', 'Completed', 77),
  (215, 155, 4, '2025-12-10', 'Completed', 63),
  (216, 165, 18, '2026-06-21', 'Cancelled', NULL),
  (217, 228, 5, '2026-06-01', 'Cancelled', NULL),
  (218, 70, 7, '2025-04-26', 'Completed', 25),
  (219, 188, 15, '2026-10-26', 'Completed', 28),
  (220, 4, 11, '2025-10-30', 'Scheduled', NULL),
  (221, 173, 7, '2025-06-29', 'Scheduled', NULL),
  (222, 220, 13, '2026-03-14', 'Scheduled', NULL),
  (223, 84, 3, '2026-02-15', 'No-show', 17),
  (224, 48, 5, '2026-05-04', 'Completed', 36),
  (225, 2, 9, '2026-01-28', 'Completed', 62),
  (226, 193, 9, '2025-12-04', 'Completed', 79),
  (227, 186, 19, '2025-01-12', 'Completed', 88),
  (228, 93, 8, '2025-03-05', 'No-show', 20),
  (229, 120, 10, '2025-06-13', 'Cancelled', NULL),
  (230, 176, 17, '2025-11-15', 'No-show', 20),
  (231, 164, 10, '2026-01-12', 'Scheduled', NULL),
  (232, 57, 8, '2025-05-17', 'Cancelled', NULL),
  (233, 40, 15, '2026-09-13', 'Completed', 58),
  (234, 180, 18, '2026-04-28', 'Scheduled', NULL),
  (235, 206, 7, '2025-09-11', 'No-show', 81),
  (236, 224, 3, '2026-06-23', 'Cancelled', NULL),
  (237, 136, 12, '2025-03-21', 'Scheduled', NULL),
  (238, 29, 2, '2026-07-15', 'Scheduled', NULL),
  (239, 52, 19, '2026-07-04', 'Completed', 26),
  (240, 84, 17, '2026-03-29', 'Completed', 92),
  (241, 53, 19, '2026-05-16', 'Completed', 70),
  (242, 115, 2, '2026-04-10', 'Completed', 70),
  (243, 107, 15, '2026-08-01', 'Completed', 76),
  (244, 119, 10, '2025-01-23', 'Cancelled', NULL),
  (245, 66, 1, '2025-08-12', 'Scheduled', NULL),
  (246, 19, 2, '2026-03-10', 'Completed', 94),
  (247, 17, 18, '2025-03-03', 'Completed', 65),
  (248, 9, 10, '2026-02-23', 'Completed', 22),
  (249, 197, 14, '2026-01-19', 'Cancelled', NULL),
  (250, 115, 13, '2026-01-20', 'Completed', 92),
  (251, 247, 18, '2025-05-17', 'No-show', 49),
  (252, 31, 6, '2026-07-05', 'Cancelled', NULL),
  (253, 136, 5, '2025-08-17', 'Completed', 7),
  (254, 77, 15, '2026-07-12', 'Cancelled', NULL),
  (255, 137, 13, '2025-08-24', 'Completed', 63),
  (256, 89, 5, '2025-10-10', 'Completed', 19),
  (257, 9, 14, '2026-09-22', 'Completed', 35),
  (258, 53, 3, '2025-04-14', 'Scheduled', NULL),
  (259, 9, 15, '2026-09-05', 'No-show', 95),
  (260, 224, 2, '2025-09-08', 'No-show', 10),
  (261, 103, 15, '2025-08-28', 'Scheduled', NULL),
  (262, 56, 2, '2025-05-24', 'Scheduled', NULL),
  (263, 75, 8, '2026-08-13', 'Completed', 78),
  (264, 154, 11, '2025-08-31', 'Completed', 23),
  (265, 170, 17, '2025-08-15', 'Cancelled', NULL),
  (266, 77, 9, '2025-03-04', 'Scheduled', NULL),
  (267, 243, 19, '2025-06-29', 'No-show', 91),
  (268, 110, 18, '2026-05-23', 'Completed', 49),
  (269, 242, 13, '2026-06-22', 'Completed', 94),
  (270, 107, 14, '2025-06-02', 'Completed', 53),
  (271, 48, 18, '2026-04-30', 'Completed', 33),
  (272, 77, 5, '2026-04-20', 'Completed', 76),
  (273, 106, 14, '2026-07-25', 'Scheduled', NULL),
  (274, 35, 13, '2025-09-06', 'Completed', 31),
  (275, 85, 3, '2026-04-06', 'Completed', 16),
  (276, 138, 7, '2025-02-22', 'Completed', 53),
  (277, 173, 20, '2026-09-10', 'Completed', 14),
  (278, 49, 19, '2026-07-27', 'Completed', 66),
  (279, 54, 11, '2025-11-07', 'Completed', 32),
  (280, 240, 7, '2025-05-01', 'No-show', 66),
  (281, 235, 8, '2026-09-11', 'No-show', 31),
  (282, 102, 8, '2026-07-20', 'Completed', 41),
  (283, 98, 15, '2026-07-01', 'No-show', 50),
  (284, 79, 9, '2026-01-04', 'Scheduled', NULL),
  (285, 226, 16, '2026-04-23', 'Completed', 65),
  (286, 195, 11, '2025-07-28', 'Completed', 45),
  (287, 106, 2, '2026-07-31', 'Completed', 23),
  (288, 5, 9, '2026-07-21', 'Scheduled', NULL),
  (289, 149, 14, '2025-10-30', 'Completed', 30),
  (290, 85, 8, '2026-01-24', 'Scheduled', NULL),
  (291, 214, 8, '2026-05-27', 'Scheduled', NULL),
  (292, 168, 11, '2025-09-21', 'Cancelled', NULL),
  (293, 248, 16, '2026-04-17', 'Completed', 50),
  (294, 44, 5, '2026-07-14', 'Cancelled', NULL),
  (295, 48, 18, '2026-10-20', 'Completed', 72),
  (296, 9, 3, '2025-02-19', 'Completed', 57),
  (297, 36, 8, '2025-03-11', 'No-show', 24),
  (298, 3, 7, '2026-06-02', 'Cancelled', NULL),
  (299, 96, 2, '2026-09-25', 'No-show', 90),
  (300, 240, 20, '2026-05-10', 'No-show', 67),
  (301, 5, 1, '2026-06-29', 'Scheduled', NULL),
  (302, 106, 1, '2025-01-18', 'Scheduled', NULL),
  (303, 185, 9, '2026-07-03', 'Completed', 7),
  (304, 129, 14, '2025-07-03', 'Completed', 17),
  (305, 135, 5, '2025-09-04', 'Completed', 84),
  (306, 135, 9, '2025-12-29', 'Completed', 55),
  (307, 21, 12, '2026-02-20', 'Cancelled', NULL),
  (308, 145, 8, '2025-08-20', 'Completed', 92),
  (309, 212, 3, '2026-11-01', 'No-show', 9),
  (310, 24, 13, '2026-01-24', 'Cancelled', NULL),
  (311, 142, 16, '2025-02-27', 'No-show', 6),
  (312, 180, 6, '2025-03-26', 'Cancelled', NULL),
  (313, 217, 14, '2026-10-23', 'Completed', 77),
  (314, 220, 4, '2026-06-25', 'Completed', 34),
  (315, 55, 19, '2026-05-02', 'Completed', 10),
  (316, 237, 3, '2025-10-15', 'Scheduled', NULL),
  (317, 145, 2, '2025-07-03', 'Completed', 7),
  (318, 247, 7, '2026-08-25', 'Completed', 55),
  (319, 238, 3, '2025-11-03', 'Completed', 77),
  (320, 62, 19, '2026-02-03', 'No-show', 74),
  (321, 85, 13, '2025-05-24', 'No-show', 15),
  (322, 129, 12, '2025-02-24', 'Completed', 60),
  (323, 60, 3, '2025-12-15', 'Scheduled', NULL),
  (324, 197, 20, '2026-09-02', 'Cancelled', NULL),
  (325, 249, 11, '2025-01-31', 'No-show', 39),
  (326, 201, 15, '2026-05-18', 'Completed', 50),
  (327, 142, 13, '2026-03-19', 'Completed', 92),
  (328, 150, 13, '2025-03-29', 'Scheduled', NULL),
  (329, 76, 8, '2025-03-17', 'Completed', 39),
  (330, 40, 13, '2026-10-12', 'Completed', 54),
  (331, 82, 12, '2025-04-20', 'Completed', 5),
  (332, 242, 10, '2026-04-01', 'Completed', 39),
  (333, 27, 5, '2025-03-31', 'Completed', 60),
  (334, 115, 18, '2026-07-23', 'Scheduled', NULL),
  (335, 105, 4, '2025-01-27', 'Completed', 50),
  (336, 142, 3, '2026-09-04', 'Scheduled', NULL),
  (337, 201, 11, '2026-01-30', 'Completed', 42),
  (338, 106, 13, '2025-03-28', 'No-show', 76),
  (339, 232, 8, '2026-08-09', 'Scheduled', NULL),
  (340, 44, 13, '2025-06-23', 'Completed', 39),
  (341, 78, 9, '2026-05-20', 'Completed', 13),
  (342, 43, 14, '2025-10-10', 'Cancelled', NULL),
  (343, 77, 16, '2025-03-20', 'Completed', 37),
  (344, 242, 8, '2026-10-03', 'Cancelled', NULL),
  (345, 153, 20, '2025-07-20', 'Cancelled', NULL),
  (346, 28, 5, '2025-11-08', 'Completed', 55),
  (347, 86, 20, '2026-01-25', 'Completed', 61),
  (348, 86, 14, '2026-10-29', 'Scheduled', NULL),
  (349, 35, 10, '2025-11-25', 'Scheduled', NULL),
  (350, 243, 7, '2026-05-06', 'Completed', 27);


CREATE TABLE Admissions (
    Admission_ID INT PRIMARY KEY,
    Patient_ID INT NOT NULL,
    Doctor_ID INT NOT NULL,
    Admission_Date DATE NOT NULL,
    Discharge_Date DATE NOT NULL,
    Room_Type VARCHAR(30) NOT NULL,
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
    FOREIGN KEY (Doctor_ID) REFERENCES Doctors(Doctor_ID)
);

 Insert into Admissions(Admission_id,Patient_id,Doctor_id,Admission_date,discharge_date,Room_type)
 Values  (1, 247, 13, '2025-11-23', '2025-11-28', 'Semi-Private'),
  (2, 248, 19, '2025-09-06', '2025-09-12', 'Semi-Private'),
  (3, 72, 13, '2026-01-09', '2026-01-11', 'ICU'),
  (4, 152, 18, '2025-07-04', '2025-07-15', 'General Ward'),
  (5, 244, 15, '2025-08-03', '2025-08-11', 'Private Room'),
  (6, 213, 3, '2026-02-23', '2026-03-06', 'Semi-Private'),
  (7, 36, 10, '2025-09-05', '2025-09-10', 'ICU'),
  (8, 184, 14, '2026-01-22', '2026-01-24', 'Semi-Private'),
  (9, 154, 16, '2026-08-20', '2026-08-27', 'Semi-Private'),
  (10, 140, 2, '2026-01-04', '2026-01-16', 'General Ward'),
  (11, 28, 8, '2025-12-30', '2026-01-02', 'General Ward'),
  (12, 145, 13, '2025-12-06', '2025-12-19', 'Semi-Private'),
  (13, 28, 1, '2025-04-11', '2025-04-16', 'ICU'),
  (14, 131, 17, '2026-07-26', '2026-08-05', 'ICU'),
  (15, 115, 12, '2026-02-05', '2026-02-13', 'ICU'),
  (16, 89, 1, '2026-05-10', '2026-05-12', 'Private Room'),
  (17, 107, 3, '2025-04-29', '2025-05-13', 'ICU'),
  (18, 90, 10, '2025-12-18', '2025-12-26', 'ICU'),
  (19, 134, 16, '2025-12-23', '2025-12-31', 'General Ward'),
  (20, 113, 15, '2025-11-23', '2025-11-25', 'Private Room'),
  (21, 12, 4, '2025-01-24', '2025-02-07', 'Private Room'),
  (22, 166, 4, '2025-06-18', '2025-06-30', 'ICU'),
  (23, 133, 6, '2026-07-20', '2026-07-23', 'Private Room'),
  (24, 144, 14, '2026-04-19', '2026-04-23', 'Semi-Private'),
  (25, 162, 6, '2025-07-10', '2025-07-21', 'Semi-Private'),
  (26, 102, 1, '2026-09-21', '2026-09-25', 'Semi-Private'),
  (27, 152, 14, '2026-02-03', '2026-02-04', 'ICU'),
  (28, 53, 9, '2025-03-06', '2025-03-16', 'General Ward'),
  (29, 205, 18, '2025-07-11', '2025-07-17', 'Private Room'),
  (30, 51, 15, '2025-04-27', '2025-05-02', 'Semi-Private'),
  (31, 136, 11, '2026-09-04', '2026-09-11', 'Semi-Private'),
  (32, 151, 4, '2025-12-23', '2025-12-29', 'Semi-Private'),
  (33, 159, 6, '2025-11-01', '2025-11-11', 'General Ward'),
  (34, 173, 5, '2025-11-17', '2025-11-19', 'ICU'),
  (35, 79, 4, '2025-07-07', '2025-07-13', 'ICU'),
  (36, 131, 13, '2026-03-05', '2026-03-15', 'ICU'),
  (37, 148, 13, '2026-03-10', '2026-03-13', 'Semi-Private'),
  (38, 163, 18, '2025-06-27', '2025-07-06', 'ICU'),
  (39, 126, 10, '2025-05-24', '2025-05-27', 'Private Room'),
  (40, 216, 15, '2026-09-27', '2026-09-28', 'Private Room'),
  (41, 244, 1, '2026-05-12', '2026-05-15', 'ICU'),
  (42, 209, 13, '2026-07-30', '2026-08-08', 'Semi-Private'),
  (43, 105, 16, '2026-03-02', '2026-03-14', 'Semi-Private'),
  (44, 126, 6, '2025-03-26', '2025-04-05', 'General Ward'),
  (45, 204, 8, '2025-10-27', '2025-10-28', 'Private Room'),
  (46, 58, 18, '2025-10-23', '2025-10-26', 'Semi-Private'),
  (47, 145, 16, '2026-07-17', '2026-07-26', 'General Ward'),
  (48, 147, 4, '2025-10-02', '2025-10-15', 'Private Room'),
  (49, 139, 2, '2026-03-28', '2026-04-06', 'ICU'),
  (50, 109, 4, '2025-09-11', '2025-09-16', 'General Ward'),
  (51, 116, 9, '2025-12-23', '2026-01-06', 'General Ward'),
  (52, 113, 4, '2025-08-31', '2025-09-04', 'Private Room'),
  (53, 221, 20, '2026-10-10', '2026-10-17', 'ICU'),
  (54, 158, 5, '2025-07-31', '2025-08-14', 'ICU'),
  (55, 207, 2, '2026-08-07', '2026-08-13', 'Private Room'),
  (56, 153, 18, '2025-06-22', '2025-06-28', 'Private Room'),
  (57, 75, 19, '2025-10-01', '2025-10-15', 'General Ward'),
  (58, 35, 14, '2025-03-02', '2025-03-07', 'ICU'),
  (59, 180, 5, '2025-09-13', '2025-09-16', 'Private Room'),
  (60, 213, 8, '2026-02-07', '2026-02-15', 'ICU'),
  (61, 148, 9, '2026-10-05', '2026-10-12', 'Semi-Private'),
  (62, 116, 3, '2026-10-11', '2026-10-24', 'General Ward'),
  (63, 104, 17, '2025-10-12', '2025-10-24', 'Private Room'),
  (64, 117, 16, '2025-12-02', '2025-12-12', 'General Ward'),
  (65, 223, 3, '2026-04-15', '2026-04-26', 'Private Room'),
  (66, 218, 3, '2026-07-02', '2026-07-09', 'ICU'),
  (67, 248, 14, '2025-08-05', '2025-08-13', 'Private Room'),
  (68, 83, 10, '2025-12-12', '2025-12-21', 'ICU'),
  (69, 145, 16, '2025-12-18', '2025-12-29', 'General Ward'),
  (70, 12, 4, '2026-10-04', '2026-10-17', 'Semi-Private'),
  (71, 5, 4, '2025-06-11', '2025-06-19', 'Semi-Private'),
  (72, 1, 14, '2025-07-27', '2025-08-08', 'ICU'),
  (73, 226, 10, '2025-06-12', '2025-06-26', 'Private Room'),
  (74, 24, 12, '2025-09-14', '2025-09-16', 'Private Room'),
  (75, 171, 6, '2025-02-23', '2025-03-02', 'Private Room'),
  (76, 186, 8, '2026-03-16', '2026-03-27', 'General Ward'),
  (77, 181, 4, '2025-01-02', '2025-01-06', 'Semi-Private'),
  (78, 20, 5, '2026-08-31', '2026-09-04', 'Semi-Private'),
  (79, 3, 1, '2025-12-18', '2026-01-01', 'General Ward'),
  (80, 221, 14, '2025-05-16', '2025-05-24', 'General Ward'),
  (81, 59, 13, '2025-04-02', '2025-04-14', 'General Ward'),
  (82, 27, 11, '2026-01-12', '2026-01-17', 'ICU'),
  (83, 98, 5, '2025-05-27', '2025-05-29', 'General Ward'),
  (84, 157, 6, '2026-03-27', '2026-04-02', 'ICU'),
  (85, 161, 5, '2026-02-26', '2026-03-08', 'Semi-Private'),
  (86, 221, 7, '2025-03-30', '2025-04-01', 'ICU'),
  (87, 193, 4, '2026-08-27', '2026-09-08', 'Semi-Private'),
  (88, 90, 14, '2025-11-19', '2025-12-02', 'ICU'),
  (89, 64, 9, '2025-03-28', '2025-04-01', 'Private Room'),
  (90, 200, 1, '2025-11-05', '2025-11-09', 'ICU'),
  (91, 192, 13, '2025-10-30', '2025-11-10', 'General Ward'),
  (92, 201, 8, '2026-05-22', '2026-05-29', 'General Ward'),
  (93, 62, 16, '2026-09-01', '2026-09-03', 'General Ward'),
  (94, 93, 11, '2025-05-16', '2025-05-23', 'Semi-Private'),
  (95, 94, 18, '2025-06-26', '2025-07-09', 'Semi-Private'),
  (96, 245, 3, '2025-01-18', '2025-01-28', 'General Ward'),
  (97, 4, 9, '2025-08-09', '2025-08-10', 'General Ward'),
  (98, 243, 13, '2026-06-03', '2026-06-08', 'Semi-Private'),
  (99, 109, 13, '2025-03-26', '2025-04-06', 'ICU'),
  (100, 72, 3, '2025-11-14', '2025-11-16', 'ICU');

  SELECT * FROM ADMISSIONS;

CREATE TABLE Treatments (
    Treatment_ID INT PRIMARY KEY,
    Patient_ID INT NOT NULL,
    Doctor_ID INT NOT NULL,
    Treatment_Type VARCHAR(60) NOT NULL,
    Treatment_Cost DECIMAL(10,2) NOT NULL,
    Treatment_Date DATE NOT NULL,
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
    FOREIGN KEY (Doctor_ID) REFERENCES Doctors(Doctor_ID)
);

INSERT INTO Treatments (Treatment_ID, Patient_ID, Doctor_ID, Treatment_Type, Treatment_Cost, Treatment_Date) VALUES
  (1, 250, 5, 'Physiotherapy', 10300, '2026-08-24'),
  (2, 163, 3, 'Blood Test', 11400, '2025-09-02'),
  (3, 15, 8, 'ECG', 11400, '2025-04-29'),
  (4, 117, 20, 'Consultation', 8200, '2025-06-29'),
  (5, 31, 1, 'X-Ray', 500, '2025-06-17'),
  (6, 128, 12, 'Blood Test', 4500, '2026-01-16'),
  (7, 33, 9, 'ECG', 1000, '2025-12-10'),
  (8, 207, 14, 'Blood Test', 13700, '2025-03-07'),
  (9, 68, 19, 'ECG', 13000, '2026-04-12'),
  (10, 131, 12, 'Consultation', 13000, '2026-08-04'),
  (11, 43, 12, 'X-Ray', 6800, '2025-04-16'),
  (12, 229, 19, 'ECG', 6100, '2026-06-06'),
  (13, 1, 2, 'Consultation', 6500, '2025-02-17'),
  (14, 121, 12, 'Minor Procedure', 4100, '2025-07-03'),
  (15, 239, 2, 'Minor Procedure', 6000, '2025-11-26'),
  (16, 64, 14, 'Physiotherapy', 7200, '2025-03-21'),
  (17, 147, 12, 'ECG', 13100, '2025-02-23'),
  (18, 46, 8, 'Consultation', 10500, '2025-03-12'),
  (19, 225, 15, 'Blood Test', 8200, '2025-12-02'),
  (20, 23, 18, 'Ultrasound', 500, '2026-01-13'),
  (21, 52, 10, 'Blood Test', 6500, '2026-04-21'),
  (22, 95, 19, 'Ultrasound', 5300, '2026-07-14'),
  (23, 195, 8, 'X-Ray', 400, '2026-02-24'),
  (24, 7, 8, 'Physiotherapy', 500, '2025-12-10'),
  (25, 1, 13, 'Blood Test', 2900, '2025-07-30'),
  (26, 136, 8, 'Minor Procedure', 12800, '2025-03-03'),
  (27, 249, 5, 'Blood Test', 2600, '2025-02-14'),
  (28, 236, 8, 'Minor Procedure', 9800, '2026-04-15'),
  (29, 250, 3, 'ECG', 13200, '2025-05-17'),
  (30, 164, 13, 'ECG', 14800, '2025-03-05'),
  (31, 112, 5, 'MRI', 7700, '2025-09-25'),
  (32, 218, 11, 'Minor Procedure', 8600, '2025-11-22'),
  (33, 116, 9, 'MRI', 2200, '2025-07-27'),
  (34, 35, 19, 'ECG', 4200, '2025-04-19'),
  (35, 43, 15, 'Ultrasound', 8300, '2026-02-21'),
  (36, 31, 18, 'Physiotherapy', 5600, '2026-04-08'),
  (37, 79, 15, 'Blood Test', 3300, '2025-04-03'),
  (38, 41, 10, 'Consultation', 5800, '2025-12-02'),
  (39, 38, 3, 'MRI', 9400, '2026-02-10'),
  (40, 132, 2, 'Blood Test', 6900, '2025-06-28'),
  (41, 8, 13, 'Ultrasound', 14500, '2026-07-18'),
  (42, 64, 4, 'Ultrasound', 2900, '2025-05-24'),
  (43, 32, 1, 'Consultation', 5900, '2025-05-14'),
  (44, 51, 13, 'Physiotherapy', 2400, '2026-08-20'),
  (45, 151, 9, 'ECG', 800, '2025-03-08'),
  (46, 51, 15, 'X-Ray', 2600, '2025-12-06'),
  (47, 32, 2, 'Ultrasound', 1500, '2025-06-22'),
  (48, 237, 19, 'Minor Procedure', 10400, '2026-05-24'),
  (49, 8, 13, 'Minor Procedure', 4700, '2025-12-29'),
  (50, 55, 6, 'Blood Test', 7400, '2026-04-02'),
  (51, 227, 5, 'Consultation', 6500, '2026-10-25'),
  (52, 76, 16, 'Minor Procedure', 14300, '2026-05-06'),
  (53, 16, 3, 'Blood Test', 10100, '2025-05-21'),
  (54, 108, 7, 'MRI', 14200, '2025-01-20'),
  (55, 98, 12, 'Ultrasound', 14200, '2026-05-12'),
  (56, 89, 19, 'Physiotherapy', 10200, '2025-10-04'),
  (57, 47, 1, 'Physiotherapy', 5900, '2025-01-31'),
  (58, 230, 9, 'Consultation', 12300, '2026-06-27'),
  (59, 92, 19, 'MRI', 4300, '2025-04-13'),
  (60, 64, 8, 'Blood Test', 13900, '2025-02-27'),
  (61, 196, 8, 'Minor Procedure', 9300, '2025-06-27'),
  (62, 46, 8, 'Physiotherapy', 9400, '2026-08-29'),
  (63, 8, 12, 'X-Ray', 14700, '2025-07-12'),
  (64, 215, 16, 'Blood Test', 4700, '2026-05-18'),
  (65, 10, 3, 'Consultation', 6200, '2026-09-09'),
  (66, 57, 1, 'Ultrasound', 300, '2025-12-06'),
  (67, 235, 20, 'MRI', 3600, '2025-12-15'),
  (68, 184, 6, 'Physiotherapy', 1800, '2025-01-23'),
  (69, 38, 19, 'X-Ray', 3100, '2026-06-23'),
  (70, 221, 12, 'ECG', 9800, '2026-02-10'),
  (71, 151, 4, 'Physiotherapy', 8000, '2025-11-27'),
  (72, 35, 6, 'Minor Procedure', 12700, '2026-10-27'),
  (73, 82, 6, 'Physiotherapy', 6000, '2026-08-27'),
  (74, 209, 6, 'Minor Procedure', 8100, '2025-10-29'),
  (75, 33, 6, 'Consultation', 14900, '2026-02-05'),
  (76, 218, 19, 'Consultation', 4900, '2026-09-09'),
  (77, 82, 20, 'MRI', 14700, '2025-04-17'),
  (78, 240, 16, 'X-Ray', 8700, '2025-03-21'),
  (79, 61, 12, 'Physiotherapy', 4500, '2026-10-14'),
  (80, 227, 3, 'Physiotherapy', 11700, '2025-01-12'),
  (81, 68, 7, 'MRI', 2000, '2025-12-25'),
  (82, 66, 4, 'Consultation', 1500, '2026-01-31'),
  (83, 113, 14, 'X-Ray', 10800, '2026-05-20'),
  (84, 226, 13, 'Physiotherapy', 14200, '2026-01-20'),
  (85, 26, 16, 'MRI', 4400, '2026-04-08'),
  (86, 19, 2, 'Blood Test', 800, '2025-11-23'),
  (87, 67, 4, 'ECG', 9000, '2025-06-24'),
  (88, 228, 13, 'X-Ray', 2200, '2026-07-15'),
  (89, 242, 3, 'Physiotherapy', 12600, '2025-02-01'),
  (90, 111, 6, 'Minor Procedure', 4300, '2025-02-24'),
  (91, 26, 11, 'MRI', 5100, '2026-02-24'),
  (92, 179, 18, 'Blood Test', 7500, '2025-11-01'),
  (93, 61, 4, 'Consultation', 10300, '2026-08-09'),
  (94, 141, 16, 'X-Ray', 1600, '2026-01-05'),
  (95, 1, 14, 'ECG', 7800, '2026-10-03'),
  (96, 154, 16, 'MRI', 2700, '2025-01-27'),
  (97, 53, 6, 'Blood Test', 2300, '2026-04-30'),
  (98, 217, 4, 'Blood Test', 10400, '2026-04-28'),
  (99, 126, 9, 'ECG', 14200, '2026-02-01'),
  (100, 48, 12, 'Minor Procedure', 9700, '2025-07-11');

SELECT * FROM TREATMENTS;

CREATE TABLE Billing (
    Bill_ID INT PRIMARY KEY,
    Patient_ID INT NOT NULL,
    Bill_Date DATE NOT NULL,
    Total_Amount DECIMAL(10,2) NOT NULL,
    Payment_Status VARCHAR(20) NOT NULL,
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

INSERT INTO Billing (Bill_ID, Patient_ID, Bill_Date, Total_Amount, Payment_Status) VALUES
  (1, 115, '2025-02-15', 14200, 'Paid'),
  (2, 68, '2025-08-20', 14500, 'Paid'),
  (3, 193, '2025-04-10', 5100, 'Paid'),
  (4, 249, '2026-08-27', 12400, 'Paid'),
  (5, 210, '2026-06-20', 22200, 'Paid'),
  (6, 122, '2025-11-03', 4800, 'Paid'),
  (7, 129, '2026-08-08', 27200, 'Paid'),
  (8, 244, '2026-04-05', 9600, 'Paid'),
  (9, 207, '2025-07-17', 7200, 'Paid'),
  (10, 21, '2026-03-22', 11100, 'Paid'),
  (11, 82, '2025-03-10', 5200, 'Paid'),
  (12, 142, '2025-11-30', 14900, 'Paid'),
  (13, 235, '2025-01-13', 27500, 'Paid'),
  (14, 107, '2025-06-03', 8300, 'Paid'),
  (15, 237, '2025-04-19', 29600, 'Paid'),
  (16, 223, '2026-07-03', 18400, 'Paid'),
  (17, 99, '2026-11-02', 25600, 'Paid'),
  (18, 10, '2025-06-26', 14900, 'Paid'),
  (19, 159, '2026-09-16', 21300, 'Paid'),
  (20, 228, '2025-12-06', 12900, 'Paid'),
  (21, 236, '2025-10-03', 19800, 'Paid'),
  (22, 210, '2025-11-07', 16700, 'Paid'),
  (23, 220, '2025-04-11', 12400, 'Paid'),
  (24, 250, '2026-03-30', 17200, 'Paid'),
  (25, 155, '2026-10-24', 5300, 'Paid'),
  (26, 55, '2026-02-21', 25600, 'Paid'),
  (27, 211, '2025-02-27', 27100, 'Paid'),
  (28, 80, '2026-06-03', 21400, 'Paid'),
  (29, 45, '2025-07-17', 11000, 'Paid'),
  (30, 9, '2026-04-13', 3300, 'Paid'),
  (31, 71, '2026-01-13', 24500, 'Paid'),
  (32, 163, '2025-05-07', 2300, 'Paid'),
  (33, 126, '2026-09-01', 23600, 'Paid'),
  (34, 151, '2026-07-19', 18700, 'Paid'),
  (35, 215, '2025-09-22', 5400, 'Paid'),
  (36, 99, '2025-02-20', 9100, 'Paid'),
  (37, 220, '2025-08-15', 12300, 'Paid'),
  (38, 69, '2026-10-30', 21700, 'Paid'),
  (39, 222, '2025-01-10', 25000, 'Paid'),
  (40, 154, '2025-01-09', 12200, 'Paid'),
  (41, 183, '2026-10-21', 14800, 'Paid'),
  (42, 219, '2025-12-24', 24300, 'Paid'),
  (43, 120, '2025-11-06', 27400, 'Paid'),
  (44, 150, '2025-04-15', 1100, 'Paid'),
  (45, 144, '2026-10-25', 15200, 'Paid'),
  (46, 124, '2025-03-07', 18000, 'Paid'),
  (47, 221, '2025-10-11', 14100, 'Paid'),
  (48, 49, '2025-06-03', 27200, 'Paid'),
  (49, 207, '2026-09-07', 21400, 'Paid'),
  (50, 175, '2025-05-24', 2100, 'Paid'),
  (51, 76, '2025-09-23', 22200, 'Partial'),
  (52, 150, '2026-08-09', 10500, 'Partial'),
  (53, 233, '2026-01-03', 26700, 'Partial'),
  (54, 76, '2025-04-10', 24900, 'Partial'),
  (55, 243, '2025-12-10', 5300, 'Partial'),
  (56, 191, '2025-11-11', 22300, 'Partial'),
  (57, 67, '2026-08-23', 15800, 'Partial'),
  (58, 14, '2026-10-12', 4400, 'Partial'),
  (59, 223, '2026-01-26', 27900, 'Partial'),
  (60, 223, '2025-06-04', 7800, 'Partial'),
  (61, 146, '2026-04-14', 8100, 'Partial'),
  (62, 125, '2025-12-07', 9800, 'Partial'),
  (63, 2, '2026-04-08', 14800, 'Pending'),
  (64, 126, '2025-04-01', 7400, 'Pending'),
  (65, 104, '2026-03-16', 25200, 'Pending'),
  (66, 137, '2025-07-24', 19900, 'Pending'),
  (67, 5, '2025-01-05', 13500, 'Pending'),
  (68, 34, '2025-04-16', 20400, 'Pending'),
  (69, 43, '2025-03-08', 3100, 'Pending'),
  (70, 187, '2026-06-17', 27600, 'Pending'),
  (71, 88, '2026-05-17', 19100, 'Pending'),
  (72, 5, '2025-08-22', 12200, 'Pending'),
  (73, 188, '2025-01-23', 26600, 'Pending'),
  (74, 44, '2025-05-07', 19500, 'Pending'),
  (75, 183, '2026-10-29', 2700, 'Pending'),
  (76, 97, '2026-10-18', 13800, 'Pending'),
  (77, 198, '2026-07-02', 3200, 'Pending'),
  (78, 153, '2025-02-19', 6300, 'Pending'),
  (79, 168, '2025-01-21', 3200, 'Pending'),
  (80, 177, '2025-04-29', 22100, 'Pending'),
  (81, 114, '2026-01-25', 7100, 'Pending'),
  (82, 141, '2025-09-16', 25000, 'Pending'),
  (83, 180, '2025-06-06', 11300, 'Pending'),
  (84, 178, '2026-10-08', 1200, 'Pending'),
  (85, 78, '2026-03-07', 5900, 'Pending'),
  (86, 170, '2026-06-17', 14600, 'Pending'),
  (87, 160, '2026-09-13', 7800, 'Pending'),
  (88, 108, '2025-04-18', 26900, 'Pending'),
  (89, 185, '2026-09-25', 6800, 'Pending'),
  (90, 73, '2025-04-27', 6200, 'Pending'),
  (91, 128, '2025-07-23', 11000, 'Pending'),
  (92, 200, '2025-09-27', 27500, 'Pending'),
  (93, 250, '2025-07-26', 19100, 'Pending'),
  (94, 181, '2026-02-24', 15900, 'Pending'),
  (95, 42, '2025-02-10', 28800, 'Pending'),
  (96, 128, '2025-08-01', 25400, 'Pending'),
  (97, 85, '2025-08-29', 900, 'Pending'),
  (98, 4, '2025-04-02', 6400, 'Pending'),
  (99, 214, '2026-08-11', 26000, 'Pending'),
  (100, 39, '2025-04-03', 26900, 'Pending');

SELECT * FROM BILLING;

CREATE TABLE Payments (
    Payment_ID INT PRIMARY KEY,
    Bill_ID INT NOT NULL,
    Payment_Date DATE NOT NULL,
    Amount_Paid DECIMAL(10,2) NOT NULL,
    Payment_Mode VARCHAR(30) NOT NULL,
    FOREIGN KEY (Bill_ID) REFERENCES Billing(Bill_ID)
);

INSERT INTO Payments (Payment_ID, Bill_ID, Payment_Date, Amount_Paid, Payment_Mode) VALUES
  (1, 1, '2025-02-16', 7100, 'UPI'),
  (2, 1, '2025-02-18', 7100, 'UPI'),
  (3, 2, '2025-08-21', 7250, 'Cash'),
  (4, 2, '2025-08-23', 7250, 'Card'),
  (5, 3, '2025-04-11', 2550, 'Net Banking'),
  (6, 3, '2025-04-13', 2550, 'Cash'),
  (7, 4, '2026-08-28', 6200, 'Cash'),
  (8, 4, '2026-08-30', 6200, 'Net Banking'),
  (9, 5, '2026-06-21', 11100, 'UPI'),
  (10, 5, '2026-06-23', 11100, 'UPI'),
  (11, 6, '2025-11-04', 2400, 'Card'),
  (12, 6, '2025-11-06', 2400, 'UPI'),
  (13, 7, '2026-08-09', 13600, 'Cash'),
  (14, 7, '2026-08-11', 13600, 'Cash'),
  (15, 8, '2026-04-06', 4800, 'Cash'),
  (16, 8, '2026-04-08', 4800, 'Net Banking'),
  (17, 9, '2025-07-18', 3600, 'UPI'),
  (18, 9, '2025-07-20', 3600, 'UPI'),
  (19, 10, '2026-03-23', 5550, 'UPI'),
  (20, 10, '2026-03-25', 5550, 'UPI'),
  (21, 11, '2025-03-12', 5200, 'Card'),
  (22, 12, '2025-12-05', 14900, 'Cash'),
  (23, 13, '2025-01-20', 27500, 'Cash'),
  (24, 14, '2025-06-04', 8300, 'Cash'),
  (25, 15, '2025-04-24', 29600, 'Card'),
  (26, 16, '2026-07-04', 18400, 'Net Banking'),
  (27, 17, '2026-11-08', 25600, 'Net Banking'),
  (28, 18, '2025-06-30', 14900, 'Net Banking'),
  (29, 19, '2026-09-23', 21300, 'Net Banking'),
  (30, 20, '2025-12-16', 12900, 'Card'),
  (31, 21, '2025-10-04', 19800, 'Card'),
  (32, 22, '2025-11-07', 16700, 'Card'),
  (33, 23, '2025-04-12', 12400, 'Net Banking'),
  (34, 24, '2026-04-08', 17200, 'Net Banking'),
  (35, 25, '2026-11-02', 5300, 'Net Banking'),
  (36, 26, '2026-02-23', 25600, 'Net Banking'),
  (37, 27, '2025-03-04', 27100, 'UPI'),
  (38, 28, '2026-06-13', 21400, 'Card'),
  (39, 29, '2025-07-24', 11000, 'Net Banking'),
  (40, 30, '2026-04-14', 3300, 'Net Banking'),
  (41, 31, '2026-01-20', 24500, 'UPI'),
  (42, 32, '2025-05-08', 2300, 'Cash'),
  (43, 33, '2026-09-11', 23600, 'Cash'),
  (44, 34, '2026-07-19', 18700, 'Card'),
  (45, 35, '2025-10-02', 5400, 'Cash'),
  (46, 36, '2025-02-28', 9100, 'UPI'),
  (47, 37, '2025-08-21', 12300, 'Card'),
  (48, 38, '2026-11-06', 21700, 'Cash'),
  (49, 39, '2025-01-20', 25000, 'Net Banking'),
  (50, 40, '2025-01-11', 12200, 'UPI'),
  (51, 41, '2026-10-21', 14800, 'Card'),
  (52, 42, '2026-01-01', 24300, 'Net Banking'),
  (53, 43, '2025-11-13', 27400, 'Card'),
  (54, 44, '2025-04-16', 1100, 'Net Banking'),
  (55, 45, '2026-10-30', 15200, 'Card'),
  (56, 46, '2025-03-12', 18000, 'Cash'),
  (57, 47, '2025-10-11', 14100, 'Card'),
  (58, 48, '2025-06-11', 27200, 'Net Banking'),
  (59, 49, '2026-09-13', 21400, 'Card'),
  (60, 50, '2025-05-25', 2100, 'Net Banking'),
  (61, 51, '2025-09-30', 11100, 'Net Banking'),
  (62, 52, '2026-08-10', 5250, 'Net Banking'),
  (63, 53, '2026-01-10', 13350, 'Cash'),
  (64, 54, '2025-04-11', 12450, 'Net Banking'),
  (65, 55, '2025-12-20', 2650, 'UPI'),
  (66, 56, '2025-11-12', 11150, 'Net Banking'),
  (67, 57, '2026-08-29', 7900, 'UPI'),
  (68, 58, '2026-10-20', 2200, 'UPI'),
  (69, 59, '2026-01-27', 13950, 'Cash'),
  (70, 60, '2025-06-12', 3900, 'Card'),
  (71, 61, '2026-04-24', 4050, 'Net Banking'),
  (72, 62, '2025-12-12', 4900, 'Cash');

SELECT 'Departments' AS table_name, COUNT(*) AS total_rows FROM Departments
UNION ALL SELECT 'Doctors', COUNT(*) FROM Doctors
UNION ALL SELECT 'Patients', COUNT(*) FROM Patients
UNION ALL SELECT 'Appointments', COUNT(*) FROM Appointments
UNION ALL SELECT 'Admissions', COUNT(*) FROM Admissions
UNION ALL SELECT 'Treatments', COUNT(*) FROM Treatments
UNION ALL SELECT 'Billing', COUNT(*) FROM Billing
UNION ALL SELECT 'Payments', COUNT(*) FROM Payments;

SELECT
    (SELECT COUNT(*) FROM Departments) +
    (SELECT COUNT(*) FROM Doctors) +
    (SELECT COUNT(*) FROM Patients) +
    (SELECT COUNT(*) FROM Appointments) +
    (SELECT COUNT(*) FROM Admissions) +
    (SELECT COUNT(*) FROM Treatments) +
    (SELECT COUNT(*) FROM Billing) +
    (SELECT COUNT(*) FROM Payments) AS grand_total_rows;

--PATIENTS ANALYSIS--
  
--Q1 Find the total number of registered patients
-- The hospital management wants to know the total number
-- of patients registered in the hospital.
-- Return the total patient count.
--------------------------------------------------------------------------------------------------------------------------------------
SELECT COUNT(*) as patient_id 
FROM patients;

-- Q2. Find the number of patients in each city
-- The hospital wants to identify which cities contribute
-- the highest number of patients.
-- Return city and patient count.
---------------------------------------------------------------------------------------------------------------------------------------
SELECT city, count(*) as Patient_id
FROM patients
GROUP BY city
ORDER BY patient_id Desc;

-- Q3. Find Senior Patients
-- The hospital wants to identify senior patients for age-specific care planning.
-- Return patient name, age, and city for patients aged 60 or above.
----------------------------------------------------------------------------------------------------------------------------------------
SELECT Patient_name,age ,city
FROM patients
WHERE age >= 60
ORDER BY Age Desc;

-- Q4. Find Patients by Gender
-- Hospital management wants to understand the gender distribution of registered patients.
-- Return gender and total patient count.
-----------------------------------------------------------------------------------------------------------------------------------------
SELECT gender ,count(*) as Total_patients 
FROM patients
GROUP BY Gender;

-- Q5. Find Repeat Patients
-- The hospital wants to identify patients who have booked multiple appointments.
-- Return patient name and appointment count for patients with more than one appointment.
------------------------------------------------------------------------------------------------------------------------------------------
SELECT P.Patient_Name, COUNT(A.Appointment_ID) AS appointment_count
FROM Patients p
JOIN Appointments a ON P.Patient_ID = A.Patient_ID
GROUP BY P.Patient_ID, P.Patient_Name
HAVING COUNT(A.Appointment_ID) > 1
ORDER BY appointment_count DESC;

--DOCTOR ANALYSIS--

-- Q6.Find Doctors with More Than 10 Years of Experience
-- The HR team wants to identify doctors with substantial professional experience.
-- Return doctor name, department, experience, and consultation fee for doctors with more than 10 years of experience.
-------------------------------------------------------------------------------------------------------------------------------------------
Select Doc.Doctor_name, D.Department_name, Doc.Experience_years, Doc.consultation_fee
FROM Doctors Doc
JOIN Departments d on Doc.Department_ID = D.Department_id
WHERE doc.EXPERIENCE_YEARS >= 10
ORDER BY Experience_years DESC;

-- Q7. Find Doctors in Cardiology
-- The hospital wants to view doctors working in the Cardiology department.
-- Return doctor name, experience, and consultation fee for Cardiology doctors.
--------------------------------------------------------------------------------------------------------------------------------------------
SELECT Doc.Doctor_name, Doc.Experience_years, Doc.Consultation_fee
FROM Doctors Doc
JOIN DEPARTMENTS D ON Doc.Department_ID = D.Department_id
WHERE D.Department_name = 'Cardiology' ;

-- Q8. Find Doctors with No Appointments
-- Hospital management wants to identify doctors who have not been assigned appointments.
-- Return doctor ID and name for doctors without appointments.
--------------------------------------------------------------------------------------------------------------------------------------------
SELECT Doc.Doctor_ID, Doc.Doctor_Name
FROM Doctors Doc
LEFT JOIN Appointments a ON Doc.Doctor_ID = A.Doctor_ID
WHERE A.Appointment_ID IS NULL;

-- Q9.  Find Doctor with the Highest Appointment Count
-- The hospital wants to identify the doctor handling the most appointments.
-- Return doctor name and appointment count for the top doctor.
--------------------------------------------------------------------------------------------------------------------------------------------
SELECT doc.Doctor_Name, COUNT(a.Appointment_ID) AS total_appointments
FROM Doctors doc
JOIN Appointments a ON doc.Doctor_ID = a.Doctor_ID
GROUP BY doc.Doctor_ID, doc.Doctor_Name
ORDER BY total_appointments DESC
LIMIT 1;

--Q10. Find Average Consultation Fee by Department
-- The finance team wants to compare consultation fees across departments.
-- Return department name and average consultation fee.
--------------------------------------------------------------------------------------------------------------------------------------------
SELECT Dep.Department_Name, AVG(Consultation_fee) AS Avg_Consultation_Fee
FROM DEPARTMENTS DEP
JOIN Doctors Doc ON Dep.DEPARTMENT_ID = Doc.DEPARTMENT_ID
GROUP BY Dep.Department_ID, Dep.Department_Name;

--APPOINTMENT ANALYSIS--

--Q11. Find Appointments by Status
-- The hospital wants to monitor completed, cancelled, scheduled, and no-show appointments.
-- Return appointment status and appointment count.
---------------------------------------------------------------------------------------------------------------------------------------------
SELECT Status, count(*) AS Total_Appointments
FROM APPOINTMENTS
GROUP BY Status
ORDER BY Total_appointments DESC;

--Q12. Find Monthly Appointment Trend
-- The hospital wants to compare appointment volumes across months.
-- Return month and total appointment count.
---------------------------------------------------------------------------------------------------------------------------------------------
SELECT
      MONTH(Appointment_Date) AS Month,
      COUNT(*) AS Total_Appointments
FROM APPOINTMENTS
GROUP BY MONTH(Appointment_Date)
ORDER BY 1;

--Q13. Find Cancelled Appointments
-- The hospital wants to review cancelled appointments for service improvement.
-- Return patient name, appointment date, and doctor name for cancelled appointments.
---------------------------------------------------------------------------------------------------------------------------------------------
SELECT P.Patient_Name, A.Appointment_Date, doc.Doctor_Name
FROM Appointments A
JOIN Patients P ON A.Patient_ID = P.Patient_ID
JOIN Doctors doc ON A.Doctor_ID = doc.Doctor_ID
WHERE A.Status = 'Cancelled'
ORDER BY A.Appointment_Date;

--Q14. Calculate Appointment Cancellation Percentage
-- Hospital management wants to measure the proportion of appointments that were cancelled.
-- Return total appointments, cancelled appointments, and cancellation percentage.
---------------------------------------------------------------------------------------------------------------------------------------------
SELECT COUNT(*) AS total_appointments,
       SUM(CASE WHEN Status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_appointments,
       ROUND(100.0 * SUM(CASE WHEN Status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancellation_percentage
FROM Appointments;

--Q15. Find Average Waiting Time for Completed Appointments
-- The hospital wants to monitor waiting time for patients who completed their appointments.
-- Return average waiting time in minutes.
----------------------------------------------------------------------------------------------------------------------------------------------
SELECT ROUND(AVG(Waiting_Time_Minutes), 2) AS average_waiting_minutes
FROM Appointments
WHERE Status = 'Completed' AND Waiting_Time_Minutes IS NOT NULL;

--ADMISSION ANALYSIS--

--Q16. Find Departments with Most Cancelled Appointments
-- The hospital wants to identify departments with high appointment cancellations.
-- Return department name and cancelled appointment count.
----------------------------------------------------------------------------------------------------------------------------------------------
SELECT d.Department_Name, COUNT(a.Appointment_ID) AS cancelled_appointments
FROM Departments d
JOIN Doctors doc ON d.Department_ID = doc.Department_ID
JOIN Appointments a ON doc.Doctor_ID = a.Doctor_ID
WHERE a.Status = 'Cancelled'
GROUP BY d.Department_ID, d.Department_Name
ORDER BY cancelled_appointments DESC;

--ADMISSIONS:

--Q17.  Find Total Hospital Admissions
-- Hospital management wants to know the total number of inpatient admissions.
-- Return total admission count.
-----------------------------------------------------------------------------------------------------------------------------------------------
SELECT COUNT(*) AS total_admissions
FROM Admissions;

--Q18. Find Average Length of Hospital Stay
-- The hospital wants to understand the average duration of inpatient stays.
-- Return average stay duration in days.
-----------------------------------------------------------------------------------------------------------------------------------------------
SELECT ROUND(AVG(DATEDIFF(DAY, Discharge_Date, Admission_Date)), 2) AS average_stay_days
FROM Admissions
WHERE Discharge_Date IS NOT NULL;

--Q19.  Find Patients Admitted for More Than 7 Days
-- The hospital wants to review long-stay admissions.
-- Return patient name, admission date, discharge date, and stay duration for stays longer than 7 days.
-----------------------------------------------------------------------------------------------------------------------------------------------
SELECT p.Patient_Name, ad.Admission_Date, ad.Discharge_Date,
DATEDIFF(DAY, ad.Admission_Date, ad.Discharge_Date) AS stay_days
FROM Admissions ad
JOIN Patients p ON ad.Patient_ID = p.Patient_ID
WHERE DATEDIFF(DAY, ad.Admission_Date,  ad.Discharge_Date) > 7
ORDER BY stay_days DESC;

--Q20. Find Most Frequently Used Room Type
-- The hospital wants to understand inpatient room demand.
-- Return room type and number of admissions.
-----------------------------------------------------------------------------------------------------------------------------------------------
SELECT Room_Type, COUNT(*) AS total_admissions
FROM Admissions
GROUP BY Room_Type
ORDER BY total_admissions DESC;

--Q21. Find Department with Highest Admissions
-- Hospital management wants to identify the department with the most admissions.
-- Return department name and admission count for the leading department.
-----------------------------------------------------------------------------------------------------------------------------------------------
SELECT d.Department_Name, COUNT(ad.Admission_ID) AS total_admissions
FROM Departments d
JOIN Doctors doc ON d.Department_ID = doc.Department_ID
JOIN Admissions ad ON doc.Doctor_ID = ad.Doctor_ID
GROUP BY d.Department_ID, d.Department_Name
ORDER BY total_admissions DESC
LIMIT 1;

--TREATMENT ANALYSIS--

--Q22. Find Most Common Treatment
-- The hospital wants to identify the treatment performed most frequently.
-- Return treatment type and treatment count for the most common treatment.
------------------------------------------------------------------------------------------------------------------------------------------------
SELECT Treatment_Type, COUNT(*) AS treatment_count
FROM Treatments
GROUP BY Treatment_Type
ORDER BY treatment_count DESC
LIMIT 1;

--Q23. Find Total Treatment Cost by Treatment Type
-- The finance team wants to compare costs across treatment types.
-- Return treatment type, number of treatments, and total treatment cost.
-------------------------------------------------------------------------------------------------------------------------------------------------
SELECT Treatment_Type, COUNT(*) AS treatment_count, SUM(Treatment_Cost) AS total_treatment_cost
FROM Treatments
GROUP BY Treatment_Type
ORDER BY total_treatment_cost DESC;

--Q24. Find Doctors Handling Highest Treatment Costs
-- Hospital management wants to compare the treatment costs handled by doctors.
-- Return doctor name and total treatment cost, highest first.
-------------------------------------------------------------------------------------------------------------------------------------------------
SELECT doc.Doctor_Name, SUM(t.Treatment_Cost) AS total_treatment_cost
FROM Doctors doc
JOIN Treatments t ON doc.Doctor_ID = t.Doctor_ID
GROUP BY doc.Doctor_ID, doc.Doctor_Name
ORDER BY total_treatment_cost DESC
LIMIT 10;

--Q25. Find Patients Receiving Multiple Treatment Types
-- The hospital wants to identify patients who received more than one type of treatment.
-- Return patient name and distinct treatment type count.
-------------------------------------------------------------------------------------------------------------------------------------------------
SELECT p.Patient_Name, COUNT(DISTINCT t.Treatment_Type) AS treatment_types
FROM Patients p
JOIN Treatments t ON p.Patient_ID = t.Patient_ID
GROUP BY p.Patient_ID, p.Patient_Name
HAVING COUNT(DISTINCT t.Treatment_Type) > 1
ORDER BY treatment_types DESC;

--BILLING--

--Q26. Find Total Billed Amount
-- The finance team wants to calculate the total amount billed to patients.
-- Return the total billed amount across all bills.
-------------------------------------------------------------------------------------------------------------------------------------------------
SELECT SUM(Total_Amount) AS total_billed_amount
FROM Billing;

--Q27. Find Total Amount Collected
-- The finance team wants to calculate the amount received through payment transactions.
-- Return the total amount collected.
-------------------------------------------------------------------------------------------------------------------------------------------------
SELECT SUM(Amount_Paid) AS total_collected_amount
FROM Payments;

--Q28. Find Pending Bills
-- The finance team wants to identify bills that are marked as pending.
-- Return patient name, bill amount, bill date, and payment status.
-------------------------------------------------------------------------------------------------------------------------------------------------
SELECT p.Patient_Name, b.Total_Amount, b.Bill_Date, b.Payment_Status
FROM Billing b
JOIN Patients p ON b.Patient_ID = p.Patient_ID
WHERE b.Payment_Status = 'Pending'
ORDER BY b.Total_Amount DESC;

--Q29. Find Monthly Billing Amount
-- The finance team wants to review billed amounts month by month.
-- Return billing month and total billed amount.
-------------------------------------------------------------------------------------------------------------------------------------------------
SELECT TO_CHAR(Bill_Date, '%Y-%m') AS billing_month, SUM(Total_Amount) AS monthly_billed_amount
FROM Billing
GROUP BY billing_month
ORDER BY billing_month;

--Q30. Find Patients with Highest Outstanding Balance
-- The finance team wants to follow up with patients who have the largest unpaid balances.
-- Return patient name and outstanding balance, highest first.
-------------------------------------------------------------------------------------------------------------------------------------------------
SELECT p.Patient_ID, p.Patient_Name,
       SUM(b.Total_Amount - COALESCE(pay.amount_paid, 0)) AS outstanding_balance
FROM Patients p
JOIN Billing b ON p.Patient_ID = b.Patient_ID
LEFT JOIN (
    SELECT Bill_ID, SUM(Amount_Paid) AS amount_paid
    FROM Payments
    GROUP BY Bill_ID
) pay ON b.Bill_ID = pay.Bill_ID
GROUP BY p.Patient_ID, p.Patient_Name
HAVING outstanding_balance > 0
ORDER BY outstanding_balance DESC
LIMIT 10; 








