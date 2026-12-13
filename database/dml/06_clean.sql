-- Student Name : Uhoranayezu Tertullien
-- Student ID   : 29776
-- Group        : I
-- Project Name : Off-Grid Solar Micro-Grid Energy Billing & Battery Health Monitor

-- Clean spelling variants
UPDATE stg_microgrid
SET microgrid_zone = 'Rubavu Zone A'
WHERE LOWER(TRIM(microgrid_zone)) = 'rubavu zone a';

UPDATE stg_microgrid
SET meter_status = 'ACTIVE'
WHERE LOWER(TRIM(meter_status)) = 'active';

UPDATE stg_microgrid
SET meter_status = 'DISCONNECTED'
WHERE LOWER(TRIM(meter_status)) = 'disconnected';

-- Clean energy (e.g., '2.95 kWh' -> '2.95')
UPDATE stg_microgrid
SET energy_kwh = REPLACE(LOWER(energy_kwh), ' kwh', '')
WHERE LOWER(energy_kwh) LIKE '%kwh%';

-- Remove $ signs from monetary values
UPDATE stg_microgrid
SET tariff_usd_per_kwh = REPLACE(tariff_usd_per_kwh, '$', '')
WHERE tariff_usd_per_kwh LIKE '$%';

UPDATE stg_microgrid
SET topup_amount_usd = REPLACE(topup_amount_usd, '$', '')
WHERE topup_amount_usd LIKE '$%';

UPDATE stg_microgrid
SET balance_after_usd = REPLACE(balance_after_usd, '$', '')
WHERE balance_after_usd LIKE '$%';

-- Remove rows with missing critical data
DELETE FROM stg_microgrid
WHERE timestamp IS NULL OR timestamp = ''
   OR customer_anon_id IS NULL
   OR meter_id IS NULL
   OR balance_after_usd IS NULL OR balance_after_usd = '';

COMMIT;