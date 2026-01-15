-- Create the Student table
CREATE TABLE Student (
    Student_Id INT PRIMARY KEY,
    First_Name VARCHAR(50),
    Last_Name VARCHAR(50),
    Date_Of_Birth DATE,
    Phone_Number VARCHAR(15),
    Grade_Average DECIMAL(4,2)
);
-- Create the Club table
CREATE TABLE Club (
    Club_Id INT PRIMARY KEY,
    Club_Name VARCHAR(50),
    Num_Of_Student INT,
    Location VARCHAR(100)
);
-- Create the Club_Membership table
CREATE TABLE Club_Membership (
    Club_Id INT,
    Student_Id INT,
    Join_Date DATE,
    PRIMARY KEY (Club_Id, Student_Id),
    FOREIGN KEY (Club_Id) REFERENCES Club(Club_Id),
    FOREIGN KEY (Student_Id) REFERENCES Student(Student_Id)
);
-- Create the School table
CREATE TABLE School (
    School_Id INT PRIMARY KEY,
    School_Name VARCHAR(50),
    Address VARCHAR(100),
    Principal_Name VARCHAR(50)
);
-- Create the Course table
CREATE TABLE Course (
    Course_Id INT PRIMARY KEY,
    Course_Name VARCHAR(50),
    Average DECIMAL(4,2),
    Academic_Credit INT
);
-- Create the Teacher table
CREATE TABLE Teacher (
    Teacher_Id INT PRIMARY KEY,
    First_Name VARCHAR(50),
    Last_Name VARCHAR(50),
    Teacher_Phone VARCHAR(15),
    Teacher_Email VARCHAR(50),
    Years_Of_Experience INT,
    School_Id INT,
    Course_Id INT,
    FOREIGN KEY (School_Id) REFERENCES School(School_Id),
    FOREIGN KEY (Course_Id) REFERENCES Course(Course_Id)
);
-- Create the Compulsory_Course table
CREATE TABLE Compulsory_Course (
    CCourse_Id INT PRIMARY KEY,
    Description VARCHAR(100),
    Prerequisites VARCHAR(100),
    FOREIGN KEY (CCourse_Id) REFERENCES Course(Course_Id)
);
-- Create the Elective_Course table
CREATE TABLE Elective_Course (
    Ecourse_Id INT PRIMARY KEY,
    Recommended_Background VARCHAR(100),
    Career_Relevance VARCHAR(100),
    FOREIGN KEY (Ecourse_Id) REFERENCES Course(Course_Id)
);
-- Create the Enrollment table
CREATE TABLE Enrollment (
    Enrollment_Id INT PRIMARY KEY,
    Student_Id INT,
    Course_Id INT,
    Academic_Year INT,
    Semester INT,
    Grade_Level INT,
    FOREIGN KEY (Student_Id) REFERENCES Student(Student_Id),
    FOREIGN KEY (Course_Id) REFERENCES Course(Course_Id)
);