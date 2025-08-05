DELIMITER $$

-- patient
CREATE TRIGGER after_delete_audit_patient
AFTER DELETE ON patient
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, old_value, new_value, username
    )
    VALUES (
        'patient', 'DELETE', OLD.patient_id,
        CONCAT('first_name=', OLD.first_name, ', last_name=', OLD.last_name,
               ', dob=', OLD.dob, ', gender=', OLD.gender,
               ', phone_number=', OLD.phone_number, ', email=', OLD.email),
        NULL,
        USER()
    );
END$$

-- patient_address
CREATE TRIGGER after_delete_audit_patient_address
AFTER DELETE ON patient_address
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, old_value, new_value, username
    )
    VALUES (
        'patient_address', 'DELETE', OLD.address_id,
        CONCAT('patient_id=', OLD.patient_id, ', street=', OLD.street, ', city=', OLD.city,
               ', state=', OLD.state, ', zip_code=', OLD.zip_code),
        NULL,
        USER()
    );
END$$

-- dentist
CREATE TRIGGER after_delete_audit_dentist
AFTER DELETE ON dentist
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, old_value, new_value, username
    )
    VALUES (
        'dentist', 'DELETE', OLD.dentist_id,
        CONCAT('first_name=', OLD.first_name, ', last_name=', OLD.last_name,
               ', dob=', OLD.dob, ', gender=', OLD.gender,
               ', phone_number=', OLD.phone_number, ', email=', OLD.email,
               ', registration_id=', OLD.registration_id),
        NULL,
        USER()
    );
END$$

-- dentist_address
CREATE TRIGGER after_delete_audit_dentist_address
AFTER DELETE ON dentist_address
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, old_value, new_value, username
    )
    VALUES (
        'dentist_address', 'DELETE', OLD.address_id,
        CONCAT('dentist_id=', OLD.dentist_id, ', street=', OLD.street, ', city=', OLD.city,
               ', state=', OLD.state, ', zip_code=', OLD.zip_code),
        NULL,
        USER()
    );
END$$

-- insurance_details
CREATE TRIGGER after_delete_audit_insurance
AFTER DELETE ON insurance_details
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, old_value, new_value, username
    )
    VALUES (
        'insurance_details', 'DELETE', OLD.insurance_id,
        CONCAT('patient_id=', OLD.patient_id, ', insurance_name=', OLD.insurance_name,
               ', insurance_policy=', OLD.insurance_policy, ', coverage_amount=', OLD.coverage_amount,
               ', copay_amount=', OLD.copay_amount, ', deductible_amount=', OLD.deductible_amount,
               ', primary_insurance=', OLD.primary_insurance),
        NULL,
        USER()
    );
END$$

-- appointment
CREATE TRIGGER after_delete_audit_appointment
AFTER DELETE ON appointment
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, old_value, new_value, username
    )
    VALUES (
        'appointment', 'DELETE', OLD.appointment_id,
        CONCAT('patient_id=', OLD.patient_id, ', dentist_id=', OLD.dentist_id,
               ', appointment_date_time=', OLD.appointment_date_time),
        NULL,
        USER()
    );
END$$

-- prescription
CREATE TRIGGER after_delete_audit_prescription
AFTER DELETE ON prescription
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, old_value, new_value, username
    )
    VALUES (
        'prescription', 'DELETE', OLD.prescription_id,
        CONCAT('patient_id=', OLD.patient_id, ', dentist_id=', OLD.dentist_id,
               ', medication_name=', OLD.medication_name, ', dosage=', OLD.dosage,
               ', prescribed_date=', OLD.prescribed_date),
        NULL,
        USER()
    );
END$$

-- procedures
CREATE TRIGGER after_delete_audit_procedures
AFTER DELETE ON procedures
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, old_value, new_value, username
    )
    VALUES (
        'procedures', 'DELETE', OLD.procedure_id,
        CONCAT('treatment_name=', OLD.treatment_name, ', treatment_cost=', OLD.treatment_cost,
               ', treatment_details=', OLD.treatment_details),
        NULL,
        USER()
    );
END$$

-- visit_details
CREATE TRIGGER after_delete_audit_visit_details
AFTER DELETE ON visit_details
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, old_value, new_value, username
    )
    VALUES (
        'visit_details', 'DELETE', OLD.visit_id,
        CONCAT('appointment_id=', OLD.appointment_id, ', procedure_id=', OLD.procedure_id,
               ', recommendations=', OLD.recommendations,
               ', inbound_time=', OLD.inbound_time, ', outbound_time=', OLD.outbound_time),
        NULL,
        USER()
    );
END$$

-- invoice_details
CREATE TRIGGER after_delete_audit_invoice_details
AFTER DELETE ON invoice_details
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, old_value, new_value, username
    )
    VALUES (
        'invoice_details', 'DELETE', OLD.invoice_id,
        CONCAT('appointment_id=', OLD.appointment_id,
               ', total_amount=', OLD.total_amount, ', insurance_amount=', OLD.insurance_amount,
               ', balance_due=', OLD.balance_due, ', due_date=', OLD.due_date),
        NULL,
        USER()
    );
END$$

-- invoice_item_details
CREATE TRIGGER after_delete_audit_invoice_item_details
AFTER DELETE ON invoice_item_details
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, old_value, new_value, username
    )
    VALUES (
        'invoice_item_details', 'DELETE', OLD.item_id,
        CONCAT('item_details=', OLD.item_details, ', invoice_id=', OLD.invoice_id,
               ', procedure_id=', OLD.procedure_id, ', item_cost=', OLD.item_cost),
        NULL,
        USER()
    );
END$$

DELIMITER ;
