# High School Database Management System

**Authors:**  
Xiuyu Hu, Maurice Henriques, Roshan Subedi

---

## Project Overview

This project presents a complete database design and implementation for a
High School Database Management System. It demonstrates the full database
development lifecycle, from conceptual EER modeling to relational database
implementation and NoSQL integration.

The system models real-world school operations including students, teachers,
courses, enrollment, clubs, and academic performance tracking.

This project focuses on **database design, normalization, and query logic**
rather than application-level deployment.

---

## Key Features

- Conceptual EER model representing real-world business rules
- Fully normalized relational schema (Third Normal Form – 3NF)
- SQL implementation with primary keys and foreign key constraints
- Advanced SQL queries (JOIN, nested queries, set operators)
- Database views for reporting and analytics
- MongoDB collections with full CRUD operations
- Comparison of relational and document-based data modeling

---

## Technologies Used

- SQL (DDL, DML, Views, Set Operators)
- MongoDB (Collections, CRUD operations)
- ER / EER Modeling
- Relational Database Design and Normalization

---

## Database Design

### Core Entities

- **Student**
- **Teacher**
- **Course**
- **Enrollment**
- **School**
- **Club**
- **Club_Membership**

### Specialization

- **Course** is specialized into:
  - `Compulsory_Course`
  - `Elective_Course`

### Relationships

- One-to-Many:
  - School → Teacher
  - Teacher → Course
  - Student → Enrollment
- Many-to-Many:
  - Student ↔ Club (resolved using Club_Membership)

---

## Normalization

All relational tables are normalized to **Third Normal Form (3NF)**:

- **1NF:** Atomic attributes and primary keys
- **2NF:** No partial dependencies on composite keys
- **3NF:** No transitive dependencies between non-key attributes

This design minimizes redundancy and prevents update, insert, and delete
anomalies.

---

## SQL Implementation

The SQL implementation is organized as follows:

- `schema.sql` – table creation and constraints
- `inserts.sql` – sample data population
- `queries.sql` – select, join, and nested queries
- `views.sql` – reporting and analytical views
- `set-operations.sql` – INTERSECT and EXCEPT queries

---

## MongoDB Implementation

Selected entities are implemented as MongoDB collections to demonstrate
NoSQL data modeling and CRUD operations.

MongoDB scripts include:

- Collection creation
- Insert operations
- Update operations
- Delete operations
- Query examples

This highlights the differences between relational and document-based
database approaches.

---

## What I Learned

- Translating business requirements into a database schema
- Designing ER/EER models for complex systems
- Applying normalization to achieve 3NF
- Writing advanced SQL queries for real-world scenarios
- Designing database views for reporting
- Implementing CRUD operations in MongoDB
- Evaluating when to use SQL versus NoSQL solutions

---

## Notes

This project is intended for learning and demonstration purposes.
Scripts are designed to be readable and logically complete rather than
fully automated for deployment.
