-- =========================
-- Set Operators
-- =========================

-- Students who are NOT enrolled in any club
SELECT
    First_Name,
    Last_Name
FROM Student

EXCEPT

SELECT
    s.First_Name,
    s.Last_Name
FROM Student s
JOIN Club_Membership c
    ON s.Student_Id = c.Student_Id;


-- Students who are in BOTH the Art Club and the Basketball Club
SELECT
    s.First_Name,
    s.Last_Name
FROM Student s
JOIN Club_Membership c
    ON s.Student_Id = c.Student_Id
JOIN Club n
    ON c.Club_Id = n.Club_Id
WHERE n.Club_Name = 'Art Club'

INTERSECT

SELECT
    s.First_Name,
    s.Last_Name
FROM Student s
JOIN Club_Membership c
    ON s.Student_Id = c.Student_Id
JOIN Club n
    ON c.Club_Id = n.Club_Id
WHERE n.Club_Name = 'Basketball Club';


-- Students who are enrolled in BOTH Calculus and Physics
SELECT
    s.First_Name,
    s.Last_Name
FROM Student s
JOIN Enrollment e
    ON s.Student_Id = e.Student_Id
JOIN Course c
    ON e.Course_Id = c.Course_Id
WHERE c.Course_Name = 'Calculus'

INTERSECT

SELECT
    s.First_Name,
    s.Last_Name
FROM Student s
JOIN Enrollment e
    ON s.Student_Id = e.Student_Id
JOIN Course c
    ON e.Course_Id = c.Course_Id
WHERE c.Course_Name = 'Physics';


-- Grade 12 students who are members of the Prom Committee Club
SELECT
    s.First_Name,
    s.Last_Name,
    e.Grade_Level
FROM Student s
JOIN Enrollment e
    ON s.Student_Id = e.Student_Id
WHERE e.Grade_Level = 12

INTERSECT

SELECT
    s.First_Name,
    s.Last_Name,
    12 AS Grade_Level
FROM Student s
JOIN Club_Membership c
    ON s.Student_Id = c.Student_Id
JOIN Club n
    ON c.Club_Id = n.Club_Id
WHERE n.Club_Name = 'Prom Committee';
