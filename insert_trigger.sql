DELIMITER $$

-- patient
CREATE TRIGGER after_insert_audit_patient
AFTER INSERT ON patient
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, field_changed,
        old_value, new_value, username, action_timestamp
    )
    VALUES ('patient', 'INSERT', NEW.patient_id, 'All', NULL, NULL, USER(), NOW());
END$$

-- dentist
CREATE TRIGGER after_insert_audit_dentist
AFTER INSERT ON dentist
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, field_changed,
        old_value, new_value, username, action_timestamp
    )
    VALUES ('dentist', 'INSERT', NEW.dentist_id, 'All', NULL, NULL, USER(), NOW());
END$$

-- patient_address
CREATE TRIGGER after_insert_audit_patient_address
AFTER INSERT ON patient_address
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, field_changed,
        old_value, new_value, username, action_timestamp
    )
    VALUES ('patient_address', 'INSERT', NEW.address_id, 'All', NULL, NULL, USER(), NOW());
END$$

-- dentist_address
CREATE TRIGGER after_insert_audit_dentist_address
AFTER INSERT ON dentist_address
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, field_changed,
        old_value, new_value, username, action_timestamp
    )
    VALUES ('dentist_address', 'INSERT', NEW.address_id, 'All', NULL, NULL, USER(), NOW());
END$$

-- insurance_details
CREATE TRIGGER after_insert_audit_insurance
AFTER INSERT ON insurance_details
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, field_changed,
		old_value, new_value, username, action_timestamp
    )
    VALUES ('insurance_details', 'INSERT', NEW.insurance_id, 'All', NULL, NULL, USER(), NOW());
END$$

-- appointment
CREATE TRIGGER after_insert_audit_appointment
AFTER INSERT ON appointment
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, field_changed,
        old_value, new_values, username, action_timestamp
    )
    VALUES ('appointment', 'INSERT', NEW.appointment_id, 'All', NULL, NULL, USER(), NOW());
END$$

-- prescription
CREATE TRIGGER after_insert_audit_prescription
AFTER INSERT ON prescription
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, field_changed,
        old_value, new_value, username, action_timestamp
    )
    VALUES ('prescription', 'INSERT', NEW.prescription_id, 'All', NULL, NULL, USER(), NOW());
END$$

-- procedures
CREATE TRIGGER after_insert_audit_procedures
AFTER INSERT ON procedures
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, field_changed,
        old_value, new_value, username, action_timestamp
    )
    VALUES ('procedures', 'INSERT', NEW.procedure_id, 'All', NULL, NULL, USER(), NOW());
END$$

-- visit_details
CREATE TRIGGER after_insert_audit_visit_details
AFTER INSERT ON visit_details
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, field_changed,
        old_value, new_value, username, action_timestamp
    )
    VALUES ('visit_details', 'INSERT', NEW.visit_id, 'All', NULL, NULL, USER(), NOW());
END$$

-- invoice_details
CREATE TRIGGER after_insert_audit_invoice_details
AFTER INSERT ON invoice_details
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, field_changed,
        old_value, new_value, username, action_timestamp
    )
    VALUES ('invoice_details', 'INSERT', NEW.invoice_id, 'All', NULL, NULL, USER(), NOW());
END$$

-- invoice_item_details
CREATE TRIGGER after_insert_audit_invoice_item_details
AFTER INSERT ON invoice_item_details
FOR EACH ROW
BEGIN
    INSERT INTO audit_trail (
        table_name, action_type, record_key, field_changed,
        old_value, new_value, username, action_timestamp
    )
    VALUES ('invoice_item_details', 'INSERT', NEW.item_id, 'All', NULL, NULL, USER(), NOW());
END$$

DELIMITER ;
