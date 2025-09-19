-- File: clinic_booking_system.sql

-- 1. Create the database
CREATE DATABASE IF NOT EXISTS clinic_booking_system;
USE clinic_booking_system;

-- 2. Departments (to categorize doctors)
CREATE TABLE departments (
  department_id   INT AUTO_INCREMENT PRIMARY KEY,
  name            VARCHAR(100)  NOT NULL UNIQUE,
  location        VARCHAR(100)  NOT NULL
);

-- 3. Doctors
CREATE TABLE doctors (
  doctor_id     INT AUTO_INCREMENT PRIMARY KEY,
  first_name    VARCHAR(50)  NOT NULL,
  last_name     VARCHAR(50)  NOT NULL,
  specialty     VARCHAR(100) NOT NULL,
  email         VARCHAR(100) NOT NULL UNIQUE,
  phone         VARCHAR(20)  NOT NULL UNIQUE
);

-- 4. Many-to‐Many: Doctors ↔ Departments
CREATE TABLE doctor_departments (
  doctor_id     INT NOT NULL,
  department_id INT NOT NULL,
  PRIMARY KEY (doctor_id, department_id),
  FOREIGN KEY (doctor_id)     REFERENCES doctors(doctor_id)     ON DELETE CASCADE,
  FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE CASCADE
);

-- 5. Patients
CREATE TABLE patients (
  patient_id   INT AUTO_INCREMENT PRIMARY KEY,
  first_name   VARCHAR(50)   NOT NULL,
  last_name    VARCHAR(50)   NOT NULL,
  birth_date   DATE          NOT NULL,
  email        VARCHAR(100)  NOT NULL UNIQUE,
  phone        VARCHAR(20)   NOT NULL UNIQUE
);

-- 6. Appointments (One‐to‐Many: Patients → Appointments, Doctors → Appointments)
CREATE TABLE appointments (
  appointment_id       INT AUTO_INCREMENT PRIMARY KEY,
  patient_id           INT NOT NULL,
  doctor_id            INT NOT NULL,
  appointment_datetime DATETIME   NOT NULL,
  status               ENUM('Scheduled','Completed','Cancelled') NOT NULL DEFAULT 'Scheduled',
  notes                TEXT,
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
  FOREIGN KEY (doctor_id)  REFERENCES doctors(doctor_id)
);

-- 7. Payments (One‐to‐One with Appointments)
CREATE TABLE payments (
  payment_id     INT AUTO_INCREMENT PRIMARY KEY,
  appointment_id INT NOT NULL UNIQUE,
  amount         DECIMAL(10,2) NOT NULL,
  payment_date   DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  method         ENUM('Cash','Credit Card','Insurance') NOT NULL,
  FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id) ON DELETE CASCADE
);
