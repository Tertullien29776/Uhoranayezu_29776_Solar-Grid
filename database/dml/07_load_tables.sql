-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

-- 1. ZONE (Parent)
INSERT INTO zone (zone_name, region)
SELECT DISTINCT microgrid_zone, 'Rwanda' FROM stg_microgrid;
COMMIT;

-- 2. CUSTOMER (Parent)
INSERT INTO customer (customer_anon_id, zone_id)
SELECT DISTINCT s.customer_anon_id, z.zone_id
FROM stg_microgrid s
JOIN zone z ON s.microgrid_zone = z.zone_name;
COMMIT;

-- 3. BATTERY_BANK (Parent)
INSERT INTO battery_bank (bank_code, capacity_ah)
SELECT DISTINCT battery_bank_id, 200.00 
FROM stg_microgrid 
WHERE battery_bank_id IS NOT NULL;
COMMIT;

-- 4. METER (Child)
INSERT INTO meter (meter_code, customer_id, battery_bank_id)
SELECT DISTINCT s.meter_id, c.customer_id, b.battery_bank_id
FROM stg_microgrid s
JOIN customer c ON s.customer_anon_id = c.customer_anon_id
LEFT JOIN battery_bank b ON s.battery_bank_id = b.bank_code
WHERE s.meter_id IS NOT NULL;
COMMIT;

-- 5. TARIFF (Child)
INSERT INTO tariff (zone_id, price_per_kwh)
SELECT DISTINCT z.zone_id, TO_NUMBER(s.tariff_usd_per_kwh)
FROM stg_microgrid s
JOIN zone z ON s.microgrid_zone = z.zone_name
WHERE s.tariff_usd_per_kwh IS NOT NULL;
COMMIT;

-- 6. METER_READING (Fact)
INSERT INTO meter_reading (
    meter_id, reading_time, energy_kwh, meter_status, topup_amount_usd, balance_after_usd,
    battery_voltage_v, battery_current_a, battery_temp_c, soc_percent, dod_percent, soh_percent, charge_cycles
)
SELECT 
    m.meter_id,
    TO_DATE(s.timestamp, 'YYYY-MM-DD HH24:MI:SS'),
    TO_NUMBER(s.energy_kwh),
    s.meter_status,
    NVL(TO_NUMBER(s.topup_amount_usd), 0),
    TO_NUMBER(s.balance_after_usd),
    TO_NUMBER(s.battery_voltage_v),
    TO_NUMBER(s.battery_current_a),
    TO_NUMBER(s.battery_temp_c),
    TO_NUMBER(s.soc_percent),
    TO_NUMBER(s.dod_percent),
    TO_NUMBER(s.soh_percent),
    TO_NUMBER(s.charge_cycles)
FROM stg_microgrid s
JOIN meter m ON s.meter_id = m.meter_code;
COMMIT;