1. Create Database

CREATE DATABASE hospital_db;
USE hospital_db;


2. Create Tables


-- Patients Table
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50)
);



-- Doctors Table
CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialty VARCHAR(50)
);



-- Appointments Table
CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),     -- Completed, Cancelled, No-Show
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);




-- Treatments Table
CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY,
    appointment_id INT,
    treatment_type VARCHAR(100),
    cost DECIMAL(10,2),
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);




-- Billing Table
CREATE TABLE billing (
    bill_id INT PRIMARY KEY,
    treatment_id INT,
    payment_status VARCHAR(20),  -- Paid, Pending
    FOREIGN KEY (treatment_id) REFERENCES treatments(treatment_id)
);



3. Insert Sample Data




INSERT INTO patients VALUES
(1, 'Rohit Sharma', 32, 'Male', 'Mumbai'),
(2, 'Aisha Gupta', 25, 'Female', 'Delhi'),
(3, 'Suresh Jain', 47, 'Male', 'Bangalore');



INSERT INTO doctors VALUES
(101, 'Dr. Priya Mehta', 'Cardiology'),
(102, 'Dr. Karan Singh', 'Dermatology'),
(103, 'Dr. Ritu Verma', 'Neurology');




INSERT INTO appointments VALUES
(1, 1, 101, '2024-01-12', 'Completed'),
(2, 2, 102, '2024-02-05', 'Completed'),
(3, 1, 102, '2024-02-16', 'No-Show'),
(4, 3, 103, '2024-03-01', 'Completed');




INSERT INTO treatments VALUES
(1, 1, 'Heart Checkup', 3000),
(2, 2, 'Skin Allergy Treatment', 1500),
(3, 4, 'Brain MRI Scan', 7000);





INSERT INTO billing VALUES
(1, 1, 'Paid'),
(2, 2, 'Pending'),
(3, 3, 'Paid');

QUERIES 

Medium-Level Analytical Queries

1. Most Frequent Diseases / Treatments
SELECT treatment_type, COUNT(*) AS count
FROM treatments
GROUP BY treatment_type
ORDER BY count DESC;



2. Doctor Performance (Number of Completed Appointments)
SELECT d.doctor_name, d.specialty, 
       COUNT(a.appointment_id) AS completed_appointments
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
WHERE a.status = 'Completed'
GROUP BY d.doctor_name, d.specialty
ORDER BY completed_appointments DESC;



3. Revenue per Doctor
SELECT d.doctor_name,
       SUM(t.cost) AS total_revenue
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
JOIN treatments t ON a.appointment_id = t.appointment_id
GROUP BY d.doctor_name
ORDER BY total_revenue DESC;




4. Patients Who Missed Appointments (No-Shows)
SELECT p.patient_name, p.city, a.appointment_date
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
WHERE a.status = 'No-Show';




5. Pending Payments Summary
SELECT p.patient_name, t.treatment_type, t.cost
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
JOIN treatments t ON a.appointment_id = t.appointment_id
JOIN billing b ON t.treatment_id = b.treatment_id
WHERE b.payment_status = 'Pending';



6. Monthly Revenue Trend
SELECT 
    MONTH(a.appointment_date) AS month,
    SUM(t.cost) AS monthly_revenue
FROM appointments a
JOIN treatments t ON a.appointment_id = t.appointment_id
GROUP BY MONTH(a.appointment_date)
ORDER BY month;




7. Most Visited Doctor
SELECT d.doctor_name, COUNT(*) AS visits
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_name
ORDER BY visits DESC
LIMIT 1;
