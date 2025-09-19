-- student_records_db.sql
-- Complete relational schema for a Student Records system (MySQL / InnoDB)
-- Save as student_records_db.sql and run in MySQL.

-- 1) Database
CREATE DATABASE student_records
USE student_records;

-- 2) Departments (one-to-many with courses, instructors)
DROP TABLE IF EXISTS departments;
CREATE TABLE departments (
  department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  code VARCHAR(10) NOT NULL UNIQUE,
  building VARCHAR(100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3) Students
DROP TABLE IF EXISTS students;
CREATE TABLE students (
  student_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  student_number VARCHAR(20) NOT NULL UNIQUE,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  date_of_birth DATE NOT NULL,
  gender ENUM('M','F','Other') DEFAULT 'Other',
  email VARCHAR(150) UNIQUE,
  phone VARCHAR(30),
  enrollment_date DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- 4) Student  Addresses (one-to-one with students)

DROP TABLE IF EXISTS student_profiles;
CREATE TABLE student_addresses (
  student_id INT UNSIGNED PRIMARY KEY, -- one-to-one with students
  street VARCHAR(200),
  city VARCHAR(100),
  state VARCHAR(100),
  postal_code VARCHAR(20),
  country VARCHAR(100) DEFAULT 'Kenya',
  emergency_contact_name VARCHAR(100),
  emergency_contact_phone VARCHAR(30),
  FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert sample departments
INSERT INTO departments (name, code, building)
VALUES 
  ('Computer Science', 'CS', 'Tech Building'),
  ('Mathematics', 'MATH', 'Science Hall'),
  ('Physics', 'PHYS', 'Newton Block'),
  ('English Literature', 'ENG', 'Humanities Building'),
  ('Economics', 'ECON', 'Business Center');


-- Insert sample students
INSERT INTO students (student_number, first_name, last_name, date_of_birth, gender, email, phone, enrollment_date)
VALUES
  ('2025-0001', 'Alice', 'Johnson', '2002-05-10', 'F', 'alice.johnson@example.com', '0712345678', '2021-09-01'),
  ('2025-0002', 'Brian', 'Omondi', '2001-11-22', 'M', 'brian.omondi@example.com', '0723456789', '2021-09-01'),
  ('2025-0003', 'Catherine', 'Mutiso', '2003-02-15', 'F', 'catherine.mutiso@example.com', '0734567890', '2022-01-15'),
  ('2025-0004', 'David', 'Mwangi', '2000-08-30', 'M', 'david.mwangi@example.com', '0745678901', '2020-09-01'),
  ('2025-0005', 'Evelyn', 'Abdi', '2002-12-05', 'Other', 'evelyn.abdi@example.com', '0756789012', '2021-09-01');


-- Insert sample student addresses
INSERT INTO student_addresses (student_id, street, city, state, postal_code, country, emergency_contact_name, emergency_contact_phone)
VALUES
  (1, '123 Tech Ave', 'Nairobi', 'Nairobi County', '00100', 'Kenya', 'Mary Johnson', '0711223344'),
  (2, '45 Science Road', 'Kisumu', 'Kisumu County', '40100', 'Kenya', 'Peter Omondi', '0722334455'),
  (3, '78 River Lane', 'Mombasa', 'Mombasa County', '80100', 'Kenya', 'Samuel Mutiso', '0733445566'),
  (4, '90 Hillside St', 'Eldoret', 'Uasin Gishu', '30100', 'Kenya', 'Grace Mwangi', '0744556677'),
  (5, '12 Green Park', 'Garissa', 'Garissa County', '70100', 'Kenya', 'Fatuma Abdi', '0755667788');


