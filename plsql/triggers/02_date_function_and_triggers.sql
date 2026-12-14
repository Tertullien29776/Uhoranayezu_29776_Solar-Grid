-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

CREATE OR REPLACE TRIGGER trg_audit_meter_reading
AFTER INSERT ON meter_reading
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, action, record_id, action_by)
    VALUES ('METER_READING', 'INSERT', :NEW.reading_id, USER);
END;
/