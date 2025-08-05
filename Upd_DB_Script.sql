-- Create and use the database
CREATE DATABASE dental_clinics;
USE dental_clinics;

-- Patient Table
CREATE TABLE patient (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL,
    dob DATE NOT NULL,
    gender VARCHAR(10),
    phone_number VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    emergency_contact VARCHAR(20),
    CONSTRAINT chk_patient_phone CHECK (phone_number REGEXP '^[0-9+-]+$'),
    CONSTRAINT chk_patient_email CHECK (email REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')
);

-- Dentist Table
CREATE TABLE dentist (
    dentist_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL,
    dob DATE NOT NULL,
    gender VARCHAR(10),
    phone_number VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    registration_id VARCHAR(20) NOT NULL UNIQUE,
    speciality VARCHAR(50),
    CONSTRAINT chk_dentist_phone CHECK (phone_number REGEXP '^[0-9+-]+$'),
    CONSTRAINT chk_dentist_email CHECK (email REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$')
);

-- Address Table for Patients
CREATE TABLE patient_address (
    address_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    street VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    zip_code VARCHAR(10),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
);

-- Address Table for Dentists
CREATE TABLE dentist_address (
    address_id INT PRIMARY KEY AUTO_INCREMENT,
    dentist_id INT,
    street VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    zip_code VARCHAR(10),
    FOREIGN KEY (dentist_id) REFERENCES dentist(dentist_id)
);

-- Insurance Details
CREATE TABLE insurance_details (
    insurance_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    insurance_name VARCHAR(30) NOT NULL,
    insurance_policy VARCHAR(40) NOT NULL,
    coverage_amount DOUBLE NOT NULL,
    copay_amount DOUBLE NOT NULL,
    deductible_amount DOUBLE NOT NULL,
    primary_insurance BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
);

-- Appointment Table
CREATE TABLE appointment (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    dentist_id INT NOT NULL,
    appointment_date_time DATETIME,
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY (dentist_id) REFERENCES dentist(dentist_id)
);

-- Prescription Table
CREATE TABLE prescription (
    prescription_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    dentist_id INT NOT NULL,
    medication_name VARCHAR(20),
    dosage VARCHAR(20),
    prescribed_date DATE,
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY (dentist_id) REFERENCES dentist(dentist_id)
);
-- Procedures Table
CREATE TABLE procedures (
    procedure_id INT PRIMARY KEY AUTO_INCREMENT,
    treatment_name VARCHAR(100) NOT NULL,
    treatment_cost DOUBLE NOT NULL,
    treatment_details VARCHAR(400)
);
-- Visit Details
CREATE TABLE visit_details (
    visit_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
    procedure_id INT,
    recommendations VARCHAR(100),
    visit_date DATETIME NOT NULL,
    FOREIGN KEY (appointment_id) REFERENCES appointment(appointment_id),
    FOREIGN KEY (procedure_id) REFERENCES procedures(procedure_id)
);
-- Invoice Table
CREATE TABLE invoice_details (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
    total_amount DECIMAL(10, 2),
    insurance_amount DECIMAL(10, 2),
    balance_due DECIMAL(10, 2),
    due_date DATE,
    FOREIGN KEY (appointment_id) REFERENCES appointment(appointment_id)
);

-- Trigger to calculate balance due
DELIMITER $$

CREATE TRIGGER calculate_balance_due
BEFORE INSERT ON invoice_details
FOR EACH ROW
BEGIN
    SET NEW.balance_due = NEW.total_amount - NEW.insurance_amount;
END$$

DELIMITER ;

-- Invoice Item Details
CREATE TABLE invoice_item_details (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    item_details VARCHAR(20),
    invoice_id INT NOT NULL,
    procedure_id INT,
    item_cost DOUBLE NOT NULL,
    FOREIGN KEY (invoice_id) REFERENCES invoice_details(invoice_id),
    FOREIGN KEY (procedure_id) REFERENCES procedures(procedure_id)
);

-- Patients
INSERT INTO patient (first_name, last_name, dob, gender, phone_number, email, emergency_contact) 
VALUES
    ('Jack', 'Daniel', '1988-02-05', 'Male', '+4569014598115', 'john.daniel@example.com', 'Rose Daniel'),
    ('Max', 'Pablo', '1998-10-21', 'Male', '+58022904598', 'max.pablo@example.com', 'Alex Pablo'),
    ('Josie', 'Smith', '2000-10-08', 'Female', '+44209876543', 'josie.smith@example.com', 'Mitchelle Smith');

-- Dentists
INSERT INTO dentist (first_name, last_name, dob, gender, phone_number, email, registration_id, speciality)
VALUES
    ('Mohan', 'Rao', '1970-01-01', 'Male', '1234567891', 'mohan.rao@example.com', 'DENT98765', 'Orthodontist'),
    ('Max', 'Doe', '1980-02-01', 'Male', '1234567890', 'max.doe@example.com', 'DENT12345', 'Endodontist');

-- Patient Addresses
INSERT INTO patient_address (address_id, patient_id, street, city, state, zip_code)
VALUES 
    (1, 1, '123 Abc St', 'Rockville', 'MD', '12345'),
    (2, 2, '456 Elm St', 'Statesville', 'NC', '67890'),
    (3, 3, '789 XYZ Ave', 'Queen City', 'IL', '98765');

-- Dentist Addresses
INSERT INTO dentist_address (address_id, dentist_id, street, city, state, zip_code)
VALUES 
    (1, 1, '10 Dental St', 'Rockville', 'MD', '12345'),
    (2, 2, '20 Dental Ave', 'Statesville', 'NC', '67890');

-- Insurance Details
INSERT INTO insurance_details (insurance_id, patient_id, insurance_name, insurance_policy, coverage_amount, copay_amount, deductible_amount, primary_insurance)
VALUES 
    (1, 1, 'HMO', 'POL958626', 2000.00, 10.00, 100.00, TRUE),
    (2, 2, 'Dental Insure', 'POL996335', 5000.00, 15.00, 200.00, FALSE);

-- Appointments
INSERT INTO appointment (appointment_id, patient_id, dentist_id, appointment_date_time)
VALUES 
    (1, 1, 1, '2025-02-22 09:00:00'),
    (2, 2, 2, '2025-01-30 12:00:00'),
    (3, 3, 1, '2025-02-12 10:50:00');

-- Prescriptions
INSERT INTO prescription (prescription_id, patient_id, dentist_id, medication_name, dosage, prescribed_date)
VALUES 
    (1, 1, 1, 'Ebuprofen', '2 tablets per day', '2025-02-26'),
    (2, 2, 2, 'Acetaminophen', '1 tablet per day', '2025-02-27');

-- Invoice Details
INSERT INTO invoice_details (invoice_id, appointment_id, total_amount, insurance_amount, due_date)
VALUES 
    (1, 1, 100.00, 25.00, '2025-01-22'),
    (2, 2, 500.00, 150.00, '2025-03-08');

-- Procedures
INSERT INTO procedures (procedure_id, treatment_name, treatment_cost, treatment_details)
VALUES 
    (1, 'Tooth Extraction', 200.00, 'Removal of a damaged or decayed tooth'),
    (2, 'Root Canal', 300.00, 'Treatment for infected tooth pulp'),
    (3, 'Teeth Whitening', 120.00, 'Cosmetic procedure to whiten teeth');

-- Invoice Item Details
INSERT INTO invoice_item_details (item_id, invoice_id, procedure_id, item_details, item_cost)
VALUES 
    (1, 1, 1, 'Tooth Extraction', 150.00),
    (2, 1, 2, 'Root Canal', 75.00),
    (3, 2, 3, 'Teeth Whitening', 50.00);

-- Project 2
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL
);
CREATE TABLE audit_trail (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    table_name VARCHAR(50) NOT NULL,
    action_type ENUM('INSERT', 'UPDATE', 'DELETE', 'SELECT') NOT NULL,
    record_key INT,
    field_changed TEXT,
    old_value TEXT,
    new_value TEXT,
    username VARCHAR(100),
    action_timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
);
-- Create procedure to update a prescription
DELIMITER $$
CREATE PROCEDURE UpdatePrescription(
    IN p_prescription_id INT,
    IN p_medicine_name VARCHAR(255),
    IN p_dosage VARCHAR(255)
)
BEGIN
    UPDATE prescription
    SET medication_name = p_medicine_name,
        dosage = p_dosage,
        prescribed_date = CURDATE()
    WHERE prescription_id = p_prescription_id;
END $$
DELIMITER ;

-- Create views
CREATE OR REPLACE VIEW view_all_patients_with_appointments AS
SELECT 
    p.patient_id AS patient_id, 
    p.first_name AS first_name, 
    p.last_name AS last_name, 
    p.phone_number AS phone_number, 
    p.email AS email, 
    a.appointment_date_time AS appointment_time,
    a.dentist_id AS dentist_id
FROM 
    patient p 
INNER JOIN 
    appointment a ON p.patient_id = a.patient_id;

CREATE OR REPLACE VIEW view_all_dentist_appointments AS
SELECT 
    d.dentist_id AS dentist_id, 
    d.first_name AS first_name, 
    d.last_name AS last_name, 
    d.phone_number AS phone_number, 
    d.email AS email, 
    a.appointment_date_time AS appointment_time,
    a.patient_id AS patient_id
FROM 
    dentist d
INNER JOIN 
    appointment a ON a.dentist_id = d.dentist_id;

CREATE OR REPLACE VIEW view_all_dentists AS
SELECT 
    d.dentist_id AS dentist_id, 
    d.first_name AS first_name, 
    d.last_name AS last_name, 
    d.gender AS gender,
    d.dob AS dob,
    d.phone_number AS phone_number, 
    d.email AS email
FROM dentist d;

CREATE OR REPLACE VIEW my_prescriptions AS
SELECT 
    pr.prescription_id AS prescription_id,
    pr.medication_name AS medication_name,
    pr.dosage AS dosage,
    pr.prescribed_date AS prescribed_date,
    CONCAT(d.first_name, ' ', d.last_name) AS dentist_name,
    pr.patient_id AS patient_id
FROM 
    prescription pr
INNER JOIN 
    dentist d ON pr.dentist_id = d.dentist_id;

CREATE OR REPLACE VIEW dentist_prescriptions AS
SELECT 
    pr.prescription_id AS prescription_id,
    pr.medication_name AS medication_name,
    pr.dosage AS dosage,
    pr.prescribed_date AS prescribed_date,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    pr.patient_id AS patient_id,
    pr.dentist_id AS dentist_id
FROM 
    prescription pr
INNER JOIN 
    patient p ON pr.patient_id = p.patient_id;

CREATE OR REPLACE VIEW my_appointments AS
SELECT 
    a.appointment_id,
    a.appointment_date_time,
    d.first_name AS dentist_first_name,
    d.last_name AS dentist_last_name,
    d.email AS dentist_email,
    a.patient_id
FROM 
    appointment a
JOIN dentist d ON a.dentist_id = d.dentist_id;

-- Create users for role-based access
CREATE USER 'patient'@'localhost' IDENTIFIED BY 'patient123';
CREATE USER 'dentist'@'localhost' IDENTIFIED BY 'dentist123';

-- Grant permissions to patient
GRANT SELECT ON dental_clinics.patient TO 'patient'@'localhost';
GRANT SELECT ON dental_clinics.appointment TO 'patient'@'localhost';
GRANT SELECT ON dental_clinics.prescription TO 'patient'@'localhost';
GRANT SELECT ON dental_clinics.view_all_dentist_appointments TO 'patient'@'localhost';
GRANT SELECT ON dental_clinics.my_prescriptions TO 'patient'@'localhost';

-- Grant permissions to dentist
GRANT SELECT, INSERT, UPDATE ON dental_clinics.dentist TO 'dentist'@'localhost';
GRANT SELECT, INSERT, UPDATE ON dental_clinics.appointment TO 'dentist'@'localhost';
GRANT SELECT, INSERT, UPDATE ON dental_clinics.prescription TO 'dentist'@'localhost';
GRANT SELECT ON dental_clinics.patient TO 'dentist'@'localhost';
GRANT SELECT ON dental_clinics.view_all_patients_with_appointments TO 'dentist'@'localhost';
GRANT SELECT ON dental_clinics.view_all_dentists TO 'dentist'@'localhost';
GRANT SELECT ON dental_clinics.dentist_prescriptions TO 'dentist'@'localhost';

-- Add restrictions
REVOKE DELETE, UPDATE ON dental_clinics.patient FROM 'patient'@'localhost';
REVOKE INSERT, DELETE ON dental_clinics.patient FROM 'dentist'@'localhost';

INSERT INTO patient (first_name, last_name, dob, gender, phone_number, email, emergency_contact)
VALUES ('Matt', 'User', '1990-01-01', 'Female', '1234567890', 'matt@gmail.com', '5678765670');
INSERT INTO appointment (appointment_id, patient_id, dentist_id, appointment_date_time)
VALUES (4, 11, 1, '2025-02-22 09:00:00');