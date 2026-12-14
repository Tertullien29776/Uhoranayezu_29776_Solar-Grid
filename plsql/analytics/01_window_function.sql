-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

-- QUERY 1: Rank customers by total energy consumed (Window Function: RANK)
SELECT 
    c.customer_anon_id,
    SUM(mr.energy_kwh) AS total_kwh,
    RANK() OVER (ORDER BY SUM(mr.energy_kwh) DESC) AS energy_rank
FROM customer c
JOIN meter m ON c.customer_id = m.customer_id
JOIN meter_reading mr ON m.meter_id = mr.meter_id
GROUP BY c.customer_anon_id;

-- QUERY 2: Running total of top-ups per zone over time (Window Function: SUM OVER)
SELECT 
    z.zone_name,
    TRUNC(mr.reading_time) AS reading_date,
    SUM(mr.topup_amount_usd) AS daily_topup,
    SUM(SUM(mr.topup_amount_usd)) OVER (PARTITION BY z.zone_name ORDER BY TRUNC(mr.reading_time)) AS running_total_topups
FROM zone z
JOIN customer c ON z.zone_id = c.zone_id
JOIN meter m ON c.customer_id = m.customer_id
JOIN meter_reading mr ON m.meter_id = mr.meter_id
GROUP BY z.zone_name, TRUNC(mr.reading_time)
ORDER BY z.zone_name, reading_date;