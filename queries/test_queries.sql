-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

-- 1. Top 10 Highest Energy Consuming Customers
SELECT c.customer_anon_id, SUM(mr.energy_kwh) AS total_kwh
FROM customer c
JOIN meter m ON c.customer_id = m.customer_id
JOIN meter_reading mr ON m.meter_id = mr.meter_id
GROUP BY c.customer_anon_id
ORDER BY total_kwh DESC
FETCH FIRST 10 ROWS ONLY;

-- 2. Battery Health Alert (Low SOH & High Temp)
SELECT m.meter_code, mr.soh_percent, mr.battery_temp_c, mr.reading_time
FROM meter_reading mr
JOIN meter m ON mr.meter_id = m.meter_id
WHERE mr.soh_percent < 70 AND mr.battery_temp_c > 45
ORDER BY mr.reading_time DESC;

-- 3. Customers with Negative Balances (Disconnected)
SELECT c.customer_anon_id, mr.balance_after_usd, mr.reading_time
FROM meter_reading mr
JOIN meter m ON mr.meter_id = m.meter_id
JOIN customer c ON m.customer_id = c.customer_id
WHERE mr.balance_after_usd < 0 AND mr.meter_status = 'DISCONNECTED';

-- 4. Query the Views
SELECT * FROM vw_meter_reading_details FETCH FIRST 5 ROWS ONLY;
SELECT * FROM vw_zone_daily_summary FETCH FIRST 5 ROWS ONLY;
SELECT * FROM vw_active_balances FETCH FIRST 5 ROWS ONLY;