-- =========================
-- Academic Performance Views
-- =========================

CREATE VIEW Honour_Roll AS
SELECT
    First_Name,
    Last_Name,
    Grade_Average
FROM Student
WHERE Grade_Average >= 80;


CREATE VIEW Honour_Roll_Distinction AS
SELECT
    First_Name,
    Last_Name,
    Grade_Average
FROM Student
WHERE Grade_Average >= 90;


-- =========================
-- Teacher Experience Views
-- =========================

CREATE VIEW Experienced_Teacher AS
SELECT
    First_Name,
    Last_Name,
    Years_Of_Experience
FROM Teacher
WHERE Years_Of_Experience >= 10;


-- =========================
-- Club Analytics Views
-- =========================

CREATE VIEW Popular_Clubs AS
SELECT
    Club_Name
FROM Club
WHERE Num_Of_Student >= 20;


-- =========================
-- Student Grade-Level Views
-- =========================

CREATE VIEW Freshmans AS
SELECT
    s.First_Name,
    s.Last_Name,
    e.Grade_Level
FROM Student s
JOIN Enrollment e
    ON s.Student_Id = e.Student_Id
WHERE e.Grade_Level = 9;


CREATE VIEW Sophomores AS
SELECT
    s.First_Name,
    s.Last_Name,
    e.Grade_Level
FROM Student s
JOIN Enrollment e
    ON s.Student_Id = e.Student_Id
WHERE e.Grade_Level = 10;


CREATE VIEW Juniors AS
SELECT
    s.First_Name,
    s.Last_Name,
    e.Grade_Level
FROM Student s
JOIN Enrollment e
    ON s.Student_Id = e.Student_Id
WHERE e.Grade_Level = 11;


CREATE VIEW Seniors AS
SELECT
    s.First_Name,
    s.Last_Name,
    e.Grade_Level
FROM Student s
JOIN Enrollment e
    ON s.Student_Id = e.Student_Id
WHERE e.Grade_Level = 12;