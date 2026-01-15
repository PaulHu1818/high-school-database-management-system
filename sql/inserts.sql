-- Insert into Student table
INSERT INTO Student (Student_Id, First_Name, Last_Name, Date_Of_Birth, Phone_Number, Grade_Average)
VALUES (1001, 'John', 'Smith', '2001-02-02', '2895678901', 85.00),
       (1002, 'Ryan', 'Ronalds', '2002-12-02', '4857693958', 79.00),
       (1003, 'Kevin', 'Hart', '2001-01-22', '9495867384', 76.00),
       (1004, 'Rich', 'Smith', '2001-12-02', '8576039429', 92.00),
       (1005, 'Kiran', 'Rana', '2001-03-12', '1947597938', 75.00),
       (1006, 'Emma', 'Watson', '2003-05-15', '2894567890', 88.50),
       (1007, 'Michael', 'Johnson', '2002-07-20', '4161234567', 82.00),
       (1008, 'Sophia', 'Lee', '2003-03-28', '6479876543', 79.80),
       (1009, 'Daniel', 'Garcia', '2002-09-10', '9053456789', 87.20),
       (1010, 'Olivia', 'Martinez', '2003-01-05', '2897654321', 94.75),
       (1011, 'William', 'Brown', '2002-11-18', '9052345678', 81.30);

-- Insert into Club table
INSERT INTO Club (Club_Id, Club_Name, Num_Of_Student, Location)
VALUES (101, 'Art Club', 30, 'Room 102'),
       (102, 'Chess Club', 27, 'Room 301'),
       (103, 'Literature Club', 23, 'Room 401');

-- Insert into School table
INSERT INTO School (School_Id, School_Name, Address, Principal_Name)
VALUES (201, 'Red Maple Secondary School', '456 Main St', 'Peter Brown'),
       (202, 'Blue Oak Secondary School', '789 Main St', 'John Doe'),
       (203, 'Green Pine Secondary School', '123 Main St', 'Jane Smith');

-- Insert into Course table
INSERT INTO Course (Course_Id, Course_Name, Average, Academic_Credit)
VALUES (301, 'English', 3.5, 4),
       (321, 'History', 3.0, 3),
       (331, 'Music', 3.2, 3),
       (341, 'Dance', 3.3, 3),
       (306, 'Physics', 3.6, 4),
       (307, 'Chemistry', 3.7, 4);

-- Insert into Teacher table
INSERT INTO Teacher (Teacher_Id, First_Name, Last_Name, Teacher_Phone, Teacher_Email, Years_Of_Experience, School_Id, Course_Id)
VALUES (401, 'Emily', 'Johnson', '2899529012', 'emily.johnson@gmail.com', 5, 201, 301),
       (406, 'Alice', 'Williams', '2899529017', 'alice.williams@gmail.com', 6, 202, 306),
       (407, 'David', 'Taylor', '2899529018', 'david.taylor@gmail.com', 7, 203, 307);

-- Insert into Compulsory_Course table
INSERT INTO Compulsory_Course (CCourse_Id, Description, Prerequisites)
VALUES (301, 'Advanced English Course', 'English 101'),
       (306, 'Advanced Physics Course', 'Physics 101'),
       (307, 'Advanced Chemistry Course', 'Chemistry 101');

-- Insert into Elective_Course table
INSERT INTO Elective_Course (Ecourse_Id, Recommended_Background, Career_Relevance)
VALUES (321, 'Intermediate History Knowledge', 'Journalism, Literature, Education'),
       (331, 'Music Appreciation', 'Pianist, Singer'),
       (341, 'Dance Art', 'Actor, Dancer');

-- Insert into Enrollment table
INSERT INTO Enrollment (Enrollment_Id, Student_Id, Course_Id, Academic_Year, Semester, Grade_Level)
VALUES (701, 1001, 301, 2023, 2, 11),
       (704, 1004, 306, 2024, 1, 12),
       (705, 1005, 307, 2024, 1, 12);

-- Insert into Club_Membership table
INSERT INTO Club_Membership (Club_Id, Student_Id, Join_Date)
VALUES (101, 1001, '2023-02-01'),
       (102, 1006, '2023-01-01'),
       (103, 1008, '2023-02-08');