-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

CREATE OR REPLACE FUNCTION fn_get_energy_cost (
    p_energy_kwh IN NUMBER,
    p_meter_id IN NUMBER
) RETURN NUMBER IS
    v_tariff NUMBER;
    v_zone_id NUMBER;
    v_cost NUMBER;
BEGIN
    SELECT c.zone_id INTO v_zone_id
    FROM meter m
    JOIN customer c ON m.customer_id = c.customer_id
    WHERE m.meter_id = p_meter_id;

    SELECT price_per_kwh INTO v_tariff
    FROM tariff
    WHERE zone_id = v_zone_id
    FETCH FIRST 1 ROWS ONLY;

    v_cost := p_energy_kwh * v_tariff;
    RETURN v_cost;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 0;
END;
/