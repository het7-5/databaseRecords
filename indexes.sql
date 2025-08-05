-- Indexes for patient table
CREATE INDEX idx_patient_name ON patient(first_name, last_name);
CREATE INDEX idx_patient_phone ON patient(phone_number);
CREATE INDEX idx_patient_email ON patient(email);

-- Indexes for patient_address table
CREATE INDEX idx_patient_address_patient_id ON patient_address(patient_id);

-- Indexes for dentist table
CREATE INDEX idx_dentist_name ON dentist(first_name, last_name);
CREATE INDEX idx_dentist_phone ON dentist(phone_number);
CREATE INDEX idx_dentist_email ON dentist(email);

-- Indexes for dentist_address table
CREATE INDEX idx_dentist_address_dentist_id ON dentist_address(dentist_id);

-- Indexes for insurance_details table
CREATE INDEX idx_insurance_patient_id ON insurance_details(patient_id);

-- Indexes for appointment table
CREATE INDEX idx_appointment_patient_id ON appointment(patient_id);
CREATE INDEX idx_appointment_dentist_id ON appointment(dentist_id);
CREATE INDEX idx_appointment_date ON appointment(appointment_date_time);

-- Indexes for prescription table
CREATE INDEX idx_prescription_patient_id ON prescription(patient_id);
CREATE INDEX idx_prescription_dentist_id ON prescription(dentist_id);
CREATE INDEX idx_prescription_date ON prescription(prescribed_date);

-- Indexes for procedures table
CREATE INDEX idx_procedure_name ON procedures(treatment_name);

-- Indexes for visit_details table
CREATE INDEX idx_visit_appointment_id ON visit_details(appointment_id);
CREATE INDEX idx_visit_procedure_id ON visit_details(procedure_id);

-- Indexes for invoice_details table
CREATE INDEX idx_invoice_appointment_id ON invoice_details(appointment_id);
CREATE INDEX idx_invoice_due_date ON invoice_details(due_date);

-- Indexes for invoice_item_details table
CREATE INDEX idx_invoice_item_invoice_id ON invoice_item_details(invoice_id);
CREATE INDEX idx_invoice_item_procedure_id ON invoice_item_details(procedure_id);