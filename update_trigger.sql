-- UPDATE trigger for dentist
DELIMITER $$
CREATE TRIGGER after_update_dentist
AFTER UPDATE ON dentist
FOR EACH ROW
BEGIN
    DECLARE changed_fields TEXT DEFAULT '';
    DECLARE old_vals TEXT DEFAULT '';
    DECLARE new_vals TEXT DEFAULT '';

    IF OLD.first_name <> NEW.first_name THEN
        SET changed_fields = CONCAT(changed_fields, 'first_name, ');
        SET old_vals = CONCAT(old_vals, 'first_name=', OLD.first_name, ', ');
        SET new_vals = CONCAT(new_vals, 'first_name=', NEW.first_name, ', ');
    END IF;
    IF OLD.last_name <> NEW.last_name THEN
        SET changed_fields = CONCAT(changed_fields, 'last_name, ');
        SET old_vals = CONCAT(old_vals, 'last_name=', OLD.last_name, ', ');
        SET new_vals = CONCAT(new_vals, 'last_name=', NEW.last_name, ', ');
    END IF;
    IF OLD.dob <> NEW.dob THEN
        SET changed_fields = CONCAT(changed_fields, 'dob, ');
        SET old_vals = CONCAT(old_vals, 'dob=', OLD.dob, ', ');
        SET new_vals = CONCAT(new_vals, 'dob=', NEW.dob, ', ');
    END IF;
    IF OLD.gender <> NEW.gender THEN
        SET changed_fields = CONCAT(changed_fields, 'gender, ');
        SET old_vals = CONCAT(old_vals, 'gender=', OLD.gender, ', ');
        SET new_vals = CONCAT(new_vals, 'gender=', NEW.gender, ', ');
    END IF;
    IF OLD.phone_number <> NEW.phone_number THEN
        SET changed_fields = CONCAT(changed_fields, 'phone_number, ');
        SET old_vals = CONCAT(old_vals, 'phone_number=', OLD.phone_number, ', ');
        SET new_vals = CONCAT(new_vals, 'phone_number=', NEW.phone_number, ', ');
    END IF;
    IF OLD.email <> NEW.email THEN
        SET changed_fields = CONCAT(changed_fields, 'email, ');
        SET old_vals = CONCAT(old_vals, 'email=', OLD.email, ', ');
        SET new_vals = CONCAT(new_vals, 'email=', NEW.email, ', ');
    END IF;

    SET changed_fields = TRIM(TRAILING ', ' FROM changed_fields);
    SET old_vals = TRIM(TRAILING ', ' FROM old_vals);
    SET new_vals = TRIM(TRAILING ', ' FROM new_vals);

    IF changed_fields <> '' THEN
        INSERT INTO audit_trail (table_name, action_type, record_key, field_changed, old_value, new_value, username, action_timestamp)
        VALUES ('dentist', 'UPDATE', OLD.dentist_id, changed_fields, old_vals, new_vals, USER(), NOW());
    END IF;
END$$
DELIMITER ;

-- UPDATE trigger for patient
DELIMITER $$
CREATE TRIGGER after_update_patient
AFTER UPDATE ON patient
FOR EACH ROW
BEGIN
    DECLARE changed_fields TEXT DEFAULT '';
    DECLARE old_vals TEXT DEFAULT '';
    DECLARE new_vals TEXT DEFAULT '';

    IF OLD.first_name <> NEW.first_name THEN
        SET changed_fields = CONCAT(changed_fields, 'first_name, ');
        SET old_vals = CONCAT(old_vals, 'first_name=', OLD.first_name, ', ');
        SET new_vals = CONCAT(new_vals, 'first_name=', NEW.first_name, ', ');
    END IF;
    IF OLD.last_name <> NEW.last_name THEN
        SET changed_fields = CONCAT(changed_fields, 'last_name, ');
        SET old_vals = CONCAT(old_vals, 'last_name=', OLD.last_name, ', ');
        SET new_vals = CONCAT(new_vals, 'last_name=', NEW.last_name, ', ');
    END IF;
    IF OLD.dob <> NEW.dob THEN
        SET changed_fields = CONCAT(changed_fields, 'dob, ');
        SET old_vals = CONCAT(old_vals, 'dob=', OLD.dob, ', ');
        SET new_vals = CONCAT(new_vals, 'dob=', NEW.dob, ', ');
    END IF;
    IF OLD.gender <> NEW.gender THEN
        SET changed_fields = CONCAT(changed_fields, 'gender, ');
        SET old_vals = CONCAT(old_vals, 'gender=', OLD.gender, ', ');
        SET new_vals = CONCAT(new_vals, 'gender=', NEW.gender, ', ');
    END IF;
    IF OLD.phone_number <> NEW.phone_number THEN
        SET changed_fields = CONCAT(changed_fields, 'phone_number, ');
        SET old_vals = CONCAT(old_vals, 'phone_number=', OLD.phone_number, ', ');
        SET new_vals = CONCAT(new_vals, 'phone_number=', NEW.phone_number, ', ');
    END IF;
    IF OLD.email <> NEW.email THEN
        SET changed_fields = CONCAT(changed_fields, 'email, ');
        SET old_vals = CONCAT(old_vals, 'email=', OLD.email, ', ');
        SET new_vals = CONCAT(new_vals, 'email=', NEW.email, ', ');
    END IF;

    SET changed_fields = TRIM(TRAILING ', ' FROM changed_fields);
    SET old_vals = TRIM(TRAILING ', ' FROM old_vals);
    SET new_vals = TRIM(TRAILING ', ' FROM new_vals);

    IF changed_fields <> '' THEN
        INSERT INTO audit_trail (table_name, action_type, record_key, field_changed, old_value, new_value, username, action_timestamp)
        VALUES ('patient', 'UPDATE', OLD.patient_id, changed_fields, old_vals, new_vals, USER(), NOW());
    END IF;
END$$
DELIMITER ;

-- UPDATE trigger for patient_address
DELIMITER $$
CREATE TRIGGER after_update_patient_address
AFTER UPDATE ON patient_address
FOR EACH ROW
BEGIN
    DECLARE changed_fields TEXT DEFAULT '';
    DECLARE old_vals TEXT DEFAULT '';
    DECLARE new_vals TEXT DEFAULT '';

    IF OLD.street <> NEW.street THEN
        SET changed_fields = CONCAT(changed_fields, 'street, ');
        SET old_vals = CONCAT(old_vals, 'street=', OLD.street, ', ');
        SET new_vals = CONCAT(new_vals, 'street=', NEW.street, ', ');
    END IF;
    IF OLD.city <> NEW.city THEN
        SET changed_fields = CONCAT(changed_fields, 'city, ');
        SET old_vals = CONCAT(old_vals, 'city=', OLD.city, ', ');
        SET new_vals = CONCAT(new_vals, 'city=', NEW.city, ', ');
    END IF;
    IF OLD.state <> NEW.state THEN
        SET changed_fields = CONCAT(changed_fields, 'state, ');
        SET old_vals = CONCAT(old_vals, 'state=', OLD.state, ', ');
        SET new_vals = CONCAT(new_vals, 'state=', NEW.state, ', ');
    END IF;
    IF OLD.zip_code <> NEW.zip_code THEN
        SET changed_fields = CONCAT(changed_fields, 'zip_code, ');
        SET old_vals = CONCAT(old_vals, 'zip_code=', OLD.zip_code, ', ');
        SET new_vals = CONCAT(new_vals, 'zip_code=', NEW.zip_code, ', ');
    END IF;

    SET changed_fields = TRIM(TRAILING ', ' FROM changed_fields);
    SET old_vals = TRIM(TRAILING ', ' FROM old_vals);
    SET new_vals = TRIM(TRAILING ', ' FROM new_vals);

    IF changed_fields <> '' THEN
        INSERT INTO audit_trail (table_name, action_type, record_key, field_changed, old_value, new_value, username, action_timestamp)
        VALUES ('patient_address', 'UPDATE', OLD.address_id, changed_fields, old_vals, new_vals, USER(), NOW());
    END IF;
END$$
DELIMITER ;

-- UPDATE trigger for dentist_address
DELIMITER $$
CREATE TRIGGER after_update_dentist_address
AFTER UPDATE ON dentist_address
FOR EACH ROW
BEGIN
    DECLARE changed_fields TEXT DEFAULT '';
    DECLARE old_vals TEXT DEFAULT '';
    DECLARE new_vals TEXT DEFAULT '';

    IF OLD.street <> NEW.street THEN
        SET changed_fields = CONCAT(changed_fields, 'street, ');
        SET old_vals = CONCAT(old_vals, 'street=', OLD.street, ', ');
        SET new_vals = CONCAT(new_vals, 'street=', NEW.street, ', ');
    END IF;
    IF OLD.city <> NEW.city THEN
        SET changed_fields = CONCAT(changed_fields, 'city, ');
        SET old_vals = CONCAT(old_vals, 'city=', OLD.city, ', ');
        SET new_vals = CONCAT(new_vals, 'city=', NEW.city, ', ');
    END IF;
    IF OLD.state <> NEW.state THEN
        SET changed_fields = CONCAT(changed_fields, 'state, ');
        SET old_vals = CONCAT(old_vals, 'state=', OLD.state, ', ');
        SET new_vals = CONCAT(new_vals, 'state=', NEW.state, ', ');
    END IF;
    IF OLD.zip_code <> NEW.zip_code THEN
        SET changed_fields = CONCAT(changed_fields, 'zip_code, ');
        SET old_vals = CONCAT(old_vals, 'zip_code=', OLD.zip_code, ', ');
        SET new_vals = CONCAT(new_vals, 'zip_code=', NEW.zip_code, ', ');
    END IF;

    SET changed_fields = TRIM(TRAILING ', ' FROM changed_fields);
    SET old_vals = TRIM(TRAILING ', ' FROM old_vals);
    SET new_vals = TRIM(TRAILING ', ' FROM new_vals);

    IF changed_fields <> '' THEN
        INSERT INTO audit_trail (table_name, action_type, record_key, field_changed, old_value, new_value, username, action_timestamp)
        VALUES ('dentist_address', 'UPDATE', OLD.address_id, changed_fields, old_vals, new_vals, USER(), NOW());
    END IF;
END$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER after_update_appointment
AFTER UPDATE ON appointment
FOR EACH ROW
BEGIN
    DECLARE changed_fields TEXT DEFAULT '';
    DECLARE old_vals TEXT DEFAULT '';
    DECLARE new_vals TEXT DEFAULT '';

    IF OLD.patient_id <> NEW.patient_id THEN
        SET changed_fields = CONCAT(changed_fields, 'patient_id, ');
        SET old_vals = CONCAT(old_vals, 'patient_id=', OLD.patient_id, ', ');
        SET new_vals = CONCAT(new_vals, 'patient_id=', NEW.patient_id, ', ');
    END IF;

    IF OLD.dentist_id <> NEW.dentist_id THEN
        SET changed_fields = CONCAT(changed_fields, 'dentist_id, ');
        SET old_vals = CONCAT(old_vals, 'dentist_id=', OLD.dentist_id, ', ');
        SET new_vals = CONCAT(new_vals, 'dentist_id=', NEW.dentist_id, ', ');
    END IF;

    IF OLD.appointment_date_time <> NEW.appointment_date_time THEN
        SET changed_fields = CONCAT(changed_fields, 'appointment_date_time, ');
        SET old_vals = CONCAT(old_vals, 'appointment_date_time=', OLD.appointment_date_time, ', ');
        SET new_vals = CONCAT(new_vals, 'appointment_date_time=', NEW.appointment_date_time, ', ');
    END IF;

    SET changed_fields = TRIM(TRAILING ', ' FROM changed_fields);
    SET old_vals = TRIM(TRAILING ', ' FROM old_vals);
    SET new_vals = TRIM(TRAILING ', ' FROM new_vals);

    IF changed_fields <> '' THEN
        INSERT INTO audit_trail (table_name, action_type, record_key, field_changed, old_value, new_value, username, action_timestamp)
        VALUES ('appointment', 'UPDATE', OLD.appointment_id, changed_fields, old_vals, new_vals, USER(), NOW());
    END IF;
END$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER after_update_prescription
AFTER UPDATE ON prescription
FOR EACH ROW
BEGIN
    DECLARE changed_fields TEXT DEFAULT '';
    DECLARE old_vals TEXT DEFAULT '';
    DECLARE new_vals TEXT DEFAULT '';

    IF OLD.patient_id <> NEW.patient_id THEN
        SET changed_fields = CONCAT(changed_fields, 'patient_id, ');
        SET old_vals = CONCAT(old_vals, 'patient_id=', OLD.patient_id, ', ');
        SET new_vals = CONCAT(new_vals, 'patient_id=', NEW.patient_id, ', ');
    END IF;

    IF OLD.dentist_id <> NEW.dentist_id THEN
        SET changed_fields = CONCAT(changed_fields, 'dentist_id, ');
        SET old_vals = CONCAT(old_vals, 'dentist_id=', OLD.dentist_id, ', ');
        SET new_vals = CONCAT(new_vals, 'dentist_id=', NEW.dentist_id, ', ');
    END IF;

    IF OLD.medication_name <> NEW.medication_name THEN
        SET changed_fields = CONCAT(changed_fields, 'medication_name, ');
        SET old_vals = CONCAT(old_vals, 'medication_name=', OLD.medication_name, ', ');
        SET new_vals = CONCAT(new_vals, 'medication_name=', NEW.medication_name, ', ');
    END IF;

    IF OLD.dosage <> NEW.dosage THEN
        SET changed_fields = CONCAT(changed_fields, 'dosage, ');
        SET old_vals = CONCAT(old_vals, 'dosage=', OLD.dosage, ', ');
        SET new_vals = CONCAT(new_vals, 'dosage=', NEW.dosage, ', ');
    END IF;

    IF OLD.prescribed_date <> NEW.prescribed_date THEN
        SET changed_fields = CONCAT(changed_fields, 'prescribed_date, ');
        SET old_vals = CONCAT(old_vals, 'prescribed_date=', OLD.prescribed_date, ', ');
        SET new_vals = CONCAT(new_vals, 'prescribed_date=', NEW.prescribed_date, ', ');
    END IF;

    SET changed_fields = TRIM(TRAILING ', ' FROM changed_fields);
    SET old_vals = TRIM(TRAILING ', ' FROM old_vals);
    SET new_vals = TRIM(TRAILING ', ' FROM new_vals);

    IF changed_fields <> '' THEN
        INSERT INTO audit_trail (table_name, action_type, record_key, field_changed, old_value, new_value, username, action_timestamp)
        VALUES ('prescription', 'UPDATE', OLD.prescription_id, changed_fields, old_vals, new_vals, USER(), NOW());
    END IF;
END$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER after_update_insurance_details
AFTER UPDATE ON insurance_details
FOR EACH ROW
BEGIN
    DECLARE changed_fields TEXT DEFAULT '';
    DECLARE old_vals TEXT DEFAULT '';
    DECLARE new_vals TEXT DEFAULT '';

    IF OLD.patient_id <> NEW.patient_id THEN
        SET changed_fields = CONCAT(changed_fields, 'patient_id, ');
        SET old_vals = CONCAT(old_vals, 'patient_id=', OLD.patient_id, ', ');
        SET new_vals = CONCAT(new_vals, 'patient_id=', NEW.patient_id, ', ');
    END IF;

    IF OLD.insurance_name <> NEW.insurance_name THEN
        SET changed_fields = CONCAT(changed_fields, 'insurance_name, ');
        SET old_vals = CONCAT(old_vals, 'insurance_name=', OLD.insurance_name, ', ');
        SET new_vals = CONCAT(new_vals, 'insurance_name=', NEW.insurance_name, ', ');
    END IF;

    IF OLD.insurance_policy <> NEW.insurance_policy THEN
        SET changed_fields = CONCAT(changed_fields, 'insurance_policy, ');
        SET old_vals = CONCAT(old_vals, 'insurance_policy=', OLD.insurance_policy, ', ');
        SET new_vals = CONCAT(new_vals, 'insurance_policy=', NEW.insurance_policy, ', ');
    END IF;

    IF OLD.coverage_amount <> NEW.coverage_amount THEN
        SET changed_fields = CONCAT(changed_fields, 'coverage_amount, ');
        SET old_vals = CONCAT(old_vals, 'coverage_amount=', OLD.coverage_amount, ', ');
        SET new_vals = CONCAT(new_vals, 'coverage_amount=', NEW.coverage_amount, ', ');
    END IF;

    IF OLD.copay_amount <> NEW.copay_amount THEN
        SET changed_fields = CONCAT(changed_fields, 'copay_amount, ');
        SET old_vals = CONCAT(old_vals, 'copay_amount=', OLD.copay_amount, ', ');
        SET new_vals = CONCAT(new_vals, 'copay_amount=', NEW.copay_amount, ', ');
    END IF;

    IF OLD.deductible_amount <> NEW.deductible_amount THEN
        SET changed_fields = CONCAT(changed_fields, 'deductible_amount, ');
        SET old_vals = CONCAT(old_vals, 'deductible_amount=', OLD.deductible_amount, ', ');
        SET new_vals = CONCAT(new_vals, 'deductible_amount=', NEW.deductible_amount, ', ');
    END IF;

    IF OLD.primary_insurance <> NEW.primary_insurance THEN
        SET changed_fields = CONCAT(changed_fields, 'primary_insurance, ');
        SET old_vals = CONCAT(old_vals, 'primary_insurance=', OLD.primary_insurance, ', ');
        SET new_vals = CONCAT(new_vals, 'primary_insurance=', NEW.primary_insurance, ', ');
    END IF;

    SET changed_fields = TRIM(TRAILING ', ' FROM changed_fields);
    SET old_vals = TRIM(TRAILING ', ' FROM old_vals);
    SET new_vals = TRIM(TRAILING ', ' FROM new_vals);

    IF changed_fields <> '' THEN
        INSERT INTO audit_trail (table_name, action_type, record_key, field_changed, old_value, new_value, username, action_timestamp)
        VALUES ('insurance_details', 'UPDATE', OLD.insurance_id, changed_fields, old_vals, new_vals, USER(), NOW());
    END IF;
END$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER after_update_procedures
AFTER UPDATE ON procedures
FOR EACH ROW
BEGIN
    DECLARE changed_fields TEXT DEFAULT '';
    DECLARE old_vals TEXT DEFAULT '';
    DECLARE new_vals TEXT DEFAULT '';

    IF OLD.treatment_name <> NEW.treatment_name THEN
        SET changed_fields = CONCAT(changed_fields, 'treatment_name, ');
        SET old_vals = CONCAT(old_vals, 'treatment_name=', OLD.treatment_name, ', ');
        SET new_vals = CONCAT(new_vals, 'treatment_name=', NEW.treatment_name, ', ');
    END IF;

    IF OLD.treatment_cost <> NEW.treatment_cost THEN
        SET changed_fields = CONCAT(changed_fields, 'treatment_cost, ');
        SET old_vals = CONCAT(old_vals, 'treatment_cost=', OLD.treatment_cost, ', ');
        SET new_vals = CONCAT(new_vals, 'treatment_cost=', NEW.treatment_cost, ', ');
    END IF;

    IF OLD.treatment_details <> NEW.treatment_details THEN
        SET changed_fields = CONCAT(changed_fields, 'treatment_details, ');
        SET old_vals = CONCAT(old_vals, 'treatment_details=', OLD.treatment_details, ', ');
        SET new_vals = CONCAT(new_vals, 'treatment_details=', NEW.treatment_details, ', ');
    END IF;

    SET changed_fields = TRIM(TRAILING ', ' FROM changed_fields);
    SET old_vals = TRIM(TRAILING ', ' FROM old_vals);
    SET new_vals = TRIM(TRAILING ', ' FROM new_vals);

    IF changed_fields <> '' THEN
        INSERT INTO audit_trail (table_name, action_type, record_key, field_changed, old_value, new_value, username, action_timestamp)
        VALUES ('procedures', 'UPDATE', OLD.procedure_id, changed_fields, old_vals, new_vals, USER(), NOW());
    END IF;
END$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER after_update_visit_details
AFTER UPDATE ON visit_details
FOR EACH ROW
BEGIN
    DECLARE changed_fields TEXT DEFAULT '';
    DECLARE old_vals TEXT DEFAULT '';
    DECLARE new_vals TEXT DEFAULT '';

    IF OLD.appointment_id <> NEW.appointment_id THEN
        SET changed_fields = CONCAT(changed_fields, 'appointment_id, ');
        SET old_vals = CONCAT(old_vals, 'appointment_id=', OLD.appointment_id, ', ');
        SET new_vals = CONCAT(new_vals, 'appointment_id=', NEW.appointment_id, ', ');
    END IF;

    IF OLD.procedure_id <> NEW.procedure_id THEN
        SET changed_fields = CONCAT(changed_fields, 'procedure_id, ');
        SET old_vals = CONCAT(old_vals, 'procedure_id=', OLD.procedure_id, ', ');
        SET new_vals = CONCAT(new_vals, 'procedure_id=', NEW.procedure_id, ', ');
    END IF;

    IF OLD.recommendations <> NEW.recommendations THEN
        SET changed_fields = CONCAT(changed_fields, 'recommendations, ');
        SET old_vals = CONCAT(old_vals, 'recommendations=', OLD.recommendations, ', ');
        SET new_vals = CONCAT(new_vals, 'recommendations=', NEW.recommendations, ', ');
    END IF;

    IF OLD.inbound_time <> NEW.inbound_time THEN
        SET changed_fields = CONCAT(changed_fields, 'inbound_time, ');
        SET old_vals = CONCAT(old_vals, 'inbound_time=', OLD.inbound_time, ', ');
        SET new_vals = CONCAT(new_vals, 'inbound_time=', NEW.inbound_time, ', ');
    END IF;

    IF OLD.outbound_time <> NEW.outbound_time THEN
        SET changed_fields = CONCAT(changed_fields, 'outbound_time, ');
        SET old_vals = CONCAT(old_vals, 'outbound_time=', OLD.outbound_time, ', ');
        SET new_vals = CONCAT(new_vals, 'outbound_time=', NEW.outbound_time, ', ');
    END IF;

    SET changed_fields = TRIM(TRAILING ', ' FROM changed_fields);
    SET old_vals = TRIM(TRAILING ', ' FROM old_vals);
    SET new_vals = TRIM(TRAILING ', ' FROM new_vals);

    IF changed_fields <> '' THEN
        INSERT INTO audit_trail (table_name, action_type, record_key, field_changed, old_value, new_value, username, action_timestamp)
        VALUES ('visit_details', 'UPDATE', OLD.visit_id, changed_fields, old_vals, new_vals, USER(), NOW());
    END IF;
END$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER after_update_invoice_details
AFTER UPDATE ON invoice_details
FOR EACH ROW
BEGIN
    DECLARE changed_fields TEXT DEFAULT '';
    DECLARE old_vals TEXT DEFAULT '';
    DECLARE new_vals TEXT DEFAULT '';

    IF OLD.appointment_id <> NEW.appointment_id THEN
        SET changed_fields = CONCAT(changed_fields, 'appointment_id, ');
        SET old_vals = CONCAT(old_vals, 'appointment_id=', OLD.appointment_id, ', ');
        SET new_vals = CONCAT(new_vals, 'appointment_id=', NEW.appointment_id, ', ');
    END IF;

    IF OLD.total_amount <> NEW.total_amount THEN
        SET changed_fields = CONCAT(changed_fields, 'total_amount, ');
        SET old_vals = CONCAT(old_vals, 'total_amount=', OLD.total_amount, ', ');
        SET new_vals = CONCAT(new_vals, 'total_amount=', NEW.total_amount, ', ');
    END IF;

    IF OLD.insurance_amount <> NEW.insurance_amount THEN
        SET changed_fields = CONCAT(changed_fields, 'insurance_amount, ');
        SET old_vals = CONCAT(old_vals, 'insurance_amount=', OLD.insurance_amount, ', ');
        SET new_vals = CONCAT(new_vals, 'insurance_amount=', NEW.insurance_amount, ', ');
    END IF;

    IF OLD.balance_due <> NEW.balance_due THEN
        SET changed_fields = CONCAT(changed_fields, 'balance_due, ');
        SET old_vals = CONCAT(old_vals, 'balance_due=', OLD.balance_due, ', ');
        SET new_vals = CONCAT(new_vals, 'balance_due=', NEW.balance_due, ', ');
    END IF;

    IF OLD.due_date <> NEW.due_date THEN
        SET changed_fields = CONCAT(changed_fields, 'due_date, ');
        SET old_vals = CONCAT(old_vals, 'due_date=', OLD.due_date, ', ');
        SET new_vals = CONCAT(new_vals, 'due_date=', NEW.due_date, ', ');
    END IF;

    SET changed_fields = TRIM(TRAILING ', ' FROM changed_fields);
    SET old_vals = TRIM(TRAILING ', ' FROM old_vals);
    SET new_vals = TRIM(TRAILING ', ' FROM new_vals);

    IF changed_fields <> '' THEN
        INSERT INTO audit_trail (table_name, action_type, record_key, field_changed, old_value, new_value, username, action_timestamp)
        VALUES ('invoice_details', 'UPDATE', OLD.invoice_id, changed_fields, old_vals, new_vals, USER(), NOW());
    END IF;
END$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER after_update_invoice_item_details
AFTER UPDATE ON invoice_item_details
FOR EACH ROW
BEGIN
    DECLARE changed_fields TEXT DEFAULT '';
    DECLARE old_vals TEXT DEFAULT '';
    DECLARE new_vals TEXT DEFAULT '';

    IF OLD.item_details <> NEW.item_details THEN
        SET changed_fields = CONCAT(changed_fields, 'item_details, ');
        SET old_vals = CONCAT(old_vals, 'item_details=', OLD.item_details, ', ');
        SET new_vals = CONCAT(new_vals, 'item_details=', NEW.item_details, ', ');
    END IF;

    IF OLD.invoice_id <> NEW.invoice_id THEN
        SET changed_fields = CONCAT(changed_fields, 'invoice_id, ');
        SET old_vals = CONCAT(old_vals, 'invoice_id=', OLD.invoice_id, ', ');
        SET new_vals = CONCAT(new_vals, 'invoice_id=', NEW.invoice_id, ', ');
    END IF;

    IF OLD.procedure_id <> NEW.procedure_id THEN
        SET changed_fields = CONCAT(changed_fields, 'procedure_id, ');
        SET old_vals = CONCAT(old_vals, 'procedure_id=', OLD.procedure_id, ', ');
        SET new_vals = CONCAT(new_vals, 'procedure_id=', NEW.procedure_id, ', ');
    END IF;

    IF OLD.item_cost <> NEW.item_cost THEN
        SET changed_fields = CONCAT(changed_fields, 'item_cost, ');
        SET old_vals = CONCAT(old_vals, 'item_cost=', OLD.item_cost, ', ');
        SET new_vals = CONCAT(new_vals, 'item_cost=', NEW.item_cost, ', ');
    END IF;

    SET changed_fields = TRIM(TRAILING ', ' FROM changed_fields);
    SET old_vals = TRIM(TRAILING ', ' FROM old_vals);
    SET new_vals = TRIM(TRAILING ', ' FROM new_vals);

    IF changed_fields <> '' THEN
        INSERT INTO audit_trail (table_name, action_type, record_key, field_changed, old_value, new_value, username, action_timestamp)
        VALUES ('invoice_item_details', 'UPDATE', OLD.item_id, changed_fields, old_vals, new_vals, USER(), NOW());
    END IF;
END$$
DELIMITER ;
