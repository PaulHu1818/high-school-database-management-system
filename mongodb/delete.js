// =========================
// Delete Operations
// =========================

// Delete a specific student
db.students.deleteOne(
  { Student_Id: 1005 }
);

// Delete a specific club
db.clubs.deleteOne(
  { Club_Id: 102 }
);

// Delete students with grade average less than 70
db.students.deleteMany(
  { Grade_Average: { $lt: 70 } }
);

// Delete teachers with less than 3 years of experience
db.teachers.deleteMany(
  { Years_Of_Experience: { $lt: 3 } }
);