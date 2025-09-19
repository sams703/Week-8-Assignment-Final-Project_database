# Student Records Database Management System

## 📌 Overview
This project is a **relational database management system (RDBMS)** implemented in **MySQL**.  
It models a **Student Records System**, capturing details such as departments students, student_addresses.

The database schema demonstrates:
- Well-structured tables
- Proper constraints (`PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, `UNIQUE`)
- Various relationships:
  - **One-to-One** → `students` ↔ `student_profiles`
  - **One-to-Many** → `departments` → `courses`, `instructors`
  

## 🎯 Objectives
- Apply **database design principles**.
- Implement **normalization** for efficiency and data integrity.
- Demonstrate **relationships** and **referential constraints**.
- Provide a schema that can support a real-world academic records system.

---

## 📂 Deliverables
- `student_records_db.sql` → contains all SQL statements:
  - `CREATE DATABASE`
  - `CREATE TABLE`
  - Relationship constraints
  - Views and helpful indexes

---

## 🛠️ Database Structure

### Main Entities
1. **Departments**
   - Stores academic departments (e.g., Computer Science).
2. **Students**
   - Basic student info (name, DOB, enrollment status).
3. **Student_addresses**
   - Extended info (address, emergency contacts) → one-to-one with `students`.


## 🔑 Relationships
Departments (1) ────< (Many) Students (1) ──── (1) Student_Addresses


## 🚀 Setup Instructions

1. Open MySQL (Workbench or CLI).
2. Run the script:
   ```sql
   SOURCE student_records_db.sql;
