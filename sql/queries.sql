--Select all students with a grade average above 85
SELECT * FROM Student WHERE Grade_Average > 85;

--Select all clubs with more than 25 students
SELECT * FROM Club WHERE Num_Of_Student > 25;

--Get some information of teachers with more than 5 years of experience
SELECT First_Name, Last_Name, Teacher_Phone, Teacher_Email FROM Teacher WHERE Years_Of_Experience > 5;

--Join and Nested Queries
--Find the names of the students who are enrolled in the ‘English’ course
SELECT S.First_Name, S.Last_Name
FROM Student S
JOIN Enrollment E ON S.Student_Id = E.Student_Id
JOIN Course C ON E.Course_Id = C.Course_Id
WHERE C.Course_Name = 'English';

--Find the names of the students who are not enrolled in any course
SELECT S.First_Name, S.Last_Name
FROM Student S
LEFT JOIN Enrollment E ON S.Student_Id = E.Student_Id
WHERE E.Course_Id IS NULL;

--Find the names of the students who have the highest grade average
SELECT S.First_Name, S.Last_Name,S.Grade_Average
FROM Student S
WHERE S.Grade_Average = (
    SELECT MAX(Grade_Average)
    FROM Student
);