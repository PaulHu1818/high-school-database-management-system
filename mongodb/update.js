// =========================
// Update Operations
// =========================

// Update phone number for a specific student
db.students.updateOne(
  { Student_Id: 1002 },
  { $set: { Phone_Number: "1234567890" } }
);

// Increment years of experience for a teacher
db.teachers.updateOne(
  { Teacher_Id: 403 },
  { $inc: { Years_Of_Experience: 1 } }
);

// Update club location
db.clubs.updateMany(
  { Location: "Room 301" },
  { $set: { Location: "Room 202" } }
);

// Increase grade average for all students
db.students.updateMany(
  {},
  { $inc: { Grade_Average: 5 } }
);