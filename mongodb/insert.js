// =========================
// Insert Documents
// =========================

// Clubs
db.clubs.insertMany([
  {
    Club_Id: 101,
    Club_Name: "Art Club",
    Num_Of_Students: 25,
    Location: "Room 102"
  },
  {
    Club_Id: 102,
    Club_Name: "Chess Club",
    Num_Of_Students: 27,
    Location: "Room 301"
  },
  {
    Club_Id: 103,
    Club_Name: "Literature Club",
    Num_Of_Students: 23,
    Location: "Room 301"
  }
]);


// Courses
db.courses.insertMany([
  {
    Course_Id: 301,
    Course_Name: "English",
    Average: 3.5,
    Academic_Credit: 4
  },
  {
    Course_Id: 321,
    Course_Name: "History",
    Average: 2.0,
    Academic_Credit: 3
  },
  {
    Course_Id: 341,
    Course_Name: "Mathematics",
    Average: 3.8,
    Academic_Credit: 4
  },
  {
    Course_Id: 361,
    Course_Name: "Science",
    Average: 3.2,
    Academic_Credit: 3
  },
  {
    Course_Id: 381,
    Course_Name: "Computer Science",
    Average: 4.0,
    Academic_Credit: 4
  }
]);


// School
db.schools.insertOne({
  School_Id: 201,
  School_Name: "Red Maple Secondary School",
  Address: "456 Main St",
  Principal_Name: "Peter Brown"
});


// Students
db.students.insertMany([
  {
    Student_Id: 1001,
    First_Name: "John",
    Last_Name: "Smith",
    Date_Of_Birth: "2001-02-02",
    Phone_Number: "2895678901",
    Grade_Average: 85.0
  },
  {
    Student_Id: 1002,
    First_Name: "Ryan",
    Last_Name: "Ronalds",
    Date_Of_Birth: "2002-12-02",
    Phone_Number: "4857693958",
    Grade_Average: 79.0
  },
  {
    Student_Id: 1003,
    First_Name: "Kevin",
    Last_Name: "Hart",
    Date_Of_Birth: "2001-01-22",
    Phone_Number: "9495867384",
    Grade_Average: 76.0
  }
]);


// Teachers
db.teachers.insertMany([
  {
    Teacher_Id: 401,
    First_Name: "Emily",
    Last_Name: "Johnson",
    Teacher_Phone: "2899529012",
    Teacher_Email: "emily.johnson@example.com",
    Years_Of_Experience: 5,
    School_Id: 201,
    Course_Id: 301
  },
  {
    Teacher_Id: 405,
    First_Name: "Dan",
    Last_Name: "Zen",
    Teacher_Phone: "2899529016",
    Teacher_Email: "dan.zen@example.com",
    Years_Of_Experience: 10,
    School_Id: 201,
    Course_Id: 305
  }
]);