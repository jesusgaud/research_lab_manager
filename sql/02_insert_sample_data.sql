USE research_lab_manager;

INSERT INTO Lab_Member (MID, Name, Join_Date) VALUES
(1, 'Dr. Elena Martinez', '2021-01-10'),
(2, 'Dr. Robert Chen', '2020-08-15'),
(3, 'Dr. Aisha Patel', '2022-02-01'),
(4, 'Dr. Michael Brown', '2019-09-01'),
(5, 'Sophia Lee', '2023-01-20'),
(6, 'Daniel Kim', '2023-02-12'),
(7, 'Maya Johnson', '2022-09-05'),
(8, 'Ethan Davis', '2024-01-15'),
(9, 'Olivia Garcia', '2023-08-18'),
(10, 'Noah Wilson', '2022-11-11'),
(11, 'Isabella Moore', '2024-02-05'),
(12, 'Liam Anderson', '2021-06-14'),
(13, 'Dr. Priya Nair', '2022-05-30'),
(14, 'Carlos Rivera', '2021-10-25'),
(15, 'Mei Zhang', '2020-12-03');

INSERT INTO Faculty (MID, Department) VALUES
(1, 'Computer Science'),
(2, 'Data Science'),
(3, 'Biomedical Engineering'),
(4, 'Information Systems');

INSERT INTO Student (MID, SID, Level, Major) VALUES
(5, 'S1001', 'graduate', 'Data Science'),
(6, 'S1002', 'senior', 'Computer Science'),
(7, 'S1003', 'graduate', 'Biomedical Engineering'),
(8, 'S1004', 'junior', 'Information Systems'),
(9, 'S1005', 'graduate', 'Data Science'),
(10, 'S1006', 'senior', 'Computer Science'),
(11, 'S1007', 'graduate', 'Biomedical Engineering');

INSERT INTO Collaborator (MID, Affiliation, CV) VALUES
(12, 'NJIT Research Computing Lab', 'Specialist in high-performance computing and research systems.'),
(13, 'University Medical Center', 'Research collaborator focused on clinical data analysis.'),
(14, 'Industry AI Consortium', 'External collaborator specializing in applied machine learning.'),
(15, 'Regional Data Innovation Center', 'Collaborator focused on data engineering and analytics.');

INSERT INTO Project (PID, Title, Start_Date, End_Date, Planned_Duration, Status, LeaderMID) VALUES
(101, 'AI-Based Research Data Quality System', '2023-01-01', NULL, 24, 'active', 1),
(102, 'Biomedical Imaging Analytics', '2022-06-01', '2024-05-31', 24, 'completed', 3),
(103, 'Cloud Infrastructure for Research Labs', '2023-03-15', NULL, 18, 'active', 2),
(104, 'Student Publication Tracking Platform', '2021-09-01', '2023-12-31', 28, 'completed', 4),
(105, 'Equipment Usage Monitoring System', '2024-01-10', NULL, 12, 'active', 2),
(106, 'Grant Reporting Automation', '2022-01-01', '2023-08-30', 20, 'completed', 1),
(107, 'Mentorship Network Analysis', '2024-02-01', NULL, 18, 'paused', 4),
(108, 'Secure Lab Data Repository', '2023-07-01', NULL, 24, 'active', 3);

INSERT INTO Grant_Table (GID, Agency, Budget, Start_Date, Exp_Duration, PID) VALUES
(201, 'National Science Foundation', 250000.00, '2023-01-15', 24, 101),
(202, 'National Institutes of Health', 300000.00, '2022-06-15', 24, 102),
(203, 'Department of Energy', 180000.00, '2023-04-01', 18, 103),
(204, 'State Research Innovation Fund', 95000.00, '2021-10-01', 28, 104),
(205, 'National Science Foundation', 150000.00, '2024-01-20', 12, 105),
(206, 'Industry Research Partnership', 125000.00, '2022-02-01', 20, 106);

INSERT INTO Equipment (EID, Name, Type, Manual) VALUES
(301, 'GPU Workstation Cluster', 'Computing', 'Manual for GPU workstation cluster usage.'),
(302, 'Microscope System', 'Imaging', 'Manual for microscope calibration and operation.'),
(303, '3D Printer', 'Manufacturing', 'Manual for 3D printer setup and safety.'),
(304, 'Data Storage Server', 'Storage', 'Manual for storage access and backup procedures.'),
(305, 'Sensor Testing Kit', 'Testing', 'Manual for sensor calibration and experiments.');

INSERT INTO Device (EID, DID, Status, Purch_Date) VALUES
(301, 1, 'in use', '2022-03-01'),
(301, 2, 'available', '2022-03-01'),
(302, 1, 'in use', '2021-07-15'),
(302, 2, 'available', '2021-07-15'),
(303, 1, 'available', '2023-05-20'),
(303, 2, 'retired', '2020-11-10'),
(304, 1, 'in use', '2022-12-05'),
(304, 2, 'available', '2023-01-10'),
(305, 1, 'in use', '2024-02-12'),
(305, 2, 'available', '2024-02-12');

INSERT INTO Publication (PubID, Title, Pub_Date, Venue, DOI) VALUES
(401, 'Improving Research Data Quality with AI', '2023-09-15', 'Journal of Data Systems', '10.1000/rlm401'),
(402, 'Biomedical Image Segmentation Methods', '2023-11-10', 'Biomedical Computing Review', '10.1000/rlm402'),
(403, 'Cloud Platforms for University Research Labs', '2024-03-20', 'Cloud Research Conference', '10.1000/rlm403'),
(404, 'Tracking Student Publications in Research Groups', '2022-10-05', 'Education Data Journal', '10.1000/rlm404'),
(405, 'Equipment Usage Analytics for Shared Labs', '2024-04-12', 'Lab Systems Conference', '10.1000/rlm405'),
(406, 'Automating Grant Reporting Workflows', '2023-06-18', 'Research Administration Review', '10.1000/rlm406'),
(407, 'Mentorship Networks in Research Environments', '2024-05-01', 'Academic Collaboration Journal', '10.1000/rlm407'),
(408, 'Secure Storage for Research Data', '2024-01-25', 'Data Security Symposium', '10.1000/rlm408'),
(409, 'Student Research Productivity Trends', '2023-12-01', 'Higher Education Analytics', '10.1000/rlm409'),
(410, 'Practical Database Systems for Research Labs', '2022-08-15', 'Database Practice Forum', '10.1000/rlm410');

INSERT INTO Works (MID, PID, Hours, Role) VALUES
(1, 101, 5.00, 'Faculty Lead'),
(5, 101, 12.00, 'Graduate Research Assistant'),
(6, 101, 8.00, 'Data Analyst'),
(14, 101, 6.00, 'External AI Advisor'),
(3, 102, 5.00, 'Faculty Lead'),
(7, 102, 10.00, 'Imaging Research Assistant'),
(11, 102, 7.00, 'Biomedical Data Analyst'),
(13, 102, 6.00, 'Clinical Collaborator'),
(2, 103, 5.00, 'Faculty Lead'),
(8, 103, 9.00, 'Cloud Systems Assistant'),
(12, 103, 8.00, 'Infrastructure Specialist'),
(4, 104, 5.00, 'Faculty Lead'),
(9, 104, 10.00, 'Publication Data Analyst'),
(10, 104, 8.00, 'Application Tester'),
(2, 105, 5.00, 'Faculty Lead'),
(6, 105, 7.00, 'Equipment Data Assistant'),
(15, 105, 6.00, 'Data Engineering Collaborator'),
(1, 106, 5.00, 'Faculty Lead'),
(5, 106, 8.00, 'Grant Data Analyst'),
(12, 106, 6.00, 'Reporting Systems Advisor'),
(4, 107, 5.00, 'Faculty Lead'),
(9, 107, 8.00, 'Mentorship Data Analyst'),
(14, 107, 5.00, 'Network Analysis Advisor'),
(3, 108, 5.00, 'Faculty Lead'),
(7, 108, 9.00, 'Security Research Assistant'),
(15, 108, 7.00, 'Repository Engineer');

INSERT INTO Publishes (MID, PubID) VALUES
(1, 401),
(5, 401),
(6, 401),
(3, 402),
(7, 402),
(11, 402),
(2, 403),
(8, 403),
(12, 403),
(4, 404),
(9, 404),
(10, 404),
(2, 405),
(6, 405),
(15, 405),
(1, 406),
(5, 406),
(12, 406),
(4, 407),
(9, 407),
(14, 407),
(3, 408),
(7, 408),
(15, 408),
(9, 409),
(10, 409),
(5, 410),
(6, 410),
(12, 410);

INSERT INTO Is_Used (EID, DID, MID, Start_Date, End_Date, Purpose) VALUES
(301, 1, 5, '2024-04-01', NULL, 'Training AI data quality model'),
(301, 1, 6, '2024-04-03', NULL, 'Running model evaluation scripts'),
(301, 1, 14, '2024-04-05', NULL, 'Testing external AI workflow'),
(302, 1, 7, '2024-03-15', NULL, 'Biomedical image capture'),
(302, 1, 11, '2024-03-20', NULL, 'Image quality review'),
(304, 1, 8, '2024-04-10', NULL, 'Cloud storage testing'),
(304, 1, 12, '2024-04-12', NULL, 'Backup procedure validation'),
(305, 1, 15, '2024-04-20', NULL, 'Sensor data engineering'),
(305, 1, 6, '2024-04-22', NULL, 'Equipment monitoring test'),
(303, 1, 10, '2023-09-01', '2023-09-15', 'Prototype casing print'),
(303, 1, 9, '2023-10-01', '2023-10-12', 'Research prototype revision'),
(302, 2, 13, '2023-06-01', '2023-06-10', 'Clinical image review'),
(304, 2, 5, '2023-08-01', '2023-08-30', 'Grant reporting data storage'),
(301, 2, 7, '2023-09-05', '2023-09-25', 'Secure repository test'),
(305, 2, 8, '2023-11-01', '2023-11-14', 'Sensor experiment');

INSERT INTO Mentors (MentorMID, MenteeMID, Start_Date, End_Date) VALUES
(1, 5, '2023-01-20', NULL),
(1, 6, '2023-02-12', NULL),
(3, 7, '2022-09-05', NULL),
(3, 11, '2024-02-05', NULL),
(2, 8, '2024-01-15', NULL),
(4, 9, '2023-08-18', NULL),
(4, 10, '2022-11-11', NULL),
(12, 15, '2021-01-10', NULL);

SELECT 'Sample data inserted successfully.' AS Status;
