-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

CREATE OR REPLACE PROCEDURE prc_bulk_disconnect_defaulters IS
    TYPE t_meter_id IS TABLE OF meter_reading.meter_id%TYPE;
    TYPE t_balance IS TABLE OF meter_reading.balance_after_usd%TYPE;
    
    v_meter_ids t_meter_id;
    v_balances t_balance;
BEGIN
    -- Bulk Collect gathers all negative balances at once for speed
    SELECT meter_id, balance_after_usd
    BULK COLLECT INTO v_meter_ids, v_balances
    FROM meter_reading
    WHERE balance_after_usd < 0
    AND meter_status = 'ACTIVE';

    -- Bulk update them
    IF v_meter_ids.COUNT > 0 THEN
        FORALL i IN 1..v_meter_ids.COUNT
            UPDATE meter_reading
            SET meter_status = 'DISCONNECTED'
            WHERE meter_id = v_meter_ids(i) AND balance_after_usd < 0;

        DBMS_OUTPUT.PUT_LINE(v_meter_ids.COUNT || ' meters disconnected.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('No defaulters found.');
    END IF;
    
    COMMIT;
END;
/