-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

CREATE OR REPLACE PROCEDURE prc_deduct_energy_cost (
    p_reading_id IN NUMBER
) IS
    v_meter_id NUMBER;
    v_energy NUMBER;
    v_balance NUMBER;
    v_cost NUMBER;
BEGIN
    -- Get reading details
    SELECT meter_id, energy_kwh, balance_after_usd 
    INTO v_meter_id, v_energy, v_balance
    FROM meter_reading
    WHERE reading_id = p_reading_id;

    -- Calculate cost using the function
    v_cost := fn_get_energy_cost(v_energy, v_meter_id);

    -- Update the balance
    UPDATE meter_reading
    SET balance_after_usd = v_balance - v_cost
    WHERE reading_id = p_reading_id;

    COMMIT;
END;
/