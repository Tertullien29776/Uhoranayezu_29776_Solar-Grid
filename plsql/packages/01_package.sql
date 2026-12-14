-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

-- PACKAGE SPECIFICATION
CREATE OR REPLACE PACKAGE pkg_battery_health AS
    FUNCTION get_avg_soh(p_meter_id IN NUMBER) RETURN NUMBER;
    PROCEDURE print_critical_batteries;
END pkg_battery_health;
/

-- PACKAGE BODY
CREATE OR REPLACE PACKAGE BODY pkg_battery_health AS

    FUNCTION get_avg_soh(p_meter_id IN NUMBER) RETURN NUMBER IS
        v_avg NUMBER;
    BEGIN
        SELECT AVG(soh_percent) INTO v_avg
        FROM meter_reading
        WHERE meter_id = p_meter_id;
        RETURN NVL(v_avg, 0);
    END get_avg_soh;

    PROCEDURE print_critical_batteries IS
        CURSOR c_batteries IS
            SELECT DISTINCT meter_id, soh_percent 
            FROM meter_reading 
            WHERE soh_percent < 50;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('--- CRITICAL BATTERIES (SOH < 50%) ---');
        FOR r IN c_batteries LOOP
            DBMS_OUTPUT.PUT_LINE('Meter ID: ' || r.meter_id || ' | SOH: ' || r.soh_percent || '%');
        END LOOP;
    END print_critical_batteries;

END pkg_battery_health;
/