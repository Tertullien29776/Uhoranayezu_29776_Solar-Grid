-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

CREATE OR REPLACE TRIGGER trg_tariff_security
BEFORE UPDATE ON tariff
FOR EACH ROW
BEGIN
    -- Only allow updates if the user is the admin (case insensitive)
    IF UPPER(USER) != 'TERTULLIEN_ADMIN' THEN
        RAISE_APPLICATION_ERROR(-20001, 'SECURITY VIOLATION: Only Admin can change tariffs!');
    END IF;
END;
/