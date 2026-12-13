-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

-- 1. Reporting View (Joins)
CREATE OR REPLACE VIEW vw_meter_reading_details AS
SELECT 
    mr.reading_id,
    z.zone_name,
    c.customer_anon_id,
    m.meter_code,
    b.bank_code AS battery_bank,
    mr.reading_time,
    mr.energy_kwh,
    mr.topup_amount_usd,
    mr.balance_after_usd,
    mr.soc_percent,
    mr.soh_percent,
    mr.battery_temp_c,
    mr.meter_status
FROM meter_reading mr
JOIN meter m ON mr.meter_id = m.meter_id
JOIN customer c ON m.customer_id = c.customer_id
JOIN zone z ON c.zone_id = z.zone_id
LEFT JOIN battery_bank b ON m.battery_bank_id = b.battery_bank_id;

-- 2. Summary View (GROUP BY)
CREATE OR REPLACE VIEW vw_zone_daily_summary AS
SELECT 
    z.zone_name,
    TRUNC(mr.reading_time) AS reading_date,
    COUNT(mr.reading_id) AS total_readings,
    SUM(mr.energy_kwh) AS total_energy_kwh,
    SUM(mr.topup_amount_usd) AS total_topups_usd,
    SUM(CASE WHEN mr.meter_status = 'DISCONNECTED' THEN 1 ELSE 0 END) AS disconnect_count
FROM meter_reading mr
JOIN meter m ON mr.meter_id = m.meter_id
JOIN customer c ON m.customer_id = c.customer_id
JOIN zone z ON c.zone_id = z.zone_id
GROUP BY z.zone_name, TRUNC(mr.reading_time);

-- 3. Protected View (WITH READ ONLY)
CREATE OR REPLACE VIEW vw_active_balances AS
SELECT 
    c.customer_anon_id,
    m.meter_code,
    mr.balance_after_usd,
    mr.reading_time
FROM meter_reading mr
JOIN meter m ON mr.meter_id = m.meter_id
JOIN customer c ON m.customer_id = c.customer_id
WHERE mr.meter_status = 'ACTIVE'
WITH READ ONLY;