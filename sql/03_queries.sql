USE research_lab_manager;

-- ============================================================
-- Research Lab Manager - Core Query File
-- File: sql/03_queries.sql
-- Purpose: Store reusable SQL queries for Deliverable 3 demo,
--          reporting, validation, and application development.
-- ============================================================


-- ============================================================
-- 1. PROJECT AND MEMBER MANAGEMENT
-- ============================================================

-- 1.1 List all lab members with subtype classification.
SELECT
    lm.MID,
    lm.Name,
    lm.Join_Date,
    CASE
        WHEN s.MID IS NOT NULL THEN 'Student'
        WHEN f.MID IS NOT NULL THEN 'Faculty'
        WHEN c.MID IS NOT NULL THEN 'Collaborator'
        ELSE 'Unknown'
    END AS Member_Type
FROM Lab_Member lm
LEFT JOIN Student s ON lm.MID = s.MID
LEFT JOIN Faculty f ON lm.MID = f.MID
LEFT JOIN Collaborator c ON lm.MID = c.MID
ORDER BY lm.MID;


-- 1.2 Search for one member by member ID.
SELECT
    lm.MID,
    lm.Name,
    lm.Join_Date,
    s.SID,
    s.Level,
    s.Major,
    f.Department,
    c.Affiliation,
    c.CV
FROM Lab_Member lm
LEFT JOIN Student s ON lm.MID = s.MID
LEFT JOIN Faculty f ON lm.MID = f.MID
LEFT JOIN Collaborator c ON lm.MID = c.MID
WHERE lm.MID = 5;


-- 1.3 List all projects with their faculty leader.
SELECT
    p.PID,
    p.Title,
    p.Start_Date,
    p.End_Date,
    p.Planned_Duration,
    p.Status,
    p.LeaderMID,
    lm.Name AS Leader_Name
FROM Project p
JOIN Faculty f ON p.LeaderMID = f.MID
JOIN Lab_Member lm ON f.MID = lm.MID
ORDER BY p.PID;


-- 1.4 Display the status of a project.
SELECT
    p.PID,
    p.Title,
    p.Status,
    p.Start_Date,
    p.End_Date,
    p.Planned_Duration,
    lm.Name AS Leader_Name
FROM Project p
JOIN Lab_Member lm ON p.LeaderMID = lm.MID
WHERE p.PID = 101;


-- 1.5 Show members who worked on projects funded by a given grant.
SELECT
    g.GID,
    g.Agency,
    p.PID,
    p.Title AS Project_Title,
    lm.MID,
    lm.Name AS Member_Name,
    w.Role,
    w.Hours
FROM Grant_Table g
JOIN Project p ON g.PID = p.PID
JOIN Works w ON p.PID = w.PID
JOIN Lab_Member lm ON w.MID = lm.MID
WHERE g.GID = 201
ORDER BY lm.Name;


-- 1.6 Show mentorship relations among members who worked on the same project.
SELECT DISTINCT
    p.PID,
    p.Title AS Project_Title,
    mentor.MID AS MentorMID,
    mentor.Name AS Mentor_Name,
    mentee.MID AS MenteeMID,
    mentee.Name AS Mentee_Name,
    m.Start_Date,
    m.End_Date
FROM Mentors m
JOIN Lab_Member mentor ON m.MentorMID = mentor.MID
JOIN Lab_Member mentee ON m.MenteeMID = mentee.MID
JOIN Works wm ON m.MentorMID = wm.MID
JOIN Works we ON m.MenteeMID = we.MID
JOIN Project p ON wm.PID = p.PID AND we.PID = p.PID
ORDER BY p.PID, mentor.Name, mentee.Name;


-- ============================================================
-- 2. EQUIPMENT USAGE TRACKING
-- ============================================================

-- 2.1 List all equipment.
SELECT
    EID,
    Name,
    Type,
    Manual
FROM Equipment
ORDER BY EID;


-- 2.2 Show all devices for a piece of equipment.
SELECT
    e.EID,
    e.Name AS Equipment_Name,
    e.Type,
    d.DID,
    d.Status,
    d.Purch_Date
FROM Equipment e
JOIN Device d ON e.EID = d.EID
WHERE e.EID = 301
ORDER BY d.DID;


-- 2.3 Show status of a piece of equipment.
SELECT
    e.EID,
    e.Name AS Equipment_Name,
    e.Type,
    d.DID,
    d.Status AS Device_Status,
    d.Purch_Date
FROM Equipment e
JOIN Device d ON e.EID = d.EID
WHERE e.EID = 301
ORDER BY d.DID;


-- 2.4 Show all active device usage records.
SELECT
    iu.EID,
    iu.DID,
    e.Name AS Equipment_Name,
    lm.MID,
    lm.Name AS Member_Name,
    iu.Start_Date,
    iu.End_Date,
    iu.Purpose
FROM Is_Used iu
JOIN Equipment e ON iu.EID = e.EID
JOIN Lab_Member lm ON iu.MID = lm.MID
WHERE iu.End_Date IS NULL
ORDER BY iu.EID, iu.DID, lm.Name;


-- 2.5 Show members currently using a given piece of equipment and the projects they are working on.
SELECT DISTINCT
    e.EID,
    e.Name AS Equipment_Name,
    d.DID,
    lm.MID,
    lm.Name AS Member_Name,
    p.PID,
    p.Title AS Project_Title,
    w.Role,
    iu.Start_Date AS Usage_Start_Date,
    iu.Purpose
FROM Equipment e
JOIN Device d ON e.EID = d.EID
JOIN Is_Used iu ON d.EID = iu.EID AND d.DID = iu.DID
JOIN Lab_Member lm ON iu.MID = lm.MID
JOIN Works w ON lm.MID = w.MID
JOIN Project p ON w.PID = p.PID
WHERE e.EID = 301
  AND iu.End_Date IS NULL
ORDER BY d.DID, lm.Name, p.PID;


-- 2.6 Count current active users for a specific device.
-- This supports the rule that a device cannot be used by more than three members simultaneously.
SELECT
    EID,
    DID,
    COUNT(*) AS Active_User_Count
FROM Is_Used
WHERE EID = 301
  AND DID = 1
  AND End_Date IS NULL
GROUP BY EID, DID;


-- ============================================================
-- 3. GRANT AND PUBLICATION REPORTING
-- ============================================================

-- 3.1 List the top 5 projects ranked by total grant funding.
SELECT
    p.PID,
    p.Title,
    SUM(g.Budget) AS Total_Funding
FROM Project p
JOIN Grant_Table g ON p.PID = g.PID
GROUP BY p.PID, p.Title
ORDER BY Total_Funding DESC
LIMIT 5;


-- 3.2 Find the mentor(s) whose mentees collectively produced the largest number of publications.
WITH MentorPublicationCounts AS (
    SELECT
        m.MentorMID,
        mentor.Name AS Mentor_Name,
        COUNT(DISTINCT pub.PubID) AS Mentee_Publication_Count
    FROM Mentors m
    JOIN Lab_Member mentor ON m.MentorMID = mentor.MID
    JOIN Publishes pub ON m.MenteeMID = pub.MID
    GROUP BY m.MentorMID, mentor.Name
),
MaxCount AS (
    SELECT MAX(Mentee_Publication_Count) AS Max_Publications
    FROM MentorPublicationCounts
)
SELECT
    mpc.MentorMID,
    mpc.Mentor_Name,
    mpc.Mentee_Publication_Count
FROM MentorPublicationCounts mpc
JOIN MaxCount mc
  ON mpc.Mentee_Publication_Count = mc.Max_Publications;


-- 3.3 Calculate total number of student publications per major and publication year.
SELECT
    s.Major,
    YEAR(p.Pub_Date) AS Publication_Year,
    COUNT(DISTINCT p.PubID) AS Total_Publications
FROM Student s
JOIN Publishes pub ON s.MID = pub.MID
JOIN Publication p ON pub.PubID = p.PubID
GROUP BY s.Major, YEAR(p.Pub_Date)
ORDER BY Publication_Year, s.Major;


-- 3.4 Given a date X, find projects that ended before X and the number of grants that funded each project.
-- Sample date used here: 2024-01-01
SELECT
    p.PID,
    p.Title,
    p.End_Date,
    COUNT(g.GID) AS Number_Of_Grants
FROM Project p
LEFT JOIN Grant_Table g ON p.PID = g.PID
WHERE p.End_Date < '2024-01-01'
GROUP BY p.PID, p.Title, p.End_Date
ORDER BY p.End_Date;


-- 3.5 Find the three most productive years in terms of publications produced by students.
SELECT
    YEAR(p.Pub_Date) AS Publication_Year,
    COUNT(DISTINCT p.PubID) AS Student_Publication_Count
FROM Student s
JOIN Publishes pub ON s.MID = pub.MID
JOIN Publication p ON pub.PubID = p.PubID
GROUP BY YEAR(p.Pub_Date)
ORDER BY Student_Publication_Count DESC, Publication_Year DESC
LIMIT 3;


-- ============================================================
-- 4. VALIDATION QUERIES
-- ============================================================

-- 4.1 Validate row counts for all tables.
SELECT 'Lab_Member' AS TableName, COUNT(*) AS Row_Count FROM Lab_Member
UNION ALL
SELECT 'Student', COUNT(*) FROM Student
UNION ALL
SELECT 'Faculty', COUNT(*) FROM Faculty
UNION ALL
SELECT 'Collaborator', COUNT(*) FROM Collaborator
UNION ALL
SELECT 'Project', COUNT(*) FROM Project
UNION ALL
SELECT 'Grant_Table', COUNT(*) FROM Grant_Table
UNION ALL
SELECT 'Equipment', COUNT(*) FROM Equipment
UNION ALL
SELECT 'Device', COUNT(*) FROM Device
UNION ALL
SELECT 'Publication', COUNT(*) FROM Publication
UNION ALL
SELECT 'Works', COUNT(*) FROM Works
UNION ALL
SELECT 'Publishes', COUNT(*) FROM Publishes
UNION ALL
SELECT 'Is_Used', COUNT(*) FROM Is_Used
UNION ALL
SELECT 'Mentors', COUNT(*) FROM Mentors;


-- 4.2 Check for devices with more than three active users.
-- Expected result: no rows.
SELECT
    EID,
    DID,
    COUNT(*) AS Active_User_Count
FROM Is_Used
WHERE End_Date IS NULL
GROUP BY EID, DID
HAVING COUNT(*) > 3;


-- 4.3 Check for projects without a faculty leader.
-- Expected result: no rows.
SELECT
    p.PID,
    p.Title
FROM Project p
LEFT JOIN Faculty f ON p.LeaderMID = f.MID
WHERE f.MID IS NULL;


-- 4.4 Check for publications without authors.
-- Expected result: no rows.
SELECT
    p.PubID,
    p.Title
FROM Publication p
LEFT JOIN Publishes pub ON p.PubID = pub.PubID
WHERE pub.PubID IS NULL;


-- 4.5 Check for lab members with no project assignment.
-- Expected result: no rows if every member works on at least one project.
SELECT
    lm.MID,
    lm.Name
FROM Lab_Member lm
LEFT JOIN Works w ON lm.MID = w.MID
WHERE w.MID IS NULL;
